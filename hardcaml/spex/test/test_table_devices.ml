(* Version 3, T1.5 test 4: four devices that answer from the data table with the host port idle and coverage on (specs: src/devices.ml).
   Each is judged by a controller written here from the protocol's rules, not from the spec: I2C from UM10204 and the 24C02 / LM75 data sheets, SPI
   flash from the JEDEC command set (03h, 0Bh, 9Fh, 05h), 1-Wire from the DS18B20 data sheet [all Memory: not re-read]. The same waveforms go through sigrok's
   decoders in test/sigrok/sigrok_check.py. Lockstep with the model runs throughout (harness.ml).
   Planted bugs: mutation/mutate.py, "table: ...". *)

open! Base
open! Stdio
open Spex
module H = Harness
module E = Table_env

let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let of_bits_msb l = List.fold l ~init:0 ~f:(fun a b -> (a * 2) + b)

(* ---- a controller as a list of steps: (levels it drives on its pins, cycles, what to do with the pins at the step's end) ---- *)
type step = int * int * (int -> unit)

(** Play the steps: [mix] = the pads from the controller's levels and the chip's drive. *)
let play (t : H.t) ~mix (steps : step list) =
  let left = ref steps and n = ref 0 in
  t.device
  <- (fun ~out ~oe ->
       match !left with
       | [] -> failwith "play: past the end"
       | (lv, len, f) :: rest ->
         let pads = mix lv ~out ~oe in
         Int.incr n;
         if !n >= len
         then (
           f pads;
           left := rest;
           n := 0);
         pads);
  let last = ref 0xFF in
  let f = t.device in
  t.device
  <- (fun ~out ~oe ->
       last := f ~out ~oe;
       !last);
  while not (List.is_empty !left) do
    H.cycle t
  done;
  (* the lines stay as they are until the next transfer *)
  t.device <- (fun ~out:_ ~oe:_ -> !last)
;;

(* ---- I2C ---- *)
let scl = 0
let sda = 1

(** [q] = a quarter of the SCL period in cycles. SDA changes in the middle of SCL low, except in START and STOP. *)
module I2c = struct
  let lv c d = c lor (d lsl 1)
  let nop_ (_ : int) = ()
  let start q : step list = [ lv 0 1, q, nop_; lv 1 1, 2 * q, nop_; lv 1 0, q, nop_; lv 0 0, q, nop_ ]
  let stop q : step list = [ lv 0 0, 2 * q, nop_; lv 1 0, q, nop_; lv 1 1, 4 * q, nop_ ]
  let bit q ?(see = nop_) d : step list = [ lv 0 d, q, nop_; lv 1 d, q, (fun p -> see ((p lsr sda) land 1)); lv 1 d, q, nop_; lv 0 d, q, nop_ ]

  (** Send a byte; [ack] gets the acknowledge bit (0 = acknowledged). *)
  let send q ~ack v = List.concat_map (List.init 8 ~f:(fun k -> (v lsr (7 - k)) land 1)) ~f:(fun b -> bit q b) @ bit q ~see:ack 1

  (** Read a byte and answer [ack] (0 = more). *)
  let recv q ~got ack =
    let r = ref [] in
    List.concat (List.init 8 ~f:(fun _ -> bit q ~see:(fun b -> r := b :: !r) 1))
    @ bit q ~see:(fun _ -> got (of_bits_msb (List.rev !r)); r := []) ack

  let mix v ~out ~oe =
    let low = lnot out land oe in
    0xFC lor (v land 3 land lnot low)
end

(** One transfer: optional writes, optional reads after a repeated START (or a START if nothing was written). *)
let i2c_transfer t ~q ~addr ?write ?(read = 0) () =
  let acks = ref [] and got = ref [] in
  let ack b = acks := b :: !acks in
  let w = match write with None -> [] | Some l -> I2c.start q @ List.concat_map ((addr * 2) :: l) ~f:(I2c.send q ~ack) in
  let r =
    if read = 0 then []
    else
      I2c.start q
      @ I2c.send q ~ack ((addr * 2) + 1)
      @ List.concat (List.init read ~f:(fun k -> I2c.recv q ~got:(fun v -> got := v :: !got) (Bool.to_int (k = read - 1))))
  in
  play t ~mix:I2c.mix (w @ r @ I2c.stop q);
  List.rev !acks, List.rev !got
;;

let i2c_setup kind ~address ~base ~size bytes =
  let t = H.create () in
  let spec = Devices.i2c_memory ~scl ~sda kind in
  E.load t spec (Devices.i2c_memory_host ());
  E.fill t ~base bytes;
  E.set_table t ~base ~size;
  H.set t.i.host.open_drain 3;
  H.set t.i.host.match_addr address;
  t.device <- (fun ~out:_ ~oe:_ -> 0xFF);
  t, spec
;;

let show what (acks, got) =
  printf "%s: %s%s\n" what
    (String.concat ~sep:" " (List.map acks ~f:(fun a -> if a = 0 then "ACK" else "NACK")))
    (if List.is_empty got then "" else "; read " ^ hex got)
;;

let eeprom_run ?(q = 25) () =
  let content = List.init 256 ~f:(fun k -> (k * 7) + 3 land 0xFF |> fun v -> v land 0xFF) in
  let t, spec = i2c_setup `Eeprom ~address:0x50 ~base:0x400 ~size:256 content in
  let x ?write ?read ?(addr = 0x50) () = i2c_transfer t ~q ~addr ?write ?read () in
  let n =
    E.alone t (fun () ->
      H.cycles t 20;
      show "wrong address 0x51" (x ~addr:0x51 ~write:[ 0x10 ] ());
      show "wrong address 0x51, read" (x ~addr:0x51 ~read:1 ());
      show "random read at 0x23" (x ~write:[ 0x23 ] ~read:1 ());
      show "page write at 0x10" (x ~write:[ 0x10; 0xDE; 0xAD; 0xBE; 0xEF; 0x00; 0xFF; 0x5A; 0xA5 ] ());
      show "read back" (x ~write:[ 0x10 ] ~read:9 ());
      show "sequential read over the end" (x ~write:[ 0xFE ] ~read:4 ());
      show "read on from the current address" (x ~read:2 ()))
  in
  printf "expected at 0x23, 0x18, FE, FF, 00 to 03: %s\n" (hex (List.map [ 0x23; 0x18; 0xFE; 0xFF; 0; 1; 2; 3 ] ~f:(List.nth_exn content)));
  E.report t spec n
;;

let%expect_test "I2C EEPROM (24C02 class) from the table, 400 kHz" =
  eeprom_run ();
  [%expect {|
    wrong address 0x51: NACK NACK
    wrong address 0x51, read: NACK; read ff
    random read at 0x23: ACK ACK ACK; read f8
    page write at 0x10: ACK ACK ACK ACK ACK ACK ACK ACK ACK ACK
    read back: ACK ACK ACK; read de ad be ef 00 ff 5a a5 ab
    sequential read over the end: ACK ACK ACK; read f5 fc 03 0a
    read on from the current address: ACK; read 11 18
    expected at 0x23, 0x18, FE, FF, 00 to 03: f8 ab f5 fc 03 0a 11 18
    host port idle for 38495 cycles; tbl_late false, stores lost 0, violations 0, coverage overrun false, edges covered 20 of 24
    |}]
;;

let sensor_run ?(q = 25) () =
  (* LM75-like: 0 temperature 25.5 C = 1980h, 1 configuration, 2 hysteresis 75 C, 3 limit 80 C *)
  let t, spec = i2c_setup `Registers ~address:0x48 ~base:0x800 ~size:16 [ 0x19; 0x80; 0x00; 0x00; 0x4B; 0x00; 0x50; 0x00 ] in
  let x ?write ?read ?(addr = 0x48) () = i2c_transfer t ~q ~addr ?write ?read () in
  let n =
    E.alone t (fun () ->
      H.cycles t 20;
      show "wrong address 0x49" (x ~addr:0x49 ~write:[ 0 ] ());
      show "register 0, repeated START, two bytes" (x ~write:[ 0 ] ~read:2 ());
      show "register 3" (x ~write:[ 3 ] ~read:2 ());
      show "register 2" (x ~write:[ 2 ] ~read:2 ());
      show "write register 3 = 5500h" (x ~write:[ 3; 0x55; 0x00 ] ());
      show "register 3 again" (x ~write:[ 3 ] ~read:2 ()))
  in
  E.report t spec n
;;

let%expect_test "I2C register sensor from the table, 400 kHz" =
  sensor_run ();
  [%expect {|
    wrong address 0x49: NACK NACK
    register 0, repeated START, two bytes: ACK ACK ACK; read 19 80
    register 3: ACK ACK ACK; read 50 00
    register 2: ACK ACK ACK; read 4b 00
    write register 3 = 5500h: ACK ACK ACK ACK
    register 3 again: ACK ACK ACK; read 55 00
    host port idle for 25720 cycles; tbl_late false, stores lost 0, violations 0, coverage overrun false, edges covered 22 of 26
    |}]
;;

(* ---- SPI flash ---- *)
let cs, sck, mosi, miso = 0, 1, 2, 3

(** One frame in mode 0 with half period [h] cycles: send [out], then read [n] bytes. MISO is taken at SCK's rise. *)
let spi_frame ?(gap = 40) t ~h ~out ~n =
  let lv c k d = c lor (k lsl sck) lor (d lsl mosi) in
  let bits = List.concat_map out ~f:(fun v -> List.init 8 ~f:(fun k -> (v lsr (7 - k)) land 1)) in
  let got = ref [] in
  let quiet (_ : int) = () in
  let bit ?(see = quiet) d = [ lv 0 0 d, h, see; lv 0 1 d, h, quiet ] in
  let steps =
    [ lv 1 0 0, gap, quiet ]
    @ List.concat_map bits ~f:(fun d -> bit d)
    @ List.concat (List.init (8 * n) ~f:(fun _ -> bit ~see:(fun p -> got := ((p lsr miso) land 1) :: !got) 0))
    @ [ lv 0 0 0, h, quiet; lv 1 0 0, gap, quiet ]
  in
  play t steps ~mix:(fun v ~out ~oe ->
    let m = if (oe lsr miso) land 1 = 1 then (out lsr miso) land 1 else 1 in
    0xF0 lor (v land 7) lor (m lsl miso));
  List.map (List.chunks_of (List.rev !got) ~length:8) ~f:of_bits_msb
;;

let flash_byte a = if a < 0x9F then (if a < 0x10 && a >= 5 then 0x02 else 0xFF) else if a = 0x9F then 0xEF else if a = 0xA0 then 0x40 else if a = 0xA1 then 0x15 else if a < 0x100 then 0xFF else (a * 29) lxor (a lsr 8) land 0xFF

let flash_setup () =
  let t = H.create () in
  let spec = Devices.spi_flash ~cs ~sck ~mosi ~miso () in
  E.load t spec (Devices.spi_flash_host ());
  E.fill t ~base:0x800 (List.init 2048 ~f:(fun a -> flash_byte a land 0xFF));
  E.set_table t ~base:0x800 ~size:2048;
  t.device <- (fun ~out:_ ~oe:_ -> 0xF1);
  t, spec
;;

let flash_run ?(h = 10) ?(hf = 7) () =
  let t, spec = flash_setup () in
  let say what l want = printf "%s: %s%s\n" what (hex l) (if List.equal Int.equal l want then "" else "  WRONG, expected " ^ hex want) in
  let at a n = List.init n ~f:(fun k -> flash_byte ((a + k) % 2048) land 0xFF) in
  let n =
    E.alone t (fun () ->
      say "read ID (9F)" (spi_frame t ~h ~out:[ 0x9F ] ~n:3) [ 0xEF; 0x40; 0x15 ];
      say "status (05), twice" (spi_frame t ~h ~out:[ 0x05 ] ~n:2) [ 0x02; 0x02 ];
      say "read (03) at 0x0123" (spi_frame t ~h ~out:[ 0x03; 0x00; 0x01; 0x23 ] ~n:6) (at 0x123 6);
      say "read (03) at 0x57FE, over the end" (spi_frame t ~h ~out:[ 0x03; 0x00; 0x57; 0xFE ] ~n:4) (at 0x7FE 4);
      say "fast read (0B) at 0x0345" (spi_frame t ~h:hf ~out:[ 0x0B; 0x00; 0x03; 0x45; 0x00 ] ~n:5) (at 0x345 5);
      say "read ID again" (spi_frame t ~h ~out:[ 0x9F ] ~n:3) [ 0xEF; 0x40; 0x15 ])
  in
  E.report t spec n
;;

let%expect_test "SPI flash from the table: ID, status, read, fast read" =
  flash_run ();
  [%expect {|
    read ID (9F): ef 40 15
    status (05), twice: 02 02
    read (03) at 0x0123: f6 15 30 4f 6a 89
    read (03) at 0x57FE, over the end: c1 e4 ff ff
    fast read (0B) at 0x0345: d2 ed 08 2b 46
    read ID again: ef 40 15
    host port idle for 6297 cycles; tbl_late false, stores lost 0, violations 0, coverage overrun true, edges covered 24 of 43
    |}]
;;

(* For each command, every half period from 2 to 24 cycles, 4 phases: right bytes, or a violation; never wrong bytes and no violation. *)
let flash_speed k =
  let t, _ = flash_setup () in
  let at a n = List.init n ~f:(fun k -> flash_byte (a + k) land 0xFF) in
  let name, (out, n, want) = List.nth_exn
    [ "read ID", ([ 0x9F ], 3, at 0x9F 3); "read", ([ 0x03; 0; 1; 0x23 ], 4, at 0x123 4); "fast read", ([ 0x0B; 0; 3; 0x45; 0 ], 4, at 0x345 4) ]
    k
  in
      let slowest_bad = ref 1 and silent = ref 0 and caught = ref 0 in
      List.iter (List.range 2 25) ~f:(fun h ->
        List.iter [ 40; 41; 42; 43 ] ~f:(fun gap ->
          H.start t ();
          H.cycles t 20;
          let right = List.equal Int.equal (spi_frame ~gap t ~h ~out ~n) want in
          H.pulse t t.i.host.stop 1;
          H.cycles t 4;
          let viol = not (List.is_empty (H.drain_vlog t)) in
          if viol then Int.incr caught;
          if (not right) && not viol then Int.incr silent;
          if viol || not right then slowest_bad := h));
      let h = !slowest_bad + 1 in
      printf "%s: half period %d cycles, SCK %.2f MHz at 40 MHz; faster: %d runs caught, %d silently wrong\n" name h (20. /. Float.of_int h) !caught
        !silent
;;

let%expect_test "SPI flash: how fast read ID works" =
  flash_speed 0;
  [%expect {| read ID: half period 10 cycles, SCK 2.00 MHz at 40 MHz; faster: 32 runs caught, 0 silently wrong |}]
;;

let%expect_test "SPI flash: how fast read works" =
  flash_speed 1;
  [%expect {| read: half period 10 cycles, SCK 2.00 MHz at 40 MHz; faster: 32 runs caught, 0 silently wrong |}]
;;

let%expect_test "SPI flash: how fast fast read works" =
  flash_speed 2;
  [%expect {| fast read: half period 5 cycles, SCK 4.00 MHz at 40 MHz; faster: 12 runs caught, 0 silently wrong |}]
;;

(* ---- 1-Wire ---- *)

(** CRC-8 of Maxim's 1-Wire parts: x^8 + x^5 + x^4 + 1, LSB first. *)
let crc8 l =
  List.fold l ~init:0 ~f:(fun c b ->
    let c = ref (c lxor b) in
    for _ = 1 to 8 do
      c := if !c land 1 = 1 then (!c lsr 1) lxor 0x8C else !c lsr 1
    done;
    !c)
;;

let onewire_transfer (t : H.t) ~u ~send ~read =
  let quiet (_ : int) = () in
  let presence = ref false and got = ref [] in
  let steps =
    [ 1, 20 * u, quiet; 0, 480 * u, quiet; 1, 70 * u, (fun p -> presence := p land 1 = 0); 1, 430 * u, quiet ]
    @ List.concat_map send ~f:(fun v ->
      List.concat (List.init 8 ~f:(fun k -> if (v lsr k) land 1 = 1 then [ 0, 6 * u, quiet; 1, 64 * u, quiet ] else [ 0, 60 * u, quiet; 1, 10 * u, quiet ])))
    @ List.concat (List.init (8 * read) ~f:(fun _ -> [ 0, 6 * u, quiet; 1, 9 * u, (fun p -> got := (p land 1) :: !got); 1, 55 * u, quiet ]))
  in
  play t steps ~mix:(fun v ~out ~oe -> 0xFE lor (v land lnot (lnot out land oe) land 1));
  let bytes = List.map (List.chunks_of (List.rev !got) ~length:8) ~f:(List.foldi ~init:0 ~f:(fun k a b -> a lor (b lsl k))) in
  !presence, bytes
;;

let onewire_run ?(u = 10) () =
  (* 85 degrees C = 0550h, the power-on value; the alarm bytes, configuration, reserved bytes, then the CRC *)
  let pad = [ 0x50; 0x05; 0x4B; 0x46; 0x7F; 0xFF; 0x0C; 0x10 ] in
  let t = H.create () in
  let spec = Devices.onewire_sensor ~pin:0 ~u () in
  E.load t spec (Devices.onewire_sensor_host ());
  E.fill t ~base:0x800 (pad @ [ crc8 pad ] @ List.init 7 ~f:(fun _ -> 0xFF));
  E.set_table t ~base:0x800 ~size:16;
  H.set t.i.host.open_drain 1;
  t.device <- (fun ~out:_ ~oe:_ -> 0xFF);
  let say what (p, l) =
    printf "%s: presence %b%s%s\n" what p (if List.is_empty l then "" else "; read " ^ hex l)
      (if List.length l = 9 then Printf.sprintf "; CRC over all 9 bytes %02x" (crc8 l) else "")
  in
  let n =
    E.alone t (fun () ->
      say "skip ROM, read scratchpad" (onewire_transfer t ~u ~send:[ 0xCC; 0xBE ] ~read:9);
      say "skip ROM, convert (not answered)" (onewire_transfer t ~u ~send:[ 0xCC; 0x44 ] ~read:0);
      say "match ROM (not answered)" (onewire_transfer t ~u ~send:[ 0x55 ] ~read:1);
      say "read again, two bytes, then a reset" (onewire_transfer t ~u ~send:[ 0xCC; 0xBE ] ~read:2);
      say "and the whole scratchpad" (onewire_transfer t ~u ~send:[ 0xCC; 0xBE ] ~read:9))
  in
  E.report t spec n
;;

let%expect_test "1-Wire sensor (DS18B20 class) from the table" =
  onewire_run ();
  [%expect {|
    skip ROM, read scratchpad: presence true; read 50 05 4b 46 7f ff 0c 10 1c; CRC over all 9 bytes 00
    skip ROM, convert (not answered): presence true
    match ROM (not answered): presence true; read ff
    read again, two bytes, then a reset: presence true; read 50 05
    and the whole scratchpad: presence true; read 50 05 4b 46 7f ff 0c 10 1c; CRC over all 9 bytes 00
    host port idle for 218000 cycles; tbl_late false, stores lost 0, violations 0, coverage overrun false, edges covered 24 of 26
    |}]
;;
