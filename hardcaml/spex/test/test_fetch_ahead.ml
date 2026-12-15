(* F1 (2026-12-11): fetch-ahead (ENGINE.md, Fetch-ahead; CSR 0x2D CONFIG2 bit 1).
   Protocol oracles: the IEEE 1149.1 TAP of test_jtag.ml and the ADIv5 target of
   test_swd.ml (neither knows the specs). Every case runs RTL and model in lockstep. *)
open! Base
open! Stdio
open Spex
module H = Harness

let jtag ~hp ~ahead =
  let t, d = Test_jtag.host ~hp ~ahead () in
  let open Test_jtag in
  H.push_frame t [ idcode_instr lsl 4; 0xFF; 0xFF; 0xFF; 0xFF ];
  H.push_frame t [ bypass_instr lsl 4; 0xA5; 0x3C ];
  H.cycles t 4000;
  let got = H.drain_rx t in
  let exp = expected ~ir_byte:(idcode_instr lsl 4) ~dr:[ 0xFF; 0xFF; 0xFF; 0xFF ] @ expected ~ir_byte:(bypass_instr lsl 4) ~dr:[ 0xA5; 0x3C ] in
  let inside = List.filter d.periods ~f:(fun p -> p < 100) in
  let mn l = List.fold l ~init:999 ~f:Int.min
  and mx l = List.fold l ~init:0 ~f:Int.max in
  printf "JTAG hp %d, fetch_ahead %b: %s; TCK period %d..%d, high %d..%d; violations %d\n" hp ahead
    (if List.equal Int.equal got exp then "two scans correct" else "WRONG")
    (mn inside) (mx inside) (mn d.highs) (mx d.highs)
    (List.length (H.drain_vlog t))
;;

let%expect_test "JTAG host: the fastest TCK with and without fetch-ahead" =
  jtag ~hp:6 ~ahead:false;
  jtag ~hp:5 ~ahead:false;
  jtag ~hp:6 ~ahead:true;
  jtag ~hp:4 ~ahead:true;
  jtag ~hp:3 ~ahead:true;
  jtag ~hp:2 ~ahead:true;
  [%expect {|
    JTAG hp 6, fetch_ahead false: two scans correct; TCK period 12..18, high 6..6; violations 0
    JTAG hp 5, fetch_ahead false: WRONG; TCK period 10..70, high 5..5; violations 0
    JTAG hp 6, fetch_ahead true: two scans correct; TCK period 12..14, high 6..6; violations 0
    JTAG hp 4, fetch_ahead true: two scans correct; TCK period 8..18, high 4..4; violations 0
    JTAG hp 3, fetch_ahead true: two scans correct; TCK period 6..14, high 3..3; violations 0
    JTAG hp 2, fetch_ahead true: WRONG; TCK period 999..0, high 999..0; violations 1
    |}]
;;

let swd ~hp ~ahead =
  let t, d = Test_swd.host ~hp ~ahead () in
  let open Test_swd in
  printf "--- SWD hp %d, fetch_ahead %b\n" hp ahead;
  run t d connect;
  run t d (read_cmd ~ap:0 ~a:0x0);
  run t d (write_cmd ~ap:0 ~a:0x4 0x1234_5678 @ read_cmd ~ap:0 ~a:0x4);
  timing d;
  d.waits <- 1;
  run t d (write_cmd ~ap:0 ~a:0x4 0x5000_0000);
  H.start t ();
  run t d (write_cmd ~ap:0 ~a:0x4 0x5000_0000 @ read_cmd ~ap:0 ~a:0x4);
  d.ack_override <- Some [ 0; 0; 0 ];
  run t d (read_cmd ~ap:0 ~a:0x0)
;;

let%expect_test "SWD host at half period 3 with fetch-ahead: OK, WAIT and no answer" =
  swd ~hp:3 ~ahead:true;
  [%expect {|
    --- SWD hp 3, fetch_ahead true
    RX []
      target: SWD selected
      target: line reset
    RX [77 14 a0 2b 00]
      target: read DP 0x0 = 2ba01477
    RX [78 56 34 12 01]
      target: write DP 0x4 = 12345678
      target: read DP 0x4 = 12345678
    SWCLK period 6..42 cycles inside commands; SWDIO contention cycles 0; host changes while SWCLK high 0
    RX [02]
      target: WAIT
    RX [00 00 00 50 00]
      target: write DP 0x4 = 50000000
      target: read DP 0x4 = 50000000
    RX [00]
      target: ACK override
    |}]
;;

(* ---- entry latency against the rule in ENGINE.md ---- *)

(* location a's edge to b fires [d] cycles after a's first EVAL cycle. The rule: the
   prediction is registered at the end of a's first EVAL cycle f, its 4 beats are read in
   f+1 .. f+4 and the last arrives in f+5, so b's entry action runs in max (t+1, f+5) for an
   edge in t = f + d; the first EVAL is one cycle later. Without fetch-ahead: t + 6. *)
let latency ?(each = fun _ -> ()) ~ahead d =
  let open Spec in
  let spec =
    { name = "lat"
    ; locs =
        [ loc "a" ~entry:(nop |> reset 0) [ edge ~goto:"b" (always |> at d) nop ]
        ; loc "b" ~entry:(nop |> set 3 true) []
        ]
    }
  in
  let t = H.create () in
  H.load t spec;
  H.set t.i.host.fetch_ahead (Bool.to_int ahead);
  H.start t ();
  let fired = ref (-1)
  and eval = ref (-1) in
  for _ = 1 to 60 do
    each t;
    let was = t.model.cur_loc in
    H.cycle t;
    if t.model.cur_loc = 1 && was = 0 then fired := t.cycle;
    if t.model.cur_loc = 1 && !eval < 0 && (match t.model.phase with Eval -> true | _ -> false)
    then eval := t.cycle
  done;
  (* [fired] is the end of cycle t, [eval] the end of the cycle before b's first EVAL *)
  !eval - !fired + 1
;;

let%expect_test "entry latency: the edge to the first EVAL cycle, by dwell" =
  let ds = List.range 0 9 in
  let row ahead = List.map ds ~f:(latency ~ahead) in
  let show l = String.concat ~sep:" " (List.map l ~f:Int.to_string) in
  printf "dwell        %s\noff          %s\nfetch_ahead  %s\n" (show ds) (show (row false)) (show (row true));
  let rule = List.map ds ~f:(fun d -> Int.max 2 (6 - d)) in
  printf "the rule holds: %b\n"
    (List.equal Int.equal rule (row true) && List.for_all (row false) ~f:(fun x -> x = 6));
  (* a host that reads a packet byte whenever it can takes port cycles: the waiting entry
     still has the engine's priority, so it is never slower than a normal entry *)
  let busy (t : H.t) =
    H.set t.i.host.pkt_addr 0x800;
    H.set t.i.host.pkt_req (1 - H.get t.o.status.pkt_busy)
  in
  let b = List.map ds ~f:(latency ~each:busy ~ahead:true) in
  printf "host reading %s\nnever slower than 6: %b\n" (show b) (List.for_all b ~f:(fun x -> x <= 6));
  [%expect {|
    dwell        0 1 2 3 4 5 6 7 8
    off          6 6 6 6 6 6 6 6 6
    fetch_ahead  6 5 4 3 2 2 2 2 2
    the rule holds: true
    host reading 6 5 5 4 3 3 2 2 2
    never slower than 6: true
    |}]
;;

let%expect_test "a record changed while Idle is not taken from the shadow" =
  let open Spec in
  let spec v =
    { name = "stale"
    ; locs =
        [ loc "a" ~entry:(nop |> reset 0) [ edge ~goto:"b" (always |> at 500) nop ]
        ; loc "b" ~entry:(nop |> set 3 v) []
        ]
    }
  in
  let t = H.create () in
  H.load t (spec false);
  H.set t.i.host.fetch_ahead 1;
  H.start t ();
  H.cycles t 40;
  printf "b in the shadow: %b\n" (t.model.pf_on && t.model.pf_loc = 1 && t.model.pf_got = 4);
  H.pulse t t.i.host.stop 1;
  H.load t (spec true);
  H.start t ~loc:1 ();
  H.cycles t 20;
  printf "pin 3 after a start at the new b: %d\n" ((H.get t.o.pins_out lsr 3) land 1);
  [%expect {|
    b in the shadow: true
    pin 3 after a start at the new b: 1
    |}]
;;

(* a two-way branch: the predicted record follows the data flag, and a changed prediction
   drops what was read. Edge 0 (TX byte there) goes to b, edge 1 to c, both at [d]; the
   byte is pushed [push] cycles after the start *)
let%expect_test "the prediction follows the data flag" =
  let open Spec in
  let spec =
    { name = "branch"
    ; locs =
        [ loc
            "a"
            ~entry:(nop |> reset 0)
            [ edge ~goto:"b" (always |> at 30 |> not_flag Layout.Flag.tx_empty) nop
            ; edge ~goto:"c" (always |> at 30) nop
            ]
        ; loc "b" ~entry:(nop |> set 3 true) []
        ; loc "c" ~entry:(nop |> set 4 true) []
        ]
    }
  in
  List.iter [ None; Some 10; Some 28; Some 33; Some 35 ] ~f:(fun push ->
    let t = H.create () in
    H.load t spec;
    H.set t.i.host.fetch_ahead 1;
    H.start t ();
    let fired = ref 0
    and eval = ref 0 in
    for c = 1 to 60 do
      if Option.equal Int.equal push (Some c) then H.set t.i.host.tx_push 1 else H.set t.i.host.tx_push 0;
      let was = t.model.cur_loc in
      H.cycle t;
      if was = 0 && t.model.cur_loc <> 0 then fired := t.cycle;
      if !fired > 0 && !eval = 0 && (match t.model.phase with Eval -> true | _ -> false) then eval := t.cycle
    done;
    printf "TX byte %s: location %s, first EVAL %d cycles after the edge\n"
      (match push with None -> "never" | Some c -> Printf.sprintf "at %d" c)
      (List.nth_exn spec.locs t.model.cur_loc).name
      (!eval - !fired + 1));
  [%expect {|
    TX byte never: location c, first EVAL 2 cycles after the edge
    TX byte at 10: location b, first EVAL 2 cycles after the edge
    TX byte at 28: location b, first EVAL 2 cycles after the edge
    TX byte at 33: location b, first EVAL 4 cycles after the edge
    TX byte at 35: location b, first EVAL 6 cycles after the edge
    |}]
;;

(* ENGINE.md, Fetch-ahead, Entry: fetch_ahead is read in a hit's first cycle only, so a hit
   that waits for beats finishes if the host clears fetch_ahead in its second cycle. Oracle:
   the latencies are those of the run that keeps fetch_ahead (the rule above), never above 6.
   Found by P17 (2026-12-12): the hit was dropped and a normal entry restarted. *)
let%expect_test "clearing fetch_ahead during a waiting hit: the hit still finishes" =
  let ds = List.range 0 9 in
  let clear_in_hit () =
    let n = ref 0 in
    fun (t : H.t) ->
      (match t.model.phase with
       | Fetch 0 when t.model.cur_loc = 1 -> Int.incr n
       | _ -> ());
      if !n = 2 then H.set t.i.host.fetch_ahead 0
  in
  let row = List.map ds ~f:(fun d -> latency ~each:(clear_in_hit ()) ~ahead:true d) in
  let show l = String.concat ~sep:" " (List.map l ~f:Int.to_string) in
  printf "cleared in the hit's 2nd cycle %s\nas with fetch_ahead kept: %b\n" (show row)
    (List.equal Int.equal row (List.map ds ~f:(fun d -> Int.max 2 (6 - d))));
  [%expect {|
    cleared in the hit's 2nd cycle 6 5 4 3 2 2 2 2 2
    as with fetch_ahead kept: true
    |}]
;;

(* a lane flag that changes the prediction and fires the edge in the same cycle, after the
   shadow was full for the other location: the hit waits for all four beats. Oracle: the
   CAN node of test_can.ml, and the lockstep. Planted bug: the model reading the lane flags
   after the lanes' step (as it did until 2026-12-15) enters a cycle early and fails here. *)
let%expect_test "CAN with fetch-ahead: the lane's done flag turns the prediction" =
  Test_can.chip_tx ~ahead:true { id = 0x123; data = [ 0xDE; 0xAD; 0xBE ] };
  Test_can.chip_rx ~ahead:true [ { id = 0x123; data = [ 0xDE; 0xAD; 0xBE ] }; { id = 0x7FF; data = [ 0xFF; 0xFF; 0xFF ] } ];
  [%expect {|
    chip sends ((id 291)(data(222 173 190))):
      chip path: idle > arm > frame > ack > eof > idle; lane 0: done 1 crc_ok 0 error 0 kind -
      node : received (((id 291)(data(222 173 190)))), sent (), acked (), lost at bit (), stuff errors 0
    node sends ((id 291)(data(222 173 190))): chip RX FIFO decodes to ((id 291)(data(222 173 190))); node acked (true)
    node sends ((id 2047)(data(255 255 255))): chip RX FIFO decodes to ((id 2047)(data(255 255 255))); node acked (true)
    chip path: idle > arm > frame > check > wait_ack > acking > eof > idle > arm > frame > check > wait_ack > acking > eof > idle > arm > frame; lane 1: done 0 crc_ok 0 error 0 kind -
    |}]
;;
