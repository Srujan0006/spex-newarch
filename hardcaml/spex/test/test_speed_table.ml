(* The speed table (docs/ENGINE.md, Entry time): the fastest setting at which each controller still works. Every
   case runs a spec against its protocol's device from the other test files (a software UART, an I2C target, an SPI
   target, the IEEE 1149.1 TAP, the ADIv5 target), RTL and model in lockstep. The two settings
   below the limit must fail and the two above it must pass (3 to 16 were tried once, 2026-12-25: no gaps).
   Planted bugs: mutation/mutate.py "entry one beat early" and the FETCH mutants. *)
open! Base
open! Stdio
open Spex
module H = Harness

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
  let t, _ = host ~hp () in
  H.push_frame t [ idcode_instr lsl 4; 0xFF; 0xFF; 0xFF; 0xFF ];
  H.push_frame t [ bypass_instr lsl 4; 0xA5; 0x3C ];
  H.cycles t (500 * hp);
  List.equal Int.equal (H.drain_rx t)
    (expected ~ir_byte:(idcode_instr lsl 4) ~dr:[ 0xFF; 0xFF; 0xFF; 0xFF ] @ expected ~ir_byte:(bypass_instr lsl 4) ~dr:[ 0xA5; 0x3C ])
  && List.is_empty (H.drain_vlog t)
;;

let swd hp =
  let t, d = Test_swd.host ~hp () in
  let open Test_swd in
  run t d connect;
  run t d (read_cmd ~ap:0 ~a:0x0);
  run t d (write_cmd ~ap:0 ~a:0x4 0x1234_5678 @ read_cmd ~ap:0 ~a:0x4);
  d.waits <- 1;
  run t d (write_cmd ~ap:0 ~a:0x4 0x5000_0000);
  H.start t ();
  run t d (write_cmd ~ap:0 ~a:0x4 0x5000_0000 @ read_cmd ~ap:0 ~a:0x4);
  d.ack_override <- Some [ 0; 0; 0 ];
  run t d (read_cmd ~ap:0 ~a:0x0)
;;


let%expect_test "speed table: the fastest passing setting of each controller" =
  (* SWD prints what its target saw: the text must equal the text at half period 16 *)
  let seen f =
    ignore [%expect.output];
    f ();
    [%expect.output]
  in
  let reference = seen (fun () -> swd 16) in
  let swd_ok hp = String.equal (seen (fun () -> swd hp)) reference in
  let lines =
    List.map
      [ "UART TX, cycles per bit", uart_tx, 2, 1
      ; "UART RX, cycles per bit", uart_rx, 6, 1
      ; "I2C write, quarter bit", i2c_write, 2, 4
      ; "I2C read, quarter bit", i2c_read, 2, 4
      ; "SPI controller, half period", spi, 2, 2
      ; "JTAG host, half period", jtag, 2, 2
      ; "SWD host, half period", swd_ok, 2, 2
      ]
      ~f:(fun (name, f, from, per_bit) ->
        let ok = List.map (List.range from (from + 5)) ~f:(fun n -> n, try f n with _ -> false) in
        let first = List.find_map_exn ok ~f:(fun (n, p) -> Option.some_if p n) in
        (* a limit counts only if the setting below it was tried (2026-12-27: UART RX read 10, where the scan began; it is 8) *)
        if first = from then failwith (name ^ ": the scan begins at the limit");
        let all = List.for_all ok ~f:(fun (n, p) -> Bool.equal p (n >= first)) in
        Printf.sprintf "%-28s %2d (%.2f Mbit/s at 40 MHz); %d fails, all from %d to %d pass: %b" name first
          (40. /. Float.of_int (first * per_bit)) (first - 1) first (from + 4) all)
  in
  ignore [%expect.output];
  List.iter lines ~f:print_endline;
  [%expect {|
    UART TX, cycles per bit       4 (10.00 Mbit/s at 40 MHz); 3 fails, all from 4 to 6 pass: true
    UART RX, cycles per bit       8 (5.00 Mbit/s at 40 MHz); 7 fails, all from 8 to 10 pass: true
    I2C write, quarter bit        4 (2.50 Mbit/s at 40 MHz); 3 fails, all from 4 to 6 pass: true
    I2C read, quarter bit         4 (2.50 Mbit/s at 40 MHz); 3 fails, all from 4 to 6 pass: true
    SPI controller, half period   4 (5.00 Mbit/s at 40 MHz); 3 fails, all from 4 to 6 pass: true
    JTAG host, half period        4 (5.00 Mbit/s at 40 MHz); 3 fails, all from 4 to 6 pass: true
    SWD host, half period         4 (5.00 Mbit/s at 40 MHz); 3 fails, all from 4 to 6 pass: true
    |}]
;;

(* Cycles from the edge's cycle to the next location's first EVAL cycle, after [d] cycles in the location. *)
let latency d =
  let open Spec in
  let spec =
    { name = "lat"
    ; locs =
        [ loc "a" ~entry:(nop |> reset 0) [ edge ~goto:"b" (always |> at d) nop ]
        ; loc "b" ~entry:(nop |> set 3 true) []
        ]
    }
  in
  let t = H.create () in
  H.load t spec;
  H.start t ();
  let fired = ref (-1)
  and eval = ref (-1) in
  for _ = 1 to 60 do
    let was = t.model.cur_loc in
    H.cycle t;
    if t.model.cur_loc = 1 && was = 0 then fired := t.cycle;
    if t.model.cur_loc = 1 && !eval < 0 && (match t.model.phase with Eval -> true | _ -> false) then eval := t.cycle
  done;
  !eval - !fired + 1
;;

let%expect_test "every entry takes the same time, and CONFIG2 bit 1 (fetch-ahead until version 3) reads 0" =
  printf "edge to first EVAL, by dwell 0 to 8: %s\n"
    (String.concat ~sep:" " (List.map (List.range 0 9) ~f:(fun d -> Int.to_string (latency d))));
  let module S = Spi_host in
  let t = S.create () in
  List.iter [ 0x02; 0xFF; 0x00 ] ~f:(fun v ->
    S.write t ~space:S.Space.csr ~addr:0x2D [ v ];
    printf "CONFIG2 written %02x, reads %02x\n" v (List.hd_exn (S.read t ~space:S.Space.csr ~addr:0x2D 1)));
  [%expect {|
    edge to first EVAL, by dwell 0 to 8: 4 4 4 4 4 4 4 4 4
    CONFIG2 written 02, reads 00
    CONFIG2 written ff, reads fd
    CONFIG2 written 00, reads 00
    |}]
;;
