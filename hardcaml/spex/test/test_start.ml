(* F1.3 and F1.4 (ENGINE.md, 256-bit records): the counts and bases a host may write, and which starts are refused. The expected answer is
   worked out here from the two tables in ENGINE.md, not taken from the model (which runs beside the RTL as always).
   Planted bugs (mutation/mutate.py): the "F1.3: ..." and "F1.4: ..." ones of engine.ml; each fails a test of this file. *)
open! Base
open! Stdio
module H = Harness
module Model = Spex.Model

type regs = { main_a : int; base_b : int; main_b : int; records : int }

(* the table of F1.3, column "Out of range" *)
let count limit v = if v = 0 || v > limit then limit else v

(* F1.4, one line of the rule per line here *)
let allowed r ~dual ~start ~recover ~start_b ~recover_b =
  let main_a = count 64 r.main_a and main_b = count 64 r.main_b and region = count 128 r.records in
  let refused =
    [ start >= main_a; recover >= main_a; main_a > region ]
    @ if dual then [ start_b >= main_b; recover_b >= main_b; r.base_b + main_b > region; r.base_b < main_a ] else []
  in
  not (List.exists refused ~f:Fn.id)
;;

let write (t : H.t) which v =
  let h = t.i.host in
  match which with
  | `Records ->
    H.set h.spec_locs v;
    H.pulse t h.spec_locs_we 1
  | (`Main_a | `Base_b | `Main_b) as w ->
    H.set h.main_locs v;
    H.pulse t (match w with `Main_a -> h.main_locs_we | `Base_b -> h.base_b_we | `Main_b -> h.main_b_we) 1
;;

let write_all t r =
  List.iter [ `Main_a, r.main_a; `Base_b, r.base_b; `Main_b, r.main_b; `Records, r.records ] ~f:(fun (w, v) -> write t w v)
;;

(* the store holds zeros (records without edges), so the check value depends only on the region's size *)
let zeros = Model.store_crc32 ~words:256 (Array.create ~len:256 (Hardcaml.Bits.zero 128))
let crc = Array.init 129 ~f:(fun n -> if n = 128 then zeros else Model.store_crc32 ~words:(2 * n) (Array.create ~len:256 (Hardcaml.Bits.zero 128)))

let check (t : H.t) r =
  H.set t.i.host.crc_expect crc.(count 128 r.records);
  H.pulse t t.i.host.crc_expect_we 1;
  H.verify t
;;

let try_start (t : H.t) ~dual ~start ~recover ~start_b ~recover_b =
  let h = t.i.host in
  H.pulse t h.err_clear 1;
  H.set h.dual (Bool.to_int dual);
  H.set h.recover_loc recover;
  H.set h.start_loc_b start_b;
  H.set h.recover_loc_b recover_b;
  H.start t ~loc:start ();
  H.cycles t 3;
  H.getb t.o.status.running, H.getb t.o.status.running_b, H.getb t.o.status.host_err, H.get t.o.status.host_err_cause
;;

let stop (t : H.t) =
  H.pulse t t.i.host.stop 1;
  H.cycles t 6
;;

let expected ok ~dual = if ok then true, dual, false, 0 else false, false, true, 4
let equal (a, b, c, d) (a', b', c', d') = Bool.(a = a' && b = b' && c = c') && d = d'

(* Each limit from both sides: a start that is just allowed, then the same with one number moved by one or put out of range. *)
let%expect_test "F1.4: every limit from both sides, with the numbers a host may write" =
  let t = H.create () in
  let go name ~dual r (start, recover, start_b, recover_b) =
    write_all t r;
    check t r;
    let got = try_start t ~dual ~start ~recover ~start_b ~recover_b in
    let ok = allowed r ~dual ~start ~recover ~start_b ~recover_b in
    if not (equal got (expected ok ~dual)) then printf "WRONG: ";
    printf "%s: %s\n" name (if ok then "runs" else "refused");
    stop t
  in
  let one = { main_a = 10; base_b = 0; main_b = 64; records = 10 } in
  go "A: 10 main records in 10, start 9, recover 9" ~dual:false one (9, 9, 0, 0);
  go "start 10" ~dual:false one (10, 9, 0, 0);
  go "recover 10" ~dual:false one (9, 10, 0, 0);
  go "region 9" ~dual:false { one with records = 9 } (9, 9, 0, 0);
  go "main count 0 acts as 64, start 63" ~dual:false { one with main_a = 0; records = 64 } (63, 63, 0, 0);
  go "main count 65 acts as 64, region 64" ~dual:false { one with main_a = 65; records = 64 } (63, 63, 0, 0);
  go "main count 65, region 63" ~dual:false { one with main_a = 65; records = 63 } (0, 0, 0, 0);
  go "main count 127, region 0 acts as 128" ~dual:false { one with main_a = 127; records = 0 } (63, 0, 0, 0);
  let two = { main_a = 10; base_b = 12; main_b = 5; records = 17 } in
  go "B: 5 main records at 12 in 17, start 4, recover 4" ~dual:true two (9, 9, 4, 4);
  go "B's start 5" ~dual:true two (9, 9, 5, 4);
  go "B's recover 5" ~dual:true two (9, 9, 4, 5);
  go "region 16" ~dual:true { two with records = 16 } (9, 9, 4, 4);
  go "B's base 13" ~dual:true { two with base_b = 13 } (9, 9, 4, 4);
  go "B's base 10" ~dual:true { two with base_b = 10 } (9, 9, 4, 4);
  go "B's base 9, inside A" ~dual:true { two with base_b = 9 } (9, 9, 4, 4);
  go "B's base 9, one context" ~dual:false { two with base_b = 9 } (9, 9, 63, 63);
  go "B's main count 0 acts as 64, region 76" ~dual:true { two with main_b = 0; records = 76 } (9, 9, 63, 63);
  go "B's main count 0, region 75" ~dual:true { two with main_b = 0; records = 75 } (9, 9, 0, 0);
  go "B's main count 65 acts as 64, region 76" ~dual:true { two with main_b = 65; records = 76 } (9, 9, 63, 63);
  go "B's base 64, region 200 acts as 128" ~dual:true { main_a = 64; base_b = 64; main_b = 64; records = 200 } (63, 0, 63, 0);
  go "B's base 65, region 200" ~dual:true { main_a = 64; base_b = 65; main_b = 64; records = 200 } (63, 0, 63, 0);
  go "B's base 127, one record" ~dual:true { main_a = 64; base_b = 127; main_b = 1; records = 128 } (63, 0, 0, 0);
  [%expect {|
    A: 10 main records in 10, start 9, recover 9: runs
    start 10: refused
    recover 10: refused
    region 9: refused
    main count 0 acts as 64, start 63: runs
    main count 65 acts as 64, region 64: runs
    main count 65, region 63: refused
    main count 127, region 0 acts as 128: runs
    B: 5 main records at 12 in 17, start 4, recover 4: runs
    B's start 5: refused
    B's recover 5: refused
    region 16: refused
    B's base 13: refused
    B's base 10: runs
    B's base 9, inside A: refused
    B's base 9, one context: runs
    B's main count 0 acts as 64, region 76: runs
    B's main count 0, region 75: refused
    B's main count 65 acts as 64, region 76: runs
    B's base 64, region 200 acts as 128: runs
    B's base 65, region 200: refused
    B's base 127, one record: runs
    |}]
;;

let random_starts seed =
  let t = H.create () in
  let rs = Random.State.make [| 1304; seed |] in
  let int n = Random.State.int rs n in
  let pick l = List.nth_exn l (int (List.length l)) in
  let ran = ref 0 and refused = ref 0 and wrong = ref 0 in
  for _ = 1 to 100 do
    let main_a = pick [ 0; 1; 1 + int 20; 1 + int 64; 63; 64; 65; 127 ] in
    let main_b = pick [ 0; 1; 1 + int 20; 1 + int 64; 63; 64; 65; 127 ] in
    let base_b = Int.max 0 (Int.min 127 (pick [ count 64 main_a; count 64 main_a + int 4; count 64 main_a - 1; int 128 ])) in
    let records =
      Int.max 0 (Int.min 255 (pick [ base_b + count 64 main_b; base_b + count 64 main_b - 1; count 64 main_a; count 64 main_a - 1; 128; 129; int 256 ]))
    in
    let r = { main_a; base_b; main_b; records } in
    let near n = Int.max 0 (Int.min 63 (pick [ 0; n - 1; n - 1; n; int 64 ])) in
    let dual = int 3 > 0 in
    let start = near (count 64 main_a) and recover = near (count 64 main_a) in
    let start_b = near (count 64 main_b) and recover_b = near (count 64 main_b) in
    write_all t r;
    check t r;
    let ok = allowed r ~dual ~start ~recover ~start_b ~recover_b in
    Int.incr (if ok then ran else refused);
    if not (equal (try_start t ~dual ~start ~recover ~start_b ~recover_b) (expected ok ~dual)) then Int.incr wrong;
    stop t
  done;
  H.reached "random starts" [ "runs", !ran, 10; "refused", !refused, 10 ];
  printf "100 starts: %d ran, %d refused, %d not as F1.4 says\n" !ran !refused !wrong
;;

(* parts, so that they can run at the same time *)
let%expect_test "F1.4: random numbers near the limits (1)" = random_starts 1; [%expect {| 100 starts: 46 ran, 54 refused, 0 not as F1.4 says |}]
let%expect_test "F1.4: random numbers near the limits (2)" = random_starts 2; [%expect {| 100 starts: 29 ran, 71 refused, 0 not as F1.4 says |}]
let%expect_test "F1.4: random numbers near the limits (3)" = random_starts 3; [%expect {| 100 starts: 30 ran, 70 refused, 0 not as F1.4 says |}]
let%expect_test "F1.4: random numbers near the limits (4)" = random_starts 4; [%expect {| 100 starts: 15 ran, 85 refused, 0 not as F1.4 says |}]

(* F1.3: written while Idle, each register clears image_valid; written while a context runs, it is ignored with cause 1. *)
let%expect_test "F1.3: a write while Idle, and a write while a context runs" =
  let t = H.create () in
  let r = { main_a = 10; base_b = 10; main_b = 10; records = 20 } in
  let names = [ `Main_a, "main_a"; `Base_b, "base_b"; `Main_b, "main_b"; `Records, "spec_locs" ] in
  let image () = H.get t.o.status.image_valid in
  List.iter names ~f:(fun (w, name) ->
    write_all t r;
    check t r;
    let before = image () in
    write t w (match w with `Records -> 20 | _ -> 10);
    H.cycle t;
    printf "Idle, %s written with the value it has: image_valid %d, then %d\n" name before (image ());
    check t r;
    (* 5 would make each of these starts a refused one, had the write been taken: start 9 needs 10 main records, base 10 needs main_a <= 10 *)
    let start = 9, 9, 9, 9 in
    let run () = let start, recover, start_b, recover_b = start in try_start t ~dual:true ~start ~recover ~start_b ~recover_b in
    let running, running_b, _, _ = run () in
    write t w 5;
    H.cycle t;
    let err = H.get t.o.status.host_err_cause and valid = image () in
    stop t;
    let again, again_b, _, cause = run () in
    printf "  running (A %b, B %b), written: cause %d, image_valid %d; started again: A %b, B %b, cause %d\n" running running_b err valid again again_b cause;
    stop t);
  [%expect {|
    Idle, main_a written with the value it has: image_valid 1, then 0
      running (A true, B true), written: cause 1, image_valid 1; started again: A true, B true, cause 0
    Idle, base_b written with the value it has: image_valid 1, then 0
      running (A true, B true), written: cause 1, image_valid 1; started again: A true, B true, cause 0
    Idle, main_b written with the value it has: image_valid 1, then 0
      running (A true, B true), written: cause 1, image_valid 1; started again: A true, B true, cause 0
    Idle, spec_locs written with the value it has: image_valid 1, then 0
      running (A true, B true), written: cause 1, image_valid 1; started again: A true, B true, cause 0
    |}]
;;
