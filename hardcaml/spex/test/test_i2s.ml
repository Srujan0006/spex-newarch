(* I2S (Phase 4, WO-4.1).
   The oracle is an I2S receiver written from the Philips I2S bus specification, not
   from the specs: SCK, WS (0 = left channel, 1 = right) and SD; the transmitter changes
   SD and WS after SCK's falling edge and the receiver samples on the rising edge; data
   is two's complement MSB first; WS changes one SCK period before the MSB, so a word
   runs from the bit after one WS change to the bit that carries the next change
   [Memory: Philips Semiconductors, I2S bus specification (1986, revised 1996); not
   re-read].
   Measured (2026-12-06): the controller's three stereo frames decode at the oracle as
   16-bit left/right words, SCK 8 cycles high and low, SD and WS settled 8 cycles before
   every rise, SCK stopping when the TX FIFO runs dry. The receiver pushes the bench's
   frames without driving a pin and logs a 15-bit, a 17-bit and a 6-bit word as one
   UNEXPECTED each at the predicted rise.
   Planted bugs (by hand in src/protocols.ml, one at a time, 2026-12-06), each killed:
   controller: WS never turning high; WS turning low a bit late; LSB first; SCK high one
   cycle short; SCK never stopping; no WS-high lead-in; nine-bit bytes. Receiver: LSB
   first; the second byte shifting on at cnt 0; the LSB's WS level not checked; locking
   on WS turning high; the first byte's WS not checked. *)

open! Base
open! Stdio
open Spex
module H = Harness

let sck, ws, sd = 0, 1, 2
let hp = 8
let hex4 l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%04x"))

(* ---- the receiver oracle: (sck, ws, sd) per cycle ---- *)
let decode samples =
  let a = Array.of_list samples in
  let words = ref [] (* (ws of the word, value, bits) *) in
  let cur = ref None in
  let prev_ws = ref (-1) in
  let highs = ref [] and lows = ref [] and setup = ref Int.max_value in
  let last_rise = ref (-1) and last_fall = ref (-1) and last_change = ref (-1000) in
  Array.iteri a ~f:(fun i (c, w, d) ->
    if i > 0
    then (
      let pc, pw, pd = a.(i - 1) in
      if w <> pw || d <> pd then last_change := i;
      if pc = 0 && c = 1
      then (
        if !last_fall >= 0 then lows := (i - !last_fall) :: !lows;
        last_rise := i;
        setup := Int.min !setup (i - !last_change);
        (* the bit sampled now belongs to the word in progress; a WS change now means
           this bit is that word's LSB and the next bit starts the other channel *)
        (match !cur with
         | Some (ch, v, n) -> cur := Some (ch, (v lsl 1) lor d, n + 1)
         | None -> ());
        if !prev_ws >= 0 && w <> !prev_ws
        then (
          Option.iter !cur ~f:(fun x -> words := x :: !words);
          cur := Some (w, 0, 0));
        prev_ws := w);
      if pc = 1 && c = 0
      then (
        if !last_rise >= 0 then highs := (i - !last_rise) :: !highs;
        last_fall := i)));
  let words = List.rev !words in
  (* frames: a left word then a right word *)
  let rec frames = function
    | (0, l, 16) :: (1, r, 16) :: rest -> Printf.sprintf "L %04x R %04x" l r :: frames rest
    | (ch, v, n) :: rest -> Printf.sprintf "%s word of %d bits (%x)" (if ch = 0 then "left" else "right") n v :: frames rest
    | [] -> []
  in
  let mn l = List.fold l ~init:Int.max_value ~f:Int.min in
  frames words, mn !highs, mn !lows, !setup
;;

let tx_run frames =
  let t = H.create () in
  H.load t (Protocols.i2s_tx ~sck ~ws ~sd ~hp);
  let samples = ref [] in
  t.device
  <- (fun ~out ~oe ->
       let lv p = H.pin_level ~out ~oe p in
       samples := (lv sck, lv ws, lv sd) :: !samples;
       H.pullups ~out ~oe);
  H.start t ();
  H.push_tx t (List.concat_map frames ~f:(fun (l, r) -> [ l lsr 8; l land 0xFF; r lsr 8; r land 0xFF ]));
  H.cycles t ((List.length frames + 2) * 32 * 2 * hp);
  let fs, hi, lo, su = decode (List.rev !samples) in
  List.iter fs ~f:(printf "%s\n");
  printf "SCK high >= %d, low >= %d cycles; SD and WS settle >= %d cycles before each rise\n" hi lo su
;;

let%expect_test "I2S controller-transmitter (Drive): three stereo frames, then SCK stops" =
  tx_run [ 0x1234, 0xABCD; 0x8000, 0x7FFF; 0x0001, 0xFFFE ];
  [%expect {|
    L 1234 R abcd
    L 8000 R 7fff
    L 0001 R fffe
    SCK high >= 8, low >= 8 cycles; SD and WS settle >= 8 cycles before each rise
    |}]
;;

(* ---- Check: a controller in the testbench; the engine only watches ---- *)
(* words as (ws, value, bits); SD and WS change after falls; WS turns at the fall before
   each word's LSB *)
let wave words =
  let bits =
    List.concat_mapi words ~f:(fun k (ch, v, n) ->
      let next_ch = match List.nth words (k + 1) with Some (c, _, _) -> c | None -> 1 - ch in
      List.init n ~f:(fun i -> (if i = n - 1 then next_ch else ch), (v lsr (n - 1 - i)) land 1))
  in
  (* a lead-in period with WS high then low: the receiver locks on it *)
  List.concat_map ((1, 0) :: (0, 0) :: bits) ~f:(fun (w, d) -> List.init hp ~f:(fun _ -> 0, w, d) @ List.init hp ~f:(fun _ -> 1, w, d))
  @ List.init (4 * hp) ~f:(fun _ -> 0, 0, 0)
;;

let monitor ?(role = Layout.Role.check) words =
  let t = H.create () in
  let spec = Protocols.i2s_rx ~sck ~ws ~sd in
  t.device <- (fun ~out:_ ~oe:_ -> 0xF8);
  H.load t spec;
  H.set t.i.host.recover_loc 0;
  let w = ref (wave words) in
  let t0 = t.cycle in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       match !w with
       | (c, s, d) :: rest ->
         w := rest;
         0xF8 lor c lor (s lsl ws) lor (d lsl sd)
       | [] -> 0xF8);
  H.start t ~role ();
  H.cycles t (List.length !w + 50);
  printf "RX [%s]\n" (String.concat ~sep:" " (List.map (H.drain_rx t) ~f:(Printf.sprintf "%02x")));
  List.iter (H.drain_vlog t) ~f:(fun v ->
    printf "  %s at bus cycle %d in %s\n" (H.kind_name v.kind) (v.ts - t0) (List.nth_exn spec.locs v.loc).name);
  printf "  engine drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
;;

let st l r = [ 0, l, 16; 1, r, 16 ]

let%expect_test "I2S receiver (Check): good frames, a 15-bit word, a 17-bit word, a 6-bit word" =
  monitor (st 0x1234 0xABCD @ st 0x8000 0x7FFF @ st 0x0001 0xFFFE);
  monitor (st 0x1234 0xABCD @ [ 0, 0x4000, 15; 1, 0x7FFF, 16 ] @ st 0x0001 0xFFFE);
  monitor (st 0x1234 0xABCD @ [ 0, 0x8000, 17; 1, 0x7FFF, 16 ] @ st 0x0001 0xFFFE);
  monitor (st 0x1234 0xABCD @ [ 0, 0x2A, 6; 1, 0x7FFF, 16 ] @ st 0x0001 0xFFFE);
  (* bit k (from 0 after the two lead-in periods) rises at (2k + 1) hp + 2 hp * 2; + 2 *)
  let rise k = (((2 * k) + 1) * hp) + (4 * hp) + 2 in
  printf
    "predicted: the 15-bit word's LSB rise (WS high a bit early) %d; the 17-bit word's 16th rise (WS still low) %d; the 6-bit word's LSB rise %d\n"
    (rise (32 + 14))
    (rise (32 + 15))
    (rise (32 + 5));
  [%expect {|
    RX [12 34 ab cd 80 00 7f ff 00 01 ff fe]
      engine drove the pins: false
    RX [12 34 ab cd 80 00 01 ff fe]
      UNEXPECTED at bus cycle 778 in l1
      engine drove the pins: false
    RX [12 34 ab cd 40 00 01 ff fe]
      UNEXPECTED at bus cycle 794 in l1
      engine drove the pins: false
    RX [12 34 ab cd 00 01 ff fe]
      UNEXPECTED at bus cycle 634 in l0
      engine drove the pins: false
    predicted: the 15-bit word's LSB rise (WS high a bit early) 778; the 17-bit word's 16th rise (WS still low) 794; the 6-bit word's LSB rise 634
    |}]
;;

let%expect_test "I2S receiver (Drive): the same spec as a target's receiver" =
  monitor ~role:Layout.Role.drive (st 0x0F0F 0xF0F0);
  [%expect {|
    RX [0f 0f f0 f0]
      engine drove the pins: false
    |}]
;;

let%expect_test "I2S spec sizes and compiler warnings" =
  List.iter [ Protocols.i2s_tx ~sck ~ws ~sd ~hp; Protocols.i2s_rx ~sck ~ws ~sd ] ~f:(fun (s : Spec.t) ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    i2s_tx: 12 locations, warnings []
    i2s_rx: 8 locations, warnings []
    |}]
;;

let%expect_test "I2S controller-transmitter (Drive): a marked frame ends the stream, the next one restarts it (R3)" =
  let t = H.create () in
  H.load t (Protocols.i2s_tx ~sck ~ws ~sd ~hp);
  let samples = ref [] and rises = ref 0 and prev = ref 0 in
  t.device <- (fun ~out ~oe ->
    let lv p = H.pin_level ~out ~oe p in
    if !prev = 0 && lv sck = 1 then Int.incr rises;
    prev := lv sck;
    samples := (lv sck, lv ws, lv sd) :: !samples; H.pullups ~out ~oe);
  H.start t ();
  H.push_frame t [ 0x12; 0x34; 0xAB; 0xCD ];
  H.push_tx t [ 0x80; 0x00; 0x7F; 0xFF ];
  H.cycles t (4 * 32 * 2 * hp);
  let fs, _, _, _ = decode (List.rev !samples) in
  List.iter fs ~f:(printf "%s\n");
  (* one stream: 2 lead-in periods and 32 bits per frame. Here the stream stops after the
     marked frame (a stop period) and restarts with its own lead-in, which the oracle
     shows as two 1-bit words: 3 more rising edges *)
  printf "SCK rising edges: %d (one stream of two frames would be %d)\n" !rises (2 + 64);
  [%expect {|
    L 1234 R abcd
    left word of 1 bits (0)
    right word of 1 bits (0)
    L 8000 R 7fff
    SCK rising edges: 69 (one stream of two frames would be 66)
    |}]
;;
