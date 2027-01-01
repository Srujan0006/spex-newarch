(** t55xx, pick 4 of the draw (plans.txt): a reader writes a block of an ATA5577C tag in the fixed bit length protocol. Source: the Microchip data sheet's
    pages 21 to 24. The field is on (1) or off in a gap (0); a bit is the time between two gaps, in field clocks TC of 8 us. A standard write is the start
    gap and 38 bits: opcode 10, lock, 32 data, 3 address, each followed by a gap. The tag below is written from that, not from the specs. All of it is
    simulation; the tag's own answer is not covered. *)

open! Base
open! Stdio
open Spex
open Spec
open Layout
open Dkit

let field = 0
let tc = 8000

(* ---- Drive ---- *)

type times =
  { sgap : int
  ; wgap : int
  ; d0 : int
  ; d1 : int
  }

let typical = { sgap = 15; wgap = 10; d0 = 24; d1 = 56 }
let fast = { sgap = 9; wgap = 9; d0 = 17; d1 = 49 }
let slow = { sgap = 49; wgap = 19; d0 = 31; d1 = 63 }

(** The host pushes the 38 bits in 5 bytes, highest bit first; the last byte is marked and has 6 bits. *)
let reader_host = { Host.default with cnt_a = 6; cnt_b = 8 }

let reader { sgap; wgap; d0; d1 } =
  let at k = always |> after ((k * tc / cycle) - 1) in
  let on = nop |> set field true |> reset 0 and off = nop |> set field false |> reset 0 in
  let next = off |> tx Tx_op.shift |> cnt Cnt_op.dec in
  { name = "t55xx_reader"
  ; locs =
      [ loc "idle" ~accepting:true ~entry:(nop |> set field true) [ edge ~goto:"start_gap" (always |> not_flag Flag.tx_empty) (off |> tx Tx_op.load_rev) ]
      ; loc "start_gap" [ edge ~goto:"size" (at sgap) on ]
      ; loc "size" [ edge ~goto:"bit" (always |> last_byte) (nop |> cnt Cnt_op.load_a); edge ~goto:"bit" always (nop |> cnt Cnt_op.load_b) ]
      ; loc "bit" [ edge ~goto:"gap" (at d1 |> flag Flag.tx_bit) next; edge ~goto:"gap" (at d0 |> not_flag Flag.tx_bit) next ]
      ; loc "gap" [ edge ~goto:"byte_end" (always |> flag Flag.cnt_zero) nop; edge ~goto:"bit" (at wgap) on ]
      ; loc "byte_end" [ edge ~goto:"exit" (at wgap |> last_byte) on; edge ~goto:"size" (at wgap |> not_flag Flag.tx_empty) (on |> tx Tx_op.load_rev) ]
      ; loc "exit" [ edge ~goto:"idle" (at 70) nop ]
      ]
  }
;;

(* ---- Check ---- *)

(** The 38 bits go to the host in 5 bytes, highest bit first, the last one filled with zeros. Register 0 counts the bytes, [cnt] the bits of a byte. *)
let monitor_host = reader_host

let monitor =
  let z = nop |> reset 0 in
  let within a b g = g |> between (a * tc) (b * tc) in
  let loc = loc ~watch:(bit field) ~policy:Policy.recover in
  let max_tc n = 0, most (n * tc) in
  let gap name act =
    let rise = always |> rises field |> within 8 20 in
    loc name ~inv:(max_tc 20) [ edge ~goto:"byte_done" (rise |> flag Flag.cnt_zero) act; edge ~goto:"bit" rise act ]
  in
  let shift = rx ~pin:field Rx_op.shift_msb in
  let quiet = always |> pin_hi field |> after (most (64 * tc) + 1) in
  { name = "t55xx_monitor"
  ; locs =
      [ Spec.loc "lost" ~entry:z [ edge ~goto:"lost" (always |> changes field) z; edge ~goto:"clear" quiet nop ]
      ; compute "clear" [ Op.mov (Reg 0) (Const 0) ] ~goto:"idle"
      ; loc "idle" ~accepting:true [ edge ~goto:"start_gap" (always |> falls field) z ]
      ; loc "start_gap" ~inv:(max_tc 50) [ edge ~goto:"bit" (always |> rises field |> within 8 50) (z |> cnt Cnt_op.load_b) ]
      ; (* a fall ends the bit; none in 64 TC: the command stops before its 38 bits *)
        loc "bit" ~inv:(max_tc 64)
          [ edge ~goto:"gap_after_0" (always |> falls field |> within 16 32) (z |> shift |> cnt Cnt_op.dec)
          ; edge ~goto:"gap_after_1" (always |> falls field |> within 48 64) (z |> cnt Cnt_op.dec)
          ]
      ; gap "gap_after_0" z
      ; gap "gap_after_1" (z |> shift)
      ; loc "byte_done" [ edge ~goto:"count" always (nop |> rx_push_partial) ]
      ; compute "count" Op.[ add (Reg 0) (R 0) (Const 1); cmp (R 0) (Const 5) ] ~cond:Zero ~goto:"end" ~otherwise:"is_last"
      ; compute "is_last" Op.[ cmp (R 0) (Const 4) ] ~cond:Zero ~goto:"six_more" ~otherwise:"eight_more"
      ; loc "six_more" [ edge ~goto:"bit" always (nop |> cnt Cnt_op.load_a) ]
      ; loc "eight_more" [ edge ~goto:"bit" always (nop |> cnt Cnt_op.load_b) ]
      ; loc "end" [ edge ~goto:"clear" quiet nop ]
      ]
  }
;;

(* ---- the tag ---- *)

(** What a tag takes from the levels, as (level, ns) pairs: the bits of each command, or what was wrong. A bit is judged by its time between two gaps. *)
let tag levels =
  let inside a b ns = ns >= a * tc && ns <= b * tc in
  let rec command acc = function
    | (1, ns) :: rest when ns > 64 * tc || List.is_empty rest -> String.of_char_list (List.rev acc) :: idle rest
    | (1, ns) :: (0, g) :: rest ->
      if not (inside 8 20 g)
      then [ Printf.sprintf "write gap of %d ns after %d bits" g (List.length acc + 1) ]
      else if inside 16 32 ns
      then command ('0' :: acc) rest
      else if inside 48 64 ns
      then command ('1' :: acc) rest
      else [ Printf.sprintf "bit %d of %d ns" (List.length acc) ns ]
    | _ -> [ "cut off" ]
  and idle = function
    | (0, g) :: rest -> if inside 8 50 g then command [] rest else [ Printf.sprintf "start gap of %d ns" g ]
    | (1, _) :: rest -> idle rest
    | _ -> []
  in
  idle levels
;;

let show bits =
  if String.length bits <> 38
  then bits
  else (
    let n a len = Int.of_string ("0b" ^ String.sub bits ~pos:a ~len) in
    Printf.sprintf "opcode %s lock %d data %08X address %d" (String.prefix bits 2) (n 2 1) (n 3 32) (n 35 3))
;;

let command ~lock ~data ~address = Printf.sprintf "10%d" lock ^ String.init 32 ~f:(fun k -> if (data lsr (31 - k)) land 1 = 1 then '1' else '0') ^ String.init 3 ~f:(fun k -> if (address lsr (2 - k)) land 1 = 1 then '1' else '0')
let bytes bits = List.init 5 ~f:(fun k -> List.fold (List.init 8 ~f:Fn.id) ~init:0 ~f:(fun a j -> (a * 2) + if (8 * k) + j < 38 && Char.equal bits.[(8 * k) + j] '1' then 1 else 0))
let c1 = command ~lock:0 ~data:0x00148040 ~address:0
let c2 = command ~lock:1 ~data:0xFF8A53C6 ~address:5

let run ?(commands = [ c1; c2 ]) times =
  let tx = List.concat_map commands ~f:(fun c -> List.mapi (bytes c) ~f:(fun k b -> b, k = 4)) in
  (* the board keeps the field on until the spec starts *)
  drive (Fast.load ~host:reader_host (reader times)) ~device:H.pullups ~tx ~cycles:(List.length commands * 38 * ((if times.wgap > 50 then 40 else 0) + 80) * tc / cycle)
;;

let settings = [ "fast", fast; "typical", typical; "slow", slow ]

let%expect_test "Drive: two standard writes" =
  Fast.pmap settings ~f:(fun (name, t) -> name, (run t).levels)
  |> List.iter ~f:(fun (name, l) -> printf "%s: %s\n" name (String.concat ~sep:"; " (List.map ~f:show (tag (List.map l ~f:(fun (p, n) -> p land 1, n * cycle))))));
  [%expect {|
    fast: opcode 10 lock 0 data 00148040 address 0; opcode 10 lock 1 data FF8A53C6 address 5
    typical: opcode 10 lock 0 data 00148040 address 0; opcode 10 lock 1 data FF8A53C6 address 5
    slow: opcode 10 lock 0 data 00148040 address 0; opcode 10 lock 1 data FF8A53C6 address 5
    |}]
;;

let%expect_test "the tag notices wrong readers" =
  Fast.pmap [ "write gap 7 TC", { typical with wgap = 7 }; "a 0 of 33 TC", { typical with d0 = 33 }; "a 1 of 47 TC", { typical with d1 = 47 }; "start gap 51 TC", { typical with sgap = 51 } ]
    ~f:(fun (name, t) -> name, (run ~commands:[ c1 ] t).levels)
  |> List.iter ~f:(fun (name, l) -> printf "%s: %s\n" name (String.concat ~sep:"; " (List.map ~f:show (tag (List.map l ~f:(fun (p, n) -> p land 1, n * cycle))))));
  [%expect {|
    write gap 7 TC: write gap of 56000 ns after 1 bits
    a 0 of 33 TC: bit 1 of 264000 ns
    a 1 of 47 TC: bit 0 of 376000 ns
    start gap 51 TC: start gap of 408000 ns
    |}]
;;

(* sigrok's decoder calls every stretch a gap that is longer than its option w_gap, whatever the level, so it needs gaps longer than the longest bit and than the pause that ends a command. The
    data sheet allows at most 20 TC, so no setting reads correct traffic. With gaps of 76 TC, which are wrong, it can show whether it sees the same bits. *)
let%expect_test "Drive, read by sigrok" =
  in_temp (fun dir ->
    let read name t options =
      let levels = ((1, 100_000) :: (run t).levels) @ [ 0, 40_000; 1, 4000 ] in
      name, sigrok ~ns:1000 ~dir levels ~names:[ "field" ] ~decoder:("t55xx:data=field:w_zero_min=15:w_zero_max=33:w_one_min=47:w_one_max=65:em4100_decode=off" ^ options) ~filter:"t55xx=opcode:lock:data:address" name
    in
    Fast.pmap
      [ "fast, gap option 7", fast, ":start_gap=7:w_gap=7"; "typical, gap option 7", typical, ":start_gap=7:w_gap=7"; "slow, gap option 7", slow, ":start_gap=7:w_gap=7"
      ; "typical, default gap options", typical, ""; "gaps of 76 TC (not allowed), gap option 75", { typical with wgap = 76; sgap = 76 }, ":start_gap=75:w_gap=75" ]
      ~f:(fun (name, t, o) -> read name t o)
    |> List.iter ~f:(fun (name, l) -> printf "%s: %s\n" name (if List.is_empty l then "no command" else String.concat ~sep:" | " l)));
  [%expect {|
    fast, gap option 7: no command
    typical, gap option 7: no command
    slow, gap option 7: no command
    typical, default gap options: no command
    gaps of 76 TC (not allowed), gap option 75: Opcode: 10 | Lock: 0 | Data: 148040 | Addr: 0
    |}]
;;

(* ---- Check ---- *)

(** A command as a wave. [bit_tc] and [gap_tc] can change bit k or the gap after it. *)
let wave ?(t = typical) ?(bit_tc = fun _ n -> n) ?(gap_tc = fun _ n -> n) bits : wave =
  (0, t.sgap * tc)
  :: List.concat (List.mapi (String.to_list bits) ~f:(fun k c -> [ 1, bit_tc k (if Char.equal c '1' then t.d1 else t.d0) * tc; 0, gap_tc k t.wgap * tc ]))
  @ [ 1, 80 * tc ]
;;

let start : wave = [ 1, 80 * tc ]
let phases = [ 0; 13 ]

let%expect_test "Check: correct traffic" =
  let m = Fast.load ~host:monitor_host monitor in
  List.iter settings ~f:(fun (name, t) -> silent ~phases name m (start @ wave ~t c1 @ wave ~t c2) ~rx:(bytes c1 @ bytes c2));
  [%expect {|
    silent: fast (2 phases)
    silent: typical (2 phases)
    silent: slow (2 phases)
    |}]
;;

let%expect_test "Check: the three faults of plans.txt" =
  let m = Fast.load ~host:monitor_host monitor in
  let fault = faults ~phases m ~base:(start @ wave c2) in
  let upto k w = length start + List.sum (module Int) (List.take w ((2 * k) + 1)) ~f:snd in
  let w = wave c2 ~bit_tc:(fun k n -> if k = 12 then 40 else n) in
  fault "1. a bit of 40 TC" ~faulty:(start @ w) ~at:(upto 12 w + (40 * tc)) ~want:("UNEXPECTED", "bit") ();
  let w = wave (String.prefix c2 37) in
  fault "2. a command of 37 bits" ~faulty:(start @ w) ~at:(upto 37 w + (64 * tc)) ~want:("TIMEOUT", "bit") ();
  let w = wave c2 ~gap_tc:(fun k n -> if k = 20 then 4 else n) in
  fault "3. a write gap of 4 TC" ~faulty:(start @ w) ~at:(upto 21 w)
    ~want:("UNEXPECTED", if Char.equal c2.[20] '1' then "gap_after_1" else "gap_after_0") ();
  [%expect {|
    traffic without a fault: nothing logged
    fault: 1. a bit of 40 TC                                          caught at 2 of 2 phases: UNEXPECTED in bit
    fault: 2. a command of 37 bits                                    caught at 2 of 2 phases: TIMEOUT in bit
    fault: 3. a write gap of 4 TC                                     caught at 2 of 2 phases: UNEXPECTED in gap_after_1
    |}]
;;
