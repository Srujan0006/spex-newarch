(** Bus checkers for context B beside a controller or device in A (ENGINE.md, Two contexts). They drive nothing and use no FIFO: an edge that comes
    too early or too late is a logged violation, and the coverage counters give each edge's least and greatest time. Times in turns. *)

open! Base
open Spec
open Layout

(** I2C: SCL low and high times, and with [valid] how long after SCL falls SDA may still change (the target's tVD;DAT and tVD;ACK). An edge too early or
    a change of SDA too late is logged with its location and the checker goes on. 6 turns (a change of location) are the shortest time it can check. *)
let i2c ?valid ~scl ~sda ~tlow ~thigh () =
  let shift = nop |> rx ~pin:sda Rx_op.shift_msb |> cnt Cnt_op.dec |> reset 0 in
  let bus = [ edge ~goto:"idle" (always |> rises sda |> pin_hi scl) nop; edge ~goto:"st" (always |> falls sda |> pin_hi scl) (nop |> reset 0) ] in
  let hi e = after thigh e
  and lo e = after tlow e in
  let watch = match valid with None -> 0 | Some _ -> bit sda in
  let settle name = match valid with None -> [] | Some v -> [ edge ~goto:name (always |> pin_lo scl |> changes sda |> window 0 v) nop ] in
  let policy = Policy.continue in
  { name = "i2c_check"
  ; locs =
      [ loc "idle" ~accepting:true [ edge ~goto:"st" (always |> falls sda |> pin_hi scl) (nop |> reset 0) ]
      ; loc "st" ~policy [ edge ~goto:"lo" (always |> falls scl) (nop |> cnt Cnt_op.load8 |> reset 0) ]
      ; loc "lo" ~policy ~watch (edge ~goto:"hi" (always |> rises scl |> lo) shift :: settle "lo")
      ; loc "hi" ~policy
          ([ edge ~goto:"alo" (always |> falls scl |> flag Flag.cnt_zero |> hi) (nop |> reset 0); edge ~goto:"lo" (always |> falls scl |> hi) (nop |> reset 0) ] @ bus)
      ; loc "alo" ~policy ~watch (edge ~goto:"ahi" (always |> rises scl |> lo) (nop |> reset 0) :: settle "alo")
      ; loc "ahi" ~policy (edge ~goto:"lo" (always |> falls scl |> hi) (nop |> cnt Cnt_op.load8 |> reset 0) :: bus)
      ]
  }
;;

(** SPI, mode 0: each half period of SCK at least [half]. *)
let spi ~cs ~sck ~mosi ~half =
  let after_half e = after half e in
  let bit_edge = always |> falls sck |> pin_lo cs in
  let policy = Policy.continue in
  { name = "spi_check"
  ; locs =
      [ loc "idle" ~accepting:true [ edge ~goto:"xfer" (always |> falls cs) (nop |> cnt Cnt_op.load8 |> reset 0) ]
      ; loc "xfer" ~policy ~watch:(bit sck)
          [ edge ~goto:"xfer" (always |> rises sck |> pin_lo cs |> after_half) (nop |> rx ~pin:mosi Rx_op.shift_msb |> cnt Cnt_op.dec |> reset 0)
          ; edge ~goto:"xfer" (bit_edge |> flag Flag.cnt_zero |> after_half) (nop |> cnt Cnt_op.load8 |> reset 0)
          ; edge ~goto:"xfer" (bit_edge |> not_flag Flag.cnt_zero |> after_half) (nop |> reset 0)
          ; edge ~goto:"idle" (always |> rises cs) nop
          ]
      ]
  }
;;
