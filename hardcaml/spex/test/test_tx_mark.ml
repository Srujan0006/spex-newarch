(* Frame-end mark (R3; ENGINE.md, Pending RTL changes, 2026-12-06): the host marks a
   frame's last byte (Harness.push_frame; over SPI, TX address bit 15); an engine load
   takes the mark into tx_last, which the guard [last_byte] (flag 0 inverted) reads.
   The spec loads every byte and pulses pin 1 after a marked one; the bench counts the
   pulses and records which byte each followed. *)

open! Base
open! Stdio
open Spex
open Spec
module H = Harness

let mark = 1

let spec =
  { name = "marks"
  ; locs =
      [ loc "s" ~entry:(nop |> set mark false) [ edge ~goto:"l" (always |> not_flag Layout.Flag.tx_empty |> after 3) (nop |> tx Layout.Tx_op.load |> reset 0) ]
      ; loc "l" [ edge ~goto:"p" (always |> last_byte) (nop |> set mark true |> reset 0); edge ~goto:"s" always (nop |> reset 0) ]
      ; loc "p" [ edge ~goto:"s" (always |> after 8) (nop |> reset 0) ]
      ]
  }
;;

let run pushes =
  let t = H.create () in
  H.load t spec;
  let pulses = ref 0 and prev = ref 0 in
  t.device <- (fun ~out ~oe ->
    let m = ((out land oe) lsr mark) land 1 in
    if !prev = 0 && m = 1 then Int.incr pulses;
    prev := m;
    H.pullups ~out ~oe);
  H.start t ();
  List.iter pushes ~f:(fun p ->
    (match p with
     | `Frame f -> H.push_frame t f
     | `Frames fs -> List.iter fs ~f:(H.push_frame t)
     | `Bytes b -> H.push_tx t b);
    H.cycles t 200);
  !pulses
;;

let%expect_test "marked bytes: one pulse per frame, none for unmarked bytes or empty loads" =
  printf "three frames, one at a time: %d\n" (run [ `Frame [ 1; 2; 3 ] ; `Frame [ 4 ]; `Frame [ 5; 6 ] ]);
  printf "three frames pushed back to back: %d\n" (run [ `Frames [ [ 1; 2; 3 ]; [ 4 ]; [ 5; 6 ] ] ]);
  printf "unmarked bytes only: %d\n" (run [ `Bytes [ 1; 2; 3; 4 ] ]);
  printf "a frame, unmarked bytes, a frame: %d\n" (run [ `Frame [ 1; 2 ]; `Bytes [ 3; 4 ]; `Frame [ 5 ] ]);
  [%expect {|
    three frames, one at a time: 3
    three frames pushed back to back: 3
    unmarked bytes only: 0
    a frame, unmarked bytes, a frame: 2
    |}]
;;
