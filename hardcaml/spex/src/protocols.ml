(** Example SPEX specs: the "firmware" for UART, SPI and I2C.

    Timing is in engine cycles. Every edge that ends a timed interval resets clock 0,
    so [at (n - 1)] means "n cycles after the previous edge". Location entry takes 5
    cycles, so any interval that crosses into a new location must be >= 6 cycles. *)

open! Base
open Layout
open Spec

(** UART transmitter, 8N1, LSB first. Bytes come from the TX FIFO. [n] = cycles per
    bit. With [jitter] > 0 each bit edge may move inside [n - jitter, n + jitter]:
    Drive role takes the earliest point, Stress role picks the point by [stress]. *)
let uart_tx ?(jitter = 0) ?(stress = Stress.asap) ~pin ~n () =
  let bit_end g = g |> window (n - 1 - jitter) (n - 1 + jitter) in
  { name = "uart_tx"
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set pin true)
          [ edge
              ~goto:"data"
              (always |> not_flag Flag.tx_empty)
              (nop |> set pin false |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0)
          ]
      ; loc
          "data"
          [ edge
              ~stress
              ~goto:"stop"
              (always |> bit_end |> flag Flag.cnt_zero)
              (nop |> set pin true |> reset 0)
          ; edge
              ~stress
              ~goto:"data"
              (always |> bit_end)
              (nop |> send_bit pin |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0)
          ]
      ; loc
          "stop"
          ~accepting:true
          [ edge
              ~stress
              ~goto:"data"
              (always |> bit_end |> not_flag Flag.tx_empty)
              (nop |> set pin false |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0)
          ; edge ~stress ~goto:"idle" (always |> bit_end) nop
          ]
      ]
  }
;;

(** UART receiver, 8N1. The same spec is a receiver in Drive role and a line monitor
    in Check role: a glitch inside the start bit is UNEXPECTED, a low stop bit
    (framing error) is a TIMEOUT. Set the recover location to "idle" (index 0). *)
let uart_rx ~pin ~n =
  let half = (n / 2) - 1 in
  { name = "uart_rx"
  ; locs =
      [ loc "idle" ~policy:Policy.recover [ edge ~goto:"start" (always |> falls pin) (nop |> reset 0) ]
      ; loc
          "start"
          ~inv:(0, half)
          ~watch:(bit pin)
          ~policy:Policy.recover
          [ edge
              ~goto:"data"
              (always |> pin_lo pin |> at half)
              (nop |> reset 0 |> cnt Cnt_op.load8)
          ]
      ; loc
          "data"
          ~inv:(0, n - 1)
          ~policy:Policy.recover
          [ edge
              ~goto:"idle"
              (always |> at (n - 1) |> flag Flag.cnt_zero |> pin_hi pin)
              (nop |> rx Rx_op.push)
          ; edge
              ~goto:"data"
              (always |> at (n - 1) |> not_flag Flag.cnt_zero)
              (nop |> rx ~pin Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0)
          ]
      ]
  }
;;

(** SPI controller, mode 0 (CPOL 0, CPHA 0), MSB first. Each TX FIFO byte is one
    transfer; the byte read on MISO goes to the RX FIFO. CS stays low while the TX
    FIFO has more bytes. [hp] = cycles per SCK half period. *)
let spi_controller ~cs ~sck ~mosi ~miso ~hp =
  { name = "spi_ctrl_mode0"
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set cs true |> set sck false |> set mosi false)
          [ edge
              ~goto:"setup"
              (always |> not_flag Flag.tx_empty)
              (nop |> set cs false |> tx Tx_op.load_rev |> cnt Cnt_op.load8 |> reset 0)
          ]
      ; loc
          "setup"
          [ edge
              ~goto:"lo"
              (always |> at (hp - 1))
              (nop |> send_bit mosi |> tx Tx_op.shift |> reset 0)
          ]
      ; loc
          "lo"
          [ edge
              ~goto:"hi"
              (always |> at (hp - 1))
              (nop |> set sck true |> rx ~pin:miso Rx_op.shift_msb |> cnt Cnt_op.dec |> reset 0)
          ]
      ; loc
          "hi"
          [ edge
              ~goto:"done"
              (always |> at (hp - 1) |> flag Flag.cnt_zero)
              (nop |> set sck false |> rx Rx_op.push |> reset 0)
          ; edge
              ~goto:"lo"
              (always |> at (hp - 1))
              (nop |> set sck false |> send_bit mosi |> tx Tx_op.shift |> reset 0)
          ]
      ; loc
          "done"
          ~accepting:true
          [ edge
              ~goto:"setup"
              (always |> at (hp - 1) |> not_flag Flag.tx_empty)
              (nop |> tx Tx_op.load_rev |> cnt Cnt_op.load8 |> reset 0)
          ; edge ~goto:"idle" (always |> at (hp - 1)) nop
          ]
      ]
  }
;;

(** Below 3 the guards see SCK as it was before the last edge ([test_spi_i2c.ml], hp sweep). *)
let spi_controller_min_hp = 3

(** SPI controller, any mode ([cpol], [cpha] in 0/1), MSB first; the FIFO, CS and [hp]
    conventions of [spi_controller]. The eight bits of a byte are self-loops of one location
    [xfer], so the 5-cycle entry is paid per byte, not per SCK edge. The guards read SCK
    back: [spi_sck idle] is the level of [cpol], [active] the other one.
    CPHA 1: each leading edge puts the next bit on MOSI, each trailing edge samples MISO;
    the byte is pushed half a period after the eighth sample. The exit is judged with SCK
    idle: with SCK active and cnt = 0 it would send a ninth pulse.
    CPHA 0: the first bit goes out in [bit0], each leading edge samples, each trailing edge
    puts the next bit out; the byte is pushed with the eighth trailing edge.
    Like [spi_controller] it does not detect a stuck SCK: one of the two bit edges stays true.
    [Measured: test_spi_i2c.ml] every half period inside a byte is exactly [hp] from 3 up; MISO
    may change up to [hp] - 3 cycles after the SCK edge that makes the device drive it. *)
let spi_controller_mode ~cpol ~cpha ~cs ~sck ~mosi ~miso ~hp =
  if hp < spi_controller_min_hp
  then raise_s [%message "spi_controller_mode: hp below the smallest that works" (hp : int)];
  let idle_level = cpol = 1 in
  let sck_idle g = if cpol = 0 then pin_lo sck g else pin_hi sck g in
  let sck_active g = if cpol = 0 then pin_hi sck g else pin_lo sck g in
  let half g = g |> after (hp - 1) in
  let lead a = a |> set sck (not idle_level) in
  let trail a = a |> set sck idle_level in
  let next_bit a = a |> send_bit mosi |> tx Tx_op.shift in
  let sample a = a |> rx ~pin:miso Rx_op.shift_msb |> cnt Cnt_op.dec in
  let next_byte a = a |> tx Tx_op.load_rev |> cnt Cnt_op.load8 in
  let first = if cpha = 0 then "bit0" else "xfer" in
  let xfer =
    if cpha = 1
    then
      [ edge ~goto:"next" (always |> half |> sck_idle |> flag Flag.cnt_zero) (nop |> rx Rx_op.push)
      ; edge ~goto:"xfer" (always |> half |> sck_idle) (nop |> lead |> next_bit |> reset 0)
      ; edge ~goto:"xfer" (always |> half |> sck_active) (nop |> trail |> sample |> reset 0)
      ]
    else
      [ edge
          ~goto:"next"
          (always |> half |> sck_active |> flag Flag.cnt_zero)
          (nop |> trail |> rx Rx_op.push |> reset 0)
      ; edge ~goto:"xfer" (always |> half |> sck_active) (nop |> trail |> next_bit |> reset 0)
      ; edge ~goto:"xfer" (always |> half |> sck_idle) (nop |> lead |> sample |> reset 0)
      ]
  in
  { name = Printf.sprintf "spi_ctrl_m%d" ((2 * cpol) + cpha)
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set cs true |> set sck idle_level |> set mosi false)
          [ edge ~goto:first (always |> not_flag Flag.tx_empty) (nop |> set cs false |> next_byte |> reset 0) ]
      ; loc "xfer" xfer
      ; loc
          "next"
          ~accepting:true
          [ edge ~goto:first (always |> not_flag Flag.tx_empty) (nop |> next_byte)
          ; edge ~goto:"idle" (always |> half) nop
          ]
      ]
      @ (if cpha = 0
         then [ loc "bit0" [ edge ~goto:"xfer" always (nop |> next_bit |> reset 0) ] ]
         else [])
  }
;;

(** I2C controller, write transactions. SCL and SDA must be open-drain. The first TX
    FIFO byte is the address byte (addr << 1 | 0), the rest are data; the bus is
    released with STOP when the FIFO is empty. Supports clock stretching. A NACK is
    a TIMEOUT in "ack_hi"; set the recover location to "nack", which sends STOP.
    [q] = cycles per quarter SCL period. *)
let i2c_controller_write ~scl ~sda ~q =
  let half = (2 * q) - 1 in
  { name = "i2c_ctrl_write"
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set scl true |> set sda true)
          [ edge
              ~goto:"start"
              (always |> not_flag Flag.tx_empty |> pin_hi scl |> pin_hi sda)
              (nop |> set sda false |> tx Tx_op.load_rev |> cnt Cnt_op.load8 |> reset 0)
          ]
      ; loc "start" [ edge ~goto:"b_lo" (always |> at half) (nop |> set scl false |> reset 0) ]
      ; loc
          "b_lo"
          [ edge
              ~goto:"b_lo2"
              (always |> at (q - 1))
              (nop |> send_bit sda |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0)
          ]
      ; loc "b_lo2" [ edge ~goto:"b_hi" (always |> at (q - 1)) (nop |> set scl true |> reset 0) ]
      ; loc
          "b_hi"
          ~watch:(bit sda)
          [ edge
              ~goto:"ack_lo"
              (always |> after half |> pin_hi scl |> flag Flag.cnt_zero)
              (nop |> set scl false |> reset 0)
          ; edge
              ~goto:"b_lo"
              (always |> after half |> pin_hi scl)
              (nop |> set scl false |> reset 0)
          ]
      ; loc "ack_lo" [ edge ~goto:"ack_lo2" (always |> at (q - 1)) (nop |> set sda true |> reset 0) ]
      ; loc "ack_lo2" [ edge ~goto:"ack_hi" (always |> at (q - 1)) (nop |> set scl true |> reset 0) ]
      ; loc
          "ack_hi"
          ~inv:(0, half + 16)
          ~policy:Policy.recover
          [ edge
              ~goto:"b_lo"
              (always |> after half |> pin_hi scl |> pin_lo sda |> not_flag Flag.tx_empty)
              (nop |> set scl false |> tx Tx_op.load_rev |> cnt Cnt_op.load8 |> reset 0)
          ; edge
              ~goto:"stop_lo"
              (always |> after half |> pin_hi scl |> pin_lo sda)
              (nop |> set scl false |> reset 0)
          ]
      ; loc "stop_lo" [ edge ~goto:"stop_lo2" (always |> at (q - 1)) (nop |> set sda false |> reset 0) ]
      ; loc "stop_lo2" [ edge ~goto:"stop_hi" (always |> at (q - 1)) (nop |> set scl true |> reset 0) ]
      ; loc
          "stop_hi"
          [ edge
              ~goto:"stop_done"
              (always |> after half |> pin_hi scl)
              (nop |> set sda true |> reset 0)
          ]
      ; loc "stop_done" ~accepting:true [ edge ~goto:"idle" (always |> at half) nop ]
      ; loc
          "nack"
          ~entry:(nop |> set scl false |> reset 0)
          [ edge ~goto:"stop_lo" (always |> at (q - 1)) (nop |> reset 0) ]
      ]
  }
;;

(** CAN 2.0A transmitter on bit lane 0. The lane sends SOF..data from the TX FIFO
    ([frame_bits] = 19 + 8 DLC, packed MSB first by the host), stuffs, appends CRC-15
    and checks every bit it sends (readback: lost arbitration or bit error stop it). The
    engine waits for an idle bus, then handles CRC delimiter, ACK slot and end of frame.
    Host setup: lane 0 TX, NRZ, [div] = [n], stuffing 1/5, CRC-15 (0x4599 << 17,
    width 15), readback, [data_pin] = [pin]; pin [pin] open-drain with source "lane 0
    AND engine", so the engine can pull the bus low too. [lane] (default 0) picks the
    lane; on lane 1 the pin source is "lane 1 AND engine".

    Locations: [idle] (bus idle 11 bits and a frame in the TX FIFO), [arm] (CRC armed
    during the frame), [frame], [ack] (ACK slot sampled in its middle), [eof] (ACK
    delimiter, 7 EOF bits, 3 intermission), [noack], [lost] (arbitration lost or bit
    error; the host reads the lane status). *)
let can_tx ?lane:(l = 0) ~pin ~n () =
  { name = "can_tx"
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set pin true)
          ~accepting:true
          [ edge ~goto:"idle" (always |> falls pin) (nop |> reset 0)
          ; edge
              ~goto:"arm"
              (always |> after ((11 * n) - 1) |> not_flag Flag.tx_empty)
              (nop |> lane (Lane_cmd.go l))
          ]
      ; loc "arm" [ edge ~goto:"frame" always (nop |> lane (Lane_cmd.crc l)) ]
      ; loc
          "frame"
          [ edge ~goto:"lost" (always |> flag (Flag.lane_error l)) nop
          ; edge ~goto:"ack" (always |> flag (Flag.lane_done l)) (nop |> reset 0)
          ]
      ; (* the lane is done at the start of the CRC delimiter; the ACK slot is the bit
           after it, sampled in its middle *)
        loc
          "ack"
          [ edge ~goto:"eof" (always |> pin_lo pin |> at (n + (n / 2))) (nop |> reset 0)
          ; edge ~goto:"noack" (always |> at (n + (n / 2))) (nop |> reset 0)
          ]
      ; loc "eof" [ edge ~goto:"idle" (always |> at ((n / 2) + (11 * n) - 1)) (nop |> reset 0) ]
      ; loc "noack" []
      ; loc "lost" []
      ]
  }
;;

(** CAN 2.0A receiver on bit lane 1, which ACKs good frames. The lane is armed on an idle
    bus, hard-syncs on SOF, destuffs, collects SOF..data into the RX FIFO (MSB first;
    [frame_bits] = 19 + 8 DLC, written by the host, which knows the DLC) and checks
    CRC-15. After a good CRC the engine drives the ACK slot dominant (pin source
    "engine", open-drain). Host setup as [can_tx] with lane 1, RX, no readback. *)
let can_rx ~pin ~n =
  { name = "can_rx"
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set pin true)
          ~accepting:true
          [ edge ~goto:"arm" always (nop |> lane (Lane_cmd.go 1)) ]
      ; loc "arm" [ edge ~goto:"frame" always (nop |> lane (Lane_cmd.crc 1)) ]
      ; loc
          "frame"
          [ edge ~goto:"idle" (always |> flag (Flag.lane_error 1)) nop
          ; edge ~goto:"check" (always |> flag (Flag.lane_done 1)) (nop |> reset 0)
          ]
      ; loc
          "check"
          [ edge ~goto:"wait_ack" (always |> flag (Flag.lane_crc_ok 1)) nop
          ; edge ~goto:"crc_error" always nop
          ]
      ; (* the lane is done when it samples the last CRC (or stuff) bit, 2 cycles after
           its middle on the pad (synchroniser); clock 0 is 2 cycles later. The ACK slot
           starts n / 2 + n after that middle (after the CRC delimiter): drive it from
           clock n + n / 2 - 5 (needs n >= 16 to leave room for two FETCHes). *)
        loc
          "wait_ack"
          [ edge ~goto:"acking" (always |> at (n + (n / 2) - 5)) (nop |> set pin false |> reset 0) ]
      ; loc "acking" [ edge ~goto:"eof" (always |> at (n - 1)) (nop |> set pin true |> reset 0) ]
      ; loc
          "eof"
          [ edge ~goto:"idle" (always |> at ((8 * n) - 1)) (nop |> lane (Lane_cmd.end_ 1)) ]
      ; loc "crc_error" []
      ]
  }
;;

(** CAN 2.0A to UART bridge, CAN -> UART, on the chip alone. Lane 1 receives CAN frames
    on [can_pin] with its length field (frame length from DLC) and header skip, so only
    the data bytes (DLC 0..8; 9..15 count as 8) arrive, MSB first, aligned; with the
    host's rx_to_tx bit they go into the TX FIFO. A frame is forwarded only after its
    CRC checked: the engine ACKs it, then sends its bytes as UART 8N1 on [uart_pin]
    ([baud] cycles per bit). A frame with a bad CRC or a lane error (stuff error, or a
    remote frame with DLC > 0: the lane expects data that never comes) is dropped: its
    bytes are popped from the TX FIFO without touching a pin, then location [bad] logs a
    TIMEOUT and recovers (recover_loc = "idle", index 0). Frames that arrive while the
    bridge is forwarding are missed (it waits for 11 recessive bits before re-arming).

    Host setup ([n] cycles per CAN bit, >= 16): lane 1 RX as [can_rx] plus skip 19,
    len_en, len_pos 18, len_max 8, frame_bits 83; CONFIG rx_to_tx; [can_pin] open-drain,
    pin source "engine" on both pins; compile with [~rx_lanes:[ 1 ]]. *)
let can_uart_bridge ~can_pin ~uart_pin ~n ~baud =
  let bit_end g = g |> at (baud - 1) in
  { name = "can_uart_bridge"
  ; locs =
      [ (* bus idle: 11 recessive bits, then arm the lane for the next SOF *)
        loc
          "idle"
          ~entry:(nop |> set can_pin true |> set uart_pin true)
          ~accepting:true
          [ edge ~goto:"idle" (always |> falls can_pin) (nop |> reset 0)
          ; edge ~goto:"arm" (always |> after ((11 * n) - 1)) (nop |> lane (Lane_cmd.go 1))
          ]
      ; loc "arm" [ edge ~goto:"frame" always (nop |> lane (Lane_cmd.crc 1)) ]
      ; loc
          "frame"
          [ edge ~goto:"drop" (always |> flag (Flag.lane_error 1)) nop
          ; edge ~goto:"check" (always |> flag (Flag.lane_done 1)) (nop |> reset 0)
          ]
      ; loc
          "check"
          [ edge ~goto:"wait_ack" (always |> flag (Flag.lane_crc_ok 1)) nop
          ; edge ~goto:"drop" always (nop |> lane (Lane_cmd.end_ 1))
          ]
      ; (* as can_rx: drive the ACK slot dominant *)
        loc
          "wait_ack"
          [ edge ~goto:"acking" (always |> at (n + (n / 2) - 5)) (nop |> set can_pin false |> reset 0) ]
      ; loc "acking" [ edge ~goto:"eof" (always |> at (n - 1)) (nop |> set can_pin true |> reset 0) ]
      ; loc
          "eof"
          [ edge ~goto:"send" (always |> at ((8 * n) - 1)) (nop |> lane (Lane_cmd.end_ 1) |> reset 0) ]
      ; (* UART 8N1 from the TX FIFO until it is empty, as uart_tx *)
        loc
          "send"
          [ edge ~goto:"idle" (always |> flag Flag.tx_empty) (nop |> reset 0)
          ; edge
              ~goto:"data"
              always
              (nop |> set uart_pin false |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0)
          ]
      ; loc
          "data"
          [ edge ~goto:"stop" (always |> bit_end |> flag Flag.cnt_zero) (nop |> set uart_pin true |> reset 0)
          ; edge
              ~goto:"data"
              (always |> bit_end)
              (nop |> send_bit uart_pin |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0)
          ]
      ; loc
          "stop"
          [ edge
              ~goto:"data"
              (always |> bit_end |> not_flag Flag.tx_empty)
              (nop |> set uart_pin false |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0)
          ; edge ~goto:"idle" (always |> bit_end) (nop |> reset 0)
          ]
      ; (* a bad frame: its bytes leave the TX FIFO without reaching a pin *)
        loc
          "drop"
          [ edge ~goto:"bad" (always |> flag Flag.tx_empty) (nop |> reset 0)
          ; edge ~goto:"drop" always (nop |> tx Tx_op.load)
          ]
      ; loc "bad" ~inv:(0, 1) ~policy:Policy.recover []
      ]
  }
;;

(* SPI target: cycles from a MISO change to the controller's sampling edge (as the
   engine sees it), set by [Test_spi_target]'s sweep *)
let spi_target_setup = 3

(** SPI target, any mode ([cpol], [cpha] in 0/1), MSB first. Follows the controller's
    SCK edges: each byte received on MOSI goes to the RX FIFO, and each byte sent on
    MISO comes from the TX FIFO (0xFF when it is empty). MISO is released while CS is
    high. Inside a byte every SCK edge is a self-loop (no entry cost); around the byte
    boundary the spec passes through location [last], at most one location entry per SCK
    half period (before 2026-11-14 two entries fell into one half period). Top speed at
    40 MHz: 5.00 MHz CPHA 0, 4.00 MHz CPHA 1 (was 2.22 / 2.50) [Measured:
    test_spi_target.ml] with SCK in step with the engine's clock; 4.00 MHz in every mode
    with an unrelated clock [Measured: same file, 2026-12-24]. Overspeed is a violation (UNEXPECTED or AMBIGUOUS), never silent
    corruption: the test checks every faster half period down to 2 cycles.
    **Rule: the controller's sampling SCK edge (leading for CPHA 0, trailing for CPHA 1)
    must arrive at least [setup] = 3 engine cycles after MISO changes.** Each MISO change
    resets clock 1 and the sampling edge's guard is [after ~clk:1 setup], judged when the
    edge arrived (ENGINE.md: windows use the change's age). 3 is the largest value that
    keeps the top speed (4 gives 4.00 / 3.33 MHz). An edge that comes earlier matches no
    edge of the watched location and is UNEXPECTED (the engine halts). Every location but
    [idle] watches SCK. With an uneven SCK duty cycle the phase from the MISO-changing
    edge to the sampling edge must be at least 4 engine cycles; shorter is a violation
    in every mode [Measured: test_spi_target.ml, uneven duty sweep, 2026-11-14].
    A partial byte when CS rises is dropped. *)
let spi_target ?(setup = spi_target_setup) ~cpol ~cpha ~cs ~sck ~mosi ~miso () =
  let lead g = if cpol = 0 then rises sck g else falls sck g in
  let trail g = if cpol = 0 then falls sck g else rises sck g in
  let sck_idle g = if cpol = 0 then pin_lo sck g else pin_hi sck g in
  let deselect = edge ~goto:"idle" (always |> rises cs) (nop |> release miso) in
  let sample g = g |> rx ~pin:mosi Rx_op.shift_msb in
  let shift_out g = g |> send_bit miso |> tx Tx_op.shift |> reset 1 in
  let in_time g = g |> after ~clk:1 setup in
  let name = Printf.sprintf "spi_target_mode%d" ((2 * cpol) + cpha) in
  (* The byte boundary (review F3, 2026-11-14): an edge cannot load tx_sr and send its
     first bit (send_bit sends the old tx_sr[0]), and a self-loop byte boundary needs
     more than the 4 edges a location has, so the boundary passes through [last]; the
     next byte is loaded early (CPHA 0: with the last bit's send, which still sends the
     old byte's bit 0; CPHA 1: with the eighth sample) so that no SCK half period holds
     more than one location entry. *)
  if cpha = 0
  then
    (* CPHA 0: data out before the first leading edge, sample on leading edges,
       change on trailing edges. cnt counts samples from 7: the seventh trailing edge
       sees 0 *)
    { name
    ; locs =
        [ loc
            "idle"
            ~entry:(nop |> release miso)
            [ edge ~goto:"first" (always |> falls cs) (nop |> tx Tx_op.load_rev |> cnt Cnt_op.load7) ]
        ; loc
            "first"
            ~watch:(bit sck)
            [ deselect; edge ~goto:"xfer" (always |> sck_idle) (nop |> shift_out) ]
        ; loc
            "xfer"
            ~watch:(bit sck)
            [ deselect
            ; edge ~goto:"xfer" (always |> lead |> in_time) (nop |> sample |> cnt Cnt_op.dec)
            ; edge
                ~goto:"last"
                (always |> trail |> flag Flag.cnt_zero)
                (nop |> send_bit miso |> tx Tx_op.load_rev |> reset 1)
            ; edge ~goto:"xfer" (always |> trail) (nop |> shift_out)
            ]
        ; loc
            "last"
            ~watch:(bit sck)
            [ deselect
            ; edge ~goto:"last" (always |> lead |> in_time) (nop |> sample)
            ; edge ~goto:"xfer" (always |> trail) (nop |> shift_out |> rx Rx_op.push |> cnt Cnt_op.load7)
            ]
        ]
    }
  else
    (* CPHA 1: change on leading edges, sample on trailing edges. The counter starts
       at 7 so that the eighth sample is the one that sees cnt = 0. The byte is pushed
       with the next byte's first leading edge, or when CS rises after it *)
    { name
    ; locs =
        [ loc
            "idle"
            ~entry:(nop |> release miso)
            [ edge ~goto:"xfer" (always |> falls cs) (nop |> tx Tx_op.load_rev |> cnt Cnt_op.load7) ]
        ; loc
            "xfer"
            ~watch:(bit sck)
            [ deselect
            ; edge ~goto:"xfer" (always |> lead) (nop |> shift_out)
            ; edge
                ~goto:"last"
                (always |> trail |> in_time |> flag Flag.cnt_zero)
                (nop |> sample |> tx Tx_op.load_rev)
            ; edge ~goto:"xfer" (always |> trail |> in_time) (nop |> sample |> cnt Cnt_op.dec)
            ]
        ; loc
            "last"
            ~watch:(bit sck)
            [ edge ~goto:"idle" (always |> rises cs) (nop |> release miso |> rx Rx_op.push)
            ; edge ~goto:"xfer" (always |> lead) (nop |> shift_out |> rx Rx_op.push |> cnt Cnt_op.load7)
            ]
        ]
    }
;;

(** I2C target at the 7-bit address in the host's [match_addr] CSR. SCL and SDA
    must be open-drain. Write transactions: ACKs its address and every byte, and
    pushes each data byte into the RX FIFO. Read transactions: sends TX FIFO bytes until
    the controller NACKs, stretching the clock while the TX FIFO is empty (below). Another address is ignored until
    the next START. A STOP or START in the middle of a byte is a clean recovery: the
    partial byte is dropped and the spec goes back to idle (STOP) or to the address
    byte (repeated START).
    **Clock stretching** (review F4, 2026-11-14): when a write byte arrives and the RX
    FIFO is full, or a read byte is due and the TX FIFO is empty, the target holds SCL
    low from the falling edge that ends the byte (write) or the ACK (read) until the
    host pops a byte (write) or pushes one (read); it then pushes and drives the ACK
    (write) or loads and drives the first data bit (read), and releases SCL [su]
    cycles later, the data setup time (UM10204 tSU;DAT: 250 ns standard mode, 100 ns
    fast mode [Memory]; the default 12 cycles is 300 ns at 40 MHz; [su] must exceed the
    5-cycle location entry, as the window is exact). With room or data
    the timing is as before and SCL is never touched. *)
let i2c_target ?(su = 12) ~scl ~sda () =
  let start = always |> falls sda |> pin_hi scl in
  let stop = always |> rises sda |> pin_hi scl in
  let on_stop = edge ~goto:"idle" stop (nop |> release sda) in
  let on_start = edge ~goto:"addr" start (nop |> release sda |> cnt Cnt_op.load8) in
  let sample = nop |> rx ~pin:sda Rx_op.shift_msb |> cnt Cnt_op.dec in
  (* read: the next byte is loaded while SCL is still high if TX has one; else the
     falling edge is held (stretch) until it has *)
  let rd_next =
    [ on_stop
    ; edge ~goto:"rd_go" (always |> pin_hi scl |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load_rev)
    ; edge ~goto:"rd_wait" (always |> falls scl) (nop |> set scl false)
    ]
  in
  { name = "i2c_target"
  ; locs =
      [ loc "idle" ~entry:(nop |> release sda) [ on_start ]
      ; loc
          "addr"
          [ on_stop
          ; on_start
          ; edge ~goto:"addr" (always |> rises scl) sample
          ; edge ~goto:"a_ack" (always |> falls scl |> flag Flag.cnt_zero) nop
          ]
      ; loc
          "a_ack"
          [ edge ~goto:"idle" (always |> not_flag Flag.addr_match) nop
          ; edge ~goto:"rd_next" (always |> flag Flag.rx_bit0) (nop |> set sda false)
          ; edge ~goto:"a_ack2" always (nop |> set sda false)
          ]
      ; loc
          "a_ack2"
          [ on_stop; edge ~goto:"data" (always |> falls scl) (nop |> release sda |> cnt Cnt_op.load8) ]
      ; loc
          "data"
          [ on_stop
          ; on_start
          ; edge ~goto:"data" (always |> rises scl) sample
          ; edge ~goto:"d_ack" (always |> falls scl |> flag Flag.cnt_zero) nop
          ]
      ; loc
          "d_ack"
          [ edge ~goto:"d_wait" (always |> flag Flag.rx_full) (nop |> set scl false)
          ; edge ~goto:"d_ack2" always (nop |> set sda false |> rx Rx_op.push)
          ]
      ; (* write stretch: SCL held low until the RX FIFO has room *)
        loc
          "d_wait"
          [ edge ~goto:"d_rel" (always |> not_flag Flag.rx_full) (nop |> set sda false |> rx Rx_op.push |> reset 0) ]
      ; loc "d_rel" [ edge ~goto:"d_ack2" (always |> at su) (nop |> release scl) ]
      ; loc
          "d_ack2"
          [ edge ~goto:"data" (always |> falls scl) (nop |> release sda |> cnt Cnt_op.load8) ]
      ; loc "rd_next" rd_next
      ; loc
          "rd_go"
          [ on_stop
          ; edge
              ~goto:"rd"
              (always |> falls scl)
              (nop |> send_bit sda |> tx Tx_op.shift |> cnt Cnt_op.load7)
          ]
      ; (* read stretch: SCL held low until the TX FIFO has a byte; load it, drive its
           first bit, release SCL after the setup time *)
        loc "rd_wait" [ edge ~goto:"rd_send" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load_rev) ]
      ; loc
          "rd_send"
          [ edge ~goto:"rd_rel" always (nop |> send_bit sda |> tx Tx_op.shift |> cnt Cnt_op.load7 |> reset 0) ]
      ; loc "rd_rel" [ edge ~goto:"rd" (always |> at su) (nop |> release scl) ]
      ; loc
          "rd"
          [ on_stop
          ; edge ~goto:"rd_ack" (always |> falls scl |> flag Flag.cnt_zero) (nop |> release sda)
          ; edge
              ~goto:"rd"
              (always |> falls scl)
              (nop |> send_bit sda |> tx Tx_op.shift |> cnt Cnt_op.dec)
          ]
      ; loc
          "rd_ack"
          [ on_stop
          ; edge ~goto:"rd_end" (always |> rises scl |> pin_hi sda) nop
          ; edge ~goto:"rd_next" (always |> rises scl |> pin_lo sda) nop
          ]
      ; loc "rd_end" [ on_stop; on_start ]
      ]
  }
;;

(** I2C controller, read transactions. SCL and SDA must be open-drain. The first TX
    FIFO byte is the address byte (addr << 1 | 1); each further TX FIFO byte asks for
    one more byte to be read (its value is ignored). Each byte read goes to the RX
    FIFO; the controller ACKs every byte but the last, NACKs the last and sends STOP.
    A NACK of the address is a TIMEOUT in "ack_hi"; set the recover location to
    "nack". Supports clock stretching. [q] = cycles per quarter SCL period. *)
let i2c_controller_read ~scl ~sda ~q =
  let half = (2 * q) - 1 in
  let w = i2c_controller_write ~scl ~sda ~q in
  let keep = [ "idle"; "start"; "b_lo"; "b_lo2"; "b_hi"; "ack_lo"; "ack_lo2" ] in
  let from_write =
    List.filter w.locs ~f:(fun l -> List.mem keep l.name ~equal:String.equal)
  in
  let stop_locs =
    List.filter w.locs ~f:(fun l ->
      List.mem [ "stop_lo"; "stop_lo2"; "stop_hi"; "stop_done"; "nack" ] l.name ~equal:String.equal)
  in
  { name = "i2c_ctrl_read"
  ; locs =
      from_write
      @ [ loc
            "ack_hi"
            ~inv:(0, half + 16)
            ~policy:Policy.recover
            [ edge
                ~goto:"r_rel"
                (always |> after half |> pin_hi scl |> pin_lo sda |> not_flag Flag.tx_empty)
                (nop |> set scl false |> tx Tx_op.load |> cnt Cnt_op.load7 |> reset 0)
            ; edge
                ~goto:"stop_lo"
                (always |> after half |> pin_hi scl |> pin_lo sda)
                (nop |> set scl false |> reset 0)
            ]
          (* release SDA a quarter period after SCL falls, then finish the low half *)
        ; loc "r_rel" [ edge ~goto:"r_lo" (always |> at (q - 1)) (nop |> set sda true |> reset 0) ]
        ; loc "r_lo" [ edge ~goto:"r_hi" (always |> at (q - 1)) (nop |> set scl true |> reset 0) ]
        ; loc
            "r_hi"
            [ edge
                ~goto:"m_ack"
                (always |> after half |> pin_hi scl |> flag Flag.cnt_zero)
                (nop |> rx ~pin:sda Rx_op.shift_msb |> set scl false |> reset 0)
            ; edge
                ~goto:"r_lo2"
                (always |> after half |> pin_hi scl)
                (nop |> rx ~pin:sda Rx_op.shift_msb |> set scl false |> cnt Cnt_op.dec |> reset 0)
            ]
        ; loc "r_lo2" [ edge ~goto:"r_lo" (always |> at (q - 1)) (nop |> reset 0) ]
          (* ACK (more to read) or NACK (last byte), driven a quarter period after SCL falls *)
        ; loc
            "m_ack"
            [ edge
                ~goto:"m_lo"
                (always |> at (q - 1) |> not_flag Flag.tx_empty)
                (nop |> set sda false |> rx Rx_op.push |> tx Tx_op.load |> cnt Cnt_op.load7 |> reset 0)
            ; edge ~goto:"n_lo" (always |> at (q - 1)) (nop |> set sda true |> rx Rx_op.push |> reset 0)
            ]
        ; loc "m_lo" [ edge ~goto:"m_hi" (always |> at (q - 1)) (nop |> set scl true |> reset 0) ]
        ; loc
            "m_hi"
            [ edge ~goto:"r_rel" (always |> after half |> pin_hi scl) (nop |> set scl false |> reset 0) ]
        ; loc "n_lo" [ edge ~goto:"n_hi" (always |> at (q - 1)) (nop |> set scl true |> reset 0) ]
        ; loc
            "n_hi"
            [ edge ~goto:"stop_lo" (always |> after half |> pin_hi scl) (nop |> set scl false |> reset 0) ]
        ]
      @ stop_locs
  }
;;

(** 1-Wire controller (Dallas/Maxim), standard speed, [u] = engine cycles per µs.
    Pin must be open-drain. When the TX FIFO has bytes: reset pulse (480 µs low),
    presence check at 70 µs (no presence = TIMEOUT in "rst_wait"; set the recover
    location to "idle"), then every TX FIFO byte is written LSB first (write-1 slot:
    6 µs low, write-0 slot: 60 µs low), then one byte is read (1 µs low, sample at
    14 µs) into the RX FIFO. A protocol with no clock line at all: every bit is a
    timing window, which is what the engine's clocks are for. *)
let onewire_controller ~pin ~u =
  let us n = (n * u) - 1 in
  { name = "onewire_ctrl"
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> release pin)
          [ edge ~goto:"rst_lo" (always |> not_flag Flag.tx_empty) (nop |> set pin false |> reset 0) ]
      ; loc "rst_lo" [ edge ~goto:"rst_wait" (always |> at (us 480)) (nop |> release pin |> reset 0) ]
      ; loc
          "rst_wait"
          ~policy:Policy.recover
          [ edge ~goto:"rst_rest" (always |> at (us 70) |> pin_lo pin) (nop |> reset 0) ]
      ; loc
          "rst_rest"
          [ edge
              ~goto:"w_slot"
              (always |> at (us 410))
              (nop |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0)
          ]
      ; loc
          "w_slot"
          [ edge
              ~goto:"w_slot"
              (always |> flag Flag.cnt_zero |> not_flag Flag.tx_empty)
              (nop |> tx Tx_op.load |> cnt Cnt_op.load8)
          ; edge
              ~goto:"r_lo"
              (always |> flag Flag.cnt_zero)
              (nop |> set pin false |> cnt Cnt_op.load8 |> reset 0)
          ; edge ~goto:"w_bit" (always |> after (us 2)) (nop |> set pin false |> reset 0)
          ]
      ; loc
          "w_bit"
          [ edge
              ~goto:"w_hold"
              (always |> at (us 6))
              (nop |> send_bit pin |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0)
          ]
      ; loc "w_hold" [ edge ~goto:"w_slot" (always |> at (us 54)) (nop |> release pin |> reset 0) ]
      ; loc "r_lo" [ edge ~goto:"r_samp" (always |> at (us 1)) (nop |> release pin |> reset 0) ]
      ; loc
          "r_samp"
          [ edge
              ~goto:"r_rec"
              (always |> at (us 13))
              (nop |> rx ~pin Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0)
          ]
      ; loc
          "r_rec"
          [ edge ~goto:"idle" (always |> at (us 47) |> flag Flag.cnt_zero) (nop |> rx Rx_op.push)
          ; edge ~goto:"r_lo" (always |> at (us 47)) (nop |> set pin false |> reset 0)
          ]
      ]
  }
;;

(** USB low-speed (1.5 Mb/s) packet transmitter on bit lane [lane]: SYNC, PID, data and
    CRC-16 all go through the lane, so NRZI and the stuffing run stay continuous; the
    engine adds the end of packet. Host setup (Test_usb.lane_cfg): lane TX, NRZI, USB
    stuffing after 6 ones, LSB first, CRC-16 (poly 0x8005, inverted), [init] =
    [usb_crc16_init ~pid] (the register SYNC and PID bring to all ones, so the CRC
    covers only the data, as USB's does), [frame_bits] = 8 (2 + data bytes); pin [dm] (D-) source
    "lane AND engine", [dp] (D+) "NOT lane AND engine" (low speed: J = D- high, which is
    the lane's idle 1). The TX FIFO holds SYNC (0x80), the PID and the data.
    Locations: [idle] (J; a packet in the TX FIFO starts it), [arm] (CRC armed during the
    frame), [frame] (a self-loop on the lane's done flag: the cycle it sets, both lines
    are driven low), [eop] (SE0 for 2 bit times, then J), [gap] (J for one bit time).
    [bit] = cycles per bit (32 at 48 MHz, 27 at 40 MHz: see [usb_ls_timing]). *)
let usb_ls_tx ?lane:(l = 0) ~dm ~dp ~bit () =
  { name = "usb_ls_tx"
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set dm true |> set dp true)
          ~accepting:true
          [ edge ~goto:"arm" (always |> not_flag Flag.tx_empty) (nop |> lane (Lane_cmd.go l)) ]
      ; loc "arm" [ edge ~goto:"frame" always (nop |> lane (Lane_cmd.crc l)) ]
      ; loc
          "frame"
          [ edge
              ~goto:"eop"
              (always |> flag (Flag.lane_done l))
              (nop |> set dm false |> set dp false |> reset 0)
          ]
      ; loc
          "eop"
          [ edge ~goto:"gap" (always |> at ((2 * bit) - 1)) (nop |> set dm true |> set dp true |> reset 0) ]
      ; loc "gap" [ edge ~goto:"idle" (always |> at (bit - 1)) (nop |> reset 0) ]
      ]
  }
;;

(** Host settings for 1.5 Mb/s from a [clk_hz] engine clock: the lane's divider
    ([div_int] + [div_frac] / 256 cycles per bit, nearest) and the [bit] of [usb_ls_tx]
    (whole cycles, nearest). 48 MHz: 32, 0, 32. 40 MHz: 26, 171, 27. *)
let usb_ls_timing ~clk_hz =
  let q = ((clk_hz * 256) + 750_000) / 1_500_000 in
  q / 256, q % 256, (clk_hz + 750_000) / 1_500_000
;;

(** USB low-speed packet receiver (monitor) on bit lane [lane], for data packets whose PID
    and length are not known in advance: the lane's CRC residual mode (ENGINE.md, CRC
    residual) checks CRC-16 on any length, and the engine ends the frame on EOP. Host setup
    (Test_usb.rx_cfg): lane RX, NRZI, USB stuffing after 6 ones, LSB first, CRC-16 poly with
    init all ones, [crc_width] 0, [crc_resid], [skip] 8 (SYNC), [len_pos] 16 (SYNC and PID
    outside the CRC), residual 0x800D, [frame_bits] 96 (SYNC, PID, 8 data bytes, CRC); pin
    [dm] (D-) is the data pin (low speed: J = D- high, the lane's idle 1). The RX FIFO gets
    the PID, the data and the two CRC bytes of each packet.
    Locations: [idle] (J; arms the lane, which starts on SYNC's first K), [pkt] (until SE0:
    END), [eop] (back in J: a good CRC re-arms, else [crc_error]), [stuff_error]. *)
let usb_ls_rx ?lane:(l = 0) ~dm ~dp () =
  { name = "usb_ls_rx"
  ; locs =
      [ loc
          "idle"
          ~accepting:true
          [ edge ~goto:"pkt" (always |> pin_hi dm |> pin_lo dp) (nop |> lane (Lane_cmd.go l)) ]
      ; loc
          "pkt"
          [ edge ~goto:"stuff_error" (always |> flag (Flag.lane_error l)) nop
          ; edge ~goto:"eop" (always |> pin_lo dm |> pin_lo dp) (nop |> lane (Lane_cmd.end_ l))
          ]
      ; (* the frame's CRC result is in from the cycle after its last byte, long before
           the SE0; wait for J so the lane is not re-armed during the EOP *)
        loc
          "eop"
          [ edge ~goto:"idle" (always |> pin_hi dm |> pin_lo dp |> flag (Flag.lane_crc_ok l)) nop
          ; edge ~goto:"crc_error" (always |> not_flag (Flag.lane_crc_ok l)) nop
          ]
      ; loc "crc_error" []
      ; loc "stuff_error" []
      ]
  }
;;

let usb_crc16_residual = 0x800D

(** The lane's CRC register (ENGINE.md: [fb = b xor crc[31]], shift left) after the bits
    of [bytes] sent LSB first, from [init] (32 bits, left-aligned). Host-side helper. *)
let lane_crc_after ~poly ~init bytes =
  List.fold bytes ~init ~f:(fun c byte ->
    List.fold (List.init 8 ~f:(fun i -> (byte lsr i) land 1)) ~init:c ~f:(fun c b ->
      let fb = b lxor ((c lsr 31) land 1) in
      ((c lsl 1) land 0xFFFF_FFFF) lxor if fb = 1 then poly else 0))
;;

let usb_crc16_poly = 0x8005 lsl 16
let usb_sync = 0x80

(** The register [init] from which the bits of [bytes] (LSB first) bring a [width]-bit
    lane CRC to [target]: the CRC step run backwards. A step is
    [c' = (c << 1) xor (fb ? poly : 0)] with [fb = b xor c[31]]; the CRC's lowest bit
    (bit [32 - width]) of [c << 1] is 0 and [poly] has it set, so [fb] is that bit of
    [c'], and [c = ((c' xor (fb ? poly : 0)) >> 1) | ((fb xor b) << 31)]. *)
let lane_crc_before ~poly ~width ~target bytes =
  let low = 32 - width in
  let bits = List.concat_map bytes ~f:(fun byte -> List.init 8 ~f:(fun i -> (byte lsr i) land 1)) in
  List.fold (List.rev bits) ~init:target ~f:(fun c' b ->
    let fb = (c' lsr low) land 1 in
    let t = c' lxor if fb = 1 then poly else 0 in
    (t lsr 1) lor ((fb lxor b) lsl 31))
;;

(** [init] for a data packet with PID [pid]: the register that SYNC and the PID bring to
    all ones, where CRC-16/USB starts on the data. *)
let usb_crc16_init ~pid =
  lane_crc_before ~poly:usb_crc16_poly ~width:16 ~target:(0xFFFF lsl 16) [ usb_sync; pid ]
;;

(** {2 SPI controller on two lanes (version 2, V2)} *)

(** Lane settings of an SPI controller whose clock a lane makes (ENGINE.md, Lane clock output):
    (sender, receiver), [bits] a transfer, SCK = clock / [div] (4 up), a sample [d] cycles
    after the strobe (1 to 8; ENGINE.md has the table of values that work). MSB first. *)
let spi_lane_cfgs ?(div_frac = 0) ~cpol ~cpha ~div ~d ~mosi ~miso ~bits () =
  let zero = Lane_cfg.map Lane_cfg.port_widths ~f:(fun _ -> 0) in
  let base = { zero with div_int = div; div_frac; frame_bits = bits } in
  ( { base with data_pin = mosi; ck_en = 1; cpol; cpha }
  , { base with dir = 1; data_pin = miso; samp_lane = 1; samp_dly = d - 1 } )
;;

(** SPI controller, both lanes in packet mode: the host writes the bytes to send into lane
    [tx]'s region, sets both lanes' [frame_bits], and pushes a doorbell byte into the TX
    FIFO. The engine only moves CS: low, GO to the receiver, GO to the sender, both lanes
    done (the receiver ends last), high. The received bytes are in the other lane's region,
    and one byte in the RX FIFO (its value has no meaning) says that they are. [cs_high] =
    least cycles CS is high between transfers. The pins [sck] and [mosi] take the lane's
    clock and data as their source. *)
let spi_lane ?tx:(s = 0) ?(cs_high = 8) ~cs ~sck ~mosi () =
  let r = 1 - s in
  { name = "spi_lane"
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set cs true |> set sck true |> set mosi true)
          ~accepting:true
          [ edge
              ~goto:"arm"
              (always |> not_flag Flag.tx_empty |> after cs_high)
              (nop |> set cs false |> tx Tx_op.load)
          ]
      ; loc "arm" [ edge ~goto:"go" always (nop |> lane (Lane_cmd.go r)) ]
      ; loc "go" [ edge ~goto:"send" always (nop |> lane (Lane_cmd.go s)) ]
      ; loc "send" [ edge ~goto:"last" (always |> flag (Flag.lane_done s)) nop ]
      ; loc
          "last"
          [ edge ~goto:"idle" (always |> flag (Flag.lane_done r)) (nop |> set cs true |> rx Rx_op.push |> reset 0) ]
      ]
  }
;;

(** {2 10BASE-T transmit} *)

let eth10_poly = 0x04C11DB7
let eth10_preamble = [ 0x55; 0x55; 0x55; 0x55; 0x55; 0x55; 0x55; 0xD5 ]

(** Lane [init] for 802.3's FCS: the register that the preamble and SFD (LSB first) bring
    to all ones, where the FCS starts on the destination address. *)
let eth10_crc_init = lane_crc_before ~poly:eth10_poly ~width:32 ~target:0xFFFF_FFFF eth10_preamble

(** 10BASE-T transmitter on lane 0 in packet mode at 40 MHz (lane divider 4). Pins [tdp]
    (TD+, source "lane 0 AND engine") and [tdn] (TD-, "NOT lane 0 AND engine"): the
    engine value is the transmit enable. The host writes preamble, SFD and frame (no FCS)
    into the lane's packet region, sets [frame_bits], and pushes a doorbell byte into the
    TX FIFO. [nlp] = link pulse period in /512 clock ticks (1250: 16 ms at 40 MHz). nlp's
    entry action turns the link pulse on and a self-loop edge at clock [lpw] (an internal
    transition: no fetch) turns it off, so the width is set in single cycles: [lpw] 6 is
    100 ns at 40 MHz, 802.3's nominal, measured in test_eth10.ml (the clock is reset on idle's
    edge and counts through the FETCH); [idl] =
    cycles the tp_idl location holds the positive level. *)
let eth10_tx ?(nlp = 1250) ?(lpw = Layout.entry + 1) ?(idl = 10) ~tdp ~tdn () =
  let off a = a |> set tdp false |> set tdn false in
  let on_ a = a |> set tdp true |> set tdn true in
  { name = "eth10_tx"
  ; locs =
      [ loc
          "idle"
          ~entry:(off nop)
          ~accepting:true
          ~prescale:Prescale.div512
          [ edge
              ~goto:"arm"
              (always |> not_flag Flag.tx_empty)
              (nop |> tx Tx_op.load |> lane (Lane_cmd.go 0) |> reset 0)
          ; edge ~goto:"nlp" (always |> at nlp) (nop |> reset 0)
          ]
      ; loc
          "nlp"
          ~entry:(on_ nop)
          [ edge ~goto:"nlp" (always |> at lpw) (off nop)
          ; edge ~goto:"idle" (always |> after lpw) (nop |> reset 0)
          ]
      ; (* the lane starts its first cell 7 cycles after GO (its head fills after this
           location's FETCH, as packet mode starts a TX lane). The doorbell edge resets clock 0, which
           counts through the FETCH, so [at 2] turns the enable on in step with the first
           cell: no positive level before the preamble [Measured: test_eth10.ml; at 3 clips
           the first half bit] *)
        loc "arm" [ edge ~goto:"frame" (always |> at (Layout.entry - 1)) (on_ nop |> lane (Lane_cmd.crc 0)) ]
      ; loc
          "frame"
          [ edge ~goto:"tp_idl" (always |> flag (Flag.lane_done 0)) (nop |> reset 0) ]
      ; loc "tp_idl" [ edge ~goto:"idle" (always |> at idl) (off nop |> reset 0) ]
      ]
  }
;;

(** 10BASE-T receiver on lane 0 in packet mode at 40 MHz (lane divider 4, Manchester, no
    CRC, [frame_bits] 65535). [rd]: the receive data pin (1 for a positive differential;
    idle reads 1). The lane takes everything from its first edge; eight cycles without a
    change on [rd] (two bit times: TP_IDL) end the frame (END), and the eof location
    (IRQ on entry) holds until the host has read the region and pushed any byte into the
    TX FIFO. The host finds the SFD and checks the FCS. The counter marks a frame in
    progress, so an idle line never ends one. *)
let eth10_rx ~rd () =
  { name = "eth10_rx"
  ; locs =
      [ loc
          "arm"
          [ edge ~goto:"arm" (always |> not_flag Flag.cnt_zero) (nop |> cnt Cnt_op.dec)
          ; edge ~goto:"rx" (always |> flag Flag.cnt_zero) (nop |> lane (Lane_cmd.go 0) |> reset 0)
          ]
      ; loc
          "rx"
          [ edge ~goto:"rx" (always |> changes rd) (nop |> reset 0 |> cnt Cnt_op.load8)
          ; edge
              ~goto:"eof"
              (always |> after 8 |> not_flag Flag.cnt_zero)
              (nop |> lane (Lane_cmd.end_ 0))
          ]
      ; loc
          "eof"
          ~accepting:true
          ~irq:true
          [ edge ~goto:"arm" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load) ]
      ]
  }
;;

(** V4 (2026-12-22): 10BASE-T receiver with lanes 0 and 1 in align mode (ENGINE.md, Ethernet align
    mode), both on [rd], each with its own packet region: a region holds destination to FCS. Only
    frames with a good FCS reach the host: one byte in the RX FIFO (and IRQ) each, regions in turn 0,
    1, 0, ... The host gives a region back with one byte into the TX FIFO, and gives both at the
    start. [cnt] counts the frames with a start delimiter and a bad FCS ([eth10_rx_v2_host]).
    A frame may start while a location is fetched; the lane has it, so AMBIGUOUS is logged and
    ignored. *)
let eth10_rx_v2 ~rd () =
  let half l =
    let wait = Printf.sprintf "wait%d" l
    and recv = Printf.sprintf "rx%d" l in
    [ loc
        wait
        ~accepting:true
        ~irq:true
        ~policy:Policy.continue
        [ edge ~goto:wait (always |> changes rd) (nop |> reset 0)
        ; edge
            ~goto:recv
            (always |> after 8 |> not_flag Flag.tx_empty)
            (nop |> tx Tx_op.load |> lane (Lane_cmd.go l) |> reset 0)
        ]
    ; loc
        recv
        ~policy:Policy.continue
        [ edge ~goto:recv (always |> changes rd) (nop |> reset 0)
        ; edge
            ~goto:(Printf.sprintf "wait%d" (1 - l))
            (always |> after 8 |> flag (Flag.lane_crc_ok l))
            (nop |> lane (Lane_cmd.end_ l) |> rx Rx_op.push)
        ; edge
            ~goto:recv
            (always |> after 8 |> flag (Flag.lane_sync_hit l))
            (nop |> lane (Lane_cmd.go l) |> cnt Cnt_op.inc |> reset 0)
        ]
    ]
  in
  { name = "eth10_rx_v2"; locs = half 0 @ half 1 }
;;

let eth10_rx_v2_host = { Spec.Host.default with cnt_updown = true }

(** Both lanes' settings for [eth10_rx_v2] at 40 MHz. *)
let eth10_rx_v2_lane ~rd : int Lane_cfg.t =
  { dir = 1; div_int = 4; div_frac = 0; clk_pin_en = 0; clk_pin = 0; clk_edge = 0; code = Code.manchester; stuff = 0
  ; stuff_len = 0; poly = eth10_poly; init = 0xFFFF_FFFF; crc_width = 0; crc_inv = 0; sync = 0xAAAB; sync_mask = 0xFFFF
  ; data_pin = rd; lsb_first = 1; readback = 0; frame_bits = 0xFFFF; skip = 0; len_en = 0; len_pos = 0; len_max = 0
  ; crc_resid = 1; ck_en = 0; cpol = 0; cpha = 0; samp_lane = 0; samp_dly = 0; align = 1
  }
;;

(** (lane, start, length): each holds the longest frame, 1518 bytes; 16 locations stay for the spec. *)
let eth10_rx_v2_regions = [ 0, 1024, 1536; 1, 2560, 1536 ]

(* ---- JTAG (IEEE 1149.1) ---- *)

(** JTAG host (Drive): drives [tck], [tms], [tdi] (push-pull) and samples [tdo] on each
    rising TCK edge. [hp] = cycles per TCK half period, at least 6 (at 5 the rising edge
    after a location change misses its window: test_jtag.ml). One scan per call: the
    first TX FIFO byte is shifted into IR (8 bits; a shorter IR keeps the last bits
    shifted, so put the instruction in the high bits), the remaining bytes into DR,
    LSB first, until a byte the host marked as its frame's last (R3) or until the TX
    FIFO is empty (at least one DR byte). Every 8 TDO bits go to
    the RX FIFO (the IR capture byte first). Each scan starts with 8 TCK periods of TMS
    high (Test-Logic-Reset) and ends in Run-Test/Idle with TCK low.

    Each location is one TCK period: edge A at [hp - 1] raises TCK (a self-loop, so no
    fetch), edge B at [2 hp - 1] lowers TCK and sets TMS and TDI for the next period.
    TMS per period: reset 1 x 8, then 0 1 1 0 0 (Run-Test/Idle, Select-DR, Select-IR,
    Capture-IR, Shift-IR), 8 IR bits (the last with TMS 1: Exit1-IR), 1 1 0 0
    (Update-IR, Select-DR, Capture-DR, Shift-DR), the DR bits (the last with TMS 1),
    then 1 0 (Update-DR, Run-Test/Idle). *)
let jtag_host ~tck ~tms ~tdi ~tdo ~hp =
  let rise ?(extra = fun a -> a) name =
    edge ~goto:name (always |> at (hp - 1)) (nop |> set tck true |> extra)
  in
  let fall ?(g = fun g -> g) ~goto a =
    edge ~goto (always |> at ((2 * hp) - 1) |> g) (a |> set tck false |> reset 0)
  in
  let period ?extra name ~tms_next ~goto =
    loc name [ rise ?extra name; fall ~goto (nop |> set tms tms_next) ]
  in
  let sample a = a |> rx ~pin:tdo Rx_op.shift_lsb in
  { name = "jtag_host"
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set tck false |> set tms false |> set tdi true)
          ~accepting:true
          [ edge
              ~goto:"rst"
              (always |> not_flag Flag.tx_empty)
              (nop |> set tms true |> cnt Cnt_op.load7 |> reset 0)
          ]
      ; loc
          "rst"
          [ rise "rst"
          ; fall ~goto:"rst" ~g:(not_flag Flag.cnt_zero) (nop |> cnt Cnt_op.dec)
          ; fall ~goto:"p_rti" (nop |> set tms false)
          ]
      ; period "p_rti" ~tms_next:true ~goto:"p_seldr"
      ; period "p_seldr" ~tms_next:true ~goto:"p_selir"
      ; period "p_selir" ~tms_next:false ~goto:"p_capir"
      ; loc
          "p_capir"
          [ rise "p_capir"
          ; fall ~goto:"p_shir" (nop |> set tms false |> tx Tx_op.load |> cnt Cnt_op.load7)
          ]
      ; loc
          "p_shir"
          [ rise "p_shir"; fall ~goto:"ir_bit" (nop |> set tms false |> send_bit tdi |> tx Tx_op.shift) ]
      ; loc
          "ir_bit"
          [ rise ~extra:(fun a -> a |> sample |> cnt Cnt_op.dec) "ir_bit"
          ; fall ~goto:"ir_last" ~g:(flag Flag.cnt_zero) (nop |> set tms true |> send_bit tdi)
          ; fall ~goto:"ir_bit" (nop |> set tms false |> send_bit tdi |> tx Tx_op.shift)
          ]
      ; loc
          "ir_last"
          [ rise ~extra:sample "ir_last"; fall ~goto:"p_updir" (nop |> set tms true |> rx Rx_op.push) ]
      ; period "p_updir" ~tms_next:true ~goto:"p_seldr2"
      ; period "p_seldr2" ~tms_next:false ~goto:"p_capdr"
      ; loc
          "p_capdr"
          [ rise "p_capdr"
          ; fall ~goto:"p_shdr" (nop |> set tms false |> tx Tx_op.load |> cnt Cnt_op.load7)
          ]
      ; loc
          "p_shdr"
          [ rise "p_shdr"
          ; (* the last DR byte: marked by the host (R3), or the TX FIFO empty after it *)
            fall ~goto:"drl_bit" ~g:last_byte (nop |> set tms false |> send_bit tdi |> tx Tx_op.shift)
          ; fall
              ~goto:"drl_bit"
              ~g:(flag Flag.tx_empty)
              (nop |> set tms false |> send_bit tdi |> tx Tx_op.shift)
          ; fall ~goto:"dr_bit" (nop |> set tms false |> send_bit tdi |> tx Tx_op.shift)
          ]
      ; (* a byte with more after it: bit 7 goes out with TMS 0 *)
        loc
          "dr_bit"
          [ rise ~extra:(fun a -> a |> sample |> cnt Cnt_op.dec) "dr_bit"
          ; (* the next byte is loaded as bit 7 goes out, so what follows this byte (dr_bit or
               drl_bit) is known a whole period ahead *)
            fall ~goto:"dr_b7" ~g:(flag Flag.cnt_zero) (nop |> set tms false |> send_bit tdi |> tx Tx_op.load)
          ; fall ~goto:"dr_bit" (nop |> set tms false |> send_bit tdi |> tx Tx_op.shift)
          ]
      ; loc
          "dr_b7"
          [ rise ~extra:(fun a -> a |> sample |> cnt Cnt_op.load7) "dr_b7"
          ; fall
              ~goto:"drl_bit"
              ~g:last_byte
              (nop |> set tms false |> rx Rx_op.push |> send_bit tdi |> tx Tx_op.shift)
          ; fall
              ~goto:"drl_bit"
              ~g:(flag Flag.tx_empty)
              (nop |> set tms false |> rx Rx_op.push |> send_bit tdi |> tx Tx_op.shift)
          ; fall
              ~goto:"dr_bit"
              (nop |> set tms false |> rx Rx_op.push |> send_bit tdi |> tx Tx_op.shift)
          ]
      ; (* the last byte (the TX FIFO was empty after its load): bit 7 goes out with TMS 1 *)
        loc
          "drl_bit"
          [ rise ~extra:(fun a -> a |> sample |> cnt Cnt_op.dec) "drl_bit"
          ; fall ~goto:"dr_last" ~g:(flag Flag.cnt_zero) (nop |> set tms true |> send_bit tdi)
          ; fall ~goto:"drl_bit" (nop |> set tms false |> send_bit tdi |> tx Tx_op.shift)
          ]
      ; loc
          "dr_last"
          [ rise ~extra:sample "dr_last"; fall ~goto:"p_upddr" (nop |> set tms true |> rx Rx_op.push) ]
      ; period "p_upddr" ~tms_next:false ~goto:"p_end"
      ; period "p_end" ~tms_next:false ~goto:"idle"
      ]
  }
;;

(** JTAG bus monitor (Check): follows the TAP controller through its 16 states on rising
    [tck] edges with [tms], and pushes every 8 [tdo] bits shifted in Shift-IR and
    Shift-DR to the RX FIFO; when a scan ends (Exit1 or Exit2 to Update) it pushes the
    scan's last bits (fewer than 8) right-aligned, as a partial push (R2); a pause keeps
    the byte count. The capture states load the bit counter. Each state is one location;
    a rising edge needs [tmin] cycles since the previous one (the target's fastest TCK
    period), so a faster TCK is a watched change with no edge: UNEXPECTED. Policy
    continue: the monitor stays in its state and the next good edge moves it on. Start
    it in Test-Logic-Reset (location 0) before the bus starts, or after 5 TCK periods
    with TMS high. *)
let jtag_monitor ~tck ~tms ~tdo ~tmin =
  let lo = tmin - 1 in
  let rise_to ?(shift = false) ?(tail = false) m goto =
    let g = always |> rises tck |> after lo in
    let g = if m then g |> pin_hi tms else g |> pin_lo tms in
    let a = nop |> reset 0 in
    let a = if shift then a |> rx ~pin:tdo Rx_op.shift_lsb |> cnt Cnt_op.dec else a in
    (* the scan ends (Exit1 or Exit2 to Update): its last bits as a partial push (R2), and
       a new byte; a pause (Exit1 to Pause, Exit2 back to Shift) keeps the byte count *)
    let a = if tail then rx_push_partial a |> cnt Cnt_op.load8 else a in
    edge ~goto g a
  in
  let fall name = edge ~goto:name (always |> falls tck) nop in
  let push name = edge ~goto:name (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> cnt Cnt_op.load8) in
  let st ?entry ?(pre = []) ?(shift = false) ?(tail = false) name ~t0 ~t1 =
    loc
      name
      ?entry
      ~watch:(bit tck)
      ~policy:Policy.continue
      ~accepting:true
      (pre @ [ rise_to ~shift ~tail true t1; rise_to ~shift false t0; fall name ])
  in
  let load8 = nop |> cnt Cnt_op.load8 in
  { name = "jtag_monitor"
  ; locs =
      [ st "tlr" ~t0:"rti" ~t1:"tlr"
      ; st "rti" ~t0:"rti" ~t1:"sel_dr"
      ; st "sel_dr" ~t0:"cap_dr" ~t1:"sel_ir"
      ; st "cap_dr" ~entry:load8 ~t0:"sh_dr" ~t1:"ex1_dr"
      ; st "sh_dr" ~pre:[ push "sh_dr" ] ~shift:true ~t0:"sh_dr" ~t1:"ex1_dr"
      ; st "ex1_dr" ~tail:true ~t0:"pause_dr" ~t1:"upd_dr"
      ; st "pause_dr" ~t0:"pause_dr" ~t1:"ex2_dr"
      ; st "ex2_dr" ~tail:true ~t0:"sh_dr" ~t1:"upd_dr"
      ; st "upd_dr" ~t0:"rti" ~t1:"sel_dr"
      ; st "sel_ir" ~t0:"cap_ir" ~t1:"tlr"
      ; st "cap_ir" ~entry:load8 ~t0:"sh_ir" ~t1:"ex1_ir"
      ; st "sh_ir" ~pre:[ push "sh_ir" ] ~shift:true ~t0:"sh_ir" ~t1:"ex1_ir"
      ; st "ex1_ir" ~tail:true ~t0:"pause_ir" ~t1:"upd_ir"
      ; st "pause_ir" ~t0:"pause_ir" ~t1:"ex2_ir"
      ; st "ex2_ir" ~tail:true ~t0:"sh_ir" ~t1:"upd_ir"
      ; st "upd_ir" ~t0:"rti" ~t1:"sel_dr"
      ]
  }
;;

(* ---- PS/2 (device to host) ---- *)

(** PS/2 device (Drive, a keyboard): sends each TX FIFO byte to the host as an 11-bit
    frame, start 0, 8 data bits LSB first, odd parity, stop 1, on [clk] and [data]
    (both open-drain). [h] = cycles per clock half period (30 to 50 us). The data line
    changes when the clock rises, so it is stable for [h] cycles before each fall (the
    host samples on falls). A frame starts only when both lines have been high for
    [h] cycles (the host is not inhibiting). Parity: there is no parity flag, so the
    data bits run in two locations, an even or odd number of ones so far, and each bit
    picks the next one from its own value (flag [tx_sr[0]] before the shift). The host
    to device direction (request to send) is not implemented. *)
let ps2_device ~clk ~data ~h =
  let fall name = edge ~goto:name (always |> at (h - 1)) (nop |> set clk false) in
  let rise ?(g = fun g -> g) ~goto a =
    edge ~goto (always |> at ((2 * h) - 1) |> g) (a |> set clk true |> reset 0)
  in
  let send = nop |> send_bit data |> tx Tx_op.shift |> cnt Cnt_op.dec in
  let bits name ~other ~parity =
    loc
      name
      [ fall name
      ; rise ~goto:"par" ~g:(flag Flag.cnt_zero) (nop |> set data parity)
      ; rise ~goto:other ~g:(flag Flag.tx_bit) send
      ; rise ~goto:name send
      ]
  in
  { name = "ps2_device"
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set clk true |> set data true |> reset 0)
          ~accepting:true
          [ edge
              ~goto:"start"
              (always |> not_flag Flag.tx_empty |> pin_hi clk |> pin_hi data |> after h)
              (nop |> set data false |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0)
          ; edge ~goto:"idle" (always |> pin_lo clk) (nop |> reset 0)
          ; edge ~goto:"idle" (always |> pin_lo data) (nop |> reset 0)
          ]
      ; loc
          "start"
          [ fall "start"
          ; rise ~goto:"bits_o" ~g:(flag Flag.tx_bit) send
          ; rise ~goto:"bits_e" send
          ]
      ; bits "bits_e" ~other:"bits_o" ~parity:true
      ; bits "bits_o" ~other:"bits_e" ~parity:false
      ; loc "par" [ fall "par"; rise ~goto:"stop" (nop |> set data true) ]
      ; loc "stop" [ fall "stop"; rise ~goto:"idle" nop ]
      ]
  }
;;

(** PS/2 host receiver and bus monitor (device to host): samples [data] on each fall of
    [clk], checks the start bit, odd parity and the stop bit, and pushes each good byte
    to the RX FIFO. Never drives a pin, so Drive (a host that only listens) and Check
    are the same spec. Inside a frame each fall must come [pmin] to [pmax] cycles after
    the previous one: an early fall is UNEXPECTED, a late one (or a clock that stops)
    TIMEOUT. A wrong parity or stop bit is a fall that no edge takes: UNEXPECTED. A
    frame starts only on a fall with data low after the clock has been high for
    [pmax / 2] cycles, longer than any high phase inside a frame; other falls in idle
    are ignored. Policy recover: set the recover location to 0 (idle), so the rest of a
    bad frame logs nothing more and the monitor picks up the next frame. Parity runs in
    two locations, as in [ps2_device]. *)
let ps2_monitor ~clk ~data ~pmin ~pmax =
  let win g = g |> falls clk |> window (pmin - 1) (pmax - 1) in
  let shift = nop |> rx ~pin:data Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0 in
  let rise name = edge ~goto:name (always |> rises clk) nop in
  let frame_loc name edges =
    loc name ~watch:(bit clk) ~policy:Policy.recover ~inv:(0, pmax - 1) edges
  in
  (* [hi] / [lo]: the data level that keeps / flips the parity location *)
  let bits name ~other ~parity_ok =
    let ok_par g = if parity_ok then g |> pin_hi data else g |> pin_lo data in
    frame_loc
      name
      [ edge ~goto:"stop" (always |> win |> ok_par |> flag Flag.cnt_zero) (nop |> reset 0)
      ; edge ~goto:other (always |> win |> pin_hi data |> not_flag Flag.cnt_zero) shift
      ; edge ~goto:name (always |> win |> pin_lo data |> not_flag Flag.cnt_zero) shift
      ; rise name
      ]
  in
  { name = "ps2_monitor"
  ; locs =
      [ loc
          "idle"
          ~watch:(bit clk)
          ~accepting:true
          [ edge
              ~goto:"bits_e"
              (always |> falls clk |> pin_lo data |> after (pmax / 2))
              (nop |> cnt Cnt_op.load8 |> reset 0)
          ; edge ~goto:"idle" (always |> falls clk) (nop |> reset 0)
          ; edge ~goto:"idle" (always |> rises clk) (nop |> reset 0)
          ]
      ; bits "bits_e" ~other:"bits_o" ~parity_ok:true
      ; bits "bits_o" ~other:"bits_e" ~parity_ok:false
      ; frame_loc
          "stop"
          [ edge ~goto:"idle" (always |> win |> pin_hi data) (nop |> rx Rx_op.push); rise "stop" ]
      ]
  }
;;

(* ---- WS2812 (one-wire LED data) ---- *)

(** WS2812 driver (Drive): sends the TX FIFO bytes MSB first on [pin] (push-pull), each
    bit a high pulse of [t0h] (0) or [t1h] (1) cycles in a bit period of [period]
    cycles, then holds the line low for [reset_len] cycles (the latch). Three bytes per
    LED, in the order the LED takes them (G, R, B). One location per bit position: the
    rise of the next bit is a location change (its FETCH is inside the high phase),
    the fall is a self-loop picked by [tx_sr[0]], so every pulse is exact. *)
let ws2812_tx ~pin ~t0h ~t1h ~period ~reset_len =
  let b k = Printf.sprintf "b%d" k in
  let fall k =
    [ edge ~goto:(b k) (always |> at (t0h - 1) |> not_flag Flag.tx_bit) (nop |> set pin false)
    ; edge ~goto:(b k) (always |> at (t1h - 1) |> flag Flag.tx_bit) (nop |> set pin false)
    ]
  in
  let rise_next k =
    if k < 7
    then [ edge ~goto:(b (k + 1)) (always |> at (period - 1)) (nop |> set pin true |> tx Tx_op.shift |> reset 0) ]
    else
      [ edge
          ~goto:(b 0)
          (always |> at (period - 1) |> not_flag Flag.tx_empty)
          (nop |> set pin true |> tx Tx_op.load_rev |> reset 0)
      ; edge ~goto:"latch" (always |> at (period - 1)) (nop |> reset 0)
      ]
  in
  { name = "ws2812_tx"
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set pin false)
          ~accepting:true
          [ edge
              ~goto:(b 0)
              (always |> not_flag Flag.tx_empty)
              (nop |> set pin true |> tx Tx_op.load_rev |> reset 0)
          ]
      ]
      @ List.init 8 ~f:(fun k -> loc (b k) (fall k @ rise_next k))
      @ [ loc "latch" [ edge ~goto:"idle" (always |> at (reset_len - 1)) nop ] ]
  }
;;

(** WS2812 line monitor (Check, or a receiver in Drive): decodes bits as the LED does,
    by the line level [sample] cycles after each rise (between the two pulse widths),
    shifting MSB first and pushing each byte to the RX FIFO. A fall must come within
    [tol] cycles of [t0h] (when the line is low at [sample]) or of [t1h] (when high);
    the next rise [pmin] to [pmax] cycles after the previous one. A fall or rise outside
    its window is UNEXPECTED, a high phase that does not end TIMEOUT. A low of
    [reset_min] cycles ends the frame. Policy recover: set the recover location to 0. *)
let ws2812_monitor ~pin ~t0h ~t1h ~tol ~sample ~pmin ~pmax ~reset_min =
  let fall_in t g = g |> falls pin |> window (t - tol - 1) (t + tol - 1) in
  let shift = nop |> rx ~pin Rx_op.shift_msb |> cnt Cnt_op.dec in
  let watched name edges = loc name ~watch:(bit pin) ~policy:Policy.recover edges in
  { name = "ws2812_monitor"
  ; locs =
      [ loc
          "idle"
          ~accepting:true
          [ edge ~goto:"hi" (always |> rises pin) (nop |> cnt Cnt_op.load8 |> reset 0) ]
      ; watched
          "hi"
          [ edge ~goto:"lo" (always |> fall_in t0h) shift
          ; edge ~goto:"hi1" (always |> at (sample - 1) |> pin_hi pin) shift
          ]
      ; watched "hi1" [ edge ~goto:"lo" (always |> fall_in t1h) nop ]
      ; watched
          "lo"
          [ edge ~goto:"lo" (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> cnt Cnt_op.load8)
          ; edge ~goto:"hi" (always |> rises pin |> window (pmin - 1) (pmax - 1)) (nop |> reset 0)
          ; edge ~goto:"idle" (always |> at (reset_min - 1)) nop
          ]
      ]
  }
;;

(* ---- LIN (LIN 2.x / ISO 17987) ---- *)

(* UART-style byte reception shared by the LIN specs: [start] checks the start bit at
   its centre and loads the bit counter, [data] samples the 8 data bits LSB first at
   bit centres and checks the stop bit, pushing the byte and going to [next]. A low stop
   bit is a TIMEOUT (the invariant). *)
let lin_rx_byte ~pin ~n ~start ~data ~next ?(policy = Policy.recover) () =
  let half = (n / 2) - 1 in
  [ loc
      start
      ~inv:(0, half)
      ~watch:(bit pin)
      ~policy
      [ edge ~goto:data (always |> pin_lo pin |> at half) (nop |> reset 0 |> cnt Cnt_op.load8) ]
  ; loc
      data
      ~inv:(0, n - 1)
      ~policy
      [ edge ~goto:next (always |> at (n - 1) |> flag Flag.cnt_zero |> pin_hi pin) (nop |> rx Rx_op.push |> reset 0)
      ; edge
          ~goto:data
          (always |> at (n - 1) |> not_flag Flag.cnt_zero)
          (nop |> rx ~pin Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0)
      ]
  ]
;;

(** LIN commander (Drive): on [pin] (open-drain, recessive high), [n] cycles per bit.
    When the TX FIFO has bytes: a break of 13 bits low, a 1-bit delimiter, then every
    TX FIFO byte as an 8N1 byte. The host pushes the sync byte (0x55), the protected
    ID and, when the commander publishes the data, the data and the checksum (the
    engine has no adder: PID parity and checksum are host work). Then it listens:
    bytes a responder sends go to the RX FIFO, and [idle_end] cycles without a start
    bit end the frame. A response byte with a low stop bit is a TIMEOUT; set the
    recover location to 0. *)
let lin_commander ~pin ~n ~idle_end =
  { name = "lin_commander"
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set pin true)
          ~accepting:true
          [ edge ~goto:"brk" (always |> not_flag Flag.tx_empty) (nop |> set pin false |> reset 0) ]
      ; loc "brk" [ edge ~goto:"delim" (always |> at ((13 * n) - 1)) (nop |> set pin true |> reset 0) ]
      ; loc
          "delim"
          [ edge
              ~goto:"tx_data"
              (always |> at (n - 1))
              (nop |> set pin false |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0)
          ]
      ; loc
          "tx_data"
          [ edge ~goto:"tx_stop" (always |> at (n - 1) |> flag Flag.cnt_zero) (nop |> set pin true |> reset 0)
          ; edge
              ~goto:"tx_data"
              (always |> at (n - 1))
              (nop |> send_bit pin |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0)
          ]
      ; loc
          "tx_stop"
          [ edge
              ~goto:"tx_data"
              (always |> at (n - 1) |> not_flag Flag.tx_empty)
              (nop |> set pin false |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0)
          ; edge ~goto:"listen" (always |> at (n - 1)) (nop |> reset 0)
          ]
      ; loc
          "listen"
          [ edge ~goto:"rx_start" (always |> falls pin) (nop |> reset 0)
          ; edge ~goto:"idle" (always |> at (idle_end - 1)) nop
          ]
      ]
      @ lin_rx_byte ~pin ~n ~start:"rx_start" ~data:"rx_data" ~next:"listen" ()
  }
;;

(** LIN bus monitor (Check): finds the break (a low of at least 11 bits; a low of up to
    9.5 bits is a data byte and is ignored while waiting for a break, so the monitor can
    pick up a bus mid-frame; a low in between is UNEXPECTED), the delimiter (at least one bit high), checks the sync byte in the
    engine (rx_sr[7:1] against [match_addr], which the host sets to 0x2A, then rx_sr[0]
    = 1: a wrong sync byte is a TIMEOUT) and pushes it, then pushes every byte of the
    frame (PID, data, checksum) until [idle_end] cycles pass without a start bit. The
    host checks the PID parity and the checksum. Policy recover: set the recover
    location to 0. *)
let lin_monitor ~pin ~n ~idle_end =
  { name = "lin_monitor"
  ; locs =
      [ loc "idle" ~accepting:true [ edge ~goto:"brk" (always |> falls pin) (nop |> reset 0) ]
      ; loc
          "brk"
          ~watch:(bit pin)
          ~policy:Policy.recover
          [ edge ~goto:"delim" (always |> rises pin |> after ((11 * n) - 1)) (nop |> reset 0)
          ; edge ~goto:"idle" (always |> rises pin |> window 0 ((9 * n) + (n / 2) - 1)) nop
          ]
      ; loc
          "delim"
          ~watch:(bit pin)
          ~policy:Policy.recover
          [ edge ~goto:"s_start" (always |> falls pin |> after (n - 1)) (nop |> reset 0) ]
      ; loc
          "s_start"
          ~inv:(0, (n / 2) - 1)
          ~watch:(bit pin)
          ~policy:Policy.recover
          [ edge ~goto:"s_data" (always |> pin_lo pin |> at ((n / 2) - 1)) (nop |> reset 0 |> cnt Cnt_op.load8) ]
      ; loc
          "s_data"
          ~inv:(0, n - 1)
          ~policy:Policy.recover
          [ edge ~goto:"s_stop" (always |> at (n - 1) |> flag Flag.cnt_zero) nop
          ; edge
              ~goto:"s_data"
              (always |> at (n - 1) |> not_flag Flag.cnt_zero)
              (nop |> rx ~pin Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0)
          ]
      ; (* the stop bit's centre was the cycle before this location's fetch *)
        loc
          "s_stop"
          ~inv:(0, n - 1)
          ~policy:Policy.recover
          [ edge ~goto:"s_ok" (always |> pin_hi pin |> flag Flag.addr_match) (nop |> reset 0) ]
      ; loc
          "s_ok"
          ~inv:(0, 5)
          ~policy:Policy.recover
          [ edge ~goto:"gap" (always |> flag Flag.rx_bit0) (nop |> rx Rx_op.push |> reset 0) ]
      ; loc
          "gap"
          [ edge ~goto:"b_start" (always |> falls pin) (nop |> reset 0)
          ; edge ~goto:"idle" (always |> at (idle_end - 1)) nop
          ]
      ]
      @ lin_rx_byte ~pin ~n ~start:"b_start" ~data:"b_data" ~next:"gap" ()
  }
;;

(* ---- SWD (Arm Serial Wire Debug, ADIv5) ---- *)

(** SWD host (Drive): drives [clk] (SWCLK, push-pull) and [dio] (SWDIO, released during
    the target's turn); [hp] = cycles per SWCLK half period (>= 6). Both sides sample on
    the rising edge; the host changes SWDIO on the fall, the target after a rise. The
    host pushes whole commands into the TX FIFO:
    - raw: 0x00, then one byte clocked out LSB first with the host driving (line reset
      = 0xFF x 7; JTAG-to-SWD = 0x9E 0xE7; idle cycles = 0x00);
    - read: 0x01, the request byte (Start 1, APnDP, RnW 1, A[2], A[3], even parity, Stop
      0, Park 1, LSB first; parity is host work). The RX FIFO gets the 4 data bytes (LSB
      first) and a byte whose bit 7 is the data parity bit (the host checks it);
    - write: 0x03, the request byte, the 4 data bytes and a byte whose bit 0 is the
      data parity bit.
    A rise that needs the next TX byte waits for it, so a host that pushes slowly only
    stretches SWCLK (the host may stop SWCLK at any time). The engine checks the ACK
    bit by bit: anything but OK (1, 0, 0) still samples all three ACK bits and pushes
    them (bits 5, 6, 7 of an RX byte: WAIT reads 0x40, FAULT 0x80), discards a write's
    5 data bytes, clocks the turnaround, takes SWDIO back and stops in location "nak"
    (IRQ); the host restarts the engine. SWCLK needs a pull-down (SWDIO a pull-up): a
    restart releases the engine's pins for the entry fetch, and a pulled-up SWCLK would
    make a rising edge. One location per
    SWCLK period: the fall is a self-loop at [hp - 1], the next rise at [2 hp - 1]
    (location changes happen at either edge). *)
let swd_host ~clk ~dio ~hp =
  let fall ?(g = fun g -> g) ?goto name a =
    edge ~goto:(Option.value goto ~default:name) (always |> at (hp - 1) |> g) (a |> set clk false)
  in
  let rise ?(g = fun g -> g) ~goto a = edge ~goto (always |> at ((2 * hp) - 1) |> g) (a |> set clk true |> reset 0) in
  let send = nop |> send_bit dio |> tx Tx_op.shift in
  (* a rise that loads the next TX byte waits for it (SWCLK stretches): [after], not [at] *)
  let stretch_load ~goto =
    edge
      ~goto
      (always |> after ((2 * hp) - 1) |> not_flag Flag.tx_empty)
      (nop |> set clk true |> reset 0 |> tx Tx_op.load |> cnt Cnt_op.load8)
  in
  let sample a = a |> rx ~pin:dio Rx_op.shift_lsb in
  (* a location's first EVAL is 6 cycles after the edge: the fall at 5 at the earliest *)
  let late_fall = max (hp - 1) 5 in
  let late_rise = max (late_fall + hp) 9 in
  let slow_fall ?goto name a =
    edge ~goto:(Option.value goto ~default:name) (always |> at late_fall) (a |> set clk false)
  in
  let slow_rise ~goto a = edge ~goto (always |> at late_rise) (a |> set clk true |> reset 0) in
  (* the first rise of a command: SWCLK has been low, so it may wait *)
  let first_rise = always |> after (max (hp - 1) 9) in
  (* the request: bit 0 goes out before the first rise, bits 1-7 on the falls; after
     Park, the host releases SWDIO for the turnaround *)
  let request p ~after_ack =
    let n s = p ^ "_" ^ s in
    [ loc (n "go") [ edge ~goto:(n "q0") always (send |> cnt Cnt_op.load7 |> reset 0) ]
    ; loc (n "q0") [ edge ~goto:(n "rq") first_rise (nop |> set clk true |> reset 0) ]
    ; loc
        (n "rq")
        [ fall (n "rq") (send |> cnt Cnt_op.dec)
        ; rise ~g:(flag Flag.cnt_zero) ~goto:(n "trn") nop
        ; rise ~goto:(n "rq") nop
        ]
    ; loc (n "trn") [ fall (n "trn") (nop |> release dio); rise ~goto:(n "a0") nop ]
    ; loc
        (n "a0")
        [ fall (n "a0") nop
        ; rise ~g:(pin_hi dio) ~goto:(n "a1") (sample nop)
        ; rise ~goto:(n "a1b") (sample nop)
        ]
    ; loc
        (n "a1")
        [ fall (n "a1") nop
        ; rise ~g:(pin_lo dio) ~goto:(n "a2") (sample nop)
        ; rise ~goto:(n "a2b") (sample nop)
        ]
      (* a bad ACK: the remaining ACK bits are still sampled, so the host gets all three *)
    ; loc (n "a1b") [ slow_fall (n "a1b") nop; slow_rise ~goto:(n "a2b") (sample nop) ]
    ; loc (n "a2b") [ slow_fall (n "a2b") nop; slow_rise ~goto:(n "nak") (sample nop) ]
    ; loc
        (n "a2")
        [ fall (n "a2") nop
        ; rise ~g:(pin_lo dio) ~goto:(fst after_ack) (sample nop |> snd after_ack)
        ; rise ~goto:(n "nak") (sample nop)
        ]
    ]
  in
  let rd k =
    let name = Printf.sprintf "r_d%d" k in
    let next = if k = 3 then "r_par" else Printf.sprintf "r_d%d" (k + 1) in
    let falls = [ fall ~g:(flag Flag.cnt_zero) ~goto:next name (nop |> rx Rx_op.push |> cnt Cnt_op.load8); fall name nop ]
    and rise = rise ~goto:name (sample nop |> cnt Cnt_op.dec) in
    (* edges 3 and 4 count two cycles later (late overflow): r_d0 is entered on a rise and needs a fall
       first, the others are entered on a fall and need the rise first *)
    loc name (if k = 0 || Layout.padded then falls @ [ rise ] else rise :: falls)
  in
  let wd k =
    let name = Printf.sprintf "w_d%d" k in
    let next = if k = 3 then "w_par" else Printf.sprintf "w_d%d" (k + 1) in
    loc
      name
      [ fall ~g:(not_flag Flag.cnt_zero) name (send |> cnt Cnt_op.dec)
      ; rise ~g:(not_flag Flag.cnt_zero) ~goto:name nop
      ; stretch_load ~goto:next
      ]
  in
  let skip k =
    loc
      (Printf.sprintf "w_skip%d" k)
      [ edge ~goto:(if k = 5 then "nak_trn" else Printf.sprintf "w_skip%d" (k + 1)) always (nop |> tx Tx_op.load) ]
  in
  { name = "swd_host"
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set clk false |> set dio false)
          ~accepting:true
          [ edge ~goto:"hdr" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load) ]
      ; loc
          "hdr"
          [ edge ~goto:"hdr2" (always |> flag Flag.tx_bit) (nop |> tx Tx_op.shift)
          ; edge ~goto:"raw_go" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load)
          ]
      ; loc "hdr2" [ edge ~goto:"hdr_w" (always |> flag Flag.tx_bit) nop; edge ~goto:"hdr_r" always nop ]
      ; loc "hdr_w" [ edge ~goto:"w_go" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load) ]
      ; loc "hdr_r" [ edge ~goto:"r_go" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load) ]
      ; loc "raw_go" [ edge ~goto:"raw_q0" always (send |> cnt Cnt_op.load7 |> reset 0) ]
      ; loc "raw_q0" [ edge ~goto:"raw" first_rise (nop |> set clk true |> reset 0) ]
      ; loc
          "raw"
          [ fall ~g:(flag Flag.cnt_zero) ~goto:"idle" "raw" nop
          ; fall "raw" (send |> cnt Cnt_op.dec)
          ; rise ~goto:"raw" nop
          ]
      ]
      @ request "r" ~after_ack:("r_d0", cnt Cnt_op.load8)
      @ [ rd 0; rd 1; rd 2; rd 3 ]
      @ [ (* entered on a fall, so the rise comes first *)
          loc "r_par" [ fall ~goto:"r_tail" "r_par" (rx_push_partial nop); rise ~goto:"r_par" (sample nop) ]
        ; loc "r_tail" [ fall ~goto:"idle" "r_tail" (nop |> set dio false); rise ~goto:"r_tail" nop ]
        ]
      @ request "w" ~after_ack:("w_dtrn", fun a -> a)
      @ [ loc "w_dtrn" [ fall "w_dtrn" nop; stretch_load ~goto:"w_d0" ] ]
      @ [ wd 0; wd 1; wd 2; wd 3 ]
      @ [ loc "w_par" [ fall "w_par" send; rise ~goto:"w_fin" nop ]
        ; loc "w_fin" [ fall ~goto:"idle" "w_fin" (nop |> set dio false) ]
        ; loc "r_nak" [ slow_fall ~goto:"nak_trn" "r_nak" (rx_push_partial nop) ]
        ; loc "w_nak" [ slow_fall ~goto:"w_skip1" "w_nak" (rx_push_partial nop) ]
        ]
      @ List.init 5 ~f:(fun k -> skip (k + 1))
      @ [ (* the turnaround after the ACK, then the host takes SWDIO back and stops *)
          loc "nak_trn" [ edge ~goto:"nak_fin" (always |> after ((2 * hp) - 1)) (nop |> set clk true |> reset 0) ]
        ; loc "nak_fin" [ slow_fall ~goto:"nak" "nak_fin" (nop |> set dio false) ]
        ; loc "nak" ~irq:true []
        ]
  }
;;

(** SWD bus monitor (Check): samples [dio] on each rising edge of [clk] and follows the
    transactions. RX FIFO, per transaction: the request byte (the host checks its
    parity), then for OK the 4 data bytes and a byte whose bit 7 is the data parity bit
    (the host checks it), or for WAIT / FAULT one byte with the ACK in bits 5-7. The
    engine checks: a Stop bit of 1 is not a request (a line reset or the JTAG-to-SWD
    sequence: wait for a 0); Park must be 1; the ACK must be OK, WAIT or FAULT (no
    answer, 1 1 1, is what a target does with a bad request). A failed check is a rising
    edge no edge takes: UNEXPECTED. Policy recover: set the recover location to 0. Start
    it with the bus idle (SWDIO low at the rises) or anywhere in a line reset. *)
let swd_monitor ~clk ~dio =
  let shift = nop |> rx ~pin:dio Rx_op.shift_lsb in
  let r ?(lvl = fun g -> g) ~goto a = edge ~goto (always |> rises clk |> lvl) a in
  let hi = pin_hi dio
  and lo = pin_lo dio in
  let fall name = edge ~goto:name (always |> falls clk) nop in
  let per name edges = loc name ~watch:(bit clk) ~policy:Policy.recover (edges @ [ fall name ]) in
  let per_nf name edges = loc name ~watch:(bit clk) ~policy:Policy.recover edges in
  let bytes p ~last =
    List.init 4 ~f:(fun k ->
      let name = Printf.sprintf "%s_d%d" p k in
      let next = if k = 3 then last else Printf.sprintf "%s_d%d" p (k + 1) in
      per_nf
        name
        [ edge ~goto:next (always |> falls clk |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> cnt Cnt_op.load8)
        ; fall name
        ; r ~goto:name (shift |> cnt Cnt_op.dec)
        ])
  in
  (* the request after RnW, then turnaround and ACK, for path [p] *)
  let req p ~ok =
    let n s = p ^ "_" ^ s in
    [ per (n "a2") [ r ~goto:(n "a3") shift ]
    ; per (n "a3") [ r ~goto:(n "par") shift ]
    ; per (n "par") [ r ~goto:(n "stop") shift ]
    ; per (n "stop") [ r ~lvl:lo ~goto:(n "park") shift; r ~lvl:hi ~goto:"m_lr" nop ]
    ; per (n "park") [ r ~lvl:hi ~goto:(n "trn") shift ]
    ; per_nf (n "trn") [ edge ~goto:(n "trn") (always |> falls clk) (nop |> rx Rx_op.push); r ~goto:(n "k0") nop ]
    ; per (n "k0") [ r ~lvl:hi ~goto:(n "k1ok") shift; r ~lvl:lo ~goto:(n "k1x") shift ]
    ; per (n "k1ok") [ r ~lvl:lo ~goto:(n "k2ok") shift ]
    ; per (n "k1x") [ r ~lvl:hi ~goto:"k2w" shift; r ~lvl:lo ~goto:"k2f" shift ]
    ; per (n "k2ok") [ r ~lvl:lo ~goto:ok (shift |> cnt Cnt_op.load8) ]
    ]
  in
  { name = "swd_monitor"
  ; locs =
      [ per "m_idle" [ r ~lvl:lo ~goto:"m_idle" nop; r ~lvl:hi ~goto:"q_ap" shift ]
      ; per "q_ap" [ r ~goto:"q_rnw" shift ]
      ; per "q_rnw" [ r ~lvl:hi ~goto:"r_a2" shift; r ~lvl:lo ~goto:"w_a2" shift ]
      ; per "m_lr" [ r ~lvl:hi ~goto:"m_lr" nop; r ~lvl:lo ~goto:"m_idle" nop ]
      ; per "k2w" [ r ~lvl:lo ~goto:"ack_end" shift ]
      ; per "k2f" [ r ~lvl:hi ~goto:"ack_end" shift ]
      ; per_nf "ack_end" [ edge ~goto:"ack_t" (always |> falls clk) (rx_push_partial nop) ]
      ; per "ack_t" [ r ~goto:"m_idle" nop ]
      ]
      @ req "r" ~ok:"r_d0"
      @ bytes "r" ~last:"r_dpar"
      @ [ per_nf "r_dpar" [ r ~goto:"r_end" shift; fall "r_dpar" ]
        ; per_nf "r_end" [ edge ~goto:"r_tl" (always |> falls clk) (rx_push_partial nop) ]
        ; per "r_tl" [ r ~goto:"m_idle" nop ]
        ]
      @ req "w" ~ok:"w_dtrn"
      @ [ per "w_dtrn" [ r ~goto:"w_d0" (nop |> cnt Cnt_op.load8) ] ]
      @ bytes "w" ~last:"w_dpar"
      @ [ per_nf "w_dpar" [ r ~goto:"w_end" shift; fall "w_dpar" ]
        ; per_nf "w_end" [ edge ~goto:"m_idle" (always |> falls clk) (rx_push_partial nop) ]
        ]
  }
;;

(* ---- UART with a parity bit (8E1 / 8O1), using data flag 6 (the parity of rx_sr) ---- *)

(** UART transmitter with a parity bit: start, 8 data bits LSB first, parity ([odd] or
    even), stop; [n] cycles per bit. The parity bit comes from flag 6: at the middle of
    each bit the spec shifts its own pin into [rx_sr], so after bit 7 [rx_sr] holds the
    data byte and flag 6 is its parity. The pin must read back what the engine drives
    (push-pull or open-drain with a pull-up). *)
let uart_tx_parity ~odd ~pin ~n =
  let half = (n / 2) - 1 in
  let par_one = if odd then not_flag Flag.rx_parity else flag Flag.rx_parity in
  { name = (if odd then "uart_tx_8o1" else "uart_tx_8e1")
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set pin true)
          [ edge
              ~goto:"data"
              (always |> not_flag Flag.tx_empty)
              (nop |> set pin false |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0)
          ]
      ; loc
          "data"
          [ (* the middle of bit 7 (all data bits sent): shift it in, then the parity *)
            edge ~goto:"b7" (always |> at half |> flag Flag.cnt_zero) (nop |> rx ~pin Rx_op.shift_lsb)
          ; edge ~goto:"data" (always |> at half) (nop |> rx ~pin Rx_op.shift_lsb)
          ; edge
              ~goto:"data"
              (always |> at (n - 1))
              (nop |> send_bit pin |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0)
          ]
      ; loc
          "b7"
          [ edge ~goto:"par" (always |> at (n - 1) |> par_one) (nop |> set pin true |> reset 0)
          ; edge ~goto:"par" (always |> at (n - 1)) (nop |> set pin false |> reset 0)
          ]
      ; loc "par" [ edge ~goto:"stop" (always |> at (n - 1)) (nop |> set pin true |> reset 0) ]
      ; loc
          "stop"
          ~accepting:true
          [ edge
              ~goto:"data"
              (always |> at (n - 1) |> not_flag Flag.tx_empty)
              (nop |> set pin false |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0)
          ; edge ~goto:"idle" (always |> at (n - 1)) nop
          ]
      ]
  }
;;

(** UART receiver and line monitor with a parity bit (8E1 / 8O1): the same spec in
    Drive and Check. Bits are sampled at their centres; at the parity bit's centre the
    spec moves to "par" (without resetting the clock), which takes the bit only if it
    matches flag 6 (the parity of the 8 data bits in [rx_sr]): a parity error is a
    TIMEOUT in "par", a low stop bit a TIMEOUT in "stop". A glitch inside the start bit
    is UNEXPECTED. Policy recover: set the recover location to 0. *)
let uart_rx_parity ~odd ~pin ~n =
  let half = (n / 2) - 1 in
  let ok_hi, ok_lo =
    if odd then not_flag Flag.rx_parity, flag Flag.rx_parity else flag Flag.rx_parity, not_flag Flag.rx_parity
  in
  { name = (if odd then "uart_rx_8o1" else "uart_rx_8e1")
  ; locs =
      [ loc "idle" ~policy:Policy.recover [ edge ~goto:"start" (always |> falls pin) (nop |> reset 0) ]
      ; loc
          "start"
          ~inv:(0, half)
          ~watch:(bit pin)
          ~policy:Policy.recover
          [ edge ~goto:"data" (always |> pin_lo pin |> at half) (nop |> reset 0 |> cnt Cnt_op.load8) ]
      ; loc
          "data"
          ~inv:(0, n - 1)
          ~policy:Policy.recover
          [ edge ~goto:"par" (always |> at (n - 1) |> flag Flag.cnt_zero) nop
          ; edge
              ~goto:"data"
              (always |> at (n - 1) |> not_flag Flag.cnt_zero)
              (nop |> rx ~pin Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0)
          ]
      ; (* entered 5 cycles after the parity bit's centre (the clock was not reset), and
           judged at once: the bound is the first EVAL cycle, so a wrong bit cannot be
           taken later when the line rises for the stop bit *)
        loc
          "par"
          ~inv:(0, n + 4)
          ~policy:Policy.recover
          [ edge ~goto:"stop" (always |> pin_hi pin |> ok_hi) nop
          ; edge ~goto:"stop" (always |> pin_lo pin |> ok_lo) nop
          ]
      ; loc
          "stop"
          ~inv:(0, (2 * n) - 1)
          ~policy:Policy.recover
          [ edge ~goto:"idle" (always |> at ((2 * n) - 1) |> pin_hi pin) (nop |> rx Rx_op.push) ]
      ]
  }
;;

(* ---- DMX512 (ANSI E1.11): a break, a mark after break, then 8N2 slots at 250 kbit/s ---- *)

(** DMX512 transmitter: when the TX FIFO has a byte, a break ([brk] cycles low), a mark
    after break ([mab] cycles high), then one 8N2 slot per TX FIFO byte (start, 8 data
    bits LSB first, 2 stop bits; [n] cycles per bit), the first byte being the start
    code. Between slots the line may stay marking (MTBS, allowed by E1.11): when the TX
    FIFO is empty at the end of a slot, the spec waits up to [mtbs] cycles for the next
    byte; after that the frame ends, and the next byte starts a new frame with a break.
    A slot the host marked as its packet's last (R3) ends the packet at once, so packets
    can be pushed back to back; an unmarked host ends a packet by pausing its pushes. *)
let dmx_tx ~pin ~n ~brk ~mab ~mtbs =
  let start_slot = nop |> set pin false |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0 in
  { name = "dmx_tx"
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set pin true)
          ~accepting:true
          [ edge ~goto:"brk" (always |> not_flag Flag.tx_empty) (nop |> set pin false |> reset 0) ]
      ; loc "brk" [ edge ~goto:"mab" (always |> at (brk - 1)) (nop |> set pin true |> reset 0) ]
      ; loc "mab" [ edge ~goto:"data" (always |> at (mab - 1)) start_slot ]
      ; loc
          "data"
          [ edge ~goto:"stop" (always |> at (n - 1) |> flag Flag.cnt_zero) (nop |> set pin true |> reset 0)
          ; edge
              ~goto:"data"
              (always |> at (n - 1))
              (nop |> send_bit pin |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0)
          ]
      ; loc
          "stop"
          [ (* a slot the host marked as its packet's last ends the packet (R3) *)
            edge ~goto:"idle" (always |> at ((2 * n) - 1) |> last_byte) nop
          ; edge ~goto:"data" (always |> at ((2 * n) - 1) |> not_flag Flag.tx_empty) start_slot
          ; edge ~goto:"mtbs" (always |> at ((2 * n) - 1)) (nop |> reset 0)
          ]
      ; loc
          "mtbs"
          ~accepting:true
          [ edge ~goto:"data" (always |> not_flag Flag.tx_empty) start_slot
          ; edge ~goto:"idle" (always |> at mtbs) nop
          ]
      ]
  }
;;

(** DMX512 receiver and line monitor (Drive or Check). Slots are sampled at their bit
    centres; a slot whose first stop bit is low is a break in progress, timed on clock 1
    from the start bit's fall: the line must rise no earlier than [brk_min] cycles after
    the fall (an earlier rise, a framing error or a short break, is UNEXPECTED), and the
    mark after break must last [mab_min] cycles (an earlier fall is UNEXPECTED). A low
    second stop bit is a TIMEOUT in "stop2". Each good slot, the start code first, is
    pushed to the RX FIFO. "mab" raises the IRQ on entry: the previous frame's slots are
    then all in the RX FIFO and the next frame's first slot is at least 11 bit times
    away. Start on an idle line or in a break. Policy recover: set the recover location
    to 0. *)
let dmx_rx ~pin ~n ~brk_min ~mab_min =
  let half = (n / 2) - 1 in
  let fall_start = nop |> reset 0 |> reset 1 in
  { name = "dmx_rx"
  ; locs =
      [ loc "gap" ~accepting:true ~policy:Policy.recover [ edge ~goto:"start" (always |> falls pin) fall_start ]
      ; loc
          "start"
          ~inv:(0, half)
          ~watch:(bit pin)
          ~policy:Policy.recover
          [ edge ~goto:"data" (always |> pin_lo pin |> at half) (nop |> reset 0 |> cnt Cnt_op.load8) ]
      ; loc
          "data"
          ~inv:(0, n - 1)
          ~policy:Policy.recover
          [ edge ~goto:"stop2" (always |> at (n - 1) |> flag Flag.cnt_zero |> pin_hi pin) (nop |> reset 0)
          ; edge ~goto:"brk" (always |> at (n - 1) |> flag Flag.cnt_zero) nop
          ; edge
              ~goto:"data"
              (always |> at (n - 1))
              (nop |> rx ~pin Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0)
          ]
      ; loc
          "stop2"
          ~inv:(0, n - 1)
          ~policy:Policy.recover
          [ edge ~goto:"gap" (always |> at (n - 1) |> pin_hi pin) (nop |> rx Rx_op.push) ]
      ; loc
          "brk"
          ~watch:(bit pin)
          ~policy:Policy.recover
          [ edge ~goto:"mab" (always |> rises pin |> after ~clk:1 (brk_min - 1)) (nop |> reset 0) ]
      ; loc
          "mab"
          ~watch:(bit pin)
          ~policy:Policy.recover
          ~irq:true
          [ edge ~goto:"start" (always |> falls pin |> after (mab_min - 1)) fall_start ]
      ]
  }
;;

(** The window value for an interval of [k] ticks after a clock reset. At /1 the clock
    reads v in the (v + 1)th cycle after its reset; at /N it reads v after v ticks, v * N
    cycles when the reset came on a tick-aligned cycle (any edge that fired on a window
    did) and up to N - 1 cycles fewer after a reset at a pin change (ENGINE.md,
    Prescaler) [Measured: test_nec.ml]. *)
let ticks ~prescale k = if prescale = Prescale.div1 then k - 1 else k

(* ---- NEC infrared remote control: pulse-distance code, all times multiples of 562.5 us ---- *)

(** NEC IR transmitter. [u] = clock ticks per 562.5 us (the [prescale] of every location
    applies). A frame: a 16u mark, an 8u space, 32 bits LSB first from four TX FIFO
    bytes (address, inverted address, command, inverted command, or 16-bit extended
    address and command: the host chooses), each a 1u mark then a 1u (0) or 3u (1)
    space, then a 1u stop mark and [gap]u of space before the next frame. Without
    [carrier] the pin is the demodulated receiver-module output (active low, idle high);
    with [carrier] (ticks per half period) the pin drives an IR LED (active high), each
    mark a 50 % duty square wave. Repeat codes are not sent. *)
let nec_tx ?carrier ?(prescale = Prescale.div1) ?(gap = 72) ~pin ~u () =
  let dclk = if Option.is_some carrier then 1 else 0 in
  let mark a =
    match carrier with
    | None -> a |> set pin false |> reset 0
    | Some _ -> a |> set pin true |> reset 0 |> reset 1
  in
  let space a = (if Option.is_some carrier then set pin false a else set pin true a) |> reset dclk in
  let at_ k g = g |> at ~clk:dclk (ticks ~prescale (k * u)) in
  let loc' ?entry ?accepting name edges = loc ?entry ?accepting ~prescale name edges in
  let mark_loc name edges =
    let toggles =
      match carrier with
      | None -> []
      | Some h ->
        [ edge ~goto:name (always |> at (ticks ~prescale h)) (nop |> set pin false)
        ; edge ~goto:name (always |> at (ticks ~prescale (2 * h))) (nop |> set pin true |> reset 0)
        ]
    in
    loc' name (edges @ toggles)
  in
  let bm k = Printf.sprintf "bm%d" k
  and sp0 k = Printf.sprintf "sp0_%d" k
  and sp1 k = Printf.sprintf "sp1_%d" k in
  let next_bit k units =
    if k < 3
    then
      [ edge ~goto:(bm (k + 1)) (always |> at_ units |> flag Flag.cnt_zero) (mark nop |> tx Tx_op.load |> cnt Cnt_op.load7)
      ; edge ~goto:(bm k) (always |> at_ units) (mark nop |> tx Tx_op.shift |> cnt Cnt_op.dec)
      ]
    else
      [ edge ~goto:"stop" (always |> at_ units |> flag Flag.cnt_zero) (mark nop)
      ; edge ~goto:(bm k) (always |> at_ units) (mark nop |> tx Tx_op.shift |> cnt Cnt_op.dec)
      ]
  in
  { name = "nec_tx"
  ; locs =
      [ loc'
          "idle"
          ~entry:(space nop)
          ~accepting:true
          [ edge ~goto:"lead" (always |> not_flag Flag.tx_empty) (mark nop |> tx Tx_op.load |> cnt Cnt_op.load7) ]
      ; mark_loc "lead" [ edge ~goto:"lsp" (always |> at_ 16) (space nop) ]
      ; loc' "lsp" [ edge ~goto:(bm 0) (always |> at_ 8) (mark nop) ]
      ]
      @ List.concat_map [ 0; 1; 2; 3 ] ~f:(fun k ->
        [ mark_loc
            (bm k)
            [ edge ~goto:(sp1 k) (always |> at_ 1 |> flag Flag.tx_bit) (space nop)
            ; edge ~goto:(sp0 k) (always |> at_ 1) (space nop)
            ]
        ; loc' (sp0 k) (next_bit k 1)
        ; loc' (sp1 k) (next_bit k 3)
        ])
      @ [ mark_loc "stop" [ edge ~goto:"gap" (always |> at_ 1) (space nop) ]
        ; loc' "gap" [ edge ~goto:"idle" (always |> at_ gap) nop ]
        ]
  }
;;

(** NEC IR receiver and monitor on the demodulated line (active low, idle high: a
    receiver module's output), Drive or Check. [u] ticks per 562.5 us, [tol] ticks of
    tolerance on every edge. Each mark and space must end within [tol] of its nominal
    length (an edge outside is UNEXPECTED, a missing one TIMEOUT); a bit is 0 when its
    space ends near 1u and 1 when the line is still high at 2u. Each of the four bytes
    is pushed to the RX FIFO, LSB first as sent; the host checks the inverted bytes. A
    repeat code (16u mark, 4u space, 1u mark) pushes nothing and raises the IRQ on entry
    to "rpt". Policy recover: set the recover location to 0.

    [inverse] (version 2, V3; [nec_rx_v2]): the chip compares each inverse byte with the byte before it (flag 13
    with [match8]) in a location of its own, "chk1" (the address) and "chk3" (the command); a wrong one is a
    TIMEOUT there. The pushes commit at the end of the frame, so the host sees whole checked frames only.
    [`Command] is for remotes with a 16-bit address, which send no inverse of it. *)
let nec_rx ?inverse ?(prescale = Prescale.div1) ?(idle = 10) ~pin ~u ~tol () =
  let checked k =
    match inverse with
    | None -> false
    | Some `Command -> k = 3
    | Some `All -> k = 1 || k = 3
  in
  let near k g = g |> window (ticks ~prescale ((k * u) - tol)) (ticks ~prescale ((k * u) + tol)) in
  let w ?irq ?inv name edges = loc ?irq ?inv name ~prescale ~watch:(bit pin) ~policy:Policy.recover edges in
  let bm k = Printf.sprintf "bm%d" k
  and bs k = Printf.sprintf "bs%d" k in
  let next k = if k < 3 then bm (k + 1) else "stop" in
  { name = (if Option.is_some inverse then "nec_rx_v2" else "nec_rx")
  ; locs =
      [ (* a leader only after [idle]u of high line, so that after a violation the rest
           of the frame is not taken for leaders: the clock restarts on entry (also by
           recovery) and at each rise *)
        loc
          "idle"
          ~prescale
          ~entry:(nop |> reset 0)
          ~accepting:true
          ~policy:Policy.recover
          [ edge ~goto:"lead" (always |> falls pin |> after (ticks ~prescale (idle * u))) (nop |> reset 0)
          ; edge ~goto:"idle" (always |> rises pin) (nop |> reset 0)
          ]
      ; w "lead" [ edge ~goto:"lsp" (always |> rises pin |> near 16) (nop |> reset 0) ]
      ; w
          "lsp"
          [ edge ~goto:(bm 0) (always |> falls pin |> near 8) (nop |> reset 0 |> cnt Cnt_op.load8)
          ; edge ~goto:"rpt" (always |> falls pin |> near 4) (nop |> reset 0)
          ]
      ; w "rpt" ~irq:true [ edge ~goto:"idle" (always |> rises pin |> near 1) nop ]
      ]
      @ List.concat_map [ 0; 1; 2; 3 ] ~f:(fun k ->
        [ (* entered at a mark's fall; a full byte moves on at once to the next byte's
             mark location (the clock keeps running from the fall) *)
          w
            (bm k)
            [ (if checked k
               then edge ~goto:(Printf.sprintf "chk%d" k) (always |> flag Flag.cnt_zero) nop
               else edge ~goto:(next k) (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> cnt Cnt_op.load8))
            ; edge ~goto:(bs k) (always |> rises pin |> near 1) (nop |> reset 0 |> reset 1)
            ]
        ; (* the 2u sample is a self-loop, not a move to another location: a fall that
             came during a FETCH would be judged by its age in cycles against a clock
             counting ticks. It is timed on clock 1 and resets it: at /N a window value
             lasts N cycles, and a self-loop would fire in each (ENGINE.md, Prescaler) *)
          w
            (bs k)
            ~inv:(0, ticks ~prescale ((3 * u) + tol))
            [ edge ~goto:(bm k) (always |> falls pin |> near 1) (nop |> rx ~pin Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0)
            ; edge
                ~goto:(bs k)
                (always |> at ~clk:1 (ticks ~prescale (2 * u)) |> pin_hi pin)
                (nop |> rx ~pin Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 1)
            ; edge ~goto:(bm k) (always |> falls pin |> near 3) (nop |> reset 0)
            ]
        ])
      @ [ w "stop"
            [ edge ~goto:"idle" (always |> rises pin |> near 1) (if Option.is_some inverse then rx_push_commit ~partial:true nop else nop) ]
        ]
      @ List.filter_map [ 1; 3 ] ~f:(fun k ->
        Option.some_if
          (checked k)
          (* in the mark that ends the byte: decided at once, or a TIMEOUT half a mark in *)
          (w
             (Printf.sprintf "chk%d" k)
             ~inv:(0, ticks ~prescale (u / 2))
             [ edge ~goto:(next k) (always |> flag Flag.match_inv) (nop |> rx Rx_op.push |> cnt Cnt_op.load8) ]))
  }
;;

let nec_rx_v2 = nec_rx ~inverse:`All
let nec_rx_v2_host = { Spec.Host.default with match8 = true; rx_commit = true }

(* ---- Wiegand (SIA AC-01): a 0 is a low pulse on D0, a 1 a low pulse on D1 ---- *)

(** Wiegand reader (Drive): sends [bits] bits MSB first from the TX FIFO (the host packs
    them left-aligned into ceil(bits/8) bytes), each a low pulse of [pw] cycles on [d0]
    (a 0) or [d1] (a 1), pulses [pi] cycles apart (fall to fall), then holds both lines
    high for [frame_gap] cycles. The first pulse comes [pi] cycles after the first byte
    arrives. Both lines open-drain with pull-ups. The parity bits are the host's. *)
let wiegand_tx ?(prescale = Prescale.div1) ~d0 ~d1 ~bits ~pw ~pi ~frame_gap () =
  let full = bits / 8
  and rem = bits % 8 in
  let loc' ?entry ?accepting name edges = loc ?entry ?accepting ~prescale name edges in
  let release a = a |> set d0 true |> set d1 true in
  (* a gap location: at [pi] from the last fall, a pulse on the line tx_bit selects *)
  let pulse_from name =
    [ edge ~goto:name (always |> at (ticks ~prescale pi) |> flag Flag.tx_bit) (nop |> set d1 false |> reset 0)
    ; edge ~goto:name (always |> at (ticks ~prescale pi)) (nop |> set d0 false |> reset 0)
    ]
  in
  let g k = Printf.sprintf "g%d" k
  and p k = Printf.sprintf "p%d" k
  and rg j = Printf.sprintf "rg%d" j
  and rp j = Printf.sprintf "rp%d" j in
  let after_byte k =
    (* where the last bit of full byte k goes *)
    if k + 1 < full then g (k + 1) else if rem > 0 then rg 0 else "end"
  in
  let byte_locs k =
    [ loc' (g k) (pulse_from (p k))
    ; loc'
        (p k)
        [ edge
            ~goto:(after_byte k)
            (always |> at (ticks ~prescale pw) |> flag Flag.cnt_zero)
            (if String.equal (after_byte k) "end"
             then release nop (* the last byte: no load, or it would take the next frame's *)
             else release nop |> tx Tx_op.load_rev |> cnt Cnt_op.load7)
        ; edge ~goto:(g k) (always |> at (ticks ~prescale pw)) (release nop |> tx Tx_op.shift |> cnt Cnt_op.dec)
        ]
    ]
  in
  let rem_locs j =
    [ loc' (rg j) (pulse_from (rp j))
    ; loc'
        (rp j)
        [ edge ~goto:(if j + 1 < rem then rg (j + 1) else "end") (always |> at (ticks ~prescale pw)) (release nop |> tx Tx_op.shift) ]
    ]
  in
  let first = if full > 0 then g 0 else rg 0 in
  { name = "wiegand_tx"
  ; locs =
      [ loc'
          "idle"
          ~entry:(release nop)
          ~accepting:true
          [ edge ~goto:first (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load_rev |> cnt Cnt_op.load7 |> reset 0) ]
      ]
      @ List.concat_map (List.init full ~f:Fn.id) ~f:byte_locs
      @ List.concat_map (List.init rem ~f:Fn.id) ~f:rem_locs
      @ [ loc' "end" [ edge ~goto:"idle" (always |> at (ticks ~prescale frame_gap)) nop ] ]
  }
;;

(** Wiegand panel receiver and monitor (Drive or Check). Each pulse's fall shifts the
    bit in MSB first (D0's level at the fall: 0 on a D0 pulse, 1 on a D1 pulse); every
    8 bits a byte goes to the RX FIFO. A pulse must last [pw_min] to [pw_max] cycles and
    falls must be at least [pi_min] cycles apart: an edge outside is UNEXPECTED, as is
    the other line falling during a pulse; a pulse that does not end is a TIMEOUT.
    [end_gap] cycles after the last fall the frame ends with a partial push: a frame that
    is not a multiple of 8 bits ends with a byte holding its last bits left-aligned (the
    rest 0), a frame of whole bytes ends with nothing more (R2). The host checks the
    parity bits. Policy recover: set the recover location to 0. *)
let wiegand_rx ?(prescale = Prescale.div1) ~d0 ~d1 ~pw_min ~pw_max ~pi_min ~end_gap () =
  let both = bit d0 lor bit d1 in
  let shift = nop |> rx ~pin:d0 Rx_op.shift_msb |> reset 0 in
  let w name edges = loc name ~prescale ~watch:both ~policy:Policy.recover edges in
  { name = "wiegand_rx"
  ; locs =
      [ loc
          "idle"
          ~prescale
          ~accepting:true
          ~policy:Policy.recover
          [ edge ~goto:"pl" (always |> falls d0) (shift |> cnt Cnt_op.load7)
          ; edge ~goto:"pl" (always |> falls d1) (shift |> cnt Cnt_op.load7)
          ]
      ; w
          "pl"
          [ edge ~goto:"gap" (always |> rises d0 |> window (ticks ~prescale pw_min) (ticks ~prescale pw_max)) nop
          ; edge ~goto:"gap" (always |> rises d1 |> window (ticks ~prescale pw_min) (ticks ~prescale pw_max)) nop
          ]
      ; w
          "gap"
          [ edge ~goto:"gap" (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> cnt Cnt_op.load8)
          ; edge ~goto:"pl" (always |> falls d0 |> after (ticks ~prescale pi_min)) (shift |> cnt Cnt_op.dec)
          ; edge ~goto:"pl" (always |> falls d1 |> after (ticks ~prescale pi_min)) (shift |> cnt Cnt_op.dec)
          ; edge ~goto:"idle" (always |> at (ticks ~prescale end_gap)) (rx_push_partial nop)
          ]
      ]
  }
;;

(* ---- MDIO (IEEE 802.3 Clause 22): management frames on MDC / MDIO, MSB first ---- *)

(** MDIO station (Drive): generates MDC ([hp] cycles per half period; clock 0 restarts
    at each fall, so a rise comes at [hp] and the next fall at [2 hp]) and runs one frame
    per command. The station changes MDIO after MDC falls; the PHY samples on rises. A
    command is the TX FIFO's first byte: 0x03 write, 0x01 read (bit 1 decides). Then
    two header bytes: 1 1 ST(01) OP P4 P3 / P2 P1 P0 R4 R3 R2 R1 R0 (the two leading
    ones extend the preamble so that the turnaround starts on a byte boundary). The
    spec sends 32 preamble ones, the header, then for a write the turnaround 10 and the
    two data bytes from the TX FIFO; for a read it releases MDIO for the turnaround and
    pushes the 16 bits sampled on MDC rises as two bytes (an absent PHY reads 0xFFFF
    through the pull-up). MDC stops low between frames. *)
let mdio_station ~mdc ~mdio ~hp =
  let rise_at = hp - 1
  and fall_at = (2 * hp) - 1 in
  let fall_self name a = edge ~goto:name (always |> at fall_at) (a |> set mdc false |> reset 0) in
  let rise_self name a = edge ~goto:name (always |> at rise_at) (a |> set mdc true) in
  let rise_to ?(g = Fn.id) goto a = edge ~goto (always |> at rise_at |> g) (a |> set mdc true) in
  let load = nop |> tx Tx_op.load_rev |> cnt Cnt_op.load8 in
  (* a byte location, entered at a rise with the byte in tx_sr (bit-reversed) and cnt 8:
     each fall puts the next bit out; the rise after the eighth moves on (and loads the
     next byte there, so that the following fall can send its first bit) *)
  let byte_loc name ~next ~next_a =
    loc
      name
      [ fall_self name (nop |> send_bit mdio |> tx Tx_op.shift |> cnt Cnt_op.dec)
      ; rise_to ~g:(flag Flag.cnt_zero) next next_a
      ; rise_self name nop
      ]
  in
  (* preamble: 8 ones per location; the first is entered between bits (cnt 7: its eighth
     rise moves on), the others at a rise (cnt 8: the rise after the eighth fall) *)
  let pre p k ~next ~next_a =
    let name = Printf.sprintf "%spre%d" p k in
    loc
      name
      [ fall_self name (nop |> set mdio true |> cnt Cnt_op.dec)
      ; rise_to ~g:(flag Flag.cnt_zero) next next_a
      ; rise_self name nop
      ]
  in
  let path p ~after_hdr =
    let n s = p ^ s in
    [ pre p 0 ~next:(n "pre1") ~next_a:(nop |> cnt Cnt_op.load8)
    ; pre p 1 ~next:(n "pre2") ~next_a:(nop |> cnt Cnt_op.load8)
    ; pre p 2 ~next:(n "pre3") ~next_a:(nop |> cnt Cnt_op.load8)
    ; pre p 3 ~next:(n "hA") ~next_a:load
    ; byte_loc (n "hA") ~next:(n "hB") ~next_a:load
    ; byte_loc (n "hB") ~next:after_hdr ~next_a:nop
    ]
  in
  { name = "mdio_station"
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set mdc false |> release mdio)
          ~accepting:true
          [ edge ~goto:"cmd" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load) ]
      ; loc "cmd" [ edge ~goto:"cmd2" always (nop |> tx Tx_op.shift) ]
      ; loc
          "cmd2"
          [ edge ~goto:"wpre0" (always |> flag Flag.tx_bit) (nop |> set mdio true |> cnt Cnt_op.load7 |> reset 0)
          ; edge ~goto:"rpre0" always (nop |> set mdio true |> cnt Cnt_op.load7 |> reset 0)
          ]
      ]
      @ path "w" ~after_hdr:"ta1"
      @ [ loc "ta1" [ fall_self "ta1" (nop |> set mdio true); rise_to "ta2" nop ]
        ; loc "ta2" [ fall_self "ta2" (nop |> set mdio false); rise_to "d0" load ]
        ; byte_loc "d0" ~next:"d1" ~next_a:load
        ; byte_loc "d1" ~next:"wend" ~next_a:nop
        ; loc "wend" [ edge ~goto:"idle" (always |> at fall_at) (nop |> set mdc false |> release mdio) ]
        ]
      @ path "r" ~after_hdr:"tz1"
      @ [ loc "tz1" [ fall_self "tz1" (nop |> release mdio); rise_to "tz2" nop ]
        ; loc "tz2" [ fall_self "tz2" nop; rise_to "r0" (nop |> cnt Cnt_op.load8) ]
        ]
      @ List.map [ "r0", "r1"; "r1", "idle" ] ~f:(fun (name, next) ->
        loc
          name
          [ edge
              ~goto:next
              (always |> at fall_at |> flag Flag.cnt_zero)
              (nop |> set mdc false |> rx Rx_op.push |> cnt Cnt_op.load8 |> reset 0)
          ; fall_self name nop
          ; rise_self name (nop |> rx ~pin:mdio Rx_op.shift_msb |> cnt Cnt_op.dec)
          ])
  }
;;

(** MDIO monitor (Check): samples MDIO on each MDC rise. 32 ones (a low bit restarts the
    count) then ST = 01 (00, Clause 45, is UNEXPECTED), an OP of 01 or 10 (flag 6 over
    the last preamble ones, ST and OP: 11 or 00 is UNEXPECTED at OP0's fall, in "opchk"), PHYAD and REGAD,
    a turnaround of 1 then 0 (written by the station on a write, Z then the PHY's 0 on a
    read: a 1 means no PHY answered, UNEXPECTED in "ta2"), 16 data bits. Pushes four
    bytes per frame: ST OP P4..P1 / P0 R4..R0 TA / D15..D8 / D7..D0. MDC must stay high
    and low at least [tmin] cycles (an earlier edge is UNEXPECTED). Policy recover: set
    the recover location to 0. *)
let mdio_monitor ~mdc ~mdio ~tmin =
  let rise ?(g = Fn.id) goto a = edge ~goto (always |> rises mdc |> after (tmin - 1) |> g) (a |> reset 1) in
  let fall ?(g = Fn.id) ?(a = nop) goto = edge ~goto (always |> falls mdc |> after ~clk:1 (tmin - 1) |> g) (a |> reset 0) in
  let w ?entry ?inv name edges = loc ?entry ?inv name ~watch:(bit mdc) ~policy:Policy.recover edges in
  let shift = nop |> rx ~pin:mdio Rx_op.shift_msb in
  let sd = shift |> cnt Cnt_op.dec in
  let pre k =
    let name = Printf.sprintf "pre%d" k in
    let next = if k < 3 then Printf.sprintf "pre%d" (k + 1) else "pz" in
    w
      name
      ?entry:(if k = 0 then Some (nop |> cnt Cnt_op.load7) else None)
      [ rise ~g:(pin_lo mdio) "pre0" (nop |> cnt Cnt_op.load7)
      ; rise ~g:(fun g -> g |> pin_hi mdio |> flag Flag.cnt_zero) next (shift |> cnt Cnt_op.load7)
      ; rise ~g:(pin_hi mdio) name sd
      ; fall name
      ]
  in
  let b2 j =
    let name = Printf.sprintf "b2_%d" j in
    w name [ rise (if j < 5 then Printf.sprintf "b2_%d" (j + 1) else "ta1") sd; fall name ]
  in
  let data name next ~load =
    w name [ fall ~g:(flag Flag.cnt_zero) ~a:(nop |> rx Rx_op.push |> cnt load) next; fall name; rise name sd ]
  in
  { name = "mdio_monitor"
  ; locs =
      List.init 4 ~f:pre
      @ [ w "pz" [ rise ~g:(pin_lo mdio) "st1" (shift |> cnt Cnt_op.load7); rise ~g:(pin_hi mdio) "pz" shift; fall "pz" ]
        ; w "st1" [ rise ~g:(pin_hi mdio) "op1" sd; fall "st1" ]
        ; w "op1" [ rise "op0" sd; fall "op1" ]
        ; w "op0" [ rise "opchk" sd; fall "op0" ]
        ; (* rx_sr = 1111 0 1 OP1 OP0: even parity exactly when OP is 01 or 10. Judged at
             OP0's fall, not at once: a move on at once would put the fall in the next
             location's FETCH, and its clock reset would come late (ENGINE.md) *)
          w "opchk" [ fall ~g:(not_flag Flag.rx_parity) "b1" ]
        ; w "b1" [ fall ~g:(flag Flag.cnt_zero) ~a:(nop |> rx Rx_op.push |> cnt Cnt_op.load8) "b2_0"; fall "b1"; rise "b1" sd ]
        ]
      @ List.init 6 ~f:b2
      @ [ w "ta1" [ rise ~g:(pin_hi mdio) "ta2" sd; fall "ta1" ]
        ; w "ta2" [ rise ~g:(pin_lo mdio) "d0" sd; fall "ta2" ]
        ; data "d0" "d1" ~load:Cnt_op.load8
        ; data "d1" "d2" ~load:Cnt_op.load8
        ; data "d2" "pre0" ~load:Cnt_op.load7
        ]
  }
;;

(* ---- I2S (Philips I2S bus): SCK, WS (0 left, 1 right), SD MSB first ---- *)

(** I2S controller-transmitter, 16-bit stereo (Drive): generates SCK ([hp] cycles per
    half period; clock 0 restarts at each fall) and WS, and sends four TX FIFO bytes per
    frame (left high, left low, right high, right low) MSB first. SD and WS change after
    SCK falls (the receiver samples on rises); WS changes one bit before each word's MSB,
    so it is already high for the left word's LSB and low for the right word's LSB. WS
    idles high; the first frame starts after one SCK period with WS high and one with WS
    low; SCK stops at the end of a frame whose last byte the host marked (R3), or when the
    TX FIFO is empty at the end of a frame. *)
let i2s_tx ~sck ~ws ~sd ~hp =
  let rise_at = hp - 1
  and fall_at = (2 * hp) - 1 in
  let load = nop |> tx Tx_op.load_rev |> cnt Cnt_op.load7 in
  let send = nop |> send_bit sd |> tx Tx_op.shift in
  (* a byte: entered at a rise with the byte loaded and cnt 7; seven falls send bits 7-1,
     the eighth (cnt 0) sends bit 0 (and turns WS for the last byte of a word) and moves
     to the byte's "x" location, whose rise loads the next byte *)
  let byte name ~last_ws =
    let x = name ^ "x" in
    [ loc
        name
        [ edge
            ~goto:x
            (always |> at fall_at |> flag Flag.cnt_zero)
            ((match last_ws with
              | None -> send
              | Some v -> send |> set ws v)
             |> set sck false
             |> reset 0)
        ; edge ~goto:name (always |> at fall_at) (send |> cnt Cnt_op.dec |> set sck false |> reset 0)
        ; edge ~goto:name (always |> at rise_at) (nop |> set sck true)
        ]
    ]
  in
  let x_to name next = loc (name ^ "x") [ edge ~goto:next (always |> at rise_at) (load |> set sck true) ] in
  { name = "i2s_tx"
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set sck false |> set ws true |> set sd false)
          ~accepting:true
          [ edge ~goto:"s0" (always |> not_flag Flag.tx_empty) (nop |> reset 0) ]
      ; (* one period with WS high, then one with WS low before the first MSB: a receiver
           locks on the WS change *)
        loc
          "s0"
          [ edge ~goto:"s0" (always |> at rise_at) (nop |> set sck true)
          ; edge ~goto:"s1" (always |> at fall_at) (nop |> set sck false |> set ws false |> reset 0)
          ]
      ; loc "s1" [ edge ~goto:"l0" (always |> at rise_at) (load |> set sck true) ]
      ]
      @ byte "l0" ~last_ws:None
      @ [ x_to "l0" "l1" ]
      @ byte "l1" ~last_ws:(Some true)
      @ [ x_to "l1" "r0" ]
      @ byte "r0" ~last_ws:None
      @ [ x_to "r0" "r1" ]
      @ byte "r1" ~last_ws:(Some false)
      @ [ loc
            "r1x"
            [ (* a frame whose last byte the host marked ends the stream (R3) *)
              edge ~goto:"stop" (always |> at rise_at |> last_byte) (nop |> set sck true)
            ; edge ~goto:"l0" (always |> at rise_at |> not_flag Flag.tx_empty) (load |> set sck true)
            ; edge ~goto:"stop" (always |> at rise_at) (nop |> set sck true)
            ]
        ; loc "stop" [ edge ~goto:"idle" (always |> at fall_at) (nop |> set sck false |> set sd false) ]
        ]
  }
;;

(** I2S receiver and monitor, 16-bit stereo (Drive or Check): samples SD on SCK rises and
    pushes four bytes per frame (left high, left low, right high, right low). It locks on
    the first rise that sees WS low after a rise that saw it high (that rise carries the
    right word's LSB); from then on WS must change exactly one bit before each MSB: a
    rise with the wrong WS level (a word shorter or longer than 16 bits) is UNEXPECTED.
    Policy recover: set the recover location to 0 (it locks again). *)
let i2s_rx ~sck ~ws ~sd =
  let w name edges = loc name ~watch:(bit sck) ~policy:Policy.recover edges in
  let rise ?(g = Fn.id) goto a = edge ~goto (always |> rises sck |> g) a in
  let fall ?(g = Fn.id) ?(a = nop) goto = edge ~goto (always |> falls sck |> g) a in
  let sd_ = nop |> rx ~pin:sd Rx_op.shift_msb |> cnt Cnt_op.dec in
  let push load = nop |> rx Rx_op.push |> cnt load in
  (* the first byte of a word: 8 bits with WS at [lvl] *)
  let first name ~lvl ~next =
    w name [ fall ~g:(flag Flag.cnt_zero) ~a:(push Cnt_op.load7) next; fall name; rise ~g:(lvl ws) name sd_ ]
  in
  (* the second byte: 7 bits with WS at [lvl], the LSB with WS at [other] *)
  let second name ~lvl ~other =
    w
      name
      [ rise ~g:(fun g -> g |> other ws |> flag Flag.cnt_zero) (name ^ "x") (nop |> rx ~pin:sd Rx_op.shift_msb)
      ; rise ~g:(fun g -> g |> lvl ws |> not_flag Flag.cnt_zero) name sd_
      ; fall name
      ]
  in
  { name = "i2s_rx"
  ; locs =
      [ loc "hunt" ~policy:Policy.recover [ rise ~g:(pin_hi ws) "hunt_hi" nop ]
      ; loc "hunt_hi" ~policy:Policy.recover [ rise ~g:(pin_lo ws) "l0" (nop |> cnt Cnt_op.load8); rise ~g:(pin_hi ws) "hunt_hi" nop ]
      ; first "l0" ~lvl:pin_lo ~next:"l1"
      ; second "l1" ~lvl:pin_lo ~other:pin_hi
      ; w "l1x" [ fall ~a:(push Cnt_op.load8) "r0" ]
      ; first "r0" ~lvl:pin_hi ~next:"r1"
      ; second "r1" ~lvl:pin_hi ~other:pin_lo
      ; w "r1x" [ fall ~a:(push Cnt_op.load8) "l0" ]
      ]
  }
;;

(* ---- SENT (SAE J2716): nibbles coded in the period between falling edges ---- *)

(** SENT transmitter (Drive, a sensor): [t] clock ticks per SENT tick ([prescale] for
    long ticks). Every pulse starts with a fall and is low for 5 ticks; a sync pulse
    lasts 56 ticks and a nibble pulse 12 + its value ticks, fall to fall. Each TX FIFO
    byte is two nibbles, high nibble first; a frame is a sync pulse and the nibbles of
    the bytes the host pushed together (status, data and CRC: the host computes the CRC).
    The value picks the period through a tree of 15 locations that read the nibble's
    bits during the low phase (one FETCH each, so 5 ticks must exceed 25 cycles), and one
    of 16 leaf locations times the period on clock 1. After a byte the host marked as its
    frame's last (R3), or when the TX FIFO is empty after a byte, the frame ends with a
    pause pulse of [pause] ticks; the next frame starts at the pause's end if the host
    has pushed one (frames can be pushed back to back when marked). *)
let sent_tx ?(prescale = Prescale.div1) ?(pause = 20) ~pin ~t () =
  let tk k = ticks ~prescale (k * t) in
  let loc' ?entry ?accepting name edges = loc ?entry ?accepting ~prescale name edges in
  let high_at_5 name = edge ~goto:name (always |> at ~clk:1 (tk 5)) (nop |> set pin true) in
  let start_frame = nop |> set pin false |> reset 1 |> tx Tx_op.load_rev |> cnt Cnt_op.load8 in
  let node prefix =
    let name = "n" ^ prefix in
    let child b = if String.length prefix = 3 then Printf.sprintf "v%d" (Int.of_string ("0b" ^ prefix ^ b)) else "n" ^ prefix ^ b in
    loc'
      name
      [ edge ~goto:(child "1") (always |> flag Flag.tx_bit) (nop |> tx Tx_op.shift |> cnt Cnt_op.dec)
      ; edge ~goto:(child "0") always (nop |> tx Tx_op.shift |> cnt Cnt_op.dec)
      ]
  in
  let prefixes = List.concat_map [ 0; 1; 2; 3 ] ~f:(fun d ->
    List.init (1 lsl d) ~f:(fun k -> String.init d ~f:(fun i -> if (k lsr (d - 1 - i)) land 1 = 1 then '1' else '0')))
  in
  let leaf v =
    let name = Printf.sprintf "v%d" v in
    loc'
      name
      [ high_at_5 name
      ; edge ~goto:"bytex" (always |> at ~clk:1 (tk (12 + v)) |> flag Flag.cnt_zero) (nop |> set pin false |> reset 1)
      ; edge ~goto:"n" (always |> at ~clk:1 (tk (12 + v))) (nop |> set pin false |> reset 1)
      ]
  in
  { name = "sent_tx"
  ; locs =
      [ loc' "idle" ~entry:(nop |> set pin true) ~accepting:true [ edge ~goto:"sync" (always |> not_flag Flag.tx_empty) start_frame ]
      ; loc' "sync" [ high_at_5 "sync"; edge ~goto:"n" (always |> at ~clk:1 (tk 56)) (nop |> set pin false |> reset 1) ]
      ]
      @ List.map prefixes ~f:node
      @ List.init 16 ~f:leaf
      @ [ loc'
            "bytex"
            [ (* the byte the host marked as its frame's last ends the frame (R3) *)
              edge ~goto:"pause" (always |> last_byte) nop
            ; edge ~goto:"n" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load_rev |> cnt Cnt_op.load8)
            ; edge ~goto:"pause" always nop
            ]
        ; loc'
            "pause"
            ~accepting:true
            [ high_at_5 "pause"
            ; edge ~goto:"sync" (always |> at ~clk:1 (tk pause) |> not_flag Flag.tx_empty) start_frame
            ; edge ~goto:"wait" (always |> at ~clk:1 (tk pause)) nop
            ]
        ; loc' "wait" ~accepting:true [ edge ~goto:"sync" (always |> not_flag Flag.tx_empty) start_frame ]
        ]
  }
;;

(** SENT monitor (Check): checks the timing of a sensor's frames against a tick of [t]
    clock ticks, [tol] clock ticks of tolerance on each period: a sync pulse of 56 ticks,
    [nibbles] nibble pulses of 12 to 27 ticks, then either the next sync pulse or a pause
    pulse (12 to 768 ticks) and a sync; every pulse low for at least 4 ticks. A period or
    low phase outside its window is UNEXPECTED (an early edge) or TIMEOUT (a late one).
    The nibble values are not decoded: the engine cannot turn a period into a value
    (ENGINE.md, Protocol limits). It locks on the first pulse of sync length without
    checking what comes before (also after a violation); from then on every pulse is
    checked. Policy recover: set the recover location to 0. *)
let sent_monitor ?(prescale = Prescale.div1) ?(nibbles = 8) ~pin ~t ~tol () =
  let tk k = ticks ~prescale (k * t) in
  let w name edges = loc name ~prescale ~watch:(bit pin) ~policy:Policy.recover edges in
  let low name ~max next = w name [ edge ~goto:next (always |> rises pin |> window (tk 4) (tk max)) nop ] in
  let per lo hi g = g |> falls pin |> window (ticks ~prescale ((lo * t) - tol)) (ticks ~prescale ((hi * t) + tol)) in
  let k_lo k = Printf.sprintf "k%d_lo" k
  and k_hi k = Printf.sprintf "k%d_hi" k in
  { name = "sent_monitor"
  ; locs =
      [ (* hunt (start and recovery): lock on the first pulse in the sync window, quietly *)
        loc "hunt" ~prescale ~accepting:true ~policy:Policy.recover [ edge ~goto:"h_lo" (always |> falls pin) (nop |> reset 0) ]
      ; loc "h_lo" ~prescale ~policy:Policy.recover [ edge ~goto:"h_hi" (always |> rises pin) nop ]
      ; loc
          "h_hi"
          ~prescale
          ~policy:Policy.recover
          [ edge ~goto:(k_lo 0) (always |> per 56 56) (nop |> reset 0); edge ~goto:"h_lo" (always |> falls pin) (nop |> reset 0) ]
      ; low "s_lo" ~max:56 "s_hi"
      ; w "s_hi" [ edge ~goto:(k_lo 0) (always |> per 56 56) (nop |> reset 0) ]
      ]
      @ List.concat_map (List.init nibbles ~f:Fn.id) ~f:(fun k ->
        [ low (k_lo k) ~max:27 (k_hi k)
        ; w (k_hi k) [ edge ~goto:(if k + 1 < nibbles then k_lo (k + 1) else "x_lo") (always |> per 12 27) (nop |> reset 0) ]
        ])
      @ [ low "x_lo" ~max:768 "x_hi"
        ; (* the pulse after the last nibble: a sync (a new frame) or a pause *)
          w
            "x_hi"
            [ edge ~goto:(k_lo 0) (always |> per 56 56) (nop |> reset 0)
            ; edge ~goto:"s_lo" (always |> per 12 768) (nop |> reset 0)
            ]
        ]
  }
;;

(* ---- HDLC (ISO/IEC 13239): flags 0x7E, zero insertion after five ones, CRC-16 FCS ---- *)

(** HDLC lane settings (host CSRs) for a synchronous line clocked on [clk]: NRZ, LSB
    first, a 0 inserted after five ones, CRC-16 x^16 + x^12 + x^5 + 1 from all ones,
    sent inverted (the FCS). TX changes data on clock falls, RX samples on rises. RX
    uses the CRC residual 0x1D0F (the X.25 good-frame residue 0xF0B8, bit-reversed:
    the lane's register runs in wire order) [Measured: test_hdlc.ml against a
    byte-wise X.25 CRC]. [frame_bits] is the TX frame's data bits (8 per byte, address
    to information); RX takes up to 65535. *)
let hdlc_lane_cfg ~dir ~clk ~data ~frame_bits : int Layout.Lane_cfg.t =
  { dir
  ; div_int = 4
  ; div_frac = 0
  ; clk_pin_en = 1
  ; clk_pin = clk
  ; clk_edge = (if dir = 0 then 1 else 0)
  ; code = Layout.Code.nrz
  ; stuff = 2
  ; stuff_len = 5
  ; poly = 0x1021 lsl 16
  ; init = 0xFFFF lsl 16
  ; crc_width = (if dir = 0 then 16 else 0)
  ; crc_inv = 1
  ; sync = (if dir = 0 then 0 else 0x1D0F)
  ; sync_mask = (if dir = 0 then 0 else 0xFFFF)
  ; data_pin = data
  ; lsb_first = 1
  ; readback = 0
  ; frame_bits
  ; skip = 0
  ; len_en = 0
  ; len_pos = 0
  ; len_max = 0
  ; crc_resid = dir
  ; ck_en = 0; cpol = 0; cpha = 0; samp_lane = 0; samp_dly = 0; align = 0
  }
;;

let hdlc_flag_bits = [ 0; 1; 1; 1; 1; 1; 1; 0 ] (* 0x7E, LSB first *)

(** HDLC transmitter on lane 0 (Drive), clocked by the line clock [clk] (from the DCE):
    the pin [txd] must be "lane 0 AND engine" (pin source). On a clock fall with the TX
    FIFO not empty the engine sends the opening flag; on the flag's last bit it starts
    the lane (GO, then CRC), and from the next fall the lane sends the frame's bytes with
    zero insertion and the FCS; when the lane is done the engine sends the closing flag
    and the line idles at 1. The host sets the lane's [frame_bits] before each frame.
    The closing flag's first bit comes two cycles after the fall (the lane's done flag is
    registered); the line is sampled at the rise, half a bit later. Needs keep_chg (CSR
    0x2D bit 0, ENGINE.md, Kept changes): the closing flag waits on the fall and the done
    flag, which turns true a cycle after it. *)
let hdlc_tx ?lane:(l = 0) ~clk ~txd () =
  let bitloc name k next ~final =
    loc name [ edge ~goto:next (always |> falls clk) (final (nop |> set txd (List.nth_exn hdlc_flag_bits k = 1))) ]
  in
  let flag_locs p ~last_goto ~last_a =
    List.init 7 ~f:(fun i ->
      let k = i + 1 in
      let name = Printf.sprintf "%s%d" p k in
      if k < 7 then bitloc name k (Printf.sprintf "%s%d" p (k + 1)) ~final:Fn.id else bitloc name k last_goto ~final:last_a)
  in
  { name = "hdlc_tx"
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set txd true)
          ~accepting:true
          [ edge ~goto:"arm_tx" (always |> not_flag Flag.tx_empty) nop ]
      ; (* with keep_chg a fall from before the byte would be kept: wait for the byte here,
           then for a fall in a location entered after it (ENGINE.md, Kept changes) *)
        loc "arm_tx" [ edge ~goto:"f1" (always |> falls clk) (nop |> set txd false) ]
      ]
      @ flag_locs "f" ~last_goto:"arm" ~last_a:(fun a -> a |> lane (Lane_cmd.go l))
      @ [ loc "arm" [ edge ~goto:"frame" always (nop |> lane (Lane_cmd.crc l)) ]
        ; loc "frame" [ edge ~goto:"run" (always |> falls clk) (nop |> set txd true) ]
        ; (* the lane goes done at the fall after its last CRC bit, seen a cycle later;
             with keep_chg (CSR 0x2D bit 0, M1) that fall is kept, so the closing flag
             starts one cycle after it, on the fall and the done flag (the line is sampled
             at the rise) *)
          loc
            "run"
            [ edge ~goto:"c1" (always |> falls clk |> flag (Flag.lane_done l)) (nop |> set txd false) ]
        ]
      @ flag_locs "c" ~last_goto:"cend" ~last_a:Fn.id
      @ [ loc "cend" [ edge ~goto:"idle" (always |> falls clk) (nop |> set txd true) ] ]
  }
;;

(** HDLC receiver and monitor on lane 0 (RX, Drive or Check), clocked by [clk]: the engine
    finds an opening flag on clock rises and starts the lane at its last bit; the lane
    removes inserted zeros and pushes the frame's bytes (address to FCS) to the RX FIFO.
    Six ones stop the lane (a stuffing error); the next bit decides: a 0 completes a
    closing flag, a 1 is an abort (discarded quietly, back to the hunt). After a closing
    flag a frame of at least 8 bits is "good" if the FCS residual holds, else "bad" (a
    TIMEOUT); both raise the IRQ on entry, as does "abort", so the host can take the
    frame from the RX FIFO. The closing flag's last 0 starts the lane for the next frame
    (flags may be shared), and flags repeated between frames are taken in stride.
    Policy recover: set the recover location to "run0" (index 8), so the frame after a
    bad one is still received. *)
let hdlc_rx ?lane:(l = 0) ~clk ~rxd () =
  let rise ?(g = Fn.id) goto a = edge ~goto (always |> rises clk |> g) a in
  let ones k = Printf.sprintf "o%d" k in
  let go = nop |> lane (Lane_cmd.go l) |> cnt Cnt_op.load7 in
  let r ?irq ?inv name edges = loc ?irq ?inv name ~policy:Policy.recover edges in
  { name = "hdlc_rx"
  ; locs =
      [ r "hunt" [ rise ~g:(pin_lo rxd) "z" nop; rise ~g:(pin_hi rxd) "hunt" nop ]
      ; r "z" [ rise ~g:(pin_lo rxd) "z" nop; rise ~g:(pin_hi rxd) (ones 1) nop ]
      ]
      @ List.init 5 ~f:(fun i ->
        let k = i + 1 in
        r (ones k) [ rise ~g:(pin_hi rxd) (ones (k + 1)) nop; rise ~g:(pin_lo rxd) "z" nop ])
      @ [ (* six ones: a 0 completes the flag (start the lane), a 1 is an abort or idle *)
          r (ones 6) [ rise ~g:(pin_lo rxd) "run0" go; rise ~g:(pin_hi rxd) "hunt" nop ]
        ; (* the first 8 bits: six ones here (the lane stops) are a repeated flag *)
          r
            "run0"
            [ edge ~goto:(ones 6) (always |> flag (Flag.lane_error l)) nop
            ; rise ~g:(flag Flag.cnt_zero) "run1" nop
            ; rise "run0" (nop |> cnt Cnt_op.dec)
            ]
        ; r "run1" [ edge ~goto:"end" (always |> flag (Flag.lane_error l)) nop ]
        ; r
            "end"
            [ rise ~g:(fun g -> g |> pin_lo rxd |> flag (Flag.lane_crc_ok l)) "good" go
            ; rise ~g:(pin_lo rxd) "bad" (go |> reset 0)
            ; rise ~g:(pin_hi rxd) "abort" nop
            ]
        ; r "good" ~irq:true [ edge ~goto:"run0" always nop ]
        ; (* no edge: a TIMEOUT at the first EVAL cycle, then the recovery into run0 *)
          r "bad" ~irq:true ~inv:(0, 5) []
        ; r "abort" ~irq:true [ edge ~goto:"hunt" always nop ]
        ]
  }
;;

(* ---- DALI (IEC 62386-101): bi-phase (Manchester) at 1200 bit/s, Te = 416.67 us ---- *)

(** DALI control device, forward frames (Drive; WO-4.2 held-out, 2026-12-07). [u] = clock
    ticks per half bit Te (the [prescale] of every location applies). The line is the
    logic-level bus (idle high, low = bus active). A frame: a start bit (1), 16 bits MSB
    first from two TX FIFO bytes (address, then data), each bit a Te at the inverse level
    and a Te at the bit's level (a 1 rises in its middle, a 0 falls), then the line high:
    the stop condition, [gap]u (at least 4) before the next frame starts. A backward frame
    from the gear is not received (see [dali_monitor]). *)
let dali_tx ?(prescale = Prescale.div1) ?(gap = 22) ~pin ~u () =
  let at_ k g = g |> at (ticks ~prescale (k * u)) in
  let l ?entry ?accepting name edges = loc ?entry ?accepting ~prescale name edges in
  let half v a = a |> set pin v |> reset 0 in
  let first_half k = (* choose the next bit's first half from tx_sr[0] *)
    [ edge ~goto:(Printf.sprintf "one%d" k) (always |> at_ 1 |> flag Flag.tx_bit) (half false nop)
    ; edge ~goto:(Printf.sprintf "zero%d" k) (always |> at_ 1) (half true nop)
    ]
  in
  (* the first half of a bit of byte k; the second half is the bit's level. On the last
     bit of byte 0 the next byte is loaded already (the second half does not read tx_sr) *)
  let bit_loc k v =
    let name = Printf.sprintf "%s%d" (if v then "one" else "zero") k in
    let second = half v nop in
    l
      name
      [ (if k = 0
         then edge ~goto:"mid1" (always |> at_ 1 |> flag Flag.cnt_zero) (second |> tx Tx_op.load_rev |> cnt Cnt_op.load7)
         else edge ~goto:"last" (always |> at_ 1 |> flag Flag.cnt_zero) second)
      ; edge ~goto:(Printf.sprintf "mid%d" k) (always |> at_ 1) (second |> tx Tx_op.shift |> cnt Cnt_op.dec)
      ]
  in
  { name = "dali_tx"
  ; locs =
      [ l
          "idle"
          ~entry:(nop |> set pin true)
          ~accepting:true
          [ edge ~goto:"start" (always |> not_flag Flag.tx_empty) (half false nop |> tx Tx_op.load_rev |> cnt Cnt_op.load7) ]
      ; l "start" [ edge ~goto:"start2" (always |> at_ 1) (half true nop) ]
      ; l "start2" (first_half 0)
      ; bit_loc 0 true
      ; bit_loc 0 false
      ; l "mid0" (first_half 0)
      ; bit_loc 1 true
      ; bit_loc 1 false
      ; l "mid1" (first_half 1)
      ; (* the end of the last bit: the line goes high (a 1 is high already) *)
        l "last" [ edge ~goto:"stop" (always |> at_ 1) (half true nop) ]
      ; l "stop" [ edge ~goto:"idle" (always |> at_ gap) nop ]
      ]
  }
;;

(** DALI bus monitor (Check, or a control device's receiver in Drive), forward (16-bit)
    and backward (8-bit) frames. [u] ticks per Te, [tol] ticks of tolerance on every
    edge: a change is expected 1 Te (a bit boundary or a middle) or 2 Te (two middles)
    after the last middle, within [tol]; outside is UNEXPECTED, a missing one TIMEOUT.
    Each byte is pushed to the RX FIFO as it completes, MSB first; the IRQ rises when a
    frame's stop condition has lasted [4u - tol] (a change before that is UNEXPECTED). A
    frame that stops after 8 bits is a backward frame (one byte). A frame is accepted
    only after the line has been high for 4 Te (at power-up and after a violation).
    Policy recover: set the recover location to 0. *)
let dali_monitor ?(prescale = Prescale.div1) ~pin ~u ~tol () =
  let near k g = g |> window (ticks ~prescale ((k * u) - tol)) (ticks ~prescale ((k * u) + tol)) in
  let past k g = g |> at (ticks ~prescale ((k * u) + tol + 1)) in
  let shift = nop |> rx ~pin Rx_op.shift_msb |> cnt Cnt_op.dec |> reset 0 in
  let w ?irq ?inv ?accepting name edges =
    loc ?irq ?inv ?accepting name ~prescale ~watch:(bit pin) ~policy:Policy.recover edges
  in
  let inv k = 0, ticks ~prescale ((k * u) + tol) in
  (* after a middle ("m"), or after a bit boundary ("b") *)
  let m ?(first = []) ~full ~next name b =
    w
      name
      ~inv:(inv (if List.is_empty first then 2 else 3))
      ([ edge ~goto:full (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> cnt Cnt_op.load8)
       ; edge ~goto:b (always |> changes pin |> near 1) (nop |> reset 0)
       ; edge ~goto:next (always |> changes pin |> near 2) shift
       ]
       @ first)
  in
  let b ?(first = []) ~next name =
    w name ~inv:(inv (if List.is_empty first then 1 else 2)) ([ edge ~goto:next (always |> changes pin |> near 1) shift ] @ first)
  in
  let stop_now = nop |> reset 0 in
  { name = "dali_monitor"
  ; locs =
      [ loc
          "idle"
          ~prescale
          ~entry:(nop |> reset 0)
          ~accepting:true
          ~policy:Policy.recover
          [ edge ~goto:"start" (always |> falls pin |> after (ticks ~prescale (4 * u))) (nop |> reset 0)
          ; edge ~goto:"idle" (always |> rises pin) (nop |> reset 0)
          ]
      ; w "ready" ~irq:true ~accepting:true [ edge ~goto:"start" (always |> falls pin) (nop |> reset 0) ]
      ; w "start" ~inv:(inv 1) [ edge ~goto:"m1" (always |> rises pin |> near 1) (nop |> reset 0 |> cnt Cnt_op.load8) ]
      ; m ~full:"m2f" ~next:"m1" "m1" "b1"
      ; b ~next:"m1" "b1"
      ; (* the first bit of the second byte, or the stop condition of a backward frame *)
        m ~full:"m2f" ~next:"m2" "m2f" "b2f" ~first:[ edge ~goto:"stop" (always |> past 2 |> pin_hi pin) stop_now ]
      ; b ~next:"m2" "b2f" ~first:[ edge ~goto:"stop" (always |> past 1 |> pin_hi pin) stop_now ]
      ; m ~full:"end" ~next:"m2" "m2" "b2"
      ; b ~next:"m2" "b2"
      ; (* the last middle: a 0 rises at the end of its bit, a 1 is high already *)
        w
          "end"
          ~inv:(inv 1)
          [ edge ~goto:"stop" (always |> rises pin |> near 1) stop_now
          ; edge ~goto:"stop" (always |> at (ticks ~prescale u) |> pin_hi pin) stop_now
          ]
      ; w "stop" [ edge ~goto:"ready" (always |> at (ticks ~prescale ((4 * u) - tol))) nop ]
      ]
  }
;;

(* ---- SDI-12 (v1.4): 1200 bit/s, 7E1, negative logic on one line, break-initiated ---- *)

(** SDI-12 data recorder (Drive; WO-4.2 held-out, 2026-12-07). [u] = clock ticks per bit
    (833.33 us; the [prescale] of every location applies), [brk] ticks of break, [mark]
    ticks of marking after it, [resp] ticks within which the sensor's first start bit
    must come after the command's last stop bit, [gap] ticks after a response
    character's stop-bit centre within which the next start bit must come (or the
    response has ended). Negative logic: the line idles low (marking, a 1), a start bit
    is high. The host does the character coding: each TX FIFO byte is a 7-bit character
    with its even parity bit in bit 7, inverted (so that the line levels come straight
    from tx_sr); the command is the TX FIFO bytes up to the first pause. Each response
    character is pushed to the RX FIFO as received: inverted, parity in bit 7 (the even
    parity is checked: an error is a TIMEOUT in "rpar"); the IRQ rises when the response
    has ended. No response is a TIMEOUT in "wait". [lf] (version 2; [sdi12_recorder_v2]): the
    response ends at its LF, found by flag 15 with [match8], not after a pause; one with no LF is a
    TIMEOUT in "rgap". *)
let sdi12_recorder ?(lf = false) ?(prescale = Prescale.div1) ~pin ~u ~brk ~mark ~resp ~gap () =
  let tk k = ticks ~prescale k in
  let half = tk (u / 2) in
  let l ?entry ?inv ?accepting ?irq ?watch name edges =
    loc ?entry ?inv ?accepting ?irq ?watch ~policy:Policy.recover ~prescale name edges
  in
  let start_bit = nop |> set pin true |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0 in
  { name = (if lf then "sdi12_recorder_v2" else "sdi12_recorder")
  ; locs =
      [ l "idle" ~entry:(nop |> set pin false) ~accepting:true
          [ edge ~goto:"brk" (always |> not_flag Flag.tx_empty) (nop |> set pin true |> reset 0) ]
      ; l "brk" [ edge ~goto:"mrk" (always |> at (tk brk)) (nop |> set pin false |> reset 0) ]
      ; l "mrk" [ edge ~goto:"data" (always |> at (tk mark)) start_bit ]
      ; l
          "data"
          [ edge ~goto:"stop" (always |> at (tk u) |> flag Flag.cnt_zero) (nop |> set pin false |> reset 0)
          ; edge ~goto:"data" (always |> at (tk u)) (nop |> send_bit pin |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0)
          ]
      ; l
          "stop"
          [ edge ~goto:"data" (always |> at (tk u) |> not_flag Flag.tx_empty) start_bit
          ; edge ~goto:"wait" (always |> at (tk u)) (nop |> release pin |> reset 0)
          ]
      ; l "wait" ~inv:(0, tk resp) ~watch:(bit pin) [ edge ~goto:"rstart" (always |> rises pin) (nop |> reset 0) ]
      ; l "rstart" ~inv:(0, half) ~watch:(bit pin)
          [ edge ~goto:"rdata" (always |> pin_hi pin |> at half) (nop |> reset 0 |> cnt Cnt_op.load8) ]
      ; l
          "rdata"
          ~inv:(0, tk u)
          [ edge ~goto:"rpar" (always |> at (tk u) |> flag Flag.cnt_zero) nop
          ; edge ~goto:"rdata" (always |> at (tk u)) (nop |> rx ~pin Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0)
          ]
      ; (* at the stop bit's centre (the clock not reset): judged at once *)
        l "rpar" ~inv:(0, tk u + 1)
          [ edge ~goto:"rgap" (always |> pin_lo pin |> not_flag Flag.rx_parity) (nop |> rx Rx_op.push |> reset 0) ]
      ; (if lf
         then
           l "rgap" ~inv:(0, tk gap) ~watch:(bit pin)
             [ edge ~goto:"done" (always |> flag Flag.match_b) nop; edge ~goto:"rstart" (always |> rises pin) (nop |> reset 0) ]
         else
           l "rgap" ~watch:(bit pin)
             [ edge ~goto:"rstart" (always |> rises pin |> window 0 (tk gap)) (nop |> reset 0)
             ; edge ~goto:"done" (always |> at (tk gap + 1)) nop
             ])
      ; l "done" ~irq:true [ edge ~goto:"idle" always nop ]
      ]
  }
;;

(** V3: the response's LF, as the recorder stores it: inverted, its even parity bit 0. *)
let sdi12_recorder_v2 = sdi12_recorder ~lf:true
let sdi12_recorder_v2_host = { Spec.Host.default with match8 = true; match_b = 0xFF lxor 0x0A }

(** SDI-12 line monitor (Check). The same character timing as [sdi12_recorder]; a
    transaction is a break of at least [brk_min] ticks (a fall after 9.5 bits and before
    that is UNEXPECTED; a shorter high run is a character outside a transaction, ignored),
    marking of at least [mark_min] (an earlier start bit is UNEXPECTED), the command's
    characters, each start bit within [gap] ticks of the previous stop-bit centre (else
    a TIMEOUT in "cgap"), up to '!' (found by flag 7: set [match_addr] to 0x6F, the
    inverted '!' with its parity, shifted down a bit), then the sensor's first start bit
    within [resp] ticks (else a TIMEOUT in "rwait"), and the response characters until a
    pause longer than [gap]: then the IRQ. Every character is pushed (inverted, parity
    in bit 7; a parity error or a high stop bit is a TIMEOUT in "cpar" / "rpar"). Policy
    recover: set the recover location to 0. *)
let sdi12_monitor ?(prescale = Prescale.div1) ~pin ~u ~brk_min ~mark_min ~resp ~gap () =
  let tk k = ticks ~prescale k in
  let half = tk (u / 2) in
  let l ?entry ?inv ?accepting ?irq ?watch name edges =
    loc ?entry ?inv ?accepting ?irq ?watch ~policy:Policy.recover ~prescale name edges
  in
  (* a character: start bit check, 8 bits (7 data, parity), the stop bit with parity *)
  let char p ~after =
    [ l (p ^ "start") ~inv:(0, half) ~watch:(bit pin)
        [ edge ~goto:(p ^ "data") (always |> pin_hi pin |> at half) (nop |> reset 0 |> cnt Cnt_op.load8) ]
    ; l
        (p ^ "data")
        ~inv:(0, tk u)
        [ edge ~goto:(p ^ "par") (always |> at (tk u) |> flag Flag.cnt_zero) nop
        ; edge ~goto:(p ^ "data") (always |> at (tk u)) (nop |> rx ~pin Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0)
        ]
    ; l (p ^ "par") ~inv:(0, tk u + 1)
        [ edge ~goto:after (always |> pin_lo pin |> not_flag Flag.rx_parity) (nop |> rx Rx_op.push |> reset 0) ]
    ]
  in
  { name = "sdi12_monitor"
  ; locs =
      [ l "idle" ~accepting:true [ edge ~goto:"brk" (always |> rises pin) (nop |> reset 0) ]
      ; (* a high run of up to 9.5 bits is a character's (seen out of a transaction, for
           instance after a violation): back to idle; a longer one shorter than a break is
           UNEXPECTED *)
        l
          "brk"
          ~watch:(bit pin)
          [ edge ~goto:"mrk" (always |> falls pin |> after (tk brk_min)) (nop |> reset 0)
          ; edge ~goto:"idle" (always |> falls pin |> window 0 (tk ((19 * u) / 2))) nop
          ]
      ; l "mrk" ~watch:(bit pin) [ edge ~goto:"cstart" (always |> rises pin |> after (tk mark_min)) (nop |> reset 0) ]
      ]
      @ char "c" ~after:"cstop"
      @ [ l "cstop" [ edge ~goto:"rwait" (always |> flag Flag.addr_match) nop; edge ~goto:"cgap" always nop ]
        ; l "cgap" ~inv:(0, tk gap) ~watch:(bit pin) [ edge ~goto:"cstart" (always |> rises pin) (nop |> reset 0) ]
        ; l "rwait" ~inv:(0, tk resp) ~watch:(bit pin) [ edge ~goto:"rstart" (always |> rises pin) (nop |> reset 0) ]
        ]
      @ char "r" ~after:"rgap"
      @ [ l "rgap" ~watch:(bit pin)
            [ edge ~goto:"rstart" (always |> rises pin |> window 0 (tk gap)) (nop |> reset 0)
            ; edge ~goto:"done" (always |> at (tk gap + 1)) nop
            ]
        ; l "done" ~irq:true [ edge ~goto:"idle" always nop ]
        ]
  }
;;

(** SDI-12 line monitor with the byte compares (version 2, V3; Check): [sdi12_monitor]'s break, marking and
    character timing in 9 locations, not 14. One copy of the character serves command and response: after each
    character '!' (flag 7) opens the response window, LF (flag 15) ends the transaction, anything else needs the next
    start bit within [gap]. So a response with no LF is a TIMEOUT in "gap" (binary packets need [sdi12_monitor]), and
    after a '!' inside a response the next character may come as late as [resp]. With [rx_inv] the FIFO holds the
    characters as they are, parity in bit 7. Policy recover: set the recover location to 0. *)
let sdi12_monitor_v2 ?(prescale = Prescale.div1) ~pin ~u ~brk_min ~mark_min ~resp ~gap () =
  let tk k = ticks ~prescale k in
  let half = tk (u / 2) in
  let l ?inv name edges = loc ?inv ~watch:(bit pin) ~policy:Policy.recover ~prescale name edges in
  let next_start = edge ~goto:"start" (always |> rises pin) (nop |> reset 0) in
  { name = "sdi12_monitor_v2"
  ; locs =
      [ loc "idle" ~policy:Policy.recover ~prescale ~accepting:true [ edge ~goto:"brk" (always |> rises pin) (nop |> reset 0) ]
      ; l "brk"
          [ edge ~goto:"mrk" (always |> falls pin |> after (tk brk_min)) (nop |> reset 0)
          ; edge ~goto:"idle" (always |> falls pin |> window 0 (tk ((19 * u) / 2))) nop
          ]
      ; l "mrk" [ edge ~goto:"start" (always |> rises pin |> after (tk mark_min)) (nop |> reset 0) ]
      ; l "start" ~inv:(0, half) [ edge ~goto:"data" (always |> pin_hi pin |> at half) (nop |> reset 0 |> cnt Cnt_op.load8) ]
      ; loc "data" ~policy:Policy.recover ~prescale ~inv:(0, tk u)
          [ edge ~goto:"par" (always |> at (tk u) |> flag Flag.cnt_zero) nop
          ; edge ~goto:"data" (always |> at (tk u)) (nop |> rx ~pin Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0)
          ]
      ; loc "par" ~policy:Policy.recover ~prescale ~inv:(0, tk u + 1)
          [ edge ~goto:"gap" (always |> pin_lo pin |> not_flag Flag.rx_parity) (nop |> rx Rx_op.push |> reset 0) ]
      ; l "gap" ~inv:(0, tk gap)
          [ edge ~goto:"rwait" (always |> flag Flag.match_a) nop; edge ~goto:"done" (always |> flag Flag.match_b) nop; next_start ]
      ; l "rwait" ~inv:(0, tk resp) [ next_start ]
      ; loc "done" ~policy:Policy.recover ~prescale ~irq:true [ edge ~goto:"idle" always nop ]
      ]
  }
;;

(** '!' and LF with their even parity bits (both 0). *)
let sdi12_monitor_v2_host = { Spec.Host.default with rx_inv = true; match8 = true; match_a = Char.to_int '!'; match_b = 0x0A }

(* ---- DShot600 (ESC throttle): 16-bit frames, pulse-width bits at 600 kbit/s ---- *)

(** DShot ESC command source (Drive; WO-4.2 held-out, 2026-12-07). Frames of two TX FIFO
    bytes MSB first (11-bit throttle, telemetry request, 4-bit CRC: the host's), each bit
    a high pulse of [t0h] (0) or [t1h] (1) cycles in a bit period of [period] cycles;
    the host marks each frame's second byte (TX address bit 15, R3), and after it the line
    stays low for [gap] cycles before the next frame. Frames can be pushed back to back.
    The bit structure is [ws2812_tx]'s. *)
let dshot_tx ~pin ~t0h ~t1h ~period ~gap =
  let b k = Printf.sprintf "b%d" k in
  let fall k =
    [ edge ~goto:(b k) (always |> at (t0h - 1) |> not_flag Flag.tx_bit) (nop |> set pin false)
    ; edge ~goto:(b k) (always |> at (t1h - 1) |> flag Flag.tx_bit) (nop |> set pin false)
    ]
  in
  let first = nop |> set pin true |> tx Tx_op.load_rev |> reset 0 in
  let rise_next k =
    if k < 7
    then [ edge ~goto:(b (k + 1)) (always |> at (period - 1)) (nop |> set pin true |> tx Tx_op.shift |> reset 0) ]
    else
      [ edge ~goto:"gap" (always |> at (period - 1) |> last_byte) (nop |> reset 0)
      ; edge ~goto:(b 0) (always |> at (period - 1)) first
      ]
  in
  { name = "dshot_tx"
  ; locs =
      [ loc "idle" ~entry:(nop |> set pin false) ~accepting:true [ edge ~goto:(b 0) (always |> not_flag Flag.tx_empty) first ] ]
      @ List.init 8 ~f:(fun k -> loc (b k) (fall k @ rise_next k))
      @ [ loc
            "gap"
            [ edge ~goto:(b 0) (always |> at (gap - 1) |> not_flag Flag.tx_empty) first
            ; edge ~goto:"idle" (always |> at (gap - 1)) nop
            ]
        ]
  }
;;

(** Lane settings for [dshot_monitor]: an NRZ RX lane that resynchronises at every edge
    and samples [div_int / 2] cycles after the last one (half a bit after a rise, while a
    1 is still high; half a bit after a 0's fall, before the next rise), 16 bits MSB first
    into two RX FIFO bytes, and the CRC in residual mode: DShot's CRC (the XOR of the
    three nibbles of throttle and telemetry bit) is the remainder mod x^4 + 1, so the 16
    bits leave 0. *)
let dshot_lane_cfg ~pin ~period : int Layout.Lane_cfg.t =
  { dir = 1
  ; div_int = period
  ; div_frac = 0
  ; clk_pin_en = 0
  ; clk_pin = 0
  ; clk_edge = 0
  ; code = Layout.Code.nrz
  ; stuff = 0
  ; stuff_len = 0
  ; poly = 0x1 lsl 28
  ; init = 0
  ; crc_width = 0
  ; crc_inv = 0
  ; sync = 0
  ; sync_mask = 0xF000
  ; data_pin = pin
  ; lsb_first = 0
  ; readback = 0
  ; frame_bits = 16
  ; skip = 0
  ; len_en = 0
  ; len_pos = 0
  ; len_max = 0
  ; crc_resid = 1
  ; ck_en = 0; cpol = 0; cpha = 0; samp_lane = 0; samp_dly = 0; align = 0
  }
;;

(** DShot line monitor (Check, with RX lane [l] set by [dshot_lane_cfg]): every high pulse
    must end within [tol] cycles of [t0h] or [t1h] (else UNEXPECTED, or TIMEOUT when it
    does not end), each rise [pmin] to [pmax] cycles after the previous one; the lane
    decodes the 16 bits into the RX FIFO, and a frame whose CRC does not check is a
    TIMEOUT in "bad"; after a frame the line must stay low for [gap_min] cycles (an
    earlier rise is UNEXPECTED), then the IRQ rises. Policy recover: set the recover
    location to 0. *)
let dshot_monitor ?lane:(l = 0) ~pin ~t0h ~t1h ~tol ~pmin ~pmax ~gap_min () =
  let fall_in t g = g |> falls pin |> window (t - tol - 1) (t + tol - 1) in
  let w ?irq ?inv ?accepting name edges =
    loc ?irq ?inv ?accepting name ~watch:(bit pin) ~policy:Policy.recover edges
  in
  let go = nop |> lane (Lane_cmd.go l) in
  { name = "dshot_monitor"
  ; locs =
      [ (* entry actions cannot command a lane: GO is on the edge into "wait" / "ready" *)
        loc
          "idle"
          ~entry:(nop |> reset 0)
          ~policy:Policy.recover
          [ (* after a violation (and at start) the line must be low for [gap_min] first, so
               that the rest of a bad frame is not taken for a new one *)
            edge ~goto:"wait" (always |> at (gap_min - 1) |> pin_lo pin) go
          ; edge ~goto:"idle" (always |> changes pin) (nop |> reset 0)
          ]
      ; w "wait" ~accepting:true [ edge ~goto:"hi" (always |> rises pin) (nop |> reset 0) ]
      ; w "hi" ~inv:(0, t1h + tol - 1) [ edge ~goto:"lo" (always |> fall_in t0h) nop; edge ~goto:"lo" (always |> fall_in t1h) nop ]
      ; w
          "lo"
          ~inv:(0, pmax - 1)
          [ edge ~goto:"end" (always |> flag (Flag.lane_done l)) (nop |> reset 0)
          ; edge ~goto:"hi" (always |> rises pin |> window (pmin - 1) (pmax - 1)) (nop |> reset 0)
          ]
      ; w "end" [ edge ~goto:"gap" (always |> flag (Flag.lane_crc_ok l)) nop; edge ~goto:"bad" always nop ]
      ; w "bad" ~inv:(0, 0) []
      ; w "gap" [ edge ~goto:"ready" (always |> at (gap_min - 1)) go ]
      ; w "ready" ~irq:true ~accepting:true [ edge ~goto:"hi" (always |> rises pin) (nop |> reset 0) ]
      ]
  }
;;

(* ---- Philips RC-5 infrared: 14 bi-phase bits, half bit 889 us, 36 kHz carrier ---- *)

(** RC-5 transmitter, demodulated output (Drive; WO-4.2 held-out, 2026-12-07): the line a
    receiver module would give (active low, idle high), [u] ticks per half bit. A frame
    is 14 bits MSB first, each a half bit high and a half bit low for a 1 (the burst in
    the second half), the reverse for a 0. The host packs 7 bits per TX FIFO byte in bits
    7..1 (bit 0 unused): S1 S2 T A4 A3 A2 A1, then A0 C5 .. C0; after a frame the line
    stays high for [gap] half bits (a held key repeats every 128 half bits: the host
    pushes the frame again with the toggle bit unchanged). The bit counter loads 7 or 8
    only, so the first bit of each byte takes an extra decrement. *)
let rc5_tx_gen ~v2 ?(prescale = Prescale.div1) ?(gap = 100) ~pin ~u () =
  let at_ k g = g |> at (ticks ~prescale (k * u)) in
  let l ?entry ?accepting name edges = loc ?entry ?accepting ~prescale name edges in
  let half v a = a |> set pin v |> reset 0 in
  (* the first half of the next bit, from tx_sr[0]: a 1 is high first *)
  let choose ?(g = Fn.id) ?(extra = Fn.id) k =
    [ edge ~goto:(Printf.sprintf "one%d" k) (always |> g |> flag Flag.tx_bit) (half true nop |> extra)
    ; edge ~goto:(Printf.sprintf "zero%d" k) (always |> g) (half false nop |> extra)
    ]
  in
  let dec a = a |> cnt Cnt_op.dec in
  (* v2 (R6): the counter loads cnt_a = 6, so a byte's first bit needs no extra decrement *)
  let load a = a |> tx Tx_op.load_rev |> cnt (if v2 then Cnt_op.load_a else Cnt_op.load7) in
  let next_byte = if v2 then "mid1" else "first1" in
  let bit_loc k v =
    let second = half (not v) nop in
    l
      (Printf.sprintf "%s%d" (if v then "one" else "zero") k)
      [ (if k = 0
         then edge ~goto:next_byte (always |> at_ 1 |> flag Flag.cnt_zero) (load second)
         else edge ~goto:"last" (always |> at_ 1 |> flag Flag.cnt_zero) second)
      ; edge ~goto:(Printf.sprintf "mid%d" k) (always |> at_ 1) (second |> tx Tx_op.shift |> dec)
      ]
  in
  { name = (if v2 then "rc5_tx_v2" else "rc5_tx")
  ; locs =
      [ l "idle" ~entry:(nop |> set pin true) ~accepting:true
          [ edge ~goto:"first0" (always |> not_flag Flag.tx_empty) (load nop) ]
      ; (* S1's first half starts here, at once (the line was high: a 1's first half) *)
        l "first0" (if v2 then choose 0 else choose ~extra:dec 0)
      ; bit_loc 0 true
      ; bit_loc 0 false
      ; l "mid0" (choose ~g:(at_ 1) 0)
      ]
      @ (if v2 then [] else [ l "first1" (choose ~g:(at_ 1) ~extra:dec 1) ])
      @ [ bit_loc 1 true
      ; bit_loc 1 false
      ; l "mid1" (choose ~g:(at_ 1) 1)
      ; l "last" [ edge ~goto:"gap" (always |> at_ 1) (half true nop) ]
      ; l "gap" [ edge ~goto:"idle" (always |> at_ gap) nop ]
      ]
  }
;;

let rc5_tx ?prescale ?gap ~pin ~u () = rc5_tx_gen ~v2:false ?prescale ?gap ~pin ~u ()

(** RC-5 transmitter v2 (R6, 2026-12-11): as [rc5_tx], with the counter loading cnt_a = 6
    for a 7-bit byte. *)
let rc5_tx_v2 ?prescale ?gap ~pin ~u () = rc5_tx_gen ~v2:true ?prescale ?gap ~pin ~u ()

let rc5_tx_v2_host = { Spec.Host.default with cnt_a = 6 }

(** RC-5 receiver and monitor on the demodulated line (Check, or a receiver in Drive).
    [u] ticks per half bit, [tol] ticks of tolerance per edge. A frame starts at S1's
    middle (the first fall after [idle] half bits of high line); from each middle a change
    must come 1 (a boundary) or 2 (the next middle) half bits later, within [tol] (else
    UNEXPECTED, or TIMEOUT when missing). Clock 1 runs from S1's middle: the frame's end
    is seen 28 half bits plus [tol] after it whatever the last bit, so a frame of 13 or 15
    bits ends outside [28u + tol +- 2 tol] and is a TIMEOUT in "chk" or in "short". The 13
    bits after S1 are pushed MSB first, inverted (a 1 is low after its middle): S2 T A4 ..
    A0 C5, then C4 .. C0 in bits 7..3 (R2 partial push); the IRQ rises per frame.
    Policy recover: set the recover location to 0. *)
let rc5_monitor_gen ~v2 ?(prescale = Prescale.div1) ?(idle = 10) ~pin ~u ~tol () =
  let tk k = ticks ~prescale k in
  let near k g = g |> window (tk ((k * u) - tol)) (tk ((k * u) + tol)) in
  let past k g = g |> at (tk ((k * u) + tol + 1)) in
  let shift = nop |> rx ~pin Rx_op.shift_msb |> cnt Cnt_op.dec |> reset 0 in
  let w ?irq ?inv name edges = loc ?irq ?inv name ~prescale ~watch:(bit pin) ~policy:Policy.recover edges in
  let inv k = 0, tk ((k * u) + tol) in
  let fin = (28 * u) + tol + 1 in
  { name = (if v2 then "rc5_monitor_v2" else "rc5_monitor")
  ; locs =
      [ loc
          "idle"
          ~prescale
          ~entry:(nop |> reset 0)
          ~accepting:true
          ~policy:Policy.recover
          [ edge ~goto:"m1" (always |> falls pin |> after (tk (idle * u))) (nop |> reset 0 |> reset 1 |> cnt Cnt_op.load8)
          ; edge ~goto:"idle" (always |> rises pin) (nop |> reset 0)
          ]
      ; w
          "m1"
          ~inv:(inv 2)
          [ edge ~goto:"m2" (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> cnt Cnt_op.load8)
          ; edge ~goto:"b1" (always |> changes pin |> near 1) (nop |> reset 0)
          ; edge ~goto:"m1" (always |> changes pin |> near 2) shift
          ]
      ; w "b1" ~inv:(inv 1) [ edge ~goto:"m1" (always |> changes pin |> near 1) shift ]
      ; (* the second byte: the frame ends where no change comes (the line high) *)
        w
          "m2"
          ~inv:(inv 3)
          [ edge ~goto:"b2" (always |> changes pin |> near 1) (nop |> reset 0)
          ; edge ~goto:"m2" (always |> changes pin |> near 2) shift
          ; edge ~goto:"chk" (always |> past 2 |> pin_hi pin) nop
          ]
      ; w
          "b2"
          ~inv:(inv 2)
          [ edge ~goto:"m2" (always |> changes pin |> near 1) shift; edge ~goto:"chk" (always |> past 1 |> pin_hi pin) nop ]
      ; w
          "chk"
          ~inv:(1, tk (fin + (2 * tol)))
          [ edge ~goto:"done" (always |> window ~clk:1 (tk (fin - (2 * tol))) (tk (fin + (2 * tol)))) (if v2 then rx_push_commit ~partial:true nop else rx_push_partial nop)
          ; edge ~goto:"short" (always |> window ~clk:1 0 (tk (fin - (2 * tol)) - 1)) nop
          ]
      ; w "short" ~inv:(0, 0) []
      ; w "done" ~irq:true [ edge ~goto:"idle" always nop ]
      ]
  }
;;

let rc5_monitor ?prescale ?idle ~pin ~u ~tol () = rc5_monitor_gen ~v2:false ?prescale ?idle ~pin ~u ~tol ()

(** RC-5 monitor v2 (R5, 2026-12-11): the last push commits the frame, so a frame cut short
    or of the wrong length leaves no byte in the RX FIFO. Host: rx_commit. *)
let rc5_monitor_v2 ?prescale ?idle ~pin ~u ~tol () = rc5_monitor_gen ~v2:true ?prescale ?idle ~pin ~u ~tol ()

(** Host configuration of the monitors whose only change is the frame commit (R5). *)
let commit_host = { Spec.Host.default with rx_commit = true }

(* ---- Sony SIRC infrared: pulse-width code, T = 600 us, 12 / 15 / 20 bits LSB first ---- *)

(* SIRC frames as TX FIFO / RX FIFO bytes, LSB first: the first byte holds the 7 command
   bits and address bit 0, the rest follow: 12 bits = 8 + 4, 15 = 8 + 7, 20 = 8 + 8 + 4.
   The bit counter loads 7 or 8 only, so a 4-bit byte also counts its other edge and a
   7-bit byte (transmitter) takes one extra decrement on its first mark. *)
let sirc_bytes bits =
  match bits with
  | 12 -> [ `Eight; `Four ]
  | 15 -> [ `Eight; `Seven ]
  | 20 -> [ `Eight; `Eight; `Four ]
  | _ -> raise_s [%message "SIRC frames have 12, 15 or 20 bits" (bits : int)]
;;

(** Sony SIRC transmitter, demodulated output (Drive; WO-4.2 held-out, 2026-12-07): the
    line a receiver module gives (active low, idle high), [u] ticks per T = 600 us. A
    frame: a 4T mark, a T space, then [bits] bits LSB first from the TX FIFO bytes (see
    [sirc_bytes]), each a mark of 2T (1) or T (0) and a T space; frames start [period]T
    apart (75T = 45 ms), timed on clock 1. *)
let sirc_tx_gen ~v2 ?(prescale = Prescale.div1) ?(period = 75) ~bits ~pin ~u () =
  let kinds = sirc_bytes bits in
  let nb = List.length kinds in
  let at_ ?clk k g = g |> at ?clk (ticks ~prescale (k * u)) in
  let l ?entry ?accepting name edges = loc ?entry ?accepting ~prescale name edges in
  let mark a = a |> set pin false |> reset 0
  and space a = a |> set pin true |> reset 0 in
  let mk k = Printf.sprintf "mk%d" k
  and sp k = Printf.sprintf "sp%d" k in
  let dec a = a |> cnt Cnt_op.dec in
  let byte_locs k kind =
    let mark_end ?(g = Fn.id) a = [ edge ~goto:(sp k) (always |> g |> at_ 2 |> flag Flag.tx_bit) a; edge ~goto:(sp k) (always |> g |> at_ 1 |> not_flag Flag.tx_bit) a ] in
    let next =
      if k < nb - 1
      then (
        (* v2 (R6): the last byte's count (its bits less 1) is cnt_b *)
        let cnt_load = if v2 && k + 1 = nb - 1 then Cnt_op.load_b else Cnt_op.load7 in
        edge ~goto:(match List.nth_exn kinds (k + 1) with `Seven when not v2 -> "mkf" | _ -> mk (k + 1)) (always |> at_ 1 |> flag Flag.cnt_zero) (mark nop |> tx Tx_op.load |> cnt cnt_load))
      else edge ~goto:"gap" (always |> at_ 1 |> flag Flag.cnt_zero) nop
    in
    let space_end = [ next; edge ~goto:(mk k) (always |> at_ 1) (mark nop |> tx Tx_op.shift |> dec) ] in
    match kind with
    | `Four | `Seven when v2 -> [ l (mk k) (mark_end (space nop)); l (sp k) space_end ]
    | `Eight -> [ l (mk k) (mark_end (space nop)); l (sp k) space_end ]
    | `Four -> [ l (mk k) (mark_end (space nop |> dec)); l (sp k) space_end ]
    | `Seven -> [ l "mkf" (mark_end (space nop |> dec)); l (mk k) (mark_end (space nop)); l (sp k) space_end ]
  in
  { name = Printf.sprintf "sirc%d_tx%s" bits (if v2 then "_v2" else "")
  ; locs =
      [ l "idle" ~entry:(nop |> set pin true) ~accepting:true
          [ edge ~goto:"lead" (always |> not_flag Flag.tx_empty) (mark nop |> reset 1 |> tx Tx_op.load |> cnt Cnt_op.load7) ]
      ; l "lead" [ edge ~goto:"lsp" (always |> at_ 4) (space nop) ]
      ; l "lsp" [ edge ~goto:(mk 0) (always |> at_ 1) (mark nop) ]
      ]
      @ List.concat (List.mapi kinds ~f:byte_locs)
      @ [ l "gap" [ edge ~goto:"idle" (always |> at_ ~clk:1 period) (space nop) ] ]
  }
;;

let sirc_tx ?prescale ?period ~bits ~pin ~u () = sirc_tx_gen ~v2:false ?prescale ?period ~bits ~pin ~u ()

(** SIRC transmitter v2 (R6, 2026-12-11): the last byte's 4 or 7 bits are counted as they
    are, cnt_b = bits - 1, with no double decrement and no extra location. *)
let sirc_tx_v2 ?prescale ?period ~bits ~pin ~u () = sirc_tx_gen ~v2:true ?prescale ?period ~bits ~pin ~u ()

(* the bits of a SIRC frame's last byte *)
let sirc_last bits = match List.last_exn (sirc_bytes bits) with `Four -> 4 | `Seven -> 7 | `Eight -> 8
let sirc_tx_v2_host ~bits = { Spec.Host.default with cnt_b = sirc_last bits - 1 }

(** Sony SIRC receiver and monitor on the demodulated line (Check, or a receiver in
    Drive), [bits] bits. [u] ticks per T, [tol] ticks of tolerance per edge. The leader
    must be a 4T mark and a T space, each bit's mark T or 2T and its space T, within
    [tol] (an edge outside is UNEXPECTED, a missing one TIMEOUT). A bit is sampled 1.5T
    into its mark: low there is a 1. The bytes of [sirc_bytes] are pushed LSB first,
    inverted (a 1 is low at the sample), the last one with the R2 partial push (right-
    aligned); a frame with another number of bits is a TIMEOUT in the last space; the IRQ
    rises per frame. A leader is taken only after [idle] T of high line. Policy recover:
    set the recover location to 0. *)
let sirc_monitor_gen ~v2 ?(prescale = Prescale.div1) ?(idle = 10) ~bits ~pin ~u ~tol () =
  let kinds = sirc_bytes bits in
  let nb = List.length kinds in
  let tk k = ticks ~prescale k in
  let near k g = g |> window (tk ((k * u) - tol)) (tk ((k * u) + tol)) in
  let w ?irq ?inv name edges = loc ?irq ?inv name ~prescale ~watch:(bit pin) ~policy:Policy.recover edges in
  let mk k = Printf.sprintf "mk%d" k
  and mk1 k = Printf.sprintf "mk1_%d" k
  and sp k = Printf.sprintf "sp%d" k in
  (* v2 (R6): cnt_a is the last byte's bit count *)
  let load kind = cnt (match kind with `Seven -> Cnt_op.load7 | `Four when v2 -> Cnt_op.load_a | _ -> Cnt_op.load8) in
  let shift = nop |> rx ~pin Rx_op.shift_lsb |> cnt Cnt_op.dec in
  let byte_locs k kind =
    let fall_dec a = match kind with `Four when not v2 -> a |> cnt Cnt_op.dec | _ -> a in
    let last = k = nb - 1 in
    [ w
        (mk k)
        ~inv:(0, tk ((2 * u) + tol))
        [ edge ~goto:(sp k) (always |> rises pin |> near 1) (shift |> reset 0)
        ; edge ~goto:(mk1 k) (always |> at (tk ((3 * u) / 2)) |> pin_lo pin) shift
        ]
    ; w (mk1 k) ~inv:(0, tk ((2 * u) + tol)) [ edge ~goto:(sp k) (always |> rises pin |> near 2) (nop |> reset 0) ]
    ; w
        (sp k)
        ~inv:(0, tk (u + tol + 1))
        ((if last
          then []
          else
            [ edge ~goto:(sp (k + 1)) (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> load (List.nth_exn kinds (k + 1))) ])
         @ [ edge ~goto:(mk k) (always |> falls pin |> near 1) (fall_dec (nop |> reset 0)) ]
         @
         if last
         then [ edge ~goto:"done" (always |> at (tk (u + tol + 1)) |> pin_hi pin |> flag Flag.cnt_zero) (if v2 then rx_push_commit ~partial:true nop else rx_push_partial nop) ]
         else [])
    ]
  in
  { name = Printf.sprintf "sirc%d_monitor%s" bits (if v2 then "_v2" else "")
  ; locs =
      [ loc
          "idle"
          ~prescale
          ~entry:(nop |> reset 0)
          ~accepting:true
          ~policy:Policy.recover
          [ edge ~goto:"lead" (always |> falls pin |> after (tk (idle * u))) (nop |> reset 0)
          ; edge ~goto:"idle" (always |> rises pin) (nop |> reset 0)
          ]
      ; w "lead" ~inv:(0, tk ((4 * u) + tol)) [ edge ~goto:"lsp" (always |> rises pin |> near 4) (nop |> reset 0) ]
      ; w "lsp" ~inv:(0, tk (u + tol)) [ edge ~goto:(mk 0) (always |> falls pin |> near 1) (nop |> reset 0 |> cnt Cnt_op.load8) ]
      ]
      @ List.concat (List.mapi kinds ~f:byte_locs)
      @ [ w "done" ~irq:true [ edge ~goto:"idle" always nop ] ]
  }
;;

let sirc_monitor ?prescale ?idle ~bits ~pin ~u ~tol () = sirc_monitor_gen ~v2:false ?prescale ?idle ~bits ~pin ~u ~tol ()

(** SIRC monitor v2 (R5, R6, 2026-12-11): the last byte's bits counted from cnt_a, and the
    last push commits the frame: one cut short or of the wrong length leaves no byte. *)
let sirc_monitor_v2 ?prescale ?idle ~bits ~pin ~u ~tol () = sirc_monitor_gen ~v2:true ?prescale ?idle ~bits ~pin ~u ~tol ()

let sirc_monitor_v2_host ~bits = { Spec.Host.default with rx_commit = true; cnt_a = sirc_last bits }

(* ---- HD44780 character LCD: 4-bit parallel bus (RS, R/W, E, D4-D7) ---- *)

(** HD44780 writer, 4-bit mode (Drive; WO-4.2 held-out, 2026-12-07), after the display
    has been initialised to 4-bit mode. Pins [rs], [rw], [e] and [d4] .. [d4 + 3]. Each TX
    FIFO byte is one write: RS high for a byte the host marked (TX address bit 15, R3:
    display data), low for an unmarked one (an instruction); the high nibble then the low
    nibble, each on D7..D4 (sent bit by bit from tx_sr: one pin per edge) and latched by
    an E pulse: E rises [tas] cycles after the last data pin is set, stays high [pweh]
    cycles and low at least [tlo]. After each byte the writer reads the busy flag (RS low,
    R/W high, data released; two E pulses, D7 sampled late in the first, [pweh] cycles
    after E rises) until it is 0, then takes the next byte. *)
let hd44780_writer_gen ~v2 ~rs ~rw ~e ~d4 ~tas ~pweh ~tlo =
  let d k = d4 + k in
  let datapins f a = List.fold [ 0; 1; 2; 3 ] ~init:a ~f:(fun a k -> f (d k) a) in
  let send k next ?(extra = Fn.id) () = edge ~goto:next always (nop |> send_bit (d k) |> tx Tx_op.shift |> cnt Cnt_op.dec |> extra) in
  let pulse_lo name next = loc name [ edge ~goto:next (always |> at (tlo - 1)) (nop |> set e true |> reset 0) ] in
  let pulse_hi name next = loc name [ edge ~goto:next (always |> at (pweh - 1)) (nop |> set e false |> reset 0) ] in
  let write_setup v = nop |> set rs v |> set rw false |> datapins (fun p -> set p false) in
  { name = (if v2 then "hd44780_writer_v2" else "hd44780_writer")
  ; locs =
      [ loc "idle" ~entry:(nop |> set e false |> set rw false) ~accepting:true
          [ edge ~goto:"ld" (always |> not_flag Flag.tx_empty) (if v2 then nop |> tx Tx_op.load |> cnt Cnt_op.load_a else nop |> tx Tx_op.load_rev |> cnt Cnt_op.load8) ]
      ; loc "ld" [ edge ~goto:"n7" (always |> last_byte) (write_setup true); edge ~goto:"n7" always (write_setup false) ]
      ]
      @ (if v2
         then [ loc "n7" [ send 0 "eh" ~extra:(fun a -> a |> tx_width 4 |> reset 0) () ] ]
         else
           [ loc "n7" [ send 3 "n6" () ]
           ; loc "n6" [ send 2 "n5" () ]
           ; loc "n5" [ send 1 "n4" () ]
           ; loc "n4" [ send 0 "eh" ~extra:(reset 0) () ]
           ])
      @ [ (* [after], not [at]: entering a location takes 5 cycles, longer than tAS *)
        loc "eh" [ edge ~goto:"ehold" (always |> after (tas - 1)) (nop |> set e true |> reset 0) ]
      ; loc "ehold" [ edge ~goto:"el" (always |> at (pweh - 1)) (nop |> set e false |> reset 0) ]
      ; loc
          "el"
          [ edge ~goto:"pe" (always |> at (tlo - 1) |> flag Flag.cnt_zero) (nop |> datapins release |> set rs false |> set rw true |> reset 0)
          ; edge ~goto:"n7" (always |> at (tlo - 1)) nop
          ]
      ; (* the busy flag: two E pulses per read (4-bit mode), D7 of the first *)
        loc "pe" [ edge ~goto:"pr" (always |> after (tas - 1)) (nop |> set e true |> reset 0) ]
      ; loc
          "pr"
          [ edge ~goto:"pbl" (always |> at (pweh - 1) |> pin_hi (d 3)) (nop |> set e false |> reset 0)
          ; edge ~goto:"pfl" (always |> at (pweh - 1)) (nop |> set e false |> reset 0)
          ]
      ; pulse_lo "pbl" "pb2"
      ; pulse_hi "pb2" "pb3"
      ; loc "pb3" [ edge ~goto:"pe" (always |> at (tlo - 1)) nop ]
      ; pulse_lo "pfl" "pf2"
      ; pulse_hi "pf2" "pf3"
      ; loc "pf3" [ edge ~goto:"idle" (always |> at (tlo - 1)) nop ]
      ]
  }
;;

let hd44780_writer = hd44780_writer_gen ~v2:false

(** HD44780 writer v2 (R6, R8, 2026-12-11): a nibble is one edge, D7..D4 changing together
    from tx_sr's low nibble, so the host pushes each byte with its nibbles swapped; cnt_a = 2
    nibbles per byte. *)
let hd44780_writer_v2 = hd44780_writer_gen ~v2:true

let hd44780_writer_v2_host = { Spec.Host.default with cnt_a = 2 }

(** HD44780 bus monitor, 4-bit mode (Check). Checks, in cycles: E rises at least [tcyc]
    after the previous rise (clock 1) and stays high at least [pweh]; RS, R/W and the data
    pins are stable for [tas] before E rises (a rise sooner after a change is a TIMEOUT in
    "bad_as", a change in the same cycle as the rise makes its fall UNEXPECTED; stricter
    than the datasheet for data, which need only be set [tDSW] before E falls), while E is high (data: writes only) and while the
    monitor samples a write nibble after E falls (D7..D4, one pin per location: about 25
    cycles; the datasheet needs 10 ns); a write must come at least [exec] cycles after the
    previous write unless a busy-flag read in between returned 0 (D7 at the first read
    pulse's fall); a read that returns 1 keeps the writer waiting. Each write is pushed as
    two RX FIFO bytes: RS (0x80 or 0x00, R2 partial push), then the byte. Policy recover:
    set the recover location to "resync" (index 0): it waits for [gap] cycles without an
    E rise before taking the next E pulse as a high nibble; the bits of a write cut short
    by the violation then come out as one RX FIFO byte (R2 partial push). *)
let hd44780_monitor_gen ~v2 ~rs ~rw ~e ~d4 ~tas ~pweh ~tcyc ~exec ~gap =
  (* "at least n cycles after the edge that reset the clock" is the clock reading n - 1 *)
  let tas = tas - 1 and pweh = pweh - 1 and tcyc = tcyc - 1 and exec = exec - 1 in
  let d k = d4 + k in
  let dmask = List.fold [ 0; 1; 2; 3 ] ~init:0 ~f:(fun m k -> m lor bit (d k)) in
  let ctrl = bit rs lor bit rw in
  let any_change g = { g with changed = g.changed lor dmask lor ctrl } in
  let w ?inv name watch edges = loc ?inv name ~watch ~policy:Policy.recover edges in
  let e_rise g = g |> rises e in
  let e_fall g = g |> falls e in
  let wr_rise ~clk ~lo next a = edge ~goto:next (always |> e_rise |> pin_lo rw |> window ~clk lo max_clock) a in
  let rd_rise ~clk ~lo next a = edge ~goto:next (always |> e_rise |> pin_hi rw |> window ~clk lo max_clock) a in
  let start_write = nop |> reset 0 |> reset 1 |> rx ~pin:rs Rx_op.shift_msb |> cnt (if v2 then Cnt_op.load_a else Cnt_op.load8) in
  let start_read = nop |> reset 2 |> reset 1 in
  (* after a change of RS, R/W or data the monitor waits here for E. Edge order (the
     lowest edge that can fire wins, and a change is judged in one EVAL only): a further
     change first (restart the wait; a rise in the same cycle is thereby lost, and its E
     fall is UNEXPECTED), then a rise before [tas] (clock 2, from the change: to
     "bad_as", a TIMEOUT there), then the rises that are taken, which use their one clock
     window for tcycE (clock 1) or, for a write after "busy", the busy time (clock 0) *)
  let setup ?(write_clk = 1) ?(write_lo = tcyc) ?(read = true) name ~wr ~wr_act =
    w
      name
      (bit e)
      ([ edge ~goto:name (always |> any_change) (nop |> reset 2)
       ; edge ~goto:"bad_as" (always |> e_rise |> window ~clk:2 0 (tas - 1)) nop
       ; wr_rise ~clk:write_clk ~lo:write_lo wr wr_act
       ]
       @ if read then [ rd_rise ~clk:1 ~lo:tcyc "er" start_read ] else [])
  in
  let shift k next = edge ~goto:next always (nop |> rx ~pin:(d k) Rx_op.shift_msb |> cnt Cnt_op.dec) in
  let hold_watch = dmask lor ctrl lor bit e in
  { name = (if v2 then "hd44780_monitor_v2" else "hd44780_monitor")
  ; locs =
      [ (* the partial push flushes the bits of a write cut short by a violation (nothing
           if there are none), so that the next write's RS byte starts clean *)
        loc "resync" ~entry:(nop |> reset 0) ~policy:Policy.recover
          [ edge ~goto:"lo" (always |> at gap) (rx_push_partial nop); edge ~goto:"resync" (always |> rises e) (nop |> reset 0) ]
      ; w "lo" (bit e)
          [ edge ~goto:"setup" (always |> any_change) (nop |> reset 2)
          ; wr_rise ~clk:1 ~lo:tcyc "ew" start_write
          ; rd_rise ~clk:1 ~lo:tcyc "er" start_read
          ]
      ; setup "setup" ~wr:"ew" ~wr_act:start_write
      ; w "ew" (bit e lor ctrl lor dmask) [ edge ~goto:"s7" (always |> e_fall |> window ~clk:0 pweh max_clock) (rx_push_partial nop) ]
      ]
      @ (if v2
         then [ w "s7" hold_watch [ shift 0 "nx" ] ]
         else
           [ w "s7" hold_watch [ shift 3 "s6" ]
           ; w "s6" hold_watch [ shift 2 "s5" ]
           ; w "s5" hold_watch [ shift 1 "s4" ]
           ; w "s4" hold_watch [ shift 0 "nx" ]
           ])
      @ [ w "nx" hold_watch [ edge ~goto:"busy" (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> reset 0); edge ~goto:"lo2" always nop ]
      ; w "lo2" (bit e lor ctrl) [ edge ~goto:"setup2" (always |> any_change) (nop |> reset 2); wr_rise ~clk:1 ~lo:tcyc "ew2" (nop |> reset 0 |> reset 1) ]
      ; setup "setup2" ~read:false ~wr:"ew2" ~wr_act:(nop |> reset 0 |> reset 1)
      ; w "ew2" (bit e lor ctrl lor dmask) [ edge ~goto:"s7" (always |> e_fall |> window ~clk:0 pweh max_clock) nop ]
      ; (* after a write: clock 0 counts from its end *)
        w "busy" (bit e)
          [ edge ~goto:"setupb" (always |> any_change) (nop |> reset 2)
          ; wr_rise ~clk:0 ~lo:exec "ew" start_write
          ; rd_rise ~clk:1 ~lo:tcyc "er" start_read
          ]
      ; setup "setupb" ~write_clk:0 ~write_lo:exec ~wr:"ew" ~wr_act:start_write
      ; (* busy-flag reads: the pulse width on clock 2 (clock 0 keeps the write's time) *)
        w "er" (bit e lor ctrl)
          [ edge ~goto:"lr_b" (always |> e_fall |> pin_hi (d 3) |> window ~clk:2 pweh max_clock) nop
          ; edge ~goto:"lr_f" (always |> e_fall |> window ~clk:2 pweh max_clock) nop
          ]
      ; w "lr_b" (bit e lor ctrl) [ rd_rise ~clk:1 ~lo:tcyc "er2_b" start_read ]
      ; w "lr_f" (bit e lor ctrl) [ rd_rise ~clk:1 ~lo:tcyc "er2_f" start_read ]
      ; w "er2_b" (bit e lor ctrl) [ edge ~goto:"busy" (always |> e_fall |> window ~clk:2 pweh max_clock) nop ]
      ; w "er2_f" (bit e lor ctrl) [ edge ~goto:"lo" (always |> e_fall |> window ~clk:2 pweh max_clock) nop ]
      ; (* E rose less than tAS after RS, R/W or data changed *)
        w "bad_as" 0 ~inv:(0, 0) []
      ]
  }
;;

let hd44780_monitor = hd44780_monitor_gen ~v2:false

(** HD44780 monitor v2 (R6, R8, 2026-12-11): a write nibble is one shift of D7..D4 in the
    cycles after E falls (rx_group: 4 pins from [d4]; cnt_a = 2 nibbles per byte), so the
    writer may change the data sooner. Pushes as v1. *)
let hd44780_monitor_v2 = hd44780_monitor_gen ~v2:true

let hd44780_monitor_v2_host ~d4 = { Spec.Host.default with rx_group = Some (4, d4); cnt_a = 2 }

(* ---- QSPI flash reads: 1-1-4 (0x6B) and 1-4-4 (0xEB), SPI mode 0 ---- *)

(** QSPI controller, reads (Drive; WO-4.2 batch 2, 2026-12-07). Pins [cs], [sck] and IO0..IO3
    at [io0] .. [io0 + 3]; [hp] cycles per SCK half period (at least 30: a nibble is four
    one-pin edges, one location each). The phases end on bytes the host marks (TX address
    bit 15, R3):
    - [`O114] (Fast Read Quad Output, 0x6B): command, 3 address bytes and a dummy byte on IO0
      (the dummy byte marked: its 8 clocks are the dummy cycles);
    - [`IO144] (Fast Read Quad I/O, 0xEB): the command on IO0 (marked), then the 3 address bytes
      and the mode byte on IO3..IO0 (the mode byte marked), then dummy bytes of 2 clocks each
      with IO released (the last marked; 2 bytes for the usual 4 dummy clocks).
    Then one quad byte is read (2 clocks, IO3..IO0 sampled after SCK rises, high nibble first)
    for each further TX byte, until the TX FIFO is empty: CS rises. Data are pushed. *)
let qspi_read_gen ~v2 ~mode ~cs ~sck ~io0 ~hp =
  let io k = io0 + k in
  let ios f a = List.fold [ 0; 1; 2; 3 ] ~init:a ~f:(fun a k -> f (io k) a) in
  let wait ?g next a = edge ~goto:next (always |> (match g with Some g -> g | None -> Fn.id) |> at (hp - 1)) (a |> reset 0) in
  let sck_hi = nop |> set sck true
  and sck_lo = nop |> set sck false in
  let load = nop |> tx Tx_op.load_rev |> cnt Cnt_op.load8 in
  (* v2 (R8): quad bytes go out 4 pins at a time from a plain load (the host swaps the
     nibbles: pin io0 + i gets tx_sr[i], low nibble first) and come in 4 pins per shift
     (CSR rx_group: 4 pins from io0); 2 nibbles per byte: the counter loads cnt_a = 2 *)
  let qload = if v2 then nop |> tx Tx_op.load |> cnt Cnt_op.load_a else load in
  let after_single, after_quad_out = match mode with `O114 -> "q_start", "q_start" | `IO144 -> "o3", "d1lo" in
  let single =
    [ (* 1-1-4: the marked byte is the dummy byte: IO0 is released for its clocks, since the
         flash drives IO3..IO0 from the last one's falling edge *)
      loc
        "s_set"
        ((match mode with
          | `O114 -> [ edge ~goto:"s_lo" (always |> last_byte) (nop |> release (io 0) |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0) ]
          | `IO144 -> [])
         @ [ edge ~goto:"s_lo" always (nop |> send_bit (io 0) |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0) ])
    ; loc "s_lo" [ wait "s_hi" sck_hi ]
    ; loc "s_hi" [ wait ~g:(flag Flag.cnt_zero) "s_end" sck_lo; wait "s_set" sck_lo ]
    ; (* 1-1-4: the quad phase loads its own bytes; 1-4-4: the first address byte *)
      loc "s_end"
        [ edge ~goto:after_single (always |> last_byte) (match mode with `O114 -> nop |> release (io 0) | `IO144 -> qload)
        ; edge ~goto:"s_set" always load
        ]
    ]
  in
  let quad_out =
    match mode with
    | `O114 -> []
    | `IO144 when v2 ->
      [ loc "o3" [ edge ~goto:"o_lo" always (nop |> send_bit (io 0) |> tx_width 4 |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0) ]
      ; loc "o_lo" [ wait "o_hi" sck_hi ]
      ; loc "o_hi" [ wait ~g:(flag Flag.cnt_zero) "o_end" sck_lo; wait "o3" sck_lo ]
      ; loc "o_end" [ edge ~goto:after_quad_out (always |> last_byte) (qload |> ios release); edge ~goto:"o3" always qload ]
      ; loc "d1lo" [ wait "d1hi" sck_hi ]
      ; loc "d1hi" [ wait "d2lo" sck_lo ]
      ; loc "d2lo" [ wait "d2hi" sck_hi ]
      ; loc "d2hi" [ wait "d_end" sck_lo ]
      ; loc "d_end" [ edge ~goto:"q_start" (always |> last_byte) nop; edge ~goto:"d1lo" always (nop |> tx Tx_op.load) ]
      ]
    | `IO144 ->
      [ loc "o3" [ edge ~goto:"o2" always (nop |> send_bit (io 3) |> tx Tx_op.shift |> cnt Cnt_op.dec) ]
      ; loc "o2" [ edge ~goto:"o1" always (nop |> send_bit (io 2) |> tx Tx_op.shift |> cnt Cnt_op.dec) ]
      ; loc "o1" [ edge ~goto:"o0" always (nop |> send_bit (io 1) |> tx Tx_op.shift |> cnt Cnt_op.dec) ]
      ; loc "o0" [ edge ~goto:"o_lo" always (nop |> send_bit (io 0) |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0) ]
      ; loc "o_lo" [ wait "o_hi" sck_hi ]
      ; loc "o_hi" [ wait ~g:(flag Flag.cnt_zero) "o_end" sck_lo; wait "o3" sck_lo ]
      ; loc "o_end" [ edge ~goto:after_quad_out (always |> last_byte) (load |> ios release); edge ~goto:"o3" always load ]
        (* dummy bytes: 2 clocks each, IO released *)
      ; loc "d1lo" [ wait "d1hi" sck_hi ]
      ; loc "d1hi" [ wait "d2lo" sck_lo ]
      ; loc "d2lo" [ wait "d2hi" sck_hi ]
      ; loc "d2hi" [ wait "d_end" sck_lo ]
      ; loc "d_end" [ edge ~goto:"q_start" (always |> last_byte) nop; edge ~goto:"d1lo" always (nop |> tx Tx_op.load) ]
      ]
  in
  let shift k next ?(extra = Fn.id) () = edge ~goto:next always (nop |> rx ~pin:(io k) Rx_op.shift_msb |> cnt Cnt_op.dec |> extra) in
  let quad_in =
    [ loc "q_start" [ edge ~goto:"end" (always |> flag Flag.tx_empty) nop; edge ~goto:"q_lo" always (qload |> reset 0) ] ]
    @ (if v2
       then [ loc "q_lo" [ wait "q0" sck_hi ]; loc "q0" [ shift 0 "q_hi" () ] ]
       else
         [ loc "q_lo" [ wait "q3" sck_hi ]
         ; loc "q3" [ shift 3 "q2" () ]
         ; loc "q2" [ shift 2 "q1" () ]
         ; loc "q1" [ shift 1 "q0" () ]
         ; loc "q0" [ shift 0 "q_hi" () ]
         ])
    @ [ loc "q_hi" [ wait ~g:(flag Flag.cnt_zero) "q_byte" (sck_lo |> rx Rx_op.push); wait "q_lo" sck_lo ]
    ; loc "q_byte" [ edge ~goto:"end" (always |> flag Flag.tx_empty) nop; edge ~goto:"q_lo" always qload ]
    ; loc "end" [ edge ~goto:"idle" (always |> at (hp - 1)) (nop |> set cs true) ]
    ]
  in
  { name = (match mode with `O114 -> "qspi_read_114" | `IO144 -> "qspi_read_144") ^ if v2 then "_v2" else ""
  ; locs =
      [ loc "idle" ~entry:(nop |> set cs true |> set sck false) ~accepting:true
          [ edge ~goto:"s_set" (always |> not_flag Flag.tx_empty) (load |> set cs false |> set (io 0) false) ]
      ]
      @ single @ quad_out @ quad_in
  }
;;

let qspi_read ~mode = qspi_read_gen ~v2:false ~mode

(** QSPI read v2 (phase 5, 2026-12-10): [qspi_read] with the quad phases 4 pins at a time
    (R8): one location shifts IO3..IO0 into rx_sr (CSR rx_group: width 4, base [io0]) and,
    in 1-4-4, one location drives IO3..IO0 from tx_sr ([tx_width 4]); the host pushes the
    quad-phase bytes (1-4-4 address and mode) nibble-swapped. The capture takes one
    location after the SCK rise instead of four. Host: rx_group (4, io0), cnt_a 2. *)
let qspi_read_v2 ~mode = qspi_read_gen ~v2:true ~mode

let qspi_v2_host ~io0 = { Spec.Host.default with rx_group = Some (4, io0); cnt_a = 2 }

(** QSPI 1-1-4 read monitor (Check, mode 0). Each SCK rise while CS is low takes IO0 for the
    command, the 3 address bytes and the dummy byte (pushed: 5 bytes), then IO3..IO0 for the
    data (one pin per location after the rise, so SCK must stay high at least about 30
    cycles: a monitor of a fast bus cannot capture the quad phase). A rise of CS ends the
    transaction: the IRQ rises; CS rising before the data phase is a TIMEOUT in "cut". Policy recover: set the recover location to 0. *)
let qspi_monitor_114 ~cs ~sck ~io0 =
  let io k = io0 + k in
  let w ?irq name edges = loc ?irq name ~watch:(bit cs) ~policy:Policy.recover edges in
  (* a watched change in the same cycle as a taken edge is not UNEXPECTED (that needs no
     edge to fire): CS rising with SCK falling would be missed, so CS has its own edge,
     first, to a violation location *)
  let phase name next =
    w
      name
      [ edge ~goto:"cut" (always |> rises cs) nop
      ; edge ~goto:next (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> cnt Cnt_op.load8)
      ; edge ~goto:name (always |> rises sck) (nop |> rx ~pin:(io 0) Rx_op.shift_msb |> cnt Cnt_op.dec)
      ; edge ~goto:name (always |> falls sck) nop
      ]
  in
  (* SCK falling while IO3..IO0 are taken one by one: too fast to capture (its own edge,
     first, for the reason above) *)
  let shift k next = [ edge ~goto:"fast" (always |> falls sck) nop; edge ~goto:next always (nop |> rx ~pin:(io k) Rx_op.shift_msb |> cnt Cnt_op.dec) ] in
  { name = "qspi_monitor_114"
  ; locs =
      [ loc "idle" ~accepting:true ~policy:Policy.recover [ edge ~goto:"p0" (always |> falls cs) (nop |> cnt Cnt_op.load8) ]
      ; phase "p0" "p1"
      ; phase "p1" "p2"
      ; phase "p2" "p3"
      ; phase "p3" "p4"
      ; phase "p4" "q"
      ; w
          "q"
          [ edge ~goto:"q" (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> cnt Cnt_op.load8)
          ; edge ~goto:"q3" (always |> rises sck) nop
          ; edge ~goto:"q" (always |> falls sck) nop
          ; edge ~goto:"done" (always |> rises cs) nop
          ]
      ; loc "q3" ~watch:(bit cs lor bit sck) ~policy:Policy.recover (shift 3 "q2")
      ; loc "q2" ~watch:(bit cs lor bit sck) ~policy:Policy.recover (shift 2 "q1")
      ; loc "q1" ~watch:(bit cs lor bit sck) ~policy:Policy.recover (shift 1 "q0")
      ; loc "q0" ~watch:(bit cs lor bit sck) ~policy:Policy.recover (shift 0 "q")
      ; loc "done" ~irq:true [ edge ~goto:"idle" always nop ]
      ; (* CS rose before the dummy byte ended *)
        loc "cut" ~inv:(0, 0) ~policy:Policy.recover []
      ; (* SCK fell before IO3..IO0 were all taken *)
        loc "fast" ~inv:(0, 0) ~policy:Policy.recover []
      ]
  }
;;

(* ---- SD / SDIO, SD mode: CMD with CRC7, R1 responses, 4-bit data ---- *)

(* the CRC7 of SD commands and responses, x^7 + x^3 + 1, left-aligned for a lane *)
let sd_crc7_poly = 0x09 lsl 25

(** Lane settings for SD's CMD line: lane 0 transmits a command's 40 bits (start, direction,
    index, argument: five TX FIFO bytes) and its CRC7 on CLK falling edges (the lane's line is
    1 after the CRC: the end bit); lane 1 receives the 48 bits after a start bit on CLK rising
    edges (direction, index, 32 bits, CRC7, end bit and one idle bit) into six RX FIFO bytes,
    checking the CRC in residual mode: the CRC field leaves 0 and the end and idle bits (1, 1)
    leave x^4 + x^3 + x + 1. *)
let sd_cmd_lane_cfg ~dir ~clk ~cmd : int Layout.Lane_cfg.t =
  { dir
  ; div_int = 4
  ; div_frac = 0
  ; clk_pin_en = 1
  ; clk_pin = clk
  ; clk_edge = (if dir = 0 then 1 else 0)
  ; code = Layout.Code.nrz
  ; stuff = 0
  ; stuff_len = 0
  ; poly = sd_crc7_poly
  ; init = 0
  ; crc_width = (if dir = 0 then 7 else 0)
  ; crc_inv = 0
  ; sync = (if dir = 0 then 0 else 0b0011011 lsl 9)
  ; sync_mask = (if dir = 0 then 0 else 0xFE00)
  ; data_pin = cmd
  ; lsb_first = 0
  ; readback = 0
  ; frame_bits = (if dir = 0 then 40 else 48)
  ; skip = 0
  ; len_en = 0
  ; len_pos = 0
  ; len_max = 0
  ; crc_resid = dir
  ; ck_en = 0; cpol = 0; cpha = 0; samp_lane = 0; samp_dly = 0; align = 0
  }
;;

(** SD host, SD mode (Drive; WO-4.2 batch 2, 2026-12-07). Pins [clk], [cmd] (pin source
    lane 0 AND engine) and DAT0..DAT3 at [dat0] .. [dat0 + 3]; lanes by [sd_cmd_lane_cfg]
    (0 TX, 1 RX); [hp] cycles per CLK half period (at least 30 for the 4-bit data). A
    command is the five TX FIFO bytes the lane takes; one more CLK cycle sends the end bit,
    then CMD is released and the response's start bit must come within [ncr] clocks (else a
    TIMEOUT in "r_hi"); its 48 further bits go to the RX FIFO, and a bad CRC is a TIMEOUT in
    "bad". If the TX FIFO still has bytes, a 4-bit data block follows: the start bit on
    DAT0 within [nac] clocks (else a TIMEOUT), then one byte (DAT3..DAT0, high nibble first,
    sampled after CLK rises) per TX byte until the TX FIFO is empty (the host pushes the
    block's bytes and 8 more for the four CRC16s, which it checks), then the end bit's clock.
    The IRQ rises when a command (and its block) is done. *)
let sd_host_gen ~v2 ~clk ~cmd ~dat0 ~hp ~ncr ~nac =
  let dat k = dat0 + k in
  let tw ?g next a = edge ~goto:next (always |> (match g with Some g -> g | None -> Fn.id) |> at (hp - 1)) (a |> reset 0) in
  let hi = nop |> set clk true
  and lo = nop |> set clk false in
  (* recover only where a violation can happen: the compiler takes a recover location as
     able to jump anywhere, and the command locations run while TX lane 0 pops the FIFO *)
  let l ?inv ?irq ?accepting ?entry ?(policy = Policy.recover) name edges = loc ?inv ?irq ?accepting ?entry ~policy name edges in
  let shift k next = edge ~goto:next always (nop |> rx ~pin:(dat k) Rx_op.shift_msb |> cnt Cnt_op.dec) in
  let halt = Policy.halt in
  { name = (if v2 then "sd_host_v2" else "sd_host")
  ; locs =
      [ l "idle" ~policy:halt ~entry:(nop |> set clk false) ~accepting:true
          [ edge ~goto:"c_crc" (always |> not_flag Flag.tx_empty) (nop |> lane (Lane_cmd.go 0) |> set cmd true) ]
      ; (* the CRC command arms the lane's CRC7 after the 40 bits (one lane command per edge) *)
        l "c_crc" ~policy:halt [ edge ~goto:"c_lo" always (nop |> lane (Lane_cmd.crc 0) |> reset 0) ]
      ; (* the command: the lane sends a bit after each CLK fall *)
        l "c_lo" ~policy:halt [ tw "c_hi" hi ]
      ; l "c_hi" ~policy:halt [ tw ~g:(flag (Flag.lane_done 0)) "e_lo" lo; tw "c_lo" lo ]
      ; l "e_lo" ~policy:halt [ tw "e_hi" hi ]
      ; l "e_hi" ~policy:halt [ tw "r_lo" (lo |> release cmd |> lane (Lane_cmd.end_ 0) |> reset 1) ]
      ; (* the response's start bit, sampled late in CLK high *)
        l "r_lo" ~inv:(1, 2 * hp * ncr) [ tw "r_hi" hi ]
      ; l "r_hi" ~inv:(1, 2 * hp * ncr) [ tw ~g:(pin_lo cmd) "rr_lo" (lo |> lane (Lane_cmd.go 1)); tw "r_lo" lo ]
      ; l "rr_lo" [ tw "rr_hi" hi ]
      ; l "rr_hi" [ tw ~g:(flag (Flag.lane_done 1)) "chk" (lo |> lane (Lane_cmd.end_ 1)); tw "rr_lo" lo ]
      ; l "chk" [ edge ~goto:"resp_ok" (always |> flag (Flag.lane_crc_ok 1)) nop; edge ~goto:"bad" always nop ]
      ; l "bad" ~inv:(0, 0) []
      ; l "resp_ok" [ edge ~goto:"done" (always |> flag Flag.tx_empty) nop; edge ~goto:"d_lo" always (nop |> reset 0 |> reset 1) ]
      ; (* the data block's start bit on DAT0 *)
        l "d_lo" ~inv:(1, 2 * hp * nac) [ tw "d_hi" hi ]
      ; l "d_hi" ~inv:(1, 2 * hp * nac) [ tw ~g:(pin_lo (dat 0)) "b_ld" lo; tw "d_lo" lo ]
      ; l "b_ld" [ edge ~goto:"b_end" (always |> flag Flag.tx_empty) nop; edge ~goto:"b_lo" always (nop |> tx Tx_op.load |> cnt (if v2 then Cnt_op.load_a else Cnt_op.load8)) ]
      ]
      @ (if v2
         then [ l "b_lo" [ tw "b0" hi ] ]
         else
           [ l "b_lo" [ tw "b3" hi ]
           ; l "b3" [ shift 3 "b2" ]
           ; l "b2" [ shift 2 "b1" ]
           ; l "b1" [ shift 1 "b0" ]
           ])
      @ [ l "b0" [ shift 0 "b_hi" ]
      ; l "b_hi" [ tw ~g:(flag Flag.cnt_zero) "b_ld" (lo |> rx Rx_op.push); tw "b_lo" lo ]
      ; (* the end bit's clock *)
        l "b_end" [ tw "b_end_hi" hi ]
      ; l "b_end_hi" [ tw "done" lo ]
      ; l "done" ~irq:true [ edge ~goto:"idle" always nop ]
      ]
  }
;;

let sd_host = sd_host_gen ~v2:false

(** SD host v2 (R6, R8, 2026-12-11): DAT3..DAT0 taken in one shift (rx_group: 4 pins from
    [dat0]), cnt_a = 2 nibbles per byte, so [hp] may be far below v1's 30. *)
let sd_host_v2 = sd_host_gen ~v2:true

let sd_v2_host ~dat0 = { Spec.Host.default with rx_group = Some (4, dat0); cnt_a = 2 }

(** SD CMD-line monitor (Check, lane 1 by [sd_cmd_lane_cfg] ~dir:1): a CLK rise with CMD low
    starts a frame (a command or a response: the direction bit tells), lane 1 takes its next
    48 bits into six RX FIFO bytes and checks its CRC7; a bad CRC is a TIMEOUT in "bad"; the
    IRQ rises per frame. *)
let sd_cmd_monitor ~clk ~cmd =
  let l ?inv ?irq name edges = loc ?inv ?irq ~policy:Policy.recover name edges in
  { name = "sd_cmd_monitor"
  ; locs =
      [ l "idle" [ edge ~goto:"run" (always |> rises clk |> pin_lo cmd) (nop |> lane (Lane_cmd.go 1)) ]
      ; l "run" [ edge ~goto:"chk" (always |> flag (Flag.lane_done 1)) (nop |> lane (Lane_cmd.end_ 1)) ]
      ; l "chk" [ edge ~goto:"ok" (always |> flag (Flag.lane_crc_ok 1)) nop; edge ~goto:"bad" always nop ]
      ; l "bad" ~inv:(0, 0) []
      ; l "ok" ~irq:true [ edge ~goto:"idle" always nop ]
      ]
  }
;;

(* ---- Intel LPC: I/O read and write cycles on LCLK, LFRAME#, LAD[3:0] ---- *)

(** LPC host, I/O cycles (Drive; WO-4.2 batch 2, 2026-12-07). Pins [lclk], [lframe] and
    LAD0..LAD3 at [lad0] .. [lad0 + 3]; [hp] cycles per LCLK half period (at least 30: a
    nibble is four one-pin edges; LPC's 33 MHz is far beyond the engine, so the engine is
    the clock source). LAD changes while LCLK is low, the target samples it on the rise.
    The host packs nibbles two per TX FIFO byte, the high nibble first: START and CYCTYPE
    (0x02 write, 0x00 read), the address high and low bytes, and for a write the data byte
    with its nibbles swapped (data go low nibble first). LFRAME# is low for the START
    nibble. A read's last byte (the address low byte) is marked (TX address bit 15, R3); a
    write ends when the TX FIFO is empty (the host pushes the cycle whole). Then TAR (LAD
    1111, then released: two clocks), SYNC from the target (0000 ready; 0101 / 0110 wait, at
    most [waits] clocks: else a TIMEOUT in "sync"; anything else is UNEXPECTED... a TIMEOUT
    in "sync_err"), for a read the data (two nibbles, pushed as one byte, low nibble first:
    the host swaps), and TAR (two clocks). The IRQ rises per cycle. *)
let lpc_host_gen ~v2 ~lclk ~lframe ~lad0 ~hp ~waits =
  let lad k = lad0 + k in
  let lads f a = List.fold [ 0; 1; 2; 3 ] ~init:a ~f:(fun a k -> f (lad k) a) in
  let lad_is v g = List.fold [ 0; 1; 2; 3 ] ~init:g ~f:(fun g k -> if (v lsr k) land 1 = 1 then pin_hi (lad k) g else pin_lo (lad k) g) in
  let tw ?g next a = edge ~goto:next (always |> (match g with Some g -> g | None -> Fn.id) |> at (hp - 1)) (a |> reset 0) in
  let hi = nop |> set lclk true
  and lo = nop |> set lclk false in
  let l ?inv ?irq ?accepting ?entry name edges = loc ?inv ?irq ?accepting ?entry ~policy:Policy.recover name edges in
  let load = if v2 then nop |> tx Tx_op.load |> cnt Cnt_op.load_a else nop |> tx Tx_op.load_rev |> cnt Cnt_op.load8 in
  let send k next = edge ~goto:next always (nop |> send_bit (lad k) |> tx Tx_op.shift |> cnt Cnt_op.dec) in
  let shift k next = edge ~goto:next always (nop |> rx ~pin:(lad k) Rx_op.shift_msb |> cnt Cnt_op.dec) in
  (* a clock with LAD as it is: low phase, then high *)
  let clock name next ?(at_rise = nop) () = [ l name [ tw (name ^ "_h") (hi |> fun a -> { a with drive_mask = a.drive_mask lor at_rise.drive_mask; out_val = a.out_val lor at_rise.out_val; out_oe = a.out_oe lor at_rise.out_oe }) ]; l (name ^ "_h") [ tw next lo ] ] in
  { name = (if v2 then "lpc_host_v2" else "lpc_host")
  ; locs =
      [ l "idle" ~entry:(nop |> set lclk false |> set lframe true |> lads release) ~accepting:true
          [ edge ~goto:"o3" (always |> not_flag Flag.tx_empty) (load |> set lframe false) ]
      ; (* a nibble out: LAD3..LAD0 from tx_sr, then a clock *)
        l "o3" [ (if v2 then edge ~goto:"o_lo" always (nop |> send_bit (lad 0) |> tx_width 4 |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0) else send 3 "o2") ]
      ]
      @ (if v2
         then []
         else
           [ l "o2" [ send 2 "o1" ]
           ; l "o1" [ send 1 "o0" ]
           ; l "o0" [ edge ~goto:"o_lo" always (nop |> send_bit (lad 0) |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0) ]
           ])
      @ [ l "o_lo" [ tw "o_hi" hi ]
      ; l "o_hi" [ tw ~g:(flag Flag.cnt_zero) "o_byte" (lo |> set lframe true); tw "o3" (lo |> set lframe true) ]
      ; l "o_byte"
          [ edge ~goto:"tar_r" (always |> last_byte) (nop |> lads (fun p -> set p true))
          ; edge ~goto:"tar_w" (always |> flag Flag.tx_empty) (nop |> lads (fun p -> set p true))
          ; edge ~goto:"o3" always load
          ]
      ]
      @ (* TAR: one clock with LAD 1111, one released *)
      clock "tar_r" "tar_r2" ()
      @ [ l "tar_r2" [ tw "tar_r2_h" (hi |> lads release) ]; l "tar_r2_h" [ tw "sync" (lo |> reset 1) ] ]
      @ clock "tar_w" "tar_w2" ()
      @ [ l "tar_w2" [ tw "tar_w2_h" (hi |> lads release) ]; l "tar_w2_h" [ tw "sync_w" (lo |> reset 1) ] ]
      @ (* SYNC, sampled late in LCLK high; [sync] for reads, [sync_w] for writes *)
      List.concat_map [ "sync", "rd"; "sync_w", "end" ] ~f:(fun (s, next) ->
        [ l s ~inv:(1, 2 * hp * waits) [ tw (s ^ "_h") hi ]
        ; l
            (s ^ "_h")
            ~inv:(1, 2 * hp * waits)
            [ tw ~g:(lad_is 0b0000) next (lo |> cnt (if v2 then Cnt_op.load_a else Cnt_op.load8))
            ; tw ~g:(lad_is 0b0101) s lo
            ; tw ~g:(lad_is 0b0110) s lo
            ; tw "sync_err" lo
            ]
        ])
      @ [ l "sync_err" ~inv:(0, 0) []
        ; (* read data: two nibbles, one byte *)
          l "rd" [ tw (if v2 then "r0" else "r3") hi ]
        ]
      @ (if v2 then [] else [ l "r3" [ shift 3 "r2" ]; l "r2" [ shift 2 "r1" ]; l "r1" [ shift 1 "r0" ] ])
      @ [ l "r0" [ shift 0 "rd_h" ]
        ; l "rd_h" [ tw ~g:(flag Flag.cnt_zero) "end" (lo |> rx Rx_op.push); tw "rd" lo ]
        ]
      @ clock "end" "end2" ()
      @ clock "end2" "done" ()
      @ [ l "done" ~irq:true [ edge ~goto:"idle" always nop ] ]
  }
;;

let lpc_host = lpc_host_gen ~v2:false

(** LPC host v2 (R6, R8, 2026-12-11): LAD3..LAD0 driven and sampled together, one edge per
    nibble, so [hp] may be far below v1's 30. The host packs the low nibble first (v1's bytes
    with their nibbles swapped); read data as v1. *)
let lpc_host_v2 = lpc_host_gen ~v2:true

let lpc_v2_host ~lad0 = { Spec.Host.default with rx_group = Some (4, lad0); cnt_a = 2 }

(** LPC I/O-cycle monitor (Check), for an LCLK slow enough to take LAD3..LAD0 one pin per
    location after each rise (LCLK high at least about 30 cycles; LCLK falling sooner is a
    TIMEOUT in "fast"). A cycle starts at an LCLK rise with LFRAME# low and LAD 0000; the
    CYCTYPE nibble must be 0010 (I/O write) or 0000 (I/O read). Pushed per cycle: LAD1 of
    CYCTYPE (0x80 write, 0x00 read, R2 partial push), the address (two bytes), the data byte
    as on the bus (low nibble first). SYNC must be 0000, or 0101 / 0110 for at most [waits]
    clocks (else a TIMEOUT in "sync_w" / "sync_r"); any other SYNC is UNEXPECTED. The IRQ
    rises after the final TAR. Policy recover: set the recover location to 0. *)
let lpc_monitor_gen ~v2 ~lclk ~lframe ~lad0 ~waits =
  let lad k = lad0 + k in
  let lad_is v g = List.fold [ 0; 1; 2; 3 ] ~init:g ~f:(fun g k -> if (v lsr k) land 1 = 1 then pin_hi (lad k) g else pin_lo (lad k) g) in
  let w ?inv ?irq ?(watch = 0) name edges = loc ?inv ?irq ~watch ~policy:Policy.recover name edges in
  let rise g = g |> rises lclk
  and fall g = g |> falls lclk in
  let load = cnt (if v2 then Cnt_op.load_a else Cnt_op.load8) in
  let cap name next =
    let s k nx = w (Printf.sprintf "%s%d" name k) [ edge ~goto:"fast" (always |> fall) nop; edge ~goto:nx always (nop |> rx ~pin:(lad k) Rx_op.shift_msb |> cnt Cnt_op.dec) ] in
    [ w name [ edge ~goto:next (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> load); edge ~goto:(name ^ if v2 then "0" else "3") (always |> rise) nop; edge ~goto:name (always |> fall) nop ]
    ]
    @ (if v2 then [] else [ s 3 (name ^ "2"); s 2 (name ^ "1"); s 1 (name ^ "0") ])
    @ [ s 0 name ]
  in
  let wait_rise name next ?(a = nop) () = w name [ edge ~goto:next (always |> rise) a; edge ~goto:name (always |> fall) nop ] in
  let fin = if v2 then rx_push_commit ~partial:true nop else nop in
  let sync name next =
    w
      name
      ~watch:(bit lclk)
      ~inv:(1, waits)
      [ edge ~goto:next (always |> rise |> lad_is 0b0000) (nop |> load)
      ; edge ~goto:name (always |> rise |> lad_is 0b0101) nop
      ; edge ~goto:name (always |> rise |> lad_is 0b0110) nop
      ; edge ~goto:name (always |> fall) nop
      ]
  in
  (* v2: START (0000) and CYCTYPE shifted whole and pushed as one byte, 0x02 or 0x00: a full
     push, so bits left over from a cycle cut short cannot get into it *)
  let typ_shift = nop |> rx ~pin:(lad (if v2 then 0 else 1)) Rx_op.shift_msb in
  let typ_push = if v2 then nop |> rx Rx_op.push else rx_push_partial nop in
  { name = (if v2 then "lpc_monitor_v2" else "lpc_monitor")
  ; locs =
      [ loc "idle" ~accepting:true ~policy:Policy.recover [ edge ~goto:"cyc" (always |> rise |> pin_lo lframe |> lad_is 0b0000) (if v2 then nop |> rx ~pin:(lad 0) Rx_op.shift_msb else nop) ]
      ; w
          "cyc"
          ~watch:(bit lclk)
          [ edge ~goto:"typ" (always |> rise |> lad_is 0b0010) typ_shift
          ; edge ~goto:"typ" (always |> rise |> lad_is 0b0000) typ_shift
          ; edge ~goto:"cyc" (always |> fall) nop
          ]
      ; w "typ" [ edge ~goto:"wtyp" (always |> pin_hi (lad 1)) (typ_push |> load); edge ~goto:"rtyp" always (typ_push |> load) ]
      ; (* addresses: the write and the read path each have their own *)
        w "wtyp" [ edge ~goto:"wa1" always nop ]
      ; w "rtyp" [ edge ~goto:"ra1" always nop ]
      ]
      @ cap "wa1" "wa2" @ cap "wa2" "wd" @ cap "wd" "wt1"
      @ [ wait_rise "wt1" "wt2" (); wait_rise "wt2" "sync_w" ~a:(nop |> reset 1) (); sync "sync_w" "we1"; wait_rise "we1" "we2" (); wait_rise "we2" "done" ~a:fin () ]
      @ cap "ra1" "ra2" @ cap "ra2" "rt1"
      @ [ wait_rise "rt1" "rt2" (); wait_rise "rt2" "sync_r" ~a:(nop |> reset 1) (); sync "sync_r" "rd" ]
      @ cap "rd" "re1"
      @ [ wait_rise "re1" "re2" (); wait_rise "re2" "done" ~a:fin ()
        ; loc "done" ~irq:true [ edge ~goto:"idle" always nop ]
        ; loc "fast" ~inv:(0, 0) ~policy:Policy.recover []
        ]
  }
;;

let lpc_monitor = lpc_monitor_gen ~v2:false

(** LPC monitor v2 (R5, R6, R8, 2026-12-11): LAD3..LAD0 taken in one shift, so LCLK may run
    far faster than v1's 30-cycle high; per cycle the first byte is 0x02 (write) or 0x00
    (read), the rest as v1; the bytes are committed at the cycle's end, so a cycle cut by a
    violation leaves none. *)
let lpc_monitor_v2 = lpc_monitor_gen ~v2:true

let lpc_monitor_v2_host ~lad0 = { (lpc_v2_host ~lad0) with rx_commit = true }

(* ---- RMII at 10 Mb/s: dibits on TXD[1:0] / RXD[1:0], each held 200 ns (8 cycles at 40 MHz) ---- *)

(** Lane settings for [rmii10_tx]: a TX lane per TXD pin, NRZ, 8 cycles per bit (5 Mb/s
    each, 10 Mb/s together), LSB first; [frame_bits] is set per frame by the host. *)
let rmii_lane_cfg ~pin ~frame_bits : int Layout.Lane_cfg.t =
  { dir = 0; div_int = 8; div_frac = 0; clk_pin_en = 0; clk_pin = 0; clk_edge = 0; code = Layout.Code.nrz; stuff = 0; stuff_len = 0; poly = 0; init = 0
  ; crc_width = 0; crc_inv = 0; sync = 0; sync_mask = 0; data_pin = pin; lsb_first = 1; readback = 0; frame_bits; skip = 0; len_en = 0; len_pos = 0; len_max = 0
  ; crc_resid = 0
  ; ck_en = 0; cpol = 0; cpha = 0; samp_lane = 0; samp_dly = 0; align = 0 }
;;

(** RMII MAC transmitter at 10 Mb/s (Drive; WO-4.2 batch 2, 2026-12-07). TXD0 from lane 0,
    TXD1 from lane 1 (pin sources lane0 / lane1; the engine enables the pins), TX_EN from the
    engine. An action drives one pin from data, so the two TXD pins come from two lanes, and
    one lane command per edge starts them apart: lane 1 (TXD1) first, with a leading 0, and
    lane 0 (TXD0) and TX_EN exactly one dibit (8 cycles) later. During that first dibit TXD0
    is idle (1): a PHY that samples it sees 1, 0, preamble. For a frame of D dibits (preamble,
    SFD, data and FCS: all the host's), the host sets lane 1's [frame_bits] to D + 1 and lane
    0's to D, and pushes the two bit streams packed LSB first (a 0 then the odd bits; the even
    bits), a byte of each in turn, lane 1 first (the lanes pop the TX FIFO 8 cycles apart).
    TX_EN rises one cycle before TXD0's first bit (the lanes start the cycle after their GO)
    and falls about two cycles after the last dibit (when the engine sees lane 0 done; TXD is
    then 1, 1: dribble bits for a PHY that samples there), then [ipg] cycles of gap. A frame
    longer than the 16-byte TX FIFO needs the host to keep it fed (a byte every 32 cycles)
    or the lanes' packet mode. *)
let rmii10_tx ~txen ~txd0 ~txd1 ~ipg =
  { name = "rmii10_tx"
  ; locs =
      [ (* the lanes give TXD's levels; the engine enables the pins *)
        loc "idle" ~entry:(nop |> set txen false |> set txd0 true |> set txd1 true) ~accepting:true
          [ edge ~goto:"go0" (always |> not_flag Flag.tx_empty) (nop |> lane (Lane_cmd.go 1) |> reset 0) ]
      ; (* lane 0 and TX_EN eight cycles after lane 1 (one lane command per edge) *)
        loc "go0" [ edge ~goto:"run" (always |> at 7) (nop |> lane (Lane_cmd.go 0) |> set txen true) ]
      ; loc "run" [ edge ~goto:"end0" (always |> flag (Flag.lane_done 0)) (nop |> set txen false |> lane (Lane_cmd.end_ 0) |> reset 0) ]
      ; loc "end0" [ edge ~goto:"gap" always (nop |> lane (Lane_cmd.end_ 1)) ]
      ; loc "gap" [ edge ~goto:"idle" (always |> at (ipg - 1)) nop ]
      ]
  }
;;

(** RMII receive monitor at 10 Mb/s (Check, or a MAC receiver in Drive). After CRS_DV rises
    the SFD's last dibit (RXD1 and RXD0 both 1, the first 1 on RXD1) must come within [sfd]
    cycles (else a TIMEOUT in "pre"); from it the engine samples RXD0 and RXD1 one cycle apart
    in the middle of every following dibit, 8 cycles apart, all in one location (its edges
    are self-loops: one cycle each), and pushes the bytes (LSB first); CRS_DV falling ends the
    frame: the IRQ rises (the host checks the FCS). The sampling runs on the engine's clock:
    a PHY at the other end of a 100 ppm crystal difference drifts half a dibit in 1.25 ms
    (about 1500 bytes). *)
let rmii10_monitor ~crs_dv ~rxd0 ~rxd1 ~sfd =
  { name = "rmii10_monitor"
  ; locs =
      [ loc "idle" ~accepting:true ~policy:Policy.recover [ edge ~goto:"pre" (always |> rises crs_dv) (nop |> reset 0) ]
      ; loc
          "pre"
          ~inv:(0, sfd)
          ~policy:Policy.recover
          [ edge ~goto:"half" (always |> rises rxd1 |> pin_hi rxd0) (nop |> reset 0 |> cnt Cnt_op.load8); edge ~goto:"idle" (always |> falls crs_dv) nop ]
      ; (* the first data dibit, here: the SFD edge's reset counts from when the rise was seen
           (2 cycles after the pin), so clocks 9 and 10 are the dibit's cycles 3 and 4; then
           "cap" every 8 cycles (a location entry is 5 cycles: too long for a nearer start) *)
        loc
          "half"
          ~policy:Policy.recover
          [ edge ~goto:"half" (always |> at 9) (nop |> rx ~pin:rxd0 Rx_op.shift_lsb |> cnt Cnt_op.dec)
          ; edge ~goto:"cap" (always |> at 10) (nop |> rx ~pin:rxd1 Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0)
          ]
      ; loc
          "cap"
          ~policy:Policy.recover
          [ edge ~goto:"cap" (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> cnt Cnt_op.load8)
          ; edge ~goto:"cap" (always |> at 6) (nop |> rx ~pin:rxd0 Rx_op.shift_lsb |> cnt Cnt_op.dec)
          ; edge ~goto:"cap" (always |> at 7) (nop |> rx ~pin:rxd1 Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0)
          ; edge ~goto:"done" (always |> falls crs_dv) nop
          ]
      ; loc "done" ~irq:true [ edge ~goto:"idle" always nop ]
      ]
  }
;;

(* ---- MIPI I3C SDR: private writes with T-bits; open-drain header and address phases ---- *)

(** I3C SDR controller, private write (Drive; WO-4.2 batch 2, 2026-12-07). Pins [scl]
    (push-pull) and [sda] (a push-pull pad: open drain is emulated, releasing for a 1 and
    driving low for a 0); [q] cycles per quarter SCL period. TX FIFO bytes: 0xFC (the
    broadcast address 7'h7E and W), the target's dynamic address and W, then the data, the
    last data byte marked (TX address bit 15, R3). START, the broadcast header open drain,
    the ACK, a repeated START, the address open drain, the ACK, then each data byte push-pull
    with its T-bit (odd parity over the byte and T: the bits sent are shifted into rx_sr and
    flag 6 gives their parity), STOP after the marked byte. A NACK is a TIMEOUT in "nack". *)
let i3c_private_write ~scl ~sda ~q =
  let half = (2 * q) - 1 in
  let tq ?g next a = edge ~goto:next (always |> (match g with Some g -> g | None -> Fn.id) |> at (q - 1)) (a |> reset 0) in
  let th ?g next a = edge ~goto:next (always |> (match g with Some g -> g | None -> Fn.id) |> at half) (a |> reset 0) in
  let l ?inv ?accepting ?entry ?(policy = Policy.halt) name edges = loc ?inv ?accepting ?entry ~policy name edges in
  let load a = a |> tx Tx_op.load_rev |> cnt Cnt_op.load8 in
  (* an open-drain byte: SDA set a quarter period into SCL low, from tx_sr[0] *)
  let od_byte p ~ack_next =
    [ l (p ^ "lo")
        [ tq ~g:(flag Flag.tx_bit) (p ^ "lo2") (nop |> set sda true |> release sda |> tx Tx_op.shift |> cnt Cnt_op.dec)
        ; tq (p ^ "lo2") (nop |> set sda false |> tx Tx_op.shift |> cnt Cnt_op.dec)
        ]
    ; l (p ^ "lo2") [ tq (p ^ "hi") (nop |> set scl true) ]
    ; l (p ^ "hi") [ th ~g:(flag Flag.cnt_zero) (p ^ "alo") (nop |> set scl false); th (p ^ "lo") (nop |> set scl false) ]
    ; (* the ACK: SDA released, the target pulls it low *)
      l (p ^ "alo") [ tq (p ^ "alo2") (nop |> release sda) ]
    ; l (p ^ "alo2") [ tq (p ^ "ahi") (nop |> set scl true) ]
    ; l (p ^ "ahi") [ th ~g:(pin_lo sda) ack_next (nop |> set scl false); th "nack" (nop |> set scl false) ]
    ]
  in
  { name = "i3c_private_write"
  ; locs =
      [ l "idle" ~entry:(nop |> set scl true |> release sda) ~accepting:true
          [ edge ~goto:"start" (always |> not_flag Flag.tx_empty) (nop |> set sda false |> load |> reset 0) ]
      ; l "start" [ th "h_lo" (nop |> set scl false) ]
      ]
      @ od_byte "h_" ~ack_next:"sr"
      @ [ (* the repeated START: SDA high while SCL low, SCL high, SDA falls *)
          l "sr" [ tq "sr2" (nop |> set sda true) ]
        ; l "sr2" [ tq "sr3" (nop |> set scl true) ]
        ; l "sr3" [ th "sr4" (nop |> set sda false |> load) ]
        ; l "sr4" [ th "a_lo" (nop |> set scl false) ]
        ]
      @ od_byte "a_" ~ack_next:"d_ld"
      @ [ l "d_ld" [ edge ~goto:"d_lo" always (load nop |> reset 0) ]
        ; (* data, push-pull; each bit also into rx_sr, for the T-bit's parity *)
          l "d_lo" [ tq "d_lo2" (nop |> send_bit sda |> tx Tx_op.shift |> cnt Cnt_op.dec) ]
        ; (* the bit sent, read back a quarter period later (the pin is synchronised) *)
          l "d_lo2" [ tq "d_hi" (nop |> set scl true |> rx ~pin:sda Rx_op.shift_msb) ]
        ; l "d_hi" [ th ~g:(flag Flag.cnt_zero) "t_lo" (nop |> set scl false); th "d_lo" (nop |> set scl false) ]
        ; (* T = 1 when the byte has an even number of ones *)
          l "t_lo" [ tq ~g:(flag Flag.rx_parity) "t_lo2" (nop |> set sda false); tq "t_lo2" (nop |> set sda true) ]
        ; l "t_lo2" [ tq "t_hi" (nop |> set scl true) ]
        ; l "t_hi" [ th ~g:last_byte "p_lo" (nop |> set scl false); th "d_ld" (nop |> set scl false) ]
        ; (* STOP *)
          l "p_lo" [ tq "p_lo2" (nop |> set sda false) ]
        ; l "p_lo2" [ tq "p_hi" (nop |> set scl true) ]
        ; l "p_hi" [ th "p_done" (nop |> release sda) ]
        ; l "p_done" [ th "idle" nop ]
        ; l "nack" ~inv:(0, 0) []
        ]
  }
;;

(** I3C SDR bus monitor, private writes (Check). Bits are taken at SCL rises; SDA may change
    only while SCL is low (else UNEXPECTED), except START, repeated START and STOP. Checks:
    the header is 7'h7E / W (flag 7 with [match_addr] 0x7E: else a TIMEOUT in "hdr_bad"), each
    address phase is ACKed (else a TIMEOUT in "nack"), each data byte's T-bit gives odd parity
    (else a TIMEOUT in "t_bad"). Pushed: the dynamic address byte and the data bytes; the IRQ
    rises at STOP. Policy recover: set the recover location to 0. *)
let i3c_monitor ~scl ~sda =
  let w ?inv ?irq name edges = loc ?inv ?irq ~policy:Policy.recover name edges in
  let r g = g |> rises scl
  and f g = g |> falls scl in
  (* 8 bits at SCL rises; [hi] waits for the fall, SDA steady *)
  let byte p ~next =
    [ w (p ^ "w") [ edge ~goto:next (always |> flag Flag.cnt_zero) nop; edge ~goto:(p ^ "h") (always |> r) (nop |> rx ~pin:sda Rx_op.shift_msb |> cnt Cnt_op.dec) ]
    ; loc (p ^ "h") ~watch:(bit sda) ~policy:Policy.recover [ edge ~goto:(p ^ "w") (always |> f) nop ]
    ]
  in
  let ack p ~next = [ w (p ^ "aw") [ edge ~goto:(p ^ "ah") (always |> r |> pin_lo sda) nop; edge ~goto:"nack" (always |> r) nop ]; loc (p ^ "ah") ~watch:(bit sda) ~policy:Policy.recover [ edge ~goto:next (always |> f) nop ] ] in
  { name = "i3c_monitor"
  ; locs =
      [ (* after a violation: wait for STOP (a run starts at "idle", index 1) *)
        loc "wait_stop" ~policy:Policy.recover [ edge ~goto:"idle" (always |> rises sda |> pin_hi scl) nop ]
      ; w "idle" [ edge ~goto:"h_w" (always |> falls sda |> pin_hi scl) (nop |> cnt Cnt_op.load8) ]
      ]
      @ byte "h_" ~next:"h_chk"
      @ [ w "h_chk" [ edge ~goto:"h_aw" (always |> flag Flag.addr_match) nop; edge ~goto:"hdr_bad" always nop ] ]
      @ ack "h_" ~next:"sr"
      @ [ (* the repeated START: SDA rises while SCL is low, then falls while it is high *)
          w "sr" [ edge ~goto:"sr" (always |> rises sda |> pin_lo scl) nop; edge ~goto:"sr" (always |> r) nop; edge ~goto:"a_w" (always |> falls sda |> pin_hi scl) (nop |> cnt Cnt_op.load8) ]
        ]
      @ byte "a_" ~next:"a_push"
      @ [ w "a_push" [ edge ~goto:"a_aw" always (nop |> rx Rx_op.push |> cnt Cnt_op.load8) ] ]
      @ ack "a_" ~next:"d_first"
      @ [ (* a data byte's first bit, or STOP *)
          w
            "d_first"
            [ edge ~goto:"d1_h" (always |> r) (nop |> rx ~pin:sda Rx_op.shift_msb |> cnt Cnt_op.dec)
            ; edge ~goto:"stop" (always |> rises sda |> pin_hi scl) nop
            ; edge ~goto:"d_first" (always |> changes sda |> pin_lo scl) nop
            ]
        ; (* SDA rising here is STOP (its SCL rise looked like a data bit) *)
          loc "d1_h" ~watch:(bit sda) ~policy:Policy.recover [ edge ~goto:"d_w" (always |> f) nop; edge ~goto:"stop" (always |> rises sda) nop ]
        ]
      @ byte "d_" ~next:"t_w"
      @ [ (* the T-bit: odd parity with the byte (flag 6 is the byte's parity) *)
          w "t_w" [ edge ~goto:"t_h" (always |> r |> pin_hi sda |> not_flag Flag.rx_parity) (nop |> rx Rx_op.push |> cnt Cnt_op.load8); edge ~goto:"t_h" (always |> r |> pin_lo sda |> flag Flag.rx_parity) (nop |> rx Rx_op.push |> cnt Cnt_op.load8); edge ~goto:"t_bad" (always |> r) nop ]
        ; loc "t_h" ~watch:(bit sda) ~policy:Policy.recover [ edge ~goto:"d_first" (always |> f) nop ]
        ; loc "stop" ~irq:true [ edge ~goto:"idle" always nop ]
        ; loc "hdr_bad" ~inv:(0, 0) ~policy:Policy.recover []
        ; loc "nack" ~inv:(0, 0) ~policy:Policy.recover []
        ; loc "t_bad" ~inv:(0, 0) ~policy:Policy.recover []
        ]
  }
;;

(* ---- MIL-STD-1553B: 1 Mb/s Manchester II words with 3-bit syncs, logic-level P / N ---- *)

(** MIL-STD-1553B word transmitter (Drive; WO-4.2 batch 2, 2026-12-07), at a logic-level
    transceiver interface: [p] and [n], complementary while transmitting, both low when idle.
    [h] cycles per half bit (20 at 40 MHz). Each word is three TX FIFO bytes: the 16 bits MSB
    first, then the odd parity bit in bit 7 of the third (the host's: flag 6 covers 8 bits). A
    first byte the host marked (TX address bit 15, R3) starts a data word (sync: P low 1.5
    bits, then high 1.5), else a command or status word (P high, then low). Bits are Manchester
    II (a 1 is P high then low). Words pushed together follow without a gap; after the last
    the bus goes idle. *)
let m1553_tx ~p ~n ~h =
  let at_ k g = g |> at ((k * h) - 1) in
  let lv v a = a |> set p v |> set n (not v) |> reset 0 in
  let idle a = a |> set p false |> set n false in
  let load = nop |> tx Tx_op.load_rev |> cnt Cnt_op.load7 in
  let first_half ?(g = Fn.id) k extra =
    [ edge ~goto:(Printf.sprintf "one%d" k) (always |> g |> flag Flag.tx_bit) (lv true extra); edge ~goto:(Printf.sprintf "zero%d" k) (always |> g) (lv false extra) ]
  in
  (* the first half of a bit of byte k (2 = the parity byte: one bit) *)
  let bit_loc k v =
    let second = lv (not v) nop in
    loc
      (Printf.sprintf "%s%d" (if v then "one" else "zero") k)
      (match k with
       | 0 -> [ edge ~goto:"mid1" (always |> at_ 1 |> flag Flag.cnt_zero) (second |> tx Tx_op.load_rev |> cnt Cnt_op.load7); edge ~goto:"mid0" (always |> at_ 1) (second |> tx Tx_op.shift |> cnt Cnt_op.dec) ]
       | 1 -> [ edge ~goto:"midp" (always |> at_ 1 |> flag Flag.cnt_zero) (second |> tx Tx_op.load_rev); edge ~goto:"mid1" (always |> at_ 1) (second |> tx Tx_op.shift |> cnt Cnt_op.dec) ]
       | _ ->
         (* the next word's first byte is loaded now, so that its sync starts exactly at
            this bit's end *)
         [ edge ~goto:"wend_n" (always |> at_ 1 |> not_flag Flag.tx_empty) (second |> tx Tx_op.load_rev |> cnt Cnt_op.load7)
         ; edge ~goto:"wend_i" (always |> at_ 1) second
         ])
  in
  { name = "m1553_tx"
  ; locs =
      [ loc "idle" ~entry:(idle nop) ~accepting:true [ edge ~goto:"ld" (always |> not_flag Flag.tx_empty) load ]
      ; (* the sync's type from the first byte's mark *)
        loc "ld" [ edge ~goto:"ds1" (always |> last_byte) (lv false nop); edge ~goto:"cs1" always (lv true nop) ]
      ; loc "cs1" [ edge ~goto:"s2" (always |> at_ 3) (lv false nop) ]
      ; loc "ds1" [ edge ~goto:"s2" (always |> at_ 3) (lv true nop) ]
      ; loc "s2" (first_half ~g:(at_ 3) 0 nop)
      ; bit_loc 0 true
      ; bit_loc 0 false
      ; loc "mid0" (first_half ~g:(at_ 1) 0 nop)
      ; bit_loc 1 true
      ; bit_loc 1 false
      ; loc "mid1" (first_half ~g:(at_ 1) 1 nop)
      ; bit_loc 2 true
      ; bit_loc 2 false
      ; loc "midp" (first_half ~g:(at_ 1) 2 nop)
      ; (* the parity bit's second half ends: the next word's sync, or idle *)
        loc "wend_n" [ edge ~goto:"ds1" (always |> at_ 1 |> last_byte) (lv false nop); edge ~goto:"cs1" (always |> at_ 1) (lv true nop) ]
      ; (* the idle levels on the edge (an entry action comes 5 cycles after it) *)
        loc "wend_i" [ edge ~goto:"idle" (always |> at_ 1) (idle nop) ]
      ]
  }
;;

(** MIL-STD-1553B word monitor (Check), on [p] / [n] as for [m1553_tx]; [h] cycles per half
    bit, [tol] cycles of tolerance on every transition. A command / status sync starts with P
    rising from idle, a data sync with N rising; each half of the sync must last 3 half bits,
    then Manchester bits: a transition 1 or 2 half bits after the last mid-bit one, within
    [tol] (else UNEXPECTED, or TIMEOUT when missing). Pushed per word: the sync type (0x00
    command / status, 0x80 data, R2 partial push), then the two data bytes inverted (P is low
    after a 1's middle: the host inverts). The odd parity over 16 bits and the parity bit is
    checked in the engine although flag 6 covers 8: the first byte's parity picks one of two
    location families for the second byte (a parity error is UNEXPECTED at the parity bit's
    middle). The IRQ rises per word. Policy recover: set the recover location to 0. *)
let m1553_monitor ~p ~n ~h ~tol =
  let near k g = g |> window ((k * h) - tol - 1) ((k * h) + tol - 1) in
  let past k g = g |> at ((k * h) + tol) in
  let w ?inv ?irq name edges = loc ?inv ?irq name ~watch:(bit p) ~policy:Policy.recover edges in
  let inv k = 0, (k * h) + tol in
  let shift = nop |> rx ~pin:p Rx_op.shift_msb |> cnt Cnt_op.dec |> reset 0 in
  let ch g = g |> changes p in
  (* byte k after a middle ("m") or a boundary ("b"); [full] leaves at the 8th bit *)
  let byte_locs m b ~full ~full_act =
    [ w m ~inv:(inv 2) [ edge ~goto:full (always |> flag Flag.cnt_zero) full_act; edge ~goto:b (always |> ch |> near 1) (nop |> reset 0); edge ~goto:m (always |> ch |> near 2) shift ]
    ; w b ~inv:(inv 1) [ edge ~goto:m (always |> ch |> near 1) shift ]
    ]
  in
  (* the parity bit: a 1 leaves P low after its middle; [ok_lo] / [ok_hi] the flag 6 guard
     that makes the total odd *)
  let parity_locs m b ~ok_lo ~ok_hi =
    [ w m ~inv:(inv 2)
        [ edge ~goto:"pend" (always |> ch |> near 2 |> pin_lo p |> ok_lo) (nop |> reset 0)
        ; edge ~goto:"pend" (always |> ch |> near 2 |> pin_hi p |> ok_hi) (nop |> reset 0)
        ; edge ~goto:b (always |> ch |> near 1) (nop |> reset 0)
        ]
    ; w b ~inv:(inv 1)
        [ edge ~goto:"pend" (always |> ch |> near 1 |> pin_lo p |> ok_lo) (nop |> reset 0)
        ; edge ~goto:"pend" (always |> ch |> near 1 |> pin_hi p |> ok_hi) (nop |> reset 0)
        ]
    ]
  in
  let odd_flag g = g |> flag Flag.rx_parity
  and even_flag g = g |> not_flag Flag.rx_parity in
  { name = "m1553_monitor"
  ; locs =
      [ (* a sync from an idle bus only after a bit time of quiet (so that after a violation the
           rest of a word is not taken for syncs) *)
        loc "idle" ~entry:(nop |> reset 0) ~policy:Policy.recover
          [ edge ~goto:"idle" (always |> changes p |> changes n) (nop |> reset 0); edge ~goto:"quiet" (always |> at (2 * h) |> pin_lo p |> pin_lo n) nop ]
      ; loc "quiet" ~accepting:true ~policy:Policy.recover
          [ edge ~goto:"cs" (always |> rises p |> pin_lo n) (nop |> reset 0); edge ~goto:"ds" (always |> rises n |> pin_lo p) (nop |> reset 0) ]
      ; (* the sync's middle: P is low after a command sync's, high after a data sync's *)
        w "cs" ~inv:(inv 3) [ edge ~goto:"smid" (always |> ch |> near 3) (nop |> reset 0 |> rx ~pin:p Rx_op.shift_msb) ]
      ; w "ds" ~inv:(inv 3) [ edge ~goto:"smid" (always |> ch |> near 3) (nop |> reset 0 |> rx ~pin:p Rx_op.shift_msb) ]
      ; w "smid" [ edge ~goto:"sm" always (rx_push_partial nop |> cnt Cnt_op.load8) ]
      ; (* after the sync's middle: the first bit's boundary at 3 half bits, or its middle at 4 *)
        w "sm" ~inv:(inv 4) [ edge ~goto:"b1" (always |> ch |> near 3) (nop |> reset 0); edge ~goto:"m1" (always |> ch |> near 4) shift ]
      ]
      @ byte_locs "m1" "b1" ~full:"p1" ~full_act:nop
      @ [ (* the first byte's parity picks the family; the clock keeps running *)
          w "p1" [ edge ~goto:"m2o" (always |> flag Flag.rx_parity) (nop |> rx Rx_op.push |> cnt Cnt_op.load8); edge ~goto:"m2e" always (nop |> rx Rx_op.push |> cnt Cnt_op.load8) ]
        ]
      @ byte_locs "m2e" "b2e" ~full:"pme" ~full_act:(nop |> rx Rx_op.push)
      @ byte_locs "m2o" "b2o" ~full:"pmo" ~full_act:(nop |> rx Rx_op.push)
      @ (* byte 1 even: the parity bit's value is NOT (byte 2's parity); odd: equal to it. A
           value of 1 is P low; flag 6 is the parity of the inverted byte, the same *)
      parity_locs "pme" "pbe" ~ok_lo:even_flag ~ok_hi:odd_flag
      @ parity_locs "pmo" "pbo" ~ok_lo:odd_flag ~ok_hi:even_flag
      @ [ (* the parity bit's end, half a bit after its middle: the bus goes idle, or the next
           word's sync has started there (contiguous words: a data sync keeps N high, a command
           sync keeps P high, so there may be no change to see) *)
          w
            "pend"
            [ edge ~goto:"done" (always |> past 1 |> pin_lo p |> pin_lo n) nop
            ; edge ~goto:"ds_c" (always |> past 1 |> pin_lo p |> pin_hi n) nop
            ; edge ~goto:"cs_c" (always |> past 1 |> pin_hi p |> pin_lo n) nop
            ; edge ~goto:"pend" (always |> ch |> near 1) nop
            ]
        ; loc "done" ~irq:true [ edge ~goto:"quiet" always nop ]
        ; (* a contiguous word's sync: its middle 4 half bits after the parity bit's middle *)
          w "cs_c" ~irq:true ~inv:(inv 4) [ edge ~goto:"smid" (always |> ch |> near 4) (nop |> reset 0 |> rx ~pin:p Rx_op.shift_msb) ]
        ; w "ds_c" ~irq:true ~inv:(inv 4) [ edge ~goto:"smid" (always |> ch |> near 4) (nop |> reset 0 |> rx ~pin:p Rx_op.shift_msb) ]
        ]
  }
;;

(* ---- MicroWire serial EEPROM (93C46, x16): CS, SK, DI, DO ---- *)

(** MicroWire controller for a 93C46 in x16 organisation (Drive; WO-4.2 batch 2, 2026-12-07).
    Pins [cs], [sk], [di], [do_]; [hp] cycles per SK half period. Each instruction is TX FIFO
    bytes sent MSB first on DI, changed while SK is low (the EEPROM takes DI as SK rises): the
    host pads the start bit, opcode, 6-bit address (and the 16 data bits of a WRITE) with
    leading zeros to whole bytes (the EEPROM waits for the first 1 after CS rises), and pushes
    two more bytes for a READ's 16 data clocks. DO is sampled at the end of every SK high (the
    EEPROM changes it after the rise) and every byte pushed: a READ's last two bytes are the
    data. The instruction ends when the TX FIFO is empty (the host pushes it whole): CS falls.
    If its last byte is marked (TX address bit 15, R3: WRITE, ERASE, ERAL, WRAL), CS then rises
    again after [tcs] cycles and the controller waits (at /512) for DO to go high (ready) within
    [twc] ticks, else a TIMEOUT in "busy". The IRQ rises per instruction. *)
let mw_controller ~cs ~sk ~di ~do_ ~hp ~tcs ~twc =
  let tw ?g next a = edge ~goto:next (always |> (match g with Some g -> g | None -> Fn.id) |> at (hp - 1)) (a |> reset 0) in
  let l ?inv ?irq ?accepting ?entry ?prescale name edges = loc ?inv ?irq ?accepting ?entry ?prescale ~policy:Policy.recover name edges in
  { name = "mw_controller"
  ; locs =
      [ l "idle" ~entry:(nop |> set cs false |> set sk false |> set di false) ~accepting:true
          [ edge ~goto:"lo" (always |> not_flag Flag.tx_empty) (nop |> set cs true |> tx Tx_op.load_rev |> cnt Cnt_op.load8 |> reset 0) ]
      ; l "lo" [ tw "lo2" (nop |> send_bit di |> tx Tx_op.shift) ]
      ; l "lo2" [ tw "hi" (nop |> set sk true) ]
      ; l "hi" [ tw "nx" (nop |> set sk false |> rx ~pin:do_ Rx_op.shift_msb |> cnt Cnt_op.dec) ]
      ; l "nx" [ edge ~goto:"byte" (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push); edge ~goto:"lo" always (nop |> reset 0) ]
      ; l "byte"
          [ edge ~goto:"lo" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load_rev |> cnt Cnt_op.load8 |> reset 0)
          ; edge ~goto:"poll" (always |> last_byte) (nop |> set cs false |> set di false |> reset 0)
          ; edge ~goto:"done" always (nop |> set cs false |> set di false)
          ]
      ; (* the ready status: CS low for tCS, then high: DO low while the write runs *)
        l "poll" [ edge ~goto:"busy" (always |> at (tcs - 1)) (nop |> set cs true |> reset 0) ]
      ; (* DO shows the status only tSV after CS rises: the first look is at least 512 cycles
           later. Entering a /512 location from a /1 one, the clock has already counted 2 at
           /1 (the edge's cycle and the first fetch cycle) [Measured: test_microwire.ml], and
           the prescaler runs free: [after 4] is 2 to 3 ticks *)
        l "busy" ~prescale:Prescale.div512 ~inv:(0, twc) [ edge ~goto:"rdy" (always |> pin_hi do_ |> after 4) nop ]
      ; l "rdy" [ edge ~goto:"done" always (nop |> set cs false) ]
      ; l "done" ~irq:true [ edge ~goto:"idle" always nop ]
      ]
  }
;;

(** MicroWire monitor for a 93C46 x16 (Check). After CS rises, DI's first 1 at an SK rise is
    the start bit; the opcode (2 bits) picks the path by pin guards at its two SK rises, and the
    opcode and address (8 bits at SK rises) are pushed as one byte. READ (10): DO must be 0 at
    the address's last SK fall (the dummy bit; else a TIMEOUT in "dummy"), then 16 data bits
    taken from DO at SK falls are pushed (two bytes). WRITE (01): 16 data bits from DI at SK
    rises are pushed. Other opcodes push nothing more. DI must not change while SK is high
    (else UNEXPECTED). CS falling ends the instruction: the IRQ rises. Policy recover: set the
    recover location to 0. *)
let mw_monitor ~cs ~sk ~di ~do_ =
  let w ?inv ?irq ?(watch = 0) name edges = loc ?inv ?irq ~watch ~policy:Policy.recover name edges in
  let r g = g |> rises sk
  and f g = g |> falls sk in
  let end_ = edge ~goto:"done" (always |> falls cs) nop in
  let sh pin = nop |> rx ~pin Rx_op.shift_msb |> cnt Cnt_op.dec in
  (* bits from [pin] at SK rises (DI) or falls (DO) until the byte is full, then [next];
     [last_fall] is an extra edge for the high location (first) *)
  let bits ?(at_fall = false) ?(last_fall = []) name ~pin ~next =
    let take, other = if at_fall then f, r else r, f in
    let full = edge ~goto:next (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> cnt Cnt_op.load8) in
    [ w name [ full; edge ~goto:(name ^ "h") (always |> take) (sh pin); end_ ]
    ; (* a byte taken at falls completes here: its last bit has no rise after it *)
      w (name ^ "h") ~watch:(if at_fall then 0 else bit di) (last_fall @ (if at_fall then [ full ] else []) @ [ edge ~goto:name (always |> other) nop; end_ ])
    ]
  in
  (* the opcode bit at an SK rise: one high location per value *)
  let op name ~one ~zero = w name [ edge ~goto:one (always |> r |> pin_hi di) (sh di); edge ~goto:zero (always |> r |> pin_lo di) (sh di); end_ ] in
  let high name next = w name ~watch:(bit di) [ edge ~goto:next (always |> f) nop; end_ ] in
  { name = "mw_monitor"
  ; locs =
      [ loc "idle" ~accepting:true ~policy:Policy.recover [ edge ~goto:"wst" (always |> rises cs) nop ]
      ; (* leading zeros, then the start bit *)
        w "wst" [ edge ~goto:"sth" (always |> r |> pin_hi di) (nop |> cnt Cnt_op.load8); edge ~goto:"wst" (always |> r) nop; edge ~goto:"wst" (always |> f) nop; end_ ]
      ; high "sth" "o1"
      ; op "o1" ~one:"o1h1" ~zero:"o1h0"
      ; high "o1h1" "o2_1"
      ; high "o1h0" "o2_0"
      ; op "o2_1" ~one:"o2h_ot" ~zero:"o2h_rd"
      ; op "o2_0" ~one:"o2h_wr" ~zero:"o2h_ot"
      ; high "o2h_rd" "ard"
      ; high "o2h_wr" "awr"
      ; high "o2h_ot" "aot"
      ]
      @ (* READ: at the address's last fall (the byte full) DO must be the dummy 0 *)
      bits "ard" ~pin:di ~next:"rd1" ~last_fall:[ edge ~goto:"dummy" (always |> f |> flag Flag.cnt_zero |> pin_hi do_) nop ]
      @ bits "rd1" ~at_fall:true ~pin:do_ ~next:"rd2"
      @ bits "rd2" ~at_fall:true ~pin:do_ ~next:"tail"
      @ bits "awr" ~pin:di ~next:"wr1"
      @ bits "wr1" ~pin:di ~next:"wr2"
      @ bits "wr2" ~pin:di ~next:"tail"
      @ bits "aot" ~pin:di ~next:"tail"
      @ [ (* the byte just completed is pushed on the way in; then until CS falls *)
          w "tail" [ edge ~goto:"tail" (always |> r) nop; edge ~goto:"tail" (always |> f) nop; end_ ]
        ; loc "done" ~irq:true [ edge ~goto:"idle" always nop ]
        ; loc "dummy" ~inv:(0, 0) ~policy:Policy.recover []
        ]
  }
;;

(* ---- N64 / GameCube Joybus: one open-drain line, 4 us bit cells ---- *)

(* the receive half shared by the console and the monitor: after a fall ("r_lo", clock 0 from
   it), a rise within [u/2, 3u/2] is a 1 (the pin is high when the rise is taken: shifted), a
   rise within [3u/2, 5u/2) a controller's stop bit (2u low), and the line still low at 5u/2
   a 0 (shifted while low), its rise then within [5u/2, 7u/2]; the next fall comes 4u after
   the last, within [tol]. [u] = cycles per microsecond. *)
let joybus_rx_locs ~pin ~u ~tol ~stop ~gap =
  let w ?inv name edges = loc ?inv name ~watch:(bit pin) ~policy:Policy.recover edges in
  let shift = nop |> rx ~pin Rx_op.shift_msb |> cnt Cnt_op.dec in
  [ w "r_lo" ~inv:(0, (7 * u / 2) + tol)
      [ edge ~goto:"r_hi" (always |> rises pin |> window ((u / 2) - 1) ((3 * u / 2) - 1)) shift
      ; edge ~goto:stop (always |> rises pin |> window ((3 * u / 2) - 1) ((5 * u / 2) - 2)) nop
      ; edge ~goto:"r_0" (always |> at ((5 * u / 2) - 1) |> pin_lo pin) shift
      ]
  ; w "r_0" ~inv:(0, (7 * u / 2) + tol) [ edge ~goto:"r_hi" (always |> rises pin |> window ((5 * u / 2) - 1) ((7 * u / 2) - 1)) nop ]
  ; w "r_hi"
      [ edge ~goto:"r_hi" (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> cnt Cnt_op.load8)
      ; edge ~goto:"r_lo" (always |> falls pin |> window ((4 * u) - tol - 1) ((4 * u) + tol - 1)) (nop |> reset 0)
      ; (* the line stays high: the frame has ended; the bits left (a console's stop bit) are
           pushed on the way, before the IRQ *)
        edge ~goto:gap (always |> at ((4 * u) + tol) |> pin_hi pin) (rx_push_partial nop)
      ]
  ]
;;

(** Joybus console (Drive; WO-4.2 batch 2, 2026-12-07), N64 or GameCube: one line [pin], open
    drain (set the pin's bit in the host's open-drain mask), [u] cycles per microsecond. A
    command is TX FIFO bytes, the last marked (TX address bit 15, R3), each bit MSB first: low
    for 1 us (a 1) or 3 us (a 0) in a 4 us cell; then the console's stop bit (1 us low). Then
    the controller's response is received ([joybus_rx_locs]) into the RX FIFO until its stop
    bit (2 us low): the IRQ. No response within [reply] cycles is a TIMEOUT in "listen"; a bit
    outside its windows is UNEXPECTED or a TIMEOUT. Between bytes the cell is one location
    entry (5 cycles) longer. *)
let joybus_console ~pin ~u ~tol ~reply =
  let low a = a |> set pin false |> reset 0 in
  { name = "joybus_console"
  ; locs =
      [ loc "idle" ~entry:(nop |> set pin true) ~accepting:true
          [ edge ~goto:"bit" (always |> not_flag Flag.tx_empty) (low nop |> tx Tx_op.load_rev |> cnt Cnt_op.load7) ]
      ; loc
          "bit"
          [ edge ~goto:"rest" (always |> at (u - 1) |> flag Flag.tx_bit) (nop |> set pin true)
          ; edge ~goto:"rest" (always |> at ((3 * u) - 1) |> not_flag Flag.tx_bit) (nop |> set pin true)
          ]
      ; loc "rest" [ edge ~goto:"bend" (always |> at ((4 * u) - 1) |> flag Flag.cnt_zero) nop; edge ~goto:"bit" (always |> at ((4 * u) - 1)) (low nop |> tx Tx_op.shift |> cnt Cnt_op.dec) ]
      ; loc "bend" [ edge ~goto:"stop" (always |> last_byte) (low nop); edge ~goto:"bit" always (low nop |> tx Tx_op.load_rev |> cnt Cnt_op.load7) ]
      ; loc "stop" [ edge ~goto:"listen" (always |> at (u - 1)) (nop |> set pin true |> reset 0) ]
      ; loc "listen" ~inv:(0, reply) ~policy:Policy.recover [ edge ~goto:"r_lo" (always |> falls pin) (nop |> reset 0 |> cnt Cnt_op.load8) ]
      ]
      @ joybus_rx_locs ~pin ~u ~tol ~stop:"done" ~gap:"nostop"
      @ [ loc "done" ~irq:true [ edge ~goto:"idle" always nop ]
        ; (* the response ended without the controller's stop bit *)
          loc "nostop" ~inv:(0, 0) ~policy:Policy.recover []
        ]
  }
;;

(** Joybus line monitor (Check): frames of bits ([joybus_rx_locs]) after an idle line of
    [idle_min] cycles; the bytes are pushed as they complete. A frame ends with the
    controller's stop bit (2 us low: nothing more is pushed) or, after the console's stop bit
    (a 1, 1 us low), with the line staying high: the stop bit is then pushed by the R2 partial
    push, as 0x80, so a console frame ends with 0x80 in the RX FIFO; the controller's answer
    may follow at once. The IRQ rises per frame. A cell longer than 4 us + [tol] cannot be told
    from a frame's end. Policy recover: set the recover location to 0. *)
let joybus_monitor ~pin ~u ~tol ~idle_min =
  { name = "joybus_monitor"
  ; locs =
      [ loc "idle" ~entry:(nop |> reset 0) ~accepting:true ~policy:Policy.recover
          [ edge ~goto:"r_lo" (always |> falls pin |> after idle_min) (nop |> reset 0 |> cnt Cnt_op.load8); edge ~goto:"idle" (always |> falls pin) (nop |> reset 0) ]
      ]
      @ joybus_rx_locs ~pin ~u ~tol ~stop:"cstop" ~gap:"gap"
      @ [ loc "cstop" ~irq:true [ edge ~goto:"idle" always nop ]
        ; (* after a console frame the controller's answer comes at once (no idle time) *)
          loc "gap" ~irq:true ~entry:(nop |> reset 0) ~policy:Policy.recover
            [ edge ~goto:"r_lo" (always |> falls pin) (nop |> reset 0 |> cnt Cnt_op.load8); edge ~goto:"idle" (always |> at idle_min) nop ]
        ]
  }
;;

(* ---- Microchip UNI/O: one open-drain line, Manchester bits of period TE, MAK / SAK ---- *)

(** UNI/O master (Drive; WO-4.2 batch 2, 2026-12-07). One line [pin], open drain (set its bit
    in the host's open-drain mask: [set pin true] releases); [q] cycles per quarter bit (TE =
    4q). A 1 is low then high (rising in the middle), a 0 high then low. After [tstby] cycles of
    standby (line high), each command: the start header (low for [thdr] cycles, then 0x55 made by
    the engine, MAK 1 and NoSAK: the line must stay high), then the TX FIFO bytes, each followed
    by MAK (1, or 0 after the last) and the slave's SAK (a 1: low at a quarter, high at three
    quarters; else a TIMEOUT in "nosak"). [`Write]: the marked byte (TX address bit 15, R3) is
    the last. [`Read]: the marked byte is the last one written; then one byte is read for each
    further TX byte (sampled at three quarters of each bit, pushed), MAK 0 after the last (when
    the TX FIFO is empty: the host pushes them together). The IRQ rises per command. *)
let unio_master ~mode ~pin ~q ~thdr ~tstby =
  let t k ?g next a = edge ~goto:next (always |> (match g with Some g -> g | None -> Fn.id) |> at ((k * q) - 1)) (a |> reset 0) in
  let hi a = a |> set pin true
  and lo a = a |> set pin false in
  let l ?inv ?irq ?accepting ?entry name edges = loc ?inv ?irq ?accepting ?entry ~policy:Policy.recover name edges in
  (* a bit made from a known value: [name]a is its first half, [name]b its second *)
  let const_bit name v ~next ?(next_act = Fn.id) () =
    [ l (name ^ "a") [ t 2 (name ^ "b") (if v then hi nop else lo nop) ]; l (name ^ "b") [ t 2 next (next_act (if v then lo nop else hi nop)) ] ]
  in
  (* the slave's acknowledge: [sak] wants a 1 (low at q, high at 3q), else NoSAK (high) *)
  let ack name ~sak ~next ~next_act =
    [ l (name ^ "1") [ t 1 (name ^ "2") ~g:(if sak then pin_lo pin else pin_hi pin) nop ]
    ; l (name ^ "2") ~inv:(0, (2 * q) + 4) [ edge ~goto:(name ^ "3") (always |> at ((2 * q) - 1) |> pin_hi pin) (nop |> reset 0) ]
    ; l (name ^ "3") [ t 1 next next_act ]
    ]
  in
  let load = nop |> tx Tx_op.load_rev |> cnt Cnt_op.load7 in
  (* a data bit from tx_sr[0]: first half (low for a 1), then the second *)
  let first_half_from_tx next1 next0 a = [ edge ~goto:next1 (always |> flag Flag.tx_bit) (lo a |> reset 0); edge ~goto:next0 always (hi a |> reset 0) ] in
  { name = (match mode with `Write -> "unio_write" | `Read -> "unio_read")
  ; locs =
      [ l "stby" ~entry:(hi nop |> reset 0) [ edge ~goto:"idle" (always |> at (tstby - 1)) nop ]
      ; l "idle" ~accepting:true [ edge ~goto:"hdr" (always |> not_flag Flag.tx_empty) (lo nop |> reset 0) ]
      ; l "hdr" [ edge ~goto:"h0a" (always |> at (thdr - 1)) (hi nop |> reset 0 |> cnt Cnt_op.load7) ]
      ; (* 0x55: 0, 1, 0, 1, ... the halves high, low, low, high *)
        l "h0a" [ t 2 "h0b" (lo nop) ]
      ; l "h0b" [ t 2 "h1a" (lo nop |> cnt Cnt_op.dec) ]
      ; l "h1a" [ t 2 "h1b" (hi nop) ]
      ; l "h1b" [ t 2 ~g:(flag Flag.cnt_zero) "hmak_a" (lo nop); t 2 "h0a" (hi nop |> cnt Cnt_op.dec) ]
      ]
      @ const_bit "hmak_" true ~next:"hsak1" ~next_act:hi ()
      @ ack "hsak" ~sak:false ~next:"ld" ~next_act:load
      @ [ (* the byte was loaded on the edge in: its first bit's first half from tx_sr[0] *)
          l "ld" (first_half_from_tx "w1" "w0" nop)
        ; (* a written bit's second half; then the next bit, or MAK *)
          l "w1" [ t 2 ~g:(flag Flag.cnt_zero) "wmak" (hi nop); t 2 "wnx" (hi nop |> tx Tx_op.shift |> cnt Cnt_op.dec) ]
        ; l "w0" [ t 2 ~g:(flag Flag.cnt_zero) "wmak" (lo nop); t 2 "wnx" (lo nop |> tx Tx_op.shift |> cnt Cnt_op.dec) ]
        ; l "wnx" (List.map (first_half_from_tx "w1" "w0" nop) ~f:(fun e -> { e with guard = { e.guard with clk = 0; lo = (2 * q) - 1; hi = (2 * q) - 1 } }))
        ; (* MAK after a written byte: 0 only after the last of a write command *)
          l "wmak"
            [ edge
                ~goto:(match mode with `Write -> "mak0a" | `Read -> "rmak1a")
                (always |> at ((2 * q) - 1) |> last_byte)
                ((match mode with `Write -> hi nop | `Read -> lo nop) |> reset 0)
            ; edge ~goto:"mak1a" (always |> at ((2 * q) - 1)) (lo nop |> reset 0)
            ]
        ]
      @ [ l "mak1a" [ t 2 "mak1b" (hi nop) ]; l "mak1b" [ t 2 "sak1" (hi nop) ] ]
      @ ack "sak" ~sak:true ~next:"ld" ~next_act:load
      @ [ l "mak0a" [ t 2 "mak0b" (lo nop) ]; l "mak0b" [ t 2 "esak1" (hi nop) ] ]
      @ ack "esak" ~sak:true ~next:"done" ~next_act:nop
      @ (match mode with
         | `Write -> []
         | `Read ->
           (* MAK 1 after the last written byte, then the read bytes *)
           [ l "rmak1a" [ t 2 "rmak1b" (hi nop) ]; l "rmak1b" [ t 2 "rsak1" (hi nop) ] ]
           @ ack "rsak" ~sak:true ~next:"rld" ~next_act:nop
           @ [ l "rld" [ edge ~goto:"rb" always (nop |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0) ]
             ; (* a read bit: the slave drives; sampled at three quarters *)
               l "rb" [ t 3 "rb2" (nop |> rx ~pin Rx_op.shift_msb |> cnt Cnt_op.dec) ]
             ; l "rb2" [ edge ~goto:"rend" (always |> at (q - 1) |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> reset 0); edge ~goto:"rb" (always |> at (q - 1)) (nop |> reset 0) ]
             ; (* MAK: 1 while more bytes are wanted *)
               l "rend" [ edge ~goto:"mak0a" (always |> flag Flag.tx_empty) (hi nop |> reset 0); edge ~goto:"rmak2a" always (lo nop |> reset 0) ]
             ; l "rmak2a" [ t 2 "rmak2b" (hi nop) ]
             ; l "rmak2b" [ t 2 "rsak2_1" (hi nop) ]
             ]
           @ ack "rsak2_" ~sak:true ~next:"rld" ~next_act:nop)
      @ [ l "done" ~irq:true [ edge ~goto:"idle" always nop ] ]
  }
;;

(** UNI/O bus monitor (Check). After the line has been high for 2 bit times, a low of at least
    [thdr_min] cycles is the start header; the grid starts at its rise: each bit's halves are
    sampled at one and three quarters ([q] cycles per quarter). A bit is valid when its halves
    differ (the second half is its value); both high is NoSAK. Checks: the header byte, its MAK
    1 and NoSAK; each further byte with MAK and the slave's SAK (else a TIMEOUT in "bad", or in
    "sakhdr" for a SAK on the header); MAK 0 ends the command after its SAK (the IRQ). Pushed:
    the bytes after the header. Policy recover: set the recover location to 0. *)
let unio_monitor ~pin ~q ~thdr_min =
  let w ?inv ?irq name edges = loc ?inv ?irq name ~policy:Policy.recover edges in
  let at_ k g = g |> at ((k * q) - 1) in
  (* a bit: [p]q samples the first half and branches, [p]h / [p]l sample the second *)
  let abit p ~one ~zero ~both_hi ~both_lo ~act1 ~act0 =
    [ w (p ^ "q") ~inv:(0, q + 2) [ edge ~goto:(p ^ "h") (always |> at_ 1 |> pin_hi pin) nop; edge ~goto:(p ^ "l") (always |> at_ 1 |> pin_lo pin) nop ]
    ; w (p ^ "h") ~inv:(0, (3 * q) + 2) [ edge ~goto:zero (always |> at_ 3 |> pin_lo pin) act0; edge ~goto:both_hi (always |> at_ 3 |> pin_hi pin) nop ]
    ; w (p ^ "l") ~inv:(0, (3 * q) + 2) [ edge ~goto:one (always |> at_ 3 |> pin_hi pin) act1; edge ~goto:both_lo (always |> at_ 3 |> pin_lo pin) nop ]
    ]
  in
  let ends name edges = w name ~inv:(0, (4 * q) + 2) edges in
  let shift = nop |> rx ~pin Rx_op.shift_msb |> cnt Cnt_op.dec in
  { name = "unio_monitor"
  ; locs =
      [ loc "idle" ~entry:(nop |> reset 0) ~accepting:true ~policy:Policy.recover
          [ edge ~goto:"hdr" (always |> falls pin |> after (8 * q)) (nop |> reset 0); edge ~goto:"idle" (always |> changes pin) (nop |> reset 0) ]
      ; loc "hdr" ~watch:(bit pin) ~policy:Policy.recover [ edge ~goto:"hdq" (always |> rises pin |> after (thdr_min - 1)) (nop |> reset 0 |> cnt Cnt_op.load8) ]
      ]
      @ (* the header byte (not pushed) *)
      abit "hd" ~one:"hde" ~zero:"hde" ~both_hi:"bad" ~both_lo:"bad" ~act1:shift ~act0:shift
      @ [ ends "hde" [ edge ~goto:"hmq" (always |> at_ 4 |> flag Flag.cnt_zero) (nop |> reset 0); edge ~goto:"hdq" (always |> at_ 4) (nop |> reset 0) ] ]
      @ abit "hm" ~one:"hme" ~zero:"bad" ~both_hi:"bad" ~both_lo:"bad" ~act1:nop ~act0:nop
      @ [ ends "hme" [ edge ~goto:"hsq" (always |> at_ 4) (nop |> reset 0) ] ]
      @ (* NoSAK after the header: both halves high *)
      abit "hs" ~one:"sakhdr" ~zero:"bad" ~both_hi:"hse" ~both_lo:"bad" ~act1:nop ~act0:nop
      @ [ ends "hse" [ edge ~goto:"dq" (always |> at_ 4) (nop |> reset 0 |> cnt Cnt_op.load8) ] ]
      @ (* data bytes, then MAK and SAK *)
      abit "d" ~one:"de" ~zero:"de" ~both_hi:"bad" ~both_lo:"bad" ~act1:shift ~act0:shift
      @ [ ends "de" [ edge ~goto:"mq" (always |> at_ 4 |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> reset 0); edge ~goto:"dq" (always |> at_ 4) (nop |> reset 0) ] ]
      @ abit "m" ~one:"m1e" ~zero:"m0e" ~both_hi:"bad" ~both_lo:"bad" ~act1:nop ~act0:nop
      @ [ ends "m1e" [ edge ~goto:"sq" (always |> at_ 4) (nop |> reset 0) ]; ends "m0e" [ edge ~goto:"s0q" (always |> at_ 4) (nop |> reset 0) ] ]
      @ abit "s" ~one:"se" ~zero:"bad" ~both_hi:"bad" ~both_lo:"bad" ~act1:nop ~act0:nop
      @ [ ends "se" [ edge ~goto:"dq" (always |> at_ 4) (nop |> reset 0 |> cnt Cnt_op.load8) ] ]
      @ abit "s0" ~one:"done" ~zero:"bad" ~both_hi:"bad" ~both_lo:"bad" ~act1:nop ~act0:nop
      @ [ loc "done" ~irq:true [ edge ~goto:"idle" always nop ]
        ; loc "bad" ~inv:(0, 0) ~policy:Policy.recover []
        ; loc "sakhdr" ~inv:(0, 0) ~policy:Policy.recover []
        ]
  }
;;

(* ---- ISO/IEC 7816-3 T=0: characters on the I/O line, direct convention ---- *)

(** ISO 7816-3 T=0 reader, character layer (Drive; WO-4.2 batch 2, 2026-12-07). Pins [io]
    (open drain: set its bit in the host's open-drain mask) and [rst]; the card's CLK comes
    from the board; [etu] engine cycles per elementary time unit. RST is low for [trst] cycles,
    then high; then the engine receives characters (the ATR, and later every card answer) and
    sends the TX FIFO's bytes when there are any. A character: start bit (low), 8 data bits LSB
    first, even parity, guard time (2 ETU high). Sending: the parity comes from the bits sent,
    read back into rx_sr (flag 6); a card that signals an error (I/O low at 11 ETU) is a
    TIMEOUT in "tx_err" and the reader halts (the byte has left tx_sr and the next ones are
    queued: the host recovers). Receiving: bits
    sampled at their middles; a parity error is signalled to the card (I/O low from 10.5 ETU for
    1 ETU) and the character is not pushed; a good one is. The IRQ rises when the line has been
    idle for [idle] cycles after characters came. *)
let iso7816_reader ~io ~rst ~etu ~trst ~idle =
  let h = etu / 2 in
  let l ?inv ?irq ?accepting ?entry name edges = loc ?inv ?irq ?accepting ?entry ~policy:Policy.recover name edges in
  { name = "iso7816_reader"
  ; locs =
      [ l "reset" ~entry:(nop |> set rst false |> set io true |> reset 0) [ edge ~goto:"wait" (always |> at (trst - 1)) (nop |> set rst true |> reset 0) ]
      ; (* waiting: a start bit from the card, or a byte to send *)
        l "wait" ~accepting:true
          [ edge ~goto:"r_st" (always |> falls io) (nop |> reset 0)
          ; edge ~goto:"t_bit" (always |> not_flag Flag.tx_empty) (nop |> set io false |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0)
          ]
      ; (* ---- receive ---- *)
        l "r_st" [ edge ~goto:"r_bit" (always |> at (h - 1) |> pin_lo io) (nop |> reset 0 |> cnt Cnt_op.load8); edge ~goto:"wait" (always |> at (h - 1)) nop ]
      ; l "r_bit" [ edge ~goto:"r_par" (always |> at (etu - 1) |> flag Flag.cnt_zero) (nop |> reset 0); edge ~goto:"r_bit" (always |> at (etu - 1)) (nop |> rx ~pin:io Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0) ]
      ; (* the parity bit's middle (clock 0 from the last data bit's middle) *)
        l "r_par"
          [ edge ~goto:"r_ok" (always |> pin_hi io |> flag Flag.rx_parity) (nop |> rx Rx_op.push)
          ; edge ~goto:"r_ok" (always |> pin_lo io |> not_flag Flag.rx_parity) (nop |> rx Rx_op.push)
          ; edge ~goto:"r_bad" always nop
          ]
      ; (* a good character: the guard time, then the next one or idle *)
        l "r_ok" [ edge ~goto:"gap" (always |> at etu) (nop |> reset 0) ]
      ; (* a parity error: I/O low from 10.5 ETU (one ETU after the parity bit's middle) *)
        l "r_bad" [ edge ~goto:"r_sig" (always |> at (etu - 1)) (nop |> set io false |> reset 0) ]
      ; l "r_sig" [ edge ~goto:"gap" (always |> at (etu - 1)) (nop |> set io true |> reset 0) ]
      ; l "gap" ~irq:false
          [ edge ~goto:"r_st" (always |> falls io) (nop |> reset 0)
          ; edge ~goto:"t_bit" (always |> after etu |> not_flag Flag.tx_empty) (nop |> set io false |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0)
          ; edge ~goto:"done" (always |> at idle) nop
          ]
      ; l "done" ~irq:true [ edge ~goto:"wait" always nop ]
      ; (* ---- send: start bit already low ---- *)
        l "t_bit" [ edge ~goto:"t_rb" (always |> at (etu - 1)) (nop |> send_bit io |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0) ]
      ; (* read the bit back half an ETU later, for the parity *)
        l "t_rb" [ edge ~goto:"t_nx" (always |> at (h - 1)) (nop |> rx ~pin:io Rx_op.shift_lsb) ]
      ; l "t_nx" [ edge ~goto:"t_par" (always |> at (etu - 1) |> flag Flag.cnt_zero) (nop |> reset 0); edge ~goto:"t_rb" (always |> at (etu - 1)) (nop |> send_bit io |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0) ]
      ; (* the parity bit: 1 when the 8 bits have an odd number of ones (a location entry late) *)
        l "t_par" [ edge ~goto:"t_g2" (always |> flag Flag.rx_parity) (nop |> set io true |> reset 0); edge ~goto:"t_g2" always (nop |> set io false |> reset 0) ]
      ; (* the guard time: released; the card may pull I/O low at 10.5 ETU *)
        l "t_g2" [ edge ~goto:"t_chk" (always |> at (etu - 1)) (nop |> set io true |> reset 0) ]
      ; (* sampled at 11 ETU, inside the error signal's window (10.5 to 11.5 at least) *)
        l "t_chk" [ edge ~goto:"tx_err" (always |> at (etu - 1) |> pin_lo io) nop; edge ~goto:"gap" (always |> at (etu - 1)) (nop |> reset 0) ]
      ; (* halt: the bytes after this one are already queued, so the host decides *)
        loc "tx_err" ~inv:(0, 0) ~policy:Policy.halt []
      ]
  }
;;

(** ISO 7816-3 T=0 I/O-line monitor (Check), direct convention, [etu] engine cycles per ETU.
    Characters in either direction: start bit, 8 bits LSB first, even parity, guard time. A good
    character is pushed; a parity error is a TIMEOUT in "perr" (the receiver should then signal
    it); an error signal (I/O low at 10.5 ETU) after a character with good parity is a TIMEOUT in
    "esig" (sampled at 11 ETU); a start bit sooner than 12 ETU after the previous one is
    UNEXPECTED. The IRQ rises
    when the line has been idle for [idle] cycles after characters. Policy recover: set the
    recover location to 0. *)
let iso7816_monitor ~io ~etu ~idle =
  let h = etu / 2 in
  let l ?inv ?irq ?(watch = 0) name edges = loc ?inv ?irq ~watch ~policy:Policy.recover name edges in
  { name = "iso7816_monitor"
  ; locs =
      [ l "idle" [ edge ~goto:"st" (always |> falls io) (nop |> reset 0) ]
      ; l "st" [ edge ~goto:"bit" (always |> at (h - 1) |> pin_lo io) (nop |> reset 0 |> cnt Cnt_op.load8); edge ~goto:"idle" (always |> at (h - 1)) nop ]
      ; l "bit" [ edge ~goto:"par" (always |> at (etu - 1) |> flag Flag.cnt_zero) (nop |> reset 0); edge ~goto:"bit" (always |> at (etu - 1)) (nop |> rx ~pin:io Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0) ]
      ; l "par"
          [ edge ~goto:"g" (always |> pin_hi io |> flag Flag.rx_parity) (nop |> rx Rx_op.push)
          ; edge ~goto:"g" (always |> pin_lo io |> not_flag Flag.rx_parity) (nop |> rx Rx_op.push)
          ; edge ~goto:"perr" always nop
          ]
      ; (* the guard time's start: 10.5 ETU from the start bit's fall *)
        l "g" [ edge ~goto:"esig" (always |> at (etu + h - 1) |> pin_lo io) (nop |> reset 0); edge ~goto:"g2" (always |> at (etu + h - 1)) (nop |> reset 0) ]
      ; (* from 11 ETU: no start bit before 12 *)
        l "g2" ~watch:(bit io) [ edge ~goto:"st" (always |> falls io |> after (etu - 1)) (nop |> reset 0); edge ~goto:"done" (always |> at idle) nop ]
      ; l "done" ~irq:true [ edge ~goto:"idle" always nop ]
      ; (* a parity error, then the receiver's error signal: wait for the line to be high *)
        loc "perr" ~inv:(0, 0) ~policy:Policy.continue [ edge ~goto:"wait_hi" (always |> at (etu - 1)) (nop |> reset 0) ]
      ; (* (its edge must not fire in the first EVAL cycle, or no TIMEOUT is logged) *)
        loc "esig" ~inv:(0, 0) ~policy:Policy.continue [ edge ~goto:"wait_hi" (always |> at (etu - 1)) (nop |> reset 0) ]
      ; (* the repeated character: a start bit after at least 1 ETU of high line *)
        l "wait_hi" [ edge ~goto:"st" (always |> falls io |> after (etu - 1)) (nop |> reset 0); edge ~goto:"wait_hi" (always |> changes io) (nop |> reset 0) ]
      ]
  }
;;

(* ---- 1-Wire device (slave), standard speed ---- *)

(** 1-Wire device (Drive; WO-4.2 batch 2, 2026-12-07), standard speed, one line [pin] (open
    drain: set its bit in the host's open-drain mask); [u] cycles per microsecond. A low of at
    least 400 us is a reset: 30 us after the line rises the device answers with a presence pulse
    (120 us low). Then it receives [cmd_bytes] (1 or 2) bytes, LSB first, sampling each slot 30
    us after the master's fall, and pushes them; then it answers read slots from the TX FIFO
    (the host pushes the answer before the command comes: a device cannot tell a read slot from a
    write slot): for a 0 it holds the line low until 30 us after the fall, for a 1 it leaves it;
    when the TX FIFO is empty it receives again (bytes pushed) until the next reset. The IRQ rises
    at each presence pulse. *)
let onewire_device ~pin ~u ~cmd_bytes =
  let us n = (n * u) - 1 in
  let l ?inv ?irq ?accepting ?entry name edges = loc ?inv ?irq ?accepting ?entry ~policy:Policy.recover name edges in
  (* any slot location: a low that lasts 400 us is a reset *)
  let reset_edge = edge ~goto:"rst_lo" (always |> pin_lo pin |> at (us 400)) nop in
  (* receive a byte: [p] waits for the fall, [p]s samples 30 us after it, [p]u waits for the rise *)
  let rx_byte p ~next =
    [ l p [ edge ~goto:next (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> cnt Cnt_op.load8); edge ~goto:(p ^ "s") (always |> falls pin) (nop |> reset 0) ]
    ; l (p ^ "s") [ edge ~goto:(p ^ "u") (always |> at (us 30)) (nop |> rx ~pin Rx_op.shift_lsb |> cnt Cnt_op.dec) ]
    ; (* the line high again (a write 1 rose long before the sample: a level, not a rise) *)
      l (p ^ "u") [ edge ~goto:p (always |> pin_hi pin) nop; reset_edge ]
    ]
  in
  let phases = List.init cmd_bytes ~f:(fun k -> Printf.sprintf "c%d" k) in
  { name = "onewire_device"
  ; locs =
      [ l "idle" ~entry:(nop |> release pin) ~accepting:true [ edge ~goto:"rst_lo" (always |> falls pin) (nop |> reset 0) ]
      ; (* a reset: the line low for 400 us; a shorter low (a slot of nobody's) back to idle *)
        l "rst_lo" [ edge ~goto:"pres_w" (always |> rises pin |> after (us 400)) (nop |> reset 0); edge ~goto:"idle" (always |> rises pin) nop ]
      ; l "pres_w" [ edge ~goto:"pres" (always |> at (us 30)) (nop |> set pin false |> reset 0) ]
      ; l "pres" ~irq:true [ edge ~goto:"pres_up" (always |> at (us 120)) (nop |> release pin |> cnt Cnt_op.load8) ]
      ; (* the presence pulse ends; the line must come up (else another reset is going on) *)
        l "pres_up" [ edge ~goto:(List.hd_exn phases) (always |> pin_hi pin) nop ]
      ]
      @ List.concat (List.mapi phases ~f:(fun k p -> rx_byte p ~next:(if k = cmd_bytes - 1 then "t_ld" else List.nth_exn phases (k + 1))))
      @ [ (* the answer from the TX FIFO, bit by bit *)
          l "t_ld" [ edge ~goto:"r" (always |> flag Flag.tx_empty) (nop |> cnt Cnt_op.load8); edge ~goto:"t" always (nop |> tx Tx_op.load |> cnt Cnt_op.load8) ]
        ; l "t"
            [ edge ~goto:"t_ld" (always |> flag Flag.cnt_zero) nop
            ; edge ~goto:"t0" (always |> falls pin |> not_flag Flag.tx_bit) (nop |> set pin false |> reset 0)
            ; edge ~goto:"t1" (always |> falls pin) (nop |> reset 0)
            ]
        ; l "t0" [ edge ~goto:"t1" (always |> at (us 30)) (nop |> release pin) ]
        ; l "t1" [ edge ~goto:"t" (always |> pin_hi pin) (nop |> tx Tx_op.shift |> cnt Cnt_op.dec); reset_edge ]
        ]
      @ rx_byte "r" ~next:"r"
  }
;;

(** 1-Wire bus monitor (Check), standard speed, [u] cycles per microsecond. Reset: low at least
    480 us (a low of 120 to 480 us is UNEXPECTED); presence: its fall 15 to 60 us after the reset's
    rise (none within 60 us is a TIMEOUT in "nopres"), low 60 to 240 us. Slots: low at least 1 us,
    taken 30 us after the fall (low there is a 0), 60 to 120 us long in all (a low of more than
    120 us that is not a reset is UNEXPECTED), a recovery of at least 1 us before the next fall.
    Bytes are pushed LSB first; the IRQ rises at each presence. Policy recover: set the recover
    location to 0. *)
let onewire_monitor ~pin ~u =
  let us n = (n * u) - 1 in
  let w ?inv ?irq name edges = loc ?inv ?irq name ~watch:(bit pin) ~policy:Policy.recover edges in
  { name = "onewire_monitor"
  ; locs =
      [ loc "idle" ~accepting:true ~policy:Policy.recover [ edge ~goto:"lo" (always |> falls pin) (nop |> reset 0) ]
      ; (* a low: a reset if it lasts 480 us *)
        w "lo" [ edge ~goto:"rst_up" (always |> rises pin |> after (us 480)) (nop |> reset 0); edge ~goto:"idle" (always |> rises pin |> window 0 (us 120)) nop ]
      ; w "rst_up" ~inv:(0, us 60) [ edge ~goto:"pres" (always |> falls pin |> window (us 15) (us 60)) (nop |> reset 0) ]
      ; w "pres" ~irq:true [ edge ~goto:"slots" (always |> rises pin |> window (us 60) (us 240)) (nop |> reset 0 |> cnt Cnt_op.load8) ]
      ; (* slots *)
        loc "slots" ~policy:Policy.recover
          [ edge ~goto:"slots" (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> cnt Cnt_op.load8)
          ; edge ~goto:"s_lo" (always |> falls pin |> after (us 1)) (nop |> reset 0)
          ]
      ; w "s_lo" [ edge ~goto:"s_hi" (always |> rises pin |> window (us 1) (us 30)) nop; edge ~goto:"s_0" (always |> at (us 30) |> pin_lo pin) (nop |> rx ~pin Rx_op.shift_lsb |> cnt Cnt_op.dec) ]
      ; (* a 1 (or the master's 1): shifted at 30 us while high *)
        w "s_hi" [ edge ~goto:"s_end" (always |> at (us 30) |> pin_hi pin) (nop |> rx ~pin Rx_op.shift_lsb |> cnt Cnt_op.dec) ]
      ; w "s_0" [ edge ~goto:"s_end" (always |> rises pin |> window (us 30) (us 120)) nop; edge ~goto:"rst_lo2" (always |> at (us 120) |> pin_lo pin) nop ]
      ; (* the slot's end: at least 60 us from its fall *)
        w "s_end" [ edge ~goto:"slots" (always |> after (us 60)) (nop |> reset 0) ]
      ; (* a long low in the slots: a reset if it reaches 480 us *)
        w "rst_lo2" [ edge ~goto:"rst_up" (always |> rises pin |> after (us 480)) (nop |> reset 0) ]
      ]
  }
;;

(* ---- PS/2 host to device: inhibit, request-to-send, device-clocked bits, ACK ---- *)

(** PS/2 host sending to the device (Drive; WO-4.2 batch 2, 2026-12-07). Pins [clk] and [data],
    open drain (set both bits in the host's open-drain mask); [u] cycles per microsecond. For each
    TX FIFO byte: CLK low for 100 us (inhibit), DATA low (the start bit), CLK released; then on
    each CLK fall the device makes, the next bit: the 8 data bits LSB first, the odd parity (from
    the bits read back at each CLK rise: flag 6), the stop bit (DATA released); the device must
    then pull DATA low and make an 11th clock (its ACK; else a TIMEOUT in "noack"), and release
    both. The device must start clocking within [tstart] cycles and each clock edge come within
    [tclk] (else TIMEOUTs). The IRQ rises per byte sent. *)
let ps2_host_send ~clk ~data ~u ~tstart ~tclk =
  let us n = (n * u) - 1 in
  let l ?inv ?irq ?accepting ?entry name edges = loc ?inv ?irq ?accepting ?entry ~policy:Policy.recover name edges in
  let fall g = g |> falls clk
  and rise g = g |> rises clk in
  { name = "ps2_host_send"
  ; locs =
      [ l "idle" ~entry:(nop |> release clk |> release data) ~accepting:true
          [ edge ~goto:"inh" (always |> not_flag Flag.tx_empty) (nop |> set clk false |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0) ]
      ; l "inh" [ edge ~goto:"rts" (always |> at (us 100)) (nop |> set data false |> reset 0) ]
      ; l "rts" [ edge ~goto:"wf" (always |> at (us 5)) (nop |> release clk |> reset 0) ]
      ; (* a bit on each CLK fall; read back at the rise *)
        l "wf" ~inv:(0, tstart) [ edge ~goto:"wr" (always |> fall) (nop |> send_bit data |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0) ]
      ; l "wr" ~inv:(0, tclk) [ edge ~goto:"wfp" (always |> rise |> flag Flag.cnt_zero) (nop |> rx ~pin:data Rx_op.shift_lsb |> reset 0); edge ~goto:"wf2" (always |> rise) (nop |> rx ~pin:data Rx_op.shift_lsb |> reset 0) ]
      ; l "wf2" ~inv:(0, tclk) [ edge ~goto:"wr" (always |> fall) (nop |> send_bit data |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0) ]
      ; (* the parity: 1 (released) when the 8 bits have an even number of ones *)
        l "wfp" ~inv:(0, tclk) [ edge ~goto:"wrp" (always |> fall |> flag Flag.rx_parity) (nop |> set data false |> reset 0); edge ~goto:"wrp" (always |> fall) (nop |> release data |> reset 0) ]
      ; l "wrp" ~inv:(0, tclk) [ edge ~goto:"wfs" (always |> rise) (nop |> reset 0) ]
      ; l "wfs" ~inv:(0, tclk) [ edge ~goto:"wrs" (always |> fall) (nop |> release data |> reset 0) ]
      ; l "wrs" ~inv:(0, tclk) [ edge ~goto:"wack" (always |> rise) (nop |> reset 0) ]
      ; (* the ACK: DATA low at the 11th clock's fall *)
        l "wack" ~inv:(0, tclk) [ edge ~goto:"ackd" (always |> fall |> pin_lo data) (nop |> reset 0); edge ~goto:"noack" (always |> fall) nop ]
      ; l "ackd" ~inv:(0, tclk) [ edge ~goto:"done" (always |> pin_hi clk |> pin_hi data) nop ]
      ; l "done" ~irq:true [ edge ~goto:"idle" always nop ]
      ; l "noack" ~inv:(0, 0) []
      ]
  }
;;

(** PS/2 host-to-device monitor (Check), [u] cycles per microsecond. A request-to-send is CLK
    low for at least 100 us with DATA going low (the start bit), then CLK released; then the
    device's 11 clocks: bits taken at CLK rises (DATA may change only while CLK is low: else
    UNEXPECTED): 8 data bits LSB first (pushed), the parity (odd; else a TIMEOUT in "par_bad"), the
    stop bit (1; else a TIMEOUT in "stop_bad"), and the ACK (DATA low at the 11th CLK fall; else
    a TIMEOUT in "noack"). The IRQ rises per byte. Policy recover: set the recover location to 0. *)
let ps2_h2d_monitor ~clk ~data ~u =
  let us n = (n * u) - 1 in
  let w ?inv ?irq ?(watch = 0) name edges = loc ?inv ?irq ~watch ~policy:Policy.recover name edges in
  let rise g = g |> rises clk
  and fall g = g |> falls clk in
  { name = "ps2_h2d_monitor"
  ; locs =
      [ w "idle" [ edge ~goto:"inh" (always |> fall |> pin_hi data) (nop |> reset 0) ]
      ; (* the inhibit: CLK low, then DATA low after 100 us, then CLK released *)
        w "inh" [ edge ~goto:"rts" (always |> falls data |> pin_lo clk |> after (us 100)) nop; edge ~goto:"idle" (always |> rises clk) nop ]
      ; w "rts" [ edge ~goto:"st" (always |> rise |> pin_lo data) (nop |> cnt Cnt_op.load8) ]
      ; (* the request to send was the start bit; from the device's first fall, each bit's low
           phase ("b_lo": DATA may change) and high phase ("b_hi": DATA steady) *)
        w "st" [ edge ~goto:"b_lo" (always |> fall) nop ]
      ; w "b_lo" [ edge ~goto:"b_hi" (always |> rise) (nop |> rx ~pin:data Rx_op.shift_lsb |> cnt Cnt_op.dec) ]
      ; w "b_hi" ~watch:(bit data) [ edge ~goto:"p_wait" (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push); edge ~goto:"b_lo" (always |> fall) nop ]
      ; w "p_wait" ~watch:(bit data) [ edge ~goto:"p_r" (always |> fall) nop ]
      ; (* the parity bit at the next rise: odd over 9 *)
        w "p_r"
          [ edge ~goto:"s_f" (always |> rise |> pin_hi data |> not_flag Flag.rx_parity) nop
          ; edge ~goto:"s_f" (always |> rise |> pin_lo data |> flag Flag.rx_parity) nop
          ; edge ~goto:"par_bad" (always |> rise) nop
          ]
      ; w "s_f" [ edge ~goto:"s_r" (always |> fall) nop ]
      ; (* the stop bit (the host releases DATA while CLK is low) *)
        w "s_r" [ edge ~goto:"a_f" (always |> rise |> pin_hi data) nop; edge ~goto:"stop_bad" (always |> rise) nop ]
      ; w "a_f" [ edge ~goto:"a_up" (always |> fall |> pin_lo data) nop; edge ~goto:"noack" (always |> fall) nop; edge ~goto:"a_f" (always |> changes data) nop ]
      ; w "a_up" [ edge ~goto:"done" (always |> pin_hi clk |> pin_hi data) nop ]
      ; loc "done" ~irq:true [ edge ~goto:"idle" always nop ]
      ; loc "par_bad" ~inv:(0, 0) ~policy:Policy.recover []
      ; loc "stop_bad" ~inv:(0, 0) ~policy:Policy.recover []
      ; loc "noack" ~inv:(0, 0) ~policy:Policy.recover []
      ]
  }
;;

(* ---- ARINC 429: bipolar return-to-zero on a differential pair, seen as two logic lines ---- *)

(** ARINC 429 word transmitter (Drive; WO-4.2 batch 2, 2026-12-07). Pins [a] / [b] are the
    two halves of the bipolar line at a logic-level line driver: a 1 is A high, B low for the
    first half of its bit time, a 0 is B high, A low; both are low (null) for the second half
    and between words. [h] cycles per half bit; [gap] bit times of null after each word (at
    least 4). A word is 4 TX FIFO bytes, each sent LSB first (bit 1 is byte 0's bit 0); the
    host marks the 4th byte (TX address bit 15, R3) and the engine sends only its low 7 bits:
    bit 32 is the odd parity over the word, made by the engine (two location families, by
    the parity of the bits sent so far). The ARINC label is sent MSB first: the host
    bit-reverses it into byte 0. If the FIFO has no next byte within a word, the load gives
    0xFF (not caught). *)
let a429_tx ~a ~b ~h ~gap =
  let t ?g goto act = edge ~goto (always |> (match g with Some g -> g | None -> Fn.id) |> at (h - 1)) (act |> reset 0) in
  let one = nop |> set a true |> set b false
  and zero = nop |> set a false |> set b true
  and null = nop |> set a false |> set b false in
  let l ?entry ?accepting name edges = loc ?entry ?accepting ~policy:Policy.halt name edges in
  let s k = Int.to_string k in
  (* s: the parity of the bits sent so far, including the one being sent *)
  let fam k =
    [ l ("h1_" ^ s k) [ t ~g:(flag Flag.cnt_zero) ("nl_" ^ s k) null; t ("n_" ^ s k) (null |> tx Tx_op.shift |> cnt Cnt_op.dec) ]
    ; l ("h0_" ^ s k) [ t ~g:(flag Flag.cnt_zero) ("nl_" ^ s k) null; t ("n_" ^ s k) (null |> tx Tx_op.shift |> cnt Cnt_op.dec) ]
    ; l ("n_" ^ s k) [ t ~g:(flag Flag.tx_bit) ("h1_" ^ s (1 - k)) one; t ("h0_" ^ s k) zero ]
    ; (* a byte's last null half: the next byte is loaded, then its first bit at the half's end *)
      l ("nl_" ^ s k) [ edge ~goto:("nld_" ^ s k) (always |> after 2) (nop |> tx Tx_op.load |> cnt Cnt_op.load7) ]
    ; l ("nld_" ^ s k) [ edge ~goto:("nldL_" ^ s k) (always |> after 3 |> last_byte) nop; t ~g:(flag Flag.tx_bit) ("h1_" ^ s (1 - k)) one; t ("h0_" ^ s k) zero ]
    ; (* the marked byte: 7 bits, then the parity bit *)
      l ("nldL_" ^ s k) [ t ~g:(flag Flag.tx_bit) ("hL1_" ^ s (1 - k)) one; t ("hL0_" ^ s k) zero ]
    ; l ("hL1_" ^ s k) [ t ("nL_" ^ s k) (null |> tx Tx_op.shift |> cnt Cnt_op.dec) ]
    ; l ("hL0_" ^ s k) [ t ("nL_" ^ s k) (null |> tx Tx_op.shift |> cnt Cnt_op.dec) ]
    ; l ("nL_" ^ s k) [ t ~g:(flag Flag.cnt_zero) "hP" (if k = 0 then one else zero); t ~g:(flag Flag.tx_bit) ("hL1_" ^ s (1 - k)) one; t ("hL0_" ^ s k) zero ]
    ]
  in
  { name = "a429_tx"
  ; locs =
      [ l "idle" ~entry:null ~accepting:true [ edge ~goto:"ld" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load |> cnt Cnt_op.load7 |> reset 0) ]
      ; l "ld" [ edge ~goto:"h1_1" (always |> flag Flag.tx_bit) (one |> reset 0); edge ~goto:"h0_0" always (zero |> reset 0) ]
      ]
      @ fam 0
      @ fam 1
      @ [ l "hP" [ t "gap" null ]
        ; (* the parity bit's null half and the gap *)
          l "gap" [ edge ~goto:"idle" (always |> at (((1 + (2 * gap)) * h) - 1)) nop ]
        ]
  }
;;

(** ARINC 429 word monitor (Check), on [a] / [b] as for [a429_tx]; [h] cycles per half bit,
    [tol] cycles of tolerance on every transition. A bit starts with A rising (1) or B rising
    (0) while the other line is low; that line falls half a bit later; the next bit starts one
    bit time after this one's start (each within [tol]; any other change is UNEXPECTED, a
    missing one a TIMEOUT). The 4 bytes of a word are pushed as received (bit 1 in byte 0's
    bit 0). The odd parity over all 32 bits is checked in the engine although flag 6 covers 8:
    each byte's parity picks one of two location families for the next (a parity error is a
    TIMEOUT in "par_bad", the word still pushed). After a word the line must stay null for 4
    bit times (else UNEXPECTED in "gap"); from reset or after a violation a word is taken only
    after a bit time of NULL. The IRQ rises per good word. Policy recover: set the
    recover location to 0. *)
let a429_monitor_gen ~v2 ~a ~b ~h ~tol =
  let near k g = g |> window ((k * h) - tol - 1) ((k * h) + tol - 1) in
  let w ?inv ?irq name edges = loc ?inv ?irq name ~watch:(bit a lor bit b) ~policy:Policy.recover edges in
  let inv k = 0, (k * h) + tol in
  let shift = nop |> rx ~pin:a Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0 in
  (* family f: the bits of one byte; [d] the decision after its last bit *)
  let fam f d =
    [ w ("z" ^ f) ~inv:(inv 2)
        [ edge ~goto:("hA" ^ f) (always |> rises a |> pin_lo b |> near 2) shift; edge ~goto:("hB" ^ f) (always |> rises b |> pin_lo a |> near 2) shift ]
    ; w ("hA" ^ f) ~inv:(inv 1) [ edge ~goto:d (always |> falls a |> near 1 |> flag Flag.cnt_zero) nop; edge ~goto:("z" ^ f) (always |> falls a |> near 1) nop ]
    ; w ("hB" ^ f) ~inv:(inv 1) [ edge ~goto:d (always |> falls b |> near 1 |> flag Flag.cnt_zero) nop; edge ~goto:("z" ^ f) (always |> falls b |> near 1) nop ]
    ]
  in
  let next ~odd ~even = [ edge ~goto:odd (always |> flag Flag.rx_parity) (nop |> rx Rx_op.push |> cnt Cnt_op.load8); edge ~goto:even always (nop |> rx Rx_op.push |> cnt Cnt_op.load8) ] in
  let good = if v2 then rx_push_commit nop else nop |> rx Rx_op.push in
  { name = (if v2 then "a429_monitor_v2" else "a429_monitor")
  ; locs =
      [ (* a word from an idle line only after a bit time of NULL (so that after a violation
           the rest of a word is not taken for a new one) *)
        loc "idle" ~entry:(nop |> reset 0) ~policy:Policy.recover
          [ edge ~goto:"idle" (always |> changes a) (nop |> reset 0); edge ~goto:"idle" (always |> changes b) (nop |> reset 0); edge ~goto:"quiet" (always |> at (2 * h) |> pin_lo a |> pin_lo b) nop ]
      ; loc "quiet" ~accepting:true ~policy:Policy.recover
          [ edge ~goto:"hA0" (always |> rises a |> pin_lo b) (nop |> rx ~pin:a Rx_op.shift_lsb |> cnt Cnt_op.load7 |> reset 0)
          ; edge ~goto:"hB0" (always |> rises b |> pin_lo a) (nop |> rx ~pin:a Rx_op.shift_lsb |> cnt Cnt_op.load7 |> reset 0)
          ]
      ]
      @ fam "0" "d0"
      @ fam "1e" "d1e"
      @ fam "1o" "d1o"
      @ fam "2e" "d2e"
      @ fam "2o" "d2o"
      @ fam "3e" "d3e"
      @ fam "3o" "d3o"
      @ [ (* e / o: the parity of the bytes before this one *)
          w "d0" (next ~odd:"z1o" ~even:"z1e")
        ; w "d1e" (next ~odd:"z2o" ~even:"z2e")
        ; w "d1o" (next ~odd:"z2e" ~even:"z2o")
        ; w "d2e" (next ~odd:"z3o" ~even:"z3e")
        ; w "d2o" (next ~odd:"z3e" ~even:"z3o")
        ; w "d3e" [ edge ~goto:"done" (always |> flag Flag.rx_parity) good; edge ~goto:"par_bad" always (nop |> rx Rx_op.push) ]
        ; w "d3o" [ edge ~goto:"par_bad" (always |> flag Flag.rx_parity) (nop |> rx Rx_op.push); edge ~goto:"done" always good ]
        ; w "done" ~irq:true [ edge ~goto:"gap" always nop ]
        ; (* 4 bit times of null after the last bit's end (the clock runs from its start) *)
          w "gap" [ edge ~goto:"quiet" (always |> at ((10 * h) - tol - 1)) nop ]
        ; loc "par_bad" ~inv:(0, 0) ~policy:Policy.recover []
        ]
  }
;;

let a429_monitor = a429_monitor_gen ~v2:false

(** ARINC 429 monitor v2 (R5, 2026-12-11): a word is committed when its 32-bit parity is
    good, so a word with bad parity or timing never reaches the host. The two location
    families stay: flag 6 covers 8 bits. Host: [commit_host]. *)
let a429_monitor_v2 = a429_monitor_gen ~v2:true

(* ---- EM4100 (125 kHz read-only RFID): the tag's Manchester data stream ---- *)

(** EM4100 tag (Drive; WO-4.2 batch 2, 2026-12-07): the modulation pin [m] as a tag emulator's
    load switch, [h] cycles per half bit (RF/64: 32 carrier periods of 8 us). A 1 is [m] high
    for the first half of the bit and low for the second, a 0 the reverse. The bits are TX FIFO
    bytes sent MSB first; the host builds the 64-bit frame (9 header ones, 10 rows of 4 data
    bits and even parity, 4 even column parities, the stop 0: 8 bytes) and keeps pushing it
    (a tag repeats its frame while in the field; the engine cannot replay the FIFO). The next
    byte is loaded during a byte's last half bit, so bytes pushed in time follow without a
    gap; with the FIFO empty the line goes low. *)
let em4100_tag ~m ~h =
  let t ?g goto act = edge ~goto (always |> (match g with Some g -> g | None -> Fn.id) |> at (h - 1)) (act |> reset 0) in
  let l ?entry ?accepting name edges = loc ?entry ?accepting ~policy:Policy.halt name edges in
  let first = [ t ~g:(flag Flag.tx_bit) "one" (nop |> set m true); t "zero" (nop |> set m false) ] in
  { name = "em4100_tag"
  ; locs =
      [ l "idle" ~entry:(nop |> set m false) ~accepting:true [ edge ~goto:"ld" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load_rev |> cnt Cnt_op.load7 |> reset 0) ]
      ; l "ld" [ edge ~goto:"one" (always |> flag Flag.tx_bit) (nop |> set m true |> reset 0); edge ~goto:"zero" always (nop |> set m false |> reset 0) ]
      ; l "one" [ t ~g:(flag Flag.cnt_zero) "bl" (nop |> set m false); t "mid" (nop |> set m false |> tx Tx_op.shift |> cnt Cnt_op.dec) ]
      ; l "zero" [ t ~g:(flag Flag.cnt_zero) "bl" (nop |> set m true); t "mid" (nop |> set m true |> tx Tx_op.shift |> cnt Cnt_op.dec) ]
      ; l "mid" first
      ; (* a byte's last half bit: the next byte, or the end *)
        l "bl" [ edge ~goto:"bld" (always |> after 2 |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load_rev |> cnt Cnt_op.load7); t "idle" (nop |> set m false) ]
      ; l "bld" first
      ]
  }
;;

(** EM4100 frame decoder (Check) on the demodulated data [d] (levels as [em4100_tag]'s
    [m]), [h] cycles per half bit, [tol] cycles of tolerance on every transition. It syncs on
    the header: a fall two half bits after a rise is the middle of a 1 after a 0; 8 more ones
    (transitions every half bit) complete the 9-one header, a 0 restarts the hunt. Then 55
    Manchester bits (a transition at every bit's middle, one at the boundary when the bit
    repeats; any other change is UNEXPECTED, a missing one a TIMEOUT) are pushed as 6 bytes
    and a 7-bit partial byte, MSB first and inverted (the level after a middle: the host
    inverts); the last bit, the stop bit, must be 0 (else a TIMEOUT in "stop_bad"). The row and
    column parities are the host's (rows of 5 bits do not fit the 8-bit counter). The IRQ
    rises per frame, and the next frame's header is hunted for at once. Policy recover: set
    the recover location to 0. *)
let em4100_monitor_gen ~v2 ~d ~h ~tol =
  let near k g = g |> window ((k * h) - tol - 1) ((k * h) + tol - 1) in
  let w ?inv ?irq name edges = loc ?inv ?irq name ~watch:(bit d) ~policy:Policy.recover edges in
  let inv k = 0, (k * h) + tol in
  let shift = nop |> rx ~pin:d Rx_op.shift_msb |> cnt Cnt_op.dec |> reset 0 in
  let ch g = g |> changes d in
  (* byte k: "m" after a middle, "b" after a boundary *)
  let byte k ~full =
    let s = Int.to_string k in
    [ w ("m" ^ s) ~inv:(inv 2) (full @ [ edge ~goto:("b" ^ s) (always |> ch |> near 1) (nop |> reset 0); edge ~goto:("m" ^ s) (always |> ch |> near 2) shift ])
    ; w ("b" ^ s) ~inv:(inv 1) [ edge ~goto:("m" ^ s) (always |> ch |> near 1) shift ]
    ]
  in
  let nx k = edge ~goto:("m" ^ Int.to_string (k + 1)) (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> cnt (if k = 5 then Cnt_op.load7 else Cnt_op.load8)) in
  { name = (if v2 then "em4100_monitor_v2" else "em4100_monitor")
  ; locs =
      [ (* the hunt: after a rise ("hr") or a fall ("hf") *)
        loc "idle" ~policy:Policy.recover [ edge ~goto:"hr" (always |> rises d) (nop |> reset 0); edge ~goto:"hf" (always |> falls d) (nop |> reset 0) ]
      ; loc "hr" ~accepting:true ~policy:Policy.recover [ edge ~goto:"hm" (always |> falls d |> near 2) (nop |> cnt Cnt_op.load8 |> reset 0); edge ~goto:"hf" (always |> falls d) (nop |> reset 0) ]
      ; loc "hf" ~accepting:true ~policy:Policy.recover [ edge ~goto:"hr" (always |> rises d) (nop |> reset 0) ]
      ; (* the header's ones: a middle ("hm", the line low) and a boundary ("hb") *)
        w "hm" ~inv:(inv 2)
          [ edge ~goto:"m0" (always |> flag Flag.cnt_zero) (nop |> cnt Cnt_op.load8)
          ; edge ~goto:"hb" (always |> rises d |> near 1) (nop |> reset 0)
          ; edge ~goto:"hr" (always |> rises d |> near 2) (nop |> reset 0)
          ]
      ; w "hb" ~inv:(inv 1) [ edge ~goto:"hm" (always |> falls d |> near 1) (nop |> cnt Cnt_op.dec |> reset 0) ]
      ]
      @ List.concat_map [ 0; 1; 2; 3; 4; 5 ] ~f:(fun k -> byte k ~full:[ nx k ])
      @ (* the stop bit 0 leaves the line high after its middle *)
      byte 6 ~full:[ edge ~goto:"done" (always |> flag Flag.cnt_zero |> pin_hi d) (if v2 then rx_push_commit ~partial:true nop else rx_push_partial nop); edge ~goto:"stop_bad" (always |> flag Flag.cnt_zero) (rx_push_partial nop) ]
      @ [ (* the hunt goes on from the stop bit's rise *)
          loc "done" ~irq:true ~policy:Policy.recover [ edge ~goto:"hr" always nop ]
        ; loc "stop_bad" ~inv:(0, 0) ~policy:Policy.recover []
        ]
  }
;;

let em4100_monitor = em4100_monitor_gen ~v2:false

(** EM4100 decoder v2 (R5, 2026-12-11): a frame is committed at a good stop bit, so one cut
    short or misaligned leaves no byte. The row and column parities stay the host's: rows of
    5 bits and a count of 10 rows would need a second counter. Host: [commit_host]. *)
let em4100_monitor_v2 = em4100_monitor_gen ~v2:true

(* ---- DHT22 / AM2302: one open-drain data line, pulse-width coded bits ---- *)

(* the sensor's 40 bits, shared by the host and the monitor: five byte families from the
   response's end (the line falls, clock 0 from it); each bit is ~50 us low, then high for
   26-28 us (0) or ~70 us (1): sampled 48 us after the rise. The bytes are pushed MSB
   first; after the 5th byte the sensor holds the line low ~50 us and releases it ("tail"). *)
let dht_bit_locs ~v2 ~d ~u =
  let us n = (n * u) - 1 in
  let w ?inv name edges = loc ?inv name ~watch:(bit d) ~policy:Policy.recover edges in
  let shift = nop |> rx ~pin:d Rx_op.shift_msb |> cnt Cnt_op.dec in
  List.concat_map [ 0; 1; 2; 3; 4 ] ~f:(fun k ->
    let s = Int.to_string k in
    let next = if k = 4 then edge ~goto:"tail" (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push) else edge ~goto:("bl" ^ Int.to_string (k + 1)) (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> cnt Cnt_op.load8) in
    [ w ("bl" ^ s) ~inv:(0, us 65) [ edge ~goto:("bh" ^ s) (always |> rises d |> window (us 35) (us 65)) (nop |> reset 0) ]
    ; (* a fall within 20-35 us is a 0 (the pin is low as it shifts); still high at 48 us a 1 *)
      w ("bh" ^ s) [ edge ~goto:("be" ^ s) (always |> falls d |> window (us 20) (us 35)) (shift |> reset 0); edge ~goto:("bh1" ^ s) (always |> at (us 48) |> pin_hi d) shift ]
    ; w ("bh1" ^ s) ~inv:(0, us 80) [ edge ~goto:("be" ^ s) (always |> falls d |> window (us 60) (us 80)) (nop |> reset 0) ]
    ; w ("be" ^ s) [ next; edge ~goto:("bl" ^ s) always nop ]
    ])
  @ [ w "tail" ~inv:(0, us 65) [ edge ~goto:(if v2 then "sum" else "done") (always |> rises d |> window (us 35) (us 65)) nop ] ]
  @ (if v2
     then
       [ loc "sum" ~policy:Policy.recover [ edge ~goto:"done" (always |> flag Flag.crc_good) (rx_push_commit ~partial:true nop); edge ~goto:"sum_bad" always nop ]
       ; loc "sum_bad" ~inv:(0, 0) ~policy:Policy.recover []
       ]
     else [])
  @ [ loc "done" ~irq:true ~policy:Policy.recover [ edge ~goto:"idle" always nop ] ]
;;

(** DHT22 / AM2302 host (Drive; WO-4.2 batch 2, 2026-12-07), [u] cycles per microsecond, on
    the open-drain line [d]. A TX FIFO byte (any value) asks for a reading: the host pulls the
    line low for [tstart] cycles (at least 1 ms) and releases it; the sensor must pull it low
    within 20 to 200 us (else a TIMEOUT in "rel"), hold it 80 us and release it for 80 us (each
    within 70 to 90 us); then 40 bits (see [dht_bit_locs]): the 5 bytes are pushed (humidity
    and temperature x10, 16 bits each, the temperature's MSB its sign, then the checksum: the
    host checks it, the engine cannot add). The IRQ rises per reading. A bit outside its
    window is UNEXPECTED, a missing edge a TIMEOUT. Policy recover: set the recover location
    to 0. *)
let dht22_host_gen ~v2 ~d ~u ~tstart =
  let us n = (n * u) - 1 in
  let w ?inv name edges = loc ?inv name ~watch:(bit d) ~policy:Policy.recover edges in
  { name = (if v2 then "dht22_host_v2" else "dht22_host")
  ; locs =
      [ loc "idle" ~entry:(nop |> release d) ~accepting:true ~policy:Policy.recover [ edge ~goto:"start" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load |> set d false |> reset 0) ]
      ; loc "start" ~policy:Policy.recover [ edge ~goto:"rel" (always |> at tstart) (nop |> release d |> reset 0) ]
      ; (* the release's own rise is not watched *)
        loc "rel" ~inv:(0, us 200) ~policy:Policy.recover [ edge ~goto:"rl" (always |> falls d |> after (us 20)) (nop |> reset 0) ]
      ; w "rl" ~inv:(0, us 90) [ edge ~goto:"rh" (always |> rises d |> window (us 70) (us 90)) (nop |> reset 0) ]
      ; w "rh" ~inv:(0, us 90) [ edge ~goto:"bl0" (always |> falls d |> window (us 70) (us 90)) (nop |> cnt Cnt_op.load8 |> reset 0) ]
      ]
      @ dht_bit_locs ~v2 ~d ~u
  }
;;

let dht22_host = dht22_host_gen ~v2:false

(** DHT22 host v2 (R5, R7, 2026-12-11): the checksum is checked on chip (crc_cfg 3: the sum
    of the first four bytes) and commits the reading; a bad one is a TIMEOUT in "sum_bad" and
    leaves no byte, so the host needs no checksum code. Host: [dht22_v2_host]. *)
let dht22_host_v2 = dht22_host_gen ~v2:true

let dht22_v2_host = { Spec.Host.default with rx_commit = true; crc_mode = 3 }

(** DHT22 / AM2302 bus monitor (Check), as [dht22_host] but it drives nothing: the host's
    start must hold the line low at least 1 ms (a shorter low is UNEXPECTED in "st"), then the
    response and the 40 bits are checked and pushed as there. A start is taken only after the
    line has been high for 100 us. *)
let dht22_monitor_gen ~v2 ~d ~u =
  let us n = (n * u) - 1 in
  let w ?inv name edges = loc ?inv name ~watch:(bit d) ~policy:Policy.recover edges in
  { name = (if v2 then "dht22_monitor_v2" else "dht22_monitor")
  ; locs =
      [ (* a start only after the line has been high 100 us (longer than any high within a
           reading: after a violation the rest of it is not taken for starts) *)
        loc "idle" ~entry:(nop |> reset 0) ~policy:Policy.recover [ edge ~goto:"idle" (always |> changes d) (nop |> reset 0); edge ~goto:"ready" (always |> at (us 100) |> pin_hi d) nop ]
      ; loc "ready" ~accepting:true ~policy:Policy.recover [ edge ~goto:"st" (always |> falls d) (nop |> reset 0) ]
      ; w "st" [ edge ~goto:"rel" (always |> rises d |> after (us 1000)) (nop |> reset 0) ]
      ; loc "rel" ~inv:(0, us 200) ~policy:Policy.recover [ edge ~goto:"rl" (always |> falls d |> after (us 20)) (nop |> reset 0) ]
      ; w "rl" ~inv:(0, us 90) [ edge ~goto:"rh" (always |> rises d |> window (us 70) (us 90)) (nop |> reset 0) ]
      ; w "rh" ~inv:(0, us 90) [ edge ~goto:"bl0" (always |> falls d |> window (us 70) (us 90)) (nop |> cnt Cnt_op.load8 |> reset 0) ]
      ]
      @ dht_bit_locs ~v2 ~d ~u
  }
;;

let dht22_monitor = dht22_monitor_gen ~v2:false

(** DHT22 monitor v2: as [dht22_host_v2]. *)
let dht22_monitor_v2 = dht22_monitor_gen ~v2:true

(* ---- Quadrature encoder (A / B / Z) and STEP / DIR ---- *)

(** Quadrature encoder emulator (Drive; WO-4.2 batch 2, 2026-12-07) on [qa] / [qb]: each TX
    FIFO bit (LSB first, 8 per byte) is one quarter step, 1 forward (A leads B: AB 00, 10, 11,
    01) and 0 backward, one every [p] cycles; with the FIFO empty the outputs hold. The four
    states are four locations (the levels are the location); a byte's end loads the next. Z
    is not made (a mark on a byte cannot be tested on the step edge, which tests the bit). *)
let quad_tx ~qa ~qb ~p =
  let name a b = Printf.sprintf "q%d%d" a b in
  let st a b =
    (* forward from (a, b): 00 -> 10 -> 11 -> 01 -> 00 *)
    let fa, fb = match a, b with 0, 0 -> 1, 0 | 1, 0 -> 1, 1 | 1, 1 -> 0, 1 | _ -> 0, 0 in
    let ba, bb = match a, b with 0, 0 -> 0, 1 | 0, 1 -> 1, 1 | 1, 1 -> 1, 0 | _ -> 0, 0 in
    let go a' b' = nop |> set qa (a' = 1) |> set qb (b' = 1) |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0 in
    let n = name a b in
    [ loc n ~policy:Policy.halt
        [ edge ~goto:("l" ^ n) (always |> flag Flag.cnt_zero) nop
        ; edge ~goto:(name fa fb) (always |> at (p - 1) |> flag Flag.tx_bit) (go fa fb)
        ; edge ~goto:(name ba bb) (always |> at (p - 1)) (go ba bb)
        ]
    ; loc ("l" ^ n) ~policy:Policy.halt [ edge ~goto:n (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load |> cnt Cnt_op.load8); edge ~goto:("h" ^ n) always nop ]
    ; loc ("h" ^ n) ~accepting:true ~policy:Policy.halt [ edge ~goto:n (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0) ]
    ]
  in
  { name = "quad_tx"
  ; locs =
      (* the first location is the start: both low *)
      [ loc "init" ~policy:Policy.halt [ edge ~goto:"hq00" always (nop |> set qa false |> set qb false) ] ]
      @ st 0 0 @ st 1 0 @ st 1 1 @ st 0 1
  }
;;

(** Quadrature decoder (Check) on [qa] / [qb] / [qz]. Each A or B change while the other is
    steady is a quarter step: the new state is pushed as a 2-bit partial byte (LSB first,
    right-aligned: A in bit 0, B in bit 1; the host counts from the states). Both changing at
    once, or a change sooner than [tmin] cycles after the last, is UNEXPECTED. Z may rise and
    fall only while A and B are high (a gated index): its rise pushes 0x07 (three 1 bits). A
    push takes three locations after the change (shift A, shift B, push: one RX operation per
    edge), so changes closer than about 15 cycles are not seen apart (they are consumed in an
    intermediate location's evaluation). The decoder starts in the state it reads on the
    first change: it waits for both low first. Policy recover: set the recover location to 0
    (both low again). *)
let quad_monitor ~qa ~qb ~qz ~tmin =
  let name a b = Printf.sprintf "s%d%d" a b in
  let watch = bit qa lor bit qb lor bit qz in
  let w ?inv ?irq n edges = loc ?inv ?irq n ~watch ~policy:Policy.recover edges in
  let st a b =
    let n = name a b in
    let to_ a' b' g = edge ~goto:("e" ^ name a' b') (always |> g |> after tmin) (nop |> rx ~pin:qa Rx_op.shift_lsb |> reset 0) in
    let pa g = if a = 1 then g |> falls qa else g |> rises qa
    and pb g = if b = 1 then g |> falls qb else g |> rises qb in
    let lvl p v g = if v = 1 then g |> pin_hi p else g |> pin_lo p in
    let base = [ to_ (1 - a) b (fun g -> g |> pa |> lvl qb b); to_ a (1 - b) (fun g -> g |> pb |> lvl qa a) ] in
    [ w n (if a = 1 && b = 1 then base @ [ edge ~goto:"z1" (always |> rises qz) (nop |> rx ~pin:qz Rx_op.shift_lsb); edge ~goto:n (always |> falls qz) nop ] else base)
    ; (* the push after a change: B, then the partial push *)
      w ("e" ^ n) [ edge ~goto:("p" ^ n) always (nop |> rx ~pin:qb Rx_op.shift_lsb) ]
    ; w ("p" ^ n) [ edge ~goto:n always (rx_push_partial nop) ]
    ]
  in
  { name = "quad_monitor"
  ; locs =
      [ loc "idle" ~policy:Policy.recover [ edge ~goto:"s00" (always |> pin_lo qa |> pin_lo qb |> pin_lo qz) (nop |> reset 0) ] ]
      @ st 0 0 @ st 1 0 @ st 1 1 @ st 0 1
      @ [ w "z1" [ edge ~goto:"z2" always (nop |> rx ~pin:qz Rx_op.shift_lsb) ]; w "z2" [ edge ~goto:"z3" always (nop |> rx ~pin:qz Rx_op.shift_lsb) ]; w "z3" [ edge ~goto:"s11" always (rx_push_partial nop) ] ]
  }
;;

(** Quadrature decoder v2 (phase 5, 2026-12-09): [quad_monitor] counting on chip with the
    general counter (R6, CONFIG cnt_updown): each quarter step goes straight to the next
    state and increments (forward: 00 -> 10 -> 11 -> 01, A leads) or decrements the
    counter; the host reads the position at CSR 0x29 (8 bits, wrapping) as cnt - cnt_b.
    Entering s00 from idle and a Z rise while A and B are high (the index) load cnt_b
    (cnt op 3), so the position counts from the index. One location per state and no push
    locations, so steps can be as close as the location fetch (about 6 cycles; v1 needed
    about 15) within [tmin]. Errors as in v1: both changing at once or a change sooner than
    [tmin] is UNEXPECTED. Host: cnt_updown on, cnt_b the origin, recover location 0. *)
let quad_monitor_v2 ~qa ~qb ~qz ~tmin =
  let name a b = Printf.sprintf "s%d%d" a b in
  let watch = bit qa lor bit qb lor bit qz in
  let w n edges = loc n ~watch ~policy:Policy.recover edges in
  let st a b =
    let n = name a b in
    let count fwd = nop |> cnt (if fwd then Cnt_op.inc else Cnt_op.dec) |> reset 0 in
    let pa g = if a = 1 then g |> falls qa else g |> rises qa
    and pb g = if b = 1 then g |> falls qb else g |> rises qb in
    let lvl p v g = if v = 1 then g |> pin_hi p else g |> pin_lo p in
    (* A changes: forward when the new A differs from B; B changes: forward when the new B
       equals A *)
    let base =
      [ edge ~goto:(name (1 - a) b) (always |> pa |> lvl qb b |> after tmin) (count (1 - a <> b))
      ; edge ~goto:(name a (1 - b)) (always |> pb |> lvl qa a |> after tmin) (count (1 - b = a))
      ]
    in
    w n
      (if a = 1 && b = 1
       then base @ [ edge ~goto:n (always |> rises qz) (nop |> cnt Cnt_op.load_b); edge ~goto:n (always |> falls qz) nop ]
       else base)
  in
  { name = "quad_monitor_v2"
  ; locs =
      [ loc "idle" ~policy:Policy.recover
          [ edge ~goto:"s00" (always |> pin_lo qa |> pin_lo qb |> pin_lo qz) (nop |> reset 0 |> cnt Cnt_op.load_b) ]
      ; st 0 0; st 1 0; st 1 1; st 0 1
      ]
  }
;;

(** Host configuration [quad_monitor_v2] runs with: positions count from 128. *)
let quad_v2_host = { Spec.Host.default with cnt_updown = true; cnt_b = 128 }

(** STEP / DIR generator for a stepper driver (Drive) on [step] / [dir]: each TX FIFO byte is
    one step, its bit 0 the direction. DIR is set, then after [tsu] cycles STEP rises, stays
    high [th] cycles and low at least [tl]; the next step follows at once if a byte is there.
    The rate cannot follow the data (clock windows are constants in the spec): an
    acceleration ramp needs one spec per rate or the host's pacing of pushes. *)
let step_dir ~step ~dir ~tsu ~th ~tl =
  { name = "step_dir"
  ; locs =
      [ loc "idle" ~entry:(nop |> set step false) ~accepting:true ~policy:Policy.halt [ edge ~goto:"su" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load |> reset 0) ]
      ; loc "su" ~policy:Policy.halt [ edge ~goto:"su2" always (nop |> send_bit dir |> reset 0) ]
      ; loc "su2" ~policy:Policy.halt [ edge ~goto:"hi" (always |> at (tsu - 1)) (nop |> set step true |> reset 0) ]
      ; loc "hi" ~policy:Policy.halt [ edge ~goto:"lo" (always |> at (th - 1)) (nop |> set step false |> reset 0) ]
      ; loc "lo" ~policy:Policy.halt [ edge ~goto:"su" (always |> at (tl - 1) |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load |> reset 0); edge ~goto:"idle" (always |> at (tl - 1)) nop ]
      ]
  }
;;

(** STEP / DIR monitor (Check): each STEP rise is a step, pushed as a 1-bit partial byte of
    DIR's level; DIR must have been steady [tsu] cycles before the rise and must not change
    while STEP is high (else UNEXPECTED); STEP must stay high at least [th] and low at least
    [tl] (else UNEXPECTED). The IRQ is the host's RX watermark. Policy recover: set the
    recover location to 0. *)
let step_dir_monitor ~step ~dir ~tsu ~th ~tl =
  let w ?inv n ~watch edges = loc ?inv n ~watch ~policy:Policy.recover edges in
  { name = "step_dir_monitor"
  ; locs =
      [ loc "idle" ~policy:Policy.recover [ edge ~goto:"lo" (always |> pin_lo step) (nop |> reset 0) ]
      ; (* STEP low: DIR may change (the clock restarts on it), STEP may rise after tl if DIR
           has been steady tsu *)
        w "lo" ~watch:(bit step)
          [ edge ~goto:"lo_d" (always |> changes dir) (nop |> reset 0)
          ; edge ~goto:"hi" (always |> rises step |> after (tl - 1)) (nop |> rx ~pin:dir Rx_op.shift_lsb |> reset 0)
          ]
      ; (* DIR changed: the rise must come tsu after it (and tl after the fall, not tracked
           apart: the later of the two is the clock reset) *)
        w "lo_d" ~watch:(bit step)
          [ edge ~goto:"lo_d" (always |> changes dir) (nop |> reset 0); edge ~goto:"hi" (always |> rises step |> after (tsu - 1)) (nop |> rx ~pin:dir Rx_op.shift_lsb |> reset 0) ]
      ; w "hi" ~watch:(bit step lor bit dir) [ edge ~goto:"push" (always |> falls step |> after (th - 1)) (nop |> reset 0) ]
      ; w "push" ~watch:(bit step) [ edge ~goto:"lo" always (rx_push_partial nop) ]
      ]
  }
;;

(* ---- SMBus: I2C framing with SMBus timing; the PEC is the host's ---- *)

(** SMBus bus monitor (Check; WO-4.2 batch 2, 2026-12-07) on [scl] / [sda], [u] cycles per
    microsecond. A START (SDA falling while SCL is high) begins a transaction; bits are taken
    at SCL rises, MSB first, 8 per byte, each byte pushed at the SCL fall after its 8th bit,
    then the ACK / NACK bit (not pushed). The address byte is pushed like the others: the host
    checks the PEC (CRC-8, x^8 + x^2 + x + 1, over every byte from the address on; a lane
    cannot do it: its CRC would take in the ACK bits too). A STOP (SDA rising while SCL is
    high) ends the transaction: the IRQ rises; a repeated START begins the next address byte
    (a partial byte is dropped). SMBus timing: SCL low longer than 25 ms is the SMBus timeout
    (a TIMEOUT in "lo" or "alo"; the low phases run at /512); SCL high longer than 50 us
    within a transaction is a TIMEOUT in "hi" or "ahi" (tHIGH max). Policy recover: set the
    recover location to 0. *)
let smbus_monitor ~scl ~sda ~u =
  let us n = (n * u) - 1 in
  (* 25 ms in /512 ticks *)
  let t25 = 25_000 * u / 512 in
  let l ?inv ?irq ?prescale name edges = loc ?inv ?irq ?prescale name ~policy:Policy.recover edges in
  let start_stop = [ edge ~goto:"stop" (always |> rises sda) nop; edge ~goto:"st" (always |> falls sda) nop ] in
  { name = "smbus_monitor"
  ; locs =
      [ l "idle" [ edge ~goto:"st" (always |> falls sda |> pin_hi scl) nop ]
      ; l "st" [ edge ~goto:"lo" (always |> falls scl) (nop |> cnt Cnt_op.load8 |> reset 0) ]
      ; l "lo" ~prescale:Prescale.div512 ~inv:(0, t25) [ edge ~goto:"hi" (always |> rises scl) (nop |> rx ~pin:sda Rx_op.shift_msb |> cnt Cnt_op.dec |> reset 0) ]
      ; l "hi" ~inv:(0, us 50)
          ([ edge ~goto:"alo" (always |> falls scl |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> reset 0); edge ~goto:"lo" (always |> falls scl) (nop |> reset 0) ] @ start_stop)
      ; l "alo" ~prescale:Prescale.div512 ~inv:(0, t25) [ edge ~goto:"ahi" (always |> rises scl) (nop |> reset 0) ]
      ; l "ahi" ~inv:(0, us 50) (edge ~goto:"lo" (always |> falls scl) (nop |> cnt Cnt_op.load8 |> reset 0) :: start_stop)
      ; l "stop" ~irq:true [ edge ~goto:"idle" always nop ]
      ]
  }
;;

(** SMBus monitor v2 (R5, R7, 2026-12-11): the PEC is checked on chip (crc_cfg 1: CRC-8 over
    the pushed bytes, the repeated START's address included) and a good one commits the
    transaction at its STOP; a bad or missing PEC is a TIMEOUT in "pec_bad". A START or STOP
    inside a byte or in an ACK bit is a TIMEOUT in "cut" (v1 dropped the bits silently).
    Every violation leaves no byte, so the host reads whole checked transactions only. A
    byte's first bit is taken at the SCL fall ("hi0": a START or STOP is still possible while
    SCL is high, and a commit without a byte needs no bits shifted since the last push).
    Timeouts as v1. Host: [smbus_v2_host], recover location 0. *)
let smbus_monitor_v2 ~scl ~sda ~u =
  let us n = (n * u) - 1 in
  let t25 = 25_000 * u / 512 in
  let l ?inv ?irq ?prescale name edges = loc ?inv ?irq ?prescale name ~policy:Policy.recover edges in
  let low name edges = l name ~prescale:Prescale.div512 ~inv:(0, t25) edges in
  let high name edges = l name ~inv:(0, us 50) edges in
  let shift = nop |> rx ~pin:sda Rx_op.shift_msb |> cnt Cnt_op.dec |> reset 0 in
  let cut = edge ~goto:"cut" (always |> changes sda) nop in
  { name = "smbus_monitor_v2"
  ; locs =
      [ l "idle" [ edge ~goto:"st" (always |> falls sda |> pin_hi scl) nop ]
      ; l "st" [ edge ~goto:"lo0" (always |> falls scl) (nop |> cnt Cnt_op.load8 |> reset 0) ]
      ; low "lo0" [ edge ~goto:"hi0" (always |> rises scl) (nop |> reset 0) ]
      ; high "hi0" [ edge ~goto:"lo" (always |> falls scl) shift; edge ~goto:"stop" (always |> rises sda) nop; edge ~goto:"st" (always |> falls sda) nop ]
      ; low "lo" [ edge ~goto:"hi" (always |> rises scl) shift ]
      ; high "hi" [ edge ~goto:"alo" (always |> falls scl |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> reset 0); edge ~goto:"lo" (always |> falls scl) (nop |> reset 0); cut ]
      ; low "alo" [ edge ~goto:"ahi" (always |> rises scl) (nop |> reset 0) ]
      ; high "ahi" [ edge ~goto:"lo0" (always |> falls scl) (nop |> cnt Cnt_op.load8 |> reset 0); cut ]
      ; l "stop" [ edge ~goto:"done" (always |> flag Flag.crc_good) (rx_push_commit ~partial:true nop); edge ~goto:"pec_bad" always nop ]
      ; l "done" ~irq:true [ edge ~goto:"idle" always nop ]
      ; l "pec_bad" ~inv:(0, 0) []
      ; l "cut" ~inv:(0, 0) []
      ]
  }
;;

let smbus_v2_host = { Spec.Host.default with rx_commit = true; crc_mode = 1 }

(* ---- HDMI-CEC: one open-drain line, bit periods of 2.4 ms ---- *)

(** HDMI-CEC initiator (Drive; WO-4.2 batch 2, 2026-12-07) on the open-drain line [d], [u]
    cycles per microsecond; every location runs at /64 (a 2.4 ms bit is 1500 ticks at 40 MHz).
    A frame is TX FIFO bytes, the header block first (initiator and destination nibbles), the
    last byte marked (TX address bit 15, R3): the start bit (low 3.7 ms, period 4.5 ms), then
    per block 8 data bits MSB first (a 1 low 0.6 ms, a 0 low 1.5 ms, period 2.4 ms), the EOM
    bit (1 on the marked byte) and the ACK bit: the initiator sends a 1 and reads the line at
    1.05 ms: low is the follower's ACK (directly addressed frames; a broadcast frame's
    inverted sense is not handled: one spec per sense), high a NAK: a TIMEOUT in "nak", the
    rest of the frame is dropped from the FIFO up to its marked byte, and the host
    retransmits. After a frame or a NAK the line is left free for 7 bit periods. The IRQ
    rises per frame (not after a NAK). Policy recover: set the recover location to 0. *)
let cec_initiator ~d ~u =
  let tk us = (us * u / 64) - 1 in
  let l ?inv ?irq ?accepting ?entry name edges = loc ?inv ?irq ?accepting ?entry ~prescale:Prescale.div64 ~policy:Policy.recover name edges in
  let low = nop |> set d false and rel = nop |> release d in
  (* a bit's low part: a 1 releases at 0.6 ms, a 0 at 1.5 ms; [one] the guard for a 1 *)
  let bit_lo name ~one ~next = l name [ edge ~goto:next (always |> at (tk 600) |> one) rel; edge ~goto:next (always |> at (tk 1500)) rel ] in
  { name = "cec_initiator"
  ; locs =
      [ l "idle" ~entry:rel ~accepting:true [ edge ~goto:"sl" (always |> not_flag Flag.tx_empty) (low |> tx Tx_op.load_rev |> cnt Cnt_op.load7 |> reset 0) ]
      ; l "sl" [ edge ~goto:"sh" (always |> at (tk 3700)) rel ]
      ; l "sh" [ edge ~goto:"b" (always |> at (tk 4500)) (low |> reset 0) ]
      ; bit_lo "b" ~one:(flag Flag.tx_bit) ~next:"bh"
      ; l "bh" [ edge ~goto:"eom" (always |> at (tk 2400) |> flag Flag.cnt_zero) (low |> reset 0); edge ~goto:"b" (always |> at (tk 2400)) (low |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0) ]
      ; bit_lo "eom" ~one:last_byte ~next:"eh"
      ; l "eh" [ edge ~goto:"ack" (always |> at (tk 2400)) (low |> reset 0) ]
      ; (* the ACK bit: a 1 from the initiator; the follower may hold the line to 1.5 ms *)
        l "ack" [ edge ~goto:"as" (always |> at (tk 600)) rel ]
      ; l "as" [ edge ~goto:"ah" (always |> at (tk 1050) |> pin_lo d) nop; edge ~goto:"nak" (always |> at (tk 1050)) nop ]
      ; l "ah"
          [ edge ~goto:"done" (always |> at (tk 2400) |> last_byte) nop
          ; edge ~goto:"b" (always |> at (tk 2400) |> not_flag Flag.tx_empty) (low |> tx Tx_op.load_rev |> cnt Cnt_op.load7 |> reset 0)
          ; edge ~goto:"under" (always |> at (tk 2400)) nop
          ]
      ; l "done" ~irq:true [ edge ~goto:"free" always (nop |> reset 0) ]
      ; l "free" [ edge ~goto:"idle" (always |> at (tk (7 * 2400))) nop ]
      ; (* a NAK is logged (a TIMEOUT: the window has passed), then the ACK bit ends, the rest
           of the frame is dropped from the FIFO up to its marked byte, and the line is left
           free; the host retransmits *)
        loc "nak" ~inv:(0, 0) ~prescale:Prescale.div64 ~policy:Policy.continue [ edge ~goto:"drop" (always |> at (tk 2400)) nop ]
      ; l "drop" [ edge ~goto:"free" (always |> last_byte) (nop |> reset 0); edge ~goto:"drop" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load_rev); edge ~goto:"free" always (nop |> reset 0) ]
      ; (* the host was late with the next block *)
        l "under" ~inv:(0, 0) []
      ]
  }
;;

(** HDMI-CEC line monitor (Check) on [d], [u] cycles per microsecond, every location at
    /64. A start bit is low 3.5 to 3.9 ms with the next fall 4.3 to 4.7 ms after its own;
    then bits: a rise 0.4 to 0.8 ms after the fall is a 1, 1.3 to 1.7 ms a 0 (sampled at
    1.05 ms), the next fall 2.05 to 2.75 ms after the last (other changes UNEXPECTED, missing
    ones TIMEOUT). Per block the 8 data bits are pushed as a byte (MSB first), then the EOM
    bit and the ACK bit each as a 1-bit partial byte (left-aligned: 0x80 is a 1). The line
    staying high 2.75 ms after an ACK bit ends the frame: the IRQ rises (the host checks that
    the last EOM was 1). A start is taken only after the line has been high 2.8 ms. Policy
    recover: set the recover location to 0. *)
let cec_monitor_gen ~v2 ~d ~u =
  let tk us = (us * u / 64) - 1 in
  let w ?inv ?irq name edges = loc ?inv ?irq name ~prescale:Prescale.div64 ~watch:(bit d) ~policy:Policy.recover edges in
  let next_fall = window (tk 2050) (tk 2750) in
  (* one bit's family: "l" low (from the fall), "h1" high after a 1, "m0" low past the sample
     of a 0, "w" high until the next fall; [act] at the sample, [fall] the next fall's edges *)
  let fam p ~fall =
    [ w (p ^ "l") ~inv:(0, tk 1700) [ edge ~goto:(p ^ "h1") (always |> rises d |> window (tk 400) (tk 800)) nop; edge ~goto:(p ^ "m0") (always |> at (tk 1050) |> pin_lo d) (nop |> rx ~pin:d Rx_op.shift_msb) ]
    ; w (p ^ "h1") [ edge ~goto:(p ^ "w") (always |> at (tk 1050)) (nop |> rx ~pin:d Rx_op.shift_msb) ]
    ; w (p ^ "m0") ~inv:(0, tk 1700) [ edge ~goto:(p ^ "w") (always |> rises d |> window (tk 1300) (tk 1700)) nop ]
    ; (if String.equal p "a" then w (p ^ "w") fall else w (p ^ "w") ~inv:(0, tk 2750) fall)
    ]
  in
  let fall_to g p act = edge ~goto:(p ^ "l") (always |> falls d |> next_fall |> g) (act |> reset 0) in
  { name = (if v2 then "cec_monitor_v2" else "cec_monitor")
  ; locs =
      [ (* a start only after the line has been high 2.8 ms (longer than any high within a
           frame: after a violation the rest of it is not taken for starts) *)
        loc "idle" ~entry:(nop |> reset 0) ~prescale:Prescale.div64 ~policy:Policy.recover
          [ edge ~goto:"idle" (always |> changes d) (nop |> reset 0); edge ~goto:"ready" (always |> at (tk 2800) |> pin_hi d) nop ]
      ; loc "ready" ~prescale:Prescale.div64 ~accepting:true ~policy:Policy.recover [ edge ~goto:"stl" (always |> falls d) (nop |> reset 0) ]
      ; w "stl" ~inv:(0, tk 3900) [ edge ~goto:"sth" (always |> rises d |> window (tk 3500) (tk 3900)) nop ]
      ; w "sth" ~inv:(0, tk 4700) [ edge ~goto:"dl" (always |> falls d |> window (tk 4300) (tk 4700)) (nop |> cnt Cnt_op.load7 |> reset 0) ]
      ]
      @ (* data bits: dec at the falls after bits 1 to 7 (loaded with 7); the fall after the
           8th pushes the byte *)
      fam "d" ~fall:[ fall_to (flag Flag.cnt_zero) "e" (nop |> rx Rx_op.push); fall_to Fn.id "d" (nop |> cnt Cnt_op.dec) ]
      @ fam "e" ~fall:[ fall_to Fn.id "a" (rx_push_partial nop) ]
      @ fam "a"
          ~fall:
            [ fall_to Fn.id "d" (rx_push_partial nop |> cnt Cnt_op.load7)
            ; (* no next fall: the frame has ended *)
              edge ~goto:"done" (always |> at (tk 2750) |> pin_hi d) (if v2 then rx_push_commit ~partial:true nop else rx_push_partial nop)
            ]
      @ [ loc "done" ~irq:true ~prescale:Prescale.div64 ~policy:Policy.recover [ edge ~goto:"idle" always nop ] ]
  }
;;

let cec_monitor = cec_monitor_gen ~v2:false

(** CEC monitor v2 (R5, 2026-12-11): a frame is committed when the line stays high after its
    last ACK bit, so a frame broken by a violation leaves no byte. Host: [commit_host]. *)
let cec_monitor_v2 = cec_monitor_gen ~v2:true

(* ---- Modbus RTU: 8E1 characters on an RS-485 line, frames delimited by silence ---- *)

(* the receive half shared by the master and the monitor: 8E1 characters on [rxd] ([n]
   cycles per bit; the parity checked with flag 6 as in [uart_rx_parity]), pushed; after a
   character's stop bit, at /8, a start within [t15] ticks is the next character, a start
   later than that but before [t35] is a gap error (a TIMEOUT in "gap_bad"),
   and [t35] ticks of silence end the frame ("done") *)
let modbus_rx_locs ?(v2 = false) ~rxd ~n ~t15 ~t35 () =
  let half = (n / 2) - 1 in
  let r ?inv ?irq ?watch ?prescale name edges = loc ?inv ?irq ?watch ?prescale ~policy:Policy.recover name edges in
  [ r "rstart" ~inv:(0, half) ~watch:(bit rxd) [ edge ~goto:"rdata" (always |> pin_lo rxd |> at half) (nop |> reset 0 |> cnt Cnt_op.load8) ]
  ; r "rdata" ~inv:(0, n - 1)
      [ edge ~goto:"rpar" (always |> at (n - 1) |> flag Flag.cnt_zero) nop; edge ~goto:"rdata" (always |> at (n - 1) |> not_flag Flag.cnt_zero) (nop |> rx ~pin:rxd Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0) ]
  ; (* even parity: the bit equals the data's parity *)
    r "rpar" ~inv:(0, n + 4) [ edge ~goto:"rstop" (always |> pin_hi rxd |> flag Flag.rx_parity) nop; edge ~goto:"rstop" (always |> pin_lo rxd |> not_flag Flag.rx_parity) nop ]
  ; r "rstop" ~inv:(0, (2 * n) - 1) [ edge ~goto:"between" (always |> at ((2 * n) - 1) |> pin_hi rxd) (nop |> rx Rx_op.push |> reset 0) ]
  ; (* from the stop bit's middle *)
    r "between" ~prescale:Prescale.div8 ~watch:(bit rxd)
      ([ edge ~goto:"rstart" (always |> falls rxd |> window 0 t15) (nop |> reset 0); edge ~goto:"gap_bad" (always |> falls rxd) nop ]
       @
       if v2
       then
         (* R7 + R5 (v2): the CRC unit's residue checks the frame; a good frame is
            committed (a partial push with nothing shifted: commit only), a bad one is a
            TIMEOUT in "crc_bad", whose violation drops the frame's bytes *)
         [ edge ~goto:"done" (always |> at t35 |> pin_hi rxd |> flag Flag.crc_good) (rx_push_commit ~partial:true nop)
         ; edge ~goto:"crc_bad" (always |> at t35 |> pin_hi rxd) (nop |> reset 0)
         ]
       else [ edge ~goto:"done" (always |> at t35 |> pin_hi rxd) nop ])
  ; loc "gap_bad" ~inv:(0, 0) ~policy:Policy.recover []
  ]
  @
  if v2
  then
    (* the CRC is known only after 3.5 characters of silence: log the TIMEOUT (it drops
       the frame's bytes) and wait for the next frame in "ready", not through the
       recover location's 3.5 characters of silence again. The TIMEOUT comes at the first
       EVAL cycle (clock 0 is reset on the way in and passes 0 during FETCH); the edge to
       "ready" opens later, at clock 8, since an edge that can fire beats the TIMEOUT *)
    [ loc "crc_bad" ~inv:(0, 0) ~policy:Policy.continue [ edge ~goto:"ready" (always |> after 8) nop ] ]
  else []
;;

(** Modbus RTU master (Drive; WO-4.2 batch 2, 2026-12-07): [txd] / [de] to an RS-485
    transceiver's driver, [rxd] from its receiver; [n] cycles per bit; [t15] / [t35] the 1.5
    and 3.5 character times in /8 ticks; [tresp] the response timeout in /512 ticks. A request
    is TX FIFO bytes (address, function, data and the CRC-16, low byte first, made by the host:
    a lane's CRC would take in the start, parity and stop bits), the last one marked (R3): DE
    rises a bit time before the first start bit, the characters go 8E1 back to back, DE falls
    after the last stop bit. Then the response: its first start bit within [tresp] (else a
    TIMEOUT in "wait"), characters 8E1 (a parity error is a TIMEOUT in "rpar", a low stop bit
    in "rstop"), gaps of at most 1.5 characters (else "gap_bad"); 3.5 characters of silence
    end it: the IRQ rises, the bytes are in the RX FIFO for the host's CRC check. Policy
    recover: set the recover location to 0. *)
let modbus_master ~txd ~rxd ~de ~n ~t15 ~t35 ~tresp =
  let half = (n / 2) - 1 in
  let l ?inv ?irq ?accepting ?entry ?prescale name edges = loc ?inv ?irq ?accepting ?entry ?prescale ~policy:Policy.recover name edges in
  let start = nop |> set txd false |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0 in
  { name = "modbus_master"
  ; locs =
      [ l "idle" ~entry:(nop |> set txd true |> set de false) ~accepting:true [ edge ~goto:"pre" (always |> not_flag Flag.tx_empty) (nop |> set de true |> reset 0) ]
      ; l "pre" [ edge ~goto:"data" (always |> at (n - 1)) start ]
      ; (* as [uart_tx_parity]: the pin shifted into rx_sr at each bit's middle gives flag 6 *)
        l "data"
          [ edge ~goto:"b7" (always |> at half |> flag Flag.cnt_zero) (nop |> rx ~pin:txd Rx_op.shift_lsb)
          ; edge ~goto:"data" (always |> at half) (nop |> rx ~pin:txd Rx_op.shift_lsb)
          ; edge ~goto:"data" (always |> at (n - 1)) (nop |> send_bit txd |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0)
          ]
      ; l "b7" [ edge ~goto:"par" (always |> at (n - 1) |> flag Flag.rx_parity) (nop |> set txd true |> reset 0); edge ~goto:"par" (always |> at (n - 1)) (nop |> set txd false |> reset 0) ]
      ; l "par" [ edge ~goto:"stop" (always |> at (n - 1)) (nop |> set txd true |> reset 0) ]
      ; l "stop"
          [ edge ~goto:"wait" (always |> at (n - 1) |> last_byte) (nop |> set de false |> reset 0)
          ; edge ~goto:"data" (always |> at (n - 1) |> not_flag Flag.tx_empty) start
          ; edge ~goto:"under" (always |> at (n - 1)) nop
          ]
      ; l "wait" ~prescale:Prescale.div512 ~inv:(0, tresp) [ edge ~goto:"rstart" (always |> falls rxd) (nop |> reset 0) ]
      ]
      @ modbus_rx_locs ~rxd ~n ~t15 ~t35 ()
      @ [ l "done" ~irq:true [ edge ~goto:"idle" always nop ]; l "under" ~inv:(0, 0) [] ]
  }
;;

(** Modbus RTU line monitor (Check) on [rxd] (the bus as a logic level), parameters as for
    [modbus_master]: a frame starts after at least 3.5 characters of silence; its characters
    are checked and pushed as in the master's receive half; 3.5 characters of silence end it
    and raise the IRQ (the host checks the CRC). Policy recover: set the recover location
    to 0. *)
let modbus_monitor ~rxd ~n ~t15 ~t35 =
  { name = "modbus_monitor"
  ; locs =
      [ loc "idle" ~entry:(nop |> reset 0) ~prescale:Prescale.div8 ~policy:Policy.recover
          [ edge ~goto:"idle" (always |> changes rxd) (nop |> reset 0); edge ~goto:"ready" (always |> at t35 |> pin_hi rxd) nop ]
      ; loc "ready" ~accepting:true ~policy:Policy.recover [ edge ~goto:"rstart" (always |> falls rxd) (nop |> reset 0) ]
      ]
      @ modbus_rx_locs ~rxd ~n ~t15 ~t35 ()
      @ [ loc "done" ~irq:true ~policy:Policy.recover [ edge ~goto:"ready" always nop ] ]
  }
;;

(** Modbus RTU monitor v2 (phase 5, 2026-12-09): [modbus_monitor] with the CRC-16 checked
    on chip (R7, CSR crc_cfg = 2: CRC-16/Modbus over the engine's RX pushes) and frame
    commit (R5, CONFIG rx_commit): each frame's CRC starts fresh with no spec action, since
    the commit that ends a good frame and the rewind of a violation both restart the unit
    (ENGINE.md, Fresh start; the first frame starts from GO); at the frame's end a good CRC
    commits the frame and raises the IRQ, a bad one is a TIMEOUT in
    "crc_bad". Every violation (parity, stop bit, gap, CRC) drops the frame's bytes, so the
    host reads whole, checked frames only and needs no CRC code. Host: rx_commit on,
    crc_cfg 2, recover location 0. *)
let modbus_monitor_v2 ~rxd ~n ~t15 ~t35 =
  { name = "modbus_monitor_v2"
  ; locs =
      [ loc "idle" ~entry:(nop |> reset 0) ~prescale:Prescale.div8 ~policy:Policy.recover
          [ edge ~goto:"idle" (always |> changes rxd) (nop |> reset 0); edge ~goto:"ready" (always |> at t35 |> pin_hi rxd) nop ]
      ; loc "ready" ~accepting:true ~policy:Policy.recover [ edge ~goto:"rstart" (always |> falls rxd) (nop |> reset 0) ]
      ]
      @ modbus_rx_locs ~v2:true ~rxd ~n ~t15 ~t35 ()
      @ [ loc "done" ~irq:true ~policy:Policy.recover [ edge ~goto:"ready" always nop ] ]
  }
;;

(** Host configuration [modbus_monitor_v2] runs with (Spec.Host, for the compiler checks). *)
let modbus_v2_host = { Spec.Host.default with rx_commit = true; crc_mode = 2 }

(* ===================================================================================
   Held-out round 2 (2026-12-11): SSI, RC PPM, KNX TP1, MIDI. Written from GUIDE.md,
   ENGINE.md and src/spec.ml only (sealed before reading them; no other spec in this file
   was read before these compiled). Times are in engine cycles unless named [_us].
   =================================================================================== *)

(** A location that logs one TIMEOUT and then goes on: entered with clock 2 reset, its
    invariant [c2 <= 0] expires one cycle into EVAL, and the edge leaves at [c2 = 2]
    (policy continue). The log entry's location names the fault. *)
let hr2_fault ?(prescale = Prescale.div1) ?(guard = always) ?(act = nop) name ~goto =
  loc
    name
    ~prescale
    ~policy:Policy.continue
    ~entry:(nop |> reset 2)
    ~inv:(2, 0)
    [ edge ~goto (guard |> after ~clk:2 2) act ]
;;

(** SSI master (Drive). Clock idles high; a read starts with a falling edge (the encoder
    freezes its value), rising edge k puts bit k (MSB first) on DATA, the master samples
    on the next falling edge, so n bits take n + 1 clock periods; after rising edge n + 1
    the encoder holds DATA low for the monoflop time tm. One read per TX byte (its value
    is ignored); [h] = clock half period (>= 6), [tp] = pause from the last rising edge to
    the next read (>= tm). Bits are pushed MSB first, the last partial byte left-aligned
    (R2). *)
let ssi_master ~clk ~data ~bits ~h ~tp () =
  let n = bits in
  { name = "ssi_master"
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set clk true)
          [ edge
              ~goto:"f0"
              (always |> not_flag Flag.tx_empty |> pin_hi data |> after ~clk:1 tp)
              (nop |> tx Tx_op.load |> set clk false |> reset 0)
          ]
      ; loc
          "f0"
          [ edge ~goto:"hi" (always |> at (h - 1)) (nop |> set clk true |> reset 0 |> reset 1 |> cnt Cnt_op.load8) ]
      ; loc
          "hi"
          [ edge
              ~goto:"tail"
              (always |> at ~clk:1 (((2 * n) - 1) * h - 1))
              (nop |> set clk false |> rx ~pin:data Rx_op.shift_msb |> reset 0)
          ; edge
              ~goto:"lo"
              (always |> at (h - 1))
              (nop |> set clk false |> rx ~pin:data Rx_op.shift_msb |> cnt Cnt_op.dec |> reset 0)
          ]
      ; loc
          "lo"
          [ edge
              ~goto:"hi"
              (always |> at (h - 1) |> flag Flag.cnt_zero)
              (nop |> set clk true |> rx Rx_op.push |> cnt Cnt_op.load8 |> reset 0)
          ; edge ~goto:"hi" (always |> at (h - 1)) (nop |> set clk true |> reset 0)
          ]
      ; loc
          "tail"
          [ edge
              ~goto:"idle"
              (always |> at (h - 1))
              (nop |> set clk true |> rx_push_partial |> reset 0 |> reset 1)
          ]
      ]
  }
;;

(** SSI monitor (Check). Watches CLK and DATA: half periods inside [hmin, hmax] cycles,
    DATA stable while CLK is low, n bits sampled on the falling edges 2 .. n + 1 (pushed
    MSB first, the last partial byte left-aligned), after rising edge n + 1 DATA low until
    it rises inside [tm_min, tm_max] (it may first fall within [dly] cycles, when the LSB
    was 1). A falling edge before the monoflop expires starts a retransmission. A half
    period past [hmax] logs a TIMEOUT (location [stall]) and the monitor waits for both
    lines high and no clock edge for [tm_min] (the encoder's monoflop has then ended the
    read) before the next read. Bit groups
    of 8 count with cnt load 8 (cnt_b); a last group of r < 8 bits loads cnt_a = r (host,
    [ssi_monitor_host]). *)
let ssi_monitor ~clk ~data ~bits ~hmin ~hmax ~tm_min ~tm_max ~dly () =
  let m = bits / 8
  and r = bits % 8 in
  let groups = m + if r > 0 then 1 else 0 in
  let load j = if j = groups - 1 && r > 0 then Cnt_op.load_a else Cnt_op.load_b in
  let half g = g |> window (hmin - 1) (hmax - 1) in
  let cont = Policy.continue in
  (* a half period past hmax: log it and wait for a quiet bus *)
  let stall = edge ~goto:"stall" (always |> at hmax) nop in
  let group j =
    let last = j = groups - 1 in
    [ loc
        (Printf.sprintf "h%d" j)
        ~policy:cont
        ~watch:(bit clk)
        [ edge
            ~goto:(Printf.sprintf "l%d" j)
            (always |> falls clk |> half)
            (nop |> rx ~pin:data Rx_op.shift_msb |> cnt Cnt_op.dec |> reset 0)
        ; stall
        ]
    ; loc
        (Printf.sprintf "l%d" j)
        ~policy:cont
        ~watch:(bit clk lor bit data)
        [ (if last
           then
             edge
               ~goto:"mono"
               (always |> rises clk |> half |> flag Flag.cnt_zero)
               (nop |> rx_push_partial |> reset 0)
           else
             edge
               ~goto:(Printf.sprintf "h%d" (j + 1))
               (always |> rises clk |> half |> flag Flag.cnt_zero)
               (nop |> rx Rx_op.push |> cnt (load (j + 1)) |> reset 0))
        ; edge ~goto:(Printf.sprintf "h%d" j) (always |> rises clk |> half) (nop |> reset 0)
        ; stall
        ]
    ]
  in
  { name = "ssi_monitor"
  ; locs =
      [ loc
          "idle"
          ~policy:cont
          ~watch:(bit clk lor bit data)
          [ edge ~goto:"l_first" (always |> falls clk) (nop |> reset 0) ]
      ; loc
          "l_first"
          ~policy:cont
          ~watch:(bit clk lor bit data)
          [ edge ~goto:"h0" (always |> rises clk |> half) (nop |> cnt (load 0) |> reset 0); stall ]
      ]
      @ List.concat (List.init groups ~f:group)
      @ [ loc
            "mono"
            ~policy:cont
            ~watch:(bit data lor bit clk)
            ~inv:(0, tm_max - 1)
            [ edge ~goto:"idle" (always |> rises data |> window (tm_min - 1) (tm_max - 1)) nop
            ; edge ~goto:"mono" (always |> falls data |> window 0 dly) nop
            ; edge ~goto:"l_first" (always |> falls clk) (nop |> reset 0)
            ]
        ; hr2_fault "stall" ~goto:"quiet" ~act:(nop |> reset 0)
        ; loc
            "quiet"
            ~policy:cont
            [ edge ~goto:"quiet" (always |> changes clk) (nop |> reset 0)
            ; edge ~goto:"idle" (always |> pin_hi clk |> pin_hi data |> after tm_min) nop
            ]
        ]
  }
;;

let ssi_monitor_host ~bits = { Spec.Host.default with cnt_a = (if bits % 8 = 0 then 7 else bits % 8) }

(** RC PPM encoder (Drive). The line idles high; each channel is a 0.3 ms low separator
    and a high, and its period (fall to fall) is 1000 us + [q] cycles per unit of the
    channel's byte (LSB first: bit k adds 2^k q, one location per bit, so the period is
    exactly linear). A frame is the TX bytes up to the R3 mark (or until the FIFO runs
    dry), then a final separator and a sync high of at least [sync_us]. [u] = cycles per
    us. Every location after idle resets its clock in the entry action, so each takes 4 +
    v cycles for a window at v (3 of entry); tail waits for cycle 2, when its third edge counts. *)
let ppm_tx ~pin ~u ~q ~sync_us () =
  let b k = Printf.sprintf "b%d" k in
  let next k = if k = 7 then "tail" else b (k + 1) in
  { name = "ppm_tx"
  ; locs =
      [ loc
          "idle"
          ~prescale:Prescale.div8
          ~entry:(nop |> set pin true)
          [ edge
              ~goto:"lo"
              (always |> not_flag Flag.tx_empty |> after (sync_us * u / 8))
              (nop |> set pin false |> tx Tx_op.load)
          ]
      ; loc
          "lo"
          ~entry:(nop |> reset 0)
          [ edge ~goto:"base" (always |> at ((300 * u) - (Layout.entry + 1))) (nop |> set pin true) ]
      ; loc "base" ~entry:(nop |> reset 0) [ edge ~goto:"b0" (always |> at ((700 * u) - ((9 * (Layout.entry + 1)) + 6))) nop ]
      ]
      @ List.init 8 ~f:(fun k ->
        loc
          (b k)
          ~entry:(nop |> reset 1)
          [ edge ~goto:(next k) (always |> flag Flag.tx_bit |> at ~clk:1 ((1 lsl k) * q)) (nop |> tx Tx_op.shift)
          ; edge ~goto:(next k) (always |> not_flag Flag.tx_bit |> at ~clk:1 0) (nop |> tx Tx_op.shift)
          ])
      @ [ loc
            "tail"
            ~entry:(nop |> reset 0)
            [ edge ~goto:"lo_end" (always |> last_byte |> at (5 - Layout.entry)) (nop |> set pin false)
            ; edge ~goto:"lo" (always |> not_flag Flag.tx_empty |> at (5 - Layout.entry)) (nop |> set pin false |> tx Tx_op.load)
            ; edge ~goto:"lo_end" (always |> at (5 - Layout.entry)) (nop |> set pin false)
            ]
        ; loc
            "lo_end"
            ~entry:(nop |> reset 0)
            [ edge ~goto:"idle" (always |> at ((300 * u) - (Layout.entry + 1))) (nop |> set pin true |> reset 0) ]
        ]
  }
;;

(** Lane settings for [with_uart_rx]: a UART 8N1 character of [n]-cycle bits as an NRZ RX frame of
    10 bits, LSB first. The start bit is skipped; the 8 data bits make one RX FIFO byte; the stop
    bit is counted too, so the lane is done in the middle of the stop bit, when the line is high
    and the next change is the next start bit. (With 9 bits the lane would be done earlier, but a low
    stop bit after a data bit 7 of 1 would then pass for a start bit.) *)
let uart_rx_lane_cfg ~pin ~n : int Layout.Lane_cfg.t =
  { dir = 1
  ; div_int = n
  ; div_frac = 0
  ; clk_pin_en = 0
  ; clk_pin = 0
  ; clk_edge = 0
  ; code = Layout.Code.nrz
  ; stuff = 0
  ; stuff_len = 0
  ; poly = 0
  ; init = 0
  ; crc_width = 0
  ; crc_inv = 0
  ; sync = 0
  ; sync_mask = 0
  ; data_pin = pin
  ; lsb_first = 1
  ; readback = 0
  ; frame_bits = 10
  ; skip = 1
  ; len_en = 0
  ; len_pos = 0
  ; len_max = 0
  ; crc_resid = 0
  ; ck_en = 0; cpol = 0; cpha = 0; samp_lane = 0; samp_dly = 0; align = 0
  }
;;

(** Lane plus engine: [spec] unchanged, while lane [l] (set by [uart_rx_lane_cfg]) receives UART
    bytes on [pin] into the RX FIFO. This is still one automaton: the lane does the bit timing, and
    each location gets one more edge, the last, which arms the lane again after a byte. That edge
    is a self-loop, so it costs [spec] no cycle, and it only fires in a cycle in which [spec] takes
    no edge of its own. The lane must be armed again within the second half of the stop bit, so
    [n / 2] must exceed the longest run of cycles in which [spec] only enters locations and leaves
    them at once. For [ppm_tx] that is the eight bit locations of a zero byte [Measured:
    test_lane_plus_engine.ml].
    Limits: [spec] must have a free edge in every location, must not push to the RX FIFO in the
    middle of its own frames, and must not use lane [l]. A low stop bit is not reported: its byte
    arrives like any other, and the lane is armed again once the line is high. Compile with
    [~rx_lanes:[ l ]]. *)
let with_uart_rx ?lane:(l = 0) ~pin (spec : Spec.t) =
  let first = (List.hd_exn spec.locs).name in
  let again name =
    edge ~goto:name (always |> flag (Flag.lane_done l) |> pin_hi pin) (nop |> lane (Lane_cmd.go l))
  in
  let arm = loc "arm" [ edge ~goto:first (always |> pin_hi pin) (nop |> lane (Lane_cmd.go l)) ] in
  { name = spec.name ^ "+uart_rx"
  ; locs = arm :: List.map spec.locs ~f:(fun (x : loc) -> { x with edges = x.edges @ [ again x.name ] })
  }
;;

(** RC PPM monitor (Check), all at /8 (ticks of 8 cycles). From a sync (no fall for
    [smin] ticks since the last fall) a frame is a fall, then per channel a low separator
    of [lmin, lmax] ticks and a fall [cmin, cmax] ticks after the previous one; the frame
    ends when the line stays high past [cmax] and must then hold [nch] channels (cnt
    load 8 loads cnt_b = nch, host); the next frame's fall must come [smin] ticks after
    the last. Each fault goes to a location that logs one TIMEOUT, then hunts for a sync.
    Channel values are not decoded (no period-to-value conversion): Cover's min / max per
    edge give the range. *)
let ppm_monitor ~pin ~lmin ~lmax ~cmin ~cmax ~smin () =
  let d8 = Prescale.div8 in
  let cont = Policy.continue in
  let fault name = hr2_fault ~prescale:d8 name ~goto:"hunt" ~act:(nop |> reset 0) in
  { name = "ppm_monitor"
  ; locs =
      [ loc
          "hunt"
          ~prescale:d8
          ~policy:cont
          [ edge ~goto:"sep" (always |> falls pin |> after smin) (nop |> reset 0 |> cnt Cnt_op.load_b)
          ; edge ~goto:"hunt" (always |> falls pin) (nop |> reset 0)
          ]
      ; loc
          "sep"
          ~prescale:d8
          ~policy:cont
          [ edge ~goto:"ch" (always |> rises pin |> window lmin lmax) nop
          ; edge ~goto:"bad_sep" (always |> rises pin) nop
          ; edge ~goto:"bad_sep" (always |> after (lmax + 1)) nop
          ]
      ; loc
          "ch"
          ~prescale:d8
          ~policy:cont
          [ edge ~goto:"sep" (always |> falls pin |> window cmin cmax) (nop |> reset 0 |> cnt Cnt_op.dec)
          ; edge ~goto:"syn" (always |> after (cmax + 1) |> flag Flag.cnt_zero) nop
          ; edge ~goto:"bad_n" (always |> after (cmax + 1)) nop
          ; edge ~goto:"bad_ch" (always |> falls pin) nop
          ]
      ; loc
          "syn"
          ~prescale:d8
          ~policy:cont
          [ edge ~goto:"sep" (always |> falls pin |> after smin) (nop |> reset 0 |> cnt Cnt_op.load_b)
          ; edge ~goto:"bad_sync" (always |> falls pin) nop
          ]
      ; fault "bad_sep"
      ; fault "bad_ch"
      ; fault "bad_n"
      ; fault "bad_sync"
      ]
  }
;;

let ppm_monitor_host ~nch = { Spec.Host.default with cnt_b = nch }

(** KNX TP1 transmitter at logic level (Drive). [tx] drives the transceiver input (low =
    an active pulse on the bus), [rx] is the bus as the transceiver reports it. A
    character is a start bit, 8 data bits LSB first, an even parity bit and a stop bit, one
    every [n] cycles; a 0 is a low pulse of [p] cycles at the start of its bit, a 1 no
    pulse. Characters follow each other every 13 bits (2 bits of spacing after the stop
    bit). The parity: each bit's bus level is shifted into rx_sr at [m] cycles into the bit
    (start bit included, so after 9 shifts rx_sr holds the 8 data bits) and flag 6 gives
    their parity. A telegram is the TX bytes up to the R3 mark; after it the line stays
    idle for [idle_bits] bit times (counted at /8) before the next telegram. *)
let knx_tx ~tx:txp ~rx:rxp ~n ~p ~m ~idle_bits () =
  { name = "knx_tx"
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set txp true)
          [ edge
              ~goto:"lo_ph"
              (always |> not_flag Flag.tx_empty)
              (nop |> set txp false |> tx Tx_op.load |> reset 0 |> reset 1)
          ]
      ; loc
          "lo_ph"
          [ edge ~goto:"lo_ph" (always |> at m) (nop |> rx ~pin:rxp Rx_op.shift_lsb)
          ; edge ~goto:"hi_ph" (always |> at (p - 1)) (nop |> set txp true)
          ]
      ; loc
          "hi_ph"
          [ edge ~goto:"tail" (always |> at ~clk:1 ((9 * n) - 1) |> flag Flag.rx_parity) (nop |> reset 0)
          ; edge ~goto:"ppulse" (always |> at ~clk:1 ((9 * n) - 1)) (nop |> set txp false |> reset 0)
          ; edge ~goto:"lo_ph" (always |> at (n - 1)) (nop |> send_bit txp |> tx Tx_op.shift |> reset 0)
          ]
      ; loc "ppulse" [ edge ~goto:"tail" (always |> at (p - 1)) (nop |> set txp true) ]
      ; loc
          "tail"
          [ edge ~goto:"eot" (always |> at ~clk:1 ((13 * n) - 1) |> last_byte) nop
          ; edge
              ~goto:"lo_ph"
              (always |> at ~clk:1 ((13 * n) - 1) |> not_flag Flag.tx_empty)
              (nop |> set txp false |> tx Tx_op.load |> reset 0 |> reset 1)
          ; edge ~goto:"idle" (always |> at ~clk:1 ((13 * n) - 1)) nop
          ]
      ; loc
          "eot"
          ~prescale:Prescale.div8
          ~entry:(nop |> reset 0)
          [ edge ~goto:"idle" (always |> after (idle_bits * n / 8)) nop ]
      ]
  }
;;

(** KNX TP1 monitor at logic level (Check). Bits are judged by the pulses: a 0 is a fall
    within [tol] cycles of the bit's nominal start (the previous 0's fall, or the nominal
    start carried through 1 bits) and a low of [pmin, pmax] cycles; no fall within the
    tolerance is a 1. Data bits are shifted in LSB first (a 0 at the fall, a 1 when the
    tolerance has passed), the byte is pushed at the parity bit, which must make the
    count of ones even (flag 6), and the next character's start may come no earlier than
    13 bits after this one's ([4n - tol] after the parity bit). Faults go to locations
    that log one TIMEOUT; pulse and bit faults then wait for 3 quiet bits; a character
    that starts too early is logged and then decoded (its fall is taken as its start). *)
let knx_monitor ~rx:rxp ~n ~pmin ~pmax ~tol () =
  let cont = Policy.continue in
  let l name ?inv ?entry edges = loc name ~policy:cont ?inv ?entry edges in
  let pulse_ok g = g |> rises rxp |> window (pmin - 1) (pmax - 1) in
  let early g = g |> falls rxp |> window (n - 1 - tol) (n - 1) in
  let late g = g |> falls rxp |> window 0 (tol - 1) in
  let fault name ~goto = hr2_fault name ~goto in
  { name = "knx_monitor"
  ; locs =
      [ l "idle" [ edge ~goto:"s_lo" (always |> falls rxp) (nop |> reset 0) ]
      ; l
          "s_lo"
          [ edge ~goto:"hi" (always |> pulse_ok) (nop |> cnt Cnt_op.load8)
          ; edge ~goto:"bad_pulse" (always |> rises rxp) nop
          ; edge ~goto:"bad_pulse" (always |> after pmax) nop
          ]
      ; l
          "hi"
          [ edge ~goto:"lo_p" (always |> early |> flag Flag.cnt_zero) (nop |> reset 0)
          ; edge ~goto:"lo" (always |> early) (nop |> rx ~pin:rxp Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0)
          ; edge ~goto:"late" (always |> at (n - 1)) (nop |> reset 0)
          ; edge ~goto:"bad_bit" (always |> falls rxp) nop
          ]
      ; l
          "late"
          [ edge ~goto:"lo_p" (always |> late |> flag Flag.cnt_zero) (nop |> reset 0)
          ; edge ~goto:"lo" (always |> late) (nop |> rx ~pin:rxp Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0)
          ; edge ~goto:"p1" (always |> at tol |> flag Flag.cnt_zero) nop
          ; edge ~goto:"hi" (always |> at tol) (nop |> rx ~pin:rxp Rx_op.shift_lsb |> cnt Cnt_op.dec)
          ]
      ; l
          "lo"
          [ edge ~goto:"hi" (always |> pulse_ok) nop
          ; edge ~goto:"bad_pulse" (always |> rises rxp) nop
          ; edge ~goto:"bad_pulse" (always |> after pmax) nop
          ]
      ; l
          "lo_p"
          [ edge ~goto:"stop" (always |> pulse_ok |> not_flag Flag.rx_parity) (nop |> rx Rx_op.push)
          ; edge ~goto:"perr" (always |> pulse_ok) (nop |> rx Rx_op.push)
          ; edge ~goto:"bad_pulse" (always |> rises rxp) nop
          ; edge ~goto:"bad_pulse" (always |> after pmax) nop
          ]
      ; l
          "p1"
          [ edge ~goto:"stop" (always |> flag Flag.rx_parity) (nop |> rx Rx_op.push)
          ; edge ~goto:"perr" always (nop |> rx Rx_op.push)
          ]
      ; l
          "stop"
          [ edge ~goto:"bad_stop" (always |> falls rxp |> window 0 ((4 * n) - tol - 2)) (nop |> reset 0)
          ; edge ~goto:"idle" (always |> at ((4 * n) - tol - 1)) nop
          ]
      ; fault "perr" ~goto:"stop"
      ; fault "bad_pulse" ~goto:"hunt"
      ; fault "bad_bit" ~goto:"hunt"
      ; fault "bad_stop" ~goto:"s_lo"
      ; l
          "hunt"
          [ edge ~goto:"hunt" (always |> falls rxp) (nop |> reset 0)
          ; edge ~goto:"idle" (always |> pin_hi rxp |> after (3 * n)) nop
          ]
      ]
  }
;;

(** MIDI transmitter (Drive): 8N1 at [n] cycles per bit (31250 baud: 1280 at 40 MHz), LSB
    first, bytes from the TX FIFO as the host wrote them (the host applies running
    status). A stop bit lasts at least n cycles (n + 6 between bytes pushed together). *)
let midi_tx ~pin ~n () =
  { name = "midi_tx"
  ; locs =
      [ loc
          "idle"
          ~entry:(nop |> set pin true)
          [ edge
              ~goto:"data"
              (always |> not_flag Flag.tx_empty)
              (nop |> set pin false |> tx Tx_op.load |> reset 0 |> cnt Cnt_op.load8)
          ]
      ; loc
          "data"
          [ edge ~goto:"stop" (always |> at (n - 1) |> flag Flag.cnt_zero) (nop |> set pin true |> reset 0)
          ; edge ~goto:"data" (always |> at (n - 1)) (nop |> send_bit pin |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0)
          ]
      ; loc "stop" [ edge ~goto:"idle" (always |> at (n - 1)) nop ]
      ]
  }
;;

(** MIDI monitor (Check): 8N1 framing at [n] cycles per bit and the running-status grammar
    of channel messages. Each byte is pushed. Bits 3..7 are sampled in a decision tree that
    classifies the byte as it arrives: data (bit 7 = 0), a 2-data-byte status (8n, 9n, An,
    Bn, En), a 1-data-byte status (Cn, Dn), system common / exclusive (F0..F7) or real-time
    (F8..FF). The parser state is kept in the bit counter (host: cnt_updown, cnt_b = 0;
    op 2 counts up): 0 a 1-byte message waiting for its data byte, 1 / 2 a 2-byte message
    waiting for its first / second, 3 / 4 a complete 1- / 2-byte message (a data byte
    starts a new one under running status), 5 after system common or exclusive (data
    bytes accepted, not counted), 6 no running status. After the byte's bit 7 a chain of
    locations counts the state down to find it (dispatch), then a location counts the new
    state up from 0 in one cycle per unit, all inside the stop bit. A data byte with no
    running status, and a status byte (not real-time) while a message waits for data, go
    to fault locations that log one TIMEOUT. Real-time bytes leave the state alone.
    Limit: system common messages are not split by their length (F1..F7 would need the
    low 3 bits, which the tree does not keep): after them data bytes are accepted. *)
let midi_monitor ~pin ~n () =
  let cont = Policy.continue in
  let l ?entry ?inv ?watch name edges = loc ?entry ?inv ?watch ~policy:cont name edges in
  let sample = at (n - 1) in
  let sh = nop |> rx ~pin Rx_op.shift_lsb |> reset 0 in
  (* a sample location: low and high bit go to different places *)
  let split name ~lo ~hi =
    l name [ edge ~goto:lo (always |> sample |> pin_lo pin) sh; edge ~goto:hi (always |> sample) sh ]
  in
  let set_loc v =
    l
      (Printf.sprintf "set%d" v)
      ~entry:(nop |> cnt Cnt_op.load_b |> reset 2)
      ((if v > 0 then [ edge ~goto:(Printf.sprintf "set%d" v) (always |> window ~clk:2 0 (v - 1)) (nop |> cnt Cnt_op.inc) ] else [])
       @ [ edge ~goto:"stop" (always |> at ~clk:2 v) nop ])
  in
  let set v = Printf.sprintf "set%d" v in
  (* data byte: the result for each state, found after k decrements *)
  let data_result = [| set 3; set 2; set 4; set 3; set 2; set 5 |] in
  let d k = Printf.sprintf "d%d" k in
  let data_chain =
    List.init 6 ~f:(fun k ->
      l
        (d k)
        [ edge ~goto:data_result.(k) (always |> flag Flag.cnt_zero) nop
        ; edge ~goto:(if k = 5 then "err_data" else d (k + 1)) always (nop |> cnt Cnt_op.dec)
        ])
  in
  (* status byte of class c: states 0..2 wait for data (incomplete), then the new state *)
  let status_chain c ~new_state =
    List.init 3 ~f:(fun k ->
      l
        (Printf.sprintf "s%s_%d" c k)
        [ edge ~goto:("err_" ^ c) (always |> flag Flag.cnt_zero) nop
        ; edge
            ~goto:(if k = 2 then set new_state else Printf.sprintf "s%s_%d" c (k + 1))
            always
            (nop |> cnt Cnt_op.dec)
        ])
  in
  { name = "midi_monitor"
  ; locs =
      [ l
          "init"
          ~entry:(nop |> cnt Cnt_op.load_b |> reset 2)
          [ edge ~goto:"init" (always |> window ~clk:2 0 5) (nop |> cnt Cnt_op.inc)
          ; edge ~goto:"idle" (always |> at ~clk:2 6) nop
          ]
      ; l "idle" [ edge ~goto:"st" (always |> falls pin) (nop |> reset 0) ]
      ; l
          "st"
          ~watch:(bit pin)
          [ edge ~goto:"w0" (always |> at ((n / 2) - 1) |> pin_lo pin) (nop |> reset 0)
          ; edge ~goto:"idle" (always |> at ((n / 2) - 1)) nop
          ]
      ; l "w0" [ edge ~goto:"w1" (always |> sample) sh ]
      ; l "w1" [ edge ~goto:"w2" (always |> sample) sh ]
      ; l "w2" [ edge ~goto:"w3" (always |> sample) sh ]
      ; split "w3" ~lo:"w4_0" ~hi:"w4_1"
      ; split "w4_0" ~lo:"w5_b0" ~hi:"w5_b1_0"
      ; split "w4_1" ~lo:"w5_b0" ~hi:"w5_b1_1"
      ; split "w5_b0" ~lo:"w6_z" ~hi:"w6_c2"
      ; split "w5_b1_0" ~lo:"w6_z" ~hi:"w6_11_0"
      ; split "w5_b1_1" ~lo:"w6_z" ~hi:"w6_11_1"
      ; split "w6_z" ~lo:"w7_c2" ~hi:"w7_c1"
      ; l "w6_c2" [ edge ~goto:"w7_c2" (always |> sample) sh ]
      ; split "w6_11_0" ~lo:"w7_c2" ~hi:"w7_com"
      ; split "w6_11_1" ~lo:"w7_c2" ~hi:"w7_rt"
      ; split "w7_c2" ~lo:"d0" ~hi:"s2_0"
      ; split "w7_c1" ~lo:"d0" ~hi:"s1_0"
      ; split "w7_com" ~lo:"d0" ~hi:"sc_0"
      ; split "w7_rt" ~lo:"d0" ~hi:"stop"
      ]
      @ data_chain
      @ status_chain "2" ~new_state:1
      @ status_chain "1" ~new_state:0
      @ status_chain "c" ~new_state:5
      @ List.init 7 ~f:set_loc
      @ [ hr2_fault "err_data" ~goto:(set 6)
        ; hr2_fault "err_2" ~goto:(set 1)
        ; hr2_fault "err_1" ~goto:(set 0)
        ; hr2_fault "err_c" ~goto:(set 5)
        ; l
            "stop"
            [ edge ~goto:"idle" (always |> sample |> pin_hi pin) (nop |> rx Rx_op.push)
            ; edge ~goto:"ferr" (always |> sample) nop
            ]
        ; hr2_fault "ferr" ~guard:(always |> pin_hi pin) ~goto:"idle"
        ]
  }
;;

let midi_monitor_host = { Spec.Host.default with cnt_updown = true; cnt_b = 0 }

(* ------------------------------------------------------------------------------------
   Held-out round 3 (2026-12-18): four protocols chosen and sealed before the engine's
   documents were read (commit "held-out round 3: seal 5b9a9a1b..."). Written from
   SPEC_GUIDE.md and ENGINE.md only. *)

(** SpaceWire (ECSS-E-ST-50-12C Rev.1), character level: data-strobe encoding, odd parity
    that covers the previous character's bits, Nulls whenever there is nothing to send.

    D follows the data bit and S changes when D does not, so D xor S alternates with every
    bit. Every character has an even number of bits, so each bit slot of a character has a
    fixed D xor S ([phase]) and a location can set both pins from the bit alone. *)
module Spacewire = struct
  let d = 0
  let s = 1
  let put v ~phase a = a |> set d v |> set s (Bool.( <> ) v phase)

  (** Transmitter. TX FIFO: an unmarked byte is a data character; a marked byte (R3) is a
      control character, its bits 1:0 the type with bit 0 sent first (FCT 0, EOP 2, EEP 1,
      ESC 3; ESC then a data byte is a broadcast code). An empty FIFO sends Null. [t]:
      cycles per bit, 19 or more (20 = 2 Mbit/s at 40 MHz). *)
  let tx ?(t = 20) () =
    if t < 19 then raise_s [%message "Spacewire.tx: t < 19" (t : int)];
    let last = at (t - 1) always in
    let bit_edges ~phase ~goto1 ~goto0 action =
      [ edge ~goto:goto1 (last |> flag Flag.tx_bit) (action |> put true ~phase |> reset 0)
      ; edge ~goto:goto0 last (action |> put false ~phase |> reset 0)
      ]
    in
    let fixed name v ~phase goto = loc name [ edge ~goto last (nop |> put v ~phase |> reset 0) ] in
    (* [p_even] / [p_odd]: the previous character's data or type bits had even / odd parity.
       Load the next byte, or send a Null if none has come by the end of the bit. *)
    let next name kind p_ctl =
      loc name
        [ edge ~goto:kind
            (always |> window 0 (t - 7) |> not_flag Flag.tx_empty)
            (nop |> tx Tx_op.load)
        ; edge ~goto:"n_esc_flag" last (nop |> put p_ctl ~phase:true |> reset 0)
        ]
    in
    (* parity is odd over {previous bits, P, flag}: flag 1 for a control character *)
    let kind name p_ctl =
      loc name
        [ edge ~goto:"c_flag" (last |> last_byte) (nop |> put p_ctl ~phase:true |> reset 0)
        ; edge ~goto:"d_flag" last (nop |> put (not p_ctl) ~phase:true |> reset 0)
        ]
    in
    let data k =
      let goto = if k = 7 then "d_end" else Printf.sprintf "d%d" (k + 1) in
      (* D still shows the bit before: shift it in for the parity flag *)
      loc (Printf.sprintf "d%d" k)
        (bit_edges ~phase:(k % 2 = 0) ~goto1:goto ~goto0:goto
           (nop |> tx Tx_op.shift |> rx ~pin:d Rx_op.shift_lsb))
    in
    { name = "spacewire_tx"
    ; locs =
        [ (* both low after reset; the first bit (P = 0) then moves S *)
          loc "reset"
            ~entry:(nop |> set d false |> set s false |> reset 0)
            [ edge ~goto:"n_esc_flag" (at 63 always) (nop |> put false ~phase:true |> reset 0) ]
        ; next "p_even" "k_even" false
        ; next "p_odd" "k_odd" true
        ; kind "k_even" false
        ; kind "k_odd" true
        ; fixed "c_flag" true ~phase:false "c0"
        ; loc "c0" (bit_edges ~phase:true ~goto1:"c1_1" ~goto0:"c1_0" (nop |> tx Tx_op.shift))
        ; loc "c1_0" (bit_edges ~phase:false ~goto1:"p_odd" ~goto0:"p_even" nop)
        ; loc "c1_1" (bit_edges ~phase:false ~goto1:"p_even" ~goto0:"p_odd" nop)
        ; fixed "d_flag" false ~phase:false "d0"
        ]
        @ List.init 8 ~f:data
        @ [ loc "d_end"
              [ edge ~goto:"d_end" (at 5 always) (nop |> rx ~pin:d Rx_op.shift_lsb)
              ; edge ~goto:"p_odd" (always |> window 6 t |> flag Flag.rx_parity) nop
              ; edge ~goto:"p_even" (always |> window 6 t) nop
              ]
          ; (* Null: ESC (P sent already, 1 1 1), FCT (0 1 0 0) *)
            fixed "n_esc_flag" true ~phase:false "n_esc0"
          ; fixed "n_esc0" true ~phase:true "n_esc1"
          ; fixed "n_esc1" true ~phase:false "n_p"
          ; fixed "n_p" false ~phase:true "n_fct_flag"
          ; fixed "n_fct_flag" true ~phase:false "n_fct0"
          ; fixed "n_fct0" false ~phase:true "n_fct1"
          ; fixed "n_fct1" false ~phase:false "p_even"
          ]
    }
  ;;

  (** Monitor. Pushes every data character's byte. IRQ on EOP, EEP and at the start of a
      broadcast code's byte. UNEXPECTED: a parity error, an ESC error, D and S changing
      together; TIMEOUT: no transition for [disconnect] cycles (34 = 850 ns). Start and
      recover at location 0, which waits for both lines low and quiet (link reset). *)
  let monitor ?(disconnect = 34) () =
    let both = bit d lor bit s in
    let bit_in v ~phase =
      let g = always |> changes d |> changes s in
      let g = if v then pin_hi d g else pin_lo d g in
      if Bool.( <> ) v phase then pin_hi s g else pin_lo s g
    in
    let e ?(action = nop) v ~phase goto = edge ~goto (bit_in v ~phase) (action |> reset 0) in
    let l ?(quiet_ok = false) ?irq name edges =
      loc name ?irq ~watch:both ~policy:Policy.recover
        ?inv:(if quiet_ok then None else Some (0, disconnect)) edges
    in
    let data ?irq name k =
      let goto = if k = 7 then "d_end" else Printf.sprintf "d%d" (k + 1) in
      let action = nop |> rx ~pin:d Rx_op.shift_lsb in
      let phase = k % 2 = 0 in
      l ?irq name [ e true ~phase ~action goto; e false ~phase ~action goto ]
    in
    (* p_x: waiting for P, the previous bits' parity known; f_x: waiting for the flag, with
       the parity including P: even needs a 1 (control), odd a 0 (data) *)
    let p_even ?quiet_ok name =
      l ?quiet_ok name [ e true ~phase:true "f_odd"; e false ~phase:true "f_even" ]
    in
    let p_odd ?irq name =
      l ?irq name [ e true ~phase:true "f_even"; e false ~phase:true "f_odd" ]
    in
    { name = "spacewire_monitor"
    ; locs =
        [ loc "resync"
            [ edge ~goto:"resync" (always |> changes d |> changes s) (nop |> reset 0)
            ; edge ~goto:"p_first" (always |> pin_lo d |> pin_lo s |> after disconnect) nop
            ]
        ; p_even ~quiet_ok:true "p_first"
        ; p_even "p_even"
        ; p_odd "p_odd"
        ; p_odd ~irq:true "p_eop"
        ; p_odd ~irq:true "p_eep"
        ; l "f_even" [ e true ~phase:false "c0" ]
        ; l "f_odd" [ e false ~phase:false "d0" ]
        ; l "c0" [ e true ~phase:true "c1_1"; e false ~phase:true "c1_0" ]
        ; l "c1_0" [ e false ~phase:false "p_even"; e true ~phase:false "p_eop" ]
        ; l "c1_1" [ e false ~phase:false "p_eep"; e true ~phase:false "x_p" ]
        ; (* after ESC: FCT (Null) or a data character (broadcast code) *)
          l "x_p" [ e true ~phase:true "x_f_odd"; e false ~phase:true "x_f_even" ]
        ; l "x_f_even" [ e true ~phase:false "x_c0" ]
        ; l "x_f_odd" [ e false ~phase:false "d0_bc" ]
        ; l "x_c0" [ e false ~phase:true "x_c1" ]
        ; l "x_c1" [ e false ~phase:false "p_even" ]
        ; data ~irq:true "d0_bc" 0
        ]
        @ List.init 8 ~f:(fun k -> data (Printf.sprintf "d%d" k) k)
        @ [ l "d_end"
              [ edge ~goto:"p_odd" (always |> flag Flag.rx_parity) (nop |> rx Rx_op.push)
              ; edge ~goto:"p_even" always (nop |> rx Rx_op.push)
              ]
          ]
    }
  ;;
end

(** SAE J1850 VPW, 10.4 kbit/s: one wire, active high. Active and passive symbols
    alternate and the length carries the bit: passive 64 us = 0, 128 us = 1; active 64 us
    = 1, 128 us = 0; a 200 us active SOF starts a frame, MSB first. The host appends and
    checks the CRC-8 (polynomial 0x1D). In-frame responses are not covered. *)
module J1850_vpw = struct
  let bus = 0

  (** Transmitter with bus arbitration. Drives [bus] high for active and releases it for
      passive (the bus has a pull-down). A frame is the bytes up to a marked one (R3). After a lost
      arbitration it raises the IRQ, drops the rest of the frame and goes back to idle.
      [per_us]: cycles per microsecond. *)
  let tx ?(per_us = 40) () =
    let us x = x * per_us in
    let short = us 64 and long = us 128 in
    let passive name ~rx_min ~len =
      (* an active bus from [rx_min] on is another node sending the same bit a little
         early: follow it. Active before that: the other node's symbol wins *)
      let go = nop |> set bus true |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0 in
      loc name
        [ edge ~goto:"active" (always |> pin_hi bus |> window (us rx_min) (len - 1)) go
        ; edge ~goto:"active" (at (len - 1) always) go
        ; edge ~goto:"lost" (always |> pin_hi bus |> window (us 20) (us rx_min - 1)) nop
        ]
    in
    let release_bit = nop |> release bus |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0 in
    let load = nop |> tx Tx_op.load_rev |> cnt Cnt_op.load_b in
    { name = "j1850_vpw_tx"
    ; locs =
        [ loc "idle" ~entry:(nop |> release bus)
            [ edge ~goto:"idle" (always |> changes bus) (nop |> reset 0)
            ; edge ~goto:"sof"
                (always |> pin_lo bus |> after (us 300 - 1) |> not_flag Flag.tx_empty)
                (load |> set bus true |> reset 0)
            ]
        ; loc "sof" [ edge ~goto:"bit" (at (us 200 - 1) always) (nop |> release bus |> reset 0) ]
        ; loc "bit"
            [ edge ~goto:"next" (always |> flag Flag.cnt_zero) nop
            ; edge ~goto:"passive1" (always |> flag Flag.tx_bit) nop
            ; edge ~goto:"passive0" always nop
            ]
        ; loc "next"
            [ edge ~goto:"idle" (always |> last_byte) nop
            ; edge ~goto:"idle" (always |> flag Flag.tx_empty) nop
            ; edge ~goto:"bit" always load
            ]
        ; passive "passive0" ~rx_min:32 ~len:short
        ; passive "passive1" ~rx_min:96 ~len:long
        ; loc "active"
            [ edge ~goto:"bit" (at (short - 1) always |> flag Flag.tx_bit) release_bit
            ; edge ~goto:"bit" (at (long - 1) always |> not_flag Flag.tx_bit) release_bit
            ]
        ; loc "lost" ~entry:(nop |> release bus) ~irq:true
            [ edge ~goto:"idle" (always |> last_byte) nop
            ; edge ~goto:"idle" (always |> flag Flag.tx_empty) nop
            ; edge ~goto:"lost" always (nop |> tx Tx_op.load)
            ]
        ]
    }
  ;;

  (** Monitor. Pushes every byte, CRC included, INVERTED (an RX shift takes the pin's
      level, and at every sample below the level is the complement of the bit). IRQ at the end of
      data. Receive limits: short 32-96 us, long 96-164, SOF 164-240, EOD 164, EOF 240.
      UNEXPECTED: a symbol too short or an edge between EOD and EOF; TIMEOUT: a symbol too
      long or a frame that ends inside a byte or has none. Start and recover at location 0. *)
  let monitor ?(per_us = 40) () =
    let us x = x * per_us in
    (* the last clock value of a short symbol: an edge 96 us after the last reads us 96 - 1 *)
    let th = us 96 - 2 in
    let short_ = window (us 32 - 1) th
    and long_ = window (us 96 - 1) (us 164 - 1) in
    let l ?irq name edges = loc name ?irq ~watch:(bit bus) ~policy:Policy.recover edges in
    let shift = nop |> rx ~pin:bus Rx_op.shift_msb in
    let sampled goto level = edge ~goto (at th always |> level bus) shift in
    let passive ?(first = []) name long =
      l name
        (first
         @ [ edge ~goto:"active" (always |> rises bus |> short_) (shift |> cnt Cnt_op.dec |> reset 0)
           ; sampled long pin_lo
           ])
    in
    let long_end = edge ~goto:"active" (always |> rises bus |> long_) (nop |> cnt Cnt_op.dec |> reset 0) in
    { name = "j1850_vpw_monitor"
    ; locs =
        [ loc "resync"
            [ edge ~goto:"resync" (always |> changes bus) (nop |> reset 0)
            ; edge ~goto:"idle" (always |> pin_lo bus |> after (us 240 - 1)) nop
            ]
        ; l "idle" [ edge ~goto:"sof" (always |> rises bus) (nop |> reset 0) ]
        ; l "sof"
            [ edge ~goto:"passive_sof"
                (always |> falls bus |> window (us 164 - 1) (us 240 - 1))
                (nop |> cnt Cnt_op.load_b |> reset 0)
            ]
        ; passive "passive_sof" "passive_long"
        ; (* at a byte boundary a long passive level is the end of data *)
          passive "passive_first" "passive_first_long"
        ; l "passive_first_long"
            [ long_end; edge ~goto:"eod" (at (us 164 - 1) always |> pin_lo bus) nop ]
        ; passive "passive" "passive_long"
            ~first:
              [ edge ~goto:"passive_first" (always |> flag Flag.cnt_zero)
                  (nop |> rx Rx_op.push |> cnt Cnt_op.load_b)
              ]
        ; l "passive_long" [ long_end ]
        ; l "active"
            [ edge ~goto:"passive" (always |> falls bus |> short_) (shift |> cnt Cnt_op.dec |> reset 0)
            ; sampled "active_long" pin_hi
            ]
        ; l "active_long"
            [ edge ~goto:"passive" (always |> falls bus |> long_) (nop |> cnt Cnt_op.dec |> reset 0) ]
        ; l "eod" ~irq:true [ edge ~goto:"idle" (at (us 240 - 1) always |> pin_lo bus) nop ]
        ]
    }
  ;;
end

(** USB Power Delivery on CC (USB PD R3.3, chapter 5): 300 kbit/s biphase mark code. The
    line toggles at the start of every bit, and in the middle of a 1. The TX and RX
    FIFOs carry one 5-bit symbol per byte (b0 first on the wire): 4b5b coding and the CRC-32 are
    the host's. *)
module Usb_pd_bmc = struct
  let cc = 0

  (** Transmitter. The engine makes the 64-bit preamble, sends symbols up to a marked byte
      (EOP), then the trailing edge and the low hold. [ui]: cycles per bit (133 = 300.8
      kbit/s at 40 MHz). *)
  let tx_host = { Spec.Host.default with cnt_a = 32; cnt_b = 5 }

  let tx ?(ui = 133) ?(gap = 1000) ?(hold = 80) () =
    let half = (ui + 1) / 2 in
    let toggle ~goto g a =
      [ edge ~goto (g |> pin_lo cc) (a |> set cc true)
      ; edge ~goto (g |> pin_hi cc) (a |> set cc false)
      ]
    in
    let mid = at (half - 1) always
    and cell_end = at (ui - 1) always in
    { name = "usb_pd_tx"
    ; locs =
        [ loc "idle" ~entry:(nop |> release cc)
            [ edge ~goto:"idle" (always |> changes cc) (nop |> reset 0)
            ; edge ~goto:"lead"
                (always |> pin_lo cc |> after gap |> not_flag Flag.tx_empty)
                (nop |> set cc false |> reset 0)
            ]
        ; loc "lead"
            [ edge ~goto:"pre0" (at 39 always) (nop |> set cc true |> cnt Cnt_op.load_a |> reset 0) ]
        ; loc "pre0" (toggle ~goto:"pre1" cell_end (nop |> reset 0))
        ; loc "pre1"
            (toggle ~goto:"pre1" mid nop
             @ toggle ~goto:"pre_next" cell_end (nop |> cnt Cnt_op.dec |> reset 0))
        ; loc "pre_next"
            [ edge ~goto:"pre0" (always |> not_flag Flag.cnt_zero) nop
            ; edge ~goto:"bit" always (nop |> tx Tx_op.load |> cnt Cnt_op.load_b)
            ]
        ; loc "bit"
            (toggle ~goto:"bit" (mid |> flag Flag.tx_bit) nop
             @ toggle ~goto:"next" cell_end (nop |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0))
        ; loc "next"
            [ edge ~goto:"bit" (always |> not_flag Flag.cnt_zero) nop
            ; edge ~goto:"tail" (always |> last_byte) nop
            ; edge ~goto:"tail" (always |> flag Flag.tx_empty) nop
            ; edge ~goto:"bit" always (nop |> tx Tx_op.load |> cnt Cnt_op.load_b)
            ]
        ; (* the last toggle was the trailing edge: if it went high, hold 1 UI, then low *)
          loc "tail"
            [ edge ~goto:"idle" (at (hold - 1) always |> pin_lo cc) (nop |> release cc |> reset 0)
            ; edge ~goto:"tail" (cell_end |> pin_hi cc) (nop |> set cc false |> reset 0)
            ]
        ]
    }
  ;;

  let monitor_host = { Spec.Host.default with cnt_a = 3; cnt_b = 5 }

  (** Monitor. Finds the end of the preamble (00: an SOP's first Sync-1; 11: a reset's
      RST-1) and pushes each 5-bit symbol as a byte, right-aligned. Two exceptions: the
      first symbol of an SOP comes without its first bit (Sync-1 reads 0x0C, not 0x18),
      and the idle line after the last symbol leaves a 0x00 byte, which marks the frame's end, with
      the IRQ. Widths: 5 % outside the limits of the bit (3.03 to 3.70 us)
      and of half of it: 57-78 and 115-155 cycles. After a violation too a 0x00 byte ends the frame. UNEXPECTED: an interval of
      neither width, or a frame sooner than 25 us after the last; TIMEOUT: a frame that
      stops inside a symbol or inside the preamble. Start and recover at location 0.

      A shift takes the pin's level, so every bit is shifted at a moment when the level
      equals it: a 1 at the rise in its middle or at its end, a 0 at the fall that ends it
      or while the line is low in its second half. *)
  let monitor ?(half = 56, 77) ?(full = 114, 154) ?(gap = 1000) () =
    let th = snd half + 12 in
    let quiet = snd full + 1 in
    let l ?irq name edges = loc name ?irq ~watch:(bit cc) ~policy:Policy.recover edges in
    let on dir (lo, hi) ~goto a = edge ~goto (always |> dir cc |> window lo hi) (a |> reset 0) in
    let shift = nop |> rx ~pin:cc Rx_op.shift_lsb in
    let dec a = a |> cnt Cnt_op.dec in
    let low_zero ~goto = edge ~goto (at th always |> pin_lo cc) shift in
    let boundary goto =
      edge ~goto (always |> flag Flag.cnt_zero) (nop |> cnt Cnt_op.load_b |> rx_push_partial)
    in
    let silent goto = edge ~goto (at quiet always |> pin_lo cc) nop in
    { name = "usb_pd_monitor"
    ; locs =
        [ loc "resync"
            [ edge ~goto:"resync" (always |> changes cc) (nop |> reset 0)
            ; edge ~goto:"flush0" (always |> pin_lo cc |> after gap) (nop |> rx_push_partial)
            ]
        ; (* the bits of a broken symbol are out; now one 0 alone, the frame-end mark *)
          loc "flush0" [ edge ~goto:"flush1" always shift ]
        ; loc "flush1" [ edge ~goto:"idle" always (nop |> rx_push_partial) ]
        ; l "idle" [ edge ~goto:"first" (always |> rises cc) (nop |> reset 0) ]
        ; l "first" [ on falls full ~goto:"z0" nop ]
        ; (* preamble. z: a bit starts after a 0; o: after a 1; m: second half of a 1. The
             digit is the line's level *)
          l "z0" [ on rises half ~goto:"m1" nop; low_zero ~goto:"z0_low" ]
        ; l "z0_low" [ on rises full ~goto:"bit1" (nop |> cnt Cnt_op.load_a) ]
        ; l "z1" [ on falls half ~goto:"m0" nop; on falls full ~goto:"bit0" (shift |> cnt Cnt_op.load_a) ]
        ; l "m0" [ on rises half ~goto:"o1" nop ]
        ; l "m1" [ on falls half ~goto:"o0" nop ]
        ; l "o0" [ on rises full ~goto:"z1" nop; on rises half ~goto:"half1" (shift |> cnt Cnt_op.load_b) ]
        ; l "o1" [ on falls full ~goto:"z0" nop; on falls half ~goto:"half0" (nop |> cnt Cnt_op.load_b) ]
        ; (* symbols *)
          l "bit1"
            [ boundary "sym1"
            ; on falls half ~goto:"half0" nop
            ; on falls full ~goto:"bit0" (dec shift)
            ]
        ; l "bit0"
            [ boundary "sym0"; on rises half ~goto:"half1" shift; low_zero ~goto:"bit0_low" ]
        ; l "bit0_low" [ on rises full ~goto:"bit1" (dec nop) ]
        ; l "half0" [ on rises half ~goto:"bit1" (dec shift) ]
        ; l "half1" [ on falls half ~goto:"bit0" (dec nop) ]
        ; (* at a symbol boundary the frame may end: low at once, or high for one bit and
             then low, which reads as one more 0 *)
          l "sym1" [ on falls half ~goto:"half0" nop; on falls full ~goto:"tail0" (dec shift) ]
        ; l "sym0" [ on rises half ~goto:"half1" shift; low_zero ~goto:"sym0_low" ]
        ; l "sym0_low" [ on rises full ~goto:"bit1" (dec nop); silent "end" ]
        ; l "tail0" [ on rises half ~goto:"half1" shift; low_zero ~goto:"tail0_low" ]
        ; l "tail0_low" [ on rises full ~goto:"bit1" (dec nop); silent "end" ]
        ; l "end" ~irq:true [ edge ~goto:"gap" always (nop |> rx_push_partial) ]
        ; l "gap" [ edge ~goto:"idle" (at gap always |> pin_lo cc) nop ]
        ]
    }
  ;;
end

(** IEEE 488.1 (GPIB) byte transfer: the three-wire handshake, with no bit timing except the
    settling time T1. All lines are low true. The bus has 8 data and 8 control lines and
    the chip 8 protocol pins, so neither spec is on the data lines directly: the talker
    loads an external 74HC595 serially, and the monitor sees DIO1-3 only. *)
module Gpib = struct
  (** Talker (source handshake). Sends TX FIFO bytes with EOI on a marked one. Waits
      without a time limit for the slowest listener, does not start a byte while ATN is
      asserted, and raises the IRQ while NRFD and NDAC are both high (no listener). An ATN
      asserted during DAV is obeyed after the byte is accepted. *)
  module Talker_pins = struct
    let ser = 0
    let sck = 1
    let rck = 2
    let dav = 3
    let nrfd = 4
    let ndac = 5
    let eoi = 6
    let atn = 7
  end

  let talker ?(t1 = 80) () =
    let open Talker_pins in
    let latch = nop |> set rck true |> reset 0 in
    { name = "gpib_talker"
    ; locs =
        [ loc "idle"
            ~entry:(nop |> set dav true |> set eoi true |> set sck false |> set rck false |> set ser false)
            [ edge ~goto:"low"
                (always |> pin_hi atn |> not_flag Flag.tx_empty)
                (nop |> tx Tx_op.load_rev |> cnt Cnt_op.load_b)
            ]
        ; (* DIO8 first into the shift register; a 1 is a low level *)
          loc "low"
            [ edge ~goto:"high" (always |> flag Flag.tx_bit) (nop |> set sck false |> set ser false)
            ; edge ~goto:"high" always (nop |> set sck false |> set ser true)
            ]
        ; loc "high"
            [ edge ~goto:"bit_done" always
                (nop |> set sck true |> tx Tx_op.shift |> cnt Cnt_op.dec)
            ]
        ; loc "bit_done"
            [ edge ~goto:"low" (always |> not_flag Flag.cnt_zero) nop
            ; edge ~goto:"settle" (always |> last_byte) (latch |> set eoi false)
            ; edge ~goto:"settle" always (latch |> set eoi true)
            ]
        ; loc "settle" ~entry:(nop |> set rck false)
            [ edge ~goto:"atn" (always |> pin_lo atn) (nop |> set eoi true)
            ; edge ~goto:"no_listener" (always |> pin_hi nrfd |> pin_hi ndac |> after t1) nop
            ; edge ~goto:"valid" (always |> pin_hi nrfd |> pin_lo ndac |> after t1) (nop |> set dav false)
            ]
        ; loc "valid" [ edge ~goto:"idle" (always |> pin_hi ndac) (nop |> set dav true) ]
        ; loc "no_listener" ~irq:true [ edge ~goto:"settle" (always |> pin_lo ndac) nop ]
        ; loc "atn"
            [ edge ~goto:"settle" (always |> pin_hi atn |> last_byte) (nop |> set eoi false |> reset 0)
            ; edge ~goto:"settle" (always |> pin_hi atn) (nop |> reset 0)
            ]
        ]
    }
  ;;

  (** Monitor of the handshake, EOI, ATN and DIO1-3. Pushes one byte per transfer, the four
      pins at DAV's fall: bit 3 EOI, bits 2:0 DIO3-1 (low true). UNEXPECTED: DAV asserted
      sooner than [t1] after the last change of the data, or before every listener is
      ready; handshake lines out of order. TIMEOUT in "skew": the data changed while DAV was
      low or in the cycle it fell. A stalled handshake is legal and not reported. *)
  module Monitor_pins = struct
    let dio1 = 0
    let eoi = 3
    let dav = 4
    let nrfd = 5
    let ndac = 6
    let atn = 7
  end

  let monitor_host = { Spec.Host.default with rx_group = Some (4, 0) }

  let monitor ?(t1 = 80) () =
    let open Monitor_pins in
    let data = 0xF in
    let data_changes g = { g with changed = g.changed lor data lor bit atn } in
    let l name ~watch edges = loc name ~watch ~policy:Policy.recover edges in
    let unstable =
      edge ~goto:"skew" { always with changed = data } nop
    in
    { name = "gpib_monitor"
    ; locs =
        [ loc "sync"
            [ edge ~goto:"ready" (always |> pin_hi dav |> pin_lo ndac) (nop |> reset 0) ]
        ; l "ready" ~watch:(data lor bit atn lor bit dav lor bit ndac)
            [ edge ~goto:"skew" (data_changes always |> pin_lo dav) nop
            ; edge ~goto:"ready" (data_changes always) (nop |> reset 0)
            ; edge ~goto:"valid"
                (always |> falls dav |> pin_hi nrfd |> pin_lo ndac |> after (t1 - 1))
                (nop |> rx ~pin:dio1 Rx_op.shift_lsb)
            ]
        ; (* while DAV is low: a data change is an edge of its own and not only watched,
             because a watched change in the cycle of a taken edge is lost *)
          l "valid" ~watch:(bit dav lor bit ndac)
            [ unstable; edge ~goto:"accepting" (always |> pin_lo nrfd) (nop |> rx_push_partial) ]
        ; l "accepting" ~watch:(bit dav lor bit nrfd)
            [ unstable; edge ~goto:"accepted" (always |> pin_hi ndac |> pin_lo nrfd) nop ]
        ; l "accepted" ~watch:(bit nrfd lor bit ndac)
            [ edge ~goto:"release" (always |> pin_hi dav) (nop |> reset 0); unstable ]
        ; l "release" ~watch:(bit dav lor bit nrfd)
            [ edge ~goto:"release" (data_changes always) (nop |> reset 0)
            ; edge ~goto:"ready" (always |> pin_lo ndac) nop
            ]
        ; loc "skew" ~inv:(0, 0) ~policy:Policy.recover []
        ]
    }
  ;;
end
