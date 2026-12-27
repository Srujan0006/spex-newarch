(** Devices that answer from the data table (version 3; ENGINE.md, Data table): after [start] the host has nothing to do.

    Each spec comes with its [Spec.Host] record ([tbl] on, and the number of packet lanes it was spaced for). A table operation that waits
    on a pin or a flag also has a window on a clock that every table operation resets, so that the compiler can see the distance (rule 24). *)

open! Base
open Layout
open Spec

(** The window that keeps any two table operations far enough apart when each resets the window's clock, whatever they wait on:
    the largest distance, less 1 (the clock reads 0 one cycle after its reset), plus the age a pin change can give the clock. *)
let gap ?stores ~lanes () = table_start_distance ?stores ~lanes () - 1 + max_change_age

(** I2C target with its memory in the table: a 24C02 class EEPROM ([`Eeprom], 256 bytes, one address byte) or a sensor with 16-bit
    registers ([`Registers], register n at bytes 2n and 2n + 1, high byte first). The 7-bit address is the host's [match_addr]. SCL is never held.
    Writes go into the table; an EEPROM page does not roll over inside itself, and there is no write time: the next access is answered at once.
    Reads go on from byte to byte and wrap at the table's end. A read with no address before it goes on after the last byte. *)
let i2c_memory ?(lanes = 2) ~scl ~sda kind =
  let g = gap ~lanes () in
  let spaced e = after ~clk:1 g e in
  let on_stop = edge ~goto:"idle" (always |> rises sda |> pin_hi scl) (nop |> release sda) in
  let on_start = edge ~goto:"addr" (always |> falls sda |> pin_hi scl) (nop |> release sda |> cnt Cnt_op.load8) in
  let sample = nop |> rx ~pin:sda Rx_op.shift_msb in
  let receive name last = loc name [ on_stop; on_start; edge ~goto:name (always |> rises scl) (sample |> cnt Cnt_op.dec); last ] in
  let byte_end = always |> falls scl |> flag Flag.cnt_zero in
  let ack = nop |> set sda false in
  let next_byte = nop |> release sda |> cnt Cnt_op.load8 in
  let pointer =
    match kind with
    | `Eeprom -> [ receive "ptr" (edge ~goto:"ack_d" (spaced byte_end) (ack |> tbl_addr |> reset 1)) ]
    | `Registers ->
      (* the register number times 2: the acknowledge bit, a 0 that this device drives, is shifted in behind it *)
      [ receive "ptr" (edge ~goto:"ack_p" byte_end ack)
      ; loc "ack_p"
          [ edge ~goto:"ack_p" (always |> rises scl) sample
          ; edge ~goto:"data" (spaced (always |> falls scl)) (next_byte |> tbl_addr |> reset 1)
          ]
      ]
  in
  { name = (match kind with `Eeprom -> "i2c_eeprom" | `Registers -> "i2c_sensor")
  ; locs =
      [ loc "idle" ~entry:(nop |> release sda) ~accepting:true [ on_start ]
      ; receive "addr" (edge ~goto:"check" byte_end nop)
      ; loc "check"
          [ edge ~goto:"idle" (always |> not_flag Flag.addr_match) nop
          ; edge ~goto:"load" (always |> flag Flag.rx_bit0) ack
          ; edge ~goto:"ack_a" always ack
          ]
      ; loc "ack_a" [ edge ~goto:"ptr" (always |> falls scl) next_byte ]
      ]
      @ pointer
      @ [ receive "data" (edge ~goto:"ack_d" (spaced byte_end) (ack |> tbl_store |> reset 1))
        ; loc "ack_d" [ edge ~goto:"data" (always |> falls scl) next_byte ]
        ; (* read: the byte is loaded at the fall that ends the acknowledge, its first bit driven 7 cycles later *)
          loc "load" [ edge ~goto:"first" (spaced (always |> falls scl)) (nop |> tbl_load_rev |> reset 1) ]
        ; loc "first" [ edge ~goto:"send" always (nop |> send_bit sda |> tx Tx_op.shift |> cnt Cnt_op.load7) ]
        ; loc "send"
            [ edge ~goto:"master" byte_end (nop |> release sda)
            ; edge ~goto:"send" (always |> falls scl) (nop |> send_bit sda |> tx Tx_op.shift |> cnt Cnt_op.dec)
            ]
        ; loc "master"
            [ edge ~goto:"idle" (always |> rises scl |> pin_hi sda) nop; edge ~goto:"load" (always |> rises scl |> pin_lo sda) nop ]
        ]
  }
;;

let i2c_memory_host ?(lanes = 2) () = { Host.default with tbl = true; pkt_lanes = lanes }

(** SPI flash, mode 0: read (03h) and fast read (0Bh) with a 24-bit address of which the table keeps the low 11 bits, and every other command c
    answered from table byte c on: 9Fh is the ID (bytes 9F, A0, A1), 05h the status (from byte 05). So the first 256 bytes of the table
    are the answers to commands, and flash data lives from 100h on. Spaced for no packet lane by default: a read's first bit is due half an SCK
    period after the last address bit. A clock that is too fast is a violation (UNEXPECTED or AMBIGUOUS: the engine halts), never a
    wrong byte. *)
let spi_flash ?(lanes = 0) ~cs ~sck ~mosi ~miso () =
  (* no operation here resets the clock on a pin change but [tbl_home]. Every location could be the start location; without a store in the spec
     a [start] needs a load's distance *)
  let g = table_start_distance ~stores:false ~lanes () - 1 in
  let spaced e = after ~clk:2 g e in
  let desel = edge ~goto:"idle" (always |> rises cs) (nop |> release miso) in
  (* SCK is watched everywhere: a change that no edge takes is a violation. An edge that ends a wait also looks at SCK's level, because
     a change in the very cycle in which another edge fires would be lost *)
  let loc name edges = loc name ~watch:(1 lsl sck) (desel :: edges) in
  let sample name =
    [ edge ~goto:name (always |> rises sck |> not_flag Flag.cnt_zero) (nop |> rx ~pin:mosi Rx_op.shift_msb |> cnt Cnt_op.dec)
    ; edge ~goto:name (always |> falls sck) nop
    ]
  in
  let byte_in = always |> flag Flag.cnt_zero |> pin_hi sck in
  let take g = edge ~goto:"data" (spaced g) (nop |> tbl_load_rev |> cnt Cnt_op.load8 |> reset 2) in
  let address name ~next =
    loc name (edge ~goto:next (spaced byte_in) (nop |> tbl_addr |> cnt Cnt_op.load8 |> reset 2) :: sample name)
  in
  { name = "spi_flash"
  ; locs =
      [ Spec.loc "idle" ~entry:(nop |> release miso) ~accepting:true
          [ edge ~goto:"cmd" (always |> falls cs |> spaced) (nop |> tbl_home |> cnt Cnt_op.load8 |> reset 2) ]
      ; (* the command is looked up at once; if it is a read, the address replaces the pointer *)
        loc "cmd"
          (edge ~goto:"dec" (byte_in |> after ~clk:2 (g + max_change_age)) (nop |> tbl_addr |> cnt Cnt_op.load8 |> reset 2) :: sample "cmd")
      ; loc "dec"
          [ edge ~goto:"r1" (always |> flag Flag.match_a) nop; edge ~goto:"f1" (always |> flag Flag.match_b) nop; take (always |> pin_hi sck) ]
      ; address "r1" ~next:"r2"
      ; address "r2" ~next:"r3"
      ; address "r3" ~next:"first"
      ; loc "first" [ take (always |> pin_hi sck) ]
      ; address "f1" ~next:"f2"
      ; address "f2" ~next:"f3"
      ; address "f3" ~next:"skip"
      ; (* fast read: 8 dummy clocks *)
        loc "skip" (take byte_in :: sample "skip")
      ; (* the first bit is driven at the fall after the last bit in. MISO must have been stable for 3 cycles when SCK rises *)
        loc "data"
          [ take (always |> flag Flag.cnt_zero |> pin_lo sck)
          ; edge ~goto:"data" (always |> falls sck |> not_flag Flag.cnt_zero) (nop |> send_bit miso |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0)
          ; edge ~goto:"data" (always |> rises sck |> after 3) nop
          ]
      ]
  }
;;

let spi_flash_host ?(lanes = 0) () =
  { Host.default with tbl = true; pkt_lanes = lanes; match8 = true; match_a = 0x03; match_b = 0x0B }
;;

(** 1-Wire temperature sensor (DS18B20 class), standard speed, one open-drain line [pin], [u] cycles per microsecond: reset and presence, SKIP ROM (CCh),
    READ SCRATCHPAD (BEh). The table holds the 9 scratchpad bytes, the last one their CRC-8, and then FFh. Any other command: silent
    until the next reset. *)
let onewire_sensor ?(lanes = 2) ~pin ~u () =
  let us n = (n * u) - 1 in
  let reset_edge = edge ~goto:"low" (always |> pin_lo pin |> after (us 400)) nop in
  let rx_byte p ~next =
    [ loc p [ edge ~goto:next (always |> flag Flag.cnt_zero) nop; edge ~goto:(p ^ "s") (always |> falls pin) (nop |> reset 0) ]
    ; loc (p ^ "s") [ edge ~goto:(p ^ "u") (always |> after (us 30)) (nop |> rx ~pin Rx_op.shift_lsb |> cnt Cnt_op.dec) ]
    ; loc (p ^ "u") [ edge ~goto:p (always |> pin_hi pin) nop; reset_edge ]
    ]
  in
  { name = "onewire_sensor"
  ; locs =
      [ loc "idle" ~entry:(nop |> release pin) ~accepting:true [ edge ~goto:"low" (always |> falls pin) (nop |> reset 0) ]
      ; loc "low" [ edge ~goto:"pres_w" (always |> rises pin |> after (us 400)) (nop |> reset 0); edge ~goto:"idle" (always |> rises pin) nop ]
      ; loc "pres_w" [ edge ~goto:"pres" (always |> after (us 30)) (nop |> set pin false |> reset 0) ]
      ; loc "pres" [ edge ~goto:"pres_up" (always |> after (us 120)) (nop |> release pin |> cnt Cnt_op.load8) ]
      ; loc "pres_up" [ edge ~goto:"rom" (always |> pin_hi pin) nop ]
      ]
      @ rx_byte "rom" ~next:"rom_is"
      @ [ loc "rom_is" [ edge ~goto:"fn" (always |> flag Flag.match_a) (nop |> cnt Cnt_op.load8); edge ~goto:"idle" always nop ] ]
      @ rx_byte "fn" ~next:"fn_is"
      @ [ loc "fn_is"
            [ edge ~goto:"tx" (always |> flag Flag.match_b |> after ~clk:1 (gap ~stores:false ~lanes ())) (nop |> tbl_home |> reset 1); edge ~goto:"idle" (always |> not_flag Flag.match_b) nop ]
        ; loc "tx"
            [ edge ~goto:"tx" (always |> flag Flag.cnt_zero |> after ~clk:1 (gap ~stores:false ~lanes ())) (nop |> tbl_load |> cnt Cnt_op.load8 |> reset 1)
            ; edge ~goto:"tx0" (always |> falls pin |> not_flag Flag.tx_bit) (nop |> set pin false |> reset 0)
            ; edge ~goto:"tx1" (always |> falls pin) (nop |> reset 0)
            ]
        ; loc "tx0" [ edge ~goto:"tx1" (always |> after (us 30)) (nop |> release pin) ]
        ; loc "tx1" [ edge ~goto:"tx" (always |> pin_hi pin) (nop |> tx Tx_op.shift |> cnt Cnt_op.dec); reset_edge ]
        ]
  }
;;

let onewire_sensor_host ?(lanes = 2) () =
  { Host.default with tbl = true; pkt_lanes = lanes; match8 = true; match_a = 0xCC; match_b = 0xBE }
;;
