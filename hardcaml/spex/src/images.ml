(** Named spec images for the host library's examples (host/examples) and its bridge test:
    each is a spec from [Protocols] at 40 MHz with fixed pins, the host configuration it
    runs with ([Spec.Host]: CONFIG and CSR values the host sets before [start]) and a
    one-line note. [bin/image.exe NAME FILE] writes one as a Loader image (format 2). *)
open! Base

type t =
  { name : string
  ; note : string
  ; spec : Spec.t
  ; host : Spec.Host.t
  }

let mk ?(host = Spec.Host.default) name note spec = { name; note; spec; host }
let u = 40 (* cycles per microsecond at 40 MHz *)

let all () =
  let open Spec in
  let modbus_n = 2083 in
  [ mk "uart_tx" "UART transmitter on pin 0, 16 cycles per bit (the bridge test)" (Protocols.uart_tx ~pin:0 ~n:16 ())
  ; mk "timeout" "location 0 waits for a pin 3 change in clock 50..60: TIMEOUT at 61 (the bridge test)"
      { name = "timeout"; locs = [ loc "a" [ edge ~goto:"b" (always |> window 50 60 |> changes 3) nop ]; loc "b" [] ] }
  ; mk "keep" "pins 1 and 3 fall together; edge 0 takes pin 3 back to location 0, edge 1 \"falls 1\" goes to location 1: only with keep_chg"
      { name = "keep"
      ; locs = [ loc "l" [ edge ~goto:"l" (always |> changes 3) nop; edge ~goto:"hit" (always |> falls 1) nop ]; loc "hit" ~accepting:true [] ]
      }
  ; mk "quadrature" "quadrature decoder v2, A/B/Z on pins 0/1/2, 1 us minimum step; the position counts on chip from cnt_b = 128"
      ~host:Protocols.quad_v2_host (Protocols.quad_monitor_v2 ~qa:0 ~qb:1 ~qz:2 ~tmin:u)
  ; mk "modbus_rx" "Modbus RTU line monitor v2, 19200 baud on pin 0: CRC-16 on chip, whole good frames only"
      ~host:Protocols.modbus_v2_host
      (Protocols.modbus_monitor_v2 ~rxd:0 ~n:modbus_n ~t15:(33 * modbus_n / 2 / 8) ~t35:(77 * modbus_n / 2 / 8))
  ; mk "qspi_read" "QSPI 1-4-4 read controller v2: CS 0, SCK 1, IO0..IO3 on pins 4..7, SCK 1.67 MHz"
      ~host:(Protocols.qspi_v2_host ~io0:4) (Protocols.qspi_read_v2 ~mode:`IO144 ~cs:0 ~sck:1 ~io0:4 ~hp:12)
  ; mk "smbus" "SMBus monitor v2, SCL 0, SDA 1: PEC on chip, whole checked transactions only"
      ~host:Protocols.smbus_v2_host (Protocols.smbus_monitor_v2 ~scl:0 ~sda:1 ~u)
  ; mk "dht22" "DHT22 / AM2302 host v2, data on pin 0 (open drain): checksum on chip; push any TX byte for a reading"
      ~host:Protocols.dht22_v2_host (Protocols.dht22_host_v2 ~d:0 ~u ~tstart:(1100 * u))
  ; mk "lpc_monitor" "LPC I/O-cycle monitor v2: LCLK 0, LFRAME# 1, LAD0..3 on pins 4..7; LCLK up to 1.7 MHz"
      ~host:(Protocols.lpc_monitor_v2_host ~lad0:4) (Protocols.lpc_monitor_v2 ~lclk:0 ~lframe:1 ~lad0:4 ~waits:640)
  ; mk "a429_monitor" "ARINC 429 monitor v2, 100 kb/s on pins 0 (A) / 1 (B): good words only" ~host:Protocols.commit_host
      (Protocols.a429_monitor_v2 ~a:0 ~b:1 ~h:200 ~tol:8)
  ; mk "cec_monitor" "HDMI-CEC monitor v2 on pin 0: whole frames only" ~host:Protocols.commit_host (Protocols.cec_monitor_v2 ~d:0 ~u)
  ; mk "eth10_tx" "10BASE-T transmitter, TD+ 0, TD- 1: lane 0 in packet mode, frames up to 1518 bytes (host/spex_eth.py); fetch-ahead off"
      (Protocols.eth10_tx ~tdp:0 ~tdn:1 ())
  ; mk "eth10_rx" "10BASE-T receiver, RD 2: lane 0 in packet mode (host/spex_eth.py); fetch-ahead off" (Protocols.eth10_rx ~rd:2 ())
  ; mk "capture" "watches all 8 pins and logs every change (host/capture.py, bin/learn.exe)" (Learn.capture_spec ())
  ]
;;

let find name = List.find (all ()) ~f:(fun i -> String.equal i.name name)
let bytes (i : t) = Loader.to_bytes (Loader.of_spec i.spec)

(** The host settings an image needs beyond the reset values, as text. *)
let host_settings (i : t) =
  let h = i.host and d = Spec.Host.default in
  List.filter_opt
    [ Option.some_if h.rx_commit "rx_commit"
    ; Option.some_if h.cnt_updown "cnt_updown"
    ; Option.some_if (h.cnt_a <> d.cnt_a) (Printf.sprintf "cnt_a %d" h.cnt_a)
    ; Option.some_if (h.cnt_b <> d.cnt_b) (Printf.sprintf "cnt_b %d" h.cnt_b)
    ; Option.some_if (h.crc_mode <> 0) (Printf.sprintf "crc_mode %d" h.crc_mode)
    ; Option.map h.rx_group ~f:(fun (w, b) -> Printf.sprintf "rx_group %d pins from %d" w b)
    ; Option.some_if h.keep_chg "keep_chg"
    ; Option.some_if h.fetch_ahead "fetch_ahead"
    ]
;;
