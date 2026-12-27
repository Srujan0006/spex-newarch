(* V6 rule 2 (ENGINE.md, 256-bit records with late overflow): in the two late cycles an edge is held while a change it does not use
   waits on a watched pin. Location w has an edge at clock 3 (its first EVAL cycle), and a third edge that uses pin 2's change and stays.
   A change of pin 2 during the entry holds the first edge until cycle 5, where its window is over: the run then ends in a TIMEOUT
   although the pins did nothing wrong. The compiler must refuse the spec; the run below goes around it.
   Also: the start check against the number of main records (CSR 0x40). *)
open! Base
open! Stdio
open Spex
open Spec
module H = Harness

let spec ?(at_ = 3) ?(edges = 3) ?(reset0 = true) () =
  { name = "held"
  ; locs =
      [ loc "a" [ edge ~goto:"w" (always |> rises 1) (if reset0 then nop |> reset 0 else nop) ]
      ; loc
          "w"
          ~watch:(bit 2)
          ~inv:(0, 20)
          (List.take
             [ edge ~goto:"ok" (always |> at at_) nop
             ; edge ~goto:"other" (always |> rises 3) nop
             ; edge ~goto:"w" (always |> changes 2) nop
             ]
             edges)
      ; loc "ok" ~accepting:true []
      ; loc "other" []
      ]
  }
;;

let check name s =
  let errs, _ = Spec.check_rules s in
  printf "%-46s %s\n" name (match errs with [] -> "accepted" | e :: _ -> e)
;;

let%expect_test "the compiler refuses an edge that a hold can push past its window" =
  check "at 3, three edges" (spec ());
  check "at 4, three edges" (spec ~at_:4 ());
  check "at 5, three edges" (spec ~at_:5 ());
  check "at 3, two edges" (spec ~edges:2 ());
  check "at 9, clock not reset on the way in" (spec ~at_:9 ~reset0:false ());
  [%expect {|
    at 3, three edges                              held: location w edge 0: a watched or double change can hold it until edges 2 and 3 count, past its window; widen the window or put the edge in a location with at most two edges
    at 4, three edges                              held: location w edge 0: a watched or double change can hold it until edges 2 and 3 count, past its window; widen the window or put the edge in a location with at most two edges
    at 5, three edges                              accepted
    at 3, two edges                                accepted
    at 9, clock not reset on the way in            held: location w edge 0: a watched or double change can hold it for two cycles and its clock is not reset on every way in, so its window may be missed; reset the clock or leave at most two edges; the edge order 2, 1, 0 would fit, if that priority is right too
    |}]
;;

let%expect_test "an edge that comes too late in the order: the compiler says which order would fit, and changes nothing" =
  let s order =
    let edges = [ edge ~goto:"a" (always |> pin_hi 1) (nop |> reset 0); edge ~goto:"a" (always |> pin_hi 2) (nop |> reset 0); edge ~goto:"a" (always |> at 4) (nop |> reset 0) ] in
    { name = "order"; locs = [ loc "a" [ edge ~goto:"w" always (nop |> reset 0) ]; loc "w" (List.map order ~f:(List.nth_exn edges)) ] }
  in
  let show l = match snd (Spec.check_rules (s l)) with [] -> print_endline "no warning" | w -> List.iter w ~f:print_endline in
  show [ 0; 1; 2 ];
  show [ 2; 1; 0 ];
  show [ 0; 2; 1 ];
  [%expect {|
    order: location w edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3); the edge order 0, 2, 1 would fit, if that priority is right too
    no warning
    no warning
    |}]
;;

let%expect_test "what the hold does: pin 2 changes [d] cycles after pin 1" =
  List.iter [ 3; 5 ] ~f:(fun at_ ->
    List.iter [ -1; 0; 1; 2; 3; 4; 5; 6 ] ~f:(fun d ->
      let t = H.create () in
      H.load ~lane_check:false t (spec ~at_ ());
      let c0 = t.cycle + 30 in
      t.device <- (fun ~out:_ ~oe:_ -> (if t.cycle >= c0 then 2 else 0) lor if d >= 0 && t.cycle >= c0 + d then 4 else 0);
      H.cycles t 10;
      H.start t ();
      H.cycles t 100;
      let v = String.concat ~sep:" " (List.map (H.drain_vlog t) ~f:(fun e -> H.kind_name e.kind)) in
      printf "at %d, change %2d: ends in location %d, log: %s\n" at_ d (H.get t.o.status.cur_loc) (if String.is_empty v then "empty" else v)));
  [%expect {|
    at 3, change -1: ends in location 2, log: empty
    at 3, change  0: ends in location 2, log: empty
    at 3, change  1: ends in location 1, log: TIMEOUT
    at 3, change  2: ends in location 1, log: TIMEOUT
    at 3, change  3: ends in location 1, log: TIMEOUT
    at 3, change  4: ends in location 2, log: empty
    at 3, change  5: ends in location 2, log: empty
    at 3, change  6: ends in location 2, log: empty
    at 5, change -1: ends in location 2, log: empty
    at 5, change  0: ends in location 2, log: empty
    at 5, change  1: ends in location 2, log: empty
    at 5, change  2: ends in location 2, log: empty
    at 5, change  3: ends in location 2, log: empty
    at 5, change  4: ends in location 2, log: empty
    at 5, change  5: ends in location 2, log: empty
    at 5, change  6: ends in location 2, log: empty
    |}]
;;

let%expect_test "a start or recover location that is not a main record is refused" =
  let t = H.create () in
  let s = spec ~at_:5 () in
  H.load ~main:4 t s;
  List.iter [ 3, 0; 4, 0; 0, 4; 6, 0; 0, 3 ] ~f:(fun (loc, recover) ->
    H.pulse t t.i.host.err_clear 1;
    H.set t.i.host.recover_loc recover;
    H.start t ~loc ();
    H.cycles t 2;
    printf "start %d, recover %d: running %d, cause %d\n" loc recover (H.get t.o.status.running) (H.get t.o.status.host_err_cause);
    H.pulse t t.i.host.stop 1;
    H.cycles t 2);
  (* more main records than the region holds *)
  H.set t.i.host.recover_loc 0;
  H.set t.i.host.spec_locs 3;
  H.pulse t t.i.host.spec_locs_we 1;
  H.pulse t t.i.host.err_clear 1;
  H.set t.i.host.crc_expect (Model.store_crc32 ~words:6 t.model.rec_mem);
  H.pulse t t.i.host.crc_expect_we 1;
  H.pulse t t.i.host.verify 1;
  H.run_until ~limit:5000 t (fun () -> not (H.getb t.o.status.verify_busy));
  H.start t ();
  H.cycles t 2;
  printf "4 main records in a region of 3: image_valid %d, running %d, cause %d\n" (H.get t.o.status.image_valid) (H.get t.o.status.running)
    (H.get t.o.status.host_err_cause);
  [%expect {|
    start 3, recover 0: running 1, cause 0
    start 4, recover 0: running 0, cause 4
    start 0, recover 4: running 0, cause 4
    start 6, recover 0: running 0, cause 4
    start 0, recover 3: running 1, cause 0
    4 main records in a region of 3: image_valid 1, running 0, cause 4
    |}]
;;

let%expect_test "a region larger than two records per location: the overflow records follow the main ones" =
  let t = H.create () in
  H.load ~main:4 t (spec ~at_:15 ());
  H.set t.i.host.spec_locs 11;
  H.pulse t t.i.host.spec_locs_we 1;
  H.set t.i.host.crc_expect (Model.store_crc32 ~words:22 t.model.rec_mem);
  H.pulse t t.i.host.crc_expect_we 1;
  H.pulse t t.i.host.verify 1;
  H.run_until ~limit:5000 t (fun () -> not (H.getb t.o.status.verify_busy));
  (* pin 2 changes 8 cycles after pin 1, before the timer: only w's third edge (overflow record 4 + 1) accepts it *)
  let c0 = t.cycle + 30 in
  t.device <- (fun ~out:_ ~oe:_ -> (if t.cycle >= c0 then 2 else 0) lor if t.cycle >= c0 + 8 then 4 else 0);
  H.cycles t 10;
  H.start t ();
  H.cycles t 100;
  printf "region 11, main 4: ends in location %d, log entries %d\n" (H.get t.o.status.cur_loc) (List.length (H.drain_vlog t));
  [%expect {| region 11, main 4: ends in location 2, log entries 0 |}]
;;
