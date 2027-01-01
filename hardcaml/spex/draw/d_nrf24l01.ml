(** nrf24l01, pick 6 of the draw (plans.txt): a host uses a Nordic nRF24L01+ radio chip on CSN, SCK, MOSI, MISO and CE: write RF_CH, read it back, load a
    payload of 4 bytes, start the transmission with a pulse on CE, and read the status with NOP inside the pulse. Source: the product specification's tables
    16, 20 and 22. SPI mode 0, highest bit first; the status comes back with each command byte. The model of the chip below is written from that, not from
    the specs. All of it is simulation; the radio side is not covered. *)

open! Base
open! Stdio
open Spex
open Spec
open Layout
open Dkit

let csn = 0
and sck = 1
and mosi = 2
and miso = 3
and ce = 4

(* ---- Drive ---- *)

type times =
  { hp : int (** half a clock of SCK, in cycles *)
  ; to_csn : int (** CE rising to CSN low *)
  ; pulse : int (** CE high, or to the end of the command in it if that is later *)
  }

(** Each command from the host is a first byte that is not sent (bit 0: raise CE before it) and then its bytes, the last one marked. All bytes that come back go
    to the host. Clock 1: since CE rose. *)
let host { hp; to_csn; pulse } =
  let at n = always |> after (n - 1) in
  let z = nop |> reset 0 in
  let byte = nop |> tx Tx_op.load_rev |> cnt Cnt_op.load8 |> reset 0 in
  let out_bit = z |> set sck false |> send_bit mosi |> tx Tx_op.shift in
  { name = "nrf_host"
  ; locs =
      [ loc "idle" ~accepting:true ~entry:(nop |> set csn true |> set sck false |> set mosi false |> set ce false)
          [ edge ~goto:"prefix" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load) ]
      ; loc "prefix" [ edge ~goto:"ce_high" (always |> flag Flag.tx_bit) (nop |> set ce true |> reset 1); edge ~goto:"select" always nop ]
      ; loc "ce_high" [ edge ~goto:"select" (always |> after ~clk:1 (to_csn - 5)) nop ]
      ; loc "select" [ edge ~goto:"setup" (always |> not_flag Flag.tx_empty) (byte |> set csn false) ]
      ; loc "setup" [ edge ~goto:"low" (at hp) out_bit ]
      ; loc "low" [ edge ~goto:"high" (at hp) (z |> set sck true |> rx ~pin:miso Rx_op.shift_msb |> cnt Cnt_op.dec) ]
      ; loc "high" [ edge ~goto:"byte_end" (at hp |> flag Flag.cnt_zero) (z |> set sck false |> rx Rx_op.push); edge ~goto:"low" (at hp) out_bit ]
      ; loc "byte_end" [ edge ~goto:"deselect" (always |> last_byte) nop; edge ~goto:"setup" (always |> not_flag Flag.tx_empty) byte ]
      ; loc "deselect" [ edge ~goto:"gap" (at hp) (z |> set csn true) ]
      ; loc "gap" [ edge ~goto:"ce_low" (at (2 * hp)) nop ]
      ; loc "ce_low" [ edge ~goto:"idle" (always |> pin_lo ce) nop; edge ~goto:"idle" (always |> after ~clk:1 (pulse - 1)) (nop |> set ce false) ]
      ]
  }
;;

(* ---- Check ---- *)

(** Clock 0: since the last edge of SCK or CSN. Clock 1: since CE rose. Register 2: the data bytes that may still come. The host gets each command byte and its
    data bytes, those of a read from MISO; of the NOP in a CE pulse it gets the status. Inside a pulse only NOP is known, as the plan covers no other command
    there. [match_a] is a read's command, [match_b] a register write's. Not checked: CSN high between two NOPs in one
    pulse (a guard has one clock, and it is CE's there), MOSI and MISO against SCK, CSN to SCK (2 ns: below 25 ns). *)
let monitor_host = { Host.default with match8 = true; match_mask = 0xE0; match_a = 0x00; match_b = 0x20 }

let monitor =
  let loc = loc ~policy:Policy.recover ~watch:(bit csn lor bit sck lor bit ce) in
  let error name = Spec.loc name ~policy:Policy.recover ~inv:(0, 0) [] in
  let z = nop |> reset 0 in
  let sck_rises = always |> rises sck |> at_least 40 and sck_falls = always |> falls sck |> at_least 40 in
  let shift pin = z |> rx ~pin Rx_op.shift_msb |> cnt Cnt_op.dec in
  let byte_end = z |> rx Rx_op.push |> cnt Cnt_op.load8 in
  let ends = edge ~goto:"idle" (always |> rises csn) z in
  (* CE falls: after 10 us it is right, whatever SCK does *)
  let ce_falls ~goto = [ edge ~goto (always |> falls ce |> at_least ~clk:1 10_000) nop; edge ~goto:"ce_pulse_short" (always |> falls ce) nop ] in
  let data name pin =
    let high = name ^ "_high" in
    [ loc (name ^ "_needs_a_byte") [ edge ~goto:high sck_rises (shift pin) ]
    ; loc (name ^ "_low") [ edge ~goto:high sck_rises (shift pin) ]
    ; loc high [ edge ~goto:(name ^ "_count") (sck_falls |> flag Flag.cnt_zero) byte_end; edge ~goto:(name ^ "_low") sck_falls z ]
    ; compute (name ^ "_count") Op.[ sub ~flags:true (Reg 2) (R 2) (Const 1) ] ~cond:Zero ~goto:"command_ends" ~otherwise:(name ^ "_more")
    ; loc (name ^ "_more") [ ends; edge ~goto:high sck_rises (shift pin) ]
    ]
  in
  { name = "nrf_monitor"
  ; locs =
      [ (* after a violation: until CSN is high and CE low *)
        Spec.loc "lost" [ edge ~goto:"idle" (always |> pin_hi csn |> pin_lo ce) z ]
      ; loc "idle" ~accepting:true
          [ edge ~goto:"begin" (always |> falls csn |> pin_lo sck |> at_least 50) (z |> cnt Cnt_op.load8); edge ~goto:"ce_high" (always |> rises ce) (nop |> reset 1) ]
      ; compute "begin" Op.[ mov (Reg 2) (Const 5) ] ~goto:"command_low"
      ; loc "command_low" [ edge ~goto:"command_high" sck_rises (shift mosi) ]
      ; loc "command_high" [ edge ~goto:"which" (sck_falls |> flag Flag.cnt_zero) byte_end; edge ~goto:"command_low" sck_falls z ]
      ; loc "which"
          [ edge ~goto:"read_needs_a_byte" (always |> flag Flag.match_a) nop; edge ~goto:"write_needs_a_byte" (always |> flag Flag.match_b) nop; edge ~goto:"is_payload" always nop ]
      ; compute "is_payload" Op.[ mov (Reg 2) (Const 32); cmp Rx (Const 0xA0) ] ~cond:Zero ~goto:"write_needs_a_byte" ~otherwise:"is_nop"
      ; compute "is_nop" Op.[ cmp Rx (Const 0xFF) ] ~cond:Zero ~goto:"command_ends" ~otherwise:"unknown_command"
      ; loc "command_ends" [ ends ]
      ]
      @ data "write" mosi
      @ data "read" miso
      @ [ loc "ce_high" (edge ~goto:"nop_low" (always |> falls csn |> pin_lo sck |> at_least ~clk:1 4_000) (z |> cnt Cnt_op.load8) :: edge ~goto:"ce_to_csn_short" (always |> falls csn) nop :: ce_falls ~goto:"idle")
        ; loc "nop_low" (edge ~goto:"nop_high" (sck_rises |> pin_hi mosi) (shift miso) :: ce_falls ~goto:"nop_low")
        ; loc "nop_high" (edge ~goto:"nop_ends" (sck_falls |> flag Flag.cnt_zero) byte_end :: edge ~goto:"nop_low" sck_falls z :: ce_falls ~goto:"nop_high")
        ; loc "nop_ends" (edge ~goto:"idle" (always |> rises csn |> pin_lo ce) z :: edge ~goto:"ce_high" (always |> rises csn) z :: ce_falls ~goto:"nop_ends")
        ; error "ce_to_csn_short"
        ; error "ce_pulse_short"
        ; error "unknown_command"
        ]
  }
;;

(* ---- the radio chip, from the product specification ---- *)

type chip =
  { regs : int array
  ; mutable now : int
  ; mutable prev : int
  ; mutable n : int (** clocks in this command *)
  ; mutable byte : int
  ; mutable bytes : int list (** the last one first *)
  ; mutable t_edge : int
  ; mutable t_csn : int
  ; mutable t_ce : int
  ; mutable payload : int list
  ; mutable out : (int * int) option
  ; mutable line : int
  ; mutable broken : string list
  ; mutable seen : string list
  }

let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let status = 0x0E

(** MISO comes 55 ns after SCK falls (the most, table 22) and 38 ns after CSN. The board has pull-downs on SCK and CE and a pull-up on CSN. *)
let chip () =
  let s = { regs = Array.create ~len:32 0; now = 0; prev = bit csn; n = 0; byte = 0; bytes = []; t_edge = 0; t_csn = -1000; t_ce = -100_000; payload = []; out = None; line = 1; broken = []; seen = [] } in
  let say fmt = Printf.ksprintf (fun x -> s.broken <- x :: s.broken) fmt in
  let saw fmt = Printf.ksprintf (fun x -> s.seen <- x :: s.seen) fmt in
  let rule name since least = if s.now - since < least then say "%s %d ns" name (s.now - since) in
  let answer () =
    (* the bit that comes next *)
    let v = match List.rev s.bytes with [] -> status | [ c ] when c land 0xE0 = 0 -> s.regs.(c) | _ -> 0 in
    (v lsr (7 - (s.n % 8))) land 1
  in
  let device ~out ~oe =
    s.now <- s.now + cycle;
    let p = (out land oe) lor (lnot oe land (0xFF - bit sck - bit ce)) in
    let rise x = has p x && not (has s.prev x) and fall x = (not (has p x)) && has s.prev x in
    if rise ce then s.t_ce <- s.now;
    if fall ce then (rule "CE high" s.t_ce 10_000; saw "sent %s" (hex (List.rev s.payload)); s.payload <- []);
    if fall csn
    then (
      rule "CSN high" s.t_csn 50;
      if has p ce then rule "CE to CSN" s.t_ce 4_000;
      s.n <- 0; s.bytes <- []; s.t_edge <- s.now;
      s.out <- Some (s.now + 38, answer ()));
    if not (has p csn)
    then (
      if rise sck
      then (
        if s.n > 0 then rule "SCK low" s.t_edge 40;
        s.t_edge <- s.now;
        s.byte <- ((s.byte lsl 1) lor Bool.to_int (has p mosi)) land 0xFF;
        s.n <- s.n + 1;
        if s.n % 8 = 0 then s.bytes <- s.byte :: s.bytes);
      if fall sck then (rule "SCK high" s.t_edge 40; s.t_edge <- s.now; s.out <- Some (s.now + 55, answer ())));
    if rise csn
    then (
      s.t_csn <- s.now;
      if s.n % 8 <> 0 then say "%d clocks" s.n;
      (match List.rev s.bytes with
       | [ 0xFF ] -> saw "NOP"
       | 0xA0 :: d when List.length d >= 1 && List.length d <= 32 -> s.payload <- List.rev d; saw "payload"
       | [ c; d ] when c land 0xE0 = 0x20 -> s.regs.(c land 31) <- d; saw "W%02x=%02x" (c land 31) d
       | [ c; _ ] when c land 0xE0 = 0 -> saw "R%02x" c
       | l -> say "command %s" (hex l));
      s.out <- None;
      s.line <- 1);
    (match s.out with Some (t, v) when s.now >= t -> s.line <- v; s.out <- None | _ -> ());
    s.prev <- p;
    if has p csn then p else p land lnot (bit miso) lor (s.line lsl miso)
  in
  s, device
;;

let payload = [ 0xC3; 0x01; 0xFE; 0x5A ]
let commands = [ false, [ 0x25; 0x4C ]; false, [ 0x05; 0x00 ]; false, 0xA0 :: payload; true, [ 0xFF ] ]

let run t =
  let s, device = chip () in
  let tx = List.concat_map commands ~f:(fun (pulse, b) -> (Bool.to_int pulse, false) :: List.mapi b ~f:(fun j x -> x, j = List.length b - 1)) in
  let r = drive (Fast.load (host t)) ~device ~tx ~cycles:((t.hp * 220) + t.to_csn + t.pulse + 1000) in
  r, s
;;

let base = { hp = 10; to_csn = 240; pulse = 600 }
let fast = { hp = 6; to_csn = 180; pulse = 420 }
let settings = [ "3.33 MHz", fast; "2.5 MHz", { fast with hp = 8 }; "2 MHz", base; "100 kHz, ten times the CE times", { hp = 200; to_csn = 1800; pulse = 4200 } ]
let or_none = function [] -> "none" | l -> String.concat ~sep:", " (List.rev l)

let%expect_test "Drive: the whole sequence" =
  List.iter settings ~f:(fun (name, t) ->
    let r, s = run t in
    let ns k v = List.fold r.levels ~init:(0, 0) ~f:(fun (best, now) (p, n) -> if Bool.equal (has p k) v then Int.max best (now + n), now + n else best, 0) |> fst |> ( * ) cycle in
    printf "%s: chip saw %s; host got %s; CE high %d ns; broken: %s\n" name (or_none s.seen) (hex r.rx) (ns ce true) (or_none s.broken));
  [%expect {|
    3.33 MHz: chip saw W05=4c, R05, payload, NOP, sent c3 01 fe 5a; host got 0e 00 0e 4c 0e 00 00 00 00 0e; CE high 10500 ns; broken: none
    2.5 MHz: chip saw W05=4c, R05, payload, NOP, sent c3 01 fe 5a; host got 0e 00 0e 4c 0e 00 00 00 00 0e; CE high 10500 ns; broken: none
    2 MHz: chip saw W05=4c, R05, payload, NOP, sent c3 01 fe 5a; host got 0e 00 0e 4c 0e 00 00 00 00 0e; CE high 15000 ns; broken: none
    100 kHz, ten times the CE times: chip saw W05=4c, R05, payload, NOP, sent c3 01 fe 5a; host got 0e 00 0e 4c 0e 00 00 00 00 0e; CE high 145100 ns; broken: none
    |}]
;;

let%expect_test "the model notices wrong hosts" =
  List.iter [ "CE to CSN 3 us", { base with to_csn = 120 }; "CE high 9 us", { fast with pulse = 360 } ] ~f:(fun (name, t) -> printf "%s: %s\n" name (or_none (snd (run t)).broken));
  [%expect {|
    CE to CSN 3 us: CE to CSN 3000 ns
    CE high 9 us: CE high 9000 ns
    |}]
;;

let%expect_test "Drive, read by sigrok" =
  in_temp (fun dir ->
    List.iteri settings ~f:(fun k (name, t) ->
      let r, _ = run t in
      let lines = sigrok ~dir r.levels ~names:[ "csn"; "sck"; "mosi"; "miso"; "ce" ] ~decoder:"spi:clk=sck:mosi=mosi:miso=miso:cs=csn,nrf24l01" ~filter:"nrf24l01" (Printf.sprintf "s%d" k) in
      printf "%s: %s\n" name (String.concat ~sep:" | " lines)));
  [%expect {|
    3.33 MHz: Reg STATUS = "0E" | Cmd W_REGISTER: RF_CH = "4C" | Cmd R_REGISTER "RF_CH" | Reg STATUS = "0E" | Reg RF_CH = "4C" | Cmd W_TX_PAYLOAD | Reg STATUS = "0E" | TX payload = "Ã\x01þZ" | Cmd NOP | Reg STATUS = "0E"
    2.5 MHz: Reg STATUS = "0E" | Cmd W_REGISTER: RF_CH = "4C" | Cmd R_REGISTER "RF_CH" | Reg STATUS = "0E" | Reg RF_CH = "4C" | Cmd W_TX_PAYLOAD | Reg STATUS = "0E" | TX payload = "Ã\x01þZ" | Cmd NOP | Reg STATUS = "0E"
    2 MHz: Reg STATUS = "0E" | Cmd W_REGISTER: RF_CH = "4C" | Cmd R_REGISTER "RF_CH" | Reg STATUS = "0E" | Reg RF_CH = "4C" | Cmd W_TX_PAYLOAD | Reg STATUS = "0E" | TX payload = "Ã\x01þZ" | Cmd NOP | Reg STATUS = "0E"
    100 kHz, ten times the CE times: Reg STATUS = "0E" | Cmd W_REGISTER: RF_CH = "4C" | Cmd R_REGISTER "RF_CH" | Reg STATUS = "0E" | Reg RF_CH = "4C" | Cmd W_TX_PAYLOAD | Reg STATUS = "0E" | TX payload = "Ã\x01þZ" | Cmd NOP | Reg STATUS = "0E"
    |}]
;;

(* ---- Check ---- *)

(** One command as a wave, from CSN low to CSN low after its last clock; [back]: the byte on MISO in each byte. *)
let command ~hp bytes ~back : wave =
  let level l k = (List.nth_exn l (k / 8) lsr (7 - (k % 8))) land 1 in
  let n = 8 * List.length bytes in
  let pins ~c k = (c lsl sck) lor (level bytes k lsl mosi) lor (level back k lsl miso) in
  List.concat (List.init n ~f:(fun k -> [ pins ~c:0 k, hp; pins ~c:1 k, hp ])) @ [ pins ~c:0 (n - 1), hp ]
;;

let high ns : wave = [ bit csn lor bit miso, ns ]

(** CE high from [t0] to [t1]. *)
let with_ce ~t0 ~t1 (w : wave) : wave =
  List.folding_map w ~init:0 ~f:(fun t (p, ns) ->
    let e = t + ns in
    let cut = List.filter [ t0; t1 ] ~f:(fun x -> x > t && x < e) in
    let marks = (t :: cut) @ [ e ] in
    e, List.map2_exn (List.drop_last_exn marks) (List.tl_exn marks) ~f:(fun a b -> (if a >= t0 && a < t1 then p lor bit ce else p), b - a))
  |> List.concat
;;

let before ?(short_write = false) ~hp () =
  let c bytes back = command ~hp bytes ~back @ high (2 * hp) in
  high 2000 @ c (if short_write then [ 0x25 ] else [ 0x25; 0x4C ]) [ status; 0 ] @ c [ 0x05; 0 ] [ status; 0x4C ] @ c (0xA0 :: payload) [ status; 0; 0; 0; 0 ] @ high 1000
;;

(** The sequence; also the moment when CE rises. *)
let transfer ?short_write ?(hp = 250) ?(to_csn = 6000) ?(pulse = 15_000) () =
  let b = before ?short_write ~hp () in
  let t0 = length b in
  with_ce ~t0 ~t1:(t0 + pulse) (b @ high to_csn @ command ~hp [ 0xFF ] ~back:[ 0x2E ] @ high (pulse + 2000)), t0
;;

let got = [ 0x25; 0x4C; 0x05; 0x4C; 0xA0 ] @ payload @ [ 0x2E ]

let%expect_test "Check: correct traffic" =
  let m = Fast.load ~host:monitor_host monitor in
  List.iter
    [ "2.5 MHz, CE 4.5 and 10.5 us", transfer ~hp:200 ~to_csn:4500 ~pulse:10_500 (); "base", transfer (); "100 kHz, CE 45 and 105 us", transfer ~hp:5000 ~to_csn:45_000 ~pulse:105_000 () ]
    ~f:(fun (name, (w, _)) -> silent name m w ~rx:got);
  (* CE falls at any moment of the NOP, also together with an edge of SCK or CSN *)
  let falls = List.init 75 ~f:(fun k -> 10_050 + (50 * k)) in
  let bad =
    Fast.pmap falls ~f:(fun pulse -> let r = check ~phase:6 m (fst (transfer ~hp:200 ~to_csn:10_000 ~pulse ())) in pulse, List.is_empty r.log && List.equal Int.equal r.rx got)
    |> List.filter_map ~f:(fun (p, ok) -> Option.some_if (not ok) p)
  in
  printf "CE falls at %d moments of the NOP, 50 ns apart: wrong at %d%s\n" (List.length falls) (List.length bad) (String.concat (List.map bad ~f:(Printf.sprintf " %d")));
  [%expect {|
    host warning: nrf_monitor: pin 0 is not watched for 12 cycles between which and unknown_command
    host warning: nrf_monitor: pin 1 is not watched for 12 cycles between which and unknown_command
    host warning: nrf_monitor: pin 4 is not watched for 12 cycles between which and unknown_command
    silent: 2.5 MHz, CE 4.5 and 10.5 us (5 phases)
    silent: base (5 phases)
    silent: 100 kHz, CE 45 and 105 us (5 phases)
    CE falls at 75 moments of the NOP, 50 ns apart: wrong at 0
    |}]
;;

let%expect_test "Check: the three faults of plans.txt" =
  let m = Fast.load ~host:monitor_host monitor in
  let fault = faults m ~base:(fst (transfer ())) in
  let w, t0 = transfer ~to_csn:2000 () in
  fault "1. CSN low 2 us after CE" ~faulty:w ~at:(t0 + 2000) ~within:400 ~want:("TIMEOUT", "ce_to_csn_short") ();
  let w, _ = transfer ~short_write:true () in
  fault "2. W_REGISTER without a data byte" ~faulty:w ~at:(2000 + (17 * 250)) ~want:("UNEXPECTED", "write_needs_a_byte") ();
  let w, t0 = transfer ~pulse:5000 () in
  fault "3. CE high for 5 us" ~faulty:w ~at:(t0 + 5000) ~within:400 ~want:("TIMEOUT", "ce_pulse_short") ();
  [%expect {|
    host warning: nrf_monitor: pin 0 is not watched for 12 cycles between which and unknown_command
    host warning: nrf_monitor: pin 1 is not watched for 12 cycles between which and unknown_command
    host warning: nrf_monitor: pin 4 is not watched for 12 cycles between which and unknown_command
    traffic without a fault: nothing logged
    fault: 1. CSN low 2 us after CE                                   caught at 5 of 5 phases: TIMEOUT in ce_to_csn_short
    fault: 2. W_REGISTER without a data byte                          caught at 5 of 5 phases: UNEXPECTED in write_needs_a_byte
    fault: 3. CE high for 5 us                                        caught at 5 of 5 phases: TIMEOUT in ce_pulse_short
    |}]
;;
