(** A CAN 2.0A node on two pins, TXD and RXD, as a transceiver has them (not a pick of the draw). The library's specs use one open-drain pin, which cannot be wired
    to a transceiver: what comes back on RXD would be sent again. Here bit lane 0 sends on TXD and reads its bits back on RXD, lane 1 receives every frame on
    RXD, and the engine makes the acknowledge on TXD. One spec sends with arbitration, receives, acknowledges, and goes on after errors.
    Not covered: error flags (the node never sends one; it stays silent after an error), overload frames, the extended format, resynchronisation while sending.
    The other node is test/can_node.ml, written from the Bosch specification; the transceiver is a pair of delays. All of it is simulation. *)

open! Base
open! Stdio
open Spex
open Spec
open Layout
open Dkit
module C = Spex_test.Can_node

let txd = 0
and rxd = 1

(** The host pushes SOF to data as bits, highest first, filled up to whole bytes, and sets lane 0's [frame_bits]. Every good frame on the bus comes back, the node's
    own too: one that does not has lost the arbitration, or the log says why. The next is pushed only then, as a loss drops what is left in the TX FIFO. A frame is a
    byte with 3 bits (SOF and two of the identifier), 8 more of the identifier, its last bit with RTR, IDE, r0 and the length, then the data. Lane 1 finds the length
    and gives the data, but not the 19 bits before it: the engine reads those itself. [h<group>_<level><run>] is a bit of them, [t] a stuff bit; they run while lane 0
    sends too, as the arbitration may be lost there. [n]: cycles a bit. Recover location: 0. *)
let node ~n =
  let error name = loc name ~policy:Policy.recover ~inv:(0, 0) [] in
  let at k = always |> at k and mid = n / 2 in
  let name g v r = Printf.sprintf "h%d_%d%d" g v r in
  let is v = if v = 1 then pin_hi rxd always else pin_lo rxd always in
  let header g ~runs ~next =
    List.concat_map runs ~f:(fun (v, longest) ->
      List.concat (List.init longest ~f:(fun r ->
        let r = r + 1 in
        let here = name g v r and other = name g (1 - v) 1 in
        let taken, action = next v r in
        let push = edge ~goto:taken (always |> after (mid + 2) |> flag Flag.cnt_zero) (action |> rx Rx_op.push) in
        let sample goto = edge ~goto (at mid) (nop |> rx ~pin:rxd Rx_op.shift_msb |> cnt Cnt_op.dec) in
        if r < 5
        then [ loc here [ edge ~goto:other (is (1 - v)) (nop |> reset 0); sample here; push; edge ~goto:(if r = longest then here else name g v (r + 1)) (at (n - 1)) (nop |> reset 0) ] ]
        else
          (* only after its middle is a fifth equal bit certain: a change before that ends the fourth, a little late *)
          [ loc here [ edge ~goto:other (is (1 - v)) (nop |> reset 0); sample (name g v 6) ]
          ; loc (name g v 6)
              [ edge ~goto:(Printf.sprintf "t%d_%d" g (1 - v)) (is (1 - v)) (nop |> reset 0); push
              ; (* six equal bits: lane 1 has seen the error too *)
                edge ~goto:"frame" (at (n + (mid / 2))) nop ]
          ])))
  in
  let stuff g = List.map [ 0; 1 ] ~f:(fun v -> loc (Printf.sprintf "t%d_%d" g v) [ edge ~goto:(name g (1 - v) 1) (is (1 - v)) (nop |> reset 0); edge ~goto:(name g v 2) (at (n - 1)) (nop |> reset 0) ]) in
  let begin_ = nop |> reset 0 |> cnt Cnt_op.load_a in
  { name = "can_node"
  ; locs =
      [ (* ten recessive bits after the last change: the ACK delimiter, the end of frame and two bits of the intermission *)
        loc "quiet" ~entry:(nop |> set txd true)
          [ edge ~goto:"quiet" (always |> changes rxd) (nop |> reset 0); edge ~goto:"clear" (always |> pin_hi rxd |> after (10 * n)) (nop |> lane Lane_cmd.reset) ]
      ; loc "clear" [ edge ~goto:"arm" always (nop |> lane (Lane_cmd.go 1)) ]
      ; loc "arm" [ edge ~goto:"idle" always (nop |> lane (Lane_cmd.crc 1)) ]
      ; loc "idle" ~accepting:true
          [ edge ~goto:"h1_01" (is 0) begin_; edge ~goto:"start" (always |> after (11 * n) |> not_flag Flag.tx_empty) (nop |> lane (Lane_cmd.go 0) |> reset 0) ]
      ; loc "start" [ edge ~goto:"sof" always (nop |> lane (Lane_cmd.crc 0)) ]
      ; loc "sof" [ edge ~goto:"h1_01" (is 0) begin_; edge ~goto:"no_answer" (at n) (nop |> lane (Lane_cmd.end_ 0)) ]
      ]
      @ header 1 ~runs:[ 0, 3; 1, 2 ] ~next:(fun v r -> name 2 v r, nop |> cnt Cnt_op.load_b)
      @ header 2 ~runs:[ 0, 5; 1, 5 ] ~next:(fun v r -> name 3 v (if r = 5 then 6 else r), nop |> cnt Cnt_op.load_b)
      @ header 3 ~runs:[ 0, 5; 1, 5 ] ~next:(fun _ _ -> "frame", nop)
      @ stuff 2 @ stuff 3
      @ [ loc "frame"
            [ edge ~goto:"lost" (always |> flag (Flag.lane_error 0)) (nop |> lane (Lane_cmd.end_ 0)); edge ~goto:"frame_error" (always |> flag (Flag.lane_error 1)) (nop |> lane (Lane_cmd.end_ 0))
            ; edge ~goto:"check" (always |> flag (Flag.lane_done 1)) (nop |> reset 0) ]
        ; (* another node was stronger, or the bus did not follow: drop the rest of the own frame; lane 1 goes on *)
          loc "lost" [ edge ~goto:"lost" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load); edge ~goto:"theirs" always nop ]
        ; loc "theirs"
            [ edge ~goto:"frame_error" (always |> flag (Flag.lane_error 1)) (nop |> lane (Lane_cmd.end_ 0)); edge ~goto:"check" (always |> flag (Flag.lane_done 1)) (nop |> reset 0) ]
        ; loc "check" [ edge ~goto:"before_ack" (always |> flag (Flag.lane_crc_ok 1)) nop; edge ~goto:"frame_error" always (nop |> lane (Lane_cmd.end_ 0)) ]
        ; (* lane 1 is done in the middle of the last CRC bit, and lane 0, if the frame is its own, at the end of that bit. 5 cycles for the way in and out *)
          loc "before_ack"
            [ edge ~goto:"acknowledge" (always |> flag (Flag.lane_done 0)) (nop |> lane (Lane_cmd.end_ 0) |> reset 0); edge ~goto:"ack" (at (n + mid - 5)) (nop |> set txd false |> reset 0) ]
        ; loc "ack" [ edge ~goto:"good" (at (n - 1)) (nop |> set txd true |> lane (Lane_cmd.end_ 1)) ]
        ; loc "acknowledge"
            [ edge ~goto:"good" (at (n + mid) |> pin_lo rxd) (nop |> lane (Lane_cmd.end_ 1)); edge ~goto:"not_acknowledged" (at (n + mid)) (nop |> lane (Lane_cmd.end_ 1)) ]
        ; loc "good" [ edge ~goto:"quiet" always (rx_push_commit ~partial:true nop |> reset 0) ]
        ; error "frame_error"
        ; error "not_acknowledged"
        ; error "no_answer"
        ]
  }
;;

let host = { Host.default with rx_commit = true; cnt_a = 3; cnt_b = 8 }

let lane ~n ~dir ~frame_bits : int Lane_cfg.t =
  { dir; div_int = n; div_frac = 0; clk_pin_en = 0; clk_pin = 0; clk_edge = 0; code = Code.nrz; stuff = 1; stuff_len = 5; poly = 0x4599 lsl 17; init = 0; crc_width = 15; crc_inv = 0
  ; sync = 0; sync_mask = 0; data_pin = rxd; lsb_first = 0; readback = 1 - dir; frame_bits; skip = 19 * dir; len_en = dir; len_pos = 18 * dir; len_max = 8 * dir; crc_resid = 0
  ; ck_en = 0; cpol = 0; cpha = 0; samp_lane = 0; samp_dly = 0; align = 0 }
;;

let bytes f = List.chunks_of (C.header_and_data f) ~length:8 |> List.map ~f:(List.foldi ~init:0 ~f:(fun k a b -> a lor (b lsl (7 - k))))

(** Whole frames out of the bytes from the RX FIFO. *)
let rec frames : int list -> C.frame list = function
  | a :: b :: c :: rest ->
    let data, rest = List.split_n rest (Int.min (c land 15) 8) in
    { C.id = ((a land 3) lsl 9) lor (b lsl 1) lor (c lsr 7); data } :: frames rest
  | _ -> []
;;

type result =
  { got : C.frame list
  ; log : string list
  ; path : string list
  ; levels : (int * int) list
  }

(** A run. [mine]: the chip's frames, each with the bit time at which the host pushes it. [theirs]: the other node's, each sent as soon as the bus lets it. [there] and
    [back]: the transceiver's delays TXD to bus and bus to RXD, in cycles; [far]: the cable, each way. [alone]: nobody acknowledges. [wrong]: number of the other
    node's frame that gets a wrong CRC. [flip]: the bit time in which RXD is upside down.
    [other_n]: the other node's cycles a bit, if its clock differs. *)
let run ?(n = 80) ?other_n ?(there = 5) ?(back = 5) ?(far = 1) ?(alone = false) ?(wrong = -1) ?(flip = -1) ?(mine = []) ?(theirs = []) ~bits () =
  let frame_bits = match mine with (_, f) :: _ -> List.length (C.header_and_data f) | [] -> 19 in
  let setup (h : Spex_test.Harness.t) =
    let put l cfg = Lane_cfg.iter2 l cfg ~f:Spex_test.Harness.set in
    put h.i.host.lane0 (lane ~n ~dir:0 ~frame_bits);
    put h.i.host.lane1 (lane ~n ~dir:1 ~frame_bits:83);
    Spex_test.Harness.set h.i.host.pin_src (fst (Pin_src.pack [ txd, Pin_src.lane0_and_engine ]))
  in
  let l = Fast.load ~host ~rx_lanes:[ 1 ] ~setup (node ~n) in
  let other = C.create ~idle_needed:12 ~n:(Option.value other_n ~default:n) () in
  let delay k init = let q = Queue.of_list (List.init k ~f:(fun _ -> init)) in fun x -> Queue.enqueue q x; Queue.dequeue_exn q in
  let out_way = delay there 1 and in_way = delay back 1 and to_far = delay far 1 and from_far = delay far 1 in
  let result = Fast.run l ~role:Role.drive ~recover:0 ~idle:3 (fun t ->
    let t0 = t.o.timestamp in
    let rx = ref [] and log = ref [] and path = ref [] and levels = ref [] in
    let fifo = ref [] and mine = ref mine and theirs = ref (List.mapi theirs ~f:(fun k f -> k, f)) in
    let h = t.h.i.host in
    let rx_pin = ref 1 in
    for c = 0 to (bits * n) - 1 do
      take t ~t0 ~rx ~log;
      (match !mine with (at, f) :: rest when c >= at * n -> fifo := !fifo @ bytes f; mine := rest | _ -> ());
      (match !fifo with
       | b :: rest when Queue.length t.h.model.tx_fifo < Model.fifo_depth -> Spex_test.Harness.set h.tx_data b; Spex_test.Harness.set h.tx_push 1; fifo := rest
       | _ -> Spex_test.Harness.set h.tx_push 0);
      (match !theirs with
       | (k, f) :: rest when Option.is_none other.pending && (match other.role with Idle -> true | _ -> false) -> other.corrupt <- k = wrong; C.send other f; theirs := rest
       | _ -> ());
      if t.o.pins_oe land bit rxd <> 0 then failwith "the chip drives RXD";
      let txd_level = if t.o.pins_oe land 1 = 1 then t.o.pins_out land 1 else 1 in
      let bus = out_way txd_level land from_far (if alone then 1 else other.drive) in
      C.step other ~bus:(to_far bus);
      rx_pin := in_way bus lxor (if c / n = flip then 1 else 0);
      let pins = txd_level lor (!rx_pin lsl rxd) in
      Fast.step t ~pins;
      (match !levels with (p, k) :: rest when p = pins -> levels := (p, k + 1) :: rest | l -> levels := (pins, 1) :: l);
      let name = t.names.(t.o.cur_loc) in
      (match !path with x :: _ when String.equal x name -> () | _ -> path := name :: !path)
    done;
    take t ~t0 ~rx ~log;
    if t.o.drops <> 0 then failwith "a FIFO dropped something";
    { got = frames (List.rev !rx); log = List.rev_map !log ~f:(fun (e : entry) -> e.kind ^ " in " ^ e.loc); path = List.rev !path; levels = List.rev !levels })
  in
  result, other
;;

let show l = if List.is_empty l then "nothing" else String.concat ~sep:" " (List.map l ~f:(fun (f : C.frame) -> Printf.sprintf "%03x:%s" f.id (String.concat (List.map f.data ~f:(Printf.sprintf "%02x")))))
let report name (r, (o : C.t)) =
  printf "%s: chip has %s; other node has %s, sent %s; log: %s\n" name (show r.got) (show (List.rev o.received)) (show (List.rev o.sent)) (if List.is_empty r.log then "empty" else String.concat ~sep:", " r.log)
;;

let f id data : C.frame = { id; data }

(* 500 kbit/s; the transceiver takes 250 ns for the way out and back; ISO 11898-2 allows 255 *)
let%expect_test "the node sends, and the other node acknowledges" =
  report "three frames" (run ~mine:[ 0, f 0x123 [ 0xDE; 0xAD ]; 130, f 0x000 [ 0; 0 ]; 260, f 0x7FF [ 0xFF; 0xFF ] ] ~bits:400 ());
  report "nobody there" (run ~alone:true ~mine:[ 0, f 0x123 [ 0xDE; 0xAD ] ] ~bits:130 ());
  [%expect {|
    three frames: chip has 123:dead 000:0000 7ff:ffff; other node has 123:dead 000:0000 7ff:ffff, sent nothing; log: empty
    nobody there: chip has nothing; other node has 123:dead, sent nothing; log: TIMEOUT in not_acknowledged
    |}]
;;

let%expect_test "the node receives every length, acknowledges, and goes on after a wrong CRC" =
  let all = List.init 9 ~f:(fun k -> f (0x100 + (k * 0x5B)) (List.init k ~f:(fun j -> (j * 0x3D) land 0xFF))) in
  let r, o = run ~theirs:all ~bits:1250 () in
  printf "0 to 8 bytes: %s, %d of 9 acknowledged, log: %d entries\n" (if [%equal: C.frame list] r.got all then "all right" else "WRONG " ^ show r.got) (List.length o.sent) (List.length r.log);
  printf "last one acknowledged: %s\n" (Sexp.to_string [%sexp (o.acked : bool option)]);
  let r, o = run ~theirs:[ f 0x155 [ 0x12; 0x34 ] ] ~wrong:0 ~bits:110 () in
  report "wrong CRC" (r, o);
  printf "acknowledged: %s\n" (Sexp.to_string [%sexp (o.acked : bool option)]);
  report "wrong CRC, then a good frame" (run ~theirs:[ f 0x155 [ 0x12; 0x34 ]; f 0x2AA [ 0x56 ] ] ~wrong:0 ~bits:260 ());
  [%expect {|
    0 to 8 bytes: all right, 9 of 9 acknowledged, log: 0 entries
    last one acknowledged: (true)
    wrong CRC: chip has nothing; other node has nothing, sent nothing; log: TIMEOUT in frame_error
    acknowledged: (false)
    wrong CRC, then a good frame: chip has 2aa:56; other node has nothing, sent 2aa:56; log: TIMEOUT in frame_error
    |}]
;;

(* both start together: the other node counts 12 recessive bits, the chip's frame is pushed early *)
let%expect_test "arbitration" =
  let lost = run ~mine:[ 0, f 0x123 [ 0x11 ]; 120, f 0x123 [ 0x11 ] ] ~theirs:[ f 0x122 [ 0x22 ] ] ~bits:260 () in
  report "the other node is stronger; the host sends again" lost;
  printf "locations: %s\n" (String.concat ~sep:" " (fst lost).path);
  report "the chip is stronger" (run ~mine:[ 0, f 0x123 [ 0x11 ] ] ~theirs:[ f 0x124 [ 0x44 ] ] ~bits:260 ());
  [%expect {|
    the other node is stronger; the host sends again: chip has 122:22 123:11; other node has 123:11, sent 122:22; log: empty
    locations: quiet clear arm idle start sof h1_01 h1_02 h1_03 h2_03 h2_04 h2_11 h2_01 h2_02 h2_03 h2_11 h2_01 h2_02 h2_03 h2_04 h2_11 h3_11 h3_01 h3_02 h3_03 h3_04 h3_05 h3_06 t3_1 h3_01 h3_02 h3_11 frame lost theirs check before_ack ack good quiet clear arm idle start sof h1_01 h1_02 h1_03 h2_03 h2_11 h2_01 h2_02 h2_11 h2_01 h2_02 h2_03 h2_11 h3_11 h3_12 h3_01 h3_02 h3_03 h3_04 h3_05 h3_06 t3_1 h3_01 h3_11 frame check before_ack acknowledge good quiet clear arm idle
    the chip is stronger: chip has 123:11 124:44; other node has 123:11, sent 124:44; log: empty
    |}]
;;

(* both nodes send random frames of a random length at once, in 96 runs: the stronger goes first, and both frames arrive on both sides *)
let%expect_test "random frames, both nodes starting together" =
  let one ?off seed =
    let g = Splittable_random.of_int seed in
    let r lo hi = Splittable_random.int g ~lo ~hi in
    let frame () = f (r 0 0x7FF) (List.init (r 0 8) ~f:(fun _ -> if r 0 2 = 0 then 0 else r 0 255)) in
    let a = frame () in
    let b = { (frame ()) with id = a.id lxor r 1 0x7FF } in
    let n = if Option.is_some off then 160 else if seed % 2 = 0 then 40 else 80 in
    (* the host sends its frame again if it lost *)
    let first = a.id < b.id in
    let x, o = run ~n ?other_n:(Option.map off ~f:(( + ) n)) ~mine:(if first then [ 0, a ] else [ 0, a; 160, a ]) ~theirs:[ b ] ~bits:340 () in
    (List.is_empty x.log && List.equal C.equal_frame x.got (if first then [ a; b ] else [ b; a ]) && List.equal C.equal_frame o.received [ a ] && [%equal: bool option] o.acked (if first then Some true else o.acked)), first
  in
  let r = Fast.pmap (List.range 0 96) ~f:one in
  printf "%d of 96 right; the chip was stronger in %d\n" (List.count r ~f:fst) (List.count r ~f:snd);
  List.iter [ -1; 1 ] ~f:(fun off -> printf "other node's clock %+.1f %% off: %d of 24 right\n" (Float.of_int off /. 1.6) (List.count (Fast.pmap (List.range 100 124) ~f:(one ~off)) ~f:fst));
  [%expect {|
    96 of 96 right; the chip was stronger in 50
    other node's clock -0.6 % off: 24 of 24 right
    other node's clock +0.6 % off: 24 of 24 right
    |}]
;;

(* RXD upside down for one bit, at every place in and after a frame *)
let%expect_test "one wrong bit on RXD" =
  let a = f 0x2C5 [ 0x3C; 0x00; 0xF1 ] and b = f 0x155 [ 0x12 ] in
  let count name runs =
    let n p = List.count runs ~f:p in
    printf "%s: %d places; frame lost and logged at %d, right at %d, lost without a log entry at %d, a wrong frame at %d; the next frame right at %d\n" name (List.length runs)
      (n (fun ((r : result), _) -> (not (List.mem r.got a ~equal:C.equal_frame)) && not (List.is_empty r.log)))
      (n (fun (r, _) -> List.mem r.got a ~equal:C.equal_frame))
      (n (fun (r, _) -> (not (List.mem r.got a ~equal:C.equal_frame)) && List.is_empty r.log))
      (n (fun (r, _) -> List.exists r.got ~f:(fun x -> not (C.equal_frame x a || C.equal_frame x b))))
      (n (fun (r, _) -> List.mem r.got b ~equal:C.equal_frame))
  in
  count "receiving" (Fast.pmap (List.range 13 75) ~f:(fun flip -> let r, o = run ~flip ~theirs:[ a; b ] ~bits:190 () in r, List.length o.received));
  count "sending" (Fast.pmap (List.range 12 75) ~f:(fun flip -> let r, o = run ~flip ~mine:[ 0, a ] ~theirs:[] ~bits:190 () in r, List.length o.received));
  [%expect {|
    receiving: 62 places; frame lost and logged at 62, right at 0, lost without a log entry at 0, a wrong frame at 0; the next frame right at 62
    sending: 63 places; frame lost and logged at 63, right at 0, lost without a log entry at 0, a wrong frame at 0; the next frame right at 0
    |}]
;;

(* the longest delay from TXD to RXD with which two frames go out and come back, and one is received and acknowledged *)
let%expect_test "how slow the transceiver may be" =
  let good n d =
    let m = [ 0, f 0x123 [ 0xDE; 0xAD ]; 130, f 0x2A5 [ 0x00; 0xFF ] ] in
    let r, o = run ~n ~there:(d / 2) ~back:(d - (d / 2)) ~far:0 ~mine:m ~bits:270 () in
    let r', o' = run ~n ~there:(d / 2) ~back:(d - (d / 2)) ~far:0 ~theirs:[ f 0x456 [ 1; 2 ] ] ~bits:130 () in
    List.is_empty r.log && List.equal C.equal_frame r.got (List.map m ~f:snd) && List.length o.received = 2 && List.length r'.got = 1 && [%equal: bool option] o'.acked (Some true)
  in
  [ 1000, 40, [ 4; 8; 10; 12; 14; 15; 16; 17; 18; 20 ]; 500, 80, [ 10; 20; 30; 34; 35; 36; 37; 38; 40; 44 ]; 250, 160, [ 20; 50; 60; 70; 74; 75; 76; 77; 78; 84 ] ]
  |> List.iter ~f:(fun (rate, n, ds) ->
    let r = Fast.pmap ds ~f:(fun d -> d, good n d) in
    let works = List.filter_map r ~f:(fun (d, ok) -> Option.some_if ok d) and fails = List.filter_map r ~f:(fun (d, ok) -> Option.some_if (not ok) d) in
    printf "%d kbit/s: right up to %d ns, wrong from %s ns\n" rate (25 * List.fold works ~init:0 ~f:Int.max) (match fails with [] -> "none" | d :: _ -> Int.to_string (25 * d)));
  [%expect {|
    1000 kbit/s: right up to 425 ns, wrong from 450 ns
    500 kbit/s: right up to 925 ns, wrong from 950 ns
    250 kbit/s: right up to 1925 ns, wrong from 1950 ns
    |}]
;;

let%expect_test "read by sigrok, on RXD" =
  let r, _ = run ~mine:[ 0, f 0x123 [ 0xDE; 0xAD ] ] ~theirs:[ f 0x456 [ 0x01; 0x80; 0xFF ] ] ~bits:300 () in
  in_temp (fun dir ->
    sigrok ~dir r.levels ~names:[ "txd"; "rxd" ] ~decoder:"can:can_rx=rxd:nominal_bitrate=500000" ~filter:"can=id:dlc:data:crc-sequence:ack-slot:warnings" "can" |> String.concat ~sep:" | " |> print_endline);
  [%expect {| Identifier: 291 (0x123) | Data length code: 2 | Data byte 0: 0xde | Data byte 1: 0xad | CRC-15 sequence: 0x0b6e | ACK slot: ACK | Identifier: 1110 (0x456) | Data length code: 3 | Data byte 0: 0x01 | Data byte 1: 0x80 | Data byte 2: 0xff | CRC-15 sequence: 0x7257 | ACK slot: ACK |}]
;;

(* why one pin is not enough: RXD pulls the chip's pin low, the transceiver takes that for TXD and holds the bus *)
let%expect_test "the library's one-pin receiver with TXD and RXD tied to its pin" =
  let n = 80 in
  let l = Fast.load ~setup:(fun h -> Lane_cfg.iter2 h.i.host.lane1 { (lane ~n ~dir:1 ~frame_bits:83) with data_pin = 0 } ~f:Spex_test.Harness.set; Spex_test.Harness.set h.i.host.open_drain 1) (Protocols.can_rx ~pin:0 ~n) in
  let other = C.create ~n () in
  C.send other (f 0x123 [ 0xDE ]);
  let pin = ref 1 and low = ref 0 and longest = ref 0 in
  ignore
    (drive l ~device:(fun ~out ~oe ->
       let chip = if oe land 1 = 1 then out land 1 else 1 in
       let bus = !pin land other.drive in
       C.step other ~bus;
       pin := chip land bus;
       low := if bus = 0 then !low + 1 else 0;
       longest := Int.max !longest !low;
       0xFE lor !pin) ~tx:[] ~cycles:(200 * n)
     : driven);
  printf "the bus is held dominant for %d bits, to the end of the run\n" (!longest / n);
  [%expect {| the bus is held dominant for 189 bits, to the end of the run |}]
;;
