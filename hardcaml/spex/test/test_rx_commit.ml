(* R5 (2026-12-08): RX frame commit (ENGINE.md, RX frame commit). The oracle is the rule
   there: with CONFIG rx_commit the host sees RX bytes only up to the last commit; a
   violation drops the uncommitted ones in its log-write cycle; without rx_commit nothing
   changes. Planted bugs (mutation/mutate.py): commit ignored, rewind ignored, rewind with
   the mode off, host empty from the fill level, watermark from the fill level, commit
   bit lost in the push stage, commit-only push ignored. *)
open! Base
open! Stdio
open Spex
open Layout
module H = Harness

(* The engine shifts pin 0 (held at 1) into rx_sr at the MSB and pushes: byte A = 80, then B = C0.
   Location s2 watches pin 1 with policy continue, so a pin-1 change there is UNEXPECTED. *)
let spec ~commit_last ~commit_only =
  let open Spec in
  let last = if commit_last then rx_push_commit nop else rx Rx_op.push nop in
  { name = "frames"
  ; locs =
      [ loc "s0" [ edge ~goto:"s1" always (nop |> rx Rx_op.shift_lsb ~pin:0) ]
      ; loc "s1" [ edge ~goto:"s2" always (nop |> rx Rx_op.push) ]
      ; loc
          "s2"
          ~watch:(bit 1)
          ~policy:Policy.continue
          [ edge ~goto:"s3" (always |> after 30) (nop |> rx Rx_op.shift_lsb ~pin:0) ]
      ; loc "s3" [ edge ~goto:"s4" always last ]
      ; loc
          "s4"
          [ edge
              ~goto:"done"
              always
              (if commit_only then rx_push_commit ~partial:true nop else nop)
          ]
      ; loc "done" ~accepting:true []
      ]
  }
;;

let run ~mode ~viol ~commit_last ~commit_only =
  let t = H.create () in
  H.load t (spec ~commit_last ~commit_only);
  H.set t.i.host.rx_commit (Bool.to_int mode);
  let n = ref 0 in
  (* pin 0 high; pin 1 toggles once, 10 cycles into s2, when [viol] *)
  let in_s2 = ref 0 in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       Int.incr n;
       if viol && !in_s2 >= 10 then 0xFD else 0xFF);
  H.start t ();
  let s = t.H.o.status in
  let seen_in_s2 = ref false in
  for _ = 1 to 200 do
    if t.model.cur_loc = 2 then Int.incr in_s2;
    if t.model.cur_loc = 2 && H.get s.rx_empty = 0 then seen_in_s2 := true;
    H.cycle t
  done;
  let drops = H.get s.drops in
  let bytes = String.concat ~sep:" " (List.map (H.drain_rx t) ~f:(Printf.sprintf "%02x")) in
  printf
    "mode %d viol %d last-commits %d commit-only %d: A visible in s2 %b; bytes [%s]; RX engine drops %d\n"
    (Bool.to_int mode)
    (Bool.to_int viol)
    (Bool.to_int commit_last)
    (Bool.to_int commit_only)
    !seen_in_s2
    bytes
    ((drops lsr 16) land 0xFF)
;;

let%expect_test "RX frame commit: visibility, violation rewind, commit-only, mode off" =
  run ~mode:false ~viol:false ~commit_last:true ~commit_only:false;
  run ~mode:false ~viol:true ~commit_last:true ~commit_only:false;
  run ~mode:true ~viol:false ~commit_last:true ~commit_only:false;
  run ~mode:true ~viol:true ~commit_last:true ~commit_only:false;
  run ~mode:true ~viol:false ~commit_last:false ~commit_only:false;
  run ~mode:true ~viol:false ~commit_last:false ~commit_only:true;
  [%expect {|
    mode 0 viol 0 last-commits 1 commit-only 0: A visible in s2 true; bytes [80 c0]; RX engine drops 0
    mode 0 viol 1 last-commits 1 commit-only 0: A visible in s2 true; bytes [80 c0]; RX engine drops 0
    mode 1 viol 0 last-commits 1 commit-only 0: A visible in s2 false; bytes [80 c0]; RX engine drops 0
    mode 1 viol 1 last-commits 1 commit-only 0: A visible in s2 false; bytes [c0]; RX engine drops 0
    mode 1 viol 0 last-commits 0 commit-only 0: A visible in s2 false; bytes []; RX engine drops 0
    mode 1 viol 0 last-commits 0 commit-only 1: A visible in s2 false; bytes [80 c0]; RX engine drops 0
    |}]
;;

(* A commit travels with its byte through the engine's wait buffer (ENGINE.md, RX frame
   commit; RX FIFO arbitration: lane 0 wins). One edge ends lane 0 (its partial byte is
   pushed through the lane's END stage) and pushes the engine byte 80 with a commit: both
   reach the FIFO port in the same cycle, the lane byte goes first, the engine byte waits a
   cycle and, when it enters, commits both. Without the commit bit neither is visible. *)
let%expect_test "RX frame commit through the engine's wait buffer" =
  let open Spec in
  List.iter [ true; false ] ~f:(fun commit ->
    let spec =
      { name = "wait_commit"
      ; locs =
          [ loc "go" [ edge ~goto:"wait" always (nop |> lane (Lane_cmd.go 0) |> rx Rx_op.shift_lsb ~pin:0) ]
          ; loc
              "wait"
              [ edge
                  ~goto:"idle"
                  (always |> after 20)
                  (nop
                   |> lane (Lane_cmd.end_ 0)
                   |> if commit then rx_push_commit ~partial:false else rx Rx_op.push)
              ]
          ; loc "idle" ~accepting:true []
          ]
      }
    in
    let t = H.create () in
    H.load t spec;
    H.set t.i.host.rx_commit 1;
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
    let n = ref 0 in
    t.device <- (fun ~out:_ ~oe:_ -> Int.incr n; if !n / 4 % 2 = 0 then 0xFD else 0xFF);
    H.start t ();
    let waited = ref false in
    for _ = 1 to 100 do
      H.cycle t;
      if Option.is_some t.model.rx_wait.(1) then waited := true
    done;
    let bytes = String.concat ~sep:" " (List.map (H.drain_rx t) ~f:(Printf.sprintf "%02x")) in
    printf "commit %b: engine byte waited %b; bytes [%s]\n" commit !waited bytes)
  [@nontail];
  [%expect {|
    commit true: engine byte waited true; bytes [03 80]
    commit false: engine byte waited true; bytes []
    |}]
;;
