(* RC PPM (pulse-position modulated servo frames): held-out round 2 (2026-12-11).

   The oracle is written from the public description [Source:
   en.wikipedia.org/wiki/Pulse-position_modulation, RC section, read 2026-12-11]: a
   frame begins with a start (sync) state, high for more than 2 ms; each channel (up to 8)
   is the time of the high state plus the low state, and the low state is always 0.3 ms
   (PPM high + 0.3 ms = the servo pulse width); a whole frame is about 22.5 ms. The servo
   pulse range, 1.0 to 2.0 ms, is the de facto RC convention [Memory, not on that page].
   The oracle allows the 0.3 ms low +/- 10 us.

   The engine time scale here is u = 8 cycles per us (an 8 MHz engine clock, or the
   40 MHz chip with every time 5 times shorter), to keep the frames short in simulation;
   the specs take u as a parameter. The encoder maps a byte V to a channel of
   1000 us + V * q cycles, q = 1000 u / 255 rounded down. *)
open! Base
open! Stdio
open Spex
module H = Harness

let u = 8
let pin = 0
let q = 1000 * u / 255

(* ---- oracle: frames from a trace of the line ---- *)
let decode (levels : int array) =
  let falls = ref [] in
  Array.iteri levels ~f:(fun i v -> if i > 0 && v = 0 && levels.(i - 1) = 1 then falls := i :: !falls);
  let falls = Array.of_list (List.rev !falls) in
  let us c = Float.of_int c /. Float.of_int u in
  let rise_after i =
    let j = ref i in
    while !j < Array.length levels && levels.(!j) = 0 do Int.incr j done;
    !j
  in
  let frames = ref [] and errs = ref [] in
  let err fmt = Printf.ksprintf (fun s -> errs := s :: !errs) fmt in
  (* a frame starts at a fall preceded by a high of more than 2 ms *)
  let high_before k = if k = 0 then Int.max_value else falls.(k) - rise_after falls.(k - 1) in
  let k = ref 0 in
  let nf = Array.length falls in
  while !k < nf do
    if Float.(us (high_before !k) > 2000.)
    then (
      let chans = ref [] in
      let j = ref !k in
      while !j + 1 < nf && Float.(<=) (us (high_before (!j + 1))) 2000. do
        chans := (falls.(!j + 1) - falls.(!j)) :: !chans;
        Int.incr j
      done;
      (* every low of the frame, the final one included *)
      for i = !k to !j do
        let low = us (rise_after falls.(i) - falls.(i)) in
        if Float.(abs (low - 300.) > 10.) then err "low of %.1f us at %d (0.3 ms)" low falls.(i)
      done;
      let chans = List.rev_map !chans ~f:us in
      if List.length chans > 8 then err "%d channels (up to 8)" (List.length chans);
      List.iter chans ~f:(fun c -> if Float.(c < 1000. || c > 2000.) then err "channel of %.1f us (1.0..2.0 ms)" c);
      frames := (falls.(!k), chans) :: !frames;
      k := !j + 1)
    else (
      if !k > 0 then err "fall at %d not in a frame" falls.(!k);
      Int.incr k)
  done;
  List.rev !frames, List.rev !errs
;;

let print_frames ?(label = "") (frames, errs) =
  List.iter frames ~f:(fun (at, chans) ->
    printf "%sframe at %d: %s\n" label at (String.concat ~sep:" " (List.map chans ~f:(Printf.sprintf "%.3f"))));
  List.iter errs ~f:(printf "%soracle: %s\n" label)
;;

let values = [ 0; 255; 128; 64; 1; 200; 100; 50 ]
let expected_us v = 1000. +. (Float.of_int (v * q) /. Float.of_int u)

let run_tx ?(label = "") spec =
  let levels = ref [] in
  let r =
    Hr2.drive spec ~cycles:(36_000 * u)
      ~setup:(fun t ->
        H.push_frame t values;
        H.push_frame t (List.rev values))
      ~device:(fun ~cycle:_ ~out ~oe ->
        levels := H.pin_level ~out ~oe pin :: !levels;
        H.pullups ~out ~oe)
  in
  let frames, errs = decode (Array.of_list (List.rev !levels)) in
  print_frames ~label (frames, errs);
  List.iteri frames ~f:(fun i (_, chans) ->
    let want = List.map (if i = 0 then values else List.rev values) ~f:expected_us in
    if not (List.equal Float.equal chans want) then printf "%sframe %d: channels differ from the bytes pushed\n" label i);
  Hr2.print_viols r
;;

let tx () = Protocols.ppm_tx ~pin ~u ~q ~sync_us:4000 ()

let%expect_test "PPM encoder (Drive): two 8-channel frames" =
  run_tx (tx ());
  [%expect {|
    frame at 31985: 1000.000 1988.125 1496.000 1248.000 1003.875 1775.000 1387.500 1193.750
    frame at 155105: 1193.750 1387.500 1775.000 1003.875 1248.000 1496.000 1988.125 1000.000
    violations: none
    |}]
;;

(* Every location of the encoder lasts its window's value plus the entry and one EVAL: 6 cycles on version 3, 4 with the short record.
   The planted faults are times on the wire, so their constants follow the entry too; with version 3's constants the same edits give
   599.875 us and channels 2.25 us shorter, which the oracle must catch as well (the last test of this group). *)
let per = Layout.entry + 1

let%expect_test "PPM encoder: planted faults" =
  (* 1. a 0.6 ms separator *)
  run_tx ~label:"[sep 0.6 ms] " (Hr2.edit (tx ()) "lo" 0 (Hr2.win ((600 * u) - per) ((600 * u) - per)));
  (* 2. base 0.5 ms shorter: low values below 1 ms *)
  run_tx ~label:"[base] " (Hr2.edit (tx ()) "base" 0 (Hr2.win ((200 * u) - (9 * per) - 6) ((200 * u) - (9 * per) - 6)));
  (* 3. bit 0 weighted like bit 1 *)
  run_tx ~label:"[weight] " (Hr2.edit (tx ()) "b0" 0 (Hr2.win (2 * q) (2 * q)));
  (* 4. a 1 ms sync *)
  run_tx ~label:"[sync 1 ms] " (Protocols.ppm_tx ~pin ~u ~q ~sync_us:1000 ());
  [%expect {|
    [sep 0.6 ms] frame at 31985: 1300.000 2288.125 1796.000 1548.000 1303.875 2075.000 1687.500 1493.750
    [sep 0.6 ms] frame at 174305: 1493.750 1687.500 2075.000 1303.875 1548.000 1796.000 2288.125 1300.000
    [sep 0.6 ms] oracle: low of 600.0 us at 31985 (0.3 ms)
    [sep 0.6 ms] oracle: low of 600.0 us at 42385 (0.3 ms)
    [sep 0.6 ms] oracle: low of 600.0 us at 60690 (0.3 ms)
    [sep 0.6 ms] oracle: low of 600.0 us at 75058 (0.3 ms)
    [sep 0.6 ms] oracle: low of 600.0 us at 87442 (0.3 ms)
    [sep 0.6 ms] oracle: low of 600.0 us at 97873 (0.3 ms)
    [sep 0.6 ms] oracle: low of 600.0 us at 114473 (0.3 ms)
    [sep 0.6 ms] oracle: low of 600.0 us at 127973 (0.3 ms)
    [sep 0.6 ms] oracle: channel of 2288.1 us (1.0..2.0 ms)
    [sep 0.6 ms] oracle: channel of 2075.0 us (1.0..2.0 ms)
    [sep 0.6 ms] oracle: low of 600.0 us at 174305 (0.3 ms)
    [sep 0.6 ms] oracle: low of 600.0 us at 186255 (0.3 ms)
    [sep 0.6 ms] oracle: low of 600.0 us at 199755 (0.3 ms)
    [sep 0.6 ms] oracle: low of 600.0 us at 216355 (0.3 ms)
    [sep 0.6 ms] oracle: low of 600.0 us at 226786 (0.3 ms)
    [sep 0.6 ms] oracle: low of 600.0 us at 239170 (0.3 ms)
    [sep 0.6 ms] oracle: low of 600.0 us at 253538 (0.3 ms)
    [sep 0.6 ms] oracle: low of 600.0 us at 271843 (0.3 ms)
    [sep 0.6 ms] oracle: channel of 2075.0 us (1.0..2.0 ms)
    [sep 0.6 ms] oracle: channel of 2288.1 us (1.0..2.0 ms)
    [sep 0.6 ms] frame 0: channels differ from the bytes pushed
    [sep 0.6 ms] frame 1: channels differ from the bytes pushed
    violations: none
    [base] frame at 31985: 500.000 1488.125 996.000 748.000 503.875 1275.000 887.500 693.750
    [base] frame at 123105: 693.750 887.500 1275.000 503.875 748.000 996.000 1488.125 500.000
    [base] oracle: channel of 500.0 us (1.0..2.0 ms)
    [base] oracle: channel of 996.0 us (1.0..2.0 ms)
    [base] oracle: channel of 748.0 us (1.0..2.0 ms)
    [base] oracle: channel of 503.9 us (1.0..2.0 ms)
    [base] oracle: channel of 887.5 us (1.0..2.0 ms)
    [base] oracle: channel of 693.8 us (1.0..2.0 ms)
    [base] oracle: channel of 693.8 us (1.0..2.0 ms)
    [base] oracle: channel of 887.5 us (1.0..2.0 ms)
    [base] oracle: channel of 503.9 us (1.0..2.0 ms)
    [base] oracle: channel of 748.0 us (1.0..2.0 ms)
    [base] oracle: channel of 996.0 us (1.0..2.0 ms)
    [base] oracle: channel of 500.0 us (1.0..2.0 ms)
    [base] frame 0: channels differ from the bytes pushed
    [base] frame 1: channels differ from the bytes pushed
    violations: none
    [weight] frame at 31985: 1000.000 1992.000 1496.000 1248.000 1007.750 1775.000 1387.500 1193.750
    [weight] frame at 155169: 1193.750 1387.500 1775.000 1007.750 1248.000 1496.000 1992.000 1000.000
    [weight] frame 0: channels differ from the bytes pushed
    [weight] frame 1: channels differ from the bytes pushed
    violations: none
    [sync 1 ms] frame at 7985: 1000.000 1988.125 1496.000 1248.000 1003.875 1775.000 1387.500 1193.750 1297.750 1193.750 1387.500 1775.000 1003.875 1248.000 1496.000 1988.125 1000.000
    [sync 1 ms] oracle: 17 channels (up to 8)
    [sync 1 ms] frame 0: channels differ from the bytes pushed
    violations: none
    |}]
;;

(* the edits of 1 and 2 as version 3's file had them, constants of its 5-cycle entry (6, 60): the time on the wire moves by 2 and 18 cycles
   (1 + 8 locations), and the oracle still refuses both *)
let%expect_test "PPM encoder: the first two planted faults with version 3's constants" =
  List.iter [ "lo", 600, 6; "base", 200, 60 ] ~f:(fun (loc, us, k) ->
    ignore (Stdlib.Sys.opaque_identity [%expect.output]);
    run_tx (Hr2.edit (tx ()) loc 0 (Hr2.win ((us * u) - k) ((us * u) - k)));
    let l = String.split_lines [%expect.output] in
    let count p = List.count l ~f:(String.is_substring ~substring:p) in
    printf "%s: %d frames, oracle errors: %d lows not 0.3 ms, %d channels out of range; %d frames differ from the bytes; first: %s\n" loc (count "frame at") (count "oracle: low") (count "oracle: channel")
      (count "channels differ") (Option.value ~default:"none" (List.find l ~f:(String.is_substring ~substring:"oracle"))));
  [%expect {| base: 2 frames, oracle errors: 0 lows not 0.3 ms, 12 channels out of range; 2 frames differ from the bytes; first: oracle: channel of 497.8 us (1.0..2.0 ms) |}]
;;

(* ---- Check: frames as the oracle's description makes them, with faults ---- *)
let frame_wave ?(sep = fun _ -> 300) ?(sync = 4000) chans_us =
  let c x = x * u in
  let w = ref [] in
  let run v n = for _ = 1 to n do w := v :: !w done in
  run 1 (c sync);
  List.iteri chans_us ~f:(fun i ch ->
    run 0 (c (sep i));
    run 1 (c (ch - sep i)));
  run 0 (c 300);
  List.rev !w
;;

let wave frames = Array.of_list (List.concat frames @ [ 1 ]) |> Array.map ~f:(fun v -> v lor 0xFE)
let good = [ 1000; 1500; 2000; 1200; 1800; 1100; 1900; 1600 ]
let ticks us = us * u / 8

let monitor () =
  Protocols.ppm_monitor ~pin ~lmin:(ticks 290) ~lmax:(ticks 310) ~cmin:(ticks 950) ~cmax:(ticks 2100) ~smin:(ticks 2300) ()
;;

let run_check ?label frames =
  let r = Hr2.check ~tail:(5000 * u) ~host:(Protocols.ppm_monitor_host ~nch:8) (monitor ()) (wave frames) in
  Option.iter label ~f:(printf "%s: ");
  Hr2.print_viols r
;;

let%expect_test "PPM monitor (Check): clean frames" =
  run_check [ frame_wave good; frame_wave (List.rev good); frame_wave ~sync:2500 good ];
  [%expect {| violations: none |}]
;;

let%expect_test "PPM monitor: planted bus faults" =
  run_check ~label:"short separator" [ frame_wave good; frame_wave ~sep:(fun i -> if i = 3 then 150 else 300) good; frame_wave good ];
  run_check ~label:"7 channels" [ frame_wave good; frame_wave (List.tl_exn good); frame_wave good ];
  run_check ~label:"700 us channel" [ frame_wave good; frame_wave (List.mapi good ~f:(fun i c -> if i = 2 then 700 else c)); frame_wave good ];
  run_check ~label:"1.5 ms sync" [ frame_wave good; frame_wave ~sync:1500 good; frame_wave good ];
  [%expect {|
    short separator: violation: TIMEOUT at bad_sep, t=200409
    7 channels: violation: TIMEOUT at bad_n, t=268817
    700 us channel: violation: TIMEOUT at bad_ch, t=188809
    1.5 ms sync: violation: TIMEOUT at bad_n, t=256817
    |}]
;;
