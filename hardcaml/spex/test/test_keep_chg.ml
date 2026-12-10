(* M1 (batch 3, 2026-12-09): kept pin changes (ENGINE.md, Kept changes; CSR 0x2D CONFIG2
   bit 0 keep_chg). The oracle is the rule there: with keep_chg an unwatched change that no
   taken edge used stays visible in the location's later EVAL cycles until an edge uses it
   (a self loop stays in EVAL; leaving the location goes through FETCH and drops it); a
   watched change is never kept (UNEXPECTED as before); with keep_chg = 0 nothing changes.
   Each sweep prints, for every push time d, whether the edge fired ('Y') or not ('.'):
   without keep_chg the window ends a few cycles after the change; with it, it never ends
   (the last column is a push 60 cycles after the change).
   Every case runs RTL and model in lockstep (the harness compares them every cycle).
   Planted bugs (mutation/mutate.py "M1:"): kept never cleared by a use, kept one cycle only
   (not until used), kept not cleared by leaving the location, watched changes kept, kept
   ignored by the guards, keep_chg ignored. *)
open! Base
open! Stdio
open Spex
open Layout
module H = Harness

let clk = 1
let pin3 = 3
let wpin = 2

(* the flag the edges wait for: a TX byte in the FIFO (the host pushes it) *)
let ready g = g |> Spec.not_flag Flag.tx_empty

let kinds t =
  match H.drain_vlog t with
  | [] -> "none"
  | l -> String.concat ~sep:" " (List.map l ~f:(fun e -> H.kind_name e.kind))
;;

(* Run [spec] from location 0 with keep_chg = [keep]; [pins c] gives the pins in cycle c
   (counted from start); the host pushes a TX byte before cycle [push]. Returns whether
   location [hit] became current, and the log kinds. *)
let run spec ~keep ~pins ~push ~hit =
  let t = H.create () in
  H.load t spec;
  H.set t.i.host.keep_chg (Bool.to_int keep);
  let c = ref 0 in
  t.device <- (fun ~out:_ ~oe:_ -> pins !c);
  H.start t ();
  let fired = ref false in
  for _ = 1 to 140 do
    if !c = push then H.push_tx t [ 0x55 ];
    H.cycle t;
    Int.incr c;
    if t.model.cur_loc = hit then fired := true
  done;
  !fired, kinds t
;;

let ds = List.range (-3) 8 @ [ 60 ]

(* one character per push time d in [ds]; the logs seen across the sweep *)
let sweep f =
  let logs = ref [] in
  let s =
    String.of_list
      (List.map ds ~f:(fun d ->
         let fired, k = f d in
         if not (List.mem !logs k ~equal:String.equal) then logs := k :: !logs;
         if fired then 'Y' else '.'))
  in
  s, String.concat ~sep:", " (List.rev !logs)
;;

let fall_at n ?(pins = Spec.bit clk) c = if c < n then 0xFF else 0xFF land lnot pins

let fall_then_flag =
  let open Spec in
  { name = "fall_then_flag"
  ; locs =
      [ loc "l" [ edge ~goto:"hit" (always |> falls clk |> ready) nop ]
      ; loc "hit" ~accepting:true []
      ]
  }
;;

(* the push time (relative to the fall) that fires only with keep_chg *)
let keep_only_d () =
  List.find_exn ds ~f:(fun d ->
    let r keep = fst (run fall_then_flag ~keep ~pins:(fall_at 30) ~push:(30 + d) ~hit:1) in
    r true && not (r false))
;;

let%expect_test "a change, then the flag (the HDLC case)" =
  printf "push d = -3..7, 60 after the fall\n";
  List.iter [ false; true ] ~f:(fun keep ->
    let s, logs = sweep (fun d -> run fall_then_flag ~keep ~pins:(fall_at 30) ~push:(30 + d) ~hit:1) in
    printf "keep %d: %s  logs: %s\n" (Bool.to_int keep) s logs);
  [%expect {|
    push d = -3..7, 60 after the fall
    keep 0: YYYYY.......  logs: none
    keep 1: YYYYYYYYYYYY  logs: none
    |}]
;;

let%expect_test "a watched change is never kept" =
  let open Spec in
  let spec =
    { name = "watched"
    ; locs =
        [ loc
            "l"
            ~watch:(bit wpin)
            ~policy:Policy.continue
            [ edge ~goto:"hit" (always |> changes wpin |> ready) nop ]
        ; loc "hit" ~accepting:true []
        ]
    }
  in
  List.iter [ false; true ] ~f:(fun keep ->
    let s, logs =
      sweep (fun d -> run spec ~keep ~pins:(fall_at 30 ~pins:(bit wpin)) ~push:(30 + d) ~hit:1)
    in
    printf "keep %d: %s  logs: %s\n" (Bool.to_int keep) s logs);
  [%expect {|
    keep 0: YYYYY.......  logs: none, UNEXPECTED
    keep 1: YYYYY.......  logs: none, UNEXPECTED
    |}]
;;

(* clk and pin 3 fall together; edge 1 takes the pin 3 change (not clk's) and goes back to
   l (a self loop: still EVAL, the clk fall is kept) or to l2 (FETCH: dropped); the byte
   comes at the push time that fires only with keep_chg *)
let%expect_test "a self loop keeps a change; leaving the location drops it" =
  let open Spec in
  let spec ~self =
    { name = "leave"
    ; locs =
        [ loc
            "l"
            [ edge ~goto:"hit" (always |> falls clk |> ready) nop
            ; edge ~goto:(if self then "l" else "l2") (always |> changes pin3) nop
            ]
        ; loc "hit" ~accepting:true []
        ; loc "l2" [ edge ~goto:"hit" (always |> falls clk |> ready) nop ]
        ]
    }
  in
  let d = keep_only_d () in
  List.iter [ true; false ] ~f:(fun self ->
    List.iter [ false; true ] ~f:(fun keep ->
      let fired, logs =
        run (spec ~self) ~keep ~pins:(fall_at 30 ~pins:(Spec.bit clk lor Spec.bit pin3))
          ~push:(30 + d) ~hit:1
      in
      printf "%s, keep %d: fired %b; log %s\n" (if self then "self loop" else "to l2    ")
        (Bool.to_int keep) fired logs))
  [@nontail];
  [%expect {|
    self loop, keep 0: fired false; log none
    self loop, keep 1: fired true; log none
    to l2    , keep 0: fired false; log none
    to l2    , keep 1: fired false; log none
    |}]
;;

(* clk falls at 30 and rises at 31; "changes clk" with the byte one push time later than
   the rise would need: the kept rise fires it, and the two changes are not AMBIGUOUS *)
let%expect_test "two changes in a row: the later one is kept, no AMBIGUOUS" =
  let open Spec in
  let spec =
    { name = "two"
    ; locs =
        [ loc "l" [ edge ~goto:"hit" (always |> changes clk |> ready) nop ]
        ; loc "hit" ~accepting:true []
        ]
    }
  in
  let pins c = if c = 30 then 0xFF land lnot (Spec.bit clk) else 0xFF in
  List.iter [ false; true ] ~f:(fun keep ->
    let s, logs = sweep (fun d -> run spec ~keep ~pins ~push:(30 + d) ~hit:1) in
    printf "keep %d: %s  logs: %s\n" (Bool.to_int keep) s logs);
  [%expect {|
    keep 0: YYYYYY......  logs: none
    keep 1: YYYYYYYYYYYY  logs: none
    |}]
;;

(* a fall latched in the FETCH of l (l is entered from a); the byte comes d cycles after
   l's first EVAL cycle *)
let%expect_test "a change latched in FETCH" =
  let open Spec in
  let spec =
    { name = "fetch"
    ; locs =
        [ loc "a" [ edge ~goto:"l" (always |> after 20) nop ]
        ; loc "l" [ edge ~goto:"hit" (always |> falls clk |> ready) nop ]
        ; loc "hit" ~accepting:true []
        ]
    }
  in
  (* a dry run (no push) finds l's first EVAL cycle; the runs push relative to it *)
  let eval_c = ref None in
  let one ?(dry = false) ~keep d =
    let t = H.create () in
    H.load t spec;
    H.set t.i.host.keep_chg (Bool.to_int keep);
    let low = ref false in
    t.device <- (fun ~out:_ ~oe:_ -> if !low then 0xFF land lnot (Spec.bit clk) else 0xFF);
    H.start t ();
    let eval_at = ref None in
    let fired = ref false in
    (* the pins are synchronised (two cycles), so set them low two cycles before FETCH
       beat 2: the engine sees the fall in FETCH *)
    let fetch_c = ref None in
    for c = 1 to 140 do
      (match t.model.phase with
       | Model.Fetch 0 when t.model.cur_loc = 1 && Option.is_none !fetch_c -> fetch_c := Some c
       | Model.Eval when t.model.cur_loc = 1 && Option.is_none !eval_at -> eval_at := Some c
       | _ -> ());
      (match !fetch_c with Some f when c = f -> low := true | _ -> ());
      (match !eval_c with
       | Some e when (not dry) && c = e + d -> H.push_tx t [ 0x55 ]
       | _ -> ());
      H.cycle t;
      if t.model.cur_loc = 2 then fired := true
    done;
    if dry then eval_c := !eval_at;
    !fired, kinds t
  in
  ignore (one ~dry:true ~keep:false 0 : bool * string);
  List.iter [ false; true ] ~f:(fun keep ->
    let s, logs = sweep (fun d -> one ~keep d) in
    printf "keep %d: %s  logs: %s\n" (Bool.to_int keep) s logs);
  [%expect {|
    keep 0: YYY.........  logs: none
    keep 1: YYYYYYYYYYYY  logs: none
    |}]
;;
