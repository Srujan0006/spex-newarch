(* Three demos of F3 (version 4; ENGINE.md, More pins), each judged from outside by a device written from the protocol's rules: an SPI controller on uo and ui
   beside an I2C memory on uio; an I2C listener that tells a UART sender over a wire that the address matched; a full-duplex UART on one logical pin.
   Planted bugs: mutation/mutate.py, "demo F3: ...". *)

open! Base
open! Stdio
open Spex
module H = Harness
module E = Two_env
module L = Layout
module C = Compute_specs
module I = Test_table_devices.I2c

let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

let pop_all (t : H.t) =
  let out = ref [] in
  while not (H.getb t.o.status.rx_empty) do
    out := H.get t.o.status.rx_data :: !out;
    H.pulse t t.i.host.rx_pop 1
  done;
  List.rev !out
;;

(* an SPI target, mode 0: samples MOSI at SCK's rising edges, changes MISO after the falling ones, MSB first; [reply] byte by byte *)
let spi_target reply =
  let got = ref [] and byte = ref 0 and n = ref 0 and last = ref 0 in
  let bit k = if k / 8 < List.length reply then (List.nth_exn reply (k / 8) lsr (7 - (k % 8))) land 1 else 1 in
  let miso = ref 1 in
  ( (fun ~cs ~sck ~mosi ->
      if cs = 1 then n := !n - (!n % 8)
      else (
        if sck = 1 && !last = 0
        then (
          byte := ((!byte lsl 1) lor mosi) land 0xFF;
          Int.incr n;
          if !n % 8 = 0 then got := !byte :: !got);
        if sck = 0 then miso := bit !n);
      last := sck;
      !miso)
  , fun () -> List.rev !got )
;;

(* an outside I2C controller: [steps] of test_table_devices.ml, played once *)
let i2c_play steps =
  let steps = ref ((3, 60, ignore) :: steps) and k = ref 0 in
  fun ~out ~oe ->
    match !steps with
    | [] -> I.mix 3 ~out ~oe
    | (v, len, see) :: r ->
      let pads = I.mix v ~out ~oe in
      Int.incr k;
      if !k >= len then (see pads; k := 0; steps := r);
      pads
;;

let spi_side = Pair.side ~alt:0x08 ~outputs:[ 4, 0; 5, 1; 6, 2 ] (Protocols.spi_controller ~cs:0 ~sck:1 ~mosi:2 ~miso:3 ~hp:4)

let%expect_test "demo F3 1: SPI controller on uo[4..6] and ui[6] with the FIFOs, beside an I2C EEPROM on uio[0..1] with the table" =
  let p = E.join spi_side Test_two.(device `Eeprom) in
  printf "own %02x, owners %02x, alt_a %02x, alt_b %02x, out_sel %04x\n" p.own p.owners p.pins.alt_a p.pins.alt_b p.pins.out_sel;
  let t = H.create () in
  E.load t p;
  H.clear_coverage t;
  Test_two.table t;
  let send = [ 0x9F; 0x00; 0xA5; 0x7E; 0x01; 0xFF ] and reply = [ 0x13; 0xEF; 0x40; 0x18; 0x80; 0x7F ] in
  let spi, spi_got = spi_target reply in
  t.ui <- (fun ~uo -> spi ~cs:(uo land 1) ~sck:((uo lsr 1) land 1) ~mosi:((uo lsr 2) land 1) lsl 3);
  let acks = ref [] and read = ref [] in
  let q = 25 in
  let ack b = acks := b :: !acks and got v = read := v :: !read in
  t.device
  <- i2c_play
       (I.start q @ List.concat_map [ 0xA0; 0x10 ] ~f:(I.send q ~ack) @ I.start q @ I.send q ~ack 0xA1 @ I.recv q ~got 0 @ I.recv q ~got 0 @ I.recv q ~got 1 @ I.stop q
        @ I.start q @ List.concat_map [ 0xA0; 0x20; 0xAA; 0x55 ] ~f:(I.send q ~ack) @ I.stop q);
  H.set t.i.host.cover_en 1;
  E.start t p;
  H.push_tx t send;
  H.cycles t 11000;
  let rx = pop_all t in
  printf "SPI: target got %s, controller got %s (sent back %s)\n" (hex (spi_got ())) (hex rx) (hex reply);
  printf "I2C: acknowledge bits %s; read %s; written %s\n" (String.concat (List.rev_map !acks ~f:Int.to_string)) (hex (List.rev !read)) (hex (List.map [ 0x20; 0x21 ] ~f:(fun k -> Table_env.host_read t (0xC00 + k))));
  let st = t.o.status in
  printf "own_err %b, both run %b\n" (H.getb st.own_err) (H.getb st.running && H.getb st.running_b);
  let viols = List.length (H.drain_vlog t) in
  let _, hit, all, lost, _ = E.coverage t p in
  printf "violations %d; edges covered A %d of %d, B %d of %d, updates lost %d\n" viols hit.(0) all.(0) hit.(1) all.(1) lost;
  [%expect {|
    own 07, owners 10, alt_a 08, alt_b 00, out_sel 0a98
    SPI: target got 9f 00 a5 7e 01 ff, controller got 13 ef 40 18 80 7f (sent back 13 ef 40 18 80 7f)
    I2C: acknowledge bits 0000000; read 70 77 7e; written aa 55
    own_err false, both run true
    violations 0; edges covered A 7 of 7, B 19 of 24, updates lost 0
    |}]
;;

let%expect_test "demo F3 2: B hears its I2C address and tells A over a wire; A sends one byte by UART on uo[7]" =
  let n = 16 in
  let a = Pair.side ~alt:0x20 ~outputs:[ 7, 2 ] (C.uart_tx_on ~on:5 ~pin:2 ~n ()) in
  let b = Pair.side ~address:0x50 (C.i2c_address_watch ~scl:0 ~sda:1 ~wire:0 ()) in
  let p = E.join a b in
  printf "own %02x, owners %02x, wire_own %d, warnings %d\n" p.own p.owners p.pins.wire_own (List.length (List.filter p.warnings ~f:(String.is_substring ~substring:"wire")));
  let t = H.create () in
  E.load t p;
  H.clear_coverage t;
  H.set t.i.host.open_drain 3;
  let q = 25 in
  let ack _ = () in
  let to_ addr = I.start q @ I.send q ~ack (addr * 2) @ I.stop q in
  t.device <- i2c_play (to_ 0x50 @ to_ 0x51 @ to_ 0x10 @ to_ 0x50 @ to_ 0x28 @ to_ 0x50);
  let levels = ref [] and up = ref [] and starts = ref [] in
  let run k = for _ = 1 to k do
      let w = t.model.wires and l = H.get t.o.uo_val lsr 3 in
      H.cycle t;
      if t.model.wires > w then up := t.cycle :: !up;
      let l' = H.get t.o.uo_val lsr 3 in
      if l = 1 && l' = 0 && (match !starts with s :: _ -> t.cycle - s > 10 * n * 2 | [] -> true) then starts := t.cycle :: !starts;
      levels := l' :: !levels
    done in
  H.set t.i.host.cover_en 1;
  H.push_tx t [ 0x41; 0x42; 0x43; 0x44 ];
  E.start t p;
  run 60;
  levels := []; starts := [];
  run 13000;
  let bytes, _ = Test_uart.decode_uart (List.rev !levels) ~n:(2 * n) in
  printf "matched %d of 6 addresses (3 are B's); UART sent %s%s\n" (List.length !up) (hex (List.map bytes ~f:fst)) (if List.for_all bytes ~f:snd then "" else ", a stop bit is low");
  printf "clocks from the wire to the start bit: %s\n" (String.concat ~sep:" " (List.rev_map !starts ~f:(fun s -> match List.find !up ~f:(fun u -> u < s) with Some u -> Int.to_string (s - u) | None -> "no wire before it")));
  let viols = List.length (H.drain_vlog t) in
  let _, hit, all, lost, _ = E.coverage t p in
  printf "own_err %b; violations %d; edges covered A %d of %d, B %d of %d, updates lost %d\n" (H.getb t.o.status.own_err) viols hit.(0) all.(0) hit.(1) all.(1) lost;
  [%expect {|
    own 04, owners 00, wire_own 1, warnings 0
    matched 3 of 6 addresses (3 are B's); UART sent 41 42 43
    clocks from the wire to the start bit: 1 1 1
    own_err false; violations 0; edges covered A 4 of 4, B 8 of 11, updates lost 0
    |}]
;;

let%expect_test "demo F3 3: a full-duplex UART on logical pin 0: uio[0] sends while ui[3] receives, one context" =
  let n = 50 in
  let spec = Protocols.with_uart_rx ~pin:0 (Protocols.uart_tx ~pin:0 ~n ()) in
  let t = H.create () in
  Table_env.load ~check:false t spec Spec.Host.default;
  ignore (Spec.compile ~warn:ignore ~rx_lanes:[ 0 ] spec : _ array);
  H.set t.i.host.alt_a 1;
  Layout.Lane_cfg.iter2 t.i.host.lane0 (Protocols.uart_rx_lane_cfg ~pin:0 ~n) ~f:H.set;
  let rs = Random.State.make [| 3 |] in
  let out = List.init 24 ~f:(fun _ -> Random.State.int rs 256) and inn = List.init 24 ~f:(fun _ -> Random.State.int rs 256) in
  let line = Array.of_list (List.init 137 ~f:(fun _ -> 1) @ List.concat_map inn ~f:(fun b -> List.concat_map (Test_uart.frame ~n b) ~f:(fun (l, d) -> List.init d ~f:(fun _ -> l)))) in
  let k = ref 0 in
  t.ui <- (fun ~uo:_ -> let v = if !k < Array.length line then line.(!k) else 1 in Int.incr k; v);
  let levels = ref [] and rx = ref [] and both = ref 0 in
  t.device <- (fun ~out ~oe -> let v = H.pullups ~out ~oe in levels := (v land 1) :: !levels; v);
  H.cycles t 10;
  H.clear_coverage t;
  k := 0;
  H.set t.i.host.cover_en 1;
  H.start t ();
  H.feed t out;
  for _ = 1 to 13500 do
    H.set t.i.host.rx_pop (Bool.to_int (not (H.getb t.o.status.rx_empty)));
    if not (H.getb t.o.status.rx_empty) then rx := H.get t.o.status.rx_data :: !rx;
    H.cycle t;
    if t.model.cur_loc > 1 && Lane_model.active t.model.lanes.(0) && t.model.lanes.(0).cnt > 0 then Int.incr both
  done;
  H.set t.i.host.rx_pop 0;
  let sent, _ = Test_uart.decode_uart (List.rev !levels) ~n in
  let ok name want got = printf "%s: %d bytes, %s\n" name (List.length got) (if List.equal Int.equal want got then "all right" else hex got) in
  ok "sent on uio[0]" out (List.filter_map sent ~f:(fun (b, stop) -> if stop then Some b else None));
  ok "received on ui[3]" inn (List.rev !rx);
  printf "clocks in which a byte goes out and one comes in: more than 8000: %b\n" (!both > 8000);
  let viols = List.length (H.drain_vlog t) in
  let hit, all = Table_env.edges_covered t spec in
  printf "violations %d, edges covered %d of %d\n" viols hit all;
  [%expect {|
    sent on uio[0]: 24 bytes, all right
    received on ui[3]: 24 bytes, all right
    clocks in which a byte goes out and one comes in: more than 8000: true
    violations 0, edges covered 8 of 9
    |}]
;;

(* demo 2 with everything on the new pins, through the chip's own pins and the host's SPI port: B hears the I2C bus on ui[3] and ui[4], the byte leaves on
   uo[7]. Also part of the recorded vectors (test/vectors/vectors.ml), so a finished netlist is replayed with it *)
let over_spi () =
  let module S = Spi_host in
  let n = 16 in
  let a = Pair.side ~alt:0x20 ~outputs:[ 7, 2 ] (C.uart_tx_on ~on:5 ~pin:2 ~n ()) in
  let b = Pair.side ~alt:0x03 ~address:0x50 (C.i2c_address_watch ~scl:0 ~sda:1 ~wire:0 ()) in
  let p = E.join a b in
  let t = S.create () in
  let tr = Test_loader.transport t (ref 0) in
  let ok what r = printf "%s: %s\n" what (match r with Ok () -> "Ok" | Error e -> e) in
  ok "load" (Pair.load tr p);
  S.write t ~space:S.Space.csr ~addr:5 [ 0x50 ];
  let q = 25 in
  let ack _ = () in
  let to_ addr = I.start q @ I.send q ~ack (addr * 2) @ I.stop q in
  let play = i2c_play (to_ 0x50 @ to_ 0x51 @ to_ 0x50) in
  let on = ref false in
  t.ui <- (fun ~uo:_ -> if !on then play ~out:0 ~oe:0 land 3 else 3);
  S.write t ~space:S.Space.tx ~addr:0 [ 0x41; 0x42; 0x43 ];
  ok "start" (Loader.start_checked ~packet_lanes:0 tr (Pair.image p));
  on := true;
  let levels = ref [] in
  for _ = 1 to 6000 do S.tick t; levels := ((S.get t.o.dbg lsr 3) land 1) :: !levels done;
  let bytes, _ = Test_uart.decode_uart (List.rev !levels) ~n:(2 * n) in
  printf "uo[7] sent %s; registers %s; own_err %s\n" (hex (List.map bytes ~f:fst)) (hex (S.read t ~space:S.Space.csr ~addr:0x43 5)) (hex (S.read t ~space:S.Space.csr ~addr:0x57 1))
;;

let%expect_test "demo F3 2 over the host port: the bus on ui[3..4], the answer on uo[7]" =
  over_spi ();
  [%expect {|
    load: Ok
    start: Ok
    uo[7] sent 41 42; registers 20 03 00 a0 01; own_err 00
    |}]
;;
