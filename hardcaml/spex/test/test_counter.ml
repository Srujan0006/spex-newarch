(* R6 (2026-12-08): the general counter (ENGINE.md, Actions, cnt_op). Oracles: the rule
   (op 2 loads cnt_a, op 3 cnt_b, reset values 7 and 8; with cnt_updown op 2 increments)
   and, for the position counter, quadrature encoding: channel A leads B by a quarter
   period when turning forward, so at A's rise B is 0 forward and 1 backward (x1
   counting: one count per A period). Planted bugs: mutation/mutate.py "R6:" mutants. *)
open! Base
open! Stdio
open Spex
open Layout
module H = Harness

(* loads and steps, the counter read by the host (CSR 0x29) in each dwell location *)
let steps_spec =
  let open Spec in
  let dwell name next action = loc name [ edge ~goto:next (always |> after 4) action ] in
  { name = "cnt_steps"
  ; locs =
      [ dwell "a" "b" (cnt Cnt_op.load_a nop)
      ; dwell "b" "c" (cnt Cnt_op.load_b nop)
      ; dwell "c" "d" (cnt Cnt_op.dec nop)
      ; dwell "d" "e" (cnt Cnt_op.load_a nop)
      ; dwell "e" "f" (cnt Cnt_op.dec nop)
      ; loc "f" ~accepting:true []
      ]
  }
;;

let steps ~updown ~a ~b =
  let t = H.create () in
  H.load t steps_spec;
  Option.iter a ~f:(H.set t.i.host.cnt_a);
  Option.iter b ~f:(H.set t.i.host.cnt_b);
  H.set t.i.host.cnt_updown (Bool.to_int updown);
  H.start t ();
  let seen = ref [] in
  for _ = 1 to 120 do
    H.cycle t;
    let c = H.get t.o.status.cnt in
    match !seen with
    | x :: _ when x = c -> ()
    | _ -> seen := c :: !seen
  done;
  String.concat ~sep:" " (List.rev_map !seen ~f:Int.to_string)
;;

let%expect_test "counter loads and steps" =
  printf "reset CSRs          : %s\n" (steps ~updown:false ~a:None ~b:None);
  printf "cnt_a 5, cnt_b 200  : %s\n" (steps ~updown:false ~a:(Some 5) ~b:(Some 200));
  printf "up/down, cnt_b 255  : %s\n" (steps ~updown:true ~a:(Some 5) ~b:(Some 255));
  [%expect {|
    reset CSRs          : 0 7 8 7 6
    cnt_a 5, cnt_b 200  : 0 5 200 199 5 4
    up/down, cnt_b 255  : 0 1 255 254 255 254
    |}]
;;

(* x1 quadrature position: start at cnt_b, +1 at A's rise with B low, -1 with B high *)
let quad_spec =
  let open Spec in
  { name = "quad_pos"
  ; locs =
      [ loc "init" [ edge ~goto:"q" always (cnt Cnt_op.load_b nop) ]
      ; loc
          "q"
          ~accepting:true
          [ edge ~goto:"q" (always |> rises 0 |> pin_lo 1) (cnt Cnt_op.inc nop)
          ; edge ~goto:"q" (always |> rises 0 |> pin_hi 1) (cnt Cnt_op.dec nop)
          ]
      ]
  }
;;

let quad moves =
  let t = H.create () in
  H.load t quad_spec;
  H.set t.i.host.cnt_updown 1;
  H.set t.i.host.cnt_b 100;
  let ab = ref 0 in
  t.device <- (fun ~out:_ ~oe:_ -> 0xFC lor !ab);
  H.start t ();
  H.cycles t 20;
  (* forward: (A,B) 00 -> 10 -> 11 -> 01 -> 00 (A leads); backward: the reverse *)
  let fwd = [ 0b01; 0b11; 0b10; 0b00 ] and back = [ 0b10; 0b11; 0b01; 0b00 ] in
  List.iter moves ~f:(fun (dir, n) ->
    for _ = 1 to n do
      List.iter (if dir > 0 then fwd else back) ~f:(fun v ->
        ab := v;
        H.cycles t 12)
    done);
  H.get t.o.status.cnt
;;

let%expect_test "quadrature position counter (x1)" =
  printf "+30 -45     from 100: %d (expect 85)\n" (quad [ 1, 30; -1, 45 ]);
  printf "+30 -45 +200 from 100: %d (expect (85 + 200) mod 256 = 29)\n" (quad [ 1, 30; -1, 45; 1, 200 ]);
  [%expect {|
    +30 -45     from 100: 85 (expect 85)
    +30 -45 +200 from 100: 29 (expect (85 + 200) mod 256 = 29)
    |}]
;;
