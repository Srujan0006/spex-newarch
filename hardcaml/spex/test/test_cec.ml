(* HDMI-CEC (WO-4.2 batch 2, 2026-12-07).
   The oracle is a follower model written from the HDMI 1.4 CEC supplement as remembered, not
   from the specs: one open-drain line pulled up; a start bit is low 3.7 ms (3.5 to 3.9) in a
   4.5 ms period (4.3 to 4.7); a data bit is low 0.6 ms for a 1 (0.4 to 0.8) and 1.5 ms for a
   0 (1.3 to 1.7) in a 2.4 ms period (2.05 to 2.75); followers sample at 1.05 ms; a frame is
   the start bit and blocks of 8 data bits MSB first, the EOM bit (1 in the last block) and
   the ACK bit: the initiator sends a 1 and a follower addressed directly acknowledges by
   holding the line low until about 1.5 ms (reading as 0); the header block is the
   initiator's and destination's logical addresses; after a frame the initiator leaves the
   line free for 7 bit periods before its next frame [Memory: HDMI 1.4 Supplement 1, CEC
   sections CEC 5 and CEC 9; not re-read]. Time: the runs use u = 4 cycles per microsecond
   (a 4 MHz engine clock) so that frames of 50 ms stay short; the specs at u = 40 are
   compiled in the sizes test (the /64 windows fit 16 bits).
   Measured (2026-12-07): follower 0 receives Image View On (40 04) and a 3-block frame with
   ACKs, data-bit lows 0.58 / 1.50 ms, periods 2.38 ms (/64 ticks at 4 MHz), the line free at
   least 17.7 ms before a start (7 bit periods: 16.8); a broadcast (4F) and a frame to address 5
   are NAKed (TIMEOUT in "nak", the rest of the frame dropped from the FIFO). The monitor reads
   two frames with their EOM and ACK bits (one IRQ each) and logs a 1.0 ms bit low (UNEXPECTED
   in "dl"), a 3.0 ms start (UNEXPECTED in "stl"), a 3.0 ms period (TIMEOUT in "dw") and a 1.8
   ms period (UNEXPECTED in "dw"), each time reading the next frame.
   Found on the way: after a NAK the initiator recovered straight into a new frame inside the
   ACK bit, and the rest of the NAKed frame went out as frames of its own (it now waits for the
   bit's end, drops the FIFO up to the marked byte, and leaves the line free); after a
   violation the monitor took each bit for a start (a start now needs 2.8 ms of high first).
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: initiator: a 1 low 1.5 ms; a 3.0 ms start; EOM never set; the ACK sense inverted; the
   rest not dropped after a NAK; a free time of 1 bit; LSB first. Monitor: the 1 window to 1.2
   ms; the start low not checked; an early fall allowed; no quiet before a start; EOM not
   pushed; no IRQ. *)

open! Base
open! Stdio
open Spex
module H = Harness

let d = 0
let u = 4
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let ms x = Float.to_int (x *. 1000. *. Float.of_int u)

(* ---- the follower at logical address [me] ---- *)
type fol = { me : int; mutable now : int; mutable prev : int; mutable fall : int; mutable low_from : int; mutable bits : int list; mutable in_frame : bool; mutable hold_until : int; mutable frames : string list; mutable lows : int list; mutable periods : int list; mutable last_rise : int; mutable cand : int; mutable gaps : int list }

let fol me = { me; now = 0; prev = 1; fall = -1; low_from = -1; bits = []; in_frame = false; hold_until = -1; frames = []; lows = []; periods = []; last_rise = -1; cand = -1; gaps = [] }

let finish f =
  if f.in_frame then (
    let b = Array.of_list f.bits in
    let nblk = Array.length b / 10 in
    let blk k = List.init 10 ~f:(fun i -> b.((10 * k) + i)) in
    let s =
      List.init nblk ~f:(fun k ->
        let l = blk k in
        let v = List.fold (List.take l 8) ~init:0 ~f:(fun a x -> (a lsl 1) lor x) in
        Printf.sprintf "%02x%s%s" v (if List.nth_exn l 8 = 1 then " EOM" else "") (if List.nth_exn l 9 = 0 then " ack" else " nak"))
    in
    f.frames <- f.frames @ [ String.concat ~sep:", " s ^ if Array.length b % 10 <> 0 then Printf.sprintf " (+%d bits)" (Array.length b % 10) else "" ];
    f.in_frame <- false;
    f.bits <- [])
;;

let fstep f host =
  let me_low = f.now < f.hold_until in
  let line = if me_low then 0 else host in
  if line = 0 && f.prev = 1 then (
    if f.fall >= 0 && f.in_frame then f.periods <- (f.now - f.fall) :: f.periods;
    f.fall <- f.now;
    f.low_from <- f.now;
    f.cand <- (if f.last_rise >= 0 then f.now - f.last_rise else -1);
    (* the ACK bit of a block addressed to me: hold the line to 1.5 ms *)
    let n = List.length f.bits in
    if f.in_frame && n % 10 = 9 && n >= 9 then (
      let dest = List.fold (List.sub f.bits ~pos:4 ~len:4) ~init:0 ~f:(fun a x -> (a lsl 1) lor x) in
      if dest = f.me then f.hold_until <- f.now + ms 1.5));
  if line = 1 && f.prev = 0 then (
    f.last_rise <- f.now;
    let len = f.now - f.low_from in
    if len >= ms 3.5 && len <= ms 3.9 then (finish f; if f.cand >= 0 then f.gaps <- f.cand :: f.gaps; f.in_frame <- true; f.bits <- []; f.periods <- [])
    else if f.in_frame && not me_low then f.lows <- len :: f.lows);
  (* the frame begins at the start bit's rise, so its own 1.05 ms point is never sampled *)
  if f.in_frame && f.now = f.fall + ms 1.05 then f.bits <- f.bits @ [ line ];
  if f.in_frame && f.fall >= 0 && f.now - f.fall > ms 5.0 && line = 1 then finish f;
  f.prev <- line;
  f.now <- f.now + 1;
  line
;;

let range l = match l with [] -> "-" | _ -> Printf.sprintf "%.2f to %.2f ms" (Float.of_int (List.fold l ~init:Int.max_value ~f:min) /. Float.of_int (1000 * u)) (Float.of_int (List.fold l ~init:0 ~f:max) /. Float.of_int (1000 * u))

(* ---- Drive ---- *)

let%expect_test "CEC initiator (Drive): Image View On to the TV, Active Source (broadcast: NAKed here), a frame to nobody, two frames pushed together" =
  let t = H.create () in
  let spec = Protocols.cec_initiator ~d ~u in
  H.load t spec;
  H.set t.i.host.open_drain 0b1;
  H.set t.i.host.recover_loc 0;
  let f = fol 0 in
  t.device <- (fun ~out ~oe -> fstep f (H.pullups ~out ~oe land 1));
  H.start t ();
  let frame ?(wait = true) bytes =
    List.iteri bytes ~f:(fun i x -> H.set t.i.host.tx_data x; H.set t.i.host.tx_mark (if i = List.length bytes - 1 then 1 else 0); H.pulse t t.i.host.tx_push 1);
    H.set t.i.host.tx_mark 0;
    if wait then H.cycles t (ms (4.5 +. (Float.of_int (List.length bytes) *. 24.) +. 25.))
  in
  frame [ 0x40; 0x04 ];
  frame [ 0x4F; 0x82; 0x10; 0x00 ];
  frame [ 0x45; 0x36 ];
  (* two frames pushed together: the second after the free time *)
  frame ~wait:false [ 0x40; 0x44; 0x41 ];
  frame [ 0x40; 0x45 ];
  H.cycles t (ms 80.);
  List.iter f.frames ~f:(printf "follower 0 saw: %s\n");
  printf "data-bit lows: %s; periods (start bit's excluded): %s; line free before a start: %s\n" (range f.lows) (range (List.filter f.periods ~f:(fun p -> p < ms 4.0))) (range f.gaps);
  List.iter (H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
  [%expect {|
    follower 0 saw: 40 ack, 04 EOM ack
    follower 0 saw: 4f nak
    follower 0 saw: 45 nak
    follower 0 saw: 40 ack, 44 ack, 41 EOM ack
    follower 0 saw: 40 ack, 45 EOM ack
    data-bit lows: 0.58 to 1.50 ms; periods (start bit's excluded): 2.38 to 2.38 ms; line free before a start: 17.67 to 99.00 ms
      TIMEOUT in nak
      TIMEOUT in nak
    |}]
;;

(* ---- Check ---- *)

(* line levels for a frame: (data byte, eom, ack bit) blocks; [lo1] / [lo0] / [per] override
   timing for bit index [at] (counted over all bits after the start bit) *)
let wave ?(start_lo = 3.7) ?(at = -1) ?lo1 ?lo0 ?per blocks =
  let bits = List.concat_map blocks ~f:(fun (b, eom, ack) -> List.init 8 ~f:(fun i -> (b lsr (7 - i)) land 1) @ [ eom; ack ]) in
  let seg low total = List.init (ms low) ~f:(fun _ -> 0) @ List.init (ms total - ms low) ~f:(fun _ -> 1) in
  seg start_lo 4.5
  @ List.concat_mapi bits ~f:(fun i x ->
    let o v dflt = if i = at then Option.value v ~default:dflt else dflt in
    seg (if x = 1 then o lo1 0.6 else o lo0 1.5) (o per 2.4))
  @ List.init (ms 10.) ~f:(fun _ -> 1)
;;

let check_run ?(v2 = false) wv =
  let t = H.create () in
  let spec = (if v2 then Protocols.cec_monitor_v2 else Protocols.cec_monitor) ~d ~u in
  if v2 then H.load_v2 t spec (Protocols.commit_host) else H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.set t.i.host.rx_wm 31;
  (* the line high before the first frame (a start needs 2.8 ms of it) *)
  let wv = List.init (ms 4.) ~f:(fun _ -> 1) @ wv in
  let w = ref wv in
  t.device <- (fun ~out:_ ~oe:_ -> match !w with x :: rest -> w := rest; x | [] -> 1);
  H.start t ~role:Layout.Role.check ();
  let got = ref [] and log = ref [] in
  let t0 = t.cycle and len = List.length wv in
  while t.cycle - t0 < len + 50 do
    if not (H.getb t.o.status.irq) then H.cycle t
    else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
    else (got := !got @ [ H.drain_rx t ]; H.pulse t t.i.host.irq_ack 1; H.cycle t)
  done;
  (* the host: (byte, EOM 0x80 / 0, ACK 0x80 / 0) per block *)
  List.iter !got ~f:(fun l ->
    let rec blocks = function
      | b :: e :: a :: rest -> Printf.sprintf "%02x%s%s" b (if e = 0x80 then " EOM" else "") (if a = 0 then " ack" else " nak") :: blocks rest
      | [] -> []
      | l -> [ Printf.sprintf "[%s]" (hex l) ]
    in
    printf "frame: %s\n" (String.concat ~sep:", " (blocks l)));
  let rest = H.drain_rx t in
  if not (List.is_empty rest) then printf "  left in the FIFO: %s\n" (hex rest);
  List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
  printf "  monitor drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
;;

let%expect_test "CEC monitor (Check): two frames, then a NAK, a 1.0 ms bit low, a 3.0 ms start, a 3.0 ms bit period, a 1.8 ms bit period" =
  let run = check_run ~v2:false in
  let f1 = [ 0x40, 0, 0; 0x04, 1, 0 ] and f2 = [ 0x4F, 0, 1; 0x82, 0, 1; 0x10, 0, 1; 0x00, 1, 1 ] in
  run (wave f1 @ wave f2);
  run (wave [ 0x45, 0, 1; 0x36, 1, 1 ] @ wave f1);
  run (wave ~at:1 ~lo1:1.0 f1 @ wave f1);
  run (wave ~start_lo:3.0 f1 @ wave f1);
  run (wave ~at:12 ~per:3.0 f1 @ wave f1);
  run (wave ~at:5 ~per:1.8 f1 @ wave f1);
  [%expect {|
    frame: 40 ack, 04 EOM ack
    frame: 4f nak, 82 nak, 10 nak, 00 EOM nak
      monitor drove the pins: false
    frame: 45 nak, 36 EOM nak
    frame: 40 ack, 04 EOM ack
      monitor drove the pins: false
    frame: 40 ack, 04 EOM ack
      UNEXPECTED in dl
      monitor drove the pins: false
    frame: 40 ack, 04 EOM ack
      UNEXPECTED in stl
      monitor drove the pins: false
    frame: 40 ack, 40 ack, 04 EOM ack
      TIMEOUT in dw
      monitor drove the pins: false
    frame: 40 ack, 04 EOM ack
      UNEXPECTED in dw
      monitor drove the pins: false
    |}]
;;

(* v2 (R5; 2026-12-11): no bytes of a broken frame. Planted bugs: mutation/mutate.py
   "rework: cec ..." *)
let%expect_test "CEC monitor v2 (frame commit): the same lines, and a bit fault in a second block" =
  let run = check_run ~v2:true in
  let f1 = [ 0x40, 0, 0; 0x04, 1, 0 ] and f2 = [ 0x4F, 0, 1; 0x82, 0, 1; 0x10, 0, 1; 0x00, 1, 1 ] in
  run (wave f1 @ wave f2);
  run (wave [ 0x45, 0, 1; 0x36, 1, 1 ] @ wave f1);
  run (wave ~at:1 ~lo1:1.0 f1 @ wave f1);
  run (wave ~start_lo:3.0 f1 @ wave f1);
  run (wave ~at:12 ~per:3.0 f1 @ wave f1);
  run (wave ~at:5 ~per:1.8 f1 @ wave f1);
  run (wave ~at:25 ~per:1.8 f2 @ wave f1);
  [%expect {|
    frame: 40 ack, 04 EOM ack
    frame: 4f nak, 82 nak, 10 nak, 00 EOM nak
      monitor drove the pins: false
    frame: 45 nak, 36 EOM nak
    frame: 40 ack, 04 EOM ack
      monitor drove the pins: false
    frame: 40 ack, 04 EOM ack
      UNEXPECTED in dl
      monitor drove the pins: false
    frame: 40 ack, 04 EOM ack
      UNEXPECTED in stl
      monitor drove the pins: false
    frame: 40 ack, 04 EOM ack
      TIMEOUT in dw
      monitor drove the pins: false
    frame: 40 ack, 04 EOM ack
      UNEXPECTED in dw
      monitor drove the pins: false
    frame: 40 ack, 04 EOM ack
      UNEXPECTED in dw
      monitor drove the pins: false
    |}]
;;

let%expect_test "CEC spec sizes (at 40 MHz)" =
  List.iter [ Protocols.cec_initiator ~d ~u:40; Protocols.cec_monitor ~d ~u:40; Protocols.cec_monitor_v2 ~d ~u:40 ] ~f:(fun (s : Spec.t) ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    cec_initiator: 15 locations, warnings []
    cec_monitor: 17 locations, warnings []
    cec_monitor_v2: 17 locations, warnings []
    |}]
;;
