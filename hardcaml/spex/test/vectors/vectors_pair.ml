(* Chip vectors with two contexts, the data table and [cov_wait] all on, set up and read back through the pins alone (version 3).
   vectors_chip.txt and vectors_g1.txt run one context with the table off.

   usage: vectors_pair.exe <dir>     writes <dir>/vectors_pair.txt, for synth/gl_replay.sh and synth/sdf_replay.sh (VEC=).
   Every scene checks its own result first: a recording of a wrong run must not become the reference.
   Like vectors_g1.ml, one value per pin and cycle: [at_fall] is not used. *)

open! Base
open! Stdio
open Spex
open Spex_test
module S = Spi_host
module T = Test_two

let want what ok = if not ok then failwith ("vectors_pair: " ^ what)
let ok what = function Ok x -> x | Error e -> failwith ("vectors_pair: " ^ what ^ ": " ^ e)
let csr t a = List.hd_exn (S.read t ~space:S.Space.csr ~addr:a 1)
let wr t a v = S.write t ~space:S.Space.csr ~addr:a v

(* load the pair, start both contexts with coverage, push [tx], run [n] cycles, stop; check that both ran on, that no coverage update was lost while
   some edge count of each context is not 0, and return the log's (time stamp, location, pins) entries *)
let run ?(prep = fun _ -> ()) ?(tx = []) ?(recover = 0) ~dev ~n (p : Pair.t) =
  let t = S.create () in
  let tr = S.frame t in
  let image = Pair.image p in
  ok "mode" (Loader.set_contexts tr ~cov_wait:true ~dual:true ~role_b:p.role_b ~own:p.own ~owners:p.owners);
  ok "load" (Loader.load tr image);
  want "two contexts and cov_wait are on" (csr t 0x50 land 0xE0 = 0xA0);
  Option.iter p.address ~f:(fun a -> wr t 5 [ a ]);
  prep t;
  S.ticks t 20;
  ok "start" (Loader.start_checked ~warn:ignore ~recover ~role:p.role_a ~cover:true ~packet_lanes:0 tr image);
  t.device <- dev; (* only now: an outside controller must not begin before the chip listens *)
  if not (List.is_empty tx) then S.push_tx t tx;
  let until = t.cycle + n in
  (* the host reads the status while both contexts run *)
  while t.cycle < until do
    want "A runs" (S.status t land 0x80 <> 0);
    want "B runs" (csr t 0x55 land 0x80 <> 0);
    S.ticks t 700
  done;
  want "own_err" (csr t 0x57 = 0);
  S.stop t;
  S.ticks t 20;
  want "coverage updates lost" (csr t 0x24 = 0);
  (* two edges per record *)
  let counts first last =
    List.sum (module Int) (List.range first last) ~f:(fun record ->
      let b = Array.of_list (S.read t ~space:S.Space.coverage ~addr:(record * 8) 8) in
      b.(3) + b.(7))
  in
  let r = Spec.region ~start_b:p.start_b p.spec in
  let a = counts 0 r.base_b and b = counts r.base_b r.records in
  want "coverage of both" (a > 0 && b > 0);
  let rec log k =
    let e = S.read t ~space:S.Space.vlog ~addr:0 6 in
    if k = 0 || List.for_all e ~f:(( = ) 0) then [] else e :: log (k - 1)
  in
  t, a, b, log 16

let table t =
  let tr = S.frame t in
  ok "table" (Loader.load_table tr ~records:(csr t 0x1E) ~base:0xC00 ~size:256 (List.init 256 ~f:(fun k -> k * 7 land 255)));
  wr t 4 [ 3 ]

(* context A is the EEPROM of the table, B the listening I2C checker, an outside controller reads three bytes and writes two *)
let eeprom () =
  let p = Two_env.join (T.device `Eeprom) (T.i2c_check ()) in
  let t, a, b, log = run ~prep:table ~dev:(T.outside_i2c ~addr:0x50 ~q:25 ()) ~n:11000 p in
  want "no violation" (List.is_empty log);
  want "the table was on, nothing late or dropped" (csr t 0x49 = 0x88 && csr t 0x4A = 0);
  (* the controller wrote AA 55 from table address 20h: read them back from the table *)
  want "bytes written" (List.equal Int.equal (List.drop (S.read t ~space:S.Space.pkt ~addr:0xC20 3) 1) [ 0xAA; 0x55 ]);
  printf "EEPROM + I2C checker: coverage A %d, B %d; " a b

(* SPI at 2.5 MHz: with cov_wait off this pair loses 30 of 246 updates *)
let spi () =
  let p = Two_env.join (Pair.side (Protocols.spi_controller_mode ~cpol:0 ~cpha:0 ~cs:0 ~sck:1 ~mosi:2 ~miso:3 ~hp:4)) T.check_spi in
  let _, a, b, log = run ~tx:[ 0x9F; 0; 0xA5; 0x7E; 1; 0xFF ] ~dev:(Test_two_faults.spi_dev ()) ~n:3000 p in
  want "no violation" (List.is_empty log);
  printf "SPI controller + SPI checker: coverage A %d, B %d; " a b

(* a device that acknowledges late: B logs it, VIOL pulses *)
let late () =
  let p = Two_env.join (T.i2c_ctrl 13) (T.i2c_check ~valid:18 ()) in
  let bus = fst (T.i2c_dev ()) in
  let now = ref 0 and prev = ref 3 and falls = ref 0 and fell = ref 0 in
  let dev ~out ~oe =
    Int.incr now;
    let v = bus ~out ~oe in
    if !prev land 1 = 1 && v land 1 = 0 then (Int.incr falls; fell := !now);
    let v = if !falls = 27 && !now < !fell + 44 && lnot out land oe land 2 = 0 then v lor 2 else v in
    prev := v;
    v
  in
  let _, a, b, log = run ~prep:(fun t -> wr t 4 [ 3 ]) ~tx:T.i2c_bytes ~recover:(Spec.index_of (T.i2c_ctrl 13).spec "nack") ~dev ~n:7500 p in
  want "one violation" (List.length log = 1);
  printf "I2C controller + checker, late ACK: coverage A %d, B %d, 1 violation; " a b

(* version 4, all at once: A is the UART frame with its length first (compute records, the table) that receives on ui[3] ([alt]) and answers on uo[7], B watches
   an I2C bus on uio[2..3] and sets a wire with a compute record. Coverage with [cov_wait]. The answers are decoded here from uo[7] *)
let frame () =
  let module C = Compute_specs in
  let n = 48 in
  let a = Pair.side ~host:(C.host ()) ~alt:1 ~outputs:[ 7, 1 ] (C.uart_frame ~rx:0 ~tx:1 ~n ~idle_end:(6 * n) ()) in
  let b = Pair.side ~address:0x50 (C.i2c_address_watch ~scl:2 ~sda:3 ~wire:0 ()) in
  let p = Two_env.join a b in
  let t = S.create () in
  let tr = S.frame t in
  ok "load" (Pair.load tr p);
  want "two contexts and cov_wait are on" (csr t 0x50 land 0xE0 = 0xA0);
  want "the pins' settings" (csr t 0x43 = 1 && csr t 0x44 = 0);
  wr t 5 [ 0x50 ];
  ok "table" (Loader.load_table tr ~records:(csr t 0x1E) ~base:0xC00 ~size:256 (List.init 256 ~f:(fun _ -> 0xEE)));
  S.ticks t 20;
  ok "start" (Loader.start_checked ~warn:ignore ~cover:true ~packet_lanes:0 tr (Pair.image p));
  let module I = Test_table_devices.I2c in
  let q = 40 in
  let to_ addr = I.start q @ I.send q ~ack:(fun _ -> ()) (addr * 2) @ I.stop q in
  let bus = Test_more_pins_demos.i2c_play (List.concat_map [ 0x50; 0x51; 0x50 ] ~f:to_) in
  t.device <- (fun ~out:_ ~oe:_ -> (bus ~out:0 ~oe:0 land 3) lsl 2);
  let byte v = List.concat_map ((0 :: List.init 8 ~f:(fun k -> (v lsr k) land 1)) @ [ 1; 1 ]) ~f:(fun l -> List.init (2 * n) ~f:(fun _ -> l)) in
  let quiet k = List.init (k * 2 * n) ~f:(fun _ -> 1) in
  (* a right frame of three bytes, and one with a wrong sum *)
  let line = Array.of_list (quiet 4 @ List.concat_map [ 3; 0x12; 0xA5; 0xFF; 0x47 ] ~f:byte @ quiet 40 @ List.concat_map [ 1; 0x33; 0 ] ~f:byte @ quiet 16) in
  let k = ref 0 in
  t.ui <- (fun ~uo:_ -> if !k < Array.length line then line.(!k) else 1);
  let levels = ref [] in
  while !k < Array.length line do
    S.tick t;
    Int.incr k;
    levels := ((S.get t.o.dbg lsr 3) land 1) :: !levels
  done;
  t.ui <- (fun ~uo:_ -> 1);
  let bytes, _ = Test_uart.decode_uart (List.rev !levels) ~n:(2 * n) in
  let sent = List.map bytes ~f:fst in
  if not (List.equal Int.equal sent [ 0x06; 3; 0xF7; 0x15 ]) then failwith ("vectors_pair: the answers on uo[7]: " ^ String.concat ~sep:" " (List.map sent ~f:(Printf.sprintf "%02x")));
  want "both run, nothing late" (S.status t land 0x80 <> 0 && csr t 0x55 land 0x80 <> 0 && csr t 0x57 = 0 && csr t 0x4A = 0);
  S.stop t;
  S.ticks t 20;
  want "coverage updates lost" (csr t 0x24 = 0);
  want "the bytes in the table" (List.equal Int.equal (List.drop (S.read t ~space:S.Space.pkt ~addr:0xC00 6) 1) [ 0x33; 0xA5; 0xFF; 0xEE; 0xEE ]);
  want "no violation" (List.for_all (S.read t ~space:S.Space.vlog ~addr:0 6) ~f:(( = ) 0));
  printf "UART frame + I2C address watcher (compute records, table, alt, uo, wire): "

let () =
  let dir = (Sys.get_argv ()).(1) in
  let buf = Buffer.create (1 lsl 22) and n = ref 0 and fresh = ref false in
  S.on_create := (fun _ -> fresh := true);
  S.on_tick := (fun t ->
    Int.incr n;
    Buffer.add_string buf (S.replay_line t ~fresh:!fresh);
    fresh := false);
  List.iter [ eeprom; spi; late; frame ] ~f:(fun f ->
    let before = !n in
    f ();
    printf "%d cycles\n" (!n - before));
  Out_channel.write_all (dir ^ "/vectors_pair.txt") ~data:(Buffer.contents buf);
  printf "wrote %d chip vectors of two contexts\n" !n
;;
