(** SpaceWire, held-out round 3. Oracle: ECSS-E-ST-50-12C Rev.1 (15 May 2019), clauses
    5.4.3 (characters, parity), 5.4.4 (data-strobe), 5.4.5 (first Null), 5.4.8 (disconnect),
    5.4.9 (ESC error). It is checked first against the standard's own examples: Figure
    5-15 (0x5C then Null), Figure 5-16 (D and S for 0100110110), Figure 5-17 (first Null). *)

open! Base
open Spex
open Hr3
module P = Protocols.Spacewire

type ch =
  | Data of int
  | Fct
  | Eop
  | Eep
  | Esc
[@@deriving sexp_of, equal]

(* the bits after P and the flag, in wire order (Figure 5-12: FCT 00, EOP 01, EEP 10, ESC 11) *)
let payload = function
  | Data b -> List.init 8 ~f:(fun i -> (b lsr i) land 1)
  | Fct -> [ 0; 0 ]
  | Eop -> [ 0; 1 ]
  | Eep -> [ 1; 0 ]
  | Esc -> [ 1; 1 ]
;;

let flag = function Data _ -> 0 | _ -> 1
let ones = List.sum (module Int) ~f:Fn.id

(** Serial bits. [prev]: the payload bits before the first character. *)
let bits ?(prev = []) chars =
  List.fold chars ~init:(prev, []) ~f:(fun (prev, acc) c ->
    let p = 1 - ((ones prev + flag c) land 1) in
    payload c, List.rev_append (p :: flag c :: payload c) acc)
  |> snd
  |> List.rev
;;

(** (D, S) per bit, both 0 before the first. *)
let strobe bits =
  List.folding_map bits ~init:(0, 0) ~f:(fun (d, s) b ->
    let s = if b = d then 1 - s else s in
    (b, s), (b, s))
;;

let str l = String.concat (List.map l ~f:Int.to_string)
let null = [ Esc; Fct ]

let%expect_test "oracle against the standard's examples" =
  (* Figure 5-15: P 1, data 0x5C, then Null with P 0 and 0; the P before 0x5C is 1 when the
     character before had even parity *)
  let b = bits (Data 0x5C :: null) in
  Stdio.printf "0x5C Null: %s\n" (str b);
  ok "5-15" (String.equal (str b) "100011101001110100");
  ok "5-17" (String.equal (str (bits null)) "01110100");
  (* Figure 5-16 starts with D = S = 0 already on the line for the first 0 *)
  let ds = strobe [ 1; 0; 0; 1; 1; 0; 1; 1; 0 ] in
  Stdio.printf "D 0%s\nS 0%s\n" (str (List.map ds ~f:fst)) (str (List.map ds ~f:snd));
  ok "5-16 S" (String.equal (str (List.map ds ~f:snd)) "001100011");
  [%expect {|
    0x5C Null: 100011101001110100
    D 0100110110
    S 0001100011
    |}]
;;

(** Receiver from the standard: every bit is one transition on D or S. Returns the
    characters and the first error. *)
let decode (trace : sample array) ~t =
  let err = ref None in
  let fail fmt = Printf.ksprintf (fun s -> if Option.is_none !err then err := Some s) fmt in
  let out = ref [] in
  (* start at the first cycle with both lines driven *)
  let start = fst (Option.value_exn (Array.findi trace ~f:(fun _ x -> x.oe land 3 = 3))) in
  if trace.(start + 1).pins land 3 <> 0 then fail "lines not low at reset";
  let last = ref None
  and l = ref 0 in
  for n = start + 1 to Array.length trace - 1 do
    let p = trace.(n).pins land 3 in
    if p <> !l
    then (
      if p lxor !l = 3 then fail "D and S changed together at %d" n;
      Option.iter !last ~f:(fun m -> if n - m <> t then fail "bit of %d cycles" (n - m));
      last := Some n;
      l := p;
      out := (p land 1) :: !out)
  done;
  (match !last with
   | Some m when Array.length trace - m > t + 1 -> fail "line stopped"
   | None -> fail "no bits"
   | _ -> ());
  let rec chars prev acc = function
    | p :: 0 :: rest when List.length rest >= 8 ->
      if (ones prev + p) land 1 = 0 then fail "parity";
      let d, rest = List.split_n rest 8 in
      chars d (Data (List.foldi d ~init:0 ~f:(fun i a b -> a lor (b lsl i))) :: acc) rest
    | p :: 1 :: a :: b :: rest ->
      if (ones prev + p + 1) land 1 = 0 then fail "parity";
      let c = match a, b with 0, 0 -> Fct | 0, 1 -> Eop | 1, 0 -> Eep | _ -> Esc in
      chars [ a; b ] (c :: acc) rest
    | _ -> List.rev acc
  in
  let cs = chars [] [] (List.rev !out) in
  (match cs with
   | Esc :: Fct :: _ -> ()
   | _ -> fail "the first character is not a Null");
  let rec strip = function
    | Esc :: Fct :: r -> strip r
    | [ Esc ] -> [] (* a Null cut off by the end of the trace *)
    | c :: r -> c :: strip r
    | [] -> []
  in
  strip cs, !err
;;

let to_tx = function
  | Data b -> b, false
  | Fct -> 0, true
  | Eop -> 2, true
  | Eep -> 1, true
  | Esc -> 3, true
;;

let some_chars =
  (* every byte value, in packets, then an EEP, an FCT and a time-code *)
  List.concat_map (List.range 0 256) ~f:(fun k ->
    let b = k * 0x5D land 0xFF in
    if k % 32 = 31 then [ Data b; (if k % 64 = 63 then Eep else Eop) ] else [ Data b ])
  @ [ Fct; Fct; Esc; Data 0x15; Eop; Data 0x5C ]
;;

(* enough for the fault runs: both parities after every kind of character *)
let few_chars =
  [ Data 0x5C; Data 0x01; Data 0x80; Eop; Data 0x7F; Eep; Data 0xFF; Data 0x00; Fct; Esc; Data 0x15
  ; Data 0x80; Eop; Fct; Data 0x3A ]
;;

let run_tx ?(t = 20) ?(chars = few_chars) spec =
  let cycles = (List.length chars * 10 * t) + (40 * t) in
  let trace, _ =
    drive spec ~push_at:(t * 25) ~device:H.pullups ~tx:(List.map chars ~f:to_tx) ~cycles
  in
  let got, err = decode trace ~t in
  match err with
  | Some e -> Some e
  | None ->
    let n = List.length got in
    if n > List.length chars then Some "extra characters"
    else if not (List.equal equal_ch got (List.take chars n)) then Some "wrong characters"
    else if n < List.length chars then Some (Printf.sprintf "only %d characters" n)
    else None
;;

let%expect_test "Drive: every byte value, control characters, Nulls between" =
  Stdio.printf "every byte value, t = 20: %s\n"
    (Option.value (run_tx ~chars:some_chars (P.tx ())) ~default:"ok");
  List.iter [ 19; 27 ] ~f:(fun t ->
    Stdio.printf "t = %d: %s\n" t (Option.value (run_tx ~t (P.tx ~t ())) ~default:"ok"));
  (* one character at a time, so that every kind of character is followed by a Null *)
  let alone = [ Data 0x5C; Data 0x01; Data 0x80; Fct; Eop; Eep ] in
  List.iter alone ~f:(fun c ->
    match c with
    | Esc -> ()
    | _ -> ok "alone" (Option.is_none (run_tx ~chars:[ c ] (P.tx ()))));
  [%expect {|
    every byte value, t = 20: ok
    t = 19: ok
    t = 27: ok
    |}];
  let s = P.tx () in
  let put v a = P.put v a in
  fault "Null's middle parity bit 1" (run_tx (action s "n_p" 0 (put true ~phase:true)));
  fault "S does not change on data bit 3" (run_tx (action s "d3" 0 (put true ~phase:true)));
  fault "parity without the last data bit" (run_tx (drop_edge s "d_end" 0));
  fault "parity wrong after EOP and EEP"
    (run_tx (map_edge s "c1_0" 0 (fun e -> { e with goto = "p_even" })));
  fault "control type bits swapped (no shift)"
    (run_tx (action (action s "c0" 0 (Spec.tx 0)) "c0" 1 (Spec.tx 0)));
  fault "data flag bit one cycle long" (run_tx (window s "d_flag" 0 20 20));
  fault "no Null before the first character"
    (run_tx (map_edge s "reset" 0 (fun e -> { e with goto = "p_even" })));
  [%expect {|
    fault: Null's middle parity bit 1                                 caught: parity
    fault: S does not change on data bit 3                            caught: bit of 60 cycles
    fault: parity without the last data bit                           caught: parity
    fault: parity wrong after EOP and EEP                             caught: parity
    fault: control type bits swapped (no shift)                       caught: wrong characters
    fault: data flag bit one cycle long                               caught: bit of 21 cycles
    fault: no Null before the first character                         caught: bit of 40 cycles
    |}]
;;

(* ---- Check ---- *)

let wave_of_ds ?(t = 20) ds = (0, 200) :: List.map ds ~f:(fun (d, s) -> d lor (s lsl 1), t)
let line ?t chars = wave_of_ds ?t (strobe (bits chars))
let good = null @ [ Data 0x5C; Data 0xFF; Data 0x00; Eop ] @ null @ [ Fct; Data 0x81; Eep; Esc; Data 0x15 ] @ null
let data_of cs = List.filter_map cs ~f:(function Data b -> Some b | _ -> None)
let mon ?(spec = P.monitor ()) w = check spec w ~after:1

let%expect_test "Check: good links" =
  let all = mon (line (null @ some_chars @ null)) in
  ok "every byte value" (List.equal Int.equal all.rx (data_of some_chars) && List.is_empty all.violations);
  List.iter [ 33; 12; 9; 8; 7; 6; 5; 4 ] ~f:(fun t ->
    let cs = null @ few_chars @ null in
    let r = mon (line ~t cs) in
    Stdio.printf "%d cycles a bit: %s\n" t
      (if List.is_empty r.violations && List.equal Int.equal r.rx (data_of cs)
       then "ok"
       else "fails"));
  (* uneven bits: the standard gives no bit period, only the disconnect time *)
  let j = List.mapi (line good) ~f:(fun i (p, c) -> p, if i = 0 then c else 9 + (i * 7 % 23)) in
  let r = mon j in
  Stdio.print_s [%sexp (r : report)];
  ok "jitter" (List.equal Int.equal r.rx (data_of good));
  [%expect {|
    33 cycles a bit: ok
    12 cycles a bit: ok
    9 cycles a bit: ok
    8 cycles a bit: ok
    7 cycles a bit: ok
    6 cycles a bit: fails
    5 cycles a bit: fails
    4 cycles a bit: fails
    ((rx (92 255 0 129 21)) (violations ()))
    |}]
;;

let%expect_test "Check: planted faults on the link" =
  let v ?t cs = monitor_verdict (mon (line ?t cs)) in
  let b = bits good in
  let flip ks = wave_of_ds (strobe (List.mapi b ~f:(fun i x -> if List.mem ks i ~equal:( = ) then 1 - x else x))) in
  let wire w = monitor_verdict (mon w) in
  ok "no violation without a fault" (Option.is_none (wire (flip [])) && Option.is_none (v good));
  (* bits 0-7 are the Null; 8 P, 9 flag, 10-17 data *)
  fault "one data bit wrong" (wire (flip [ 12 ]));
  fault "a parity bit wrong" (wire (flip [ 8 ]));
  fault "a Null's second parity bit wrong" (wire (flip [ 4 ]));
  fault "ESC ESC" (v (null @ [ Esc; Esc; Fct ]));
  fault "ESC EOP" (v (null @ [ Esc; Eop ] @ null));
  fault "ESC EEP" (v (null @ [ Esc; Eep ] @ null));
  fault "link stops after a character (disconnect)"
    (monitor_verdict (check (P.monitor ()) (line good) ~after:100));
  fault "bits of 1.025 us (a disconnect is at most 1 us)" (v ~t:41 good);
  (* S moves one bit early, in the cycle where D changes, and stays inverted *)
  let ds = line good in
  let k =
    fst
      (Option.value_exn
         (List.findi ds ~f:(fun i (p, _) -> i > 12 && (p lxor fst (List.nth_exn ds (i - 1))) land 3 = 1)))
  in
  fault "D and S change together in a data character"
    (wire (List.mapi ds ~f:(fun i (p, c) -> (if i >= k then p lxor 2 else p), c)));
  fault "two data bits of one character wrong" (wire (flip [ 12; 14 ]));
  [%expect {|
    fault: one data bit wrong                                         caught: UNEXPECTED in f_even
    fault: a parity bit wrong                                         caught: UNEXPECTED in f_even
    fault: a Null's second parity bit wrong                           caught: UNEXPECTED in x_f_odd
    fault: ESC ESC                                                    caught: UNEXPECTED in x_c0
    fault: ESC EOP                                                    caught: UNEXPECTED in x_c1
    fault: ESC EEP                                                    caught: UNEXPECTED in x_c0
    fault: link stops after a character (disconnect)                  caught: TIMEOUT in p_even
    fault: bits of 1.025 us (a disconnect is at most 1 us)            caught: TIMEOUT in f_even
    fault: D and S change together in a data character                caught: UNEXPECTED in d2
    fault: two data bits of one character wrong                       NOT CAUGHT
    |}]
;;

let%expect_test "Check: after an error the monitor waits for a link reset" =
  let bad = null @ [ Esc; Esc ] in
  let r = mon (line bad @ [ 0, 256 ] @ line good) in
  Stdio.print_s [%sexp (r : report)];
  [%expect {| ((rx (92 255 0 129 21)) (violations ((UNEXPECTED x_c0)))) |}]
;;
