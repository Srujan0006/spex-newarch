(* DShot600 (WO-4.2 held-out exercise, 2026-12-07).
   The oracle is written from the DShot description as remembered, not from the specs: a
   frame is 16 bits MSB first, an 11-bit throttle value (0 disarmed, 1-47 commands,
   48-2047 throttle), a telemetry request bit and a 4-bit checksum, the XOR of the three
   nibbles of the first 12 bits; each bit is a high pulse then low in a bit period of
   1.67 us at DShot600, the pulse 1.25 us for a 1 and 0.625 us for a 0; frames are
   separated by the line held low [Memory: Betaflight / BLHeli DShot descriptions; not
   re-read]. Time: cycles at 40 MHz: a period of 67 cycles (597 kbit/s), pulses of 50
   and 25.
   Measured (2026-12-07): the command source's frames decode at the oracle with good
   CRCs, every pulse exactly 25 or 50 cycles, every period 67, and 120 cycles plus the
   last bit's low part between frames pushed back to back (the R3 mark ends each frame).
   The monitor's RX lane decodes the frames (NRZ, resynchronised at each edge, sampled
   half a bit after it) and checks the CRC in residual mode (x^4 + 1); the IRQ rises per
   frame; the monitor does not drive the pin. One planted fault per run, each logged
   once: a bad CRC (TIMEOUT in "bad"), a 1 pulse of 40 cycles (UNEXPECTED in "hi"), 30
   cycles between frames (UNEXPECTED in "gap"; the early frame is dropped, the next one
   read).
   Found on the way: entry actions cannot command a lane (the compiler refuses), so GO
   is on the edges into "wait" / "ready"; after a violation the monitor re-armed the lane
   inside the bad frame (a second violation), so it now waits for [gap_min] cycles of
   low line, timed from the last change (from the last rise it passed inside a 0 bit).
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: source: 1 and 0 pulses swapped; LSB first; the mark ignored (frames run
   together); the period a cycle long; half the gap. Lane: CRC poly x^4 + x + 1; LSB
   first. Monitor: CRC not checked; a 1 pulse of any width; no gap check; no IRQ per
   frame; the idle wait reset only on rises. *)

open! Base
open! Stdio
open Spex
module H = Harness

let pin = 0
let period = 67
let t1h = 50
let t0h = 25

(* ---- the oracle ---- *)

let packet ?(bad_crc = false) ~throttle ~telem () =
  let v = (throttle lsl 1) lor telem in
  let crc = (v lxor (v lsr 4) lxor (v lsr 8)) land 0xF in
  let crc = if bad_crc then crc lxor 1 else crc in
  (v lsl 4) lor crc
;;

let bytes p = [ p lsr 8; p land 0xFF ]

(* the line for a frame, then [gap] cycles low; [high] overrides the pulse of bit i *)
let wave ?(high = []) ?(gap = 200) p =
  List.concat_mapi (List.init 16 ~f:(fun i -> (p lsr (15 - i)) land 1)) ~f:(fun i b ->
    let h = Option.value (List.Assoc.find high ~equal:Int.equal i) ~default:(if b = 1 then t1h else t0h) in
    List.init period ~f:(fun j -> if j < h then 1 else 0))
  @ List.init gap ~f:(fun _ -> 0)
;;

let runs levels =
  List.fold levels ~init:[] ~f:(fun acc v ->
    match acc with
    | (l, n) :: rest when l = v -> (l, n + 1) :: rest
    | _ -> (v, 1) :: acc)
  |> List.rev
;;

(* decode: each high run is a bit (a 1 if longer than the midpoint of the two pulse
   widths); a low run longer than a bit period ends a frame *)
let decode levels =
  let out = ref [] in
  let bits = ref [] and highs = ref [] and periods = ref [] and last = ref 0 in
  let finish gap =
    if not (List.is_empty !bits)
    then (
      let bs = List.rev !bits in
      let p = List.fold bs ~init:0 ~f:(fun a b -> (a lsl 1) lor b) in
      let v = p lsr 4 in
      let ok = (v lxor (v lsr 4) lxor (v lsr 8)) land 0xF = p land 0xF in
      let mm l =
        if List.is_empty l then "-" else Printf.sprintf "%d..%d" (List.fold l ~init:Int.max_value ~f:Int.min) (List.fold l ~init:0 ~f:Int.max)
      in
      let h0 = mm (List.filter !highs ~f:(fun h -> h < (t0h + t1h) / 2))
      and h1 = mm (List.filter !highs ~f:(fun h -> h >= (t0h + t1h) / 2))
      and pr = mm !periods in
      out
      := Printf.sprintf
           "%d bits: throttle %d telemetry %d CRC %s; 0 pulses %s, 1 pulses %s, periods %s, then %s low"
           (List.length bs)
           (v lsr 1)
           (v land 1)
           (if ok then "good" else "BAD")
           h0 h1 pr
           gap
         :: !out;
      bits := [];
      highs := [];
      periods := [])
  in
  (* the pin reads its pull-up until the engine first drives it: skip that run *)
  let r = match runs levels with (1, _) :: rest -> rest | r -> r in
  List.iter r ~f:(fun (l, n) ->
    if l = 1
    then (
      bits := (if n >= (t0h + t1h) / 2 then 1 else 0) :: !bits;
      highs := n :: !highs;
      last := n)
    else if n + !last > period * 2
    then finish (Printf.sprintf "%d cycles" n)
    else (
      if !last > 0 then periods := (n + !last) :: !periods;
      last := 0));
  finish "-";
  List.rev !out
;;

(* ---- Drive ---- *)

let%expect_test "DShot600 command source (Drive): frames pushed back to back" =
  let t = H.create () in
  H.load t (Protocols.dshot_tx ~pin ~t0h ~t1h ~period ~gap:120);
  let levels = ref [] in
  t.device
  <- (fun ~out ~oe ->
       levels := H.pin_level ~out ~oe pin :: !levels;
       H.pullups ~out ~oe);
  H.start t ();
  List.iter [ 0, 0; 1046, 0; 2047, 1; 48, 1 ] ~f:(fun (throttle, telem) -> H.push_frame t (bytes (packet ~throttle ~telem ())));
  H.cycles t 6000;
  List.iter (decode (List.rev !levels)) ~f:print_endline;
  [%expect {|
    16 bits: throttle 0 telemetry 0 CRC good; 0 pulses 25..25, 1 pulses -, periods 67..67, then 162 cycles low
    16 bits: throttle 1046 telemetry 0 CRC good; 0 pulses 25..25, 1 pulses 50..50, periods 67..67, then 162 cycles low
    16 bits: throttle 2047 telemetry 1 CRC good; 0 pulses -, 1 pulses 50..50, periods 67..67, then 137 cycles low
    16 bits: throttle 48 telemetry 1 CRC good; 0 pulses 25..25, 1 pulses 50..50, periods 67..67, then 1371 cycles low
    |}]
;;

(* ---- Check ---- *)

let monitor wave =
  let t = H.create () in
  let spec = Protocols.dshot_monitor ~pin ~t0h ~t1h ~tol:5 ~pmin:62 ~pmax:72 ~gap_min:60 () in
  t.device <- (fun ~out:_ ~oe:_ -> 0xFE);
  H.load t spec;
  Layout.Lane_cfg.iter2 t.H.i.host.lane0 (Protocols.dshot_lane_cfg ~pin ~period) ~f:H.set;
  H.set t.i.host.recover_loc 0;
  H.set t.i.host.rx_wm 31;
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
  let frames = ref [] and log = ref [] in
  let total = List.length wave + 300 in
  while t.cycle - t0 < total do
    if not (H.getb t.o.status.irq)
    then H.cycle t
    else if not (H.getb t.o.status.vlog_empty)
    then log := !log @ H.drain_vlog t
    else (
      frames := H.drain_rx t :: !frames;
      H.pulse t t.i.host.irq_ack 1)
  done;
  let rest = H.drain_rx t in
  List.iter (List.rev !frames) ~f:(fun f ->
    printf
      "at an IRQ: %s\n"
      (String.concat
         ~sep:", "
         (List.map (List.chunks_of f ~length:2) ~f:(function
            | [ a; b ] ->
              let p = (a lsl 8) lor b in
              Printf.sprintf "throttle %d telemetry %d" (p lsr 5) ((p lsr 4) land 1)
            | _ -> "an odd byte"))));
  if not (List.is_empty rest) then printf "  left in the RX FIFO: %d bytes\n" (List.length rest);
  List.iter (!log @ H.drain_vlog t) ~f:(fun v ->
    printf "  %s at cycle %d in %s\n" (H.kind_name v.kind) (v.ts - t0) (List.nth_exn spec.locs v.loc).name);
  printf "  monitor drove the pin: %b\n" (H.get t.o.pins_oe <> 0)
;;

let%expect_test "DShot600 monitor (Check): frames, then planted faults" =
  let f ?bad_crc ?high ?gap throttle = wave ?high ?gap (packet ?bad_crc ~throttle ~telem:0 ()) in
  let lead = List.init 100 ~f:(fun _ -> 0) in
  monitor (lead @ f 0 @ f 1046 @ f 2047 @ wave (packet ~throttle:48 ~telem:1 ()));
  (* one fault per run, each followed by a good frame: a bad CRC; a 1 pulse of 40 cycles
     (bit 3); a frame whose next frame starts after 30 cycles low *)
  monitor (lead @ f ~bad_crc:true 1046 @ f 300);
  monitor (lead @ f ~high:[ 3, 40 ] 1046 @ f 300);
  monitor (lead @ f ~gap:30 1046 @ f 300 @ f 301);
  [%expect {|
    at an IRQ: throttle 0 telemetry 0
    at an IRQ: throttle 1046 telemetry 0
    at an IRQ: throttle 2047 telemetry 0
    at an IRQ: throttle 48 telemetry 1
      monitor drove the pin: false
    at an IRQ: throttle 1046 telemetry 0, throttle 300 telemetry 0
      TIMEOUT at cycle 1175 in bad
      monitor drove the pin: false
    at an IRQ: throttle 1174 telemetry 0, throttle 300 telemetry 0
      UNEXPECTED at cycle 343 in hi
      monitor drove the pin: false
    at an IRQ: throttle 1046 telemetry 0, throttle 301 telemetry 0
      UNEXPECTED at cycle 1204 in gap
      monitor drove the pin: false
    |}]
;;

let%expect_test "DShot spec sizes and compiler warnings" =
  List.iter
    [ Protocols.dshot_tx ~pin ~t0h ~t1h ~period ~gap:120
    ; Protocols.dshot_monitor ~pin ~t0h ~t1h ~tol:5 ~pmin:62 ~pmax:72 ~gap_min:60 ()
    ]
    ~f:(fun (s : Spec.t) ->
      ignore (Spec.compile ~warn:ignore s : _ array);
      printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    dshot_tx: 10 locations, warnings []
    dshot_monitor: 8 locations, warnings []
    |}]
;;

