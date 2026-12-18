(* G2 (2026-12-11, branch limits): the RX group chosen per edge through the RX map
   (ENGINE.md, Actions, "RX group per edge"). Oracles from the buses: a QSPI 1-4-4 read
   (JEDEC JESD216 / Winbond W25Q "Fast Read Quad I/O", EBh) sends the command on IO0 alone,
   MSB first, and then quad bytes high nibble first with IO3 the nibble's MSB; RMII 1.2
   (section 5.3) sends dibits low pair first, RXD0 the dibit's low bit. A frame that mixes
   one-pin and four-pin shifts from the same base pin, and one that mixes two groups, can
   only be read with a group per edge. Planted bugs: mutation/mutate.py "G2:". *)
open! Base
open! Stdio
open Spex
open Layout
module H = Harness
module S = Spi_host

(* receive: a TX token paces each shift; [plan] lists the rx_pin of each shift and a push
   after every [per_byte] of them *)
let rx_spec ~op plan =
  let open Spec in
  let n = List.length plan in
  let name i = Printf.sprintf "s%d" i in
  { name = "map_rx"
  ; locs =
      List.mapi plan ~f:(fun i (pin, push) ->
        let next = if i = n - 1 then "s0" else name (i + 1) in
        if push
        then loc (name i) [ edge ~goto:next always (nop |> rx Rx_op.push) ]
        else
          loc
            (name i)
            [ edge ~goto:next (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load |> rx op ~pin) ])
  }
;;

(* the plan as shifts (pin, false) with a push (_, true) after each byte *)
let bytes_of_shifts groups = List.concat_map groups ~f:(fun (pin, k) -> List.init k ~f:(fun _ -> pin, false) @ [ 0, true ])

let receive ?(map = []) ?(group = 0) ~op ~plan values =
  let t = H.create () in
  H.load t (rx_spec ~op plan);
  H.set t.i.host.rx_group group;
  List.iter map ~f:(fun (r, w, base) ->
    let cur = H.get t.i.host.rx_map in
    let e = (Int.ceil_log2 w lsl 3) lor base in
    H.set t.i.host.rx_map (cur land lnot (31 lsl (5 * r)) lor (e lsl (5 * r))));
  let pins = ref 0 in
  t.device <- (fun ~out:_ ~oe:_ -> !pins);
  H.start t ();
  List.iter values ~f:(fun v ->
    pins := v;
    H.cycles t 6;
    H.pulse t t.i.host.tx_push 1;
    H.cycles t 20);
  H.cycles t 20;
  String.concat ~sep:" " (List.map (H.drain_rx t) ~f:(Printf.sprintf "%02x"))
;;

(* QSPI on pins 4..7 (IO0..IO3): the pins value for one IO0 bit, and for a nibble *)
let io0 b = (b land 1) lsl 4
let nib n = (n land 0xF) lsl 4
let qspi_frame cmd data =
  List.init 8 ~f:(fun i -> io0 (cmd lsr (7 - i))) @ List.concat_map data ~f:(fun b -> [ nib (b lsr 4); nib b ])

let%expect_test "QSPI 1-4-4: command on IO0 alone, then nibbles from the same base pin" =
  let data = [ 0x12; 0x34; 0x56; 0xA5; 0xFF; 0x00 ] in
  let frame = qspi_frame 0xEB data in
  let plan = bytes_of_shifts ([ 4, 8 ] @ List.map data ~f:(fun _ -> 0, 2)) in
  printf "oracle                  : eb %s\n" (String.concat ~sep:" " (List.map data ~f:(Printf.sprintf "%02x")));
  printf "map[0] = 4 pins from 4  : %s\n" (receive ~map:[ 0, 4, 4 ] ~op:Rx_op.shift_msb ~plan frame);
  (* R8 alone (one group per chip, keyed by its base pin 4): every shift of pin 4 takes
     four pins, so the command's IO0 bits are read as nibbles *)
  let plan4 = List.map plan ~f:(fun (_, push) -> 4, push) in
  printf "R8 group 4 from 4 only  : %s\n" (receive ~group:((2 lsl 3) lor 4) ~op:Rx_op.shift_msb ~plan:plan4 frame);
  (* the reset map: rx_pin 0 is pin 0 alone *)
  printf "reset map, rx_pin 0     : %s\n" (receive ~op:Rx_op.shift_msb ~plan frame);
  [%expect {|
    oracle                  : eb 12 34 56 a5 ff 00
    map[0] = 4 pins from 4  : eb 12 34 56 a5 ff 00
    R8 group 4 from 4 only  : 11 12 34 56 a5 ff 00
    reset map, rx_pin 0     : eb ac b0 c0 00 00 00
    |}]
;;

let%expect_test "two groups in one frame: an RMII dibit pair and a quad nibble" =
  (* bytes alternate: one as 4 dibits on pins 2-3 (RMII: low dibit first, LSB-first
     shifts), then one as 2 nibbles on pins 4-7, sent low nibble first so the same
     LSB-first shift assembles it; edges with rx_pin 1 take the dibit group, rx_pin 0 the
     nibble group *)
  let a = [ 0x9F; 0x3C ] and b = [ 0xA5; 0x01 ] in
  let dib x = List.init 4 ~f:(fun i -> ((x lsr (2 * i)) land 3) lsl 2) in
  let nibs x = [ nib x; nib (x lsr 4) ] in
  let frame = List.concat (List.map2_exn a b ~f:(fun x y -> dib x @ nibs y)) in
  let plan = bytes_of_shifts (List.concat_map a ~f:(fun _ -> [ 1, 4; 0, 2 ])) in
  printf "oracle                     : 9f a5 3c 01\n";
  printf "map[1] = 2 from 2, [0] = 4 from 4: %s\n" (receive ~map:[ 1, 2, 2; 0, 4, 4 ] ~op:Rx_op.shift_lsb ~plan frame);
  printf "map[1] only                : %s\n" (receive ~map:[ 1, 2, 2 ] ~op:Rx_op.shift_lsb ~plan frame);
  [%expect {|
    oracle                     : 9f a5 3c 01
    map[1] = 2 from 2, [0] = 4 from 4: 9f a5 3c 01
    map[1] only                : 9f 27 3c 0f
    |}]
;;

let%expect_test "RX_MAP over SPI: reset values, write and read back, masked to 5 bits" =
  let t = S.create () in
  let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x")) in
  let csr addr n = S.read t ~space:S.Space.csr ~addr n in
  printf "after reset: 0x30-0x37 %s, 0x38 %s\n" (hex (csr 0x30 8)) (hex (csr 0x38 1));
  S.write t ~space:S.Space.csr ~addr:0x30 [ 0x14; 0xFF; 0x0A; 0x03; 0x04; 0x05; 0x06; 0xE7 ];
  printf "after 14 ff 0a 03 04 05 06 e7: 0x30-0x37 %s, 0x38 %s; 0x2C-0x2D unchanged: %s\n" (hex (csr 0x30 8)) (hex (csr 0x38 1)) (hex (csr 0x2C 2));
  [%expect {|
    after reset: 0x30-0x37 00 01 02 03 04 05 06 07, 0x38 00
    after 14 ff 0a 03 04 05 06 e7: 0x30-0x37 14 1f 0a 03 04 05 06 07, 0x38 00; 0x2C-0x2D unchanged: 00 00
    |}]
;;
