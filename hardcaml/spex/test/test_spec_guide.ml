(* The code samples of docs/SPEC_GUIDE.md, compiled and run. host/test_host.py
   (test_spec_guide_samples_are_the_tested_ones) fails if a sample in the guide is not
   here line for line, so the guide cannot drift from code that works. *)
open! Base
open! Stdio
open Spex
open Layout
open Spec
module H = Harness

(* guide: step 1 *)
let tx_step1 ~pin =
  { name = "tx_step1"
  ; locs =
      [ loc "idle" ~entry:(nop |> set pin true)
          [ edge ~goto:"data" (always |> not_flag Flag.tx_empty)
              (nop |> set pin false |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0) ]
      ; loc "data" []
      ]
  }

(* guide: step 2 *)
let data_loc ~pin ~n =
  loc "data"
    [ edge ~goto:"stop" (always |> at (n - 1) |> flag Flag.cnt_zero) (nop |> set pin true |> reset 0)
    ; edge ~goto:"data" (always |> at (n - 1))
        (nop |> send_bit pin |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0)
    ]

(* guide: step 3 *)
let stop_loc ~pin ~n =
  loc "stop" ~accepting:true
    [ edge ~goto:"data" (always |> at (n - 1) |> not_flag Flag.tx_empty)
        (nop |> set pin false |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0)
    ; edge ~goto:"idle" (always |> at (n - 1)) nop
    ]

let my_uart_tx ~pin ~n =
  let idle = List.hd_exn (tx_step1 ~pin).locs in
  { name = "my_uart_tx"; locs = [ idle; data_loc ~pin ~n; stop_loc ~pin ~n ] }

(* guide: monitor *)
let req = 0 and ack = 1

let handshake =
  { name = "handshake"
  ; locs =
      [ loc "idle" ~policy:Policy.recover
          [ edge ~goto:"wait" (always |> rises req) (nop |> reset 0) ]
      ; loc "wait" ~watch:(bit req lor bit ack) ~policy:Policy.recover
          [ edge ~goto:"idle" (always |> rises ack |> window 10 50) nop ]
      ]
  }

(* guide: prescale *)
let one_ms_pulse =
  { name = "one_ms_pulse"
  ; locs =
      [ loc "idle" [ edge ~goto:"high" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load) ]
      ; loc "high" ~prescale:Prescale.div64 ~entry:(nop |> set 0 true |> reset 0)
          [ edge ~goto:"done" (always |> at 625) (nop |> set 0 false) ]
      ; loc "done" ~accepting:true []
      ]
  }

(* guide: stress *)
let swept_bit ~pin ~n =
  loc "data"
    [ edge ~stress:Stress.at_hi ~goto:"stop"
        (always |> window (n - 2) n |> flag Flag.cnt_zero) (nop |> set pin true |> reset 0)
    ; edge ~stress:Stress.at_hi ~goto:"data" (always |> window (n - 2) n)
        (nop |> send_bit pin |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0)
    ]

(* guide: run *)
let run_tx spec ~role ~cycles =
  let t = H.create () in
  H.load t spec;
  let levels = ref [] in
  t.trace <- Some (fun pins -> levels := (pins land 1) :: !levels);
  H.start t ~role ();
  H.push_tx t [ 0x55; 0xA3 ];
  H.cycles t cycles;
  List.rev !levels, H.drain_vlog t

(* guide: check *)
let check_handshake ~ack_after =
  let t = H.create () in
  H.load t handshake;
  let now = ref 0 in
  t.device <-
    (fun ~out:_ ~oe:_ ->
      Int.incr now;
      let r = if !now > 20 then 1 else 0 in
      let a = match ack_after with Some d when !now > 20 + d -> 1 | _ -> 0 in
      0xFC lor (a lsl ack) lor (r lsl req));
  H.start t ~role:Role.check ();
  H.cycles t 200;
  List.map (H.drain_vlog t) ~f:(fun v -> H.kind_name v.kind)

(* guide: end *)

(* the lengths of the runs of equal level after the first fall *)
let widths levels =
  List.drop_while levels ~f:(fun l -> l = 1)
  |> List.group ~break:( <> )
  |> List.map ~f:List.length
;;

let%expect_test "guide: the UART built in three steps" =
  let n = 16 in
  let show name spec =
    let levels, viol = run_tx spec ~role:Role.drive ~cycles:600 in
    let bytes = fst (Test_uart.decode_uart levels ~n) in
    printf "%s: bytes [%s], violations %d, first widths %s\n" name
      (String.concat ~sep:" " (List.map bytes ~f:(fun (b, ok) -> Printf.sprintf "%02x%s" b (if ok then "" else "!"))))
      (List.length viol)
      (String.concat ~sep:" " (List.map (List.take (widths levels) 4) ~f:Int.to_string))
  in
  show "step 1" (tx_step1 ~pin:0);
  show "step 2" { name = "tx_step2"; locs = [ List.hd_exn (tx_step1 ~pin:0).locs; data_loc ~pin:0 ~n; loc "stop" [] ] };
  show "step 3" (my_uart_tx ~pin:0 ~n);
  show "stress" { (my_uart_tx ~pin:0 ~n) with locs = [ List.hd_exn (tx_step1 ~pin:0).locs; swept_bit ~pin:0 ~n; stop_loc ~pin:0 ~n ] };
  let levels, _ =
    run_tx ~role:Role.stress ~cycles:600
      { (my_uart_tx ~pin:0 ~n) with locs = [ List.hd_exn (tx_step1 ~pin:0).locs; swept_bit ~pin:0 ~n; stop_loc ~pin:0 ~n ] }
  in
  printf "in the Stress role: first widths %s\n" (String.concat ~sep:" " (List.map (List.take (widths levels) 4) ~f:Int.to_string));
  [%expect {|
    step 1: bytes [00!], violations 0, first widths 598
    step 2: bytes [55], violations 0, first widths 16 16 16 16
    step 3: bytes [55 a3], violations 0, first widths 16 16 16 16
    stress: bytes [95! f4], violations 0, first widths 15 15 15 15
    in the Stress role: first widths 17 17 17 17
    |}]
;;

let%expect_test "guide: the monitor's four outcomes, and the prescaled pulse" =
  List.iter [ "30 cycles", Some 30; "5 cycles", Some 5; "never", None ] ~f:(fun (name, ack_after) ->
    printf "ACK after %s: [%s]\n" name (String.concat ~sep:" " (check_handshake ~ack_after)));
  List.iter [ handshake; one_ms_pulse; my_uart_tx ~pin:0 ~n:16 ] ~f:(fun s ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: warnings [%s]\n" s.name (String.concat ~sep:"; " (Spec.warnings s)));
  let levels, _ = run_tx one_ms_pulse ~role:Role.drive ~cycles:41_000 in
  printf "pulse high for %d cycles\n" (List.count levels ~f:(fun l -> l = 1));
  [%expect {|
    ACK after 30 cycles: []
    ACK after 5 cycles: [UNEXPECTED]
    ACK after never: [TIMEOUT]
    handshake: warnings []
    one_ms_pulse: warnings []
    my_uart_tx: warnings []
    pulse high for 40002 cycles
    |}]
;;

(* section 6, two specs on one chip *)
let pair =
  Pair.join
    (Pair.side ~gap:2 (Protocols.i2c_controller_write ~scl:0 ~sda:1 ~q:13))
    (Pair.side ~role:Layout.Role.check ~gap:2 (Checkers.i2c ~scl:0 ~sda:1 ~tlow:26 ~thigh:12 ~tmax:2000 ()))

let%expect_test "guide: the pair" =
  (match pair with
   | Ok p -> printf "%d locations, B from %d, warnings %d\n" (List.length p.spec.locs) p.start_b (List.length p.warnings)
   | Error e -> List.iter e ~f:print_endline);
  [%expect {| 21 locations, B from 13, warnings 0 |}]
;;

(* section 6, more pins and wires: demo F3 1 runs such a side; here its settings, beside a checker on uio *)
let spi = Pair.side ~alt:0x08 ~outputs:[ 4, 0; 5, 1; 6, 2 ] (Protocols.spi_controller ~cs:0 ~sck:1 ~mosi:2 ~miso:3 ~hp:4)

let%expect_test "guide: a spec on ui and uo" =
  (match Pair.join spi (Pair.side ~role:Layout.Role.check ~gap:2 (Checkers.i2c ~scl:0 ~sda:1 ~tlow:26 ~thigh:12 ~tmax:2000 ())) with
   | Ok p -> printf "alt_a %02x, alt_b %02x, out_sel %04x, wire_own %d, warnings %d\n" p.pins.alt_a p.pins.alt_b p.pins.out_sel p.pins.wire_own (List.length p.warnings)
   | Error e -> List.iter e ~f:print_endline);
  [%expect {| alt_a 08, alt_b 00, out_sel 0a98, wire_own 0, warnings 0 |}]
;;
