(* Sony SIRC (WO-4.2 held-out exercise, 2026-12-07).
   The oracle is written from the SIRC description as remembered, not from the specs: a
   40 kHz carrier, pulse-width coding with T = 600 us: a frame is a 2.4 ms (4T) burst, a
   T space, then the bits LSB first, each a burst of 2T (1) or T (0) and a T space; 12-bit
   frames are 7 command bits then 5 address bits, 15-bit frames 7 + 8, 20-bit frames 7 +
   5 + 8 extended bits; a held key repeats the frame every 45 ms (start to start). A
   receiver module outputs the envelope inverted (low during a burst, idle high) [Memory:
   Sony SIRC as described in SB-Projects and application notes; not re-read]. Time: [tc]
   cycles per T (the engine at /8, [u] ticks per T).
   Measured (2026-12-07): the transmitter's 12-, 15- and 20-bit frames decode at the
   oracle, marks exactly 1 or 2 T, spaces 1 T, the leader 3.92-3.94 T (the move out of
   "idle": 5 cycles at the test's T, 0.02 % at 40 MHz) and frames 75.08 T start to start.
   The monitor reads all three frame sizes (the host inverts and joins the bytes), raises
   the IRQ per frame and does not drive the pin; one planted fault per run, each logged
   once and the next frame still read: a 3T leader (UNEXPECTED in "lead"), a 1.5T mark
   (UNEXPECTED in "mk1_0"), a 15-bit frame to a 12-bit monitor, 13 bits and 11 bits
   (TIMEOUT in "sp1": the bit count is checked at the frame's end).
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07):
   killed: transmitter: 1 and 0 marks swapped; MSB first; a 4-bit byte counting once per
   bit; a 7-bit byte without its extra decrement; a 3T leader; the period on clock 0.
   Monitor: MSB first; a 4-bit byte counting once per bit; the bit count not checked; the
   leader not checked; a 7-bit byte loading 8; the last byte pushed whole; no IRQ.
   Equivalent: the sample at 1.2T instead of 1.5T (with [tol] = 0.2T a 0's mark must end
   by 1.2T, and the rise edge comes before the sample edge in the same tick). *)

open! Base
open! Stdio
open Spex
module H = Harness

let pin = 0
let prescale = Layout.Prescale.div8
let u = 10
let tc = 8 * u
let tol = 2

(* ---- the oracle ---- *)

let fields ~bits = match bits with 12 -> [ 7; 5 ] | 15 -> [ 7; 8 ] | 20 -> [ 7; 5; 8 ] | _ -> assert false

(* the bits of a frame, LSB first, from its field values *)
let frame_bits ~bits vals =
  List.concat (List.map2_exn (fields ~bits) vals ~f:(fun n v -> List.init n ~f:(fun i -> (v lsr i) land 1)))
;;

let level v n = List.init n ~f:(fun _ -> v)

(* the demodulated line: low during a burst; [marks] overrides bit i's burst in cycles *)
let encode ?(marks = []) ?(lead = 4 * tc) bs =
  level 0 lead @ level 1 tc
  @ List.concat_mapi bs ~f:(fun i b ->
    level 0 (Option.value (List.Assoc.find marks ~equal:Int.equal i) ~default:(if b = 1 then 2 * tc else tc)) @ level 1 tc)
;;

let runs levels =
  List.fold levels ~init:[] ~f:(fun acc v ->
    match acc with
    | (l, n) :: rest when l = v -> (l, n + 1) :: rest
    | _ -> (v, 1) :: acc)
  |> List.rev
;;

(* decode: a leader is a low run of more than 3T; each later low run is a bit (a 1 if
   longer than 1.5T) until a high run longer than 2T; fields split by [bits] *)
let decode levels =
  let out = ref [] in
  let t x = Float.of_int x /. Float.of_int tc in
  let rec go = function
    | (0, n) :: (1, s) :: rest when n > 3 * tc ->
      let rec bitsl acc marks spaces = function
        | (0, m) :: (1, sp) :: rest when sp <= 2 * tc -> bitsl ((if m > 3 * tc / 2 then 1 else 0) :: acc) (m :: marks) (sp :: spaces) rest
        | (0, m) :: (1, sp) :: rest -> List.rev ((if m > 3 * tc / 2 then 1 else 0) :: acc), m :: marks, spaces, Some sp, rest
        | (0, m) :: [] -> List.rev ((if m > 3 * tc / 2 then 1 else 0) :: acc), m :: marks, spaces, None, []
        | rest -> List.rev acc, marks, spaces, None, rest
      in
      let bs, marks, spaces, after, rest = bitsl [] [] [] rest in
      let k = List.length bs in
      let desc =
        match k with
        | 12 | 15 | 20 ->
          let vals, _ = List.fold (fields ~bits:k) ~init:([], bs) ~f:(fun (acc, l) w -> (List.foldi (List.take l w) ~init:0 ~f:(fun i a b -> a lor (b lsl i)) :: acc, List.drop l w)) in
          Printf.sprintf "%d-bit frame [%s]" k (String.concat ~sep:" " (List.rev_map vals ~f:Int.to_string))
        | _ -> Printf.sprintf "%d bits" k
      in
      let mm l = Printf.sprintf "%.2f..%.2f" (t (List.fold l ~init:Int.max_value ~f:Int.min)) (t (List.fold l ~init:0 ~f:Int.max)) in
      out := Printf.sprintf "%s: leader %.2f + %.2f T, marks %s T, spaces %s T, then %s" desc (t n) (t s) (mm marks) (mm spaces) (match after with Some a -> Printf.sprintf "%.2f T high" (t a) | None -> "-") :: !out;
      go rest
    | _ :: rest -> go rest
    | [] -> ()
  in
  go (runs levels);
  List.rev !out
;;

(* the host's packing: the frame's bits LSB first, 8 per byte *)
let pack bs = List.map (List.chunks_of bs ~length:8) ~f:(List.foldi ~init:0 ~f:(fun i a b -> a lor (b lsl i)))

(* ---- Drive ---- *)

let tx_run v2 =
  List.iter [ 12, [ [ 21; 1 ]; [ 21; 1 ]; [ 127; 31 ] ]; 15, [ [ 0; 0xA5 ] ]; 20, [ [ 85; 26; 0xC3 ] ] ] ~f:(fun (bits, frames) ->
    let t = H.create () in
    if v2 then H.load_v2 t (Protocols.sirc_tx_v2 ~prescale ~bits ~pin ~u ()) (Protocols.sirc_tx_v2_host ~bits) else H.load t (Protocols.sirc_tx ~prescale ~bits ~pin ~u ());
    let levels = ref [] in
    t.device
    <- (fun ~out ~oe ->
         levels := H.pin_level ~out ~oe pin :: !levels;
         H.pullups ~out ~oe);
    H.start t ();
    List.iter frames ~f:(fun v -> H.push_tx t (pack (frame_bits ~bits v)));
    H.cycles t ((List.length frames * 75 * tc) + (20 * tc));
    List.iter (decode (List.rev !levels)) ~f:print_endline)
;;

let%expect_test "SIRC transmitter (Drive), demodulated output: 12, 15 and 20 bits" =
  tx_run false;
  [%expect {|
    12-bit frame [21 1]: leader 3.94 + 1.00 T, marks 1.00..2.00 T, spaces 1.00..1.00 T, then 43.08 T high
    12-bit frame [21 1]: leader 3.92 + 1.00 T, marks 1.00..2.00 T, spaces 1.00..1.00 T, then 43.08 T high
    12-bit frame [127 31]: leader 3.92 + 1.00 T, marks 2.00..2.00 T, spaces 1.00..1.00 T, then 55.06 T high
    15-bit frame [0 165]: leader 3.94 + 1.00 T, marks 1.00..2.00 T, spaces 1.00..1.00 T, then 57.01 T high
    20-bit frame [85 26 195]: leader 3.94 + 1.00 T, marks 1.00..2.00 T, spaces 1.00..1.00 T, then 40.02 T high
    |}]
;;

(* v2 (R5, R6; 2026-12-11). Planted bugs: mutation/mutate.py "rework: sirc ..." *)
let%expect_test "SIRC transmitter v2 (cnt_b = last byte's bits): the same frames" =
  tx_run true;
  [%expect {|
    12-bit frame [21 1]: leader 3.94 + 1.00 T, marks 1.00..2.00 T, spaces 1.00..1.00 T, then 43.08 T high
    12-bit frame [21 1]: leader 3.92 + 1.00 T, marks 1.00..2.00 T, spaces 1.00..1.00 T, then 43.08 T high
    12-bit frame [127 31]: leader 3.92 + 1.00 T, marks 2.00..2.00 T, spaces 1.00..1.00 T, then 55.06 T high
    15-bit frame [0 165]: leader 3.94 + 1.00 T, marks 1.00..2.00 T, spaces 1.00..1.00 T, then 57.01 T high
    20-bit frame [85 26 195]: leader 3.94 + 1.00 T, marks 1.00..2.00 T, spaces 1.00..1.00 T, then 40.02 T high
    |}]
;;

(* ---- Check ---- *)

let monitor ?(v2 = false) ~bits wave =
  let t = H.create () in
  let spec = (if v2 then Protocols.sirc_monitor_v2 ~prescale ~bits ~pin ~u ~tol () else Protocols.sirc_monitor ~prescale ~bits ~pin ~u ~tol ()) in
  t.device <- (fun ~out:_ ~oe:_ -> 0xFF);
  if v2 then H.load_v2 t spec (Protocols.sirc_monitor_v2_host ~bits) else H.load t spec;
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
  let total = List.length wave + (40 * tc) in
  while t.cycle - t0 < total do
    if not (H.getb t.o.status.irq)
    then H.cycle t
    else if not (H.getb t.o.status.vlog_empty)
    then log := !log @ H.drain_vlog t
    else (
      frames := H.drain_rx t :: !frames;
      H.pulse t t.i.host.irq_ack 1)
  done;
  (* the host: invert each byte; the last byte holds the last bits right-aligned *)
  List.iter (List.rev !frames) ~f:(fun f ->
    let widths = match bits with 12 -> [ 8; 4 ] | 15 -> [ 8; 7 ] | _ -> [ 8; 8; 4 ] in
    if List.length f <> List.length widths
    then printf "%d bytes at an IRQ\n" (List.length f)
    else (
      let bs = List.concat (List.map2_exn f widths ~f:(fun b n -> List.init n ~f:(fun i -> ((lnot b) lsr i) land 1))) in
      let vals, _ = List.fold (fields ~bits) ~init:([], bs) ~f:(fun (acc, l) w -> (List.foldi (List.take l w) ~init:0 ~f:(fun i a b -> a lor (b lsl i)) :: acc, List.drop l w)) in
      printf "frame [%s]\n" (String.concat ~sep:" " (List.rev_map vals ~f:Int.to_string))));
  List.iter (!log @ H.drain_vlog t) ~f:(fun v ->
    printf "  %s at cycle %d in %s\n" (H.kind_name v.kind) (v.ts - t0) (List.nth_exn spec.locs v.loc).name);
  printf "  monitor drove the pin: %b\n" (H.get t.o.pins_oe <> 0)
;;

let%expect_test "SIRC monitor (Check): 12-, 15- and 20-bit frames, then planted faults" =
  let gap = level 1 (30 * tc) in
  let lead = level 1 (12 * tc) in
  let f ?marks ?lead ~bits v = encode ?marks ?lead (frame_bits ~bits v) @ gap in
  monitor ~bits:12 (lead @ f ~bits:12 [ 21; 1 ] @ f ~bits:12 [ 127; 31 ] @ f ~bits:12 [ 0; 0 ]);
  monitor ~bits:15 (lead @ f ~bits:15 [ 0; 0xA5 ] @ f ~bits:15 [ 100; 255 ]);
  monitor ~bits:20 (lead @ f ~bits:20 [ 85; 26; 0xC3 ]);
  (* one fault per run, each followed by a good frame: a 3T leader; a 1.5T mark (bit 4);
     a 12-bit monitor given a 15-bit frame; a 13-bit frame; an 11-bit frame *)
  let good = f ~bits:12 [ 9; 3 ] in
  monitor ~bits:12 (lead @ f ~lead:(3 * tc) ~bits:12 [ 21; 1 ] @ good);
  monitor ~bits:12 (lead @ f ~marks:[ 4, 3 * tc / 2 ] ~bits:12 [ 21; 1 ] @ good);
  monitor ~bits:12 (lead @ f ~bits:15 [ 21; 1 ] @ good);
  monitor ~bits:12 (lead @ encode (frame_bits ~bits:12 [ 21; 1 ] @ [ 1 ]) @ gap @ good);
  monitor ~bits:12 (lead @ encode (List.take (frame_bits ~bits:12 [ 21; 1 ]) 11) @ gap @ good);
  [%expect {|
    frame [21 1]
    frame [127 31]
    frame [0 0]
      monitor drove the pin: false
    frame [0 165]
    frame [100 255]
      monitor drove the pin: false
    frame [85 26 195]
      monitor drove the pin: false
    frame [9 3]
      UNEXPECTED at cycle 1202 in lead
      monitor drove the pin: false
    frame [9 3]
      UNEXPECTED at cycle 2282 in mk1_0
      monitor drove the pin: false
    3 bytes at an IRQ
      TIMEOUT at cycle 4113 in sp1
      monitor drove the pin: false
    3 bytes at an IRQ
      TIMEOUT at cycle 3873 in sp1
      monitor drove the pin: false
    3 bytes at an IRQ
      TIMEOUT at cycle 3473 in sp1
      monitor drove the pin: false
    |}]
;;

let%expect_test "SIRC monitor v2 (cnt_a, frame commit): the same lines" =
  let monitor = monitor ~v2:true in
  let gap = level 1 (30 * tc) in
  let lead = level 1 (12 * tc) in
  let f ?marks ?lead ~bits v = encode ?marks ?lead (frame_bits ~bits v) @ gap in
  monitor ~bits:12 (lead @ f ~bits:12 [ 21; 1 ] @ f ~bits:12 [ 127; 31 ] @ f ~bits:12 [ 0; 0 ]);
  monitor ~bits:15 (lead @ f ~bits:15 [ 0; 0xA5 ] @ f ~bits:15 [ 100; 255 ]);
  monitor ~bits:20 (lead @ f ~bits:20 [ 85; 26; 0xC3 ]);
  let good = f ~bits:12 [ 9; 3 ] in
  monitor ~bits:12 (lead @ f ~lead:(3 * tc) ~bits:12 [ 21; 1 ] @ good);
  monitor ~bits:12 (lead @ f ~marks:[ 4, 3 * tc / 2 ] ~bits:12 [ 21; 1 ] @ good);
  monitor ~bits:12 (lead @ f ~bits:15 [ 21; 1 ] @ good);
  monitor ~bits:12 (lead @ encode (frame_bits ~bits:12 [ 21; 1 ] @ [ 1 ]) @ gap @ good);
  monitor ~bits:12 (lead @ encode (List.take (frame_bits ~bits:12 [ 21; 1 ]) 11) @ gap @ good);
  [%expect {|
    frame [21 1]
    frame [127 31]
    frame [0 0]
      monitor drove the pin: false
    frame [0 165]
    frame [100 255]
      monitor drove the pin: false
    frame [85 26 195]
      monitor drove the pin: false
    frame [9 3]
      UNEXPECTED at cycle 1202 in lead
      monitor drove the pin: false
    frame [9 3]
      UNEXPECTED at cycle 2282 in mk1_0
      monitor drove the pin: false
    frame [9 3]
      TIMEOUT at cycle 4113 in sp1
      monitor drove the pin: false
    frame [9 3]
      TIMEOUT at cycle 3873 in sp1
      monitor drove the pin: false
    frame [9 3]
      TIMEOUT at cycle 3473 in sp1
      monitor drove the pin: false
    |}]
;;

let%expect_test "SIRC spec sizes and compiler warnings (40 MHz at /64: T = 375 ticks)" =
  List.iter [ 12; 15; 20 ] ~f:(fun bits ->
    List.iter
      [ Protocols.sirc_tx ~prescale:Layout.Prescale.div64 ~bits ~pin ~u:375 ()
      ; Protocols.sirc_monitor ~prescale:Layout.Prescale.div64 ~bits ~pin ~u:375 ~tol:75 ()
      ; Protocols.sirc_tx_v2 ~prescale:Layout.Prescale.div64 ~bits ~pin ~u:375 ()
      ; Protocols.sirc_monitor_v2 ~prescale:Layout.Prescale.div64 ~bits ~pin ~u:375 ~tol:75 ()
      ]
      ~f:(fun (s : Spec.t) ->
        ignore (Spec.compile ~warn:ignore s : _ array);
        printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s))));
  [%expect {|
    sirc12_tx: 8 locations, warnings []
    sirc12_monitor: 10 locations, warnings []
    sirc12_tx_v2: 8 locations, warnings []
    sirc12_monitor_v2: 10 locations, warnings []
    sirc15_tx: 9 locations, warnings []
    sirc15_monitor: 10 locations, warnings []
    sirc15_tx_v2: 8 locations, warnings []
    sirc15_monitor_v2: 10 locations, warnings []
    sirc20_tx: 10 locations, warnings []
    sirc20_monitor: 13 locations, warnings []
    sirc20_tx_v2: 10 locations, warnings []
    sirc20_monitor_v2: 13 locations, warnings []
    |}]
;;
