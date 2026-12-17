(** Specs approved for fetch-ahead (CSR 0x2D CONFIG2 bit 1).

    Fetch-ahead shortens an entry from 5 cycles to 1, and some correct specs rely on the 5:
    with it on, the LPC host reads wrong data, the 10BASE-T transmitter sends no valid frame
    and PPM channels come out short, all without a violation. So it is allowed only for specs
    that were run with it on against their protocol's device.

    An entry is the CRC-32 of the spec's compiled records, the same number as in its image
    header. It names one exact spec: pins and timing included, because the JTAG host works at
    half period 3 and fails at 2. test/test_fetch_ahead_ok.ml runs every entry and fails if
    this list and what passed there differ. To add a spec, add a case there, run it, and copy
    the CRC it prints. *)
open! Base

(** CRC-32 as zlib's crc32: reflected, poly 0xEDB88320, init and final XOR all ones. *)
let crc32 bytes =
  List.fold bytes ~init:0xFFFF_FFFF ~f:(fun c b ->
    let c = ref (c lxor b) in
    for _ = 1 to 8 do
      c := if !c land 1 = 1 then (!c lsr 1) lxor 0xEDB8_8320 else !c lsr 1
    done;
    !c)
  lxor 0xFFFF_FFFF
;;

let tested : (int * string) list =
  [ 0xf74c2333, "uart_tx, pin 0, 6 cycles per bit"
  ; 0xa268b271, "uart_tx, pin 0, 16 cycles per bit"
  ; 0xfd28f118, "uart_rx, pin 0, 8 cycles per bit"
  ; 0xb22fcd2b, "uart_rx, pin 0, 16 cycles per bit"
  ; 0xe6da1843, "i2c_controller_write, SCL 0, SDA 1, quarter bit 5"
  ; 0x862fd26b, "i2c_controller_write, SCL 0, SDA 1, quarter bit 25"
  ; 0xf7db5cfe, "i2c_controller_read, SCL 0, SDA 1, quarter bit 5"
  ; 0x4aff99ce, "i2c_controller_read, SCL 0, SDA 1, quarter bit 25"
  ; 0x01c5118c, "spi_controller, test_spi_i2c.ml pins, half period 6"
  ; 0x9b70069c, "spi_controller, test_spi_i2c.ml pins, half period 8"
  ; 0x398782d6, "jtag_host, test_jtag.ml pins, half period 3"
  ; 0xc99fd2db, "jtag_host, test_jtag.ml pins, half period 4"
  ; 0xbf1c9e6d, "jtag_host, test_jtag.ml pins, half period 8"
  ; 0x137ec639, "swd_host, SWCLK 0, SWDIO 1, half period 3"
  ; 0xf9111e61, "swd_host, SWCLK 0, SWDIO 1, half period 4"
  ; 0x1139f46e, "swd_host, SWCLK 0, SWDIO 1, half period 8"
  ; 0xfbd08637, "can_tx, test_can.ml pins, 20 cycles per bit"
  ; 0xa4975aa5, "can_rx, test_can.ml pins, 20 cycles per bit"
  ]
;;

let is_tested crc = List.exists tested ~f:(fun (c, _) -> c = crc)
