(* SMBus with PEC (WO-4.2 batch 2, 2026-12-07).
   The oracle is written from the SMBus 2.0 / 3.x specification as remembered, not from the
   specs: I2C framing (START, 8 bits MSB first at SCL rising, ACK, STOP, repeated START); SCL
   10 to 100 kHz; tHIGH at most 50 us; a device that sees SCL low longer than tTIMEOUT (25 to
   35 ms) resets its interface; the PEC is a CRC-8 (x^8 + x^2 + x + 1, initial 0) over every
   byte of the transaction from the first address byte on (including a repeated START's
   address), sent last, ACKed in a write and NACKed by the host in a read; Write Byte is
   S addr+W A cmd A data A PEC A P, Read Byte S addr+W A cmd A Sr addr+R A data A PEC N P
   [Memory: SMBus specification 2.0 sections 3.1, 5.5; not re-read]. Time: cycles at
   40 MHz.
   Measured (2026-12-07): the existing I2C write controller (q = 100: 100 kHz) does SMBus Write
   Byte and Write Word with the host's PEC, which the target model finds good; it waits out a
   target's 300-cycle stretch after or before an ACK, and also a 30 ms stretch, past
   tTIMEOUT, without complaint: as an SMBus host it has no timeout (it ends the transfer
   normally afterwards). The new monitor pushes each transaction's bytes (the host finds the
   PEC good for Write Byte and for Read Byte with its repeated START, bad for a planted error)
   and logs SCL low 26 ms in a data bit (TIMEOUT in "lo") and in an ACK bit (TIMEOUT in "alo"),
   SCL high 60 us (TIMEOUT in "hi"); SCL low 20 ms is not a fault. After a violation the cut-off
   transaction's bytes stay in the FIFO ahead of the next (no flush; the host's PEC check
   fails on them).
   Found on the way: the target model's open-drain mask was 0 (OCaml: [*] binds like [lor]);
   the Check loop recomputed [List.length] of the wave every cycle, quadratic: runs of 1M
   cycles never finished (the same loop is in other batch 2 tests, harmless at their lengths).
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: monitor: a 35 ms timeout; the low phase at /64; tHIGH 500 us; LSB first; 7 bits
   after an ACK; no IRQ at STOP; the repeated START not seen; the ACK low not timed (survived
   at first: the long low was in a data bit; the ACK case is new). Controller: a stretch not
   waited for. *)

open! Base
open! Stdio
open Spex
module H = Harness

let scl, sda = 0, 1
let u = 40
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

let crc8 bytes =
  List.fold bytes ~init:0 ~f:(fun c b ->
    let c = ref (c lxor b) in
    for _ = 1 to 8 do c := if !c land 0x80 <> 0 then ((!c lsl 1) lxor 0x07) land 0xFF else (!c lsl 1) land 0xFF done;
    !c)
;;

(* ---- the target model: ACKs its address and every written byte; reports bytes, the PEC
   check and the longest SCL low / high within a transaction ---- *)
type tgt = { addr : int; mutable prev : int; mutable bits : int list; mutable bytes : int list; mutable in_tx : bool; mutable ack : bool; mutable now : int; mutable since : int; mutable longest_low : int; mutable longest_high : int; mutable log : string list; stretch_at : int; stretch : int; after_ack : bool; mutable stretched : bool; mutable stretch_until : int }

let tgt ?(stretch_at = -1) ?(stretch = 0) ?(after_ack = true) addr = { addr; after_ack; prev = 3; bits = []; bytes = []; in_tx = false; ack = false; now = 0; since = 0; longest_low = 0; longest_high = 0; log = []; stretch_at; stretch; stretched = false; stretch_until = -1 }

let tstep m host =
  (* open drain: the target pulls SDA low for an ACK, SCL low while it stretches *)
  let mask = (if m.ack then lnot (1 lsl sda) else -1) land if m.now < m.stretch_until then lnot (1 lsl scl) else -1 in
  let lv = host land mask in
  let c = (lv lsr scl) land 1 and d = (lv lsr sda) land 1 and pc = (m.prev lsr scl) land 1 and pd = (m.prev lsr sda) land 1 in
  if c <> pc && m.in_tx then (
    let len = m.now - m.since in
    if pc = 0 then m.longest_low <- max m.longest_low len else m.longest_high <- max m.longest_high len;
    m.since <- m.now);
  if c = 1 && pc = 1 && d <> pd && not m.ack then (
    if d = 0 then (if m.in_tx then m.log <- m.log @ [ "Sr" ] else m.log <- m.log @ [ "S" ]; m.in_tx <- true; m.since <- m.now; m.bits <- [])
    else if m.in_tx then (
      let b = m.bytes in
      let pec_ok = match List.rev b with pec :: rest -> crc8 (List.rev rest) = pec | [] -> false in
      m.log <- m.log @ [ Printf.sprintf "%s P (PEC %s)" (hex b) (if pec_ok then "good" else "bad") ];
      m.in_tx <- false; m.bytes <- []; m.bits <- []));
  if c = 1 && pc = 0 && m.in_tx then (if not m.ack then m.bits <- m.bits @ [ d ]);
  if c = 0 && pc = 1 && m.in_tx then (
    if m.ack then (
      m.ack <- false;
      if m.after_ack && List.length m.bytes = m.stretch_at && not m.stretched then (m.stretched <- true; m.stretch_until <- m.now + m.stretch))
    else if List.length m.bits = 8 then (
      let b = List.fold m.bits ~init:0 ~f:(fun a x -> (a lsl 1) lor x) in
      m.bits <- [];
      m.bytes <- m.bytes @ [ b ];
      m.ack <- true;
      if (not m.after_ack) && List.length m.bytes = m.stretch_at && not m.stretched then (m.stretched <- true; m.stretch_until <- m.now + m.stretch)));
  m.prev <- lv;
  m.now <- m.now + 1;
  lv
;;

(* ---- Drive: the I2C write controller as an SMBus host ---- *)

let%expect_test "SMBus Write Byte and Write Word with PEC (Drive: the I2C write controller at 100 kHz)" =
  let run ?stretch_at ?stretch ?after_ack bytes =
    let t = H.create () in
    let spec = Protocols.i2c_controller_write ~scl ~sda ~q:100 in
    H.load t spec;
    H.set t.i.host.open_drain 0b11;
    H.set t.i.host.recover_loc (Spec.index_of spec "nack");
    let m = tgt ?stretch_at ?stretch ?after_ack 0x0B in
    t.device <- (fun ~out ~oe -> tstep m (H.pullups ~out ~oe));
    H.start t ();
    let all = bytes @ [ crc8 bytes ] in
    H.push_tx t all;
    H.cycles t (50_000 + Option.value stretch ~default:0);
    printf "loc %s\n" (List.nth_exn spec.locs (H.get t.o.status.cur_loc)).name;
    printf "bus: %s; longest SCL low %d us, high %.1f us\n" (String.concat ~sep:" " m.log) (m.longest_low / u) (Float.of_int m.longest_high /. Float.of_int u);
    List.iter (H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name)
  in
  run [ 0x16; 0x3C; 0x12 ];
  run [ 0x16; 0x21; 0x34; 0x12 ];
  (* the target holds SCL low 30 ms after the command byte: past tTIMEOUT *)
  (* the target stretches SCL 300 cycles after the command byte's ACK, then before its ACK *)
  run ~stretch_at:2 ~stretch:300 [ 0x16; 0x3C; 0x12 ];
  run ~stretch_at:2 ~stretch:300 ~after_ack:false [ 0x16; 0x3C; 0x12 ];
  (* 30 ms after the ACK: past tTIMEOUT *)
  run ~stretch_at:2 ~stretch:(30_000 * u) [ 0x16; 0x3C; 0x12 ];
  [%expect {|
    loc idle
    bus: S 16 3c 12 a4 P (PEC good); longest SCL low 5 us, high 5.0 us
    loc idle
    bus: S 16 21 34 12 e8 P (PEC good); longest SCL low 5 us, high 5.0 us
    loc idle
    bus: S 16 3c 12 a4 P (PEC good); longest SCL low 7 us, high 5.0 us
    loc idle
    bus: S 16 3c 12 a4 P (PEC good); longest SCL low 7 us, high 5.0 us
    loc idle
    bus: S 16 3c 12 a4 P (PEC good); longest SCL low 30000 us, high 5.0 us
    |}]
;;

(* ---- Check ---- *)

(* I2C levels, one per cycle (SCL bit 0, SDA bit 1), quarter period [q] *)
let q = 100
let lv c d = (c lsl scl) lor (d lsl sda)
let rep n x = List.init n ~f:(fun _ -> x)
let start = rep q (lv 1 1) @ rep q (lv 1 0) @ rep q (lv 0 0)
let stop = rep q (lv 0 0) @ rep q (lv 1 0) @ rep q (lv 1 1)
let rstart = rep q (lv 0 1) @ rep q (lv 1 1) @ rep q (lv 1 0) @ rep q (lv 0 0)
let bit ?(low = q) ?(high = 2 * q) b = rep low (lv 0 b) @ rep high (lv 1 b) @ rep q (lv 0 b)
let byte ?(ack = 0) ?long_low ?long_high ?ack_low x = List.concat (List.init 8 ~f:(fun i -> bit ?low:(if i = 3 then long_low else None) ?high:(if i = 5 then long_high else None) ((x lsr (7 - i)) land 1))) @ bit ?low:ack_low ack

let write_byte ?(bad_pec = false) ?long_low ?long_high ?ack_low ~cmd ~data () =
  let pec = crc8 [ 0x16; cmd; data ] lxor if bad_pec then 1 else 0 in
  start @ byte 0x16 @ byte ?long_low ?long_high ?ack_low cmd @ byte data @ byte pec @ stop @ rep (4 * q) (lv 1 1)
;;

let read_byte ~cmd ~data =
  let pec = crc8 [ 0x16; cmd; 0x17; data ] in
  start @ byte 0x16 @ byte cmd @ rstart @ byte 0x17 @ byte data @ byte ~ack:1 pec @ stop @ rep (4 * q) (lv 1 1)
;;

let check_run ?(v2 = false) wv =
  let t = H.create () in
  let spec = (if v2 then Protocols.smbus_monitor_v2 else Protocols.smbus_monitor) ~scl ~sda ~u in
  if v2 then H.load_v2 t spec (Protocols.smbus_v2_host) else H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.set t.i.host.rx_wm 31;
  let w = ref wv in
  t.device <- (fun ~out:_ ~oe:_ -> match !w with x :: rest -> w := rest; x | [] -> 3);
  H.start t ~role:Layout.Role.check ();
  let got = ref [] and log = ref [] in
  let t0 = t.cycle and len = List.length wv in
  while t.cycle - t0 < len + 50 do
    if not (H.getb t.o.status.irq) then H.cycle t
    else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
    else (got := !got @ [ H.drain_rx t ]; H.pulse t t.i.host.irq_ack 1; H.cycle t)
  done;
  (* the host's PEC check over each transaction's bytes *)
  List.iter !got ~f:(fun b ->
    let pec_ok = match List.rev b with pec :: rest -> crc8 (List.rev rest) = pec | [] -> false in
    printf "transaction: %s (PEC %s)\n" (hex b) (if pec_ok then "good" else "bad"));
  let rest = H.drain_rx t in
  if not (List.is_empty rest) then printf "  left in the FIFO: %s\n" (hex rest);
  List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
  printf "  monitor drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
;;

let%expect_test "SMBus monitor (Check): Write Byte, Read Byte, then a bad PEC, SCL low 26 ms, SCL high 60 us, SCL low 26 ms at an ACK, SCL low 20 ms" =
  let run = check_run ~v2:false in
  let good = write_byte ~cmd:0x3C ~data:0x12 () in
  run (rep 400 (lv 1 1) @ good @ read_byte ~cmd:0x0D ~data:0x5A);
  run (rep 400 (lv 1 1) @ write_byte ~bad_pec:true ~cmd:0x3C ~data:0x12 () @ good);
  run (rep 400 (lv 1 1) @ write_byte ~long_low:(26_000 * u) ~cmd:0x3C ~data:0x12 () @ good);
  run (rep 400 (lv 1 1) @ write_byte ~long_high:(60 * u) ~cmd:0x3C ~data:0x12 () @ good);
  (* SCL low 26 ms in an ACK bit *)
  run (rep 400 (lv 1 1) @ write_byte ~ack_low:(26_000 * u) ~cmd:0x3C ~data:0x12 () @ good);
  (* SCL low 20 ms: within tTIMEOUT, not a fault *)
  run (rep 400 (lv 1 1) @ write_byte ~long_low:(20_000 * u) ~cmd:0x3C ~data:0x12 () @ good);
  [%expect {|
    transaction: 16 3c 12 a4 (PEC good)
    transaction: 16 0d 17 5a 3f (PEC good)
      monitor drove the pins: false
    transaction: 16 3c 12 a5 (PEC bad)
    transaction: 16 3c 12 a4 (PEC good)
      monitor drove the pins: false
    transaction: 16 16 3c 12 a4 (PEC bad)
      TIMEOUT in lo
      monitor drove the pins: false
    transaction: 16 16 3c 12 a4 (PEC bad)
      TIMEOUT in hi
      monitor drove the pins: false
    transaction: 16 3c 16 3c 12 a4 (PEC bad)
      TIMEOUT in alo
      monitor drove the pins: false
    transaction: 16 3c 12 a4 (PEC good)
    transaction: 16 3c 12 a4 (PEC good)
      monitor drove the pins: false
    |}]
;;

(* v2 (R5, R7; 2026-12-11): only transactions with a good PEC may reach the host, and a
   STOP or a repeated START inside a byte is a violation (SMBus: a STOP follows an ACK bit).
   Planted bugs: mutation/mutate.py "rework: smbus ..." *)
let%expect_test "SMBus monitor v2 (PEC on chip, commit): the same lines, then a STOP and a START inside a byte" =
  let run = check_run ~v2:true in
  let good = write_byte ~cmd:0x3C ~data:0x12 () in
  let lead = rep 400 (lv 1 1) in
  run (lead @ good @ read_byte ~cmd:0x0D ~data:0x5A);
  run (lead @ write_byte ~bad_pec:true ~cmd:0x3C ~data:0x12 () @ good);
  run (lead @ write_byte ~long_low:(26_000 * u) ~cmd:0x3C ~data:0x12 () @ good);
  run (lead @ write_byte ~long_high:(60 * u) ~cmd:0x3C ~data:0x12 () @ good);
  run (lead @ write_byte ~ack_low:(26_000 * u) ~cmd:0x3C ~data:0x12 () @ good);
  run (lead @ write_byte ~long_low:(20_000 * u) ~cmd:0x3C ~data:0x12 () @ good);
  printf "-- a STOP, then a START, after 3 bits of the command byte\n";
  let part = start @ byte 0x16 @ bit 1 @ bit 0 @ bit 1 in
  run (lead @ part @ stop @ rep (4 * q) (lv 1 1) @ good);
  run (lead @ part @ rstart @ byte 0x16 @ byte (crc8 [ 0x16; 0x16 ]) @ stop @ rep (4 * q) (lv 1 1) @ good);
  [%expect {|
    transaction: 16 3c 12 a4 (PEC good)
    transaction: 16 0d 17 5a 3f (PEC good)
      monitor drove the pins: false
    transaction: 16 3c 12 a4 (PEC good)
      TIMEOUT in pec_bad
      monitor drove the pins: false
    transaction: 16 3c 12 a4 (PEC good)
      TIMEOUT in lo
      monitor drove the pins: false
    transaction: 16 3c 12 a4 (PEC good)
      TIMEOUT in hi
      monitor drove the pins: false
    transaction: 16 3c 12 a4 (PEC good)
      TIMEOUT in alo
      monitor drove the pins: false
    transaction: 16 3c 12 a4 (PEC good)
    transaction: 16 3c 12 a4 (PEC good)
      monitor drove the pins: false
    -- a STOP, then a START, after 3 bits of the command byte
    transaction: 16 3c 12 a4 (PEC good)
      TIMEOUT in cut
      monitor drove the pins: false
    transaction: 16 3c 12 a4 (PEC good)
      TIMEOUT in cut
      monitor drove the pins: false
    |}]
;;

let%expect_test "SMBus spec size" =
  List.iter [ Protocols.smbus_monitor ~scl ~sda ~u; Protocols.smbus_monitor_v2 ~scl ~sda ~u ] ~f:(fun s ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    smbus_monitor: 7 locations, warnings []
    smbus_monitor_v2: 12 locations, warnings []
    |}]
;;
