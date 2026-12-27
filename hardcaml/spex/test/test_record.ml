(* The 256-bit record (version 4, F1; ENGINE.md, F1.1). The model and the RTL share one decoder ([Layout.Compact.Dec]), so lockstep cannot see a mistake
   in it: here it is compared with a second one, written from the table of bit positions in ENGINE.md. Then random records, bit by bit and without the
   compiler, so that every value a field can hold is run, with the trace on or off. *)
open! Base
open! Hardcaml
open Stdio
open Spex
module H = Harness

(* [pos, width] from the table *)
let get r pos width = Bits.to_int (Bits.select r (pos + width - 1) pos)

(* two bits per pin: 0 keep, 1 drive 0, 2 drive 1, 3 release *)
let pin_codes v =
  let per f = List.sum (module Int) (List.range 0 8) ~f:(fun p -> if f ((v / Int.pow 4 p) % 4) then Int.pow 2 p else 0) in
  per (fun c -> c > 0), per (fun c -> c = 2), per (fun c -> c = 1 || c = 2)
;;

let table_header r =
  let mask, v, oe = pin_codes (get r 0 16) in
  let clk = get r 23 2 in
  [ mask; v; oe; get r 16 3; get r 19 2; get r 21 2; (if clk = 3 then 0 else 1) ]
  @ (if clk = 3 then [] else [ clk; get r 25 16 ])
  @ [ get r 41 8; get r 49 2; get r 51 1; get r 52 1; get r 53 2 ]
;;

let table_edge r k =
  let at = (if k % 2 = 0 then 56 else 156) + if k >= 2 then 256 else 0 in
  let g pos w = get r (at + pos) w in
  let target = 63 - g 94 6 in
  if target = 63 || (k >= 2 && get r 55 1 = 0)
  then []
  else (
    let mask, v, oe = pin_codes (g 62 16) in
    let times = 1 + g 38 1 in
    [ g 39 8; g 47 8; g 0 8; g 55 2; g 8 15 * times; (if g 23 15 = 0x7FFF then 0xFFFF else g 23 15 * times); g 57 4; g 61 1; mask; v; oe; g 78 1; g 79 3
    ; g 82 3; g 85 2; g 87 2; g 89 2; g 91 3; target ])
;;

let decoded r =
  let (h : int Layout.Header.t), (edges : int Layout.Edge.t array) = Spec.decode r in
  ( [ h.drive_mask; h.out_val; h.out_oe; h.clk_reset; h.tx_op; h.cnt_op; h.inv_en ]
    @ (if h.inv_en = 0 then [] else [ h.inv_clk; h.inv_hi ])
    @ [ h.watch; h.policy; h.accepting; h.irq_on_entry; h.prescale ]
  , List.map (Array.to_list edges) ~f:(fun e ->
      if e.valid = 0
      then []
      else
        [ e.pin_mask; e.pin_val; e.chg_mask; e.clk; e.lo; e.hi; e.flag; e.flag_inv; e.drive_mask; e.out_val; e.out_oe; e.tx_pin_en; e.tx_pin; e.clk_reset
        ; e.tx_op; e.rx_op; e.cnt_op; e.rx_pin; e.target ]) )
;;

let same r = Poly.equal (decoded r) (table_header r, List.map (List.range 0 4) ~f:(table_edge r))

let random_bits rs = Bits.concat_lsb (List.init 32 ~f:(fun _ -> Bits.of_int ~width:16 (Random.State.int rs 65536)))

let%expect_test "decoder: every value of every field, against the table in ENGINE.md" =
  let rs = Random.State.make [| 4 |] in
  let set r pos v = let w = Bits.width v in Bits.concat_lsb (List.filter_opt [ (if pos = 0 then None else Some (Bits.select r (pos - 1) 0)); Some v; (if pos + w = 512 then None else Some (Bits.select r 511 (pos + w))) ]) in
  let n = ref 0 in
  let all name pos width =
    for v = 0 to (1 lsl width) - 1 do
      (* around it other random bits, and ovf set so that edges 2 and 3 count *)
      let r = set (random_bits rs) 55 Bits.vdd in
      let r = set r pos (Bits.of_int ~width v) in
      Int.incr n;
      if not (same r) then failwith (Printf.sprintf "%s = %d is decoded differently" name v)
    done
  in
  List.iter [ 0, 16; 16, 3; 19, 2; 21, 2; 23, 2; 25, 16; 41, 8; 49, 2; 51, 1; 52, 1; 53, 2; 55, 1 ] ~f:(fun (p, w) -> all "header" p w);
  List.iter [ 0; 1; 2; 3 ] ~f:(fun k ->
    let at = (if k % 2 = 0 then 56 else 156) + if k >= 2 then 256 else 0 in
    List.iter [ 0, 8; 8, 15; 23, 15; 23, 16; 39, 8; 47, 8; 55, 2; 57, 4; 61, 1; 62, 16; 78, 1; 79, 3; 82, 3; 85, 2; 87, 2; 89, 2; 91, 3; 94, 6 ]
      ~f:(fun (p, w) -> all (Printf.sprintf "edge %d, bit %d" k p) (at + p) w));
  printf "%d records decoded as the table says\n" !n;
  [%expect {| 921362 records decoded as the table says |}]
;;

(* ---- random records, not from the compiler ---- *)

(* Any value in every field, but with probabilities that keep the run alive: short windows, few pin conditions, mostly policies that go on. *)
let random_record rs =
  let int n = Random.State.int rs n in
  let any w = int (1 lsl w) in
  let few () = if int 3 > 0 then 0 else 1 lsl int 8 in
  let pack l = Bits.concat_lsb (List.map l ~f:(fun (w, v) -> Bits.of_int ~width:w v)) in
  let edge () =
    let lo = if int 30 = 0 then any 15 else int 12 in
    let hi = if int 2 = 0 then 0x7FFF else if int 30 = 0 then any 15 else lo + int 30 in
    pack
      [ 8, (if int 3 = 0 then any 8 else 0); 15, lo; 15, min 0x7FFF hi; 1, any 1; 8, few (); 8, any 8; 2, any 2; 4, (if int 2 = 0 then 0 else any 4); 1, any 1
      ; 16, any 16; 1, any 1; 3, any 3; 3, any 3; 2, any 2; 2, any 2; 2, any 2; 3, any 3; 6, any 6 ]
  in
  let header ovf =
    pack
      [ 16, any 16; 3, any 3; 2, any 2; 2, any 2; 2, (if int 2 = 0 then 3 else any 2); 16, (if int 20 = 0 then any 16 else 10 + int 60)
      ; 8, (if int 2 = 0 then 0 else few ()); 2, (if int 8 = 0 then 0 else 1 + int 3); 1, any 1; 1, any 1; 2, (if int 4 = 0 then any 2 else 0); 1, ovf ]
  in
  Bits.concat_lsb [ header (any 1); edge (); edge (); Bits.zero 56; edge (); edge () ]
;;

let part from =
  let entered = Hashtbl.create (module String) and fired = Hashtbl.create (module String) in
  let count t name v = Hashtbl.incr t (Printf.sprintf "%s=%d" name v) in
  let traced = ref 0 and entries = ref 0 in
  for seed = from + 1 to from + 40 do
    let rs = Random.State.make [| seed; 53 |] in
    let int n = Random.State.int rs n in
    let records = Array.init 64 ~f:(fun _ -> random_record rs) in
    let words = Array.create ~len:256 (Bits.zero 128) in
    Array.iteri records ~f:(fun l r -> List.iteri (Spec.beats_of r) ~f:(fun b w -> words.(((if b < 2 then l else 64 + l) * 2) + (b % 2)) <- w));
    let t = H.create ~internal:true () in
    let h = t.i.host in
    H.load_words t words;
    let pins = ref (int 256) in
    t.device <- (fun ~out ~oe -> if int 3 = 0 then pins := !pins lxor (1 lsl int 8); out land oe lor (!pins land lnot oe));
    H.set h.stress_mode (seed % 4);
    let trace = seed % 4 = 1 in
    H.set h.trace_en (Bool.to_int trace);
    H.set h.cover_en (Bool.to_int (not trace));
    for c = 0 to 2999 do
      if trace && c % 300 = 299 then entries := !entries + t.model.tr_n;
      H.set h.start_loc (int 64);
      H.set h.role (int 3);
      H.set h.recover_loc (int 64);
      H.set h.start (Bool.to_int (c % 300 = 0));
      H.set h.tx_push (Bool.to_int (int 9 = 0));
      H.set h.tx_data (int 256);
      H.set h.rx_pop (Bool.to_int (int 7 = 0));
      H.set h.vlog_pop (Bool.to_int (int 5 = 0));
      H.cycle t;
      if H.getb h.start then count fired "stress_mode" (seed % 4)
    done;
    if trace then Int.incr traced
    else
      Array.iteri records ~f:(fun l r ->
        let _, (edges : int Layout.Edge.t array) = Spec.decode r in
        Array.iteri edges ~f:(fun k e ->
          if t.model.cov_mem.((((if k < 2 then l else 64 + l) * 2) + (k % 2))) land 255 > 0
          then (
            let g pos w = get r ((if k % 2 = 0 then 56 else 156) + (if k >= 2 then 256 else 0) + pos) w in
            count fired "edge" k;
            List.iter [ "scale", 38, 1; "clk", 55, 2; "flag", 57, 4; "inv", 61, 1; "sends", 78, 1; "cmd", 79, 3; "resets", 82, 3; "tx", 85, 2; "rx", 87, 2; "cnt", 89, 2; "rx_pin", 91, 3 ]
              ~f:(fun (n, p, w) -> count fired n (g p w));
            count fired "bounded" (Bool.to_int (g 23 15 <> 0x7FFF));
            for p = 0 to 7 do count fired (Printf.sprintf "pin%d" p) (g (62 + (2 * p)) 2) done;
            count fired "target" e.target;
            if e.target <> l
            then (
              let r = records.(e.target) in
              for p = 0 to 7 do count entered (Printf.sprintf "pin%d" p) (get r (2 * p) 2) done;
              List.iter [ "resets", 16, 3; "tx", 19, 2; "cnt", 21, 2; "inv_clk", 23, 2; "policy", 49, 2; "accepting", 51, 1; "irq", 52, 1; "prescale", 53, 2; "ovf", 55, 1 ]
                ~f:(fun (n, p, w) -> count entered n (get r p w))))))
  done;
  (* every value of every field that is not a number must have been run *)
  let need t what l =
    List.iter l ~f:(fun (n, values) ->
      for v = 0 to values - 1 do
        if not (Hashtbl.mem t (Printf.sprintf "%s=%d" n v)) then failwith (Printf.sprintf "%s: %s = %d was never run" what n v)
      done)
  in
  let pins = List.init 8 ~f:(fun p -> Printf.sprintf "pin%d" p, 4) in
  need fired "edges" ([ "edge", 4; "scale", 2; "bounded", 2; "clk", 4; "flag", 16; "inv", 2; "sends", 2; "cmd", 8; "resets", 8; "tx", 4; "rx", 4; "cnt", 4; "rx_pin", 8; "target", 63; "stress_mode", 4 ] @ pins);
  need entered "entered locations" ([ "resets", 8; "tx", 4; "cnt", 4; "inv_clk", 4; "policy", 4; "accepting", 2; "irq", 2; "prescale", 4; "ovf", 2 ] @ pins);
  H.reached "random records" [ "trace entries", !entries, 500 ];
  printf "40 stores of 64 random records x 3000 cycles in lockstep, %d with trace: every value of every field was run\n" !traced
;;

let%expect_test "random records with every value a record can hold: RTL and model agree (1)" = part 0; [%expect {| 40 stores of 64 random records x 3000 cycles in lockstep, 10 with trace: every value of every field was run |}]
let%expect_test "random records with every value a record can hold: RTL and model agree (2)" = part 100; [%expect {| 40 stores of 64 random records x 3000 cycles in lockstep, 10 with trace: every value of every field was run |}]
let%expect_test "random records with every value a record can hold: RTL and model agree (3)" = part 200; [%expect {| 40 stores of 64 random records x 3000 cycles in lockstep, 10 with trace: every value of every field was run |}]

(* The compiler's side (F1.1): a time over 15 bits is stored halved, and an odd one is widened: [lo] down, [hi] up. Read back with the decoder above. *)
let%expect_test "times over 32,767: stored halved, an odd window only gets wider" =
  let read lo hi =
    let s = Spec.{ name = "t"; locs = [ loc "a" [ edge ~goto:"a" (always |> window lo hi) nop ] ] } in
    let e = (snd (decoded (Spec.compile ~warn:ignore s).(0))) |> List.hd_exn in
    List.nth_exn e 4, List.nth_exn e 5
  in
  List.iter
    [ 0, 32766; 1, 32765; 0, 32767; 3, 32768; 32767, 40001; 32768, 40000; 40001, 50001; 40000, 50000; 65533, 65533; 0, 65532; 0, 65533; 32768, 0xFFFF; 32769, 0xFFFF; 7, 0xFFFF ]
    ~f:(fun (lo, hi) ->
      match read lo hi with
      | lo', hi' -> printf "%d to %d: %d to %d%s\n" lo hi lo' hi' (if lo' > lo || (hi' < hi) then " NARROWER" else "")
      | exception e -> printf "%d to %d: %s\n" lo hi (Exn.to_string e));
  [%expect {|
    0 to 32766: 0 to 32766
    1 to 32765: 1 to 32765
    0 to 32767: 0 to 32768
    3 to 32768: 2 to 32768
    32767 to 40001: 32766 to 40002
    32768 to 40000: 32768 to 40000
    40001 to 50001: 40000 to 50002
    40000 to 50000: 40000 to 50000
    65533 to 65533: ("spec check"
      (errs
        ("t: location a edge 0: an upper limit of 65533 does not fit the record: at most 65532, or none")))
    0 to 65532: 0 to 65532
    0 to 65533: ("spec check"
      (errs
        ("t: location a edge 0: an upper limit of 65533 does not fit the record: at most 65532, or none")))
    32768 to 65535: 32768 to 65535
    32769 to 65535: 32768 to 65535
    7 to 65535: 7 to 65535
    |}]
;;
