(* The store port with one-cycle byte writes (ENGINE.md, One-cycle byte writes, rules 6 to 10): restarts, waits,
   END's partial byte. The harness compares every output with the model on every cycle, the drop counters
   included; the bytes are read back through the host port, so the RTL's own store answers.
   The limits come from an exhaustive search and are proved in P34; the tests show that the RTL reaches them. *)

open! Base
open! Stdio
open Spex
open! Layout
module H = Harness
module M = Model
module P = Test_packet

let reading (d : H.t) = match d.model.phase with M.Fetch b -> b < 4 | _ -> false

(* Rule 7: a start in FETCH cycle k (0 to 3 read, 4 does not) begins FETCH again in the next cycle. *)
let%expect_test "a start in each FETCH cycle: reads in a row, and the wait of a host write" =
  List.iter [ 0; 1; 2; 3; 4 ] ~f:(fun k ->
    let d = P.create () in
    P.load d ~spec_locs:3 (P.lane_spec ~busy:true);
    P.start d;
    H.cycles d 20;
    let at b = match d.model.phase with M.Fetch x -> x = b | _ -> false in
    ignore (P.until d "the first EVAL" (fun () -> not (reading d) && not (at 4)) : int);
    (* the write is requested in the cycle before the FETCH, so it is up from beat 0 on *)
    let h = d.i.host in
    H.set h.pkt_we 1; H.set h.pkt_addr 0x100; H.set h.pkt_wdata (0x50 + k); H.set h.pkt_req 1;
    let line = Buffer.create 20 and wait = ref 0 and starts = ref 0 in
    for _ = 0 to 15 do
      Buffer.add_char line (if reading d then 'R' else '.');
      let s = !starts = 0 && at k in
      if s then Int.incr starts;
      H.set h.start (Bool.to_int s);
      if M.pkt_busy d.model then Int.incr wait;
      H.cycle d;
      H.set h.pkt_req 0
    done;
    H.set h.start 0;
    ignore (P.host d ~we:false ~addr:0x100 ~data:0 : int);
    printf "start in FETCH cycle %d: %s, written in cycle %d of the request, byte %02x\n" k (Buffer.contents line) !wait
      (M.pkt_rdata d.model));
  [%expect {|
    start in FETCH cycle 0: .RRRRR..RRRR..RR, written in cycle 6 of the request, byte 50
    start in FETCH cycle 1: .RRRRRR..RRRR..R, written in cycle 7 of the request, byte 51
    start in FETCH cycle 2: .RRRRRRR..RRRR.., written in cycle 8 of the request, byte 52
    start in FETCH cycle 3: .RRRRRRRR..RRRR., written in cycle 9 of the request, byte 53
    start in FETCH cycle 4: .RRRR.RRRR..RRRR, written in cycle 5 of the request, byte 54
    |}]
;;

(* both lanes on one clock pin (1): their bytes complete together, so lane 1 always waits for lane 0. Data on pin 0, lane 1's on [data1] *)
let two_lanes ?(data1 = 0) (d : H.t) ~div ~clk ~bits =
  List.iter [ 0; 1 ] ~f:(fun l ->
    Test_can.set_lane d l { (P.lane_cfg ~dir:1 ~clk) with frame_bits = bits; div_int = div; data_pin = l * data1 };
    P.set_pkt d l ~start:(0x100 + (0x400 * l)) ~len:0x400)
;;

(* Rule 8 on the RTL, one context: the engine never rests, both lanes take a byte every 16 cycles, the host writes as
   often as it can, and a start comes in a random cycle at least 64 cycles after the last one. *)
let%expect_test "the longest waits with restarts stay inside the limits, and no whole byte is lost" =
  let spec =
    let open Spec in
    { name = "busy2"
    ; locs =
        [ loc "go0" [ edge ~goto:"go1" always (nop |> lane (Lane_cmd.go 0)) ]
        ; loc "go1" [ edge ~goto:"ping" always (nop |> lane (Lane_cmd.go 1)) ]
        ; loc "ping" [ edge ~goto:"pong" always nop ]
        ; loc "pong" [ edge ~goto:"ping" always nop ]
        ]
    }
  in
  List.iter [ false; true ] ~f:(fun restarts ->
    let d = P.create () in
    P.load d ~spec_locs:4 spec;
    two_lanes d ~data1:2 ~div:4 ~clk:1 ~bits:60_000;  (* lane 1 gets lane 0's bits inverted *)
    let rs = Random.State.make [| 34 |] in
    let c0 = ref Int.max_value in
    d.device <- (fun ~out:_ ~oe:_ -> if d.cycle < !c0 then 0xFD else (let b = (d.cycle / 6) land 1 in 0xF8 lor ((d.cycle land 1) lsl 1) lor b lor ((1 - b) lsl 2)));
    P.start d;
    ignore (P.until d "both lanes" (fun () ->
      Array.for_all d.model.lanes ~f:(fun l -> Lane_model.equal_mode l.mode Run)) : int);
    c0 := d.cycle + 2;
    let h = d.i.host in
    H.set h.start_loc 2;
    H.set h.recover_loc 2;
    let up = Array.create ~len:3 0 and most = Array.create ~len:3 0 in
    let quiet = ref 0 in
    for _ = 1 to 12_000 do
      let on = [| Option.is_some d.model.pkt_wreg.(0); Option.is_some d.model.pkt_wreg.(1); Option.is_some d.model.host_req |] in
      let before = Array.map d.model.pkt_wreg ~f:(Option.map ~f:fst) in
      let s = restarts && !quiet > 63 && Random.State.int rs 8 = 0 in
      quiet := if s then 0 else !quiet + 1;
      H.set h.start (Bool.to_int s);
      let r = (not (M.pkt_busy d.model)) && Random.State.int rs 3 = 0 in
      H.set h.pkt_req (Bool.to_int r); H.set h.pkt_we 1; H.set h.pkt_addr 0xA00; H.set h.pkt_wdata (Random.State.int rs 256);
      Array.iteri on ~f:(fun k b -> if b then (up.(k) <- up.(k) + 1; most.(k) <- max most.(k) up.(k)));
      H.cycle d;
      Array.iteri on ~f:(fun k b ->
        let still = if k = 2 then Option.is_some d.model.host_req
          else Option.is_some d.model.pkt_wreg.(k) && Option.equal Int.equal before.(k) (Option.map d.model.pkt_wreg.(k) ~f:fst) in
        if not (b && still) then up.(k) <- 0)
    done;
    H.set h.start 0; H.set h.pkt_req 0;
    ignore (P.until d "the last write" (fun () -> not (M.pkt_busy d.model)) : int);
    printf "restarts %b: latest grant, lane 0 %d, lane 1 %d, host %d; dropped %d and %d\n" restarts most.(0) most.(1) most.(2)
      d.model.drops.(0) d.model.drops.(1);
    let l0, l1 = List.unzip (List.init 32 ~f:(fun k -> Test_port_corners.read_back d (0x100 + k), Test_port_corners.read_back d (0x500 + k))) in
    printf "lane 1's first 32 bytes are lane 0's inverted %b, different bytes %d\n"
      (List.for_all2_exn l0 l1 ~f:(fun a b -> a lxor b = 0xFF)) (Set.length (Set.of_list (module Int) l0)));
  [%expect {|
    restarts false: latest grant, lane 0 5, lane 1 6, host 11; dropped 0 and 0
    lane 1's first 32 bytes are lane 0's inverted true, different bytes 3
    restarts true: latest grant, lane 0 8, lane 1 10, host 15; dropped 0 and 0
    lane 1's first 32 bytes are lane 0's inverted true, different bytes 3
    |}]
;;

(* Rule 10: the last bits of a frame of 8 + 1 bits. The whole byte completes, and END comes one bit time later or more: the END's
   location is entered so that the sweep of [delay] puts END in every cycle around the 9th sample. [e] is the lane that ends.
   Each byte is written or counted: whole byte + partial byte = bytes in the store + drops. *)
let partial ~bit ~e ~restart =
  let lost = ref [] and kept = ref 0 and bad = ref 0 in
  for delay = 0 to (8 * bit) + 8 do
    let spec =
      let open Spec in
      { name = "end9"
      ; locs =
          [ loc "go0" [ edge ~goto:"go1" always (nop |> lane (Lane_cmd.go 0)) ]
          ; loc "go1" [ edge ~goto:"wait" always (nop |> lane (Lane_cmd.go 1) |> reset 0) ]
          ; loc "wait" [ edge ~goto:"off" (always |> after (40 + delay)) (nop |> lane (Lane_cmd.end_ e)) ]
          ; loc "off" ~accepting:true [ edge ~goto:"off" (always |> after 4000) nop ]
          ]
      }
    in
    let d = P.create () in
    P.load d ~spec_locs:4 spec;
    let clk = Bool.to_int (bit < 4) in
    two_lanes d ~div:bit ~clk ~bits:60_000;
    let c0 = ref Int.max_value in
    (* bytes of 8 ones after the start bit's edge: with the divider the falling edge arms the lanes *)
    d.device <- (fun ~out:_ ~oe:_ ->
      let t = d.cycle - !c0 in
      if clk = 1 then (if t < 0 then 0xFD else 0xFC lor (((t % bit) * 2 / bit) lsl 1) lor 1) else if t < 0 then 0xFF else 0xFE);
    P.start d;
    ignore (P.until d "both lanes on" (fun () ->
      Array.for_all d.model.lanes ~f:(fun l -> not (Lane_model.equal_mode l.mode Idle))) : int);
    c0 := d.cycle + 20;
    let pushed = ref 0 and partial = ref 0 and hit = ref false in
    let k = ref 0 in
    while !k < 40 + (14 * bit) + 60 && !partial = 0 do
      let l = d.model.lanes.(e) in
      let active = not (Lane_model.equal_mode l.mode Idle) in
      let taken = M.pkt_cnt d.model e + d.model.drops.(e) in
      (* the restart comes in the cycle of the END itself: the engine leaves "wait" *)
      let leaves =
        d.model.cur_loc = 2 && !k > 30 && d.model.clocks.(0) = 40 + delay in
      H.set d.i.host.start_loc 2; H.set d.i.host.recover_loc 2;
      H.set d.i.host.start (Bool.to_int (restart && leaves));
      H.cycle d;
      H.set d.i.host.start 0;
      let now = M.pkt_cnt d.model e + d.model.drops.(e) in
      if now > taken then (Int.incr pushed; if (not active) then (partial := !pushed; hit := true));
      Int.incr k
    done;
    H.cycles d 30;
    let cnt = M.pkt_cnt d.model e and dr = d.model.drops.(e) in
    if !hit then (
      if cnt + dr <> !pushed then Int.incr bad;
      if dr > 0 then lost := delay :: !lost else Int.incr kept;
      (* a whole byte before it is always in the store *)
      if !pushed > 1 then (
        ignore (P.host d ~we:false ~addr:(0x100 + (0x400 * e)) ~data:0 : int);
        if M.pkt_rdata d.model <> if clk = 1 then 0xFF else 0x00 then Int.incr bad))
  done;
  printf "bit time %d, lane %d%s: partial byte kept %d times, lost and counted %d times, not accounted for %d\n" bit e
    (if restart then ", start with the END" else "") !kept (List.length !lost) !bad
;;

let%expect_test "END's partial byte one bit time after a whole byte: kept, or lost and counted" =
  List.iter [ 2; 4 ] ~f:(fun bit -> List.iter [ 0; 1 ] ~f:(fun e -> List.iter [ false; true ] ~f:(fun restart -> partial ~bit ~e ~restart)));
  [%expect {|
    bit time 2, lane 0: partial byte kept 24 times, lost and counted 0 times, not accounted for 0
    bit time 2, lane 0, start with the END: partial byte kept 24 times, lost and counted 0 times, not accounted for 0
    bit time 2, lane 1: partial byte kept 23 times, lost and counted 1 times, not accounted for 0
    bit time 2, lane 1, start with the END: partial byte kept 23 times, lost and counted 1 times, not accounted for 0
    bit time 4, lane 0: partial byte kept 38 times, lost and counted 0 times, not accounted for 0
    bit time 4, lane 0, start with the END: partial byte kept 38 times, lost and counted 0 times, not accounted for 0
    bit time 4, lane 1: partial byte kept 38 times, lost and counted 0 times, not accounted for 0
    bit time 4, lane 1, start with the END: partial byte kept 38 times, lost and counted 0 times, not accounted for 0
    |}]
;;
