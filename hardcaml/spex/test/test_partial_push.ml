(* Partial push (R2; ENGINE.md, Pending RTL changes, 2026-12-06): a push with rx_pin
   bit 0 set pushes the bits shifted in since the last push, as if zeros were shifted in
   until the byte was complete (MSB-first left-aligned, LSB-first right-aligned), and
   nothing when none were shifted.
   The spec shifts [n] bits of a known pattern from a pin the bench holds, in either
   direction, then makes a partial push; the oracle is the arithmetic of the rule. *)

open! Base
open! Stdio
open Spex
open Spec
module H = Harness

let pin = 1

(* the spec drives each bit of [pattern] (first bit first) on pin 1, shifts it in from
   pin 1 in the next location (the level is settled well within that location's 5-cycle
   fetch), and after [n] bits makes a partial push (or a full push) *)
let spec ~msb ~n ~full pattern =
  let shift = if msb then Layout.Rx_op.shift_msb else Layout.Rx_op.shift_lsb in
  let push = if full then nop |> rx Layout.Rx_op.push else rx_push_partial nop in
  { name = "partial"
  ; locs =
      List.concat_map (List.init n ~f:Fn.id) ~f:(fun k ->
        [ loc (Printf.sprintf "d%d" k) [ edge ~goto:(Printf.sprintf "s%d" k) always (nop |> set pin ((pattern lsr k) land 1 = 1)) ]
        ; loc (Printf.sprintf "s%d" k) [ edge ~goto:(if k + 1 < n then Printf.sprintf "d%d" (k + 1) else "push") always (nop |> rx ~pin shift) ]
        ])
      @ [ loc "push" [ edge ~goto:"end" always push ]; loc "end" ~accepting:true [] ]
  }
;;

let run ?(full = false) ~msb ~n pattern =
  let t = H.create () in
  H.load t (spec ~msb ~n ~full pattern);
  H.start t ();
  H.cycles t ((12 * (n + 2)) + 20);
  H.drain_rx t
;;

let expected ~msb ~n pattern =
  (* the bits as seen first to last *)
  let bits = List.init n ~f:(fun k -> (pattern lsr k) land 1) in
  if n = 0
  then []
  else if msb
  then [ List.fold bits ~init:0 ~f:(fun acc b -> (acc lsl 1) lor b) lsl (8 - n) land 0xFF ]
  else [ List.foldi bits ~init:0 ~f:(fun k acc b -> acc lor (b lsl (8 - n + k))) lsr (8 - n) ]
;;

let%expect_test "partial push: every length, both directions, against the rule" =
  let pattern = 0b10110101 in
  List.iter [ true; false ] ~f:(fun msb ->
    let rows =
      List.init 9 ~f:(fun n ->
        let got = run ~msb ~n pattern in
        let exp = expected ~msb ~n pattern in
        Printf.sprintf "%d:%s%s" n (String.concat (List.map got ~f:(Printf.sprintf "%02x"))) (if List.equal Int.equal got exp then "" else "!"))
    in
    printf "%s first: %s\n" (if msb then "MSB" else "LSB") (String.concat ~sep:" " rows));
  [%expect {|
    MSB first: 0: 1:80 2:80 3:a0 4:a0 5:a8 6:ac 7:ac 8:ad
    LSB first: 0: 1:01 2:01 3:05 4:05 5:15 6:35 7:35 8:b5
    |}]
;;

let%expect_test "twelve bits, then a partial push: the count saturates at 8, so it is the last 8 bits" =
  let pattern = 0b1011_0011_1010 in
  let last8 ~msb =
    let bits = List.init 12 ~f:(fun k -> (pattern lsr k) land 1) |> Fn.flip List.drop 4 in
    if msb then List.fold bits ~init:0 ~f:(fun acc b -> (acc lsl 1) lor b) else List.foldi bits ~init:0 ~f:(fun k acc b -> acc lor (b lsl k))
  in
  List.iter [ true; false ] ~f:(fun msb ->
    let got = run ~msb ~n:12 pattern in
    printf "%s first: [%s], the last 8 bits %02x\n" (if msb then "MSB" else "LSB") (String.concat (List.map got ~f:(Printf.sprintf "%02x"))) (last8 ~msb));
  [%expect {|
    MSB first: [cd], the last 8 bits cd
    LSB first: [b3], the last 8 bits b3
    |}]
;;

let%expect_test "a full push after a partial one, and a partial push right after a push (nothing to push)" =
  let pattern = 0b0110_1001 in
  printf "full push of 5 MSB-first bits: %s\n" (String.concat (List.map (run ~full:true ~msb:true ~n:5 pattern) ~f:(Printf.sprintf "%02x")));
  printf "partial push of 0 bits: [%s]\n" (String.concat (List.map (run ~msb:true ~n:0 pattern) ~f:(Printf.sprintf "%02x")));
  [%expect {|
    full push of 5 MSB-first bits: 12
    partial push of 0 bits: []
    |}]
;;
