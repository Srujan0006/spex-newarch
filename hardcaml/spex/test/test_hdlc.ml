(* HDLC (Phase 4, WO-4.1).
   The oracles are written from the HDLC frame structure, not from the specs: a frame
   is a flag 01111110, the address, control and information octets and a 16-bit FCS,
   then a flag; octets go LSB first; between the flags the transmitter inserts a 0
   after five consecutive ones and the receiver removes it; seven or more ones abort a
   frame; the FCS is the CRC-16 of ITU-T X.25 (x^16 + x^12 + x^5 + 1, from all ones,
   inverted, sent low octet first), and the CRC over the octets and the FCS leaves
   0xF0B8; on a synchronous line the transmitter changes data after the clock's falling
   edge and the receiver samples on the rising edge [Memory: ISO/IEC 13239 frame
   structure and transparency; ITU-T X.25 FCS; not re-read]. The oracle CRC is the usual
   byte-wise reflected algorithm, not the lane's wire-order register.
   Measured (2026-12-06): the transmitter's frames (with 0x7E, 0x7D and runs of ones in
   the data) decode at the oracle with good FCS; the engine sends the flags and the lane
   the stuffed data and FCS on the same clock falls. The receiver pushes each frame with
   its FCS and raises the IRQ per frame, through separate flags with 15 ones of idle, a
   shared flag and three flags between frames, without driving a pin; a bad FCS is one
   TIMEOUT at the predicted cycle and the next frame still arrives; an abort is quiet;
   started inside stuffed data it waits for a real flag.
   Found on the way: the closing flag came a bit late (a fall is not kept for the next
   cycle, and the lane's done flag is registered), so the engine starts it on the done
   flag alone.
   Planted bugs (by hand in src/protocols.ml, one at a time, 2026-12-06), each killed:
   transmitter: a flag ending in 1; GO a bit early; no CRC command; the engine holding
   the line low during the frame; no closing flag. Lane settings: a zero after six ones;
   the FCS not inverted; MSB first; the residual not bit-reversed. Receiver: the lane
   started a bit late; no 8-bit rule; an abort taken as a bad frame; the CRC result
   inverted; a flag of five ones; no IRQ for a good frame. *)

open! Base
open! Stdio
open Spex
module H = Harness

let clk, dat = 0, 1
let hp = 8
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

let x25 data =
  let crc = ref 0xFFFF in
  List.iter data ~f:(fun b ->
    crc := !crc lxor b;
    for _ = 1 to 8 do
      crc := if !crc land 1 = 1 then (!crc lsr 1) lxor 0x8408 else !crc lsr 1
    done);
  !crc
;;

(* ---- the receiver oracle: bits sampled on clock rises ---- *)
let decode bits =
  let out = ref [] in
  let ones = ref 0 in
  let in_frame = ref false in
  let buf = ref [] (* destuffed bits, newest first *) in
  let finish () =
    let bs = List.rev !buf in
    (* drop the 7 bits of the closing flag that went into the buffer (0111111) *)
    let n = List.length bs - 7 in
    if n > 0
    then (
      let bs = List.take bs n in
      if n % 8 <> 0
      then out := Printf.sprintf "frame of %d bits (not whole octets)" n :: !out
      else (
        let octets = List.chunks_of bs ~length:8 |> List.map ~f:(fun o -> List.foldi o ~init:0 ~f:(fun i a b -> a lor (b lsl i))) in
        let good = x25 octets = 0xF0B8 in
        out := Printf.sprintf "frame [%s] FCS %s" (hex (List.take octets (List.length octets - 2))) (if good then "good" else "BAD") :: !out))
  in
  List.iter bits ~f:(fun b ->
    if b = 1
    then (
      Int.incr ones;
      if !ones = 7 && !in_frame
      then (
        (* seven ones right after a flag are idle; after frame bits, an abort *)
        if List.length !buf > 6 then out := "abort" :: !out;
        in_frame := false);
      if !in_frame then buf := 1 :: !buf)
    else (
      if !ones = 6
      then (
        (* a flag: closes a frame in progress, opens the next *)
        if !in_frame then finish ();
        in_frame := true;
        buf := [])
      else if !ones = 5 && !in_frame
      then () (* an inserted zero: dropped *)
      else if !in_frame
      then buf := 0 :: !buf;
      ones := 0));
  List.rev !out
;;

let lane_csr t cfg = Layout.Lane_cfg.iter2 t.H.i.host.lane0 cfg ~f:H.set

let tx_run ?(keep = true) frames =
  let t = H.create () in
  H.load t (Protocols.hdlc_tx ~clk ~txd:dat ());
  H.set t.i.host.keep_chg (Bool.to_int keep);
  H.set t.i.host.pin_src (Layout.Pin_src.lane0_and_engine lsl (3 * dat));
  let bits = ref [] in
  let now = ref 0 in
  t.device
  <- (fun ~out ~oe ->
       (* the DCE's clock: 8 cycles low, 8 high; the line is sampled at each rise *)
       let c = if !now % (2 * hp) < hp then 0 else 1 in
       let d = H.pin_level ~out ~oe dat in
       if !now % (2 * hp) = hp then bits := d :: !bits;
       Int.incr now;
       0xFC lor c lor (d lsl dat));
  H.start t ();
  List.iter frames ~f:(fun f ->
    lane_csr t (Protocols.hdlc_lane_cfg ~dir:0 ~clk ~data:dat ~frame_bits:(8 * List.length f));
    H.push_tx t f;
    H.cycles t ((List.length f + 6) * 10 * 2 * hp));
  List.iter (decode (List.rev !bits)) ~f:(printf "%s\n")
;;

let%expect_test "HDLC transmitter (Drive): frames that need zero insertion" =
  tx_run [ [ 0xFF; 0x03; 0x7E; 0x7D; 0x1F; 0xF8 ]; [ 0x01; 0x73 ]; [ 0xFF; 0xFF; 0xFF ] ];
  [%expect {|
    frame [ff 03 7e 7d 1f f8] FCS good
    frame [01 73] FCS good
    frame [ff ff ff] FCS good
    |}]
;;

(* M1: the closing flag waits on a clock fall and the lane's done flag, which turns true a
   cycle after the fall; without keep_chg the fall is gone by then (the old limit) *)
let%expect_test "HDLC transmitter without keep_chg misses the closing flag" =
  tx_run ~keep:false [ [ 0x01; 0x73 ] ];
  [%expect {| frame of 33 bits (not whole octets) |}]
;;

(* ---- Check: a transmitter in the testbench; the engine only watches ---- *)
let stuff bits =
  let ones = ref 0 in
  List.concat_map bits ~f:(fun b ->
    if b = 1
    then (
      Int.incr ones;
      if !ones = 5 then (ones := 0; [ 1; 0 ]) else [ 1 ])
    else (ones := 0; [ 0 ]))
;;

let frame_bits ?(bad_fcs = false) ?(abort_at = -1) octets =
  let f = x25 octets lxor 0xFFFF in
  let f = if bad_fcs then f lxor 0x0100 else f in
  let all = octets @ [ f land 0xFF; f lsr 8 ] in
  let bits = List.concat_map all ~f:(fun o -> List.init 8 ~f:(fun i -> (o lsr i) land 1)) in
  let bits = stuff bits in
  if abort_at >= 0 then List.take bits abort_at @ List.init 8 ~f:(fun _ -> 1) else bits
;;

let flag = [ 0; 1; 1; 1; 1; 1; 1; 0 ] (* 0x7E, LSB first: the bench's own, not the spec's *)

(* (clk, dat) per cycle: data changes when the clock falls *)
let wave bits =
  List.concat_map ((List.init 10 ~f:(fun _ -> 1)) @ bits @ List.init 12 ~f:(fun _ -> 1)) ~f:(fun d ->
    List.init hp ~f:(fun _ -> 0, d) @ List.init hp ~f:(fun _ -> 1, d))
;;

let monitor ?(role = Layout.Role.check) bits =
  let t = H.create () in
  let spec = Protocols.hdlc_rx ~clk ~rxd:dat () in
  t.device <- (fun ~out:_ ~oe:_ -> 0xFE);
  H.load t spec;
  lane_csr t (Protocols.hdlc_lane_cfg ~dir:1 ~clk ~data:dat ~frame_bits:0xFFFF);
  H.set t.i.host.recover_loc (Spec.index_of spec "run0");
  H.set t.i.host.rx_wm 31;
  let w = ref (wave bits) in
  let t0 = t.cycle in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       match !w with
       | (c, d) :: rest ->
         w := rest;
         0xFC lor c lor (d lsl dat)
       | [] -> 0xFE);
  H.start t ~role ();
  let frames = ref [] and log = ref [] in
  let total = List.length !w + 50 in
  while t.cycle - t0 < total do
    if not (H.getb t.o.status.irq)
    then H.cycle t
    else if not (H.getb t.o.status.vlog_empty)
    then log := !log @ H.drain_vlog t
    else (
      frames := H.drain_rx t :: !frames;
      H.pulse t t.i.host.irq_ack 1)
  done;
  List.iter (List.rev !frames) ~f:(fun f -> printf "frame [%s]\n" (hex f));
  List.iter (!log @ H.drain_vlog t) ~f:(fun v ->
    printf "  %s at bus cycle %d in %s\n" (H.kind_name v.kind) (v.ts - t0) (List.nth_exn spec.locs v.loc).name);
  printf "  engine drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
;;

let a = [ 0xFF; 0x03; 0x7E; 0x7D ]
let b = [ 0x01; 0x73 ]

let%expect_test "HDLC receiver (Check): frames, a shared flag, repeated flags, a bad FCS, an abort" =
  (* separate flags with 15 ones of idle between, then a shared flag, then three flags
     between frames *)
  monitor (flag @ frame_bits a @ flag @ List.init 15 ~f:(fun _ -> 1) @ flag @ frame_bits b @ flag @ frame_bits a @ flag @ flag @ flag @ frame_bits b @ flag);
  monitor (flag @ frame_bits a @ flag @ frame_bits ~bad_fcs:true b @ flag @ frame_bits a @ flag);
  monitor (flag @ frame_bits a @ flag @ frame_bits ~abort_at:10 b @ flag @ frame_bits a @ flag);
  (* started in the middle of a frame whose inserted zeros make 0111110 patterns: only a
     real flag (six ones) starts a frame *)
  monitor (List.drop (frame_bits [ 0x1F; 0xF8; 0x3E; 0x7C ]) 3 @ flag @ frame_bits b @ flag);
  (* the bad frame's closing flag ends with bit k (10 idle bits first); its rise is at
     16 k + 8; + 2 for the synchroniser; the edge resets clock 0 and "bad"'s bound is 5,
     so the TIMEOUT is the 7th cycle after the edge's cycle *)
  let k = 10 + 8 + List.length (frame_bits a) + 8 + List.length (frame_bits ~bad_fcs:true b) + 7 in
  printf "predicted: the bad FCS's TIMEOUT %d\n" ((16 * k) + 8 + 2 + 7);
  [%expect {|
    frame [ff 03 7e 7d de 14]
    frame [01 73 83 57]
    frame [ff 03 7e 7d de 14]
    frame [01 73 83 57]
      engine drove the pins: false
    frame [ff 03 7e 7d de 14]
    frame [01 73 83 56]
    frame [ff 03 7e 7d de 14]
      TIMEOUT at bus cycle 1889 in bad
      engine drove the pins: false
    frame [ff 03 7e 7d de 14]
    frame [01]
    frame [ff 03 7e 7d de 14]
      engine drove the pins: false
    frame [01 73 83 57]
      engine drove the pins: false
    predicted: the bad FCS's TIMEOUT 1889
    |}]
;;

let%expect_test "HDLC spec sizes and compiler warnings" =
  List.iter [ Protocols.hdlc_tx ~clk ~txd:dat (); Protocols.hdlc_rx ~clk ~rxd:dat () ] ~f:(fun (s : Spec.t) ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    hdlc_tx: 20 locations, warnings []
    hdlc_rx: 14 locations, warnings []
    |}]
;;
