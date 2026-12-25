(* Pin waveforms of the protocol tests, for decoding by sigrok (path-to-10 C1, 2026-12-14).

   usage: sigrok_dump.exe <dir>   writes <dir>/<scenario>.vcd for every scenario below

   Each scenario calls a protocol test's own run function (test/test_*.ml) unchanged; this
   program only records the 8 protocol pins as the bus saw them (the harness's pins_in, after
   the device models and pull-ups) every cycle, and writes them as a VCD. One cycle is
   25 ns (40 MHz), except in the tests that run on a scaled clock (DMX, NEC, RC-5, 1-Wire, Wiegand count
   fewer cycles per microsecond than 40): there a cycle is given the test's own length
   (DMX and 1-Wire 4 and 10 cycles per us; Wiegand 1 cycle per us; NEC T = 64 cycles = 562.5 us; RC-5 half bit =
   80 cycles = 889 us), so the decoders see the protocol's nominal timing. Those five check
   the waveform's shape and content at the test's time scale, not 40 MHz timing. test/sigrok/sigrok_check.py decodes each file with sigrok-cli's own
   protocol decoders, an implementation independent of SPEX, and compares the bytes.
   A scenario that creates several harnesses keeps the last one. The test functions print
   their usual reports; they go to stdout and are not checked here. *)
open! Base
open! Stdio
open Spex
open Spex_test
module H = Harness
module TI = Engine.Top.I

let pins_index =
  let names = TI.to_list TI.port_names in
  fst (List.findi_exn names ~f:(fun _ n -> String.equal n "pins_in"))
;;

let record f =
  let levels = ref [] in
  H.on_create
  := (fun t ->
       levels := [];
       t.on_cycle
       <- Some
            (fun ~inputs ~outputs:_ ->
              levels := Hardcaml.Bits.to_int (List.nth_exn inputs pins_index) :: !levels));
  f ();
  H.on_create := ignore;
  Array.of_list (List.rev !levels)
;;

(* flip: (pin, first cycle, cycles) to invert, for the control runs that must fail *)
let write_vcd ?flip ~ns path levels =
  let oc = Out_channel.create path in
  let id p = Char.of_int_exn (33 + p) in
  Out_channel.fprintf oc "$timescale 1 ns $end\n$scope module spex $end\n";
  for p = 0 to 7 do
    Out_channel.fprintf oc "$var wire 1 %c p%d $end\n" (id p) p
  done;
  Out_channel.fprintf oc "$upscope $end\n$enddefinitions $end\n";
  let level c =
    let v = levels.(c) in
    match flip with
    | Some (p, a, n) when c >= a && c < a + n -> v lxor (1 lsl p)
    | _ -> v
  in
  let prev = ref (-1) in
  Array.iteri levels ~f:(fun c _ ->
    let v = level c in
    if v <> !prev
    then (
      Out_channel.fprintf oc "#%d\n" (c * ns);
      for p = 0 to 7 do
        if !prev < 0 || (v lxor !prev) land (1 lsl p) <> 0
        then Out_channel.fprintf oc "%d%c\n" ((v lsr p) land 1) (id p)
      done;
      prev := v));
  (* 5 ms of the last levels: decoders that close a frame on a quiet line (Wiegand) see it end *)
  Out_channel.fprintf oc "#%d\n" ((Array.length levels * ns) + 5_000_000);
  Out_channel.close oc
;;

(* name, nanoseconds per cycle, the test's run *)
let scenarios : (string * int * (unit -> unit)) list =
  [ ("uart", 25, fun () -> ignore (Test_uart.run_tx ~n:16 [ 0x48; 0x69; 0x00; 0xFF; 0x55 ] : _ * int))
  ; ("uart_115200", 25, fun () -> ignore (Test_uart.run_tx ~n:347 [ 0x53; 0x50; 0x45; 0x58 ] : _ * int))
  ; ("i2c", 25, fun () -> Test_spi_i2c.run_i2c ~addr_on_bus:0x50 ~stretch:0 [ 0x00; 0x12; 0x34 ])
  ; ("i2c_stretch", 25, fun () -> Test_spi_i2c.run_i2c ~addr_on_bus:0x50 ~stretch:300 [ 0xBE; 0xEF ])
  ; ("can", 25, fun () -> Test_can.chip_tx { id = 0x123; data = [ 0xDE; 0xAD; 0xBE ] })
  ; ("midi", 25, fun () -> Test_midi.run_tx (Test_midi.tx ()))
  ; ( "nec"
    , 8789
    , fun () ->
        Test_nec.tx_run
          ~prescale:Layout.Prescale.div8
          ~u:Test_nec.u
          ~tc:Test_nec.tc
          ~cycles:(400 * Test_nec.tc)
          [ [ 0x04; 0xFB; 0x08; 0xF7 ] ] )
  ; ("dmx", 250, fun () -> Test_dmx.tx_run [ [ 0x00; 0x11; 0x22; 0x33 ], Test_dmx.us 400 ])
  ; ("i2s", 25, fun () -> Test_i2s.tx_run [ 0x1234, 0xABCD; 0x8000, 0x7FFF; 0x0001, 0xFFFE ])
  ; ( "wiegand"
    , 1000
    , fun () -> Test_wiegand.tx_run ~bits:26 [ Test_wiegand.h10301_bits ~facility:18 ~card:13398 ] )
  ; ("rc5", 11112, fun () -> Test_rc5.tx_run false)
  ; ( "ws2812"
    , 25
    , fun () -> Test_ws2812.drive_run ~leds:2 [ [ 0xFF; 0x00; 0x80; 0x01; 0x5A; 0xC3 ] ] )
  ; ("onewire", 100, fun () -> Test_onewire.run ~present:true)
  ; (* version 3: devices that answer from the data table, the host port idle *)
    ("table_eeprom", 25, fun () -> Test_table_devices.eeprom_run ())
  ; ("table_sensor", 25, fun () -> Test_table_devices.sensor_run ())
  ; ("table_flash", 25, fun () -> Test_table_devices.flash_run ())
  ; ("table_onewire", 100, fun () -> Test_table_devices.onewire_run ())
  ]
;;

let () =
  let dir = (Sys.get_argv ()).(1) in
  List.iter scenarios ~f:(fun (name, ns, f) ->
    let levels = record f in
    write_vcd ~ns (dir ^ "/" ^ name ^ ".vcd") levels;
    (* control: the first UART byte's bit 1 (cycles 16 + 32 .. 16 + 48 after its start
       bit) inverted; sigrok must then disagree with the expected bytes *)
    if String.equal name "uart"
    then (
      let start = ref 1 in
      while not (levels.(!start - 1) land 1 = 1 && levels.(!start) land 1 = 0) do
        Int.incr start
      done;
      write_vcd ~ns ~flip:(0, !start + 32, 16) (dir ^ "/uart_control.vcd") levels);
    eprintf "%s: %d cycles\n" name (Array.length levels))
;;
