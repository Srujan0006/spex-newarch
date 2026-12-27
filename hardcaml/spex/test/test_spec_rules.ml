(* Compiler checks for R5-R8 and M1 (musts plan 4.1 / 4.2, 2026-12-09; Spec.check_rules,
   Spec.Host). One spec per rule that breaks it, and the message the compiler gives; a
   clean spec gives nothing. The rules come from the encodings in ENGINE.md (R5-R8, Kept
   changes), not from the compiler. Planted bugs: mutation/mutate.py "rules:" (each must
   change this file's output). *)
open! Base
open! Stdio
open Spex
open Layout
open Spec

let one name edges = { name; locs = [ loc "a" edges; loc "b" [] ] }
let show ?host spec =
  let errs, ws = check_rules ?host spec in
  List.iter errs ~f:(printf "error: %s\n");
  List.iter ws ~f:(printf "warning: %s\n");
  if List.is_empty errs && List.is_empty ws then printf "%s: clean\n" spec.name
;;

let h = Host.default

let%expect_test "R8: TX groups" =
  show (one "tx_group_ok" [ edge ~goto:"b" always (nop |> send_bit 4 |> tx_width 4) ]);
  show (one "tx_group_past_7" [ edge ~goto:"b" always (nop |> send_bit 6 |> tx_width 4) ]);
  (* the bound itself: pins 5..8, one past pin 7 *)
  show (one "tx_group_one_past" [ edge ~goto:"b" always (nop |> send_bit 5 |> tx_width 4) ]);
  (match nop |> tx_width 4 |> rx Rx_op.shift_lsb with
   | _ -> printf "rx after tx_width: accepted\n"
   | exception e -> printf "rx after tx_width: %s\n" (Exn.to_string e));
  [%expect {|
    tx_group_ok: clean
    error: tx_group_past_7: location a edge 0: TX group of 4 pins from pin 6 runs past pin 7
    error: tx_group_one_past: location a edge 0: TX group of 4 pins from pin 5 runs past pin 7
    rx after tx_width: "rx after tx_width or crc_init: they need an edge with no RX op"
    |}]
;;

let shift_on p = one "shift" [ edge ~goto:"b" always (nop |> rx ~pin:p Rx_op.shift_msb) ]

let%expect_test "R8: RX groups (host CSR 0x2C)" =
  show ~host:{ h with rx_group = Some (4, 0) } (shift_on 0);
  show ~host:{ h with rx_group = Some (3, 0) } (shift_on 0);
  show ~host:{ h with rx_group = Some (4, 6) } (shift_on 6);
  show ~host:{ h with rx_group = Some (4, 0) } (shift_on 2);
  [%expect {|
    shift: clean
    error: shift: rx_group width 3: 1, 2, 4 or 8
    error: shift: rx_group of 4 pins from pin 6 runs past pin 7
    warning: shift: rx_group base pin 0 is never shifted: the group is unused
    |}]
;;

let commit = one "commit" [ edge ~goto:"b" always (nop |> rx_push_commit) ]

let%expect_test "R5: commit and rx_commit" =
  show ~host:{ h with rx_commit = true } commit;
  show ~host:h commit;
  show ~host:{ h with rx_commit = true } (shift_on 0);
  [%expect {|
    commit: clean
    error: commit: a commit push with rx_commit off: it is a plain push, and a violation drops nothing
    warning: shift: rx_commit on but no edge commits: the host never sees an RX byte
    |}]
;;

let reads_crc_good = one "crc_good" [ edge ~goto:"b" (always |> flag Flag.crc_good) nop ]

let%expect_test "R7: crc_good and crc_init" =
  show ~host:{ h with crc_mode = 2 } reads_crc_good;
  show ~host:h reads_crc_good;
  show ~host:h (one "crc_init" [ edge ~goto:"b" always (nop |> crc_init) ]);
  [%expect {|
    crc_good: clean
    error: crc_good: flag 14 (crc_good) read with the CRC unit off: it reads lane 1's sync_hit
    warning: crc_init: crc_init with the CRC unit off
    |}]
;;

let%expect_test "R6: counter loads" =
  let loads op = one "cnt" [ edge ~goto:"b" always (nop |> cnt op) ] in
  show ~host:h (loads Cnt_op.load_a);
  show ~host:{ h with cnt_a = 0 } (loads Cnt_op.load_a);
  show ~host:{ h with cnt_b = 0 } (loads Cnt_op.load_b);
  [%expect {|
    cnt: clean
    warning: cnt: cnt op 2 loads cnt_a = 0: cnt_zero is true at once
    warning: cnt: cnt op 3 loads cnt_b = 0: cnt_zero is true at once
    |}]
;;

let%expect_test "M1: keep_chg and a change waiting with the TX FIFO flag" =
  let s = one "hdlc_idle" [ edge ~goto:"b" (always |> falls 1 |> not_flag Flag.tx_empty) nop ] in
  show ~host:h s;
  show ~host:{ h with keep_chg = true } s;
  show ~host:{ h with keep_chg = true } (Protocols.hdlc_tx ~clk:1 ~txd:2 ());
  [%expect {|
    hdlc_idle: clean
    warning: hdlc_idle: location a edge 0 waits on a pin change and the TX FIFO flag: with keep_chg a change from before the byte fires it (wait for the byte in a location of its own)
    hdlc_tx: clean
    |}]
;;

let%expect_test "V3: the byte compares and lane 1's flags (host CSR 0x2D bit 7)" =
  let on f = one "compare" [ edge ~goto:"b" (always |> flag f) nop ] in
  let m = { h with match8 = true; match_a = 0x21; match_b = 0x0A } in
  List.iter [ Flag.match_a; Flag.match_b; Flag.match_inv; Flag.lane_error 0; Flag.lane_crc_ok 0; Flag.lane_done 1 ] ~f:(fun f -> show ~host:m (on f));
  (* refused: lane 1's error and crc_ok with match8 on, a compare with it off *)
  List.iter [ Flag.lane_error 1; Flag.lane_crc_ok 1 ] ~f:(fun f -> show ~host:m (on f));
  show ~host:m (one "inverted" [ edge ~goto:"b" (always |> not_flag (Flag.lane_error 1)) nop ]);
  List.iter [ Flag.match_b; Flag.match_inv; Flag.lane_error 1; Flag.match_a ] ~f:(fun f -> show ~host:h (on f));
  show ~host:{ m with match_mask = 0 } (on Flag.match_a);
  show ~host:{ m with match_b = 0x10A } (on Flag.match_b);
  (* the compiler stops; the record holds the 4-bit code *)
  (match Spec.compile ~warn:ignore ~host:m (on (Flag.lane_error 1)) with
   | _ -> printf "compiled\n"
   | exception _ -> printf "compile: refused\n");
  printf "same record: %b\n" (Array.equal Hardcaml.Bits.equal (Spec.records (on Flag.match_b)) (Spec.records (on (Flag.lane_error 1))));
  [%expect {|
    compare: clean
    compare: clean
    compare: clean
    compare: clean
    compare: clean
    compare: clean
    error: compare: location a edge 0: lane 1's error with match8 on: it reads a byte compare
    error: compare: location a edge 0: lane 1's crc_ok with match8 on: it reads a byte compare
    error: inverted: location a edge 0: lane 1's error with match8 on: it reads a byte compare
    error: compare: location a edge 0: a byte compare with match8 off: it reads lane 1's error
    error: compare: location a edge 0: a byte compare with match8 off: it reads lane 1's crc_ok
    compare: clean
    compare: clean
    error: compare: match8 on with match_mask 0: every compare is true
    error: compare: match_b 0x10a: 8 bits
    compile: refused
    same record: true
    |}]
;;

let%expect_test "END on lane 1 with a fast external clock in packet mode (one-cycle byte writes, rule 10)" =
  let spec cmd = one "lane_end" [ edge ~goto:"b" always { nop with lane_cmd = cmd } ] in
  let run cmd clocks =
    printf "%s: " (String.concat ~sep:", " (List.map clocks ~f:(fun (l, c) -> Printf.sprintf "lane %d at %g" l c)));
    show ~host:{ h with pkt_rx_clock = clocks } (spec cmd)
  in
  let end_ = Layout.Lane_cmd.end_ and go = Layout.Lane_cmd.go in
  run (end_ 1) [ 1, 2. ];
  run (end_ 1) [ 1, 2.5 ];
  (* the bound itself, then no loss: lane 0, a lane 1 that is not ended, no external clock *)
  run (end_ 1) [ 1, 3. ];
  run (end_ 0) [ 0, 2. ];
  run (end_ 0) [ 1, 2. ];
  run (go 1) [ 1, 2. ];
  run (end_ 1) [ 0, 2. ];
  run (end_ 1) [];
  ignore (Spec.compile ~warn:(printf "compile warns: %s\n") ~host:{ h with pkt_rx_clock = [ 1, 2. ] } (spec (end_ 1)) : _ array);
  [%expect {|
    lane 1 at 2: warning: lane_end: END on lane 1 with an external clock of 2 cycles per bit (below 7): in packet mode the last, partial byte can be lost (rx_overflow and the lane's drop counter show it); use lane 0 or a slower clock
    lane 1 at 2.5: warning: lane_end: END on lane 1 with an external clock of 2.5 cycles per bit (below 7): in packet mode the last, partial byte can be lost (rx_overflow and the lane's drop counter show it); use lane 0 or a slower clock
    lane 1 at 3: warning: lane_end: END on lane 1 with an external clock of 3 cycles per bit (below 7): in packet mode the last, partial byte can be lost (rx_overflow and the lane's drop counter show it); use lane 0 or a slower clock
    lane 0 at 2: lane_end: clean
    lane 1 at 2: lane_end: clean
    lane 1 at 2: lane_end: clean
    lane 0 at 2: lane_end: clean
    : lane_end: clean
    compile warns: lane_end: END on lane 1 with an external clock of 2 cycles per bit (below 7): in packet mode the last, partial byte can be lost (rx_overflow and the lane's drop counter show it); use lane 0 or a slower clock
    |}]
;;

let%expect_test "compile raises on an error" =
  (match Spec.compile ~warn:ignore ~host:h commit with
   | _ -> printf "compiled\n"
   | exception e -> printf "%s\n" (Exn.to_string e));
  [%expect {|
    ("spec check"
      (errs
        ("commit: a commit push with rx_commit off: it is a plain push, and a violation drops nothing")))
    |}]
;;
