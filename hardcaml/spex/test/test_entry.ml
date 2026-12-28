(* ENGINE.md: a pin change is judged against the clocks as they were when it was seen.
   A change seen during the entry (3 cycles for edges 0 and 1) waits for the first EVAL cycle; judging it
   against that cycle's clock would pass or fail a tight window wrongly.

   Mutant (mutation/mutate.py): "ignore age in windows" (the RTL compares the raw
   clock). The windows [0, 2] below kill it: only they end before the first EVAL cycle, at clock 3. *)

open! Base
open! Stdio
open Spex
module H = Harness

(* Start resets the clocks, so clock 0 reads b in FETCH beat b and 3 in the first EVAL
   cycle. Location "w" waits for pin 1 to rise with clock 0 in [0, hi]. *)
let spec hi =
  let open Spec in
  { name = "entry"
  ; locs =
      [ loc "w" [ edge ~goto:"ok" (always |> rises 1 |> window 0 hi) nop ]
      ; loc "ok" ~accepting:true []
      ]
  }
;;

(* Raise pin 1 at the pad while the engine is in FETCH beat [raise_at]; the 2-flop
   synchroniser shows it 2 cycles later, in beat [raise_at + 2]. *)
let run ?(hi = 3) ~raise_at () =
  let t = H.create () in
  H.load t (spec hi);
  let raised = ref false in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       (match t.model.phase with
        | Model.Fetch b when b = raise_at && t.model.cur_loc = 0 -> raised := true
        | _ -> ());
       if !raised then 0xFF else 0xFF land lnot 2);
  H.cycles t 5;
  H.start t ();
  H.cycles t 20;
  let v = H.drain_vlog t in
  printf
    "pin 1 seen in FETCH beat %d (clock 0 = %d): %s\n"
    (raise_at + 2)
    (raise_at + 2)
    (match v with
     | [] -> Printf.sprintf "edge taken, now at loc %d" (H.get t.o.status.cur_loc)
     | v :: _ -> Printf.sprintf "%s at loc %d" (H.kind_name v.kind) v.loc)
;;

let%expect_test "a change during entry is judged at the clock it was seen" =
  (* clock 2: inside the window *)
  run ~raise_at:0 ();
  (* clock 3: the window's last cycle, and the first EVAL cycle *)
  run ~raise_at:1 ();
  (* clock 4: one cycle after the window closed *)
  run ~raise_at:2 ();
  (* the window [0, 2]: seen in its last cycle, although EVAL starts at clock 3, when it has closed; then one cycle too late *)
  run ~hi:2 ~raise_at:0 ();
  run ~hi:2 ~raise_at:1 ();
  [%expect
    {|
    pin 1 seen in FETCH beat 2 (clock 0 = 2): edge taken, now at loc 1
    pin 1 seen in FETCH beat 3 (clock 0 = 3): edge taken, now at loc 1
    pin 1 seen in FETCH beat 4 (clock 0 = 4): TIMEOUT at loc 0
    pin 1 seen in FETCH beat 2 (clock 0 = 2): edge taken, now at loc 1
    pin 1 seen in FETCH beat 3 (clock 0 = 3): TIMEOUT at loc 0
    |}]
;;

let%expect_test "a change seen before the entry action reset the clock counts as clock 0" =
  (* "w" resets clock 0 on entry (last FETCH beat), so EVAL starts at clock 0. A change
     seen in beat 2, before the reset, is judged at max(0 - 3, 0) = 0: inside [0, 3]. *)
  let spec =
    let open Spec in
    { name = "entry_reset"
    ; locs =
        [ loc "w" ~entry:(nop |> reset 0) [ edge ~goto:"ok" (always |> rises 1 |> window 0 3) nop ]
        ; loc "ok" ~accepting:true []
        ]
    }
  in
  let t = H.create () in
  H.load t spec;
  let raised = ref false in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       (match t.model.phase with
        | Model.Fetch 0 when t.model.cur_loc = 0 -> raised := true
        | _ -> ());
       if !raised then 0xFF else 0xFF land lnot 2);
  H.cycles t 5;
  H.start t ();
  H.cycles t 20;
  printf "violations %d, now at loc %d\n" (List.length (H.drain_vlog t)) (H.get t.o.status.cur_loc);
  [%expect {| violations 0, now at loc 1 |}]
;;

let%expect_test "compiler warns about narrow change windows in entered locations" =
  let show (s : Spec.t) =
    match Spec.warnings s with
    | [] -> printf "%s: no warnings\n" s.name
    | w -> List.iter w ~f:print_endline
  in
  show (spec 3);
  (* the last window that warns and the first that does not, for edges that count 4 and 6 cycles after the entering edge *)
  let open Spec in
  let narrow k hi =
    let e = edge ~goto:"b" (always |> falls 1 |> window 0 hi) nop and other = edge ~goto:"b" (always |> pin_hi 7) nop in
    { name = Printf.sprintf "edge %d, window 0 to %d" k hi
    ; locs = [ loc "a" [ edge ~goto:"w" always (nop |> reset 0) ]; loc "w" (List.init k ~f:(Fn.const other) @ [ e ]); loc "b" [] ] }
  in
  List.iter [ 0, 2; 0, 3; 1, 2; 1, 3; 2, 4; 2, 5; 3, 4; 3, 5 ] ~f:(fun (k, hi) -> show (narrow k hi));
  show (Protocols.uart_tx ~pin:0 ~n:32 ());
  show (Protocols.uart_rx ~pin:0 ~n:32);
  show (Protocols.spi_controller ~cs:0 ~sck:1 ~mosi:2 ~miso:3 ~hp:4);
  show (Protocols.i2c_controller_write ~scl:0 ~sda:1 ~q:8);
  [%expect {|
    entry: no warnings
    edge 0, window 0 to 2: location w edge 0 waits on a pin change with a 3-cycle window [0, 2] on clock 0; a change during the entry fires up to 3 cycles late
    edge 0, window 0 to 3: no warnings
    edge 1, window 0 to 2: location w edge 1 waits on a pin change with a 3-cycle window [0, 2] on clock 0; a change during the entry fires up to 3 cycles late
    edge 1, window 0 to 3: no warnings
    edge 2, window 0 to 4: location w edge 2 waits on a pin change with a 5-cycle window [0, 4] on clock 0; a change during the entry fires up to 5 cycles late
    edge 2, window 0 to 5: no warnings
    edge 3, window 0 to 4: location w edge 3 waits on a pin change with a 5-cycle window [0, 4] on clock 0; a change during the entry fires up to 5 cycles late
    edge 3, window 0 to 5: no warnings
    uart_tx: no warnings
    uart_rx: no warnings
    spi_ctrl_mode0: no warnings
    i2c_ctrl_write: no warnings
    |}]
;;
