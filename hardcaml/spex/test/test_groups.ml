(* R8 (2026-12-08): multi-pin shift and drive (ENGINE.md, Actions; Batch 2 plan). Oracles
   from the buses: QSPI quad data puts a byte's high nibble first, IO3 the nibble's MSB
   (Winbond W25Q / JEDEC JESD216 quad output); RMII receives dibits low pair first, RXD0
   the dibit's low bit (RMII 1.2, section 5.3). The engine reads a group's pin base + i as
   bit i; MSB-first shifts put the group at the bottom of rx_sr, LSB-first at the top. Quad
   TX: send_bit with width 4 drives pins p..p+3 with tx_sr[3:0] and the TX shift moves 4;
   the host swaps a byte's nibbles so the high one goes first. Planted bugs:
   mutation/mutate.py "R8:" mutants. *)
open! Base
open! Stdio
open Spex
open Layout
module H = Harness

(* receive: a TX token paces each group; [k] shifts per byte, then a push *)
let rx_spec ?(push = Spec.rx Rx_op.push) ~k ~op ~pin () =
  let open Spec in
  let shift i =
    loc
      (Printf.sprintf "s%d" i)
      [ edge
          ~goto:(if i = k - 1 then "p" else Printf.sprintf "s%d" (i + 1))
          (always |> not_flag Flag.tx_empty)
          (nop |> tx Tx_op.load |> rx op ~pin)
      ]
  in
  { name = "group_rx"
  ; locs = List.init k ~f:shift @ [ loc "p" [ edge ~goto:"s0" always (nop |> push) ] ]
  }
;;

let receive ?push ~k ~op ~pin ~group groups =
  let t = H.create () in
  H.load t (rx_spec ?push ~k ~op ~pin ());
  H.set t.i.host.rx_group group;
  let pins = ref 0 in
  t.device <- (fun ~out:_ ~oe:_ -> !pins);
  H.start t ();
  List.iter groups ~f:(fun v ->
    pins := v;
    H.cycles t 6;
    H.pulse t t.i.host.tx_push 1;
    H.cycles t 20);
  H.cycles t 20;
  String.concat ~sep:" " (List.map (H.drain_rx t) ~f:(Printf.sprintf "%02x"))
;;

let%expect_test "QSPI quad read (pins 0-3) and RMII dibits (pins 2-3)" =
  let bytes = [ 0x9F; 0x3C; 0xA5; 0x01 ] in
  (* QSPI: high nibble first, on IO3..IO0 = pins 3..0 *)
  let nibbles = List.concat_map bytes ~f:(fun b -> [ b lsr 4; b land 0xF ]) in
  printf "QSPI, group base 0 width 4 : %s\n"
    (receive ~k:2 ~op:Rx_op.shift_msb ~pin:0 ~group:((2 lsl 3) lor 0) nibbles);
  (* RMII: dibits low first, RXD1 RXD0 = pins 3 2 *)
  let dibits =
    List.concat_map bytes ~f:(fun b -> List.init 4 ~f:(fun i -> ((b lsr (2 * i)) land 3) lsl 2))
  in
  printf "RMII, group base 2 width 2 : %s\n"
    (receive ~k:4 ~op:Rx_op.shift_lsb ~pin:2 ~group:((1 lsl 3) lor 2) dibits);
  (* the same RMII pins with no group: one pin per shift, so the bytes are not the data *)
  printf "RMII pins, no group        : %s\n"
    (receive ~k:4 ~op:Rx_op.shift_lsb ~pin:2 ~group:0 dibits);
  [%expect {|
    QSPI, group base 0 width 4 : 9f 3c a5 01
    RMII, group base 2 width 2 : 9f 3c a5 01
    RMII pins, no group        : 70 67 36 13
    |}]
;;

(* quad TX on pins 4-7, a clock on pin 0 set with each nibble (the device takes the nibble
   at each clock change) *)
let tx_spec =
  let open Spec in
  { name = "quad_tx"
  ; locs =
      [ loc
          "l"
          ~entry:(nop |> set 0 false)
          [ edge ~goto:"h" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load) ]
      ; loc
          "h"
          [ edge ~goto:"lo" (always |> after 3) (nop |> set 0 true |> send_bit 4 |> tx Tx_op.shift |> tx_width 4) ]
      ; loc "lo" [ edge ~goto:"l" (always |> after 3) (nop |> set 0 false |> send_bit 4 |> tx_width 4) ]
      ]
  }
;;

let%expect_test "quad TX on pins 4-7" =
  let bytes = [ 0x9F; 0x3C; 0xA5; 0x01 ] in
  let t = H.create () in
  H.load t tx_spec;
  let got = ref [] in
  let last_clk = ref 1 in
  t.device
  <- (fun ~out ~oe ->
       let v = out land oe lor (lnot oe land 0xFF) in
       (* a clock change while the engine drives pins 4-7 *)
       if v land 1 <> !last_clk && (oe lsr 4) land 0xF = 0xF then got := (v lsr 4) :: !got;
       last_clk := v land 1;
       v);
  H.start t ();
  H.cycles t 10;
  (* the host swaps nibbles: the low nibble goes out first *)
  H.push_tx t (List.map bytes ~f:(fun b -> ((b land 0xF) lsl 4) lor (b lsr 4)));
  H.cycles t 300;
  let nib = List.rev !got in
  let rec pairs = function a :: b :: r -> ((a lsl 4) lor b) :: pairs r | _ -> [] in
  printf "nibbles %s; bytes %s\n"
    (String.concat ~sep:" " (List.map nib ~f:(Printf.sprintf "%x")))
    (String.concat ~sep:" " (List.map (pairs nib) ~f:(Printf.sprintf "%02x")));
  [%expect {| nibbles 9 f 3 c a 5 0 1; bytes 9f 3c a5 01 |}]
;;

(* R2 with R8: rx_n counts bits, so a partial push after one group shift aligns the group
   as if zeros completed the byte: an MSB-first nibble n gives n << 4, an LSB-first dibit
   d gives d (the dibit's bits are the byte's first two, bits 0 and 1). *)
let%expect_test "partial push after group shifts" =
  printf "nibble, MSB first, partial : %s\n"
    (receive ~push:Spec.rx_push_partial ~k:1 ~op:Rx_op.shift_msb ~pin:0
       ~group:((2 lsl 3) lor 0) [ 0xA; 0x3; 0xF ]);
  printf "dibit, LSB first, partial  : %s\n"
    (receive ~push:Spec.rx_push_partial ~k:1 ~op:Rx_op.shift_lsb ~pin:2
       ~group:((1 lsl 3) lor 2) [ 3 lsl 2; 1 lsl 2; 2 lsl 2 ]);
  [%expect {|
    nibble, MSB first, partial : a0 30 f0
    dibit, LSB first, partial  : 03 01 02
    |}]
;;
