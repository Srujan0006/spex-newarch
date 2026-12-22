(* The chip through its host SPI port only (GUIDE step 10): every test below talks to
   the engine through CS_n / SCK / MOSI / MISO, the way a board microcontroller would.
   Mutants for the port: mutation/mutate.py (host_spi.ml). *)

open! Base
open! Stdio
open Spex
module S = Spi_host

let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

let line t segments =
  let segs = ref segments in
  let left = ref 0 in
  let level = ref 1 in
  t.S.device
  <- (fun ~out:_ ~oe:_ ->
       (match !segs with
        | (l, d) :: rest when !left = 0 ->
          level := l;
          left := d;
          segs := rest
        | _ -> ());
       if !left > 0 then Int.decr left else level := 1;
       0xFE lor !level)
;;

let uart_tx_over_spi ~half ~n bytes =
  let t = S.create ~half () in
  let levels = ref [] in
  t.trace <- Some (fun pins -> levels := (pins land 1) :: !levels);
  S.load t (Protocols.uart_tx ~pin:0 ~n ());
  S.start t ();
  S.push_tx t bytes;
  (* wait for the TX FIFO to drain and the last stop bit *)
  let rec wait k =
    if k > 0 && (S.status t land 0x01 = 1 || S.read t ~space:S.Space.csr ~addr:6 1 |> List.hd_exn |> fun f -> f land 0x10 = 0)
    then wait (k - 1)
  in
  wait 1000;
  S.ticks t (12 * n);
  let decoded, _ = Test_uart.decode_uart (List.rev !levels) ~n in
  printf
    "SCK half period %d clocks: uio[0] decodes to %s (framing %s), %d cycles\n"
    half
    (hex (List.map decoded ~f:fst))
    (if List.for_all decoded ~f:snd then "ok" else "BAD")
    t.cycle
;;

let%expect_test "UART spec loaded, started and fed through SPI only; bytes decoded on uio[0]" =
  let bytes = [ Char.to_int 'S'; Char.to_int 'P'; Char.to_int 'E'; Char.to_int 'X'; 0x00; 0xFF; 0x55 ] in
  uart_tx_over_spi ~half:3 ~n:16 bytes;
  uart_tx_over_spi ~half:8 ~n:16 bytes;
  [%expect {|
    SCK half period 3 clocks: uio[0] decodes to 53 50 45 58 00 ff 55 (framing ok), 16458 cycles
    SCK half period 8 clocks: uio[0] decodes to 53 50 45 58 00 ff 55 (framing ok), 35128 cycles
    |}]
;;

let%expect_test "CSRs, STATUS during the command byte, timestamp" =
  let t = S.create () in
  printf "STATUS after reset: %02x\n" (S.status t);
  S.write t ~space:S.Space.csr ~addr:1 [ 0x31; 0x2A; 0x15; 0xC3; 0x5A ];
  printf "CONFIG..MATCH read back: %s\n" (hex (S.read t ~space:S.Space.csr ~addr:1 5));
  let ts () =
    S.read t ~space:S.Space.csr ~addr:S.csr_timestamp 4
    |> List.foldi ~init:0 ~f:(fun k acc b -> acc lor (b lsl (8 * k)))
  in
  let t0 = ts () in
  let t1 = ts () in
  printf "timestamp advances by one frame: %b\n" (t1 > t0 && t1 - t0 < 1000);
  [%expect {|
    STATUS after reset: 00
    CONFIG..MATCH read back: 31 2a 15 c3 5a
    timestamp advances by one frame: true
    |}]
;;

let%expect_test "RX FIFO read over SPI: UART receiver in Drive role" =
  let n = 16 in
  let t = S.create () in
  S.load t (Protocols.uart_rx ~pin:0 ~n);
  S.start t ();
  let bytes = [ 0x4F; 0x4B; 0x00; 0xFF; 0xA5 ] in
  line t ([ 1, 5 ] @ List.concat_map bytes ~f:(Test_uart.frame ~n));
  S.ticks t (12 * n * List.length bytes);
  printf "STATUS: %02x\n" (S.status t);
  (* a FIFO entry is popped only once its byte has been sent: no byte is lost
     between two frames *)
  printf "RX FIFO, 2 bytes read: %s\n" (hex (S.read t ~space:S.Space.rx ~addr:0 2));
  printf "then 5 more: %s\n" (hex (S.read t ~space:S.Space.rx ~addr:0 5));
  printf "STATUS: %02x\n" (S.status t);
  [%expect {|
    STATUS: a8
    RX FIFO, 2 bytes read: 4f 4b
    then 5 more: 00 ff a5 00 00
    STATUS: 80
    |}]
;;

let%expect_test "violation log over SPI: UART Check role, low stop bit" =
  let n = 32 in
  (* the timestamp crosses 2^24 between the two violations, so byte 5 of the two log
     entries differs (it catches a log popped after byte 4) *)
  let t = S.create ~internal:true () in
  S.preload_timestamp t ((1 lsl 24) - 15_658);
  S.load t (Protocols.uart_rx ~pin:0 ~n);
  S.start t ~role:Layout.Role.check ~recover:0 ();
  let bad = Test_uart.frame ~n 0x41 |> List.mapi ~f:(fun k (l, d) -> if k = 9 then 0, d else l, d) in
  let bad2 = Test_uart.frame ~n 0x43 |> List.mapi ~f:(fun k (l, d) -> if k = 9 then 0, d else l, d) in
  line t ([ 1, 5 ] @ bad @ [ 1, 2 * n ] @ Test_uart.frame ~n 0x42 @ [ 1, 2 * n ] @ bad2 @ [ 1, 2 * n ]);
  S.ticks t (40 * n);
  printf "STATUS: %02x\n" (S.status t);
  (* both entries in one frame: the address wraps from byte 5 to byte 0 of the next *)
  let e = S.read t ~space:S.Space.vlog ~addr:0 12 in
  List.iter [ List.take e 6; List.drop e 6 ] ~f:(fun e ->
    let w = List.foldi e ~init:0 ~f:(fun k acc b -> acc lor (b lsl (8 * k))) in
    printf
      "log entry: ts %d loc %d %s pins %02x\n"
      (w lsr 16)
      ((w lsr 10) land 0x3F)
      (Harness.kind_name ((w lsr 8) land 3))
      (w land 0xFF));
  printf "STATUS after reading them: %02x\n" (S.status t);
  printf "RX FIFO: %s\n" (hex (S.read t ~space:S.Space.rx ~addr:0 2));
  [%expect {|
    STATUS: ac
    log entry: ts 16776831 loc 2 TIMEOUT pins fe
    log entry: ts 16777599 loc 2 TIMEOUT pins fe
    STATUS after reading them: a8
    RX FIFO: 42 00
    |}]
;;

let%expect_test "coverage words written and read over SPI" =
  let t = S.create () in
  S.write t ~space:S.Space.coverage ~addr:(5 lsl 2) [ 0x11; 0x22; 0x33; 0x44; 0x55; 0x66; 0x77; 0x88 ];
  printf "{loc 1, edge 1..2}: %s\n" (hex (S.read t ~space:S.Space.coverage ~addr:(5 lsl 2) 8));
  printf "from byte 2: %s\n" (hex (S.read t ~space:S.Space.coverage ~addr:((5 lsl 2) + 2) 3));
  [%expect {|
    {loc 1, edge 1..2}: 11 22 33 44 55 66 77 88
    from byte 2: 33 44 55
    |}]
;;

let%expect_test "a frame aborted mid-byte does not shift the next one" =
  let t = S.create () in
  S.write t ~space:S.Space.csr ~addr:4 [ 0x81 ];
  (* CS_n goes high after 3 bits of a command byte *)
  S.set t.i.cs_n 0;
  S.ticks t (2 * t.half);
  for _ = 1 to 3 do
    S.set t.i.mosi 1;
    S.ticks t t.half;
    S.set t.i.sck 1;
    S.ticks t t.half;
    S.set t.i.sck 0
  done;
  S.set t.i.cs_n 1;
  S.ticks t (4 * t.half);
  printf "OPEN_DRAIN after an aborted frame: %s\n" (hex (S.read t ~space:S.Space.csr ~addr:4 1));
  S.write t ~space:S.Space.csr ~addr:4 [ 0x3C ];
  printf "and after a new write: %s\n" (hex (S.read t ~space:S.Space.csr ~addr:4 1));
  [%expect {|
    OPEN_DRAIN after an aborted frame: 81
    and after a new write: 3c
    |}]
;;

let can_tx_over_spi () =
  let n = Test_can.n in
  let t = S.create () in
  let node = Can_node.create ~n () in
  t.device
  <- (fun ~out ~oe ->
       let chip = if oe land 1 = 1 then out land 1 else 1 in
       let bus = chip land node.drive in
       Can_node.step node ~bus;
       0xFE lor bus);
  let f : Can_node.frame = { id = 0x5A5; data = [ 0xCA; 0xFE ] } in
  let bits = Test_can.frame_bits f in
  S.set_lane t 0 (Test_can.can_cfg ~dir:0 ~frame_bits:(List.length bits) ());
  S.set_pin_src t Layout.Pin_src.lane0_and_engine;
  S.write t ~space:S.Space.csr ~addr:S.csr_open_drain [ 1 ];
  S.load t (Protocols.can_tx ~pin:0 ~n ());
  S.push_tx t (Test_can.pack bits);
  S.start t ();
  S.ticks t (120 * n);
  printf "node received %s, stuff errors %d; lane 0 status %02x; STATUS %02x\n"
    (Sexp.to_string [%sexp (List.rev node.received : Can_node.frame list)])
    node.stuff_errors (S.lane_status t 0) (S.status t)
;;

let%expect_test "CAN TX configured and fed through SPI only" =
  can_tx_over_spi ();
  [%expect {| node received (((id 1445)(data(202 254)))), stuff errors 0; lane 0 status 80; STATUS 90 |}]
;;

let flags t = List.hd_exn (S.read t ~space:S.Space.csr ~addr:6 1)

(* Packet mode through the SPI port only (ENGINE.md, Packet mode): spec_locs (CSR 0x1E),
   the packet space (7; a read's first data byte is a dummy 0), a write into the spec
   region refused (cause 7), lane 0's packet CSR bytes 24..27, a TX lane sending the
   packet bytes on pin 0, and pkt_cnt (CSRs 0x25, 0x26). Also in the chip vectors, so the
   byte mask reaches the SRAM models through project.v. *)
let packet_over_spi () =
  let t = S.create () in
  let levels = ref [] in
  t.trace <- Some (fun _ -> levels := (S.get t.o.pins_out land 1) :: !levels);
  let open Spec in
  let spec =
    { name = "pkt_tx"
    ; locs =
        [ loc "go" [ edge ~goto:"wait" always (nop |> set 0 true |> lane (Layout.Lane_cmd.go 0)) ]
        ; loc "wait" [ edge ~goto:"done" (always |> flag 8) nop ]
        ; loc "done" ~accepting:true []
        ]
    }
  in
  S.set_lane t 0 (Test_packet.lane_cfg ~dir:0 ~clk:0);
  S.write t ~space:S.Space.lanes ~addr:24 [ 0x00; 0x01; 0x04; 0x80 ];
  S.set_pin_src t Layout.Pin_src.lane0;
  S.load t spec;
  S.write t ~space:S.Space.csr ~addr:0x1E [ 3 ];
  let crc = Model.store_crc32 ~words:12 (Spec.store_image spec) in
  S.write t ~space:S.Space.csr ~addr:0x18 (List.init 4 ~f:(fun k -> (crc lsr (8 * k)) land 0xFF));
  S.write t ~space:S.Space.csr ~addr:S.csr_ctrl [ 0x10 ];
  S.ticks t 300;
  let valid = List.hd_exn (S.read t ~space:S.Space.csr ~addr:0x13 1) in
  let bytes = [ 0x5A; 0xA5; 0x3C; 0x42 ] in
  S.write t ~space:S.Space.pkt ~addr:0x100 bytes;
  let back = S.read t ~space:S.Space.pkt ~addr:0x100 5 in
  S.write t ~space:S.Space.pkt ~addr:0x10 [ 0x55 ];
  let fl = flags t in
  S.write t ~space:S.Space.csr ~addr:S.csr_ctrl [ 8 ];
  let rec_byte = List.nth_exn (S.read t ~space:S.Space.pkt ~addr:0x10 2) 1 in
  let sl = List.hd_exn (S.read t ~space:S.Space.csr ~addr:0x1E 1) in
  levels := [];
  S.start t ();
  S.ticks t 600;
  (* NRZ at 8 cycles a bit, LSB first: from the first falling edge, mid-bit samples *)
  let lv = Array.of_list (List.rev !levels) in
  let first = Option.value_exn (Array.findi lv ~f:(fun k v -> k > 0 && v = 0 && lv.(k - 1) = 1)) |> fst in
  let sent =
    List.init 4 ~f:(fun j ->
      List.init 8 ~f:(fun b -> lv.(first + 4 + (8 * ((8 * j) + b))) lsl b) |> List.fold ~init:0 ~f:( lor ))
  in
  let cnt = S.read t ~space:S.Space.csr ~addr:0x25 2 in
  printf "0x13 after re-verify %02x; read back %s; FLAGS after a spec write %02x; store byte 0x10 %02x; spec_locs %d\n"
    valid (hex back) fl rec_byte sl;
  printf "sent on pin 0: %s; pkt_cnt %s; lane 0 status %02x\n" (hex sent) (hex cnt) (S.lane_status t 0)
;;

(* F1 through the pins only (CSR 0x2D CONFIG2 bit 1), also recorded for the netlist replay.
   Every transition changes pin 0 with the edge and pin 1 with the entry action, 20 cycles
   or more after the last one. Oracle (ENGINE.md, Fetch-ahead): the entry action runs 5
   cycles after the edge's, 1 cycle after it once the shadow is ready. A TX byte turns the
   branch at b from a to c, so the prediction follows the data flag. *)
let fetch_ahead_over_spi () =
  let t = S.create () in
  let pins = ref [] in
  t.trace <- Some (fun _ -> pins := S.get t.o.pins_out land 7 :: !pins);
  let open Spec in
  let spec =
    { name = "fetch_ahead"
    ; locs =
        [ loc "a" ~entry:(nop |> set 1 false |> set 2 false)
            [ edge ~goto:"b" (always |> after 20) (nop |> set 0 true |> reset 0) ]
        ; loc "b" ~entry:(nop |> set 1 true)
            [ edge ~goto:"c" (always |> after 20 |> not_flag Layout.Flag.tx_empty) (nop |> set 0 false |> reset 0)
            ; edge ~goto:"a" (always |> after 20) (nop |> set 0 false |> reset 0)
            ]
        ; loc "c" ~entry:(nop |> set 1 false |> set 2 true)
            [ edge ~goto:"b" (always |> after 20) (nop |> set 0 true |> reset 0) ]
        ]
    }
  in
  S.load t spec;
  S.start t ();
  let phase name ahead act =
    S.write t ~space:S.Space.csr ~addr:0x2D [ (if ahead then 2 else 0) ];
    S.ticks t 60;
    pins := [];
    act ();
    S.ticks t 400;
    let p = Array.of_list (List.rev !pins) in
    let bit k n = (p.(k) lsr n) land 1 in
    let n = Array.length p in
    let delays =
      List.range 1 (n - 8)
      |> List.filter ~f:(fun k -> bit k 0 <> bit (k - 1) 0)
      |> List.map ~f:(fun k ->
        List.range 0 8 |> List.find ~f:(fun d -> bit (k + d) 1 = bit (k + d) 0) |> Option.value ~default:99)
    in
    printf "%s: %d transitions, edge to entry action %s cycles, c visited %b\n" name (List.length delays)
      (List.dedup_and_sort delays ~compare:Int.compare |> List.map ~f:Int.to_string |> String.concat ~sep:" ")
      (Array.exists p ~f:(fun v -> v land 4 <> 0))
  in
  phase "off" false ignore;
  phase "on" true ignore;
  phase "on, store bytes read over SPI" true (fun () ->
    ignore (S.read t ~space:S.Space.pkt ~addr:0x10 24 : int list));
  phase "on, a TX byte waiting" true (fun () -> S.push_tx t [ 0xA5 ]);
  phase "off again" false ignore;
  printf "CONFIG2 %s\n" (hex (S.read t ~space:S.Space.csr ~addr:0x2D 1))
;;

let%expect_test "fetch-ahead through SPI only" =
  fetch_ahead_over_spi ();
  [%expect {|
    off: 18 transitions, edge to entry action 5 cycles, c visited false
    on: 19 transitions, edge to entry action 1 cycles, c visited false
    on, store bytes read over SPI: 81 transitions, edge to entry action 1 cycles, c visited false
    on, a TX byte waiting: 29 transitions, edge to entry action 1 cycles, c visited true
    off again: 19 transitions, edge to entry action 5 cycles, c visited true
    CONFIG2 00
    |}]
;;

let%expect_test "packet mode through SPI only" =
  packet_over_spi ();
  [%expect {|
    0x13 after re-verify 80; read back 00 5a a5 3c 42; FLAGS after a spec write 1f; store byte 0x10 80; spec_locs 3
    sent on pin 0: 5a a5 3c 42; pkt_cnt 04 00; lane 0 status 80
    |}]
;;

let%expect_test "lane CSR writes: refused while the lane is Armed or Run, land in Idle or Done" =
  let t = S.create () in
  let open Spec in
  (* lane 1 RX is armed and stays armed (no traffic); lane 0 stays Idle *)
  let spec =
    { name = "arm"
    ; locs =
        [ loc "s" [ edge ~goto:"w" always (nop |> lane (Layout.Lane_cmd.go 1)) ]
        ; loc "w" ~accepting:true []
        ]
    }
  in
  let cfg = Test_can.can_cfg ~dir:1 ~frame_bits:27 () in
  S.set_lane t 1 cfg;
  S.load t spec;
  S.start t ();
  S.ticks t 40;
  printf "lane 1 armed: FLAGS %02x\n" (flags t);
  S.set_lane t 1 { cfg with frame_bits = 35 };
  printf "write to lane 1 while armed: FLAGS %02x (host_err, cause 3)\n" (flags t);
  S.write t ~space:S.Space.csr ~addr:S.csr_ctrl [ 8 ];
  S.set_lane t 0 cfg;
  printf "write to lane 0, idle: FLAGS %02x\n" (flags t);
  [%expect {|
    lane 1 armed: FLAGS 10
    write to lane 1 while armed: FLAGS 1b (host_err, cause 3)
    write to lane 0, idle: FLAGS 10
    |}]
;;

(* The lane CSRs cannot be read back, so the frame shows it: lane 1 (RX, a bit per rising edge of pin 1) is
   armed for 16 bits, a write of 24 is refused, and the lane must still be Done after the 16th bit.
   Planted bug: "lane CSR write lands while the lane is active" (mutation/mutate.py) *)
let%expect_test "a refused lane CSR write changes nothing: the active lane keeps its frame length" =
  let t = S.create () in
  let open Spec in
  let spec =
    { name = "arm"
    ; locs =
        [ loc "s" [ edge ~goto:"w" always (nop |> lane (Layout.Lane_cmd.go 1)) ]
        ; loc "w" ~accepting:true []
        ]
    }
  in
  let sck = ref 0 in
  t.device <- (fun ~out:_ ~oe:_ -> 0xFD lor (!sck lsl 1));
  let cfg = { (Test_can.can_cfg ~dir:1 ~frame_bits:16 ()) with clk_pin_en = 1; clk_pin = 1; data_pin = 0; stuff = 0; crc_width = 0 } in
  let bits n =
    for _ = 1 to n do
      sck := 1;
      S.ticks t 8;
      sck := 0;
      S.ticks t 8
    done
  in
  S.set_lane t 1 cfg;
  S.load t spec;
  S.start t ();
  S.ticks t 40;
  bits 3;
  S.set_lane t 1 { cfg with frame_bits = 24 };
  printf "refused: FLAGS %02x\n" (flags t);
  bits 12;
  printf "after 15 bits: lane 1 status %02x\n" (S.lane_status t 1);
  bits 1;
  printf "after 16 bits: lane 1 status %02x\n" (S.lane_status t 1);
  [%expect {|
    refused: FLAGS 1b
    after 15 bits: lane 1 status 20
    after 16 bits: lane 1 status a0
    |}]
;;

let%expect_test "frame_bits written while lane 0 is Done is used by the next frame" =
  let n = Test_can.n in
  let t = S.create () in
  let node = Can_node.create ~n () in
  t.device
  <- (fun ~out ~oe ->
       let chip = if oe land 1 = 1 then out land 1 else 1 in
       let bus = chip land node.drive in
       Can_node.step node ~bus;
       0xFE lor bus);
  S.set_pin_src t Layout.Pin_src.lane0_and_engine;
  S.write t ~space:S.Space.csr ~addr:S.csr_open_drain [ 1 ];
  S.load t (Protocols.can_tx ~pin:0 ~n ());
  let send (f : Can_node.frame) =
    let bits = Test_can.frame_bits f in
    S.set_lane t 0 (Test_can.can_cfg ~dir:0 ~frame_bits:(List.length bits) ());
    S.push_tx t (Test_can.pack bits)
  in
  send { id = 0x111; data = [ 0xAA ] };
  S.start t ();
  S.ticks t (110 * n);
  printf "lane 0 status %02x (done)\n" (S.lane_status t 0);
  send { id = 0x222; data = [ 0x01; 0x02; 0x03; 0x04 ] };
  S.ticks t (140 * n);
  printf "node received %s; FLAGS %02x\n"
    (Sexp.to_string [%sexp (List.rev node.received : Can_node.frame list)])
    (flags t);
  [%expect {|
    lane 0 status 80 (done)
    node received (((id 273)(data(170)))((id 546)(data(1 2 3 4)))); FLAGS 10
    |}]
;;

let%expect_test "drop counters, WATERMARK and tx_collision over SPI" =
  let t = S.create () in
  S.load t Test_drops.pusher;
  let csr addr n = S.read t ~space:S.Space.csr ~addr n in
  let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x")) in
  (* 0x1C {tx_wm_en, 0, 0, rx_wm 5}, 0x1D {0, 0, 0, tx_wm 5}; 0x1E / 0x1F read 0 *)
  S.write t ~space:S.Space.csr ~addr:0x1C [ 0xB3; 0xFD ];
  printf "WATERMARK 0x1C..0x1F reads back %s\n" (hex (csr 0x1C 4));
  S.start t ();
  S.ticks t 600;
  printf "drop counters 0x20..0x24: %s; 0x13 %s\n" (hex (csr 0x20 5)) (hex (csr 0x13 1));
  (* CTRL bit 5 clears the counters; the engine keeps pushing into the full FIFO *)
  S.stop t;
  S.write t ~space:S.Space.csr ~addr:S.csr_ctrl [ 0x20 ];
  printf "after CTRL bit 5: %s\n" (hex (csr 0x20 5));
  [%expect {|
    WATERMARK 0x1C..0x1F reads back 93 1d 40 00
    drop counters 0x20..0x24: 00 00 ff 00 00; 0x13 80
    after CTRL bit 5: 00 00 00 00 00
    |}]
;;

let bridge_over_spi () =
  let t = S.create () in
  let node = Can_node.create ~n:Test_can.n () in
  let uart = ref [] in
  t.device
  <- (fun ~out ~oe ->
       let chip = if oe land 1 = 1 then out land 1 else 1 in
       let bus = chip land node.drive in
       Can_node.step node ~bus;
       let u = Harness.pin_level ~out ~oe 1 in
       uart := u :: !uart;
       0xFC lor bus lor (u lsl 1));
  S.set_lane t 1 Test_bridge.std_cfg;
  S.write t ~space:S.Space.csr ~addr:S.csr_open_drain [ 1 ];
  S.load ~rx_lanes:[ 1 ] t Test_bridge.spec;
  S.start t ~bridge:true ();
  (* the bridge arms its lane after 11 recessive bits; a frame before that is missed *)
  S.ticks t (12 * Test_can.n);
  Can_node.send node { id = 0x3C5; data = [ 0x53; 0x50; 0x45; 0x58 ] };
  S.ticks t ((200 * Test_can.n) + (100 * Test_bridge.baud));
  let bytes, _ = Test_uart.decode_uart (List.rev !uart) ~n:Test_bridge.baud in
  printf "UART %s; node acked %s; FLAGS %02x\n"
    (hex (List.map bytes ~f:fst))
    (Sexp.to_string [%sexp (node.acked : bool option)])
    (flags t);
  S.push_tx t [ 0x99 ];
  printf "host TX push while bridging: FLAGS %02x (host_err, cause 6)\n" (flags t)
;;

let%expect_test "CAN -> UART bridge set up and run through SPI only" =
  bridge_over_spi ();
  [%expect {|
    UART 53 50 45 58; node acked (true); FLAGS 10
    host TX push while bridging: FLAGS 1e (host_err, cause 6)
    |}]
;;

let%expect_test "frame-end mark through SPI (R3): only TX address bit 15 marks a byte" =
  let pulses push =
    let t = S.create () in
    (* a restart releases the pins (pin 1 reads high through its pull-up): count rises
       only after the spec has driven it low *)
    let n = ref 0 and prev = ref 1 in
    t.trace <- Some (fun pins -> let m = (pins lsr 1) land 1 in if !prev = 0 && m = 1 then Int.incr n; prev := m);
    S.load t Test_tx_mark.spec;
    S.start t ();
    push t;
    S.ticks t 2000;
    !n
  in
  (* a 6-byte burst at 0 writes addresses 0..5 (odd ones too): no byte is marked *)
  printf "burst at 0: %d pulses\n" (pulses (fun t -> S.push_tx t [ 1; 2; 3; 4; 5; 6 ]));
  printf "two frames, each ending at 0x8000: %d pulses\n" (pulses (fun t -> S.push_frame t [ 1; 2; 3 ]; S.push_frame t [ 4; 5 ]));
  [%expect {|
    burst at 0: 0 pulses
    two frames, each ending at 0x8000: 2 pulses
    |}]
;;

(* Batch 2 and 3 CSRs over SPI (ENGINE.md; host_spi.ml's map): 0x0E CNT_A (reset 7), 0x0F
   CNT_B (reset 8), 0x1F CRC_CFG (3 bits), 0x2C RX_GROUP (5 bits), 0x2D CONFIG2 (bit 0
   keep_chg) read back what was written, masked to their widths; and keep_chg written over
   SPI reaches the engine: pins 1 and 3 fall together, edge 0 takes pin 3's change back to
   the same location, and edge 1 ("falls 1") fires in the next cycle only on the kept fall. Planted bugs:
   mutation/mutate.py "M1: CONFIG2 ..." *)
let%expect_test "batch 2 and 3 CSRs over SPI; keep_chg reaches the engine" =
  let t = S.create () in
  let csr addr n = S.read t ~space:S.Space.csr ~addr n in
  printf "after reset: 0x0E-0x0F %s, 0x1F %s, 0x2C-0x2D %s\n" (hex (csr 0x0E 2)) (hex (csr 0x1F 1))
    (hex (csr 0x2C 2));
  S.write t ~space:S.Space.csr ~addr:0x0E [ 0x21; 0x42 ];
  S.write t ~space:S.Space.csr ~addr:0x1F [ 0xFF ];
  S.write t ~space:S.Space.csr ~addr:0x2C [ 0xFF ];
  S.write t ~space:S.Space.csr ~addr:0x2D [ 0xFF ];
  printf "after 21 42 / ff / ff / ff: 0x0E-0x0F %s, 0x1F %s, 0x2C-0x2D %s\n" (hex (csr 0x0E 2))
    (hex (csr 0x1F 1)) (hex (csr 0x2C 2));
  List.iter [ 0; 1 ] ~f:(fun keep ->
    let t = S.create () in
    let open Spec in
    S.load
      t
      { name = "fall_then_flag"
      ; locs =
          [ loc
              "l"
              [ edge ~goto:"l" (always |> changes 3) nop
              ; edge ~goto:"hit" (always |> falls 1) nop
              ]
          ; loc "hit" ~accepting:true []
          ]
      };
    S.write t ~space:S.Space.csr ~addr:0x2D [ keep ];
    let low = ref false in
    t.device <- (fun ~out:_ ~oe:_ -> if !low then 0xF5 else 0xFF);
    S.start t ();
    S.ticks t 40;
    low := true;
    S.ticks t 40;
    printf "keep_chg %d over SPI: CUR_LOC %s\n" keep (hex (S.read t ~space:S.Space.csr ~addr:7 1)))
  [@nontail];
  [%expect {|
    after reset: 0x0E-0x0F 07 08, 0x1F 00, 0x2C-0x2D 00 00
    after 21 42 / ff / ff / ff: 0x0E-0x0F 21 42, 0x1F 07, 0x2C-0x2D 1f 1f
    keep_chg 0 over SPI: CUR_LOC 00
    keep_chg 1 over SPI: CUR_LOC 01
    |}]
;;

(* Musts plan 1.4 (2026-12-09): lane RX push timing through the chip's pins, for the
   netlist replay (test/vectors records it; the replay compares every pin every cycle).
   ENGINE.md, lane byte push stage: a lane byte completed in cycle t is pushed in t+1 and
   readable from t+2, and a lane END, reset or GO in t+1 does not drop it. The RX
   watermark is 1, so IRQ (uo[1]) shows the cycle the byte becomes readable; dbg_sel 2
   puts "edge taken" on uo[7], so the replay also checks the cycle of the spec's lane
   command. The spec's timed edge K is searched (in the chip simulation, with the lane's
   push-stage register) so the command lands exactly in t+1. Only features harden 13 had
   are used, so the same vectors replay on the harden 13 / 14 netlists (lane_push only). *)
let lane_push_spec ~k ~cmd =
  let open Spec in
  { name = "lane_push"
  ; locs =
      [ loc "go" [ edge ~goto:"wait" always (nop |> reset 0 |> lane (Layout.Lane_cmd.go 0)) ]
      ; loc "wait" [ edge ~goto:"idle" (always |> window k k) (nop |> lane cmd) ]
      ; loc "idle" ~accepting:true []
      ]
  }
;;

let lane_push_run ~internal ~k ~cmd =
  let t = S.create ~internal () in
  S.set_lane
    t
    0
    { (Test_can.can_cfg ~dir:1 ~frame_bits:64 ()) with
      clk_pin_en = 1
    ; clk_pin = 1
    ; data_pin = 0
    ; stuff = 0
    ; crc_width = 0
    ; readback = 0
    ; div_int = 8
    };
  S.load ~rx_lanes:[ 0 ] t (lane_push_spec ~k ~cmd);
  S.write t ~space:S.Space.csr ~addr:0x1C [ 0x01 ];
  (* a clock on pin 1, an edge every 4 cycles; data (pin 0) alternates by bit: byte 55 *)
  let n = ref 0 in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       Int.incr n;
       let clk = if !n / 4 % 2 = 0 then 0 else 2 in
       let d = if (!n + 2) / 8 % 2 = 0 then 1 else 0 in
       0xFC lor clk lor d);
  S.write t ~space:S.Space.csr ~addr:S.csr_config [ 0x20 ];
  (* CONFIG: dbg_sel 2, role drive; then START_LOC, RECOVER_LOC and start *)
  S.write t ~space:S.Space.csr ~addr:S.csr_start_loc [ 0; 0 ];
  S.write t ~space:S.Space.csr ~addr:S.csr_ctrl [ 1 ];
  let push_c = ref None and taken_c = ref None and irq_c = ref None in
  let push_r =
    if internal
    then (
      match Hardcaml.Cyclesim.lookup_reg_by_name t.sim "g_push_r" with
      | Some r -> Some r
      | None -> failwith "no register g_push_r")
    else None
  in
  for _ = 1 to 400 do
    S.tick t;
    (match push_r with
     | Some r when Option.is_none !push_c && Hardcaml.Bits.to_int (Hardcaml.Cyclesim.Reg.to_bits r) = 1 -> push_c := Some t.cycle
     | _ -> ());
    if S.get t.o.dbg land 8 <> 0 then taken_c := Some t.cycle;
    if Option.is_none !irq_c && S.get t.o.irq = 1 then irq_c := Some t.cycle
  done;
  let bytes = S.read t ~space:S.Space.rx ~addr:0 2 in
  t, !push_c, !taken_c, !irq_c, bytes
;;

(* the K for which the spec's lane command is taken in the cycle after the push stage
   is loaded (t+1); push_c is the cycle the stage register holds the byte (t+1) *)
let lane_push_k cmd =
  List.find_map_exn (List.range 20 200) ~f:(fun k ->
    let _, push_c, taken_c, _, _ = lane_push_run ~internal:true ~k ~cmd in
    match push_c, taken_c with
    | Some p, Some a when a = p -> Some k
    | _ -> None)
;;

let lane_push_cmds =
  [ "none", Layout.Lane_cmd.none; "END", Layout.Lane_cmd.end_ 0; "reset", Layout.Lane_cmd.reset
  ; "GO", Layout.Lane_cmd.go 0 ]
;;

(* the searches first (test/vectors records only the runs below) *)
let lane_push_ks () = List.map lane_push_cmds ~f:(fun (_, cmd) -> lane_push_k cmd)

let lane_push_over_spi ?(ks = lane_push_ks ()) () =
  List.iter2_exn lane_push_cmds ks
    ~f:(fun (name, cmd) k ->
      let _, push_c, taken_c, irq_c, bytes = lane_push_run ~internal:false ~k ~cmd in
      ignore (push_c : int option);
      printf "%-5s in t+1 (K %d): command taken %s, IRQ (readable) %s; RX %s\n" name k
        (Option.value_map taken_c ~default:"never" ~f:(Printf.sprintf "cycle %d"))
        (Option.value_map irq_c ~default:"never" ~f:(Printf.sprintf "cycle %d"))
        (hex bytes))
;;

let%expect_test "lane RX push timing through the pins (vectors for the netlist replay)" =
  lane_push_over_spi ();
  [%expect {|
    none  in t+1 (K 58): command taken cycle 16695, IRQ (readable) cycle 16696; RX 55 55
    END   in t+1 (K 58): command taken cycle 16695, IRQ (readable) cycle 16696; RX 55 00
    reset in t+1 (K 58): command taken cycle 16695, IRQ (readable) cycle 16696; RX 55 00
    GO    in t+1 (K 58): command taken cycle 16695, IRQ (readable) cycle 16696; RX 55 55
    |}]
;;

(* The chip's debug nibble (uo[7:4], chip.ml): every value each CONFIG.dbg_sel view shows
   while a chain of 21 timed locations runs into location 21 (0b010101), which waits for a
   pin 3 change that never comes: TIMEOUT, halt. One run per view, dbg_sel set with the start.
   Drive role (in Check a clock-only edge is a silent observer edge and fires only after its
   window; the first try of this test timed out in location 0 that way); each chain edge
   resets clock 0, as clocks are not reset by entering a location. Expected, from chip.ml's
   port list and the datasheet: view 0 = cur_loc[3:0], all 16 values; view 1 = {cur_loc[5:4]
   (0 or 1), taken_edge} where taken_edge is the registered winner (0 when an edge is taken,
   the idle winner 3 otherwise); view 2 = {taken, accepting 0, running, halted_viol}; view 3
   = {viol_kind, rx_overflow 0, cov_overrun 0}: 0 except 10_00 (TIMEOUT) in the violation's
   cycle. The fields are per cycle (taken_edge, viol_kind are not sticky). The chip vectors
   record only the views the vector tests select; this checks the mux itself (audit
   2026-12-13, #5: chip.ml had no test of its own and no mutants). *)
let%expect_test "debug nibble: the values of the four dbg_sel views over a run" =
  let open Spec in
  let chain =
    List.init 21 ~f:(fun k ->
      loc (Printf.sprintf "l%d" k) [ edge ~goto:(Printf.sprintf "l%d" (k + 1)) (always |> after 2) (nop |> reset 0) ])
  in
  let last = loc "l21" [ edge ~goto:"l21" (always |> window 50 60 |> changes 3) nop ] in
  List.iter [ 0; 1; 2; 3 ] ~f:(fun sel ->
    let t = S.create () in
    S.load t { name = "dbg"; locs = chain @ [ last ] };
    S.write t ~space:S.Space.csr ~addr:S.csr_config [ (sel lsl 4) lor Layout.Role.drive; 0; 0 ];
    S.write t ~space:S.Space.csr ~addr:S.csr_ctrl [ 1 ];
    let seen = Hash_set.create (module Int) in
    for _ = 1 to 1500 do
      S.tick t;
      Hash_set.add seen (S.get t.o.dbg)
    done;
    let bin v = String.init 4 ~f:(fun b -> if (v lsr (3 - b)) land 1 = 1 then '1' else '0') in
    printf "view %d: %s\n" sel
      (String.concat ~sep:" " (List.map (List.sort (Hash_set.to_list seen) ~compare) ~f:bin)));
  [%expect {|
    view 0: 0000 0001 0010 0011 0100 0101 0110 0111 1000 1001 1010 1011 1100 1101 1110 1111
    view 1: 0000 0011 0100 0111
    view 2: 0001 0010 1010
    view 3: 0000 1000
    |}]
;;

(* The status pins (chip.ml): VIOL pulses for one cycle per violation, ENTRY is high while a
   location is fetched (datasheet). The same run as the debug test (a chain of timed entries,
   then one TIMEOUT). Counted: cycles high and rising edges of VIOL, IRQ and ENTRY, and edges
   taken (dbg view 2, bit 3). What matters: VIOL is a single-cycle pulse while IRQ stays high
   until cleared, and ENTRY spans the fetches (several cycles per entry) where taken is one
   cycle per edge; the exact counts are the measured ones. The chip vectors drive
   these pins but no test compared them on their own; mutants "chip: VIOL pin shows IRQ" and
   "chip: ENTRY pin shows taken" survived until this test (2026-12-14). *)
let%expect_test "status pins: VIOL pulses once per violation, ENTRY is high during each FETCH" =
  let open Spec in
  let chain =
    List.init 21 ~f:(fun k ->
      loc (Printf.sprintf "l%d" k) [ edge ~goto:(Printf.sprintf "l%d" (k + 1)) (always |> after 2) (nop |> reset 0) ])
  in
  let last = loc "l21" [ edge ~goto:"l21" (always |> window 50 60 |> changes 3) nop ] in
  let t = S.create () in
  S.load t { name = "pins"; locs = chain @ [ last ] };
  S.write t ~space:S.Space.csr ~addr:S.csr_config [ (2 lsl 4) lor Layout.Role.drive; 0; 0 ];
  S.write t ~space:S.Space.csr ~addr:S.csr_ctrl [ 1 ];
  let high = Array.create ~len:4 0 and rises = Array.create ~len:4 0 and prev = Array.create ~len:4 0 in
  for _ = 1 to 1500 do
    S.tick t;
    let v = [| S.get t.o.viol; S.get t.o.irq; S.get t.o.entry; (S.get t.o.dbg lsr 3) land 1 |] in
    Array.iteri v ~f:(fun i x ->
      high.(i) <- high.(i) + x;
      if x = 1 && prev.(i) = 0 then rises.(i) <- rises.(i) + 1;
      prev.(i) <- x)
  done;
  List.iteri [ "VIOL"; "IRQ"; "ENTRY"; "taken" ] ~f:(fun i n ->
    printf "%-5s high %4d cycles, %2d rising edges\n" n high.(i) rises.(i));
  [%expect {|
    VIOL  high    1 cycles,  1 rising edges
    IRQ   high 1321 cycles,  1 rising edges
    ENTRY high  102 cycles, 21 rising edges
    taken high   20 cycles, 20 rising edges
    |}]
;;
