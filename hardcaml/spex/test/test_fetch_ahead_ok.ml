(* Which specs may use fetch-ahead (src/fetch_ahead.ml). Each case runs a spec with fetch-ahead
   on against its protocol's device from the other test files (a software UART, an I2C target,
   an SPI target, the IEEE 1149.1 TAP, the ADIv5 target, the CAN node), RTL and model in
   lockstep. The list in src/fetch_ahead.ml must hold exactly the specs that pass here.
   Planted bugs: mutation/mutate.py "fetch-ahead list: ..." and host/test_host.py. *)
open! Base
open! Stdio
open Spex
module H = Harness

(* [f ()] with fetch-ahead on in every harness it creates; its result and the specs it loaded *)
let with_ahead f =
  let specs = ref [] in
  H.on_create := (fun t -> H.set t.i.host.fetch_ahead 1);
  H.on_load := (fun s -> specs := s :: !specs);
  let r = Exn.protect ~f ~finally:(fun () -> H.on_create := ignore; H.on_load := ignore) in
  let specs = List.dedup_and_sort !specs ~compare:(fun a b -> Int.compare (Spec.records_crc32 a) (Spec.records_crc32 b)) in
  r, specs
;;

let bytes = [ 0x48; 0x00; 0xFF; 0x55; 0xA3 ]

let uart_tx n =
  let (got, intervals), _ = Test_uart.run_tx ~n bytes in
  List.equal Int.equal (List.map got ~f:fst) bytes
  && List.for_all got ~f:snd
  && List.for_all intervals ~f:(fun d -> d % n = 0)
;;

(* good frames back to back in Drive role; then, in Check role, a low stop bit and a glitch in a
   start bit between two good bytes *)
let uart_rx n =
  let run role segments =
    let t = H.create () in
    H.load t (Protocols.uart_rx ~pin:0 ~n);
    H.start t ~role ();
    H.cycles t 10;
    Test_uart.drive_line t segments;
    H.cycles t (12 * n * 10);
    let rx = H.drain_rx t in
    rx, List.map (H.drain_vlog t) ~f:(fun v -> H.kind_name v.kind)
  in
  let frame = Test_uart.frame ~n in
  let good, v0 = run Layout.Role.drive ([ 1, 5 ] @ List.concat_map bytes ~f:frame) in
  let mixed, v1 =
    run Layout.Role.check
      ([ 1, 20 ] @ frame 0x31 @ [ 1, 40 ] @ frame ~stop:0 0x32 @ [ 1, 3 * n ] @ [ 0, 2; 1, 3 ] @ [ 1, 3 * n ] @ frame 0x33)
  in
  List.equal Int.equal good bytes && List.is_empty v0
  && List.equal Int.equal mixed [ 0x31; 0x33 ]
  && List.equal String.equal v1 [ "TIMEOUT"; "UNEXPECTED" ]
;;

let scl, sda = 0, 1

let i2c_write q =
  let run ~addr ~stretch data =
    let t = H.create () in
    let spec = Protocols.i2c_controller_write ~scl ~sda ~q in
    H.load t spec;
    H.set t.i.host.open_drain 0b11;
    H.set t.i.host.recover_loc (Spec.index_of spec "nack");
    let device, log, _ = Test_spi_i2c.i2c_target ~addr:0x50 ~stretch in
    t.device <- device;
    H.start t ();
    H.push_tx t ((addr lsl 1) :: data);
    H.cycles t ((200 * q) + (4 * stretch));
    String.concat ~sep:" " (log ()), List.map (H.drain_vlog t) ~f:(fun v -> H.kind_name v.kind)
  in
  let is (log, v) want wantv = String.equal log want && List.equal String.equal v wantv in
  is (run ~addr:0x50 ~stretch:0 [ 0x00; 0x12; 0xA5 ]) "START A:a0+ 00+ 12+ a5+ STOP" []
  && is (run ~addr:0x50 ~stretch:300 [ 0xBE; 0xEF ]) "START A:a0+ be+ ef+ STOP" []
  && is (run ~addr:0x51 ~stretch:0 []) "START A:a2- STOP" [ "TIMEOUT" ]
;;

let i2c_read q =
  let t = H.create () in
  let spec = Protocols.i2c_controller_read ~scl ~sda ~q in
  H.load t spec;
  H.set t.i.host.open_drain 0b11;
  H.set t.i.host.recover_loc (Spec.index_of spec "nack");
  let data = [ 0xC3; 0x5A; 0x81 ] in
  let device, log = Test_i2c_read.read_target ~addr:0x50 data in
  t.device <- device;
  H.start t ();
  H.push_tx t [ 0xA1; 0; 0; 0 ];
  H.cycles t (250 * q);
  String.equal (String.concat ~sep:" " (log ())) "START A:a1+ c3+ 5a+ 81- STOP"
  && List.equal Int.equal (H.drain_rx t) data
  && List.is_empty (H.drain_vlog t)
;;

let spi hp =
  let open Test_spi_i2c in
  let t = H.create () in
  H.load t (Protocols.spi_controller ~cs ~sck ~mosi ~miso ~hp);
  let miso_bytes = [ 0xC3; 0x5A; 0x01; 0x80; 0x7E ] in
  let device, got, _ = spi_target miso_bytes in
  t.device <- device;
  H.start t ();
  H.push_tx t bytes;
  H.cycles t (120 * hp);
  List.equal Int.equal (got ()) bytes && List.equal Int.equal (H.drain_rx t) miso_bytes && List.is_empty (H.drain_vlog t)
;;

let jtag hp =
  let open Test_jtag in
  let t, _ = host ~hp ~ahead:true () in
  H.push_frame t [ idcode_instr lsl 4; 0xFF; 0xFF; 0xFF; 0xFF ];
  H.push_frame t [ bypass_instr lsl 4; 0xA5; 0x3C ];
  H.cycles t (500 * hp);
  List.equal Int.equal (H.drain_rx t)
    (expected ~ir_byte:(idcode_instr lsl 4) ~dr:[ 0xFF; 0xFF; 0xFF; 0xFF ] @ expected ~ir_byte:(bypass_instr lsl 4) ~dr:[ 0xA5; 0x3C ])
  && List.is_empty (H.drain_vlog t)
;;

let crc s = Printf.sprintf "0x%08x" (Spec.records_crc32 s)

let%expect_test "the fetch-ahead list is exactly what passes with it on" =
  (* SWD and CAN print what their device saw: the text with fetch-ahead on must equal the text
     without it, at a half period that works without it; the clock period line is dropped *)
  let seen f =
    ignore [%expect.output];
    f ();
    String.split_lines [%expect.output] |> List.filter ~f:(fun l -> not (String.is_substring l ~substring:"SWCLK period") && not (String.is_prefix l ~prefix:"---"))
  in
  let frame : Can_node.frame = { id = 0x123; data = [ 0xDE; 0xAD; 0xBE ] } in
  let ones : Can_node.frame = { id = 0x7FF; data = [ 0xFF; 0xFF; 0xFF ] } in
  let case run =
    let reference = seen (fun () -> run ~ahead:false) in
    fun f -> List.equal String.equal (seen f) reference
  in
  let swd_ok = case (fun ~ahead -> Test_fetch_ahead.swd ~hp:8 ~ahead) in
  let tx_ok = case (fun ~ahead -> Test_can.chip_tx ~ahead frame) in
  let rx_ok = case (fun ~ahead -> Test_can.chip_rx ~ahead [ frame; ones ]) in
  let swd hp = swd_ok (fun () -> Test_fetch_ahead.swd ~hp ~ahead:true)
  and can_tx _ = tx_ok (fun () -> Test_can.chip_tx ~ahead:true frame)
  and can_rx _ = rx_ok (fun () -> Test_can.chip_rx ~ahead:true [ frame; ones ]) in
  let passed = ref [] in
  let lines =
    List.concat_map
      [ "UART TX, cycles per bit", uart_tx, [ 5; 6; 16 ]
      ; "UART RX, cycles per bit", uart_rx, [ 7; 8; 16 ]
      ; "I2C write, quarter bit", i2c_write, [ 4; 5; 25 ]
      ; "I2C read, quarter bit", i2c_read, [ 4; 5; 25 ]
      ; "SPI controller, half period", spi, [ 5; 6; 8 ]
      ; "JTAG host, half period", jtag, [ 2; 3; 4; 8 ]
      ; "SWD host, half period", swd, [ 2; 3; 4; 8 ]
      ; "CAN TX, cycles per bit", can_tx, [ 20 ]
      ; "CAN RX, cycles per bit", can_rx, [ 20 ]
      ]
      ~f:(fun (name, f, ns) ->
        List.map ns ~f:(fun n ->
          let ok, specs = with_ahead (fun () -> try f n with _ -> false) in
          let s = List.hd_exn specs in
          if List.length specs <> 1 then failwith "a case must load one spec";
          if ok then passed := Spec.records_crc32 s :: !passed;
          Printf.sprintf "%-28s %3d: %s %s" name n (crc s) (if ok then "passes" else "FAILS")))
  in
  ignore [%expect.output];
  List.iter lines ~f:print_endline;
  let set l = List.dedup_and_sort l ~compare:Int.compare in
  let passed = set !passed and listed = set (List.map Fetch_ahead.tested ~f:fst) in
  let diff a b = List.filter a ~f:(fun x -> not (List.mem b x ~equal:Int.equal)) |> List.map ~f:(Printf.sprintf "%08x") |> String.concat ~sep:" " in
  printf "passes but not listed: [%s]\nlisted but does not pass: [%s]\n" (diff passed listed) (diff listed passed);
  [%expect {|
    UART TX, cycles per bit        5: 0x24a9626c FAILS
    UART TX, cycles per bit        6: 0xf74c2333 passes
    UART TX, cycles per bit       16: 0xa268b271 passes
    UART RX, cycles per bit        7: 0x5b1c2d54 FAILS
    UART RX, cycles per bit        8: 0xfd28f118 passes
    UART RX, cycles per bit       16: 0xb22fcd2b passes
    I2C write, quarter bit         4: 0x7f79ab89 FAILS
    I2C write, quarter bit         5: 0xe6da1843 passes
    I2C write, quarter bit        25: 0x862fd26b passes
    I2C read, quarter bit          4: 0x997e4de5 FAILS
    I2C read, quarter bit          5: 0xf7db5cfe passes
    I2C read, quarter bit         25: 0x4aff99ce passes
    SPI controller, half period    5: 0x4c9f9a04 FAILS
    SPI controller, half period    6: 0x01c5118c passes
    SPI controller, half period    8: 0x9b70069c passes
    JTAG host, half period         2: 0xf2de7480 FAILS
    JTAG host, half period         3: 0x398782d6 passes
    JTAG host, half period         4: 0xc99fd2db passes
    JTAG host, half period         8: 0xbf1c9e6d passes
    SWD host, half period          2: 0xf6bfa890 FAILS
    SWD host, half period          3: 0x137ec639 passes
    SWD host, half period          4: 0xf9111e61 passes
    SWD host, half period          8: 0x1139f46e passes
    CAN TX, cycles per bit        20: 0xfbd08637 passes
    CAN RX, cycles per bit        20: 0xa4975aa5 passes
    passes but not listed: []
    listed but does not pass: []
    |}]
;;

let host_on = { Spec.Host.default with fetch_ahead = true }

(* specs that rely on the 5-cycle entry: what fetch-ahead does to them, and that the compiler
   refuses it. LPC and PPM run against the devices of their own test files. *)
let%expect_test "LPC, 10BASE-T and PPM with fetch-ahead: wrong on the wire, and refused" =
  let open Protocols in
  let same f =
    ignore [%expect.output];
    f ();
    let off = [%expect.output] in
    ignore (with_ahead f);
    let on = [%expect.output] in
    if String.equal on off then "no change" else "WRONG:\n" ^ on
  in
  let lpc = same (fun () -> try Test_lpc.drive_run [ `W (0x0080, 0x5A); `R 0x0080; `R 0x0013 ] with e -> print_endline (Exn.to_string e)) in
  let eth =
    same (fun () ->
      let open Test_eth10 in
      let f = Eth_8023.arp_request ~sha:mac_a ~spa:ip_a ~tpa:ip_b in
      let c = chip () in
      send c (Eth_8023.preamble @ f);
      report ~sent:f c)
  in
  let ppm = same (fun () -> Test_ppm.run_tx (Test_ppm.tx ())) in
  printf "with fetch-ahead on:\nLPC host %s\n10BASE-T transmitter %s\nPPM transmitter %s\n" lpc eth ppm;
  List.iter
    [ lpc_host ~lclk:0 ~lframe:1 ~lad0:4 ~hp:32 ~waits:8
    ; eth10_tx ~tdp:0 ~tdn:1 ()
    ; Test_ppm.tx ()
    ; jtag_host ~tck:0 ~tms:1 ~tdi:2 ~tdo:3 ~hp:2
    ; uart_rx ~pin:0 ~n:8
    ; uart_rx ~pin:0 ~n:9
    ]
    ~f:(fun s ->
      (match Spec.compile ~warn:ignore ~host:host_on s with
       | (_ : _ array) -> printf "%s: accepted\n" s.name
       | exception _ -> List.iter (fst (Spec.check_rules ~host:host_on s)) ~f:print_endline);
      (* off: always allowed *)
      ignore (Spec.compile ~warn:ignore ~host:Spec.Host.default s : _ array));
  [%expect {|
    with fetch-ahead on:
    LPC host WRONG:
    target: I/O write 0080 <- 5a; I/O read 0080 -> 5a; I/O read 0013 -> f7
      host read d2 77; cycles with two drivers on LAD: 0

    10BASE-T transmitter WRONG:
      frame: 0 bits before the SFD's 11, 0 bytes + 0 bits, FCS BAD, matches sent false, positive 75 ns before, TP_IDL 0 ns (>= 250: SHORT), tail BAD
        runt

    PPM transmitter WRONG:
    frame at 31985: 998.500 1983.125 1494.500 1246.500 1002.375 1772.500 1385.000 1191.250
    frame at 154969: 1190.750 1385.000 1772.500 1002.375 1246.500 1494.500 1983.125 999.000
    oracle: channel of 998.5 us (1.0..2.0 ms)
    oracle: channel of 999.0 us (1.0..2.0 ms)
    frame 0: channels differ from the bytes pushed
    frame 1: channels differ from the bytes pushed
    violations: none

    lpc_host: fetch_ahead on, but this spec (records CRC 96bfae20) was not tested with it: its timing may rely on the 5-cycle entry. Leave it off, or add a case to test/test_fetch_ahead_ok.ml
    eth10_tx: fetch_ahead on, but this spec (records CRC 5e1b0a5c) was not tested with it: its timing may rely on the 5-cycle entry. Leave it off, or add a case to test/test_fetch_ahead_ok.ml
    ppm_tx: fetch_ahead on, but this spec (records CRC 8ca22826) was not tested with it: its timing may rely on the 5-cycle entry. Leave it off, or add a case to test/test_fetch_ahead_ok.ml
    jtag_host: fetch_ahead on, but this spec (records CRC f2de7480) was not tested with it: its timing may rely on the 5-cycle entry. Leave it off, or add a case to test/test_fetch_ahead_ok.ml
    uart_rx: accepted
    uart_rx: fetch_ahead on, but this spec (records CRC 69fe6728) was not tested with it: its timing may rely on the 5-cycle entry. Leave it off, or add a case to test/test_fetch_ahead_ok.ml
    |}]
;;

let%expect_test "loader: fetch-ahead only for the loaded, tested image, and off after a load" =
  let module S = Spi_host in
  let t = S.create () in
  let tr = S.frame t in
  let show = function Ok () -> "Ok" | Error e -> "Error: " ^ e in
  let config2 () = Loader.read_config2 tr in
  let good = Loader.of_spec (Protocols.uart_rx ~pin:0 ~n:8) in
  let lpc = Loader.of_spec (Protocols.lpc_host ~lclk:0 ~lframe:1 ~lad0:4 ~hp:32 ~waits:8) in
  printf "tested flag: UART RX %b, LPC host %b\n" (Loader.fetch_ahead_tested good) (Loader.fetch_ahead_tested lpc);
  let step name r = printf "%-44s %s; CONFIG2 %d\n" name (show r) (config2 ()) in
  Loader.write_config2 tr 1;
  step "on, nothing loaded:" (Loader.set_fetch_ahead tr good true);
  step "load UART RX:" (Loader.load tr good);
  step "on, with another image's file:" (Loader.set_fetch_ahead tr lpc true);
  step "on:" (Loader.set_fetch_ahead tr good true);
  step "load LPC host:" (Loader.load tr lpc);
  step "on:" (Loader.set_fetch_ahead tr lpc true);
  step "on, untested allowed:" (Loader.set_fetch_ahead ~untested:true tr lpc true);
  step "off:" (Loader.set_fetch_ahead tr lpc false);
  [%expect {|
    tested flag: UART RX true, LPC host false
    on, nothing loaded:                          Error: fetch-ahead: this image is not the one loaded; CONFIG2 1
    load UART RX:                                Ok; CONFIG2 1
    on, with another image's file:               Error: fetch-ahead: this image is not the one loaded; CONFIG2 1
    on:                                          Ok; CONFIG2 3
    load LPC host:                               Ok; CONFIG2 1
    on:                                          Error: fetch-ahead: this image was not tested with it; CONFIG2 1
    on, untested allowed:                        Ok; CONFIG2 3
    off:                                         Ok; CONFIG2 1
    |}]
;;
