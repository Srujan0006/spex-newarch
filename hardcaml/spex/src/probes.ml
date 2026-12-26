(** Specs for the margin finder (host/spex_margin.py, version 3): each does one transfer, ends in the location [pass] if the device answered and in
    [fail] if it did not, and stays there. One time in it, named here, is swept: every edge that ends it fires exactly at its clock value. *)
open! Base
open Spec
open Layout

(* the times that are not swept *)
let i2c_setup = 20 (* SCL's fall to SDA's change *)

(** Sends one byte from the TX FIFO, 8N1, then waits for a low pulse on [rx] (the device's reply, any byte). Swept: the bit time, on
    ["start"], both edges of ["data"], and ["stop"]. Time = value + 1. *)
let uart ~tx:pin ~rx ~n ~reply =
  { name = "margin_uart"
  ; locs =
      [ loc "idle" ~entry:(nop |> set pin true)
          [ edge ~goto:"start" (always |> not_flag Flag.tx_empty) (nop |> set pin false |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0) ]
      ; loc "start" [ edge ~goto:"data" (always |> at (n - 1)) (nop |> send_bit pin |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0) ]
      ; loc "data"
          [ edge ~goto:"stop" (always |> at (n - 1) |> flag Flag.cnt_zero) (nop |> set pin true |> reset 0)
          ; edge ~goto:"data" (always |> at (n - 1)) (nop |> send_bit pin |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0)
          ]
      ; loc "stop" [ edge ~goto:"reply" (always |> at (n - 1)) (nop |> reset 0) ]
      ; loc "reply" [ edge ~goto:"pass" (always |> pin_lo rx) nop; edge ~goto:"fail" (always |> after reply) nop ]
      ; loc "pass" ~accepting:true []
      ; loc "fail" ~accepting:true []
      ]
  }
;;

(** START, one address byte from the TX FIFO, the ACK, STOP. Swept: the second part of SCL's low time, on ["lo2"] and ["ack_lo2"]:
    low time = [i2c_setup] + value + 1. The STOP keeps its own times. *)
let i2c ~scl ~sda ~low ~high =
  let v = low - i2c_setup - 1 and hi = high - 1 in
  let stop from last =
    [ loc from [ edge ~goto:(from ^ "2") (always |> at (i2c_setup - 1)) (nop |> set sda false |> reset 0) ]
    ; loc (from ^ "2") [ edge ~goto:(from ^ "3") (always |> at (low - 1)) (nop |> set scl true |> reset 0) ]
    ; loc (from ^ "3") [ edge ~goto:last (always |> after hi |> pin_hi scl) (nop |> set sda true |> reset 0) ]
    ]
  in
  { name = "margin_i2c"
  ; locs =
      [ loc "idle" ~entry:(nop |> set scl true |> set sda true)
          [ edge ~goto:"start" (always |> not_flag Flag.tx_empty |> pin_hi scl |> pin_hi sda)
              (nop |> set sda false |> tx Tx_op.load_rev |> cnt Cnt_op.load8 |> reset 0)
          ]
      ; loc "start" [ edge ~goto:"lo" (always |> at hi) (nop |> set scl false |> reset 0) ]
      ; loc "lo" [ edge ~goto:"lo2" (always |> at (i2c_setup - 1)) (nop |> send_bit sda |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0) ]
      ; loc "lo2" [ edge ~goto:"hi" (always |> at v) (nop |> set scl true |> reset 0) ]
      ; loc "hi"
          [ edge ~goto:"ack_lo" (always |> after hi |> pin_hi scl |> flag Flag.cnt_zero) (nop |> set scl false |> reset 0)
          ; edge ~goto:"lo" (always |> after hi |> pin_hi scl) (nop |> set scl false |> reset 0)
          ]
      ; loc "ack_lo" [ edge ~goto:"ack_lo2" (always |> at (i2c_setup - 1)) (nop |> set sda true |> reset 0) ]
      ; loc "ack_lo2" [ edge ~goto:"ack_hi" (always |> at v) (nop |> set scl true |> reset 0) ]
      ; loc "ack_hi"
          [ edge ~goto:"p" (always |> after hi |> pin_hi scl |> pin_lo sda) (nop |> set scl false |> reset 0)
          ; edge ~goto:"f" (always |> after hi |> pin_hi scl) (nop |> set scl false |> reset 0)
          ]
      ]
      @ stop "p" "pass"
      @ stop "f" "fail"
      @ [ loc "pass" ~accepting:true []; loc "fail" ~accepting:true [] ]
  }
;;

(** One 1-Wire reset, standard speed, [u] clocks per us: low, release, look for the presence pulse 70 us later, then the rest of the slot.
    Swept: the low time, on ["low"]. Time = value + 1. The TX FIFO's byte only starts it. *)
let onewire ~pin ~u =
  { name = "margin_onewire"
  ; locs =
      [ loc "idle" ~entry:(nop |> release pin)
          [ edge ~goto:"low" (always |> not_flag Flag.tx_empty |> pin_hi pin) (nop |> set pin false |> tx Tx_op.load |> reset 0) ]
      ; loc "low" [ edge ~goto:"wait" (always |> at ((480 * u) - 1)) (nop |> release pin |> reset 0) ]
      ; loc "wait"
          [ edge ~goto:"p" (always |> at ((70 * u) - 1) |> pin_lo pin) (nop |> reset 0); edge ~goto:"f" (always |> at ((70 * u) - 1)) (nop |> reset 0) ]
      ; loc "p" [ edge ~goto:"pass" (always |> after (410 * u) |> pin_hi pin) nop ]
      ; loc "f" [ edge ~goto:"fail" (always |> after (410 * u)) nop ]
      ; loc "pass" ~accepting:true []
      ; loc "fail" ~accepting:true []
      ]
  }
;;
