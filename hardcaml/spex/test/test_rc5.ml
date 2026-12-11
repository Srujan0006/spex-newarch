(* Philips RC-5 (WO-4.2 held-out exercise, 2026-12-07).
   The oracle is written from the RC-5 description as remembered, not from the specs: a
   36 kHz carrier, bi-phase coding with a bit time of 1.778 ms (64 carrier periods), half
   bit 889 us; a 1 is no burst then a burst (a rise of the carrier envelope in the
   middle), a 0 a burst then none; a frame is 14 bits MSB first: two start bits (1, 1),
   the toggle bit (flips at each new key press), 5 address bits, 6 command bits; a held
   key repeats the frame every 113.8 ms (64 bit times). A receiver module outputs the
   envelope inverted: low during a burst, idle high [Memory: Philips RC-5 as described
   in SB-Projects and application notes; not re-read]. Time: [te] cycles per half bit
   (the engine at /8, [u] ticks per half bit).
   Measured (2026-12-07): the transmitter's frames (7 bits per TX FIFO byte) decode at
   the oracle, every run exactly 1 or 2 half bits, 101.1 half bits of high line after
   each (128 half bits frame to frame, the RC-5 repeat period). The monitor reads frames
   (the host inverts and joins 8 + 5 bits), raises the IRQ per frame and does not drive
   the pin; one planted fault per run, each logged once and the next frame still read:
   a half bit of 1.5 (the next middle comes at 2.5 half bits: TIMEOUT in "m1"); a frame
   of 13 bits (TIMEOUT in "short"); 15 bits (TIMEOUT in "chk"); a missing middle
   (TIMEOUT in "b1").
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: transmitter: bits inverted; no extra decrement on either byte (8 bits); LSB
   first; a 50 half-bit gap. Monitor: LSB first; frame length not checked; short frames
   accepted; a whole-byte push at the end; clock 1 not started at S1; no idle before S1;
   no IRQ. *)

open! Base
open! Stdio
open Spex
module H = Harness

let pin = 0
let prescale = Layout.Prescale.div8
let u = 10
let te = 8 * u
let tol = 2

(* ---- the oracle ---- *)

let frame_bits ~toggle ~addr ~cmd =
  [ 1; 1; toggle ] @ List.init 5 ~f:(fun i -> (addr lsr (4 - i)) land 1) @ List.init 6 ~f:(fun i -> (cmd lsr (5 - i)) land 1)
;;

(* the demodulated line of [bits]: a 1 is high then low; [halves] overrides half i *)
let encode ?(halves = []) bits =
  List.concat_mapi (List.concat_map bits ~f:(fun b -> [ b; 1 - b ])) ~f:(fun i v ->
    List.init (Option.value (List.Assoc.find halves ~equal:Int.equal i) ~default:te) ~f:(fun _ -> v))
;;

let high n = List.init n ~f:(fun _ -> 1)

(* decode: a frame starts at the first fall after a long high (S1's middle); each half
   is sampled at its centre from there; the frame ends at a bit whose halves are both
   high. Reports the fields, the shortest and longest run, and the high after it *)
let decode levels =
  let a = Array.of_list levels in
  let n = Array.length a in
  let out = ref [] in
  let rec find i hi =
    if i >= n - 1 then None else if a.(i) = 1 && a.(i + 1) = 0 && hi >= 4 * te then Some (i + 1) else find (i + 1) (if a.(i) = 1 then hi + 1 else 0)
  in
  let rec go from =
    match find from 0 with
    | None -> ()
    | Some m ->
      (* S1's first half started a half bit before its middle *)
      let s = m - te in
      let sample k = let j = s + (k * te) + (te / 2) in if j < n then a.(j) else 1 in
      let rec bits k acc =
        let h1 = sample (2 * k) and h2 = sample ((2 * k) + 1) in
        if h1 = 1 && h2 = 1 then List.rev acc else if h1 = h2 then List.rev (-1 :: acc) else bits (k + 1) (h1 :: acc)
      in
      let bs = bits 0 [] in
      let k = List.length bs in
      let fin = s + (2 * k * te) in
      let run_l =
        let r = ref [] and c = ref 1 in
        for i = m + 1 to Int.min (fin - 1) (n - 1) do
          if a.(i) = a.(i - 1) then Int.incr c else (r := !c :: !r; c := 1)
        done;
        if a.(Int.min (fin - 1) (n - 1)) = 0 then r := !c :: !r;
        !r
      in
      let mn = List.fold run_l ~init:Int.max_value ~f:Int.min and mx = List.fold run_l ~init:0 ~f:Int.max in
      let after = let j = ref fin in while !j < n && a.(!j) = 1 do Int.incr j done; if !j >= n then "-" else Printf.sprintf "%.1f half bits" (Float.of_int (!j - fin) /. Float.of_int te) in
      let desc =
        if k = 14 && not (List.mem bs (-1) ~equal:Int.equal)
        then (
          let field pos len = List.fold (List.sub bs ~pos ~len) ~init:0 ~f:(fun a b -> (a lsl 1) lor b) in
          Printf.sprintf "S %d%d T %d A %d C %d" (field 0 1) (field 1 1) (field 2 1) (field 3 5) (field 8 6))
        else Printf.sprintf "broken frame (%d bits)" k
      in
      out := Printf.sprintf "%s; runs %.2f..%.2f half bits; then high for %s" desc (Float.of_int mn /. Float.of_int te) (Float.of_int mx /. Float.of_int te) after :: !out;
      go (fin + 1)
  in
  go 0;
  List.rev !out
;;

(* the host's packing for the transmitter: 7 bits per byte in bits 7..1 *)
let pack ~toggle ~addr ~cmd =
  let bs = frame_bits ~toggle ~addr ~cmd in
  let byte l = List.foldi l ~init:0 ~f:(fun i a b -> a lor (b lsl (7 - i))) in
  [ byte (List.take bs 7); byte (List.drop bs 7) ]
;;

(* ---- Drive ---- *)

let tx_run v2 =
  let t = H.create () in
  if v2 then H.load_v2 t (Protocols.rc5_tx_v2 ~prescale ~pin ~u ()) Protocols.rc5_tx_v2_host else H.load t (Protocols.rc5_tx ~prescale ~pin ~u ());
  let levels = ref [] in
  t.device
  <- (fun ~out ~oe ->
       levels := H.pin_level ~out ~oe pin :: !levels;
       H.pullups ~out ~oe);
  H.start t ();
  List.iter [ 1, 0, 12; 1, 0, 12; 0, 31, 63 ] ~f:(fun (toggle, addr, cmd) -> H.push_tx t (pack ~toggle ~addr ~cmd));
  H.cycles t (420 * te);
  (* the line was idle (high) before the run started *)
  List.iter (decode (high (10 * te) @ List.rev !levels)) ~f:print_endline
;;

let%expect_test "RC-5 transmitter (Drive), demodulated output: a key press held, then another key" =
  tx_run false;
  [%expect {|
    S 11 T 1 A 0 C 12; runs 1.00..2.00 half bits; then high for 101.1 half bits
    S 11 T 1 A 0 C 12; runs 1.00..2.00 half bits; then high for 101.1 half bits
    S 11 T 0 A 31 C 63; runs 1.00..2.00 half bits; then high for -
    |}]
;;

(* v2 (R5, R6; 2026-12-11). Planted bugs: mutation/mutate.py "rework: rc5 ..." *)
let%expect_test "RC-5 transmitter v2 (cnt_a = 6): the same three frames" =
  tx_run true;
  [%expect {|
    S 11 T 1 A 0 C 12; runs 1.00..2.00 half bits; then high for 101.1 half bits
    S 11 T 1 A 0 C 12; runs 1.00..2.00 half bits; then high for 101.1 half bits
    S 11 T 0 A 31 C 63; runs 1.00..2.00 half bits; then high for -
    |}]
;;

(* ---- Check ---- *)

let monitor ?(v2 = false) wave =
  let t = H.create () in
  let spec = (if v2 then Protocols.rc5_monitor_v2 ~prescale ~pin ~u ~tol () else Protocols.rc5_monitor ~prescale ~pin ~u ~tol ()) in
  t.device <- (fun ~out:_ ~oe:_ -> 0xFF);
  if v2 then H.load_v2 t spec (Protocols.commit_host) else H.load t spec;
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
       | [] -> 0xFF);
  H.start t ~role:Layout.Role.check ();
  let frames = ref [] and log = ref [] in
  let total = List.length wave + (40 * te) in
  while t.cycle - t0 < total do
    if not (H.getb t.o.status.irq)
    then H.cycle t
    else if not (H.getb t.o.status.vlog_empty)
    then log := !log @ H.drain_vlog t
    else (
      frames := H.drain_rx t :: !frames;
      H.pulse t t.i.host.irq_ack 1)
  done;
  (* the host's decoding: invert; 8 bits then 5 left-aligned *)
  List.iter (List.rev !frames) ~f:(fun f ->
    match f with
    | [ a; b ] ->
      let v = ((lnot a land 0xFF) lsl 5) lor ((lnot b land 0xF8) lsr 3) in
      printf "frame: S2 %d T %d A %d C %d\n" (v lsr 12) ((v lsr 11) land 1) ((v lsr 6) land 31) (v land 63)
    | _ -> printf "%d bytes at an IRQ\n" (List.length f));
  List.iter (!log @ H.drain_vlog t) ~f:(fun v ->
    printf "  %s at cycle %d in %s\n" (H.kind_name v.kind) (v.ts - t0) (List.nth_exn spec.locs v.loc).name);
  printf "  monitor drove the pin: %b\n" (H.get t.o.pins_oe <> 0)
;;

let%expect_test "RC-5 monitor (Check): frames, then planted faults" =
  let f ?halves ?(toggle = 0) addr cmd = encode ?halves (frame_bits ~toggle ~addr ~cmd) @ high (60 * te) in
  let lead = high (20 * te) in
  monitor (lead @ f 0 12 @ f ~toggle:1 0 12 @ f 31 63 @ f 21 42);
  (* one fault per run, each followed by a good frame: a half bit of 1.5 half bits (half
     9, in the address); a frame of 13 bits (the last command bit missing); a frame of 15
     bits; a missing middle (bit 6 sent as two high halves) *)
  monitor (lead @ f ~halves:[ 9, 15 * te / 10 ] 5 9 @ f 1 2);
  monitor (lead @ encode (List.take (frame_bits ~toggle:0 ~addr:5 ~cmd:8) 13) @ high (60 * te) @ f 1 2);
  monitor (lead @ encode (frame_bits ~toggle:0 ~addr:5 ~cmd:9 @ [ 1 ]) @ high (60 * te) @ f 1 2);
  monitor (lead @ List.mapi (f 5 9) ~f:(fun i v -> if i >= 12 * te && i < 14 * te then 1 else v) @ f 1 2);
  [%expect {|
    frame: S2 1 T 0 A 0 C 12
    frame: S2 1 T 1 A 0 C 12
    frame: S2 1 T 0 A 31 C 63
    frame: S2 1 T 0 A 21 C 42
      monitor drove the pin: false
    frame: S2 1 T 0 A 1 C 2
      TIMEOUT at cycle 2505 in m1
      monitor drove the pin: false
    3 bytes at an IRQ
      TIMEOUT at cycle 3797 in short
      monitor drove the pin: false
    3 bytes at an IRQ
      TIMEOUT at cycle 4111 in chk
      monitor drove the pin: false
    frame: S2 1 T 0 A 1 C 2
      TIMEOUT at cycle 2665 in b1
      monitor drove the pin: false
    |}]
;;

let%expect_test "RC-5 monitor v2 (frame commit): the same lines" =
  let monitor = monitor ~v2:true in
  let f ?halves ?(toggle = 0) addr cmd = encode ?halves (frame_bits ~toggle ~addr ~cmd) @ high (60 * te) in
  let lead = high (20 * te) in
  monitor (lead @ f 0 12 @ f ~toggle:1 0 12 @ f 31 63 @ f 21 42);
  monitor (lead @ f ~halves:[ 9, 15 * te / 10 ] 5 9 @ f 1 2);
  monitor (lead @ encode (List.take (frame_bits ~toggle:0 ~addr:5 ~cmd:8) 13) @ high (60 * te) @ f 1 2);
  monitor (lead @ encode (frame_bits ~toggle:0 ~addr:5 ~cmd:9 @ [ 1 ]) @ high (60 * te) @ f 1 2);
  monitor (lead @ List.mapi (f 5 9) ~f:(fun i v -> if i >= 12 * te && i < 14 * te then 1 else v) @ f 1 2);
  [%expect {|
    frame: S2 1 T 0 A 0 C 12
    frame: S2 1 T 1 A 0 C 12
    frame: S2 1 T 0 A 31 C 63
    frame: S2 1 T 0 A 21 C 42
      monitor drove the pin: false
    frame: S2 1 T 0 A 1 C 2
      TIMEOUT at cycle 2505 in m1
      monitor drove the pin: false
    frame: S2 1 T 0 A 1 C 2
      TIMEOUT at cycle 3797 in short
      monitor drove the pin: false
    frame: S2 1 T 0 A 1 C 2
      TIMEOUT at cycle 4111 in chk
      monitor drove the pin: false
    frame: S2 1 T 0 A 1 C 2
      TIMEOUT at cycle 2665 in b1
      monitor drove the pin: false
    |}]
;;

let%expect_test "RC-5 spec sizes and compiler warnings (40 MHz at /64: a half bit = 556 ticks)" =
  List.iter
    [ Protocols.rc5_tx ~prescale:Layout.Prescale.div64 ~pin ~u:556 ()
    ; Protocols.rc5_monitor ~prescale:Layout.Prescale.div64 ~pin ~u:556 ~tol:111 ()
    ; Protocols.rc5_tx_v2 ~prescale:Layout.Prescale.div64 ~pin ~u:556 ()
    ; Protocols.rc5_monitor_v2 ~prescale:Layout.Prescale.div64 ~pin ~u:556 ~tol:111 ()
    ]
    ~f:(fun (s : Spec.t) ->
      ignore (Spec.compile ~warn:ignore s : _ array);
      printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    rc5_tx: 11 locations, warnings []
    rc5_monitor: 8 locations, warnings []
    rc5_tx_v2: 10 locations, warnings []
    rc5_monitor_v2: 8 locations, warnings []
    |}]
;;
