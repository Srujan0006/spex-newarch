(* Loss accounting and watermarks (ENGINE.md, Limits and loss accounting): saturating
   8-bit drop counters per source, cleared only by the host (CTRL bit 5); RX and TX
   watermark IRQs. In lockstep with the model (harness).
   Mutants (mutation/mutate.py): a drop counter wraps instead of saturating; a partial
   RX byte lost at stop is not counted; the RX watermark is compared with > instead of
   >=; the staged log entry is dropped by stop; the staged log data is a cycle late; END's
   staged partial byte is dropped by a lane reset (stop); END pushes the shift input; the
   staged engine RX push is dropped by stop; the staged RX byte is from the cycle before;
   a coverage collision never drops; its drop is not counted; it does not set cov_overrun;
   the same edge on consecutive cycles is not merged. *)

open! Base
open! Stdio
open Spex
open Layout
module H = Harness

let drops t =
  let d = H.get t.H.o.status.drops in
  Printf.sprintf
    "rx lane0 %d, rx lane1 %d, rx engine %d, log %d, coverage %d"
    (d land 0xFF)
    ((d lsr 8) land 0xFF)
    ((d lsr 16) land 0xFF)
    ((d lsr 24) land 0xFF)
    ((d lsr 32) land 0xFF)
;;

(* the engine pushes rx_sr into the RX FIFO every 3 cycles *)
let pusher =
  let open Spec in
  { name = "pusher"
  ; locs = [ loc "p" [ edge ~goto:"p" (always |> after 2) (nop |> rx Rx_op.push |> reset 0) ] ]
  }
;;

let%expect_test "engine RX drops: counted per push, saturate at 255, cleared by the host" =
  let t = H.create () in
  H.load t pusher;
  H.start t ();
  (* the RX FIFO is 32 deep: full after about 96 cycles *)
  H.cycles t 120;
  printf "after 120 cycles:  %s (rx_overflow %d)\n" (drops t) (H.get t.o.status.rx_overflow);
  H.cycles t 1000;
  printf "after 1120 cycles: %s\n" (drops t);
  (* a restart clears rx_overflow but not the counters *)
  H.start t ();
  printf "after a restart:   %s (rx_overflow %d)\n" (drops t) (H.get t.o.status.rx_overflow);
  H.pulse t t.i.host.drop_clear 1;
  printf "after drop_clear:  %s\n" (drops t);
  [%expect {|
    after 120 cycles:  rx lane0 0, rx lane1 0, rx engine 7, log 0, coverage 0 (rx_overflow 1)
    after 1120 cycles: rx lane0 0, rx lane1 0, rx engine 255, log 0, coverage 0
    after a restart:   rx lane0 0, rx lane1 0, rx engine 255, log 0, coverage 0 (rx_overflow 0)
    after drop_clear:  rx lane0 0, rx lane1 0, rx engine 0, log 0, coverage 0
    |}]
;;

let%expect_test "stop drops a partial RX byte; it is counted for its lane" =
  let open Spec in
  let spec =
    { name = "two_rx"
    ; locs =
        [ loc "go0" [ edge ~goto:"go1" always (nop |> lane (Lane_cmd.go 0)) ]
        ; loc "go1" [ edge ~goto:"wait" always (nop |> lane (Lane_cmd.go 1)) ]
        ; loc "wait" ~accepting:true []
        ]
    }
  in
  let t = H.create () in
  H.load t spec;
  let rx l : int Lane_cfg.t =
    { (Test_can.can_cfg ~dir:1 ~frame_bits:64 ()) with
      clk_pin_en = 1
    ; clk_pin = 1
    ; data_pin = 0
    ; stuff = 0
    ; crc_width = 0
    ; readback = 0
    ; div_int = 8 + l
    }
  in
  Test_can.set_lane t 0 (rx 0);
  Test_can.set_lane t 1 (rx 1);
  (* a clock on pin 1, one edge every 4 cycles *)
  let n = ref 0 in
  t.device <- (fun ~out:_ ~oe:_ -> Int.incr n; if !n / 4 % 2 = 0 then 0xFD else 0xFF);
  H.start t ();
  H.cycles t 30;
  printf "lanes active %d; %s\n" (H.get t.o.status.lane_active) (drops t);
  H.pulse t t.i.host.stop 1;
  printf "after stop: lanes active %d; %s\n" (H.get t.o.status.lane_active) (drops t);
  [%expect {|
    lanes active 3; rx lane0 0, rx lane1 0, rx engine 0, log 0, coverage 0
    after stop: lanes active 0; rx lane0 1, rx lane1 1, rx engine 0, log 0, coverage 0
    |}]
;;

let%expect_test "violation log drops: a TIMEOUT every visit, nobody pops the log" =
  let open Spec in
  let spec = { name = "timeouts"; locs = [ loc "a" ~policy:Policy.recover ~inv:(0, 3) [] ] } in
  let t = H.create () in
  H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.start t ();
  H.cycles t 200;
  printf "%s (log overflow %d)\n" (drops t) (H.get t.o.status.vlog_overflow);
  [%expect {| rx lane0 0, rx lane1 0, rx engine 0, log 45, coverage 0 (log overflow 1) |}]
;;

(* WO-1.1: a violation in cycle t pulses viol in t+1 and is written into the log at the
   end of t+1 (ENGINE.md, Violations). The staged entry is written even when the host
   stops or restarts the engine in t+1. *)
let%expect_test "violation log write stage: timing, and stop / start in the cycle after" =
  let open Spec in
  let spec = { name = "timeout"; locs = [ loc "a" ~policy:Policy.continue ~inv:(0, 3) [] ] } in
  List.iter [ "none"; "stop"; "start" ] ~f:(fun host ->
    let t = H.create () in
    H.load t spec;
    H.start t ();
    let s = t.H.o.status in
    let ts_viol = ref 0 in
    let line = Buffer.create 64 in
    let n = ref 0 in
    (* run to the viol pulse (cycle t+1) *)
    while not (H.getb s.viol) do
      ts_viol := H.get s.timestamp;
      H.cycle t;
      Int.incr n
    done;
    Buffer.add_string line (Printf.sprintf "t+1: viol 1 empty %d" (H.get s.vlog_empty));
    (match host with
     | "stop" -> H.pulse t t.i.host.stop 1
     | "start" -> H.start t ()
     | _ -> H.cycle t);
    Buffer.add_string line
      (Printf.sprintf "; t+2: viol %d empty %d irq %d" (H.get s.viol) (H.get s.vlog_empty)
         (H.get s.irq));
    let e = List.hd_exn (H.drain_vlog t) in
    printf "host %-5s %s; entry %s at t%+d\n" host (Buffer.contents line) (H.kind_name e.kind)
      (e.ts - !ts_viol))
  [@nontail];
  [%expect {|
    host none  t+1: viol 1 empty 1; t+2: viol 0 empty 0 irq 1; entry TIMEOUT at t+0
    host stop  t+1: viol 1 empty 1; t+2: viol 0 empty 0 irq 1; entry TIMEOUT at t+0
    host start t+1: viol 1 empty 1; t+2: viol 0 empty 0 irq 1; entry TIMEOUT at t+0
    |}]
;;

(* WO-1.2 round 2: an END command in cycle t pushes the lane's partial byte in t+1
   (ENGINE.md, lane commands), readable from t+2; delivered even when the host stops
   (a lane reset) or restarts the engine in t+1. Lane 0 receives on a clock pin with
   data 1 (the CAN configuration, MSB first), so the partial byte is 03: two bits in. *)
let%expect_test "lane END push stage: timing, and stop / start in the cycle after" =
  let open Spec in
  let spec =
    { name = "rx_end"
    ; locs =
        [ loc "go" [ edge ~goto:"wait" always (nop |> lane (Lane_cmd.go 0)) ]
        ; loc "wait" [ edge ~goto:"idle" (always |> after 20) (nop |> lane (Lane_cmd.end_ 0)) ]
        ; loc "idle" ~accepting:true []
        ]
    }
  in
  List.iter [ "none"; "stop"; "start" ] ~f:(fun host ->
    let t = H.create () in
    H.load t spec;
    Test_can.set_lane
      t
      0
      { (Test_can.can_cfg ~dir:1 ~frame_bits:64 ()) with
        clk_pin_en = 1
      ; clk_pin = 1
      ; data_pin = 0
      ; stuff = 0
      ; crc_width = 0
      ; readback = 0
      ; div_int = 8
      };
    (* a clock on pin 1, one edge every 4 cycles; data (pin 0) high *)
    let n = ref 0 in
    t.device <- (fun ~out:_ ~oe:_ -> Int.incr n; if !n / 4 % 2 = 0 then 0xFD else 0xFF);
    H.start t ();
    let s = t.H.o.status in
    while Option.is_none t.model.lanes.(0).end_stage do
      H.cycle t
    done;
    let line = Printf.sprintf "t+1: empty %d" (H.get s.rx_empty) in
    (match host with
     | "stop" -> H.pulse t t.i.host.stop 1
     | "start" -> H.start t ()
     | _ -> H.cycle t);
    (* bind before printf: OCaml evaluates arguments right to left, and drain_rx pops *)
    let e2 = H.get s.rx_empty in
    let bytes = String.concat ~sep:" " (List.map (H.drain_rx t) ~f:(Printf.sprintf "%02x")) in
    printf "host %-5s %s; t+2: empty %d; bytes %s\n" host line e2 bytes)
  [@nontail];
  [%expect {|
    host none  t+1: empty 1; t+2: empty 0; bytes 07
    host stop  t+1: empty 1; t+2: empty 0; bytes 07
    host start t+1: empty 1; t+2: empty 0; bytes 07
    |}]
;;

(* WO-1.2 round 3: a lane byte completed in cycle t is pushed in t+1 and readable in t+2
   (ENGINE.md, lane byte push stage), and is delivered even when the host stops (a lane
   reset) or restarts the engine in t+1. The data pin alternates 0 and 1 by bit, so the
   byte is 55 (LSB first) and the shift input in t+1 would differ. *)
let%expect_test "lane byte push stage: timing, and stop / start in the cycle after" =
  let open Spec in
  let spec =
    { name = "rx_byte"
    ; locs =
        [ loc "go" [ edge ~goto:"idle" always (nop |> lane (Lane_cmd.go 0)) ]
        ; loc "idle" ~accepting:true []
        ]
    }
  in
  List.iter [ "none"; "stop"; "start" ] ~f:(fun host ->
    let t = H.create () in
    H.load t spec;
    Test_can.set_lane
      t
      0
      { (Test_can.can_cfg ~dir:1 ~frame_bits:64 ()) with
        clk_pin_en = 1
      ; clk_pin = 1
      ; data_pin = 0
      ; stuff = 0
      ; crc_width = 0
      ; readback = 0
      ; div_int = 8
      };
    (* a clock on pin 1, one edge every 4 cycles; data (pin 0) changes once per clock
       period, after the falling edge *)
    let n = ref 0 in
    t.device
    <- (fun ~out:_ ~oe:_ ->
         Int.incr n;
         let clk = if !n / 4 % 2 = 0 then 0 else 2 in
         let d = if (!n + 2) / 8 % 2 = 0 then 1 else 0 in
         0xFC lor clk lor d);
    H.start t ();
    let s = t.H.o.status in
    while Option.is_none t.model.lanes.(0).push_stage do
      H.cycle t
    done;
    let line = Printf.sprintf "t+1: empty %d" (H.get s.rx_empty) in
    (match host with
     | "stop" -> H.pulse t t.i.host.stop 1
     | "start" -> H.start t ()
     | _ -> H.cycle t);
    let e2 = H.get s.rx_empty in
    let bytes = String.concat ~sep:" " (List.map (H.drain_rx t) ~f:(Printf.sprintf "%02x")) in
    printf "host %-5s %s; t+2: empty %d; bytes %s\n" host line e2 bytes)
  [@nontail];
  [%expect {|
    host none  t+1: empty 1; t+2: empty 0; bytes aa
    host stop  t+1: empty 1; t+2: empty 0; bytes aa
    host start t+1: empty 1; t+2: empty 0; bytes aa
    |}]
;;

(* WO-1.2: an engine RX push in cycle t enters the arbitration in t+1 and is readable in
   t+2 (ENGINE.md, RX FIFO arbitration); it is delivered even when the host stops or
   restarts the engine in t+1. The spec shifts 1s into rx_sr (self-loop) and pushes when
   bit 0 is 1, so the byte is FF; the byte of the cycle before the action would be FE. *)
let%expect_test "engine RX push stage: timing, and stop / start in the cycle after" =
  let open Spec in
  let spec =
    { name = "one_push"
    ; locs =
        [ loc
            "b"
            [ edge ~goto:"c" (always |> flag Flag.tx_bit) nop
            ; edge ~goto:"b" (always |> flag Flag.rx_bit0) (nop |> rx Rx_op.push |> tx Tx_op.load)
            ; edge ~goto:"b" always (nop |> rx Rx_op.shift_lsb ~pin:0)
            ]
        ; loc "c" ~accepting:true []
        ]
    }
  in
  List.iter [ "none"; "stop"; "start" ] ~f:(fun host ->
    let t = H.create () in
    H.load t spec;
    t.device <- (fun ~out:_ ~oe:_ -> 0xFF);
    H.start t ();
    let s = t.H.o.status in
    let line = Buffer.create 64 in
    (* run to the cycle after the push: the model's stage is set *)
    while Option.is_none t.model.rx_stage do
      H.cycle t
    done;
    Buffer.add_string line (Printf.sprintf "t+1: empty %d" (H.get s.rx_empty));
    (match host with
     | "stop" -> H.pulse t t.i.host.stop 1
     | "start" -> H.start t ()
     | _ -> H.cycle t);
    Buffer.add_string line (Printf.sprintf "; t+2: empty %d" (H.get s.rx_empty));
    let bytes = String.concat ~sep:" " (List.map (H.drain_rx t) ~f:(Printf.sprintf "%02x")) in
    printf "host %-5s %s; bytes %s\n" host (Buffer.contents line) bytes)
  [@nontail];
  [%expect {|
    host none  t+1: empty 1; t+2: empty 0; bytes ff
    host stop  t+1: empty 1; t+2: empty 0; bytes ff
    host start t+1: empty 1; t+2: empty 0; bytes ff
    |}]
;;

let%expect_test "watermarks: IRQ while RX holds >= rx_wm bytes, or TX holds <= tx_wm" =
  let t = H.create () in
  H.load t pusher;
  let h = t.i.host in
  (* RX: the engine fills the FIFO one byte every 3 cycles *)
  List.iter [ 0; 4; 20 ] ~f:(fun wm ->
    H.set h.rx_wm wm;
    (* empty the FIFO left by the last run, with the engine stopped *)
    H.pulse t h.stop 1;
    ignore (H.drain_rx t : int list);
    H.start t ();
    let seen = ref [] in
    for _ = 1 to 75 do
      H.cycle t;
      let e = Queue.length t.model.rx_fifo, H.get t.o.status.irq in
      if not (List.mem !seen e ~equal:Poly.equal) then seen := e :: !seen
    done;
    printf
      "rx_wm %d: (bytes, irq) %s\n"
      wm
      (String.concat ~sep:" " (List.rev_map !seen ~f:(fun (b, i) -> Printf.sprintf "(%d,%d)" b i))));
  H.pulse t h.stop 1;
  H.set h.rx_wm 7;
  H.set h.rx_pop 1;
  H.cycles t 30;
  H.set h.rx_pop 0;
  (* TX: the host fills it; nothing pops while stopped *)
  H.set h.tx_wm 2;
  H.set h.tx_wm_en 1;
  for k = 0 to 4 do
    H.cycle t;
    printf "tx_wm 2: %d bytes, irq %d\n" (Queue.length t.model.tx_fifo) (H.get t.o.status.irq);
    H.push_tx t [ k ]
  done;
  H.set h.tx_wm_en 0;
  H.set h.tx_wm 7;
  H.cycle t;
  printf "tx_wm_en 0, tx_wm 7, %d bytes: irq %d\n" (Queue.length t.model.tx_fifo) (H.get t.o.status.irq);
  [%expect {|
    rx_wm 0: (bytes, irq) (0,0) (1,1) (2,1) (3,1) (4,1) (5,1) (6,1) (7,1) (8,1) (9,1) (10,1) (11,1) (12,1) (13,1) (14,1) (15,1) (16,1) (17,1) (18,1) (19,1) (20,1) (21,1) (22,1) (23,1) (24,1)
    rx_wm 4: (bytes, irq) (0,0) (1,0) (2,0) (3,0) (4,1) (5,1) (6,1) (7,1) (8,1) (9,1) (10,1) (11,1) (12,1) (13,1) (14,1) (15,1) (16,1) (17,1) (18,1) (19,1) (20,1) (21,1) (22,1) (23,1) (24,1)
    rx_wm 20: (bytes, irq) (0,0) (1,0) (2,0) (3,0) (4,0) (5,0) (6,0) (7,0) (8,0) (9,0) (10,0) (11,0) (12,0) (13,0) (14,0) (15,0) (16,0) (17,0) (18,0) (19,0) (20,1) (21,1) (22,1) (23,1) (24,1)
    tx_wm 2: 0 bytes, irq 1
    tx_wm 2: 1 bytes, irq 1
    tx_wm 2: 2 bytes, irq 1
    tx_wm 2: 3 bytes, irq 0
    tx_wm 2: 4 bytes, irq 0
    tx_wm_en 0, tx_wm 7, 5 bytes: irq 0
    |}]
;;

(* Coverage collisions (ENGINE.md, Coverage). Both edges are self-loops, so one fires every
   cycle: e0 while pin 0 is high, e1 while it is low. Coverage stage S1 is busy in every
   second cycle of a run of fires. The same edge again merges into it; the other edge is
   dropped, sets cov_overrun and counts once in the fifth drop counter. *)
let two_loops =
  let open Spec in
  { name = "two_loops"
  ; locs =
      [ loc "p"
          [ edge ~goto:"p" (always |> pin_hi 0) nop; edge ~goto:"p" (always |> pin_lo 0) nop ]
      ]
  }
;;

let cov_run t ~pins n =
  H.clear_coverage t;
  t.H.device <- (fun ~out:_ ~oe:_ -> 0xFE lor pins t.H.cycle);
  H.cycles t 4;
  H.set t.i.host.cover_en 1;
  H.start t ();
  H.cycles t n;
  H.pulse t t.i.host.stop 1;
  H.cycles t 4;
  let count e =
    let c, _, _ = H.coverage t ~loc:0 ~e in
    c
  in
  let c0 = count 0 in
  let c1 = count 1 in
  printf "e0 %d, e1 %d; %s (cov_overrun %d)\n" c0 c1 (drops t) (H.get t.o.status.cov_overrun)
;;

let%expect_test "coverage collisions: the same edge merges, another edge is dropped and counted" =
  let t = H.create () in
  H.load t two_loops;
  printf "same edge every cycle:   ";
  cov_run t ~pins:(fun _ -> 1) 40;
  printf "edges alternate, 40:     ";
  cov_run t ~pins:(fun c -> c land 1) 40;
  (* a start clears cov_overrun, not the counter; the counter saturates at 255 *)
  H.start t ();
  H.pulse t t.i.host.stop 1;
  printf "after a restart:         %s (cov_overrun %d)\n" (drops t) (H.get t.o.status.cov_overrun);
  printf "edges alternate, 600:    ";
  cov_run t ~pins:(fun c -> c land 1) 600;
  H.pulse t t.i.host.drop_clear 1;
  printf "after drop_clear:        %s (cov_overrun %d)\n" (drops t) (H.get t.o.status.cov_overrun);
  [%expect {|
    same edge every cycle:   e0 38, e1 0; rx lane0 0, rx lane1 0, rx engine 0, log 0, coverage 0 (cov_overrun 0)
    edges alternate, 40:     e0 19, e1 0; rx lane0 0, rx lane1 0, rx engine 0, log 0, coverage 19 (cov_overrun 1)
    after a restart:         rx lane0 0, rx lane1 0, rx engine 0, log 0, coverage 19 (cov_overrun 0)
    edges alternate, 600:    e0 255, e1 0; rx lane0 0, rx lane1 0, rx engine 0, log 0, coverage 255 (cov_overrun 1)
    after drop_clear:        rx lane0 0, rx lane1 0, rx engine 0, log 0, coverage 0 (cov_overrun 1)
    |}]
;;
