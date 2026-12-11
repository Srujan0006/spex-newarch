(* Cycle corners of the store port and of the RX wait buffer (ENGINE.md: Packet mode, the
   arbitration list and the spec_locs rule; RX frame commit). Five planted bugs of
   mutation/mutate.py reached these corners only in the formal proofs (P13, P14, P8, P15,
   P21) until 2026-12-11; each test below is aimed at one of them, and each prints how
   often the corner was really hit, so a test that stops reaching it fails. The harness
   compares every output with the model on every cycle; the bytes are also read back
   through the host port, so the RTL's own store answers. Expected bytes and drops follow
   from the rules quoted at each test, not from a run. *)

open! Base
open! Stdio
open Spex
open! Layout
module H = Harness
module M = Model
module P = Test_packet

let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

let read_back d a =
  ignore (P.host d ~we:false ~addr:a ~data:0 : int);
  M.pkt_rdata d.H.model
;;

(* Rule: the engine's FETCH is never delayed; a byte write whose write-back cycle meets a
   FETCH is abandoned and tried again, so it is neither lost nor written into the record
   being fetched. The engine bounces between two locations (a period of 6 cycles), and the
   host writes one byte at each of 12 consecutive phases.
   Planted bug: "write-back not abandoned when the engine takes the port". *)
let%expect_test "a write-back that meets a FETCH is retried" =
  let d = P.create () in
  P.load d ~spec_locs:3 (P.lane_spec ~busy:true);
  P.start d;
  H.cycles d 20;
  let met = ref 0 in
  let data = List.init 12 ~f:(fun k -> 0xA0 + k) in
  List.iteri data ~f:(fun k b ->
    (* every write starts one phase later than the last *)
    while d.cycle % 6 <> k % 6 do H.cycle d done;
    P.req d ~we:true ~addr:(0x100 + (17 * k)) ~data:b;
    let n = ref 0 in
    while M.pkt_busy d.model && !n < 100 do
      let pending = Option.is_some d.model.rmw in
      H.cycle d;
      (* a write-back was due and the request is still there: the engine had the port *)
      if pending && M.pkt_busy d.model then Int.incr met;
      Int.incr n
    done);
  printf "write-backs that met a FETCH: %b\n" (!met > 0);
  let got = List.init 12 ~f:(fun k -> read_back d (0x100 + (17 * k))) in
  printf "read back %s: %b\n" (hex got) (List.equal Int.equal got data);
  printf "engine running %b, halted %b\n" (H.getb d.o.status.running) d.model.halted_viol;
  [%expect {|
    write-backs that met a FETCH: true
    read back a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 aa ab: true
    engine running true, halted false
    |}]
;;

(* Rule: an accepted spec_locs write discards a byte write that has not been written yet,
   since its address was checked against the old region. The existing test writes spec_locs
   in the request's own cycle; here it comes [k] cycles later: 1 is the grant's cycle (the
   write-back is pending), 2 the write-back's own cycle (the byte goes in).
   Planted bug: "spec_locs write keeps a pending write-back". *)
let%expect_test "a spec_locs write discards a pending write-back" =
  List.iter [ 1; 2; 3 ] ~f:(fun k ->
    let d = P.create () in
    P.load d ~spec_locs:3 P.idle_spec;
    ignore (P.host d ~we:true ~addr:0x201 ~data:0x11 : int);
    P.req d ~we:true ~addr:0x201 ~data:0x22;
    H.cycles d (k - 1);
    H.set d.i.host.spec_locs 3;
    H.pulse d d.i.host.spec_locs_we 1;
    H.cycles d 5;
    printf "spec_locs written %d cycles after the request: byte %02x\n" k (read_back d 0x201));
  [%expect {|
    spec_locs written 1 cycles after the request: byte 11
    spec_locs written 2 cycles after the request: byte 22
    spec_locs written 3 cycles after the request: byte 22
    |}]
;;

(* data on pin 0 (LSB first), a rising clock edge on pin 1 every 8 cycles from cycle c0 *)
let clocked_bytes (d : H.t) bytes c0 =
  let n = 8 * List.length bytes in
  let bit k = if k < n then (List.nth_exn bytes (k / 8) lsr (k % 8)) land 1 else 1 in
  d.device
  <- (fun ~out:_ ~oe:_ ->
       let t = d.cycle - !c0 in
       if t < 0 then 0xFD else 0xFC lor (((t / 4) % 2) lsl 1) lor bit (t / 8))
;;

let start_rx (d : H.t) bytes =
  let c0 = ref Int.max_value in
  clocked_bytes d bytes c0;
  P.start d;
  ignore (P.until d "RX Run" (fun () -> Lane_model.equal_mode d.model.lanes.(0).mode Run) : int);
  c0 := d.cycle + 2
;;

(* Rule: a spec_locs write (taken only while Idle) also discards a lane's waiting byte. The
   byte waits 2 cycles on a free port, so stop must fall in the cycle it is accepted and
   the spec_locs write right after. [k]: cycles from the stop to the spec_locs write.
   Planted bug: "spec_locs write keeps a waiting lane byte". *)
let%expect_test "a spec_locs write discards a waiting lane byte" =
  (* the cycle after which the first byte sits in the write register, from a plain run *)
  let setup () =
    let d = P.create () in
    P.load d ~spec_locs:3 (P.lane_spec ~busy:false);
    Test_can.set_lane d 0 (P.lane_cfg ~dir:1 ~clk:1);
    P.set_pkt d 0 ~start:0x100 ~len:4;
    ignore (P.host d ~we:true ~addr:0x100 ~data:0x77 : int);
    start_rx d [ 0x5A; 0xC3 ];
    d
  in
  let waiting (d : H.t) = Option.is_some d.model.pkt_wreg.(0) in
  let at =
    let d = setup () in
    ignore (P.until d "the first byte" (fun () -> waiting d) : int);
    d.cycle
  in
  List.iter [ 1; 2; 3 ] ~f:(fun k ->
    let d = setup () in
    (* stop in the cycle in which the byte is accepted *)
    H.cycles d (at - 1 - d.cycle);
    H.pulse d d.i.host.stop 1;
    H.cycles d (k - 1);
    let w = waiting d in
    H.set d.i.host.spec_locs 3;
    H.pulse d d.i.host.spec_locs_we 1;
    H.cycles d 12;
    printf "spec_locs written %d cycles after stop: byte waiting %b, store byte %02x\n" k w (read_back d 0x100));
  [%expect {|
    spec_locs written 1 cycles after stop: byte waiting true, store byte 77
    spec_locs written 2 cycles after stop: byte waiting true, store byte 5a
    spec_locs written 3 cycles after stop: byte waiting false, store byte 5a
    |}]
;;

(* Rule: a lane byte that finds the write register full is dropped and counted; the
   waiting byte stays. With documented bit rates the register never waits that long while
   the engine runs; but a lane keeps running after a halt, and the image check then holds
   the port in every cycle (ENGINE.md, arbitration): 192 cycles for 3 locations, 3 bytes
   at 8 cycles a bit. The bytes around it must arrive intact.
   Planted bug: "lane write register overwritten while full". *)
let%expect_test "a lane byte meets a full write register during an image check" =
  let spec =
    let open Spec in
    { name = "halting"
    ; locs =
        [ loc "go" [ edge ~goto:"wait" always (nop |> lane (Lane_cmd.go 0) |> reset 0) ]
        ; loc "wait" ~inv:(0, 40) [ edge ~goto:"done" (always |> flag 8) nop ]
        ; loc "done" ~accepting:true []
        ]
    }
  in
  let d = P.create () in
  P.load d ~spec_locs:3 spec;
  Test_can.set_lane d 0 { (P.lane_cfg ~dir:1 ~clk:1) with frame_bits = 64 };
  P.set_pkt d 0 ~start:0x100 ~len:8;
  let bytes = [ 0x11; 0x22; 0x33; 0x44; 0x55; 0x66; 0x77; 0x88 ] in
  start_rx d bytes;
  ignore (P.until d "the halt" (fun () -> d.model.halted_viol) : int);
  (* the check starts after the first byte is written and before the second arrives *)
  ignore (P.until d "byte 1" (fun () -> M.pkt_cnt d.model 0 = 1) : int);
  H.cycles d 10;
  H.pulse d d.i.host.verify 1;
  let full = ref 0 in
  while d.model.sweeping do
    let drops = d.model.drops.(0) in
    H.cycle d;
    if d.model.drops.(0) > drops then Int.incr full
  done;
  ignore (P.until d "Done" (fun () -> P.lane_done d) : int);
  H.cycles d 10;
  let n = M.pkt_cnt d.model 0 in
  printf "bytes that met a full register %d, drops %d, pkt_cnt %d\n" !full d.model.drops.(0) n;
  printf "store %s\n" (hex (List.init 8 ~f:(fun k -> read_back d (0x100 + k))));
  [%expect {|
    bytes that met a full register 2, drops 2, pkt_cnt 6
    store 11 22 55 66 77 88 00 00
    |}]
;;

(* Rule (R5): a violation's log-write cycle drops the engine's waiting byte. The engine's
   byte is pushed by a self-loop, which stays in EVAL, in a location whose invariant is
   already broken: the violation comes in the next cycle and the rewind in the one after,
   one cycle after the byte reaches the FIFO port. It is still waiting then only if both
   lanes pushed in the byte's own cycle: lane 0's byte goes in, lane 1's in the rewind
   cycle, the engine's would be third. Both lanes take the same clock and data pins, and
   the clock starts only when both run, so they push together; the engine's loop and the
   64-cycle byte drift past each other until the cycles meet. The edge out of the location commits, so a byte wrongly kept becomes visible.
   Planted bug: "R5: rewind keeps the engine's waiting byte". *)
let%expect_test "a violation's rewind drops the engine's waiting byte" =
  let spec =
    let open Spec in
    { name = "rewind_wait"
    ; locs =
        [ loc "go0" [ edge ~goto:"go1" always (nop |> lane (Lane_cmd.go 0)) ]
        ; loc "go1" [ edge ~goto:"viol" always (nop |> lane (Lane_cmd.go 1)) ]
        ; loc "viol" ~inv:(0, 0) ~policy:Policy.continue
            ~entry:(nop |> reset 1)
            [ edge ~goto:"viol" (always |> at ~clk:1 4) (nop |> rx Rx_op.push)
            ; edge ~goto:"commit" (always |> after ~clk:1 9) (rx_push_commit nop)
            ]
        ; loc "commit" [ edge ~goto:"viol" always nop ]
        ]
    }
  in
  let d = H.create () in
  H.load d spec;
  H.set d.i.host.rx_commit 1;
  List.iter [ 0; 1 ] ~f:(fun l ->
    Test_can.set_lane d l { (P.lane_cfg ~dir:1 ~clk:1) with frame_bits = 60_000 });
  let c0 = ref Int.max_value in
  d.device <- (fun ~out:_ ~oe:_ -> if d.cycle < !c0 then 0xFD else 0xFD lor (((d.cycle - !c0) / 4 % 2) lsl 1));
  H.start d ();
  ignore (P.until d "both lanes in Run" (fun () ->
    Array.for_all d.model.lanes ~f:(fun l -> Lane_model.equal_mode l.mode Run)) : int);
  c0 := d.cycle + 2;
  let hits = ref 0 and popped = ref 0 in
  for _ = 1 to 4000 do
    (* lane 1's byte waits too, so the engine's is refused in the rewind's own cycle *)
    if Option.is_some d.model.rx_wait.(0) && Option.is_some d.model.rx_wait.(1) && Option.is_some d.model.vlog_stage
    then Int.incr hits;
    let some = not (H.getb d.o.status.rx_empty) in
    H.set d.i.host.rx_pop (Bool.to_int some);
    if some then Int.incr popped;
    H.cycle d
  done;
  H.set d.i.host.rx_pop 0;
  printf "rewinds with lane 1's and the engine's byte waiting: %b; bytes read: %b\n" (!hits > 0) (!popped > 0);
  [%expect {| rewinds with lane 1's and the engine's byte waiting: true; bytes read: true |}]
;;
