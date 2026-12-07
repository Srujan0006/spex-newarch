(* PS/2 host to device (WO-4.2 batch 2, 2026-12-07).
   The oracle is a PS/2 device model written from the PS/2 protocol descriptions as remembered,
   not from the specs: CLK and DATA open drain; to send, the host holds CLK low for at least 100
   us, pulls DATA low and releases CLK (request to send); the device then makes 11 clock pulses
   (10 to 16.7 kHz); the host changes DATA while CLK is low and the device reads it as CLK rises:
   the start bit (0), 8 data bits LSB first, odd parity, the stop bit (1); then the device pulls
   DATA low (the ACK) through the 11th clock pulse and releases both [Memory: Adam Chapweske, The
   PS/2 Mouse/Keyboard Protocol; not re-read]. Time: cycles at 40 MHz, 40 per microsecond; the
   device clock 80 us (40 low, 40 high).
   Measured (2026-12-07): the host sends ed, 02 and ff to the device model with the request to
   send, odd parity and the stop bit, sees the device's ACK and raises one IRQ per byte; with no
   ACK it logs a TIMEOUT in "noack". The monitor reads the good run as "ed 02 (IRQs 2)", does not
   drive the pins, and logs bad parity ("par_bad"), a low stop bit ("stop_bad"), no ACK ("noack")
   and DATA changing while CLK is high (UNEXPECTED in "b_hi"); a 50 us inhibit is not taken as a
   request to send (only the following frame, 02, is read).
   Found on the way: the first framing had 10 pulses with the start bit clocked after the request
   to send; per the standard the request is the start bit's level, the device makes 11 pulses and
   ACKs after the 10th rise. A 2 ms request wait (80000 cycles) does not fit the 16-bit clock
   window: 60000 (1.5 ms) now.
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: host: inhibit 50 us; no request to send; even parity; MSB first; stop bit low; ACK not
   checked. Monitor: even parity; stop not checked; ACK not checked; DATA not watched while CLK
   high; MSB first; no IRQ; inhibit not timed (survived at first: no test had a short inhibit;
   the 50 us case was added after the 2-hour limit). *)

open! Base
open! Stdio
open Spex
module H = Harness

let clk, data = 0, 1
let u = 40
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let b v k = (v lsr k) land 1

(* ---- the device: waits for a request to send, then clocks 11 bits and ACKs ---- *)
type dev = { mutable prev : int; mutable clk_low_since : int; mutable rts : bool; mutable t0 : int; mutable bits : int list; mutable now : int; mutable seen : string list; mutable drive_data : bool; no_ack : bool }

let dev ?(no_ack = false) () = { prev = 3; clk_low_since = -1; rts = false; t0 = -1; bits = []; now = 0; seen = []; drive_data = false; no_ack }

let step d lv =
  (* the device's clock: 11 pulses of 80 us from t0 (low first half) *)
  let dclk = if d.t0 >= 0 && d.now >= d.t0 && d.now < d.t0 + (11 * 80 * u) then if (d.now - d.t0) % (80 * u) < 40 * u then 0 else 1 else 1 in
  let line = lv land (lnot 1 lor dclk) in
  let line = if d.drive_data then line land lnot 2 else line in
  let c = b line clk and dt = b line data in
  if d.t0 < 0
  then (
    if c = 0 && b d.prev clk = 1 then d.clk_low_since <- d.now;
    if c = 0 && dt = 0 && d.clk_low_since >= 0 && d.now - d.clk_low_since >= 100 * u then d.rts <- true;
    if c = 1 && b d.prev clk = 0 && d.rts then (d.t0 <- d.now + (50 * u); d.bits <- []));
  if d.t0 >= 0 && d.now >= d.t0
  then (
    let k = (d.now - d.t0) / (80 * u) and ph = (d.now - d.t0) % (80 * u) in
    (* read at each rise (pulses 1..10) *)
    if ph = 40 * u && k < 10 then d.bits <- d.bits @ [ dt ];
    (* after the 10th rise: the ACK through the 11th pulse *)
    (* after the 10th rise, while CLK is high: DATA low (the ACK) through the 11th pulse *)
    if k = 9 && ph = 60 * u
    then (
      let bs = d.bits in
      let x = List.foldi (List.sub bs ~pos:0 ~len:8) ~init:0 ~f:(fun i a y -> a lor (y lsl i)) in
      let par_ok = (Int.popcount x + List.nth_exn bs 8) land 1 = 1 in
      d.seen <- Printf.sprintf "received %02x (parity %s, stop %d)" x (if par_ok then "good" else "BAD") (List.nth_exn bs 9) :: d.seen;
      if not d.no_ack then d.drive_data <- true);
    if d.now = d.t0 + (11 * 80 * u) - 1
    then (d.drive_data <- false; d.t0 <- -1; d.rts <- false; d.clk_low_since <- -1));
  d.prev <- line;
  d.now <- d.now + 1;
  line
;;

(* the device reads 10 bits at the rises of pulses 1 to 10 (8 data, parity, stop) and ACKs
   through the 11th pulse *)

let%expect_test "PS/2 host to device (Drive): commands to a device model, then no ACK" =
  let run ?no_ack bytes =
    let t = H.create () in
    let spec = Protocols.ps2_host_send ~clk ~data ~u ~tstart:60000 ~tclk:(200 * u) in
    H.load t spec;
    H.set t.i.host.open_drain 3;
    H.set t.i.host.recover_loc 0;
    let d = dev ?no_ack () in
    t.device <- (fun ~out ~oe -> step d (H.pullups ~out ~oe));
    H.start t ();
    let irqs = ref 0 and log = ref [] in
    List.iter bytes ~f:(fun x ->
      H.push_tx t [ x ];
      let t0 = t.cycle in
      let fin = ref false in
      while (not !fin) && t.cycle - t0 < 60_000 do
        if not (H.getb t.o.status.irq) then H.cycle t
        else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
        else (Int.incr irqs; H.pulse t t.i.host.irq_ack 1; fin := true)
      done);
    printf "device: %s; IRQs %d\n" (String.concat ~sep:"; " (List.rev d.seen)) !irqs;
    List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name)
  in
  run [ 0xED; 0x02; 0xFF ];
  run ~no_ack:true [ 0xF4 ];
  [%expect {|
    device: received ed (parity good, stop 1); received 02 (parity good, stop 1); received ff (parity good, stop 1); IRQs 3
    device: received f4 (parity good, stop 1); IRQs 0
      TIMEOUT in noack
    |}]
;;

(* ---- Check: the bus built by the testbench ---- *)

let frame ?(inh = 120) ?(bad_parity = false) ?(stop = 1) ?(ack = true) ?(change_high = false) x =
  let bits = List.init 8 ~f:(fun i -> b x i) in
  let par = (1 - (Int.popcount x land 1)) lxor if bad_parity then 1 else 0 in
  let lv c dd = (c lsl clk) lor (dd lsl data) in
  (* inhibit 120 us, DATA low, release CLK 5 us later; the device's first fall 50 us after *)
  let pre = List.init (inh * u) ~f:(fun _ -> lv 0 1) @ List.init (5 * u) ~f:(fun _ -> lv 0 0) @ List.init (50 * u) ~f:(fun _ -> lv 1 0) in
  (* pulse k: low 40 us, the host setting bit k early in it, high 40 us (the start bit is the
     request to send: DATA low before the first pulse) *)
  let host_bits = bits @ [ par; stop ] in
  let pulses =
    List.concat_mapi host_bits ~f:(fun k hb ->
      let prev = if k = 0 then 0 else List.nth_exn host_bits (k - 1) in
      let lo = List.init (40 * u) ~f:(fun i -> lv 0 (if i < 2 * u then prev else hb)) in
      let hi = List.init (40 * u) ~f:(fun i -> lv 1 (if change_high && k = 4 && i > 20 * u then 1 - hb else hb)) in
      lo @ hi)
  in
  (* the ACK: DATA low through the 11th pulse *)
  let a = if ack then 0 else 1 in
  let ackp = List.init (40 * u) ~f:(fun _ -> lv 0 a) @ List.init (40 * u) ~f:(fun _ -> lv 1 a) in
  pre @ pulses @ ackp @ List.init (100 * u) ~f:(fun _ -> lv 1 1)
;;

let%expect_test "PS/2 host-to-device monitor (Check): bytes, then a parity error, a bad stop, no ACK, DATA changing while CLK is high" =
  let run wave =
    let t = H.create () in
    let spec = Protocols.ps2_h2d_monitor ~clk ~data ~u in
    H.load t spec;
    H.set t.i.host.recover_loc 0;
    H.set t.i.host.rx_wm 31;
    let w = ref (List.init (50 * u) ~f:(fun _ -> 3) @ wave) in
    let n = List.length !w in
    t.device <- (fun ~out:_ ~oe:_ -> match !w with d :: rest -> w := rest; d | [] -> 3);
    H.start t ~role:Layout.Role.check ();
    let got = ref [] and log = ref [] and irqs = ref 0 in
    let t0 = t.cycle in
    while t.cycle - t0 < n + 50 do
      if not (H.getb t.o.status.irq) then H.cycle t
      else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
      else (Int.incr irqs; got := !got @ H.drain_rx t; H.pulse t t.i.host.irq_ack 1)
    done;
    let n_irq = !irqs in
    printf "bytes: %s (IRQs %d)\n" (hex (!got @ H.drain_rx t)) n_irq;
    List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
    printf "  monitor drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
  in
  run (frame 0xED @ frame 0x02);
  run (frame ~bad_parity:true 0xED @ frame 0x02);
  run (frame ~stop:0 0xED @ frame 0x02);
  run (frame ~ack:false 0xED @ frame 0x02);
  run (frame ~change_high:true 0xED @ frame 0x02);
  (* an inhibit of 50 us is not a request to send: that frame is not taken *)
  run (frame ~inh:50 0xED @ frame 0x02);
  [%expect {|
    bytes: ed 02 (IRQs 2)
      monitor drove the pins: false
    bytes: ed 02 (IRQs 1)
      TIMEOUT in par_bad
      monitor drove the pins: false
    bytes: ed 02 (IRQs 1)
      TIMEOUT in stop_bad
      monitor drove the pins: false
    bytes: ed 02 (IRQs 1)
      TIMEOUT in noack
      monitor drove the pins: false
    bytes: 02 (IRQs 1)
      UNEXPECTED in b_hi
      monitor drove the pins: false
    bytes: 02 (IRQs 1)
      monitor drove the pins: false
    |}]
;;

let%expect_test "PS/2 host-to-device spec sizes" =
  List.iter [ Protocols.ps2_host_send ~clk ~data ~u ~tstart:60000 ~tclk:8000; Protocols.ps2_h2d_monitor ~clk ~data ~u ] ~f:(fun (s : Spec.t) ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    ps2_host_send: 14 locations, warnings []
    ps2_h2d_monitor: 16 locations, warnings []
    |}]
;;
