(** xfp, pick 9 of the draw (plans.txt): a host reads an XFP optical module on SCL, SDA and Mod_DeSel: it selects the module, writes byte 118 = 1 (packet error
    checking on), and reads 2 bytes from address 128 with the check byte. Source: the XFP MSA 4.5, sections 4.5.1 and 4.5.6 and tables 26 and 27. The CRC-8
    covers the memory address, the number of bytes and the data, not the device address. The module below is written from that, not from the specs. All of it is
    simulation. *)

open! Base
open! Stdio
open Spex
open Spec
open Layout
open Dkit

let scl = 0
and sda = 1
and desel = 2

let us n = n * 1000 / cycle
let index (s : Spec.t) name = fst (List.findi_exn s.locs ~f:(fun _ l -> String.equal l.name name))

(* ---- Drive ---- *)

(** What the host pushes for a transfer: a byte that says whether to wait 40 ms first, the device address (0xA0) and the bytes to write, the last one marked; a
    byte with one of the ends below; after [again] the address 0xA1, one byte for each byte to read, the last one marked, and the last end. *)
let wait_40_ms = 1
let again = 1
let stop = 0
let check_crc = 2
let deselect = 4
let host_settings = { Host.default with rx_commit = true; crc_mode = 1; match8 = true; match_a = 0xA1; match_b = 0xA0; match_mask = 0xFF }

(** In cycles. SCL is low for [hold] and [low] at least; SDA changes [hold] after SCL falls. [free]: between STOP and START. *)
type times =
  { hold : int
  ; low : int
  ; high : int
  ; free : int
  }

(** Register 1: this byte is the device address, which the CRC does not cover and the host does not get back. *)
let reader { hold; low; high; free } =
  let at n = always |> after (n - 1) in
  let z = nop |> reset 0 in
  let fall = z |> set scl false in
  let hold = at hold and rest = at low and top = at high in
  let byte a = a |> tx Tx_op.load_rev |> cnt Cnt_op.load8 in
  let sample = z |> rx ~pin:sda Rx_op.shift_msb in
  let full = always |> not_flag Flag.tx_empty in
  let up name goto act = [ loc (name ^ "_low") [ edge ~goto:(name ^ "_rise") rest (z |> set scl true) ]; loc (name ^ "_rise") [ edge ~goto (always |> pin_hi scl) act ] ] in
  let error name = loc name ~policy:Policy.recover ~inv:(0, 0) [] in
  { name = "xfp_reader"
  ; locs =
      [ loc "idle" ~accepting:true ~entry:(nop |> set scl true |> set sda true) [ edge ~goto:"before" full (nop |> tx Tx_op.load) ]
      ; loc "before" [ edge ~goto:"wait_40_ms" (always |> flag Flag.tx_bit) z; edge ~goto:"is_selected" always nop ]
      ; loc "wait_40_ms" ~prescale:Prescale.div512 [ edge ~goto:"is_selected" (always |> after (40_200_000 / cycle / 512)) nop ]
      ; loc "is_selected" [ edge ~goto:"begin" (always |> pin_lo desel) nop; edge ~goto:"select_2_ms" always (z |> set desel false) ]
      ; loc "select_2_ms" ~prescale:Prescale.div8 [ edge ~goto:"begin" (always |> after (2_010_000 / cycle / 8)) nop ]
      ; loc "begin" [ edge ~goto:"address_next" (full |> pin_hi scl |> pin_hi sda) (byte z |> set sda false) ]
      ; compute "address_next" Op.[ mov (Reg 1) (Const 1) ] ~goto:"start"
      ; loc "start" [ edge ~goto:"bit_hold" top fall ]
      ; loc "bit_hold" [ edge ~goto:"bit_low" hold (z |> send_bit sda |> tx Tx_op.shift |> cnt Cnt_op.dec) ]
      ]
      @ up "bit" "bit_high" sample
      @ [ loc "bit_high" [ edge ~goto:"ack_hold" (top |> flag Flag.cnt_zero) fall; edge ~goto:"bit_hold" top fall ]; loc "ack_hold" [ edge ~goto:"ack_low" hold (z |> set sda true) ] ]
      @ up "ack" "ack_high" z
      @ [ loc "ack_high" [ edge ~goto:"was_address" (top |> pin_lo sda) fall; edge ~goto:"not_acknowledged" top nop ]
        ; compute "was_address" Op.[ cmp (R 1) (Const 0); mov (Reg 1) (Const 0) ] ~cond:Zero ~goto:"written" ~otherwise:"address_sent"
        ; loc "address_sent" [ edge ~goto:"read_next" (always |> flag Flag.match_a) nop; edge ~goto:"more" always nop ]
        ; loc "written" [ edge ~goto:"more" always (nop |> rx Rx_op.push) ]
        ; loc "more" [ edge ~goto:"end" (always |> last_byte) nop; edge ~goto:"bit_hold" full (byte nop) ]
        ; loc "end" [ edge ~goto:"which_end" full (nop |> tx Tx_op.load) ]
        ; loc "which_end" [ edge ~goto:"again_hold" (always |> flag Flag.tx_bit) nop; edge ~goto:"stop_hold" always nop ]
        ; loc "again_hold" [ edge ~goto:"again_low" hold (z |> set sda true) ]
        ]
      @ up "again" "again_high" z
      @ [ loc "again_high" [ edge ~goto:"address_next" (top |> not_flag Flag.tx_empty) (byte z |> set sda false) ]
        ; loc "read_next" [ edge ~goto:"release" full (nop |> tx Tx_op.load |> cnt Cnt_op.load8) ]
        ; loc "release" [ edge ~goto:"read_low" hold (z |> set sda true) ]
        ; loc "read_hold" [ edge ~goto:"read_low" hold z ]
        ]
      @ up "read" "read_high" (sample |> cnt Cnt_op.dec)
      @ [ loc "read_high" [ edge ~goto:"answer" (top |> flag Flag.cnt_zero) (fall |> rx Rx_op.push); edge ~goto:"read_hold" top fall ]
        ; loc "answer" [ edge ~goto:"answer_low" (hold |> last_byte) (z |> set sda true); edge ~goto:"answer_low" hold (z |> set sda false) ]
        ]
      @ up "answer" "answer_high" z
      @ [ loc "answer_high" [ edge ~goto:"answered" top fall ]
        ; loc "answered" [ edge ~goto:"end" (always |> last_byte) nop; edge ~goto:"read_next" always nop ]
        ; loc "stop_hold" [ edge ~goto:"stop_low" hold (z |> set sda false) ]
        ]
      @ up "stop" "stop_high" z
      @ [ loc "stop_high" [ edge ~goto:"stopped" top (z |> set sda true |> tx Tx_op.shift) ]
        ; loc "stopped" [ edge ~goto:"crc" (always |> flag Flag.tx_bit) nop; edge ~goto:"finish" always (rx_push_commit ~partial:true nop) ]
        ; loc "crc" [ edge ~goto:"finish" (always |> flag Flag.crc_good) (rx_push_commit ~partial:true nop); edge ~goto:"wrong_crc" always nop ]
        ; loc "finish" [ edge ~goto:"finished" always (nop |> tx Tx_op.shift) ]
        ; loc "finished" [ edge ~goto:"deselect" (always |> flag Flag.tx_bit) nop; edge ~goto:"bus_free" always nop ]
        ; loc "deselect" [ edge ~goto:"bus_free" (at (us 11)) (nop |> set desel true) ]
        ; loc "bus_free" [ edge ~goto:"idle" (at free) nop ]
        ; error "wrong_crc"
        ; error "not_acknowledged"
        ; (* after an error: drop what the host still has here, and send a STOP *)
          loc "give_up" ~entry:(nop |> set scl false) [ edge ~goto:"give_up" full (nop |> tx Tx_op.load); edge ~goto:"give_up_low" always (z |> set sda false) ]
        ]
      @ up "give_up" "give_up_high" z
      @ [ loc "give_up_high" [ edge ~goto:"deselect" top (z |> set sda true) ] ]
  }
;;

(* ---- Check ---- *)

(** Transfers as the plan covers them: a write of one byte, a read without the check byte, and, once byte 118 bit 0 is written as 1, reads with it. The host gets the
    memory address and all bytes after it, without the device addresses, when a transfer has ended well. Register 0: bytes still to read; 1: the memory address; 2:
    this read has a check byte; 3: checking is on. Not checked: SDA against SCL, and Mod_DeSel 10 us after a write's STOP (the wait there is counted in steps of
    12.8 us). *)
let monitor =
  let z = nop |> reset 0 in
  let loc ?prescale ?accepting ?(watch = bit scl lor bit sda lor bit desel) name edges = loc ?prescale ?accepting ~watch ~policy:Policy.recover name edges in
  let error name = Spec.loc name ~policy:Policy.recover ~inv:(0, 0) [] in
  let up = always |> rises scl |> at_least 1300 and down = always |> falls scl |> at_least 600 in
  let low name edges = loc name ~watch:(bit scl lor bit desel) edges in
  let shift = z |> rx ~pin:sda Rx_op.shift_msb |> cnt Cnt_op.dec in
  let first = z |> cnt Cnt_op.load8 in
  let cut = edge ~goto:"start_or_stop_in_a_byte" (always |> changes sda) nop in
  (* [push]: the byte counts for the CRC and goes to the host *)
  let rest_of_byte ?(push = true) name =
    [ low (name ^ "_low") [ edge ~goto:(name ^ "_high") up shift ]
    ; loc (name ^ "_high") [ edge ~goto:(name ^ "_ack") (down |> flag Flag.cnt_zero) (if push then z |> rx Rx_op.push else z); edge ~goto:(name ^ "_low") down z; cut ]
    ]
  in
  let acknowledged name goto =
    [ low name [ edge ~goto:(name ^ "_high") (up |> pin_lo sda) z; edge ~goto:"not_acknowledged" (always |> rises scl |> pin_hi sda) nop ]; loc (name ^ "_high") [ edge ~goto down first; cut ] ]
  in
  let start = z |> crc_init in
  { name = "xfp_monitor"
  ; locs =
      [ loc "idle" ~accepting:true ~watch:0 [ edge ~goto:"select_2_ms" (always |> falls desel) z ]
      ; loc "select_2_ms" ~prescale:Prescale.div8 [ edge ~goto:"start" (always |> falls sda |> pin_hi scl |> after ((2_000_000 / 200) - 3)) start; edge ~goto:"idle" (always |> rises desel) nop ]
      ; loc "bus_free_20_us" ~accepting:true [ edge ~goto:"start" (always |> falls sda |> pin_hi scl |> at_least 20_000) start; edge ~goto:"idle" (always |> rises desel |> at_least 10_000) nop ]
      ; loc "write_40_ms" ~prescale:Prescale.div512 ~accepting:true
          [ edge ~goto:"start" (always |> falls sda |> pin_hi scl |> after ((40_000_000 / 12_800) - 3)) start; edge ~goto:"idle" (always |> rises desel) nop ]
      ; loc "start" [ edge ~goto:"address_low" down first ]
      ]
      @ rest_of_byte ~push:false "address"
      @ [ low "address_ack" [ edge ~goto:"write_ack" (always |> flag Flag.match_b) nop; edge ~goto:"wrong_address" always nop ] ]
      @ acknowledged "write_ack" "memory_low"
      @ rest_of_byte "memory"
      @ [ compute "memory_ack" Op.[ mov (Reg 1) Rx ] ~goto:"memory_acked" ]
      @ acknowledged "memory_acked" "first_low"
      @ [ low "first_low" [ edge ~goto:"first_high" up shift ]
        ; (* a repeated START here: a read without the number of bytes *)
          loc "first_high" [ edge ~goto:"second_low" down z; edge ~goto:"is_checking_off" (always |> falls sda |> at_least 600) z ]
        ; compute "is_checking_off" Op.[ mov (Reg 2) (Const 0); cmp (R 3) (Const 0) ] ~cond:Zero ~goto:"again" ~otherwise:"number_of_bytes_missing"
        ]
      @ rest_of_byte "second"
      @ acknowledged "second_ack" "end_low"
      @ [ low "end_low" [ edge ~goto:"end_high" up z ]
        ; loc "end_high" [ edge ~goto:"is_checking_on" (always |> falls sda |> at_least 600) z; edge ~goto:"is_byte_118" (always |> rises sda |> at_least 600) z ]
        ; (* the byte before was the number of bytes; the check byte comes after them *)
          compute "is_checking_on" Op.[ add (Reg 0) Rx (Const 1); mov (Reg 2) (Const 1); cmp (R 3) (Const 0) ] ~cond:Zero ~goto:"checking_is_off" ~otherwise:"again"
        ; compute "is_byte_118" Op.[ cmp (R 1) (Const 118) ] ~cond:Zero ~goto:"set_checking" ~otherwise:"written"
        ; compute "set_checking" Op.[ and_ (Reg 3) Rx (Const 1) ] ~goto:"written"
        ; loc "written" [ edge ~goto:"write_40_ms" always (rx_push_commit ~partial:true nop) ]
        ; loc "again" [ edge ~goto:"read_low" down first ]
        ]
      @ rest_of_byte ~push:false "read"
      @ [ low "read_ack" [ edge ~goto:"read_acked" (always |> flag Flag.match_a) nop; edge ~goto:"wrong_address" always nop ] ]
      @ acknowledged "read_acked" "data_low"
      @ rest_of_byte "data"
      @ [ compute "data_ack" Op.[ sub (Reg 0) (R 0) (Const 1) ] ~goto:"host_answers"
        ; low "host_answers" [ edge ~goto:"host_wants_more" (up |> pin_lo sda) z; edge ~goto:"host_has_all" up z ]
        ; loc "host_wants_more" [ edge ~goto:"data_low" down first; cut ]
        ; loc "host_has_all" [ edge ~goto:"stop_low" down z; cut ]
        ; low "stop_low" [ edge ~goto:"stop_high" up z ]
        ; loc "stop_high" [ edge ~goto:"has_check_byte" (always |> rises sda |> at_least 600) z ]
        ; compute "has_check_byte" Op.[ cmp (R 2) (Const 0) ] ~cond:Zero ~goto:"good" ~otherwise:"all_bytes"
        ; compute "all_bytes" Op.[ cmp (R 0) (Const 0) ] ~cond:Zero ~goto:"crc" ~otherwise:"wrong_length"
        ; loc "crc" [ edge ~goto:"good" (always |> flag Flag.crc_good) nop; edge ~goto:"wrong_crc" always nop ]
        ; loc "good" [ edge ~goto:"bus_free_20_us" always (rx_push_commit ~partial:true nop) ]
        ; (* after a violation: until the next STOP or the end of the selection *)
          loc "lost" ~watch:0 [ edge ~goto:"idle" (always |> pin_hi desel) nop; edge ~goto:"bus_free_20_us" (always |> rises sda |> pin_hi scl) z ]
        ]
      @ List.map [ "start_or_stop_in_a_byte"; "not_acknowledged"; "wrong_address"; "number_of_bytes_missing"; "checking_is_off"; "wrong_length"; "wrong_crc" ] ~f:error
  }
;;

(* ---- the module, from the MSA ---- *)

(** CRC-8 of SMBus 2.0: x^8 + x^2 + x + 1. *)
let crc bytes = List.fold bytes ~init:0 ~f:(fun c b -> Fn.apply_n_times ~n:8 (fun c -> if c land 0x80 <> 0 then ((c lsl 1) lxor 0x107) land 0xFF else c lsl 1) (c lxor b))

let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let memory a = if a = 128 then 0x06 else if a = 129 then 0x90 else a land 0x7F

type xfp =
  { mutable now : int
  ; mutable p : int
  ; mutable t_scl : int
  ; mutable t_sda : int
  ; mutable t_stop : int
  ; mutable t_select : int
  ; mutable t_ready : int (** no answer before this *)
  ; mutable n : int (** clocks in this byte *)
  ; mutable sr : int
  ; mutable got : int list (** written since the START, the last one first *)
  ; mutable address : int
  ; mutable count : int
  ; mutable checking : bool
  ; mutable mode : [ `Off | `Listen | `Send of int list ]
  ; mutable pull : (int * bool) list
  ; mutable low : bool
  ; mutable release_scl : int
  ; mutable broken : string list
  ; mutable seen : string list
  }

(** [stretch]: how long the module holds SCL low before the data (at most 500 us). [flip]: a bit of the CRC. The board pulls Mod_DeSel up. *)
let xfp ?(stretch = 0) ?(flip = 0) () =
  let s =
    { now = 0; p = 7; t_scl = 0; t_sda = 0; t_stop = -1_000_000; t_select = 0; t_ready = 0; n = 0; sr = 0; got = []; address = 0; count = 0; checking = false; mode = `Off; pull = []; low = false
    ; release_scl = 0; broken = []; seen = [] }
  in
  let say fmt = Printf.ksprintf (fun x -> s.broken <- x :: s.broken) fmt and saw fmt = Printf.ksprintf (fun x -> s.seen <- x :: s.seen) fmt in
  let least name since n = if s.now - since < n then say "%s %d ns" name (s.now - since) in
  let later v = s.pull <- s.pull @ [ s.now + 300, v ] in
  let device ~out ~oe =
    s.now <- s.now + cycle;
    (match s.pull with (t, v) :: rest when s.now >= t -> s.low <- v; s.pull <- rest | _ -> ());
    let host = (out land oe) lor (lnot oe land 0xFF) in
    let p = host land (if s.low then lnot (bit sda) else -1) land if s.now < s.release_scl then lnot (bit scl) else -1 in
    let was = s.p in
    s.p <- p land 7;
    let rise x = has p x && not (has was x) and fall x = (not (has p x)) && has was x in
    if fall desel then (s.t_select <- s.now; saw "select");
    if rise desel then (least "STOP to deselect" s.t_stop 10_000; saw "deselect");
    if has p scl && has was scl
    then (
      if fall sda
      then (
        saw "S";
        if has p desel then say "START without select" else least "select to START" s.t_select 2_000_000;
        (match s.mode with `Off -> least "bus free" s.t_stop 20_000 | _ -> least "START set-up" s.t_scl 600);
        s.mode <- (if s.now >= s.t_ready then `Listen else `Off);
        s.got <- []; s.n <- 0);
      if rise sda
      then (
        saw "P";
        least "STOP set-up" s.t_scl 600;
        s.t_stop <- s.now;
        (match List.rev s.got with
         | 0xA0 :: a :: (_ :: _ as d) -> if a = 118 then s.checking <- List.hd_exn d land 1 = 1; s.t_ready <- s.now + 40_000_000
         | _ -> ());
        s.mode <- `Off));
    if rise scl
    then (
      least "SCL low" s.t_scl 1300;
      s.t_scl <- s.now;
      s.n <- s.n + 1;
      if s.n <= 8 then s.sr <- ((s.sr lsl 1) lor Bool.to_int (has p sda)) land 0xFF else (match s.mode with `Send _ when has p sda && List.length s.got = 2 -> s.mode <- `Listen; s.got <- [ 0xA1 ] | _ -> ()));
    if fall scl
    then (
      if has was sda && has p sda || s.n > 0 then least "SCL high" s.t_scl 600 else least "START hold" s.t_sda 600;
      s.t_scl <- s.now;
      let ninth = s.n = 9 in
      if ninth then s.n <- 0;
      let data b k = (b lsr (7 - k)) land 1 = 0 in
      match s.mode with
      | `Off -> ()
      | `Listen when s.n = 8 && not (List.equal Int.equal s.got [ 0xA1 ] ) ->
        saw "%02x" s.sr;
        s.got <- s.sr :: s.got;
        (match List.rev s.got with
         | [ 0xA0 ] -> later true
         | [ 0xA0; a ] -> s.address <- a; s.count <- -1; later true
         | [ 0xA0; _; n ] -> s.count <- n; later true
         | [ 0xA1 ] ->
           later true;
           if s.checking && s.count < 0 then say "no number of bytes";
           let d = List.init (if s.checking then Int.max 0 s.count else 128) ~f:(fun k -> memory (s.address + k)) in
           s.mode <- `Send (if s.checking then d @ [ crc (s.address :: s.count :: d) lxor flip ] else d);
           s.got <- [];
           s.release_scl <- 0
         | l -> say "bytes %s" (hex l); s.mode <- `Off)
      | `Listen -> if ninth then later false
      | `Send d ->
        if s.n = 8 && List.is_empty s.got
        then ()
        else if ninth && List.is_empty s.got
        then (
          (* the address is acknowledged: the first data bit *)
          s.got <- [ 0; 0 ];
          if stretch > 0 then s.release_scl <- s.now + stretch;
          later (match d with b :: _ -> data b 0 | [] -> false))
        else if s.n = 8
        then (later false; s.mode <- `Send (List.drop d 1))
        else later (match d with b :: _ -> data b s.n | [] -> false));
    if Bool.( <> ) (has p sda) (has was sda) then s.t_sda <- s.now;
    p
  in
  s, device
;;

let read ?(wait = 0) n ending = ((wait, false) :: [ 0xA0, false; 0x80, false; n, true; again, false; 0xA1, false ]) @ List.init (n + 1) ~f:(fun k -> 0, k = n) @ [ ending, false ]
let plain_read n ending = [ 0, false; 0xA0, false; 0x80, true; again, false; 0xA1, false ] @ List.init n ~f:(fun k -> 0, k = n - 1) @ [ ending, false ]
let checking_on = [ 0, false; 0xA0, false; 118, false; 1, true; stop, false ]
let script = plain_read 2 stop @ checking_on @ read ~wait:wait_40_ms 2 check_crc @ read 2 (check_crc lor deselect)

let run ?stretch ?flip ?(tx = script) ?(ms = 46) t =
  let s, device = xfp ?stretch ?flip () in
  let spec = reader t in
  let l = Fast.load ~host:host_settings ~setup:(fun h -> Spex_test.Harness.set h.i.host.open_drain 3) spec in
  drive ~recover:(index spec "give_up") l ~device ~tx ~cycles:(us (ms * 1000)), s
;;

let fast = { hold = 12; low = 56; high = 32; free = us 21 }
let base = { hold = us 1; low = us 5; high = us 4; free = us 50 }
let slow = { hold = us 1; low = us 59; high = us 40; free = us 100 }
let or_none = function [] -> "none" | l -> String.concat ~sep:" " (List.rev l)
let log_of r = or_none (List.rev_map r.log ~f:(fun e -> e.loc))

let%expect_test "Drive: a plain read, checking on, two reads with the check byte" =
  let all =
    [ "400 kHz", (fun () -> run fast); "100 kHz", (fun () -> run base); "10 kHz, module holds SCL for 400 us", (fun () -> run ~stretch:400_000 ~ms:75 slow); "wrong CRC", (fun () -> run ~flip:1 base)
    ; "no wait after the write", (fun () -> run ~tx:(checking_on @ read 2 (check_crc lor deselect)) ~ms:6 base) ]
  in
  Fast.pmap (List.map all ~f:fst) ~f:(fun name -> let r, s = (List.Assoc.find_exn all name ~equal:String.equal) () in name, s.seen, s.broken, r.rx, log_of r)
  |> List.iter ~f:(fun (name, seen, broken, rx, log) -> printf "%s: module saw %s; host got %s; log: %s; broken: %s\n" name (or_none seen) (hex rx) log (or_none broken));
  [%expect {|
    400 kHz: module saw select S a0 80 S a1 P S a0 76 01 P S a0 80 02 S a1 P S a0 80 02 S a1 P deselect; host got 80 06 90 76 01 80 02 06 90 60 80 02 06 90 60; log: none; broken: none
    100 kHz: module saw select S a0 80 S a1 P S a0 76 01 P S a0 80 02 S a1 P S a0 80 02 S a1 P deselect; host got 80 06 90 76 01 80 02 06 90 60 80 02 06 90 60; log: none; broken: none
    10 kHz, module holds SCL for 400 us: module saw select S a0 80 S a1 P S a0 76 01 P S a0 80 02 S a1 P S a0 80 02 S a1 P deselect; host got 80 06 90 76 01 80 02 06 90 60 80 02 06 90 60; log: none; broken: none
    wrong CRC: module saw select S a0 80 S a1 P S a0 76 01 P S a0 80 02 S a1 P P deselect; host got 80 06 90 76 01; log: wrong_crc; broken: none
    no wait after the write: module saw select S a0 76 01 P S P deselect; host got 76 01; log: not_acknowledged; broken: none
    |}]
;;

let%expect_test "the model notices wrong hosts" =
  Fast.pmap [ "SCL low 1.2 us", { fast with low = 36 }; "SCL high 0.5 us", { fast with high = 20 }; "bus free 15 us", { fast with free = us 15 } ] ~f:(fun (name, t) ->
    let _, s = run ~tx:(plain_read 2 stop @ plain_read 2 stop) ~ms:3 t in
    name, or_none (List.dedup_and_sort s.broken ~compare:String.compare))
  |> List.iter ~f:(fun (name, b) -> printf "%s: %s\n" name b);
  [%expect {|
    SCL low 1.2 us: SCL low 1200 ns
    SCL high 0.5 us: START hold 500 ns
    bus free 15 us: bus free 15400 ns
    |}]
;;

let%expect_test "Drive, read by sigrok" =
  in_temp (fun dir ->
    Fast.pmap [ "400 kHz", fast, 46; "100 kHz", base, 46; "10 kHz", slow, 75 ] ~f:(fun (name, t, ms) ->
      let r, _ = run ~ms t in
      let d f filter n = sigrok ~ns:100 ~dir ((7, 4000) :: r.levels) ~names:[ "scl"; "sda"; "desel" ] ~decoder:f ~filter (String.prefix name 3 ^ n) in
      (* the plain read alone: the xfp decoder takes the first byte read for address 0, which holds the identifier too *)
      let p, _ = run ~ms:9 ~tx:(plain_read 2 stop) t in
      let x = sigrok ~ns:100 ~dir ((7, 4000) :: p.levels) ~names:[ "scl"; "sda"; "desel" ] ~decoder:"i2c:scl=scl:sda=sda,xfp" ~filter:"xfp=fieldnames-and-values" (String.prefix name 3 ^ "x") in
      name, d "i2c:scl=scl:sda=sda" "i2c=addr-data" "i", x)
    |> List.iter ~f:(fun (name, a, x) ->
      let short = List.filter_map a ~f:(fun l -> match String.rsplit2 l ~on:':' with Some (_, v) -> Some (String.strip v) | None -> if String.is_prefix l ~prefix:"Start" then Some "S" else if String.equal l "Stop" then Some "P" else if String.equal l "NACK" then Some "N" else None) in
      printf "%s: %s; its xfp decoder, plain read: %s\n" name (String.concat ~sep:" " short) (String.concat ~sep:" | " x)));
  [%expect {|
    400 kHz: S 50 80 S 50 06 90 N P S 50 76 01 P S 50 80 02 S 50 06 90 60 N P S 50 80 02 S 50 06 90 60 N P; its xfp decoder, plain read: Module identifier: XFP | Signal Conditioner Control: 90
    100 kHz: S 50 80 S 50 06 90 N P S 50 76 01 P S 50 80 02 S 50 06 90 60 N P S 50 80 02 S 50 06 90 60 N P; its xfp decoder, plain read: Module identifier: XFP | Signal Conditioner Control: 90
    10 kHz: S 50 80 S 50 06 90 N P S 50 76 01 P S 50 80 02 S 50 06 90 60 N P S 50 80 02 S 50 06 90 60 N P; its xfp decoder, plain read: Module identifier: XFP | Signal Conditioner Control: 90
    |}]
;;

(* ---- Check ---- *)

type fault =
  | Short_free
  | No_count
  | Wrong_crc

(** The sequence of the plan as a wave, and the moment of the planted fault. Times in ns; [low] and [high] of SCL, [free] between STOP and START. *)
let wave ?fault ~low ~high ~free ?(select = 2_010_000) ?(wait = 40_100_000) ?(release = 11_000) () =
  let w = ref [] and now = ref 0 and at = ref 0 and level = ref 1 in
  let is f = match fault, f with Some Short_free, Short_free | Some No_count, No_count | Some Wrong_crc, Wrong_crc -> true | _ -> false in
  let p ?(d = 0) ~c ~a ns = w := ((c lsl scl) lor (a lsl sda) lor (d lsl desel), ns) :: !w; now := !now + ns in
  let hold = Int.min 1000 (low / 4) in
  let clock a = p ~c:0 ~a:!level hold; p ~c:0 ~a (low - hold); p ~c:1 ~a high; level := a in
  let byte ?(ack = 0) b = for k = 7 downto 0 do clock ((b lsr k) land 1) done; clock ack in
  let start () = p ~c:1 ~a:0 high; level := 0 in
  let restart () = clock 1; start () in
  let stop ns = clock 0; p ~c:1 ~a:1 ns; level := 1 in
  let data = [ 6; 0x90 ] in
  let read ?(count = true) ?(flip = 0) () =
    start (); byte 0xA0; byte 0x80;
    if count then byte 2;
    if not count then at := !now + low + high;
    restart (); byte 0xA1; List.iter data ~f:byte; byte ~ack:1 (crc (0x80 :: 2 :: data) lxor flip)
  in
  p ~d:1 ~c:1 ~a:1 20_000;
  p ~c:1 ~a:1 select;
  (* without the check byte *)
  start (); byte 0xA0; byte 0x80; restart (); byte 0xA1; byte 6; byte ~ack:1 0x90; stop free;
  start (); byte 0xA0; byte 118; byte 1; stop wait;
  read ();
  stop (if is Short_free then 10_000 else free);
  if is Short_free then at := !now;
  read ~count:(not (is No_count)) ~flip:(Bool.to_int (is Wrong_crc)) ();
  if is Wrong_crc then at := !now + low + high;
  stop release;
  p ~d:1 ~c:1 ~a:1 20_000;
  List.rev !w, !at
;;

let good = [ 0x80; 2; 6; 0x90; crc [ 0x80; 2; 6; 0x90 ] ]
let got = [ 0x80; 6; 0x90; 118; 1 ] @ good @ good
let recover = index monitor "lost"

let%expect_test "Check: correct traffic" =
  let m = Fast.load ~host:host_settings monitor in
  silent ~recover "400 kHz, the smallest times" m (fst (wave ~low:1700 ~high:800 ~free:20_000 ~select:2_000_000 ~wait:40_000_000 ~release:10_000 ())) ~rx:got;
  silent ~recover "base, 100 kHz" m (fst (wave ~low:5000 ~high:5000 ~free:50_000 ())) ~rx:got;
  silent ~recover "10 kHz" m (fst (wave ~low:50_000 ~high:50_000 ~free:200_000 ())) ~rx:got;
  [%expect {|
    host warning: xfp_monitor: pin 0 is not watched for 11 cycles between stop_high and wrong_length
    host warning: xfp_monitor: pin 0 is not watched for 8 cycles between first_high and number_of_bytes_missing
    host warning: xfp_monitor: pin 0 is not watched for 9 cycles between end_high and checking_is_off
    host warning: xfp_monitor: pin 1 is not watched for 11 cycles between stop_high and wrong_length
    host warning: xfp_monitor: pin 1 is not watched for 7 cycles between data_high and host_answers
    host warning: xfp_monitor: pin 1 is not watched for 7 cycles between memory_high and memory_acked
    host warning: xfp_monitor: pin 1 is not watched for 8 cycles between first_high and number_of_bytes_missing
    host warning: xfp_monitor: pin 1 is not watched for 9 cycles between end_high and checking_is_off
    host warning: xfp_monitor: pin 2 is not watched for 11 cycles between stop_high and wrong_length
    host warning: xfp_monitor: pin 2 is not watched for 8 cycles between first_high and number_of_bytes_missing
    host warning: xfp_monitor: pin 2 is not watched for 9 cycles between end_high and checking_is_off
    silent: 400 kHz, the smallest times (5 phases)
    silent: base, 100 kHz (5 phases)
    silent: 10 kHz (5 phases)
    |}]
;;

let%expect_test "Check: the three faults of plans.txt" =
  let m = Fast.load ~host:host_settings monitor in
  let w ?fault () = wave ?fault ~low:5000 ~high:5000 ~free:50_000 () in
  let fault = faults ~recover m ~base:(fst (w ())) in
  let f, at = w ~fault:Short_free () in
  fault "1. 10 us between STOP and START" ~faulty:f ~at ~want:("UNEXPECTED", "bus_free_20_us") ();
  let f, at = w ~fault:No_count () in
  fault "2. the number of bytes is left out" ~faulty:f ~at ~within:400 ~want:("TIMEOUT", "number_of_bytes_missing") ();
  let f, at = w ~fault:Wrong_crc () in
  fault "3. one wrong bit in the CRC-8" ~faulty:f ~at ~within:600 ~want:("TIMEOUT", "wrong_crc") ();
  [%expect {|
    host warning: xfp_monitor: pin 0 is not watched for 11 cycles between stop_high and wrong_length
    host warning: xfp_monitor: pin 0 is not watched for 8 cycles between first_high and number_of_bytes_missing
    host warning: xfp_monitor: pin 0 is not watched for 9 cycles between end_high and checking_is_off
    host warning: xfp_monitor: pin 1 is not watched for 11 cycles between stop_high and wrong_length
    host warning: xfp_monitor: pin 1 is not watched for 7 cycles between data_high and host_answers
    host warning: xfp_monitor: pin 1 is not watched for 7 cycles between memory_high and memory_acked
    host warning: xfp_monitor: pin 1 is not watched for 8 cycles between first_high and number_of_bytes_missing
    host warning: xfp_monitor: pin 1 is not watched for 9 cycles between end_high and checking_is_off
    host warning: xfp_monitor: pin 2 is not watched for 11 cycles between stop_high and wrong_length
    host warning: xfp_monitor: pin 2 is not watched for 8 cycles between first_high and number_of_bytes_missing
    host warning: xfp_monitor: pin 2 is not watched for 9 cycles between end_high and checking_is_off
    traffic without a fault: nothing logged
    fault: 1. 10 us between STOP and START                            caught at 5 of 5 phases: UNEXPECTED in bus_free_20_us
    fault: 2. the number of bytes is left out                         caught at 5 of 5 phases: TIMEOUT in number_of_bytes_missing
    fault: 3. one wrong bit in the CRC-8                              caught at 5 of 5 phases: TIMEOUT in wrong_crc
    |}]
;;
