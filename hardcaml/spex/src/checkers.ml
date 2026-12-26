(** Bus checkers for context B beside a controller or device in A (ENGINE.md, Two contexts). **They listen:** every step waits for a change on the pins,
    nothing goes on by a timer alone, and a line that stops moving is a TIMEOUT after [tmax]. They drive nothing. Times in turns of the context.

    [tmax] is the longest time the user expects between two edges of the clock line. Neither UM10204 nor SPI has such a limit (a target may stretch SCL),
    so it is a setting of the run, not a rule of the protocol. *)

open! Base
open Spec
open Layout

(** A time between two edges is measured in whole turns, so [k] turns can come out as [k - 1], and a clock reads one less than the turns gone by. A
    shortest time given as [k] turns is therefore never reported wrongly, and always reported when it is 2 turns too short. *)
let at_least k = after (max 0 (k - 2))

(** The same for a longest time: a change [k] turns after an edge can come out as [k + 1]. *)
let at_most k = window 0 k

(** I2C (UM10204), one byte frame after the other: SCL low and high times, START and STOP only in the high time after a START, a whole byte or an ACK
    (3.1.4), SDA stable while SCL is high everywhere else (3.1.3), hold time of START and set-up time of repeated START and STOP at least [thigh], and with
    [valid] how long after SCL falls SDA may still change (tVD;DAT, tVD;ACK).
    **It logs the first violation of a transfer and waits for the next START** (policy recover, recover location = [idle], its first location): after a
    wrong edge it no longer knows which bit it is in. Not checked: SDA's set-up time before SCL rises, and any time below 6 turns (a change of location). *)
let i2c ?valid ~scl ~sda ~tlow ~thigh ~tmax () =
  let loc = loc ~policy:Policy.recover ~watch:(bit scl lor bit sda) ~inv:(0, tmax) in
  let zero = nop |> reset 0 in
  let hi = at_least thigh and lo = at_least tlow in
  let settle name = edge ~goto:name (always |> pin_lo scl |> changes sda |> at_most (Option.value valid ~default:max_clock)) nop in
  let rise = zero |> cnt Cnt_op.dec in
  { name = "i2c_check"
  ; locs =
      [ Spec.loc "idle" ~accepting:true [ edge ~goto:"start" (always |> falls sda |> pin_hi scl) zero ]
      ; loc "start" [ edge ~goto:"lo1" (always |> falls scl |> pin_lo sda |> hi) (zero |> cnt Cnt_op.load8) ]
      ; (* the first bit of a byte: a START or STOP may come instead of its falling edge *)
        loc "lo1" [ edge ~goto:"hi1" (always |> rises scl |> lo) rise; settle "lo1" ]
      ; loc "hi1"
          [ edge ~goto:"lo" (always |> falls scl |> hi) zero
          ; edge ~goto:"idle" (always |> rises sda |> pin_hi scl |> hi) nop
          ; edge ~goto:"start" (always |> falls sda |> pin_hi scl |> hi) zero
          ]
      ; loc "lo" [ edge ~goto:"hi" (always |> rises scl |> lo) rise; settle "lo" ]
      ; loc "hi" [ edge ~goto:"ack_lo" (always |> falls scl |> flag Flag.cnt_zero |> hi) zero; edge ~goto:"lo" (always |> falls scl |> hi) zero ]
      ; loc "ack_lo" [ edge ~goto:"ack_hi" (always |> rises scl |> lo) zero; settle "ack_lo" ]
      ; loc "ack_hi" [ edge ~goto:"lo1" (always |> falls scl |> hi) (zero |> cnt Cnt_op.load8) ]
      ]
  }
;;

(** SPI, mode 0: each half period of SCK at least [half]; MOSI and MISO change only while SCK is low, MISO at most [valid] after SCK or CS fell.
    One location for the whole transfer, so that it keeps up with short half periods: the log entry's kind and pins say what happened. It goes on after a
    violation. Two changes in the same turn count as one: a wrong one beside a right one is not seen, for instance MOSI changing just as SCK rises. *)
let spi ?valid ~cs ~sck ~mosi ~miso ~half ~tmax () =
  let zero = nop |> reset 0 in
  let low = always |> pin_lo sck |> pin_lo cs in
  { name = "spi_check"
  ; locs =
      [ loc "idle" ~accepting:true [ edge ~goto:"xfer" (always |> falls cs) zero ]
      ; loc "xfer" ~policy:Policy.continue ~watch:(bit sck lor bit mosi lor bit miso) ~inv:(0, tmax)
          [ edge ~goto:"xfer" (always |> changes sck |> pin_lo cs |> at_least half) zero
          ; edge ~goto:"xfer" (low |> changes miso |> at_most (Option.value valid ~default:max_clock)) nop
          ; edge ~goto:"xfer" (low |> changes mosi) nop
          ; edge ~goto:"idle" (always |> rises cs) nop
          ]
      ]
  }
;;

(** UART 8N1 receiver that also checks where the line moves: a start bit begins with a falling edge, then every change of the line must lie within [tol] of a
    bit boundary counted from it, and the stop bit must be high. The bytes go to the RX FIFO. A UART has no clock line, so between two edges the bits are
    counted by the bit time [n]; without an edge nothing begins. After a violation it takes the next
    falling edge for a start bit, as any receiver does, so inside a byte it can go wrong once more. *)
let uart ~pin ~n ~tol =
  let shift = nop |> rx ~pin Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0 in
  let policy = Policy.recover and watch = bit pin in
  let boundary name = edge ~goto:name (always |> changes pin |> window ((n / 2) - 1 - tol) ((n / 2) - 1 + tol)) nop in
  { name = "uart_check"
  ; locs =
      [ loc "idle" ~accepting:true [ edge ~goto:"start" (always |> falls pin) (nop |> reset 0 |> cnt Cnt_op.load8) ]
      ; loc "start" ~policy ~watch [ edge ~goto:"bits" (always |> pin_lo pin |> at ((n / 2) - 1)) (nop |> reset 0) ]
      ; (* past the middle of a stop bit that is low: TIMEOUT *)
        loc "bits" ~policy ~watch ~inv:(0, n - 1)
          [ edge ~goto:"idle" (always |> at (n - 1) |> flag Flag.cnt_zero |> pin_hi pin) (nop |> rx Rx_op.push)
          ; edge ~goto:"bits" (always |> at (n - 1) |> not_flag Flag.cnt_zero) shift
          ; boundary "bits"
          ]
      ]
  }
;;
