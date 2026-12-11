(* F1 (2026-12-11): fetch-ahead (ENGINE.md, Fetch-ahead; CSR 0x2D CONFIG2 bit 1).
   Protocol oracles: the IEEE 1149.1 TAP of test_jtag.ml and the ADIv5 target of
   test_swd.ml (neither knows the specs). Every case runs RTL and model in lockstep. *)
open! Base
open! Stdio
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
