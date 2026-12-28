(* SDI-12 (WO-4.2 held-out exercise, 2026-12-07).
   The oracle is written from the SDI-12 specification as remembered, not from the
   specs: one data line, 1200 baud, 7 data bits LSB first, even parity, 1 stop bit,
   negative logic (marking, a 1, is the low level; spacing, a 0, the high level: the
   start bit is high, the stop bit low); the data recorder wakes the sensors with a break
   (spacing for at least 12 ms), then marking for at least 8.33 ms before the command's
   first character; a command ends with '!'; the sensor's response starts within 15 ms
   of the end of the command's last stop bit and ends with CR LF; characters of a message
   are at most 1.66 ms apart (stop bit end to next start bit) [Memory: SDI-12 v1.4
   sections 4 and 7; not re-read]. Time: [ub] cycles per bit (the engine at /8, [u]
   ticks per bit); the millisecond limits are scaled by the bit time (833.33 us).
   Measured (2026-12-07): the recorder's break (12.45 ms), marking (9.00 ms) and command
   decode at the oracle; it releases the line, takes the sensor's response into the RX
   FIFO and raises the IRQ once per response; a parity error in the response is a
   TIMEOUT in "rpar" (the good characters before it stay in the RX FIFO) and no response
   a TIMEOUT in "wait". The monitor pushes each transaction (command and response) and
   raises the IRQ at its end, without driving the pin; one planted fault per run, each
   logged once and the next transaction still read: a 10 ms break (UNEXPECTED in "brk"),
   6 ms of marking (UNEXPECTED in "mrk"), a parity error in the command (TIMEOUT in
   "cpar"), 2.5 ms between command characters (TIMEOUT in "cgap"), no response and a
   response after 20 ms (TIMEOUT in "rwait", at 5481 against 5472 predicted: '!''s stop
   centre plus 15 ms plus half a bit, to within a /8 tick and the synchroniser).
   Found on the way: after a violation the monitor took every later character's start
   bit for a short break (a cascade of UNEXPECTED); a high run of up to 9.5 bits (the
   longest inside a character) now returns to idle quietly.
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: recorder: positive-logic start bit; no break; half the marking; the line not
   released after the command; a high stop bit; parity not checked; no response
   timeout; no IRQ at the end (survived at first: the test drained the RX FIFO at the end
   whatever the IRQ; it now counts the IRQs). Monitor: no break minimum; no marking
   minimum; odd parity; no gap limit in the command; '!' not found; twice the response
   window; data bits sampled at the bit edge. *)

open! Base
open! Stdio
open Spex
module H = Harness

let pin = 0
let prescale = Layout.Prescale.div8
let u = 10 (* ticks per bit *)
let ub = 8 * u (* cycles per bit *)
let ms x = Float.to_int (x /. 0.83333 *. Float.of_int u) (* ticks for x ms *)
let brk = ms 12.5 (* the recorder's; the monitor's minimum is 12 ms *)
let mark = ms 9. (* minimum 8.33 ms *)
let resp = ms 15.
let gap = ms 1.66 + (u / 2) (* from the stop bit's centre *)
let str l = String.concat (List.map l ~f:(fun c -> if c = 13 then "<CR>" else if c = 10 then "<LF>" else String.of_char (Char.of_int_exn c)))

(* ---- the oracle ---- *)

let parity c = Int.popcount (c land 0x7F) land 1

(* the line levels of one character: start (high), 7 data bits, even parity, stop (low);
   a 1 is low *)
let char_bits ?(bad_parity = false) c =
  let p = parity c lxor if bad_parity then 1 else 0 in
  [ 1 ] @ List.init 7 ~f:(fun i -> 1 - ((c lsr i) land 1)) @ [ 1 - p; 0 ]
;;

let level v n = List.init n ~f:(fun _ -> v)
let chars ?(bad = -1) ?(gap = 0) s = List.concat_mapi s ~f:(fun i c -> List.concat_map (char_bits ~bad_parity:(i = bad) c) ~f:(fun v -> level v ub) @ level 0 gap)

(* decode: breaks (high for 12 ms or more), the marking after them, characters (sampled
   at bit centres; parity and stop checked), and the gaps between characters *)
let decode levels =
  let a = Array.of_list levels in
  let n = Array.length a in
  let out = ref [] in
  let msec c = Float.of_int c /. Float.of_int ub *. 0.83333 in
  let i = ref 0 in
  let last_stop = ref (-1) in
  let line = Buffer.create 16 in
  let flush () =
    if Buffer.length line > 0
    then (
      out := Printf.sprintf "  chars %s" (Buffer.contents line) :: !out;
      Buffer.clear line)
  in
  while !i < n - 1 do
    if a.(!i) = 0 && a.(!i + 1) = 1
    then (
      let s = !i + 1 in
      let j = ref s in
      while !j < n && a.(!j) = 1 do
        Int.incr j
      done;
      let high = !j - s in
      if high >= ub * 10
      then (
        flush ();
        let k = ref !j in
        while !k < n && a.(!k) = 0 do
          Int.incr k
        done;
        out := Printf.sprintf "break %.2f ms, marking %.2f ms" (msec high) (msec (!k - !j)) :: !out;
        last_stop := -1;
        i := !k - 2)
      else (
        let bit k = if s + (k * ub) + (ub / 2) < n then a.(s + (k * ub) + (ub / 2)) else 0 in
        let c = List.foldi (List.init 7 ~f:(fun k -> 1 - bit (k + 1))) ~init:0 ~f:(fun k acc b -> acc lor (b lsl k)) in
        let p = 1 - bit 8 in
        if !last_stop >= 0 && s - !last_stop > ub * 4
        then (
          flush ();
          out := Printf.sprintf "  (%.2f ms of marking)" (msec (s - !last_stop)) :: !out)
        else if !last_stop >= 0 && Float.(msec (Int.( - ) s !last_stop) > 1.66)
        then Buffer.add_string line (Printf.sprintf "[gap %.2f ms]" (msec (s - !last_stop)));
        Buffer.add_string line (str [ c ]);
        if p <> parity c then Buffer.add_string line "[parity!]";
        if bit 9 <> 0 then Buffer.add_string line "[stop!]";
        last_stop := s + (10 * ub);
        i := s + (10 * ub) - 2));
    Int.incr i
  done;
  flush ();
  List.rev !out
;;

(* the host's coding: a TX FIFO byte is the character with its parity in bit 7, inverted *)
let host_byte c = lnot (c lor (parity c lsl 7)) land 0xFF
let host_char b = lnot b land 0x7F
let host_parity_ok b = Int.popcount (lnot b land 0xFF) land 1 = 0

(* ---- Drive: the data recorder, with a sensor in the testbench ---- *)

let record ?(v2 = false) ?(delay = ms 10.) ?(bad = -1) ?(response = "0\r\n") command =
    let t = H.create () in
    let spec = (if v2 then Protocols.sdi12_recorder_v2 else Protocols.sdi12_recorder ~lf:false) ~prescale ~pin ~u ~brk ~mark ~resp ~gap () in
    if v2 then H.load_v2 t spec Protocols.sdi12_recorder_v2_host else H.load t spec;
    H.set t.i.host.recover_loc 0;
    H.set t.i.host.rx_wm 31;
    let levels = ref [] in
    (* the sensor: answers [delay] ticks after the recorder releases the line *)
    let reply = ref [] and released = ref false in
    t.device
    <- (fun ~out ~oe ->
         let v =
           if oe land 1 = 1
           then (
             released := false;
             out land 1)
           else (
             if not !released
             then (
               released := true;
               reply := level 0 (8 * delay) @ chars ~bad (List.map (String.to_list response) ~f:Char.to_int));
             match !reply with
             | x :: rest ->
               reply := rest;
               x
             | [] -> 0)
         in
         levels := v :: !levels;
         0xFE lor v);
    H.start t ();
    let t0 = t.cycle in
    H.feed t (List.map (String.to_list command) ~f:(fun c -> host_byte (Char.to_int c)));
    let got = ref [] and log = ref [] and irqs = ref 0 in
    while t.cycle - t0 < 600 * ub do
      if not (H.getb t.o.status.irq)
      then H.cycle t
      else if not (H.getb t.o.status.vlog_empty)
      then log := !log @ H.drain_vlog t
      else (
        Int.incr irqs;
        if v2 then printf "  IRQ with %d of the %d cycles of the last stop bit still to come\n" (List.length !reply) ub;
        got := !got @ H.drain_rx t;
        H.pulse t t.i.host.irq_ack 1)
    done;
    let at_irq = List.length !got in
    got := !got @ H.drain_rx t;
    List.iter (decode (List.rev !levels)) ~f:print_endline;
    printf "  IRQs: %d (%d characters read at an IRQ)\n" !irqs at_irq;
    printf
      "  RX FIFO: %s%s\n"
      (str (List.map !got ~f:host_char))
      (if List.for_all !got ~f:host_parity_ok then "" else " (a parity error)");
    List.iter (!log @ H.drain_vlog t) ~f:(fun v ->
      printf "  %s at cycle %d in %s\n" (H.kind_name v.kind) (v.ts - t0) (List.nth_exn spec.locs v.loc).name)
;;

let%expect_test "SDI-12 data recorder (Drive): break, command, the sensor's response" =
  let run ?delay ?bad ?response command = record ?delay ?bad ?response command in
  run "0!";
  run "0M!" ~response:"00012\r\n";
  (* faults in the sensor: a parity error in its second character; no response *)
  run "0I!" ~response:"013ABC\r\n" ~bad:1;
  run "1!" ~delay:(ms 40.);
  [%expect {|
    break 12.47 ms, marking 9.00 ms
      chars 0!
      (10.00 ms of marking)
      chars 0<CR><LF>
      IRQs: 1 (3 characters read at an IRQ)
      RX FIFO: 0<CR><LF>
    break 12.47 ms, marking 9.00 ms
      chars 0M!
      (10.00 ms of marking)
      chars 00012<CR><LF>
      IRQs: 1 (7 characters read at an IRQ)
      RX FIFO: 00012<CR><LF>
    break 12.47 ms, marking 9.00 ms
      chars 0I!
      (10.00 ms of marking)
      chars 01[parity!]
      IRQs: 0 (0 characters read at an IRQ)
      RX FIFO: 0
      TIMEOUT at cycle 7000 in rpar
    break 12.47 ms, marking 9.00 ms
      chars 1!
      IRQs: 0 (0 characters read at an IRQ)
      RX FIFO:
      TIMEOUT at cycle 5112 in wait
    |}]
;;

let%expect_test "SDI-12 data recorder v2: the response ends at LF (flag 15)" =
  record ~v2:true "0!";
  record ~v2:true "0M!" ~response:"00012\r\n";
  record ~v2:true "0M!" ~response:"00012";
  record ~v2:true "0I!" ~response:"013ABC\r\n" ~bad:1;
  [%expect {|
      IRQ with 29 of the 80 cycles of the last stop bit still to come
    break 12.47 ms, marking 9.00 ms
      chars 0!
      (10.00 ms of marking)
      chars 0<CR><LF>
      IRQs: 1 (3 characters read at an IRQ)
      RX FIFO: 0<CR><LF>
      IRQ with 29 of the 80 cycles of the last stop bit still to come
    break 12.47 ms, marking 9.00 ms
      chars 0M!
      (10.00 ms of marking)
      chars 00012<CR><LF>
      IRQs: 1 (7 characters read at an IRQ)
      RX FIFO: 00012<CR><LF>
    break 12.47 ms, marking 9.00 ms
      chars 0M!
      (10.00 ms of marking)
      chars 00012
      IRQs: 0 (0 characters read at an IRQ)
      RX FIFO: 00012
      TIMEOUT at cycle 9584 in rgap
    break 12.47 ms, marking 9.00 ms
      chars 0I!
      (10.00 ms of marking)
      chars 01[parity!]
      IRQs: 0 (0 characters read at an IRQ)
      RX FIFO: 0
      TIMEOUT at cycle 7000 in rpar
    |}]
;;

(* ---- Check ---- *)

let monitor ?(v2 = false) wave =
  let t = H.create () in
  let spec = (if v2 then Protocols.sdi12_monitor_v2 else Protocols.sdi12_monitor) ~prescale ~pin ~u ~brk_min:(ms 12.) ~mark_min:(ms 8.33) ~resp:(resp + (u / 2)) ~gap () in
  t.device <- (fun ~out:_ ~oe:_ -> 0xFE);
  (if v2
   then H.load_v2 t spec Protocols.sdi12_monitor_v2_host
   else (
     H.load t spec;
     H.set t.i.host.match_addr 0x6F));
  H.set t.i.host.recover_loc 0;
  H.set t.i.host.rx_wm 12; (* the FIFO holds 16 bytes *)
  let w = ref wave in
  let t0 = t.cycle in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       match !w with
       | d :: rest ->
         w := rest;
         0xFE lor d
       | [] -> 0xFE);
  H.start t ~role:Layout.Role.check ();
  let got = ref [] and log = ref [] in
  let total = List.length wave + (40 * ub) in
  while t.cycle - t0 < total do
    if not (H.getb t.o.status.irq)
    then H.cycle t
    else if not (H.getb t.o.status.vlog_empty)
    then log := !log @ H.drain_vlog t
    else (
      got := !got @ [ H.drain_rx t ];
      H.pulse t t.i.host.irq_ack 1)
  done;
  List.iter !got ~f:(fun m -> printf "transaction %s\n" (str (List.map m ~f:(fun b -> if v2 then b land 0x7F else host_char b))));
  List.iter (!log @ H.drain_vlog t) ~f:(fun v ->
    printf "  %s at cycle %d in %s\n" (H.kind_name v.kind) (v.ts - t0) (List.nth_exn spec.locs v.loc).name);
  printf "  monitor drove the pin: %b\n" (H.get t.o.pins_oe <> 0)
;;

let codes s = List.map (String.to_list s) ~f:Char.to_int
let ticks_c x = 8 * x

let txn ?(brk_ms = 13.) ?(mark_ms = 9.) ?(delay_ms = 10.) ?bad ?cgap ?rgap cmd rsp =
  level 1 (ticks_c (ms brk_ms))
  @ level 0 (ticks_c (ms mark_ms))
  @ chars ?bad ?gap:cgap (codes cmd)
  @ level 0 (ticks_c (ms delay_ms))
  @ chars ?gap:rgap (codes rsp)
  @ level 0 (20 * ub)
;;

let%expect_test "SDI-12 monitor (Check): transactions, then planted faults" =
  let lead = level 0 (4 * ub) in
  monitor (lead @ txn "0!" "0\r\n" @ txn "0M!" "00012\r\n" ~cgap:(ub / 2) ~rgap:ub);
  (* one fault per run, each followed by a good transaction: a break of 10 ms; marking of
     6 ms; a parity error in the command; 2.5 ms between command characters; no
     response; a response after 20 ms *)
  let good = txn "0!" "0\r\n" in
  monitor (lead @ txn ~brk_ms:10. "0!" "0\r\n" @ good);
  monitor (lead @ txn ~mark_ms:6. "0!" "0\r\n" @ good);
  monitor (lead @ txn ~bad:1 "0I!" "013ABC\r\n" @ good);
  monitor (lead @ txn ~cgap:(ticks_c (ms 2.5)) "0M!" "00012\r\n" @ good);
  monitor (lead @ level 1 (ticks_c (ms 13.)) @ level 0 (ticks_c (ms 9.)) @ chars (codes "1!") @ level 0 (60 * ub) @ good);
  monitor (lead @ txn ~delay_ms:20. "0!" "0\r\n" @ good);
  [%expect {|
    transaction 0!0<CR><LF>
    transaction 0M!00012<CR><LF>
      monitor drove the pin: false
    transaction 0!0<CR><LF>
      UNEXPECTED at cycle 1282 in brk
      monitor drove the pin: false
    transaction 0!0<CR><LF>
      UNEXPECTED at cycle 2146 in mrk
      monitor drove the pin: false
    transaction 00!0<CR><LF>
      TIMEOUT at cycle 4009 in cpar
      monitor drove the pin: false
    transaction 00!0<CR><LF>
      TIMEOUT at cycle 3393 in cgap
      monitor drove the pin: false
    transaction 1!0!0<CR><LF>
      TIMEOUT at cycle 5481 in rwait
      monitor drove the pin: false
    transaction 0!0!0<CR><LF>
      TIMEOUT at cycle 5481 in rwait
      monitor drove the pin: false
    |}]
;;

let%expect_test "SDI-12 monitor v2 (Check): one character location set, the end at LF" =
  let lead = level 0 (4 * ub) in
  let good = txn "0!" "0\r\n" in
  let monitor w = monitor ~v2:true w in
  monitor (lead @ good @ txn "0M!" "00012\r\n" ~cgap:(ub / 2) ~rgap:ub);
  (* the faults of the first monitor's test *)
  monitor (lead @ txn ~brk_ms:10. "0!" "0\r\n" @ good);
  monitor (lead @ txn ~mark_ms:6. "0!" "0\r\n" @ good);
  monitor (lead @ txn ~bad:1 "0I!" "013ABC\r\n" @ good);
  monitor (lead @ txn ~cgap:(ticks_c (ms 2.5)) "0M!" "00012\r\n" @ good);
  monitor (lead @ level 1 (ticks_c (ms 13.)) @ level 0 (ticks_c (ms 9.)) @ chars (codes "1!") @ level 0 (60 * ub) @ good);
  monitor (lead @ txn ~delay_ms:20. "0!" "0\r\n" @ good);
  (* a response without LF: refused, where the first monitor ends it by the pause *)
  monitor (lead @ txn "0!" "012" @ good);
  [%expect {|
    transaction 0!0<CR><LF>
    transaction 0M!00012<CR><LF>
      monitor drove the pin: false
    transaction 0!0<CR><LF>
      UNEXPECTED at cycle 1282 in brk
      monitor drove the pin: false
    transaction 0!0<CR><LF>
      UNEXPECTED at cycle 2146 in mrk
      monitor drove the pin: false
    transaction 00!0<CR><LF>
      TIMEOUT at cycle 4009 in par
      monitor drove the pin: false
    transaction 00!0<CR><LF>
      TIMEOUT at cycle 3393 in gap
      monitor drove the pin: false
    transaction 1!0!0<CR><LF>
      TIMEOUT at cycle 5481 in rwait
      monitor drove the pin: false
    transaction 0!0!0<CR><LF>
      TIMEOUT at cycle 5481 in rwait
      monitor drove the pin: false
    transaction 0!0120!0<CR><LF>
      TIMEOUT at cycle 7553 in gap
      monitor drove the pin: false
    |}];
  (* every other character in the command, then in the response: none ends either *)
  let others = List.range 0 128 |> List.filter ~f:(fun c -> c <> 0x21 && c <> 0x0A) in
  let text = String.of_char_list (List.map others ~f:Char.of_int_exn) in
  let t cmd rsp =
    monitor (lead @ txn cmd rsp);
    let out = [%expect.output] in
    (* the RX watermark's IRQs cut the transaction into pieces: joined, they are all of it, and no violation follows *)
    let got = String.substr_replace_all out ~pattern:"\ntransaction " ~with_:"" in
    String.equal got (Printf.sprintf "transaction %s\n  monitor drove the pin: false\n" (str (codes (cmd ^ rsp))))
  in
  let a = t (text ^ "!") "0\r\n" in
  let b = t "0!" (text ^ "\n") in
  printf "%d other characters: whole transaction and no violation: in the command %b, in the response %b\n" (List.length others) a b;
  [%expect {| 126 other characters: whole transaction and no violation: in the command true, in the response true |}]
;;

let%expect_test "SDI-12 spec sizes and compiler warnings (40 MHz at /64: a bit = 521 ticks)" =
  let u = 521 and ms x = Float.to_int (x *. 40_000. /. 64.) in
  List.iter
    [ Protocols.sdi12_recorder ~prescale:Layout.Prescale.div64 ~pin ~u ~brk:(ms 12.5) ~mark:(ms 9.) ~resp:(ms 15.) ~gap:(ms 1.66 + (u / 2)) ()
    ; Protocols.sdi12_monitor ~prescale:Layout.Prescale.div64 ~pin ~u ~brk_min:(ms 12.) ~mark_min:(ms 8.33) ~resp:(ms 15. + (u / 2)) ~gap:(ms 1.66 + (u / 2)) ()
    ; Protocols.sdi12_recorder_v2 ~prescale:Layout.Prescale.div64 ~pin ~u ~brk:(ms 12.5) ~mark:(ms 9.) ~resp:(ms 15.) ~gap:(ms 1.66 + (u / 2)) ()
    ; Protocols.sdi12_monitor_v2 ~prescale:Layout.Prescale.div64 ~pin ~u ~brk_min:(ms 12.) ~mark_min:(ms 8.33) ~resp:(ms 15. + (u / 2)) ~gap:(ms 1.66 + (u / 2)) ()
    ]
    ~f:(fun (s : Spec.t) ->
      ignore (Spec.compile ~warn:ignore s : _ array);
      printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    sdi12_recorder: 11 locations, warnings []
    sdi12_monitor: 14 locations, warnings []
    sdi12_recorder_v2: 11 locations, warnings []
    sdi12_monitor_v2: 9 locations, warnings []
    |}]
;;
