(* SENT, SAE J2716 (Phase 4, WO-4.1).
   The oracle is a SENT receiver written from J2716, not from the specs: every pulse
   starts with a falling edge and is low for at least 4 clock ticks; a frame is a
   calibration (sync) pulse of 56 ticks, a status nibble, data nibbles and a CRC nibble,
   each nibble a pulse of 12 + value ticks (0 to 15), measured fall to fall, optionally
   followed by a pause pulse of 12 to 768 ticks; the receiver derives the tick from the
   sync pulse and is configured for the number of nibbles (here 8). The CRC is 4 bits,
   x^4 + x^3 + x^2 + 1, seed 0101, over the data nibbles with four zero bits appended
   [Memory: SAE J2716 (2010), frame format and the recommended CRC; not re-read]. The
   CRC is the host's: the engine sends the nibbles it is given, so the oracle's CRC
   check only shows they arrive intact. Time: [t] = 10 cycles per tick (3 us at 40 MHz
   would be 120).
   Measured (2026-12-06): the transmitter's frames decode at the oracle with every nibble
   value 0-15, a tick of exactly 10.00 cycles, low phases of exactly 5 ticks and good
   CRCs; a frame pushed during the previous frame's pause follows a 20-tick pause; two
   frames pushed together run as one (no sync between: the frame ends only on an empty
   TX FIFO, ENGINE.md R3). The monitor logs a 28-tick nibble (TIMEOUT), an 11-tick
   nibble, a 3-tick low phase and a 50-tick sync after a pause as one violation each at
   the predicted cycle, then locks again quietly on the next sync. It does not decode
   nibble values (ENGINE.md, Protocol limits).
   Planted bugs (by hand in src/protocols.ml, one at a time, 2026-12-06), each killed:
   transmitter: a 4-tick low phase; nibble periods one tick long; the root's branches
   swapped; LSB first; a 55-tick sync; 7-bit later bytes; the next frame started a
   quarter of the pause early. Monitor: no minimum low; nibbles up to 28 ticks; nibbles
   from 11 ticks; the sync after a pause not checked; the hunt locking on any pulse;
   seven nibbles. *)

open! Base
open! Stdio
open Spex
module H = Harness

let pin = 0
let t = 10

let crc4 data =
  let reg = ref 5 in
  List.iter (data @ [ 0 ]) ~f:(fun n ->
    for i = 3 downto 0 do
      let msb = (!reg lsr 3) land 1 in
      reg := ((!reg lsl 1) lor ((n lsr i) land 1)) land 0xF;
      if msb = 1 then reg := !reg lxor 0xD
    done);
  !reg
;;

(* ---- the receiver oracle ---- *)
let decode levels =
  let falls =
    List.filter_mapi (List.zip_exn (List.drop_last_exn levels) (List.tl_exn levels)) ~f:(fun i (a, b) ->
      if a = 1 && b = 0 then Some (i + 1) else None)
  in
  let rises =
    List.filter_mapi (List.zip_exn (List.drop_last_exn levels) (List.tl_exn levels)) ~f:(fun i (a, b) ->
      if a = 0 && b = 1 then Some (i + 1) else None)
  in
  let fa = Array.of_list falls in
  let out = ref [] in
  let lows = ref [] in
  Array.iteri fa ~f:(fun i f ->
    match List.find rises ~f:(fun r -> r > f) with
    | Some r when i + 1 < Array.length fa && r < fa.(i + 1) -> lows := (r - f) :: !lows
    | _ -> ());
  let i = ref 0 in
  let n = Array.length fa in
  while !i + 1 < n do
    let p = fa.(!i + 1) - fa.(!i) in
    let tick = Float.of_int p /. 56. in
    if Float.(abs (tick -. of_int t) <= 0.2 *. of_int t)
    then (
      (* a sync pulse: read nibbles until a pulse that is not one *)
      let nib = ref [] in
      let j = ref (!i + 1) in
      let continue = ref true in
      (* a receiver is configured for its frame: status, 6 data nibbles, CRC *)
      while !continue && !j + 1 < n && List.length !nib < 8 do
        let q = Float.of_int (fa.(!j + 1) - fa.(!j)) /. tick in
        let v = Float.iround_nearest_exn q - 12 in
        if v >= 0 && v <= 15 && Float.(abs (q - of_int Int.(v + 12)) < 0.25)
        then (
          nib := v :: !nib;
          Int.incr j)
        else continue := false
      done;
      let nib = List.rev !nib in
      (match nib with
       | status :: rest when List.length rest >= 2 ->
         let data = List.drop_last_exn rest
         and crc = List.last_exn rest in
         out
         := Printf.sprintf
              "frame: tick %.2f, status %x, data %s, CRC %x %s"
              tick
              status
              (String.concat (List.map data ~f:(Printf.sprintf "%x")))
              crc
              (if crc = crc4 data then "good" else "BAD")
            :: !out
       | _ -> out := Printf.sprintf "frame with %d nibbles" (List.length nib) :: !out);
      i := !j)
    else (
      if !i > 0 then out := Printf.sprintf "pulse of %.1f ticks" (Float.of_int p /. Float.of_int t) :: !out;
      Int.incr i)
  done;
  List.rev !out, List.fold !lows ~init:Int.max_value ~f:Int.min
;;

let frame_bytes ~status data =
  let nib = (status :: data) @ [ crc4 data ] in
  List.chunks_of nib ~length:2 |> List.map ~f:(function [ a; b ] -> (a lsl 4) lor b | [ a ] -> a lsl 4 | _ -> 0)
;;

let tx_run ?waits frames =
  let tr = H.create () in
  H.load tr (Protocols.sent_tx ~pin ~t ());
  let levels = ref [] in
  tr.device
  <- (fun ~out ~oe ->
       levels := H.pin_level ~out ~oe pin :: !levels;
       H.pullups ~out ~oe);
  H.start tr ();
  List.iteri frames ~f:(fun k b ->
    H.push_tx tr b;
    H.cycles tr (match waits with Some w -> List.nth_exn w k | None -> 400 * t));
  let fs, low = decode (List.rev !levels @ [ 0 ]) in
  List.iter fs ~f:print_endline;
  printf "low phases >= %d cycles (%d ticks)\n" low (low / t)
;;

let fa = frame_bytes ~status:0x1 [ 0x9; 0x8; 0x7; 0x6; 0x5; 0x4 ]
let fb = frame_bytes ~status:0x2 [ 0x3; 0x2; 0x1; 0x0; 0xF; 0xE ]

let%expect_test "SENT transmitter (Drive): the next frame pushed during the pause (a 20-tick pause)" =
  (* frame A lasts 56 ticks plus its nibbles; B is pushed 10 ticks into the pause *)
  let len = (56 + List.sum (module Int) [ 1; 9; 8; 7; 6; 5; 4; crc4 [ 9; 8; 7; 6; 5; 4 ] ] ~f:(fun v -> 12 + v)) * t in
  tx_run ~waits:[ len + (10 * t); 400 * t ] [ fa; fb ];
  [%expect {|
    frame: tick 10.00, status 1, data 987654, CRC d good
    pulse of 20.0 ticks
    frame: tick 10.00, status 2, data 3210fe, CRC e good
    pulse of 187.2 ticks
    low phases >= 50 cycles (5 ticks)
    |}]
;;

let%expect_test "SENT transmitter (Drive): two frames pushed together run as one (a frame ends only on an empty TX FIFO)" =
  tx_run ~waits:[ 500 * t ] [ fa @ fb ];
  [%expect {|
    frame: tick 10.00, status 1, data 987654, CRC d good
    pulse of 14.0 ticks
    pulse of 15.0 ticks
    pulse of 14.0 ticks
    pulse of 13.0 ticks
    pulse of 12.0 ticks
    pulse of 27.0 ticks
    pulse of 26.0 ticks
    pulse of 26.0 ticks
    pulse of 148.2 ticks
    low phases >= 50 cycles (5 ticks)
    |}]
;;

let%expect_test "SENT transmitter (Drive): frames with every nibble value, a pause pulse after each" =
  tx_run
    [ frame_bytes ~status:0x0 [ 0x0; 0x1; 0x2; 0x3; 0x4; 0x5 ]
    ; frame_bytes ~status:0x3 [ 0xA; 0xB; 0xC; 0xD; 0xE; 0xF ]
    ; frame_bytes ~status:0x8 [ 0x6; 0x7; 0x8; 0x9; 0x5; 0xA ]
    ];
  [%expect {|
    frame: tick 10.00, status 0, data 012345, CRC 1 good
    pulse of 232.0 ticks
    frame: tick 10.00, status 3, data abcdef, CRC 7 good
    pulse of 163.4 ticks
    frame: tick 10.00, status 8, data 67895a, CRC c good
    pulse of 183.2 ticks
    low phases >= 50 cycles (5 ticks)
    |}]
;;

(* ---- Check: a sensor in the testbench; the engine only watches ---- *)
(* pulses as (low ticks, period ticks) *)
let wave pulses =
  List.init (20 * t) ~f:(fun _ -> 1)
  @ List.concat_map pulses ~f:(fun (lo, per) -> List.init (lo * t) ~f:(fun _ -> 0) @ List.init ((per - lo) * t) ~f:(fun _ -> 1))
  (* the next sync pulse's fall and low phase end the last pause *)
  @ List.init (5 * t) ~f:(fun _ -> 0)
  @ List.init (40 * t) ~f:(fun _ -> 1)
;;

let frame ?(sync = 56) ?(low_at = -1) ?(per_at = -1) ?(per = 0) nibbles =
  ((5, sync) :: List.mapi nibbles ~f:(fun k v -> (if k = low_at then 3 else 5), if k = per_at then per else 12 + v))
  @ [ 5, 20 ]
;;

let monitor pulses =
  let tr = H.create () in
  let spec = Protocols.sent_monitor ~pin ~t ~tol:(t / 2) () in
  H.load tr spec;
  H.set tr.i.host.recover_loc 0;
  let w = ref (wave pulses) in
  let t0 = tr.cycle in
  tr.device
  <- (fun ~out:_ ~oe:_ ->
       match !w with
       | x :: rest ->
         w := rest;
         0xFE lor x
       | [] -> 0xFF);
  H.start tr ~role:Layout.Role.check ();
  H.cycles tr (List.length !w + 50);
  List.iter (H.drain_vlog tr) ~f:(fun v ->
    printf "  %s at line cycle %d in %s\n" (H.kind_name v.kind) (v.ts - t0) (List.nth_exn spec.locs v.loc).name);
  printf "  violations end; engine drove the pins: %b\n" (H.get tr.o.pins_oe <> 0)
;;

let n1 = [ 0x0; 0x1; 0x2; 0x3; 0x4; 0x5; 0x6; 0x7 ]
let n2 = [ 0x3; 0xA; 0xB; 0xC; 0xD; 0xE; 0xF; 0x0 ]

let%expect_test "SENT monitor (Check): good frames, a 28-tick nibble, an 11-tick nibble, a 3-tick low, a 50-tick sync" =
  monitor (frame n1 @ frame n2 @ frame n1);
  monitor (frame n1 @ frame ~per_at:3 ~per:28 n2 @ frame n1);
  monitor (frame n1 @ frame ~per_at:3 ~per:11 n2 @ frame n1);
  monitor (frame n1 @ frame ~low_at:5 n2 @ frame n1);
  monitor (frame n1 @ frame ~sync:50 n2 @ frame n1);
  (* frame 2 starts 20 ticks + frame 1 (56 + its nibbles + a 20-tick pause) in; + 2 *)
  let f2 = (20 + 56 + List.sum (module Int) n1 ~f:(fun v -> 12 + v) + 20) * t in
  let nib_start k = f2 + ((56 + List.sum (module Int) (List.take n2 k) ~f:(fun v -> 12 + v)) * t) in
  printf
    "predicted (+2 synchroniser): nibble 3's late fall (TIMEOUT the first cycle past 27 ticks + tol) %d; its early fall %d; nibble 5's early rise %d; the short sync's fall %d\n"
    (nib_start 3 + (27 * t) + (t / 2) + 3)
    (nib_start 3 + (11 * t) + 2)
    (nib_start 5 + (3 * t) + 2)
    (f2 + (50 * t) + 2);
  [%expect {|
      violations end; engine drove the pins: false
      TIMEOUT at line cycle 3638 in k3_hi
      violations end; engine drove the pins: false
      UNEXPECTED at line cycle 3472 in k3_hi
      violations end; engine drove the pins: false
      UNEXPECTED at line cycle 3882 in k5_lo
      violations end; engine drove the pins: false
      UNEXPECTED at line cycle 2702 in s_hi
      violations end; engine drove the pins: false
    predicted (+2 synchroniser): nibble 3's late fall (TIMEOUT the first cycle past 27 ticks + tol) 3638; its early fall 3472; nibble 5's early rise 3882; the short sync's fall 2702
    |}]
;;

let%expect_test "SENT spec sizes and compiler warnings (40 MHz: a 3 us tick is 120 cycles; the monitor at /8 for the 768-tick pause)" =
  List.iter
    [ Protocols.sent_tx ~pin ~t:120 (); Protocols.sent_monitor ~prescale:Layout.Prescale.div8 ~pin ~t:15 ~tol:4 () ]
    ~f:(fun (s : Spec.t) ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    sent_tx: 36 locations, warnings []
    sent_monitor: 23 locations, warnings []
    |}]
;;

let%expect_test "SENT transmitter (Drive): two marked frames pushed together stay two frames (R3)" =
  let tr = H.create () in
  H.load tr (Protocols.sent_tx ~pin ~t ());
  let levels = ref [] in
  tr.device <- (fun ~out ~oe -> levels := H.pin_level ~out ~oe pin :: !levels; H.pullups ~out ~oe);
  H.start tr ();
  H.push_frame tr fa;
  H.push_frame tr fb;
  H.cycles tr (500 * t);
  let fs, _ = decode (List.rev !levels @ [ 0 ]) in
  List.iter fs ~f:print_endline;
  [%expect {|
    frame: tick 10.00, status 1, data 987654, CRC d good
    pulse of 20.0 ticks
    frame: tick 10.00, status 2, data 3210fe, CRC e good
    pulse of 72.2 ticks
    |}]
;;
