(** mrf24j40, pick 5 of the draw (plans.txt): a host brings a Microchip MRF24J40 radio chip out of reset and uses its short and long register accesses, on
    RESET, CS, SCK, SDI and SDO. Source: the data sheet's sections 2.14, 3.1 and 3.2 and table 5-5. SPI mode 0. A short access is 0, 6 address bits, 1 for
    a write, 8 data bits; a long one is 1, 10 address bits, 1 for a write, 4 free bits, 8 data bits. The radio model below is written from that, not from
    the specs. All of it is simulation. *)

open! Base
open! Stdio
open Spex
open Spec
open Layout
open Dkit

let reset_n = 0
and cs = 1
and sck = 2
and sdi = 3
and sdo = 4

(* ---- Drive ---- *)

(** Each access from the host is a first byte that is not sent (bit 0: wait for the calibration before it) and then the 2 or 3 bytes, the last one marked. All
    bytes that come back go to the host. [hp]: half a clock in cycles; [boot]: RESET high to the first access, in ticks of 8 cycles; [cal]: the calibration. *)
let host ~hp ~boot ~cal =
  let at n = always |> after (n - 1) in
  let z = nop |> reset 0 in
  let byte = nop |> tx Tx_op.load_rev |> cnt Cnt_op.load8 |> reset 0 in
  let out_bit = z |> set sck false |> send_bit sdi |> tx Tx_op.shift in
  { name = "mrf_host"
  ; locs =
      [ loc "reset" ~entry:(nop |> set reset_n false |> set cs true |> set sck false |> set sdi false) [ edge ~goto:"boot" (at 400) (z |> set reset_n true) ]
      ; loc "boot" ~prescale:Prescale.div8 ~entry:z [ edge ~goto:"idle" (always |> after boot) nop ]
      ; loc "idle" ~accepting:true [ edge ~goto:"prefix" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load) ]
      ; loc "prefix" [ edge ~goto:"calibrate" (always |> flag Flag.tx_bit) nop; edge ~goto:"select" always nop ]
      ; loc "calibrate" [ edge ~goto:"select" (always |> after ~clk:1 (cal - 1)) nop ]
      ; loc "select" [ edge ~goto:"setup" (always |> not_flag Flag.tx_empty) (byte |> set cs false) ]
      ; loc "setup" [ edge ~goto:"low" (at hp) out_bit ]
      ; loc "low" [ edge ~goto:"high" (at hp) (z |> set sck true |> rx ~pin:sdo Rx_op.shift_msb |> cnt Cnt_op.dec) ]
      ; loc "high" [ edge ~goto:"byte_end" (at hp |> flag Flag.cnt_zero) (z |> set sck false |> rx Rx_op.push); edge ~goto:"low" (at hp) out_bit ]
      ; loc "byte_end" [ edge ~goto:"deselect" (always |> last_byte) nop; edge ~goto:"setup" (always |> not_flag Flag.tx_empty) byte ]
      ; loc "deselect" [ edge ~goto:"gap" (at hp) (z |> set cs true |> reset 1) ]
      ; loc "gap" [ edge ~goto:"idle" (at (2 * hp)) nop ]
      ]
  }
;;

(* ---- Check ---- *)

(** Clock 0: since the last edge of SCK or CS. Clock 1: since the end of the last access. Register 0: the first byte of the access. Each access's bytes go to
    the host, the data byte of a read from SDO. 0x6D is a short write to RFCTL. Not checked: SDI against SCK (the plan has no limit for it). *)
let monitor_host = { Host.default with cnt_b = 8 }

let monitor =
  let loc = loc ~policy:Policy.recover ~watch:(bit cs lor bit sck) in
  let z = nop |> reset 0 in
  let select name = edge ~goto:name (always |> falls cs |> pin_lo sck) (z |> cnt Cnt_op.load_b) in
  let bits name ~pin ~last =
    [ loc (name ^ "_low") [ edge ~goto:(name ^ "_high") (always |> rises sck |> pin_lo cs |> at_least 50) (z |> rx ~pin Rx_op.shift_msb |> cnt Cnt_op.dec) ]
    ; loc (name ^ "_high")
        [ edge ~goto:last (always |> falls sck |> pin_lo cs |> at_least 50 |> flag Flag.cnt_zero) (z |> rx Rx_op.push |> cnt Cnt_op.load_b)
        ; edge ~goto:(name ^ "_low") (always |> falls sck |> pin_lo cs |> at_least 50) z
        ]
    ]
  in
  let finish name goto = loc name [ edge ~goto (always |> rises cs |> at_least 50) (z |> reset 1) ] in
  let error name = Spec.loc name ~policy:Policy.recover ~inv:(0, 0) [] in
  { name = "mrf_monitor"
  ; locs =
      [ Spec.loc "in_reset" ~accepting:true [ edge ~goto:"boot_2_ms" (always |> rises reset_n) z ]
      ; (* after a violation: until CS is high *)
        Spec.loc "lost" [ edge ~goto:"idle" (always |> pin_hi cs) nop ]
      ; (* ticks of 200 ns, three of them for the change of the rate *)
        loc "boot_2_ms" ~prescale:Prescale.div8 [ edge ~goto:"first_low" (always |> falls cs |> pin_lo sck |> after ((2_000_000 / 200) - 3)) (z |> cnt Cnt_op.load_b) ]
      ; loc "idle" ~accepting:true [ select "first_low"; edge ~goto:"in_reset" (always |> falls reset_n) nop ]
      ]
      @ bits "first" ~pin:sdi ~last:"is_long"
      @ [ compute "is_long" Op.[ mov (Reg 0) Rx; and_ ~flags:true (Reg 1) Rx (Const 0x80) ] ~cond:Zero ~goto:"short_write" ~otherwise:"second_low"
        ; compute "short_write" Op.[ and_ ~flags:true (Reg 1) Rx (Const 1) ] ~cond:Zero ~goto:"read_low" ~otherwise:"write_low"
        ]
      @ bits "second" ~pin:sdi ~last:"long_write"
      @ [ compute "long_write" Op.[ and_ ~flags:true (Reg 1) Rx (Const 0x10) ] ~cond:Zero ~goto:"read_low" ~otherwise:"write_low" ]
      @ bits "read" ~pin:sdo ~last:"read_end"
      @ bits "write" ~pin:sdi ~last:"write_end"
      @ [ finish "read_end" "idle"
        ; finish "write_end" "is_rfctl"
        ; compute "is_rfctl" Op.[ cmp (R 0) (Const 0x6D) ] ~cond:Zero ~goto:"is_rfrst" ~otherwise:"idle"
        ; compute "is_rfrst" Op.[ and_ ~flags:true (Reg 1) Rx (Const 4) ] ~cond:Zero ~goto:"calibrate_192_us" ~otherwise:"rf_in_reset"
        ; loc "calibrate_192_us" [ edge ~goto:"first_low" (always |> falls cs |> pin_lo sck |> at_least ~clk:1 192_000) (z |> cnt Cnt_op.load_b) ]
        ; (* the next access must clear RFRST *)
          loc "rf_in_reset" [ select "clear_low" ]
        ]
      @ bits "clear" ~pin:sdi ~last:"is_clear"
      @ [ compute "is_clear" Op.[ mov (Reg 0) Rx; cmp Rx (Const 0x6D) ] ~cond:Zero ~goto:"write_low" ~otherwise:"rf_reset_not_cleared"; error "rf_reset_not_cleared" ]
  }
;;

let recover = 1

(* ---- the accesses ---- *)

type access =
  | Short_read of int
  | Short_write of int * int
  | Long_read of int
  | Long_write of int * int

let access_bytes = function
  | Short_read a -> [ a lsl 1; 0 ]
  | Short_write (a, d) -> [ (a lsl 1) lor 1; d ]
  | Long_read a -> [ 0x80 lor (a lsr 3); (a land 7) lsl 5; 0 ]
  | Long_write (a, d) -> [ 0x80 lor (a lsr 3); ((a land 7) lsl 5) lor 0x10; d ]
;;

let sequence = [ Short_write (0x18, 0x98); Short_read 0x18; Long_write (0x200, 0x03); Long_read 0x200; Short_write (0x36, 0x04); Short_write (0x36, 0x00); Short_read 0x18 ]

(* ---- the radio, from the data sheet ---- *)

type radio =
  { short : int array
  ; long : int array
  ; mutable now : int
  ; mutable prev : int
  ; mutable n : int
  ; mutable sr : int
  ; mutable t_edge : int
  ; mutable t_ready : int (** no access before this *)
  ; mutable out : (int * int) option
  ; mutable line : int
  ; mutable broken : string list
  ; mutable seen : string list
  }

(** [delay]: SDO after the falling SCK. The board has a pull-down on RESET and SCK and a pull-up on CS. *)
let radio ~delay =
  let s = { short = Array.create ~len:64 0; long = Array.create ~len:1024 0; now = 0; prev = bit cs; n = 0; sr = 0; t_edge = -1000; t_ready = Int.max_value; out = None; line = 1; broken = []; seen = [] } in
  let say fmt = Printf.ksprintf (fun x -> s.broken <- x :: s.broken) fmt in
  let rule name least = if s.now - s.t_edge < least then say "%s %d ns" name (s.now - s.t_edge) in
  let bits hi lo = (s.sr lsr lo) land ((1 lsl (hi - lo + 1)) - 1) in
  let device ~out ~oe =
    s.now <- s.now + cycle;
    let p = (out land oe) lor (lnot oe land (0xFF - bit reset_n - bit sck)) in
    let rise x = has p x && not (has s.prev x) and fall x = (not (has p x)) && has s.prev x in
    if rise reset_n then s.t_ready <- s.now + 2_000_000;
    if fall cs
    then (
      if s.now < s.t_ready then say "access %d ns too early" (s.t_ready - s.now);
      if s.short.(0x36) land 4 <> 0 then s.t_ready <- Int.max_value (* only the write that clears RFRST may follow *);
      s.n <- 0; s.sr <- 0; s.t_edge <- s.now);
    if not (has p cs)
    then (
      if rise sck
      then (
        rule (if s.n = 0 then "CS to SCK" else "SCK low") 50;
        s.t_edge <- s.now;
        s.sr <- (s.sr lsl 1) lor Bool.to_int (has p sdi);
        s.n <- s.n + 1);
      if fall sck
      then (
        rule "SCK high" 50;
        s.t_edge <- s.now;
        let long = (s.sr lsr (s.n - 1)) land 1 = 1 in
        let total = if long then 24 else 16 in
        let k = s.n - (total - 8) in
        if k >= 0 && k < 8
        then (
          (* the address is complete once the data begins *)
          let head = s.sr lsr k in
          let write, v = if long then head land 0x10 <> 0, s.long.((head lsr 5) land 0x3FF) else head land 1 <> 0, s.short.((head lsr 1) land 0x3F) in
          if not write then s.out <- Some (s.now + delay, (v lsr (7 - k)) land 1)));
      );
    if rise cs
    then (
      rule "SCK to CS" 50;
      let long = s.n >= 1 && (s.sr lsr (s.n - 1)) land 1 = 1 in
      if s.n <> if long then 24 else 16
      then say "%d clocks" s.n
      else if long
      then (
        let a = bits 22 13 in
        if bits 12 12 = 1 then (s.long.(a) <- bits 7 0; s.seen <- Printf.sprintf "L%03x=%02x" a (bits 7 0) :: s.seen) else s.seen <- Printf.sprintf "L%03x?" a :: s.seen)
      else (
        let a = bits 14 9 in
        if bits 8 8 = 1
        then (
          let was = s.short.(0x36) in
          s.short.(a) <- bits 7 0;
          s.seen <- Printf.sprintf "S%02x=%02x" a (bits 7 0) :: s.seen;
          if was land 4 <> 0 then if a = 0x36 && bits 2 2 = 0 then s.t_ready <- s.now + 192_000 else say "RFRST not cleared")
        else s.seen <- Printf.sprintf "S%02x?" a :: s.seen);
      s.out <- None;
      s.line <- 1);
    (match s.out with Some (t, v) when s.now >= t -> s.line <- v | _ -> ());
    s.prev <- p;
    if has p cs then p else p land lnot (bit sdo) lor (s.line lsl sdo)
  in
  s, device
;;

let run ?(delay = 50) ~hp ~boot ~cal () =
  let s, device = radio ~delay in
  let tx =
    List.concat_mapi sequence ~f:(fun k a ->
      let b = access_bytes a in
      (Bool.to_int (k = 6), false) :: List.mapi b ~f:(fun j x -> x, j = List.length b - 1))
  in
  let r = drive (Fast.load (host ~hp ~boot ~cal)) ~device ~tx ~cycles:((8 * boot) + cal + (hp * 400) + 2000) in
  r, s
;;

let settings = [ "3.33 MHz", (6, 10_000, 7680); "2.5 MHz", (8, 10_000, 7680); "1 MHz", (20, 11_000, 8400); "100 kHz", (200, 20_000, 15_360) ]
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

let%expect_test "Drive: the whole sequence" =
  List.iter settings ~f:(fun (name, (hp, boot, cal)) ->
    let r, s = run ~hp ~boot ~cal () in
    printf "%s: radio saw %s; host got %s; broken: %s\n" name (String.concat ~sep:" " (List.rev s.seen)) (hex r.rx) (if List.is_empty s.broken then "none" else String.concat ~sep:", " (List.rev s.broken)));
  [%expect {|
    3.33 MHz: radio saw S18=98 S18? L200=03 L200? S36=04 S36=00 S18?; host got ff ff ff 98 ff ff ff ff ff 03 ff ff ff ff ff 98; broken: none
    2.5 MHz: radio saw S18=98 S18? L200=03 L200? S36=04 S36=00 S18?; host got ff ff ff 98 ff ff ff ff ff 03 ff ff ff ff ff 98; broken: none
    1 MHz: radio saw S18=98 S18? L200=03 L200? S36=04 S36=00 S18?; host got ff ff ff 98 ff ff ff ff ff 03 ff ff ff ff ff 98; broken: none
    100 kHz: radio saw S18=98 S18? L200=03 L200? S36=04 S36=00 S18?; host got ff ff ff 98 ff ff ff ff ff 03 ff ff ff ff ff 98; broken: none
    |}]
;;

let%expect_test "the model notices wrong hosts" =
  List.iter [ "first access after 1.9 ms", (20, 9500, 8400); "access 190 us after the reset", (20, 11_000, 7600) ] ~f:(fun (name, (hp, boot, cal)) ->
    let _, s = run ~hp ~boot ~cal () in
    printf "%s: %s\n" name (String.concat ~sep:", " (List.rev s.broken)));
  [%expect {|
    first access after 1.9 ms: access 99675 ns too early, access 80775 ns too early, access 61875 ns too early, access 34375 ns too early, access 6875 ns too early
    access 190 us after the reset: access 1900 ns too early
    |}]
;;

let%expect_test "Drive, read by sigrok" =
  in_temp (fun dir ->
    List.iter settings ~f:(fun (name, (hp, boot, cal)) ->
      let r, _ = run ~hp ~boot ~cal () in
      let lines = sigrok ~dir r.levels ~names:[ "reset"; "cs"; "sck"; "sdi"; "sdo" ] ~decoder:"spi:clk=sck:mosi=sdi:miso=sdo:cs=cs,mrf24j40" ~filter:"mrf24j40" (String.tr name ~target:' ' ~replacement:'_') in
      printf "%s: %s\n" name (String.concat ~sep:" | " lines)));
  [%expect {|
    3.33 MHz: PACON2: 0x98 | PACON2: 0x98 | RFCON0: 0x3 | RFCON0: 0x3 | RFCTL: 0x4 | RFCTL: 0x0 | PACON2: 0x98
    2.5 MHz: PACON2: 0x98 | PACON2: 0x98 | RFCON0: 0x3 | RFCON0: 0x3 | RFCTL: 0x4 | RFCTL: 0x0 | PACON2: 0x98
    1 MHz: PACON2: 0x98 | PACON2: 0x98 | RFCON0: 0x3 | RFCON0: 0x3 | RFCTL: 0x4 | RFCTL: 0x0 | PACON2: 0x98
    100 kHz: PACON2: 0x98 | PACON2: 0x98 | RFCON0: 0x3 | RFCON0: 0x3 | RFCTL: 0x4 | RFCTL: 0x0 | PACON2: 0x98
    |}]
;;

(* ---- Check ---- *)

(** An access as a wave; [answer] is the byte of a read, on SDO. *)
let access ?(hp = 500) ?(answer = 0x98) a : wave =
  let b = access_bytes a in
  let n = 8 * List.length b in
  let reading = match a with Short_read _ | Long_read _ -> true | _ -> false in
  let level k = (List.nth_exn b (k / 8) lsr (7 - (k % 8))) land 1 and back k = if reading && k >= n - 8 then (answer lsr (n - 1 - k)) land 1 else 1 in
  let pins ~c k = bit reset_n lor (c lsl sck) lor (level k lsl sdi) lor (back k lsl sdo) in
  List.concat (List.init n ~f:(fun k -> [ pins ~c:0 k, hp; pins ~c:1 k, hp ])) @ [ pins ~c:0 (n - 1), hp ]
;;

let high ns : wave = [ bit reset_n lor bit cs lor bit sdo, ns ]
let boot ns : wave = (bit cs, 10_000) :: high ns

let transfer ?(hp = 500) ?(first = 2_200_000) ?(cal = 210_000) ?(clear = true) () =
  let a ?answer x = access ~hp ?answer x @ high (2 * hp) in
  boot first @ a (Short_write (0x18, 0x98)) @ a (Short_read 0x18) @ a (Long_write (0x200, 0x03)) @ a ~answer:0x03 (Long_read 0x200) @ a (Short_write (0x36, 0x04))
  @ (if clear then access ~hp (Short_write (0x36, 0x00)) else []) @ high cal @ a (Short_read 0x18)
;;

let all_bytes = [ 0x31; 0x98; 0x30; 0x98; 0xC0; 0x10; 0x03; 0xC0; 0x00; 0x03; 0x6D; 0x04; 0x6D; 0x00; 0x30; 0x98 ]

let%expect_test "Check: correct traffic" =
  let m = Fast.load ~host:monitor_host monitor in
  List.iter [ "2.5 MHz, 2 ms, 192 us", transfer ~hp:200 ~first:2_000_000 ~cal:192_000 (); "base", transfer (); "100 kHz, 4 ms, 384 us", transfer ~hp:5000 ~first:4_000_000 ~cal:384_000 () ]
    ~f:(fun (name, w) -> silent ~recover name m w ~rx:all_bytes);
  [%expect {|
    host warning: mrf_monitor: pin 1 is not watched for 8 cycles between clear_high and rf_reset_not_cleared
    host warning: mrf_monitor: pin 2 is not watched for 8 cycles between clear_high and rf_reset_not_cleared
    silent: 2.5 MHz, 2 ms, 192 us (5 phases)
    silent: base (5 phases)
    silent: 100 kHz, 4 ms, 384 us (5 phases)
    |}]
;;

let%expect_test "Check: the three faults of plans.txt" =
  let m = Fast.load ~host:monitor_host monitor in
  let fault = faults ~recover m ~base:(transfer ()) in
  let last = length (access (Short_read 0x18)) + 1000 in
  let w = transfer ~cal:100_000 () in
  fault "1. an access 100 us after RFCTL = 0" ~faulty:w ~at:(length w - last) ~want:("UNEXPECTED", "calibrate_192_us") ();
  let w = transfer ~clear:false () in
  (* known when the first byte of the next access is complete: 8 clocks of 1 us *)
  fault "2. RFCTL = 0 left out" ~faulty:w ~at:(length w - last + 8000) ~within:400 ~want:("TIMEOUT", "rf_reset_not_cleared") ();
  let w = transfer ~first:1_000_000 () in
  fault "3. the first access 1 ms after RESET (weaker: recommended)" ~faulty:w ~at:1_010_000 ~within:400 ~want:("UNEXPECTED", "boot_2_ms") ();
  [%expect {|
    host warning: mrf_monitor: pin 1 is not watched for 8 cycles between clear_high and rf_reset_not_cleared
    host warning: mrf_monitor: pin 2 is not watched for 8 cycles between clear_high and rf_reset_not_cleared
    traffic without a fault: nothing logged
    fault: 1. an access 100 us after RFCTL = 0                        caught at 5 of 5 phases: UNEXPECTED in calibrate_192_us
    fault: 2. RFCTL = 0 left out                                      caught at 5 of 5 phases: TIMEOUT in rf_reset_not_cleared
    fault: 3. the first access 1 ms after RESET (weaker: recommended) caught at 5 of 5 phases: UNEXPECTED in boot_2_ms
    |}]
;;
