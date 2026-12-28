(* Four devices that need compute records (version 4, F2; specs: src/compute_specs.ml), with the host idle from [start] on. Each is judged from outside by
   code written from the protocol's rules, not from the spec: the LIN node and checksum of test_lin.ml, a CRC-8 as SMBus 2.0 states it (x^8 + x^2 + x + 1,
   MSB first, start 0) [Memory: not re-read], an own UART decoder. Every run also has faults on the wire. Lockstep with the model runs throughout.
   Planted bugs in the specs: mutation/mutate.py, "demo: ...". *)

open! Base
open! Stdio
open Spex
module H = Harness
module E = Table_env
module L = Test_lin

let hex = L.hex

(* the outside's levels on [pin], one per cycle, then high; [see] gets the pads of every cycle *)
let play ?(see = ignore) (t : H.t) ~pin levels =
  let w = Array.of_list levels and k = ref 0 in
  t.device
  <- (fun ~out ~oe ->
       let mine = if !k < Array.length w then w.(!k) else 1 in
       Int.incr k;
       let lines = H.pullups ~out ~oe in
       let pads = if mine = 1 then lines else lines land lnot (1 lsl pin) in
       see pads;
       pads);
  H.cycles t (Array.length w)
;;

let host_bytes t ~base n = List.init n ~f:(fun k -> E.host_read t (base + k))

(* ---- LIN, both directions ---- *)

let good_loc (spec : Spec.t) name = List.findi_exn spec.locs ~f:(fun _ l -> String.equal l.name name) |> fst

(* how often each of the named locations was entered, by the coverage of its first edge *)
let visits t spec names =
  String.concat ~sep:", " (List.map names ~f:(fun name -> let n, _, _ = H.coverage t ~loc:(good_loc spec name) ~e:0 in Printf.sprintf "%s %d" name n))
;;

let lin_run () =
  let publish = L.pid 0x21 and subscribe = L.pid 0x10 and data = [ 0xFF; 0x80; 0x7F; 0x01 ] in
  let spec = Compute_specs.lin_responder ~pin:0 ~n:L.n ~len:4 ~publish ~subscribe () in
  let t = H.create () in
  E.load t spec (Compute_specs.host ());
  E.fill t ~base:(0x800 + publish) data;
  E.fill t ~base:(0x800 + subscribe) [ 0; 0; 0; 0 ];
  E.set_table t ~base:0x800 ~size:256;
  H.set t.i.host.open_drain 1;
  let d = L.create_node [] in
  let see pads = L.node_step d (pads land 1) in
  let header id = L.frame_wave [ 0x55; L.pid id ] @ List.init (40 * L.n) ~f:(fun _ -> 1) in
  (* another node pulls the bus low for 6 bits while the answer's second byte is sent: the responder must let go at the first bit that differs *)
  let collision =
    let w = Array.of_list (header 0x21) in
    let at = (34 * L.n) + (24 * L.n) in
    Array.iteri w ~f:(fun k _ -> if k >= at && k < at + (6 * L.n) then w.(k) <- 0);
    Array.to_list w
  in
  let sent bytes ?(brk = 13) ?(cks = L.checksum (subscribe :: bytes)) ?(sync = 0x55) () = L.frame_wave ~brk ((sync :: subscribe :: bytes) @ [ cks ]) in
  let n =
    E.alone t (fun () ->
      play t ~pin:0 ~see
        (List.concat
           [ List.init 200 ~f:(fun _ -> 1); header 0x21; sent [ 0x01; 0xFE; 0x01; 0xF0 ] (); header 0x3C (* not ours *); sent [ 9; 9; 9; 9 ] ~sync:0x54 (); sent [ 8; 8; 8; 8 ] ~brk:9 ()
           ; header 0x21; collision; sent [ 0xDE; 0xAD; 0xBE; 0xEF ] ~cks:(L.checksum [ subscribe; 0xDE; 0xAD; 0xBE; 0xEF ] lxor 1) () ]))
  in
  List.iter (List.rev d.frames) ~f:(printf "  on the wire: %s\n");
  printf "irq %b\n" (H.getb t.o.status.irq);
  E.report t spec n;
  printf "entered: %s\n" (visits t spec [ "good"; "bad"; "p_cks" ]);
  printf "the table's bytes from %02x on: %s\n" subscribe (hex (host_bytes t ~base:(0x800 + subscribe) 4))
;;

let%expect_test "LIN responder: publishes with its own checksum, checks what the commander sends; a bad sync, a short break, a wrong checksum" =
  lin_run ();
  [%expect {|
      on the wire: sync 55, PID 61 (ID 21, parity ok), data [ff 80 7f 01], checksum 9d ok
      on the wire: sync 55, PID 50 (ID 10, parity ok), data [01 fe 01 f0], checksum bd ok
      on the wire: sync 55, PID 3c (ID 3c, parity ok), data [], checksum none
      on the wire: sync 54 BAD, PID 50 (ID 10, parity ok), data [09 09 09 09], checksum 8b ok
      on the wire: sync 55, PID 61 (ID 21, parity ok), data [ff 80 7f 01], checksum 9d ok
      on the wire: sync 55, PID 61 (ID 21, parity ok), data [ff 80], checksum c0 BAD
      on the wire: sync 55, PID 50 (ID 10, parity ok), data [de ad be ef], checksum 75 BAD
    irq true
    host port idle for 63176 cycles; tbl_late false, stores lost 0, violations 0, coverage overrun false, edges covered 54 of 62
    entered: good 1, bad 1, p_cks 2
    the table's bytes from 50 on: de ad be ef
    |}]
;;

(* ---- the LIN checker in the Check role ---- *)

let%expect_test "LIN checksum checker (Check role): lengths 2, 4 and 8 from the identifier; one wrong bit in data, checksum or identifier is logged" =
  let spec = Compute_specs.lin_checker ~pin:0 ~n:L.n in
  let frame ?(flip = -1) id data =
    let b = [ 0x55; L.pid id ] @ data @ [ L.checksum (L.pid id :: data) ] in
    L.frame_wave (List.mapi b ~f:(fun k v -> if k = flip then v lxor 0x10 else v))
  in
  let two = [ 0xFF; 0xFF ] and four = [ 0; 0; 0; 0 ] and eight = [ 0x80; 0x80; 0x80; 0x80; 0xFE; 0x02; 0x55; 0xAA ] in
  let run name waves =
    let t = H.create () in
    E.load t spec Spec.Host.default;
    let n =
      H.set t.i.host.role Layout.Role.check;
      t.device <- (fun ~out:_ ~oe:_ -> 0xFF);
      H.set t.i.host.cover_en 1;
      H.start t ~role:Layout.Role.check ();
      let from = t.cycle in
      play t ~pin:0 (List.init 200 ~f:(fun _ -> 1) @ List.concat waves);
      t.cycle - from
    in
    let drove = H.get t.o.pins_oe <> 0 in
    let log = H.drain_vlog t in
    printf "%s (%d cycles, drove a pin %b): %s\n" name n drove
      (if List.is_empty log then "nothing logged" else String.concat ~sep:"; " (List.map log ~f:(fun v -> Printf.sprintf "%s in %s" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name)))
  in
  run "good frames of 2, 4 and 8" [ frame 0x05 two; frame 0x20 four; frame 0x3A eight; frame 0x15 two ];
  run "a data bit in each" [ frame 0x05 two ~flip:2; frame 0x20 four ~flip:5; frame 0x3A eight ~flip:9 ];
  run "an identifier bit" [ frame 0x05 two ~flip:1 ];
  run "a checksum bit, then a good frame" [ frame 0x20 four ~flip:6; frame 0x20 four ];
  run "a frame without its checksum, then a good one" [ L.frame_wave [ 0x55; L.pid 0x20; 1; 2; 3; 4 ]; frame 0x20 four ];
  run "the classic checksum (without the identifier)" [ L.frame_wave ([ 0x55; L.pid 0x05 ] @ two @ [ L.checksum two ]) ];
  [%expect {|
    good frames of 2, 4 and 8 (33736 cycles, drove a pin false): nothing logged
    a data bit in each (26760 cycles, drove a pin false): TIMEOUT in wrong_checksum; TIMEOUT in wrong_checksum; TIMEOUT in wrong_checksum
    an identifier bit (7176 cycles, drove a pin false): TIMEOUT in wrong_checksum
    a checksum bit, then a good frame (16968 cycles, drove a pin false): TIMEOUT in wrong_checksum
    a frame without its checksum, then a good one (16264 cycles, drove a pin false): nothing logged
    the classic checksum (without the identifier) (7176 cycles, drove a pin false): TIMEOUT in wrong_checksum
    |}]
;;

(* ---- the UART frame ---- *)

let un = 64

let uart_levels ?(gap = 1) bytes =
  List.concat_map bytes ~f:(fun b -> List.concat_map ((0 :: List.init 8 ~f:(fun j -> (b lsr j) land 1)) @ List.init gap ~f:(fun _ -> 1)) ~f:(fun v -> List.init un ~f:(fun _ -> v)))
;;

(* a decoder of 8N1: a start bit, samples in the bits' middles; "?" = a low stop bit *)
let uart_decoder ~pin =
  let left = ref [] and k = ref 0 and got = ref [] and out = ref [] in
  (fun pads ->
    let v = (pads lsr pin) land 1 in
    (match !left with
     | [] -> if v = 0 then (left := List.init 10 ~f:(fun j -> (un / 2) + (j * un)); k := 0; got := [])
     | at :: rest ->
       Int.incr k;
       if !k = at
       then (
         got := v :: !got;
         left := rest;
         if List.is_empty rest
         then (
           match !got with
           | stop :: bits -> out := (if stop = 0 then "?" else Printf.sprintf "%02x" (List.fold (List.take bits 8) ~init:0 ~f:(fun a b -> (a * 2) + b))) :: !out
           | [] -> ())))), fun () -> let r = String.concat ~sep:" " (List.rev !out) in out := []; r
;;

let zero_sum l = l @ [ (256 - (List.sum (module Int) l ~f:Fn.id % 256)) % 256 ]

let%expect_test "UART frame with its length first: checked, stored and answered; wrong sums, lengths, a gap, a framing error" =
  let spec = Compute_specs.uart_frame ~rx:0 ~tx:1 ~n:un ~idle_end:(4 * un) () in
  let t = H.create () in
  E.load t spec (Compute_specs.host ());
  E.set_table t ~base:0x800 ~size:256;
  let see, take = uart_decoder ~pin:1 in
  let quiet k = List.init (k * un) ~f:(fun _ -> 1) in
  let frame data = zero_sum (List.length data :: data) in
  let send name ?gap bytes = play t ~pin:0 ~see (uart_levels ?gap bytes @ quiet 50); printf "%s: answer %s\n" name (match take () with "" -> "none" | s -> s) in
  let n =
    E.alone t (fun () ->
      play t ~pin:0 ~see (quiet 5);
      send "3 bytes" (frame [ 0xA5; 0xFF; 0x01 ]);
      send "none" (frame []);
      send "32 bytes" (frame (List.init 32 ~f:(fun k -> k * 9 land 255)));
      send "3 bytes, half a bit more between them" ~gap:2 (frame [ 1; 2; 3 ]);
      send "a wrong sum" (List.mapi (frame [ 1; 2; 3 ]) ~f:(fun k v -> if k = 2 then v lxor 0x40 else v));
      send "length 33" [ 33 ];
      send "it stops after 2 of 3 bytes" [ 3; 1; 2 ];
      send "good again" (frame [ 0x77; 0x88 ]))
  in
  printf "wanted: %s, %s, %s and %s\n" (hex (zero_sum [ 6; 3 ])) (hex (zero_sum [ 6; 0 ])) (hex (zero_sum [ 6; 32 ])) (hex (zero_sum [ 6; 2 ]));
  E.report t spec n;
  printf "the table: %s\n" (hex (host_bytes t ~base:0x800 5));
  [%expect {|
    3 bytes: answer 06 03 f7
    none: answer 06 00 fa
    32 bytes: answer 06 20 da
    3 bytes, half a bit more between them: answer 06 03 f7
    a wrong sum: answer 15
    length 33: answer 15
    it stops after 2 of 3 bytes: answer none
    good again: answer 06 02 f8
    wanted: 06 03 f7, 06 00 fa, 06 20 da and 06 02 f8
    host port idle for 64000 cycles; tbl_late false, stores lost 0, violations 0, coverage overrun false, edges covered 43 of 50
    the table: 77 88 03 1b 24
    |}]
;;

(* ---- the I2C sensor with PEC ---- *)

let crc8 bytes =
  List.fold bytes ~init:0 ~f:(fun c b ->
    List.fold (List.init 8 ~f:Fn.id) ~init:(c lxor b) ~f:(fun c _ -> if c land 0x80 <> 0 then ((c lsl 1) lxor 0x07) land 0xFF else (c lsl 1) land 0xFF))
;;

let%expect_test "I2C sensor: 16-bit registers at twice the register's number, PEC sent; wrong address, more bytes than a word" =
  printf "the oracle's check value for \"123456789\": %02x\n" (crc8 (List.map (String.to_list "123456789") ~f:Char.to_int));
  let t = H.create () in
  let spec = Compute_specs.i2c_sensor_pec ~scl:0 ~sda:1 () in
  let content k = ((k * 37) + (k / 256 * 11) + 5) land 0xFF in
  E.load t spec (Compute_specs.host ());
  E.fill t ~base:0x800 (List.init 512 ~f:content);
  E.set_table t ~base:0x800 ~size:512 ~ro:true;
  H.set t.i.host.open_drain 3;
  H.set t.i.host.match_addr 0x48;
  t.device <- (fun ~out:_ ~oe:_ -> 0xFF);
  let bad = ref 0 in
  let n =
    E.alone t (fun () ->
      H.cycles t 20;
      let x ?write ?read ?(addr = 0x48) () = Test_table_devices.i2c_transfer t ~q:25 ~addr ?write ?read () in
      let word r =
        let acks, got = x ~write:[ r ] ~read:3 () in
        let want = [ content (2 * r); content ((2 * r) + 1) ] in
        let pec = crc8 ([ 0x90; r; 0x91 ] @ want) in
        if not (List.equal Int.equal got (want @ [ pec ]) && List.for_all acks ~f:(fun a -> a = 0)) then Int.incr bad;
        got, want @ [ pec ]
      in
      List.iter [ 0; 1; 0x7F; 0x80; 0xFF ] ~f:(fun r -> let got, want = word r in printf "register %02x: %s, wanted %s\n" r (hex got) (hex want));
      List.iter (List.range 0 256 ~stride:11) ~f:(fun r -> ignore (word r : int list * int list));
      let acks, got = x ~addr:0x49 ~write:[ 3 ] ~read:3 () in
      printf "address 49: %s; read %s\n" (String.concat ~sep:" " (List.map acks ~f:(fun a -> if a = 0 then "ACK" else "NACK"))) (hex got);
      ignore (word 5 : int list * int list);
      let _, got = x ~read:1 () in
      printf "one byte, no register: %s\n" (hex got);
      ignore (word 6 : int list * int list))
  in
  printf "wrong answers: %d\n" !bad;
  E.report t spec n;
  [%expect {|
    the oracle's check value for "123456789": f4
    register 00: 05 2a f0, wanted 05 2a f0
    register 01: 4f 74 a2, wanted 4f 74 a2
    register 7f: bb e0 f1, wanted bb e0 f1
    register 80: 10 35 8a, wanted 10 35 8a
    register ff: c6 eb ba, wanted c6 eb ba
    address 49: NACK NACK NACK; read ff ff ff
    one byte, no register: c1
    wrong answers: 0
    host port idle for 188520 cycles; tbl_late false, stores lost 0, violations 0, coverage overrun false, edges covered 34 of 46
    |}]
;;

let%expect_test "the compiler's report on the four demos, and the loader takes their images" =
  let publish = L.pid 0x21 and subscribe = L.pid 0x10 in
  let host = Compute_specs.host () in
  List.iter
    [ Compute_specs.lin_responder ~pin:0 ~n:L.n ~len:4 ~publish ~subscribe (), host
    ; Compute_specs.lin_checker ~pin:0 ~n:L.n, Spec.Host.default
    ; Compute_specs.uart_frame ~rx:0 ~tx:1 ~n:un ~idle_end:(4 * un) (), host
    ; Compute_specs.i2c_sensor_pec ~scl:0 ~sda:1 (), host
    ]
    ~f:(fun (spec, host) ->
      List.iter (Spec.compute_report spec) ~f:(printf "%s\n");
      let i = Loader.of_spec ~host spec in
      printf "  %d locations, %d records; compute records: %s\n" (List.length spec.locs) (List.nth_exn i.header 12) (Option.value (Loader.compute_faults i) ~default:"taken"));
  [%expect {|
    lin_responder: compute record sync_is: 1 operations, 4 cycles added, age 7 of 15
    lin_responder: compute record pid_is: 2 operations, 5 cycles added, age 8 of 15
    lin_responder: compute record pid_is2: 1 operations, 4 cycles added, age 7 of 15
    lin_responder: compute record p_set_len: 1 operations, 4 cycles added, age 7 of 15
    lin_responder: compute record p_add: 2 operations, 5 cycles added, age 13 of 15
    lin_responder: compute record p_more: 2 operations, 5 cycles added, age 13 of 15
    lin_responder: compute record s_set_len: 1 operations, 4 cycles added, age 7 of 15
    lin_responder: compute record s_sum: 3 operations, 6 cycles added, age 9 of 15
    lin_responder: compute record k_is: 3 operations, 6 cycles added, age 9 of 15
      38 locations, 62 records; compute records: taken
    lin_checker: compute record sync_is: 1 operations, 4 cycles added, age 7 of 15
    lin_checker: compute record len_is: 4 operations, 7 cycles added, age 10 of 15
    lin_checker: compute record len_4is: 2 operations, 5 cycles added, age 8 of 15
    lin_checker: compute record len_2is: 1 operations, 4 cycles added, age 7 of 15
    lin_checker: compute record sum: 3 operations, 6 cycles added, age 9 of 15
    lin_checker: compute record k_is: 3 operations, 6 cycles added, age 9 of 15
      23 locations, 23 records; compute records: taken
    uart_frame: compute record len_is: 3 operations, 6 cycles added, age 13 of 15
    uart_frame: compute record len_0is: 1 operations, 4 cycles added, age 7 of 15
    uart_frame: compute record sum: 2 operations, 5 cycles added, age 8 of 15
    uart_frame: compute record k_is: 2 operations, 5 cycles added, age 12 of 15
    uart_frame: compute record no: 1 operations, 4 cycles added, age 13 of 15
    uart_frame: compute record l_set: 1 operations, 4 cycles added, age 7 of 15
    uart_frame: compute record s_set: 2 operations, 5 cycles added, age 8 of 15
      31 locations, 31 records; compute records: taken
    i2c_sensor_pec: compute record clear: 1 operations, 4 cycles added, age 9 of 15
    i2c_sensor_pec: compute record addr_c: 3 operations, 6 cycles added, age 15 of 15
    i2c_sensor_pec: compute record addr_x: 1 operations, 4 cycles added, age 15 of 15
    i2c_sensor_pec: compute record reg_c: 3 operations, 6 cycles added, age 15 of 15
    i2c_sensor_pec: compute record reg_x: 1 operations, 4 cycles added, age 15 of 15
    i2c_sensor_pec: compute record times_2: 5 operations, 8 cycles added, age 11 of 15
    i2c_sensor_pec: compute record word: 1 operations, 4 cycles added, age 7 of 15
    i2c_sensor_pec: compute record send_c: 3 operations, 6 cycles added, age 15 of 15
    i2c_sensor_pec: compute record send_x: 1 operations, 4 cycles added, age 15 of 15
    i2c_sensor_pec: compute record more: 1 operations, 4 cycles added, age 7 of 15
    i2c_sensor_pec: compute record pec_is: 1 operations, 4 cycles added, age 7 of 15
      23 locations, 40 records; compute records: taken
    |}]
;;
