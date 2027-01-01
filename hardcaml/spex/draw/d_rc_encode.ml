(** rc_encode, pick 3 of the draw (plans.txt): the code frame of a Princeton PT2262 remote control encoder on one wire. Source: the data sheet's pages 4 to 6,
    as in plans.txt. With a = one oscillator period (25 us, our choice) each bit is two halves, a short one (high 4a, low 12a) or a long one (high 12a,
    low 4a): bit 0 is short short, 1 is long long, f is short long. 12 bits and a sync bit (high 4a, low 124a) are a word, 4 equal words a frame.
    The decoder below is written from that, not from the specs. All of it is simulation. *)

open! Base
open! Stdio
open Spex
open Spec
open Layout
open Dkit

let line = 0
let p8 = Prescale.div8

(* a clock tick is 200 ns in every location *)
let ticks ns = ns / 200

(* ---- Drive ---- *)

(** The host pushes each word as 24 half bits in 3 bytes, highest bit first (0 = short), and marks the third byte. [a] in ns. *)
let encoder ~a =
  let at k = always |> after (ticks (k * a)) in
  let loc = loc ~prescale:p8 in
  let up = nop |> set line true |> reset 0 and down = nop |> set line false |> reset 0 in
  let load x = x |> tx Tx_op.load_rev |> cnt Cnt_op.load8 in
  let next = up |> tx Tx_op.shift |> cnt Cnt_op.dec in
  { name = "pt2262"
  ; locs =
      [ loc "idle" ~accepting:true ~entry:(nop |> set line false) [ edge ~goto:"high" (always |> not_flag Flag.tx_empty) (load up) ]
      ; loc "high" [ edge ~goto:"low" (at 12 |> flag Flag.tx_bit) down; edge ~goto:"low" (at 4 |> not_flag Flag.tx_bit) down ]
      ; loc "low" [ edge ~goto:"next" (at 4 |> flag Flag.tx_bit) next; edge ~goto:"next" (at 12 |> not_flag Flag.tx_bit) next ]
      ; loc "next" [ edge ~goto:"byte_end" (always |> flag Flag.cnt_zero) nop; edge ~goto:"high" always nop ]
      ; loc "byte_end" [ edge ~goto:"sync_high" (always |> last_byte) nop; edge ~goto:"high" (always |> not_flag Flag.tx_empty) (load nop) ]
      ; loc "sync_high" [ edge ~goto:"sync_low" (at 4) down ]
      ; loc "sync_low" [ edge ~goto:"high" (at 124 |> not_flag Flag.tx_empty) (load up); edge ~goto:"idle" (at 124) nop ]
      ]
  }
;;

(* ---- Check ---- *)

(** Every length within 20 % (our choice). Bits 1:0 of each byte for the host are the two halves of a bit: 00 is 0, 11 is 1, 01 is f. Register 0 counts the
    words of a frame. It starts, and restarts after a violation, when the line was low for a sync time. Whether the 4 words are equal is the host's to see. *)
let monitor_host = { Host.default with cnt_a = 11 }

let monitor =
  let a = 25_000 in
  let lo k = ticks (k * a * 8 / 10) - 1 and hi k = ticks (k * a * 12 / 10) + 1 in
  let len k g = g |> window (lo k) (hi k) in
  let rise k = always |> rises line |> len k and fall k = always |> falls line |> len k in
  let loc = loc ~prescale:p8 ~watch:(bit line) ~policy:Policy.recover in
  let z = nop |> reset 0 in
  let take = z |> rx ~pin:line Rx_op.shift_msb and push = z |> rx Rx_op.push in
  let high name edges = loc name ~inv:(0, hi 12) edges in
  { name = "pt2262_monitor"
  ; locs =
      [ Spec.loc "lost" ~prescale:p8 ~entry:z [ edge ~goto:"lost" (always |> changes line) z; edge ~goto:"clear" (always |> pin_lo line |> after (lo 124)) nop ]
      ; compute "clear" ~prescale:p8 [ Op.mov (Reg 0) (Const 0) ] ~goto:"idle"
      ; loc "idle" ~accepting:true [ edge ~goto:"first_high" (always |> rises line) (z |> cnt Cnt_op.load_a) ]
      ; high "first_high" [ edge ~goto:"first_low_short" (fall 4) take; edge ~goto:"first_low_long" (fall 12) z ]
      ; loc "first_low_short" [ edge ~goto:"second_high" (rise 12) z; edge ~goto:"sync_before_12_bits" (always |> pin_lo line |> after (lo 124)) nop ]
      ; loc "first_low_long" ~inv:(0, hi 4) [ edge ~goto:"second_high_of_1" (rise 4) take ]
      ; high "second_high" [ edge ~goto:"second_low_short" (fall 4) take; edge ~goto:"second_low_long" (fall 12) z ]
      ; high "second_high_of_1" [ edge ~goto:"second_low_long" (fall 12) z ]
      ; loc "second_low_short" ~inv:(0, hi 12)
          [ edge ~goto:"sync_high" (rise 12 |> flag Flag.cnt_zero) push; edge ~goto:"first_high" (rise 12) (push |> cnt Cnt_op.dec) ]
      ; loc "second_low_long" ~inv:(0, hi 4)
          [ edge ~goto:"push_last" (rise 4 |> flag Flag.cnt_zero) take; edge ~goto:"push" (rise 4) (take |> cnt Cnt_op.dec) ]
      ; loc "push" [ edge ~goto:"first_high" always (nop |> rx Rx_op.push) ]
      ; loc "push_last" [ edge ~goto:"sync_high" always (nop |> rx Rx_op.push) ]
      ; loc "sync_high" ~inv:(0, hi 4) [ edge ~goto:"count" (fall 4) z ]
      ; compute "count" ~prescale:p8 Op.[ add (Reg 0) (R 0) (Const 1); cmp (R 0) (Const 4) ] ~cond:Zero ~goto:"last_sync_low" ~otherwise:"sync_low"
      ; loc "sync_low" ~inv:(0, hi 124) [ edge ~goto:"first_high" (rise 124) (z |> cnt Cnt_op.load_a) ]
      ; loc "last_sync_low" [ edge ~goto:"clear" (always |> pin_lo line |> after (lo 124)) nop ]
      ; loc "sync_before_12_bits" ~inv:(0, 0) []
      ]
  }
;;

(* ---- words, and the decoder from the data sheet ---- *)

let halves = function
  | '0' -> [ 0; 0 ]
  | '1' -> [ 1; 1 ]
  | 'f' -> [ 0; 1 ]
  | c -> failwith (Printf.sprintf "bit %c" c)
;;

let word_bytes w =
  String.to_list w |> List.concat_map ~f:halves |> List.chunks_of ~length:8
  |> List.mapi ~f:(fun k b -> List.fold b ~init:0 ~f:(fun a x -> (a lsl 1) lor x), k = 2)
;;

(** Level and length pairs in units of [a] to words; everything must lie within 1 % of the data sheet's lengths. *)
let decode ~a levels =
  let near n k = abs ((n * cycle) - (k * a)) * 100 <= k * a in
  let rec bits acc = function
    | (1, h1) :: (0, l1) :: (1, h2) :: (0, l2) :: rest when near h1 4 && near l1 12 && near h2 4 && near l2 12 -> bits ('0' :: acc) rest
    | (1, h1) :: (0, l1) :: (1, h2) :: (0, l2) :: rest when near h1 12 && near l1 4 && near h2 12 && near l2 4 -> bits ('1' :: acc) rest
    | (1, h1) :: (0, l1) :: (1, h2) :: (0, l2) :: rest when near h1 4 && near l1 12 && near h2 12 && near l2 4 -> bits ('f' :: acc) rest
    | (1, h) :: (0, l) :: rest when near h 4 && (near l 124 || (List.is_empty rest && l * cycle > 124 * a)) -> String.of_char_list (List.rev acc) :: bits [] rest
    | [] when List.is_empty acc -> []
    | (v, n) :: _ -> [ Printf.sprintf "wrong: level %d for %d ns after %s" v (n * cycle) (String.of_char_list (List.rev acc)) ]
    | [] -> [ "cut off" ]
  in
  bits [] levels
;;

let word = "01f0f110ff01"

let run ~a words =
  (* the board has a pull-down: the line is low until the spec starts *)
  drive (Fast.load (encoder ~a)) ~idle:0 ~device:(fun ~out ~oe -> out land oe) ~tx:(List.concat_map words ~f:word_bytes) ~cycles:(((List.length words * 512) + 30) * a / cycle)
;;

let wire r = List.map r.levels ~f:(fun (p, n) -> p land 1, n) |> List.drop_while ~f:(fun (v, _) -> v = 0)

let%expect_test "Drive: a frame of 4 words, and one of other words" =
  Fast.pmap [ 20_000, [ word; word; word; word ]; 25_000, [ word; word; word; word ]; 30_000, [ word; word; word; word ]; 25_000, [ "000000000000"; "111111111111"; "ffffffffffff"; "f10f10f10f10" ] ]
    ~f:(fun (a, w) -> a, run ~a w)
  |> List.iter ~f:(fun (a, r) -> printf "a = %d us: %s\n" (a / 1000) (String.concat ~sep:" " (decode ~a (wire r))));
  [%expect {|
    a = 20 us: 01f0f110ff01 01f0f110ff01 01f0f110ff01 01f0f110ff01
    a = 25 us: 01f0f110ff01 01f0f110ff01 01f0f110ff01 01f0f110ff01
    a = 30 us: 01f0f110ff01 01f0f110ff01 01f0f110ff01 01f0f110ff01
    a = 25 us: 000000000000 111111111111 ffffffffffff f10f10f10f10
    |}]
;;

let%expect_test "Drive, read by sigrok" =
  in_temp (fun dir ->
    let r = run ~a:25_000 [ word; word; word; word ] in
    let lines = sigrok ~ns:1000 ~dir ((0, 400_000) :: r.levels) ~names:[ "line" ] ~decoder:"rc_encode:data=line" ~filter:"rc_encode=bits" "rc" in
    print_endline (String.concat ~sep:" " lines));
  [%expect {| 0 1 f 0 f 1 1 0 f f 0 1 Sync 0 1 f 0 f 1 1 0 f f 0 1 Sync 0 1 f 0 f 1 1 0 f f 0 1 Sync 0 1 f 0 f 1 1 0 f f 0 1 Sync |}]
;;

(* ---- Check ---- *)

(** A word as a wave; [scale] in percent. [bit_k] can change the four lengths of bit k. *)
let word_wave ?(scale = 100) ?(alter = fun _ l -> l) ?(sync = 124) w : wave =
  let t k = k * 25_000 * scale / 100 in
  List.concat (List.mapi (String.to_list w) ~f:(fun k c ->
      let l = List.concat_map (halves c) ~f:(function 0 -> [ 4; 12 ] | _ -> [ 12; 4 ]) in
      List.mapi (alter k l) ~f:(fun j n -> 1 - (j % 2), t n)))
  @ [ 1, t 4; 0, t sync ]
;;

let start : wave = [ 0, 4_000_000 ]
let frame ?scale w = List.concat (List.init 4 ~f:(fun _ -> word_wave ?scale w))
let rx_bits r = List.map r ~f:(fun x -> match x land 3 with 0 -> '0' | 3 -> '1' | 1 -> 'f' | _ -> '?') |> String.of_char_list

(* the time step is a tick of 200 ns here, so two phases of the 25 ns sampling are enough *)
let phases = [ 0; 13 ]

let%expect_test "Check: correct traffic" =
  let m = Fast.load ~host:monitor_host monitor in
  let runs = List.concat_map [ "fast", 80; "base", 100; "slow", 120 ] ~f:(fun (n, s) -> List.map phases ~f:(fun p -> n, s, p)) in
  Fast.pmap ~jobs:6 runs ~f:(fun (name, scale, phase) -> name, phase, check ~phase m (start @ frame ~scale word @ frame ~scale "10f0f0f11f00"))
  |> List.iter ~f:(fun (name, phase, r) ->
    printf "%s, phase %d: %d entries, %s\n" name phase (List.length r.log)
      (if String.equal (rx_bits r.rx) (String.concat (List.init 4 ~f:(fun _ -> word) @ List.init 4 ~f:(fun _ -> "10f0f0f11f00"))) then "2 frames right" else "WRONG BITS " ^ rx_bits r.rx));
  [%expect {|
    fast, phase 0: 0 entries, 2 frames right
    fast, phase 13: 0 entries, 2 frames right
    base, phase 0: 0 entries, 2 frames right
    base, phase 13: 0 entries, 2 frames right
    slow, phase 0: 0 entries, 2 frames right
    slow, phase 13: 0 entries, 2 frames right
    |}]
;;

let%expect_test "Check: the three faults of plans.txt, in the second word of a frame" =
  let m = Fast.load ~host:monitor_host monitor in
  let w = word_wave word in
  let one = length start + length w in
  let fault = faults ~phases m ~base:(start @ frame word) in
  let us = 1000 in
  (* bit 3 of the word is a 0; a bit lasts 800 us *)
  let long = word_wave word ~alter:(fun k l -> if k = 3 then 8 :: List.tl_exn l else l) in
  fault "1. a high pulse of 8a = 200 us (weaker: our tolerance)" ~within:400 ~faulty:(start @ w @ long @ w @ w) ~at:(one + (2400 * us) + (200 * us)) ~want:("UNEXPECTED", "first_high") ();
  let eleven = word_wave (String.prefix word 11) in
  fault "2. a word of 11 bits" ~within:1000 ~faulty:(start @ w @ eleven @ w @ w) ~at:(one + (8800 * us) + (100 * us) + (2480 * us)) ~want:("TIMEOUT", "sync_before_12_bits") ();
  fault "3. a sync bit 60a = 1500 us low (weaker: our tolerance)" ~within:400 ~faulty:(start @ w @ word_wave ~sync:60 word @ w @ w) ~at:(one + (9700 * us) + (1500 * us)) ~want:("UNEXPECTED", "sync_low") ();
  [%expect {|
    traffic without a fault: nothing logged
    fault: 1. a high pulse of 8a = 200 us (weaker: our tolerance)     caught at 2 of 2 phases: UNEXPECTED in first_high
    fault: 2. a word of 11 bits                                       caught at 2 of 2 phases: TIMEOUT in sync_before_12_bits
    fault: 3. a sync bit 60a = 1500 us low (weaker: our tolerance)    caught at 2 of 2 phases: UNEXPECTED in sync_low
    |}]
;;
