(* R7 (2026-12-08): the byte CRC / checksum unit (ENGINE.md, Byte CRC / checksum unit).
   Oracles from the standards, not from the RTL: the CRC catalogue's check values over
   the ASCII bytes "123456789" (CRC-8/SMBUS 0xF4: poly 0x07, init 0, no reflection, no
   final XOR; CRC-16/MODBUS 0x4B37: poly 0x8005 reflected, init 0xFFFF), and the DHT22
   datasheet's example frame 02 8C 01 5F EE (65.2 %RH, 35.1 C; the checksum is the low
   byte of the sum of the four data bytes). A frame with its check bytes appended leaves
   CRC-8 / Modbus at 0 (Modbus sends the low byte first); DHT22's last byte equals the sum
   of the ones before. Two paths: src 1 (engine TX loads, the host's bytes) and src 0
   (engine RX pushes; the bytes captured from the pins as one 8-pin group, R8). Planted
   bugs: mutation/mutate.py "R7:" mutants. *)
open! Base
open! Stdio
open Spex
open Layout
module H = Harness

let ascii s = List.map (String.to_list s) ~f:Char.to_int

(* src 1: load each byte; after the marked last one (tx_last, read after the load), check flag 14 three cycles later;
   from "good" an init edge (rx_op none, rx_pin bit 2) starts the next frame fresh *)
let tx_spec =
  let open Spec in
  { name = "crc_tx"
  ; locs =
      [ loc "l" [ edge ~goto:"t" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load) ]
      ; loc "t" [ edge ~goto:"chk" (always |> last_byte) nop; edge ~goto:"l" always nop ]
      ; loc
          "chk"
          [ edge ~goto:"good" (always |> after 3 |> flag Flag.crc_good) nop
          ; edge ~goto:"bad" (always |> after 3) nop
          ]
      ; loc "good" ~accepting:true [ edge ~goto:"l" (always |> after 3) (crc_init nop) ]
      ; loc "bad" ~accepting:true []
      ]
  }
;;

(* src 0: a TX token paces each byte; the byte is the 8 pins, shifted in as one group *)
let rx_spec =
  let open Spec in
  { name = "crc_rx"
  ; locs =
      [ loc
          "w"
          [ edge
              ~goto:"p"
              (always |> not_flag Flag.tx_empty)
              (nop |> tx Tx_op.load |> rx Rx_op.shift_msb ~pin:0)
          ]
      ; loc
          "p"
          [ edge ~goto:"chk" (always |> last_byte) (nop |> rx Rx_op.push)
          ; edge ~goto:"w" always (nop |> rx Rx_op.push)
          ]
      ; loc
          "chk"
          [ edge ~goto:"good" (always |> after 3 |> flag Flag.crc_good) nop
          ; edge ~goto:"bad" (always |> after 3) nop
          ]
      ; loc "good" ~accepting:true []
      ; loc "bad" ~accepting:true []
      ]
  }
;;

let loc_name spec (t : H.t) = (List.nth_exn spec.Spec.locs t.model.cur_loc).name

let via_tx ~mode frames =
  let t = H.create () in
  H.load t tx_spec;
  H.set t.i.host.crc_cfg (4 lor mode);
  H.start t ();
  let results =
    List.map frames ~f:(fun bytes ->
      H.push_frame t bytes;
      H.run_until t (fun () -> List.mem [ "good"; "bad" ] (loc_name tx_spec t) ~equal:String.equal);
      let r = Printf.sprintf "%s crc %04x" (loc_name tx_spec t) (H.get t.o.status.crc) in
      (* back to "l" (good's init edge) before the next frame *)
      H.run_until t (fun () -> String.equal (loc_name tx_spec t) "l" || String.equal (loc_name tx_spec t) "bad");
      r)
  in
  String.concat ~sep:"; " results
;;

let via_rx ~mode bytes =
  let t = H.create () in
  H.load t rx_spec;
  H.set t.i.host.crc_cfg mode;
  H.set t.i.host.rx_group ((3 lsl 3) lor 0);
  let pins = ref 0xFF in
  t.device <- (fun ~out:_ ~oe:_ -> !pins);
  H.start t ();
  List.iteri bytes ~f:(fun k b ->
    pins := b;
    H.cycles t 6;
    H.set t.i.host.tx_data 0;
    H.set t.i.host.tx_mark (Bool.to_int (k = List.length bytes - 1));
    H.pulse t t.i.host.tx_push 1;
    H.set t.i.host.tx_mark 0;
    H.cycles t 30);
  H.run_until t (fun () -> List.mem [ "good"; "bad" ] (loc_name rx_spec t) ~equal:String.equal);
  let got = String.concat ~sep:" " (List.map (H.drain_rx t) ~f:(Printf.sprintf "%02x")) in
  Printf.sprintf "%s crc %04x, RX bytes %s" (loc_name rx_spec t) (H.get t.o.status.crc) got
;;

let%expect_test "byte CRC unit: catalogue check values and DHT22, from TX loads" =
  let digits = ascii "123456789" in
  let bad = ascii "123456788" in
  printf "CRC-8/SMBUS  123456789      : %s\n" (via_tx ~mode:1 [ digits ]);
  printf "CRC-8/SMBUS  123456789 F4   : %s\n" (via_tx ~mode:1 [ digits @ [ 0xF4 ] ]);
  printf "CRC-8/SMBUS  123456788 F4   : %s\n" (via_tx ~mode:1 [ bad @ [ 0xF4 ] ]);
  printf "CRC-16/MODBUS 123456789     : %s\n" (via_tx ~mode:2 [ digits ]);
  printf "CRC-16/MODBUS 123456789 37 4B: %s\n" (via_tx ~mode:2 [ digits @ [ 0x37; 0x4B ] ]);
  printf "CRC-16/MODBUS 123456789 4B 37: %s\n" (via_tx ~mode:2 [ digits @ [ 0x4B; 0x37 ] ]);
  printf "DHT22 02 8C 01 5F EE        : %s\n" (via_tx ~mode:3 [ [ 0x02; 0x8C; 0x01; 0x5F; 0xEE ] ]);
  printf "DHT22 02 8C 01 5F EF        : %s\n" (via_tx ~mode:3 [ [ 0x02; 0x8C; 0x01; 0x5F; 0xEF ] ]);
  printf
    "DHT22 two frames, init between: %s\n"
    (via_tx ~mode:3 [ [ 0x02; 0x8C; 0x01; 0x5F; 0xEE ]; [ 0x01; 0x02; 0x03; 0x04; 0x0A ] ]);
  [%expect {|
    CRC-8/SMBUS  123456789      : bad crc 00f4
    CRC-8/SMBUS  123456789 F4   : good crc 0000
    CRC-8/SMBUS  123456788 F4   : bad crc 0015
    CRC-16/MODBUS 123456789     : bad crc 4b37
    CRC-16/MODBUS 123456789 37 4B: good crc 0000
    CRC-16/MODBUS 123456789 4B 37: bad crc 2121
    DHT22 02 8C 01 5F EE        : good crc 00dc
    DHT22 02 8C 01 5F EF        : bad crc 00dd
    DHT22 two frames, init between: good crc 00dc; good crc 0014
    |}]
;;

let%expect_test "byte CRC unit from RX pushes, bytes captured as an 8-pin group" =
  let digits = ascii "123456789" in
  printf "CRC-8/SMBUS  : %s\n" (via_rx ~mode:1 (digits @ [ 0xF4 ]));
  printf "CRC-16/MODBUS: %s\n" (via_rx ~mode:2 (digits @ [ 0x37; 0x4B ]));
  printf "DHT22 bad    : %s\n" (via_rx ~mode:3 [ 0x02; 0x8C; 0x01; 0x5F; 0xEF ]);
  [%expect {|
    CRC-8/SMBUS  : good crc 0000, RX bytes 31 32 33 34 35 36 37 38 39 f4
    CRC-16/MODBUS: good crc 0000, RX bytes 31 32 33 34 35 36 37 38 39 37 4b
    DHT22 bad    : bad crc 00dd, RX bytes 02 8c 01 5f ef
    |}]
;;
