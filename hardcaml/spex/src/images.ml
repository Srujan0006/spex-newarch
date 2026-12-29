(** Named spec images for the host library's examples (host/examples) and its bridge test:
    each is a spec from [Protocols] at 40 MHz with fixed pins, the host configuration it
    runs with ([Spec.Host]: CONFIG and CSR values the host sets before [start]) and a
    one-line note. [bin/image.exe NAME FILE] writes one as a Loader image, the
    locations with overflow first; the
    tracked copies are in examples/images/ (scripts/build_images.py). An image holds only
    the spec: open-drain mask, pin source and bit lane settings are in host/spex_setup.py. *)
open! Base

type t =
  { name : string
  ; note : string
  ; spec : Spec.t
  ; host : Spec.Host.t
  ; pins : string
  ; rx_lanes : int list (** bit lanes the host sets to receive *)
  ; pair : Pair.t option (** two contexts: [spec] and [host] are the pair's *)
  }

let mk ?(host = Spec.Host.default) ?(rx_lanes = []) ~pins name note spec = { name; note; spec = Spec.overflow_first spec; host; pins; rx_lanes; pair = None }
let u = 40 (* cycles per microsecond at 40 MHz *)

(* One image per main protocol and rate. 115200 baud is 347 cycles per bit; SPI hp 20 is
   1 MHz; I2C q is a quarter period (100: 100 kHz, 25: 400 kHz); CAN n 80 is 500 kbit/s. *)
let main_protocols () =
  let spi_pins = "CS 0, SCK 1, MOSI 2, MISO 3" in
  let i2c_pins = "SCL 0, SDA 1" in
  let cs, sck, mosi, miso = 0, 1, 2, 3 in
  let _, _, eop_bit = Protocols.usb_ls_timing ~clk_hz:40_000_000 in
  let spi =
    List.concat_map (List.range 0 4) ~f:(fun mode ->
      let cpol = mode / 2
      and cpha = mode % 2 in
      [ mk ~pins:spi_pins
          (Printf.sprintf "spi_ctrl_m%d" mode)
          (Printf.sprintf "SPI controller mode %d, 1 MHz SCK" mode)
          (Protocols.spi_controller_mode ~cpol ~cpha ~cs ~sck ~mosi ~miso ~hp:20)
      ; mk ~pins:spi_pins
          (Printf.sprintf "spi_target_m%d" mode)
          (Printf.sprintf "SPI target mode %d, tested at 1 MHz SCK" mode)
          (Protocols.spi_target ~cpol ~cpha ~cs ~sck ~mosi ~miso ())
      ])
  in
  let i2c =
    List.concat_map [ "100k", 100; "400k", 25 ] ~f:(fun (rate, q) ->
      [ mk ~pins:i2c_pins ("i2c_write_" ^ rate) ("I2C controller write at " ^ rate ^ "Hz")
          (Protocols.i2c_controller_write ~scl:0 ~sda:1 ~q)
      ; mk ~pins:i2c_pins ("i2c_read_" ^ rate) ("I2C controller read at " ^ rate ^ "Hz")
          (Protocols.i2c_controller_read ~scl:0 ~sda:1 ~q)
      ])
  in
  [ mk ~pins:"TX 0" "uart_tx_115200" "UART transmitter, 115200 baud 8N1" (Protocols.uart_tx ~pin:0 ~n:347 ())
  ; mk ~pins:"RX 1" "uart_rx_115200" "UART receiver, 115200 baud 8N1" (Protocols.uart_rx ~pin:1 ~n:347)
  ]
  @ spi
  @ i2c
  @ [ mk ~pins:i2c_pins "i2c_target" "I2C target, 100 and 400 kHz; address set by the host" (Protocols.i2c_target ~scl:0 ~sda:1 ())
    ; mk ~pins:"CAN 0" "can_tx_500k" "CAN 2.0A transmitter, 500 kbit/s, bit lane 0" (Protocols.can_tx ~lane:0 ~pin:0 ~n:80 ())
    ; mk ~pins:"CAN 0" ~rx_lanes:[ 1 ] "can_rx_500k" "CAN 2.0A receiver with ACK, 500 kbit/s, bit lane 1" (Protocols.can_rx ~pin:0 ~n:80)
    ; mk ~pins:"CAN 0, UART TX 1" ~rx_lanes:[ 1 ] "can_uart" "CAN to UART bridge: 2 Mbit/s CAN, 16 cycles per UART bit"
        (Protocols.can_uart_bridge ~can_pin:0 ~uart_pin:1 ~n:20 ~baud:16)
    ; mk ~pins:"D- 0, D+ 1" "usb_ls_tx" "USB low speed packet transmitter, bit lane 0"
        (Protocols.usb_ls_tx ~dm:0 ~dp:1 ~bit:eop_bit ())
    ; mk ~pins:"D- 0, D+ 1" ~rx_lanes:[ 0 ] "usb_ls_rx" "USB low speed packet receiver, bit lane 0" (Protocols.usb_ls_rx ~dm:0 ~dp:1 ())
    ; mk ~pins:"TCK 0, TMS 1, TDI 2, TDO 3" "jtag_host" "JTAG host, 2.5 MHz TCK" (Protocols.jtag_host ~tck:0 ~tms:1 ~tdi:2 ~tdo:3 ~hp:8)
    ; mk ~pins:"SWCLK 0, SWDIO 1" "swd_host" "SWD host, 2.5 MHz SWCLK" (Protocols.swd_host ~clk:0 ~dio:1 ~hp:8)
    ]
;;

(* Two contexts, 20 MHz each (ENGINE.md, Two contexts). The I2C checker takes the Fast-mode limits of UM10204 Rev. 7.0 table 11 in turns of 50 ns: tLOW 1.3 us,
   tHIGH, tHD;STA, tSU;STA and tSU;STO 0.6 us; tVD;DAT and tVD;ACK 0.9 us beside our own controller. *)
let pairs () =
  let check ?valid () = Pair.side ~role:Layout.Role.check ~gap:2 (Checkers.i2c ?valid ~scl:0 ~sda:1 ~tlow:26 ~thigh:12 ~tmax:2000 ()) in
  let device address kind = Pair.side ~gap:2 ~address ~host:(Devices.i2c_memory_host ~lanes:0 ()) (Devices.i2c_memory ~lanes:0 ~scl:0 ~sda:1 kind) in
  let mk ~pins name note a b =
    match Pair.join a b with
    | Ok p -> { name; note; spec = p.spec; host = p.host; pins; rx_lanes = p.rx_lanes; pair = Some p }
    | Error e -> raise_s [%message "image" name (e : string list)]
  in
  [ mk ~pins:"SCL 0, SDA 1" "i2c_ctrl_check" "A: I2C controller write at 385 kHz; B: checks tLOW, tHIGH and the target's tVD;ACK"
      (Pair.side ~gap:2 (Protocols.i2c_controller_write ~scl:0 ~sda:1 ~q:13)) (check ~valid:18 ())
  ; mk ~pins:"CS 0, SCK 1, MOSI 2, MISO 3" "spi_ctrl_check" "A: SPI controller mode 0, 1 MHz; B: checks each half period of SCK, 500 ns, and that MOSI and MISO are stable while SCK is high"
      (Pair.side ~gap:2 (Protocols.spi_controller_mode ~cpol:0 ~cpha:0 ~cs:0 ~sck:1 ~mosi:2 ~miso:3 ~hp:10))
      (Pair.side ~role:Layout.Role.check ~gap:2 (Checkers.spi ~cs:0 ~sck:1 ~mosi:2 ~miso:3 ~half:10 ~tmax:2000 ()))
  ; mk ~pins:"SCL 0, SDA 1" "i2c_eeprom_check" "A: I2C EEPROM from the data table; B: checks the outside controller's tLOW and tHIGH" (device 0x50 `Eeprom) (check ())
  ; mk ~pins:"SCL 0, SDA 1" "i2c_sensor_check" "A: I2C sensor from the data table; B: checks the outside controller's tLOW and tHIGH" (device 0x48 `Registers) (check ())
  ]
;;

(** The images for one context; [every] has those for two as well. *)
let all () =
  let open Spec in
  let modbus_n = 2083 in
  [ mk ~pins:"TX 0" "uart_tx" "UART transmitter on pin 0, 16 cycles per bit (the bridge test)" (Protocols.uart_tx ~pin:0 ~n:16 ())
  ; mk ~pins:"in 3" "timeout" "location 0 waits for a pin 3 change in clock 50..60: TIMEOUT at 61 (the bridge test)"
      { name = "timeout"; locs = [ loc "a" [ edge ~goto:"b" (always |> window 50 60 |> changes 3) nop ]; loc "b" [] ] }
  ; mk ~pins:"in 1, 3" "keep" "pins 1 and 3 fall together; edge 0 takes pin 3 back to location 0, edge 1 \"falls 1\" goes to location 1: only with keep_chg"
      { name = "keep"
      ; locs = [ loc "l" [ edge ~goto:"l" (always |> changes 3) nop; edge ~goto:"hit" (always |> falls 1) nop ]; loc "hit" ~accepting:true [] ]
      }
  ; mk ~pins:"A 0, B 1, Z 2" "quadrature" "quadrature decoder v2, A/B/Z on pins 0/1/2, 1 us minimum step; the position counts on chip from cnt_b = 128"
      ~host:Protocols.quad_v2_host (Protocols.quad_monitor_v2 ~qa:0 ~qb:1 ~qz:2 ~tmin:u)
  ; mk ~pins:"RX 0" "modbus_rx" "Modbus RTU line monitor v2, 19200 baud on pin 0: CRC-16 on chip, whole good frames only"
      ~host:Protocols.modbus_v2_host
      (Protocols.modbus_monitor_v2 ~rxd:0 ~n:modbus_n ~t15:(33 * modbus_n / 2 / 8) ~t35:(77 * modbus_n / 2 / 8))
  ; mk ~pins:"CS 0, SCK 1, IO0-3 4-7" "qspi_read" "QSPI 1-4-4 read controller v2: CS 0, SCK 1, IO0..IO3 on pins 4..7, SCK 1.67 MHz"
      ~host:(Protocols.qspi_v2_host ~io0:4) (Protocols.qspi_read_v2 ~mode:`IO144 ~cs:0 ~sck:1 ~io0:4 ~hp:12)
  ; mk ~pins:"SCL 0, SDA 1" "smbus" "SMBus monitor v2, SCL 0, SDA 1: PEC on chip, whole checked transactions only"
      ~host:Protocols.smbus_v2_host (Protocols.smbus_monitor_v2 ~scl:0 ~sda:1 ~u)
  ; mk ~pins:"DATA 0" "dht22" "DHT22 / AM2302 host v2, data on pin 0 (open drain): checksum on chip; push any TX byte for a reading"
      ~host:Protocols.dht22_v2_host (Protocols.dht22_host_v2 ~d:0 ~u ~tstart:(1100 * u))
  ; mk ~pins:"LCLK 0, LFRAME 1, LAD0-3 4-7" "lpc_monitor" "LPC I/O-cycle monitor v2: LCLK 0, LFRAME# 1, LAD0..3 on pins 4..7; LCLK up to 1.7 MHz"
      ~host:(Protocols.lpc_monitor_v2_host ~lad0:4) (Protocols.lpc_monitor_v2 ~lclk:0 ~lframe:1 ~lad0:4 ~waits:640)
  ; mk ~pins:"A 0, B 1" "a429_monitor" "ARINC 429 monitor v2, 100 kb/s on pins 0 (A) / 1 (B): good words only" ~host:Protocols.commit_host
      (Protocols.a429_monitor_v2 ~a:0 ~b:1 ~h:200 ~tol:8)
  ; mk ~pins:"CEC 0" "cec_monitor" "HDMI-CEC monitor v2 on pin 0: whole frames only" ~host:Protocols.commit_host (Protocols.cec_monitor_v2 ~d:0 ~u)
  ; mk ~pins:"TD+ 0, TD- 1" "eth10_tx" "10BASE-T transmitter, TD+ 0, TD- 1: lane 0 in packet mode, frames up to 1518 bytes (host/spex_eth.py)"
      (Protocols.eth10_tx ~tdp:0 ~tdn:1 ())
  ; mk ~pins:"RD 2" "eth10_rx" "10BASE-T receiver, RD 2: lane 0 in packet mode (host/spex_eth.py)" (Protocols.eth10_rx ~rd:2 ())
  ; mk ~pins:"RD 2" ~rx_lanes:[ 0; 1 ] ~host:Protocols.eth10_rx_v2_host "eth10_rx_v2"
      "10BASE-T receiver, RD 2: the chip finds the SFD and checks the FCS, two frames in a row (version 2; host/spex_eth.py)"
      (Protocols.eth10_rx_v2 ~rd:2 ())
  ; mk ~pins:"CS 0, SCK 1, MOSI 2, MISO 3" ~rx_lanes:[ 1 ] "spi_lane"
      "SPI controller, clock from lane 0, both lanes in packet mode, up to 10 MHz (version 2; host/spex_spi.py)"
      (Protocols.spi_lane ~cs:0 ~sck:1 ~mosi:2 ())
  ; mk ~pins:"SCL 0, SDA 1" ~host:(Devices.i2c_memory_host ()) "i2c_eeprom" "I2C EEPROM, 24C02 class, from the data table; address set by the host (version 3)"
      (Devices.i2c_memory ~scl:0 ~sda:1 `Eeprom)
  ; mk ~pins:"SCL 0, SDA 1" ~host:(Devices.i2c_memory_host ()) "i2c_sensor" "I2C sensor with 16-bit registers from the data table; address set by the host (version 3)"
      (Devices.i2c_memory ~scl:0 ~sda:1 `Registers)
  ; mk ~pins:"CS 0, SCK 1, MOSI 2, MISO 3" ~host:(Devices.spi_flash_host ()) "spi_flash"
      "SPI flash from the data table: read (2 MHz SCK), fast read (4 MHz), ID, status; no packet lane beside it (version 3)"
      (Devices.spi_flash ~cs:0 ~sck:1 ~mosi:2 ~miso:3 ())
  ; mk ~pins:"DQ 0" ~host:(Devices.onewire_sensor_host ()) "onewire_sensor" "1-Wire temperature sensor, DS18B20 class, scratchpad in the data table (version 3)"
      (Devices.onewire_sensor ~pin:0 ~u ())
  ; mk ~pins:"TX 0, RX 1" "margin_uart" "margin finder: one UART byte at 115200 baud, passes if the device answers; bit time swept (host/spex_margin.py)"
      (Probes.uart ~tx:0 ~rx:1 ~n:347 ~reply:(200 * u))
  ; mk ~pins:"SCL 0, SDA 1" "margin_i2c" "margin finder: one I2C address byte, passes on ACK; SCL low time swept (host/spex_margin.py)"
      (Probes.i2c ~scl:0 ~sda:1 ~low:60 ~high:40)
  ; mk ~pins:"DQ 0" "margin_onewire" "margin finder: one 1-Wire reset, passes on a presence pulse; low time swept (host/spex_margin.py)" (Probes.onewire ~pin:0 ~u)
  ; mk ~pins:"watches 0-7" "capture" "watches all 8 pins and logs every change (host/capture.py, bin/learn.exe)" (Learn.capture_spec ())
  ]
  @ main_protocols ()
;;

let every () = all () @ pairs ()
let find name = List.find (every ()) ~f:(fun i -> String.equal i.name name)
let bytes (i : t) =
  match i.pair with
  | Some p -> Loader.to_bytes (Pair.image p)
  | None -> Loader.to_bytes (Loader.of_spec ~rx_lanes:i.rx_lanes ~host:i.host i.spec)

(** The host settings an image needs beyond the reset values, as text. *)
let host_settings (i : t) =
  let two = match i.pair with None -> [] | Some p -> [ Printf.sprintf "two contexts, role of B %d, own 0x%02x, owners 0x%02x, B from %d" p.role_b p.own p.owners p.start_b ] in
  let h = i.host and d = Spec.Host.default in
  two
  @ List.filter_opt
    [ Option.some_if h.rx_commit "rx_commit"
    ; Option.some_if h.cnt_updown "cnt_updown"
    ; Option.some_if (h.cnt_a <> d.cnt_a) (Printf.sprintf "cnt_a %d" h.cnt_a)
    ; Option.some_if (h.cnt_b <> d.cnt_b) (Printf.sprintf "cnt_b %d" h.cnt_b)
    ; Option.some_if (h.crc_mode <> 0) (Printf.sprintf "crc_mode %d" h.crc_mode)
    ; Option.map h.rx_group ~f:(fun (w, b) -> Printf.sprintf "rx_group %d pins from %d" w b)
    ; Option.some_if h.keep_chg "keep_chg"
    ; Option.some_if h.tbl (Printf.sprintf "table, at most %d packet lanes" h.pkt_lanes)
    ; Option.some_if h.match8 (Printf.sprintf "match8 a 0x%02x b 0x%02x mask 0x%02x" h.match_a h.match_b h.match_mask)
    ]
;;
