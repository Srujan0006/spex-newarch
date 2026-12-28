(* Host loader (src/loader.ml) through the chip's SPI pins only: image header and size,
   the spec region written (SPEC_LOCS, the main counts, then the region's records), verify and image_valid before start; refusals before any
   write; a corrupted transfer caught by the chip's CRC sweep; packet regions checked.
   Mutants (by hand, 2026-11-11): the loader writes only the first 8 locations (no zero
   fill): the full-load test fails (image_valid 0, leftovers of the earlier spec); [load]
   ignores image_valid: the bus-error test reports Ok. Mutants (by hand, 2026-12-02): the
   SPEC_LOCS frame left out: the full load fails (the chip sweeps all 64 locations against
   the spec region's CRC); the overlap check left out: the region test accepts lanes 0
   and 1 overlapping. *)

open! Base
open! Stdio
open Spex
module S = Spi_host

let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

(* a transport over the simulated SPI pins that counts write frames and can corrupt one *)
let transport ?(corrupt_frame = -1) t writes =
  let n = ref 0 in
  fun bytes ->
    let bytes =
      if List.hd_exn bytes land 0x80 = 0
      then (
        Int.incr writes;
        let k = !n in
        Int.incr n;
        if k = corrupt_frame then List.mapi bytes ~f:(fun i b -> if i = 10 then b lxor 0x01 else b) else bytes)
      else bytes
    in
    S.frame t bytes
;;

let show r = match r with Ok () -> "Ok" | Error e -> "Error: " ^ e

let flags t = List.hd_exn (S.read t ~space:S.Space.csr ~addr:6 1)

let%expect_test "image: header, size, zero-filled store" =
  let i = Loader.of_spec (Protocols.uart_tx ~pin:0 ~n:16 ()) in
  let b = Loader.to_bytes i in
  printf "%d bytes; header %s\n" (List.length b) (hex i.header);
  let o = Protocols.i2c_target ~scl:0 ~sda:1 () in
  List.iter [ "in the library's order", o; "with overflow first", Spec.overflow_first o ] ~f:(fun (what, s) ->
    let r = Spec.region s in
    printf "I2C target, %s: %d locations, %d with overflow, %d records\n" what (List.length s.locs) (List.count s.locs ~f:Spec.has_overflow) r.records);
  printf "CRC-32 matches the model's: %b\n"
    (Loader.crc32 i.store
     = Model.store_crc32 ~words:(2 * Loader.records i) (Spec.store_image (Protocols.uart_tx ~pin:0 ~n:16 ())));
  let c = Loader.of_spec ~rx_lanes:[ 1 ] (Protocols.can_uart_bridge ~can_pin:0 ~uart_pin:1 ~n:Test_can.n ~baud:16) in
  printf "CAN bridge needs lanes: %d\n" (List.nth_exn c.header 6 lsr 4);
  [%expect {|
    180 bytes; header 53 50 45 58 05 40 04 20 eb 2c 0f a9 03 01 20 03 00 00 00 00 ff 0f 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
    I2C target, in the library's order: 17 locations, 6 with overflow, 33 records
    I2C target, with overflow first: 17 locations, 6 with overflow, 24 records
    CRC-32 matches the model's: true
    CAN bridge needs lanes: 2
    |}]
;;

let%expect_test "full load over SPI over a larger spec, verify, image_valid, start, run" =
  let t = S.create () in
  let w = ref 0 in
  let tr = transport t w in
  (* leave another spec's records in the store first *)
  printf "first spec: %s\n" (show (Loader.load tr (Loader.of_spec (Protocols.i2c_target ~scl:0 ~sda:1 ()))));
  (* and junk in records 2 and 3 (the UART spec's region ends after record 2) and in
     records 126 and 127 (the packet area: the loader leaves it alone) *)
  List.iter [ 1; 63 ] ~f:(fun loc ->
    ignore (tr ([ S.Space.records; (loc lsl 6) lsr 8; (loc lsl 6) land 0xFF ] @ List.init 64 ~f:(fun k -> k + 1)) : int list));
  w := 0;
  let n = 16 in
  let levels = ref [] in
  t.trace <- Some (fun pins -> levels := (pins land 1) :: !levels);
  let r = Loader.load tr (Loader.of_spec (Protocols.uart_tx ~pin:0 ~n ())) in
  printf "UART spec: %s, %d write frames; packet area at 0xFC0: %s\n" (show r) !w
    (hex (List.tl_exn (S.read t ~space:S.Space.pkt ~addr:0xFC0 5)));  (* first byte: dummy 0 *)
  Loader.start tr;
  S.push_tx t [ 0x53; 0x50; 0x45; 0x58 ];
  S.ticks t (4 * 12 * n);
  let decoded, _ = Test_uart.decode_uart (List.rev !levels) ~n in
  printf "uio[0] decodes to %s; flags %02x\n" (hex (List.map decoded ~f:fst)) (flags t);
  [%expect {|
    first spec: Ok
    UART spec: Ok, 7 write frames; packet area at 0xFC0: 01 02 03 04
    uio[0] decodes to 53 50 45 58; flags 10
    |}]
;;

let%expect_test "refused before any write: version, lanes, corrupted file" =
  let t = S.create () in
  let w = ref 0 in
  let tr = transport t w in
  let i = Loader.of_spec (Protocols.uart_tx ~pin:0 ~n:16 ()) in
  let with_byte k v = { i with header = List.mapi i.header ~f:(fun j b -> if j = k then v else b) } in
  List.iter
    [ "format version 1", with_byte 4 1
    ; "needs 3 lanes", with_byte 6 ((3 lsl 4) lor Layout.num_edges)
    ; "a store byte flipped", { i with store = List.mapi i.store ~f:(fun j b -> if j = 90 then b lxor 0x80 else b) }
    ]
    ~f:(fun (name, img) ->
      w := 0;
      printf "%s: %s; write frames %d\n" name (show (Loader.load tr img)) !w);
  [%expect {|
    format version 1: Error: format version 1, chip has 5; write frames 0
    needs 3 lanes: Error: needs 3 lanes, chip has 2; write frames 0
    a store byte flipped: Error: image CRC b7bf3833 does not match its header a90f2ceb; write frames 0
    |}]
;;

(* F1.11. Only the loader guards against another version's records and against A's overflow records reaching into B *)
let%expect_test "format 5: other formats and records that overlap are refused before any write" =
  let t = S.create () in
  let w = ref 0 in
  let tr = transport t w in
  let one = Option.value_exn (Images.find "i2c_target") and two = Option.value_exn (Images.find "i2c_ctrl_check") in
  let img (i : Images.t) = Result.ok_or_failwith (Loader.of_bytes (Images.bytes i)) in
  let edit l i = { i with Loader.header = List.mapi i.Loader.header ~f:(fun j b -> Option.value (List.Assoc.find l j ~equal:Int.equal) ~default:b) } in
  let h (i : Loader.image) k = List.nth_exn i.header k in
  let try_ name i =
    w := 0;
    let r = Loader.load tr i in
    printf "%s: %s; write frames %d\n" name (show r) !w
  in
  List.iter [ 1; 2; 3; 4; 6 ] ~f:(fun v ->
    printf "file of format %d: %s\n" v (show (Result.map (Loader.of_bytes (Loader.to_bytes (edit [ 4, v ] (img one)))) ~f:ignore)));
  let a = img one in
  printf "I2C target: records %d, main_a %d\n" (h a 12) (h a 15);
  try_ "main count 0" (edit [ 15, 0 ] a);
  try_ "main count 65" (edit [ 15, 65 ] a);
  try_ "main count one more: the last overflow record is past the region" (edit [ 15, h a 15 + 1 ] a);
  try_ "context B's fields with one context" (edit [ 17, 1 ] a);
  try_ "byte 19 not zero" (edit [ 19, 1 ] a);
  try_ "as built" a;
  ignore (Result.ok_or_failwith (Loader.set_contexts tr ~dual:true));
  let b = img two in
  printf "I2C controller and checker: records %d, main_a %d, base_b %d, main_b %d\n" (h b 12) (h b 15) (h b 16) (h b 17);
  try_ "B's base one record lower: inside A's overflow records" (edit [ 16, h b 16 - 1 ] b);
  try_ "B's base one record higher: B's last record is past the region" (edit [ 16, h b 16 + 1 ] b);
  try_ "B's main count 0" (edit [ 17, 0 ] b);
  try_ "as built" b;
  [%expect {|
    file of format 1: Error: format version 1, this loader reads 5
    file of format 2: Error: format version 2, this loader reads 5
    file of format 3: Error: format version 3, this loader reads 5
    file of format 4: Error: format version 4, this loader reads 5
    file of format 6: Error: format version 6, this loader reads 5
    I2C target: records 24, main_a 17
    main count 0: Error: header bytes 13 to 19 do not agree: 1 contexts, table rule 0x20, main records 0, context B 0 from 0, stress 0x00, 0; write frames 0
    main count 65: Error: header bytes 13 to 19 do not agree: 1 contexts, table rule 0x20, main records 65, context B 0 from 0, stress 0x00, 0; write frames 0
    main count one more: the last overflow record is past the region: Error: the records end at record 25, the region has 24; write frames 0
    context B's fields with one context: Error: header bytes 13 to 19 do not agree: 1 contexts, table rule 0x20, main records 17, context B 1 from 0, stress 0x00, 0; write frames 0
    byte 19 not zero: Error: header bytes 13 to 19 do not agree: 1 contexts, table rule 0x20, main records 17, context B 0 from 0, stress 0x00, 1; write frames 0
    as built: Ok; write frames 17
    I2C controller and checker: records 23, main_a 13, base_b 13, main_b 8
    B's base one record lower: inside A's overflow records: Error: context A's records end at record 13, context B starts at 12; write frames 0
    B's base one record higher: B's last record is past the region: Error: context A's records end at record 13, context B starts at 14; write frames 0
    B's main count 0: Error: header bytes 13 to 19 do not agree: 2 contexts, table rule 0x30, main records 13, context B 0 from 13, stress 0x00, 0; write frames 0
    as built: Ok; write frames 18
    |}]
;;

let%expect_test "a corrupted transfer: image_valid 0, load fails, start refused" =
  let t = S.create () in
  let w = ref 0 in
  (* frame 0 is stop, 1 SPEC_LOCS, 2 the main counts, 3 records 0 and 1, 4 record 2: corrupt that one on the wire *)
  let tr = transport ~corrupt_frame:4 t w in
  printf "load: %s\n" (show (Loader.load tr (Loader.of_spec (Protocols.uart_tx ~pin:0 ~n:16 ()))));
  Loader.start tr;
  S.ticks t 20;
  let f = flags t in
  printf "running %b, host_err %d cause %d\n" (S.status t land 0x80 <> 0) ((f lsr 3) land 1) (f land 7);
  [%expect {|
    load: Error: image_valid is 0 after verify: the store does not match the image
    running false, host_err 1 cause 4
    |}]
;;

let%expect_test "packet regions: above the spec region, inside the store, no overlap" =
  List.iter
    [ "two lanes", [ 0, 0x100, 0x80; 1, 0x180, 0x80 ]
    ; "inside the spec region", [ 0, 0xB0, 0x10 ]
    ; "past the store", [ 1, 0xF00, 0x101 ]
    ; "empty", [ 0, 0x100, 0 ]
    ; "overlap", [ 0, 0x100, 0x81; 1, 0x180, 0x80 ]
    ; "lane 2", [ 2, 0x100, 1 ]
    ]
    ~f:(fun (name, r) -> printf "%s: %s\n" name (show (Loader.packet_regions ~records:6 r)));
  (* over SPI: one lane-space frame per region, none when refused (the byte layout is
     test_spi_host.ml's packet_over_spi) *)
  let t = S.create () in
  List.iter [ [ 0, 0x123, 0x45; 1, 0x200, 0x10 ]; [ 0, 0x10, 0x45 ] ] ~f:(fun r ->
    let w = ref 0 in
    let res = Loader.set_packet_regions ~byte_clocks:[ 0, 20; 1, 32 ] (transport t w) ~records:6 r in
    printf "set %d regions: %s, %d write frames\n" (List.length r) (show res) !w);
  (* two lanes: the host must not be kept out of the store (F1.10); one lane may be fast *)
  List.iter
    [ "lane 1 not given", [ 0, 20 ], 2; "19 clocks", [ 0, 20; 1, 19 ], 2; "one lane, 16 clocks", [ 0, 16 ], 1 ]
    ~f:(fun (name, byte_clocks, n) ->
      let w = ref 0 in
      let res = Loader.set_packet_regions ~byte_clocks (transport t w) ~records:6 (List.take [ 0, 0x123, 0x45; 1, 0x200, 0x10 ] n) in
      printf "%s: %s, %d write frames\n" name (show res) !w);
  [%expect {|
    two lanes: Ok
    inside the spec region: Error: lane 0: region starts at 176, inside the spec region (ends at 192)
    past the store: Error: lane 1: region ends at 4097, past the store (4096)
    empty: Error: lane 0: empty region
    overlap: Error: lanes 0 and 1: regions overlap
    lane 2: Error: lane 2: no such lane
    set 2 regions: Ok, 2 write frames
    set 1 regions: Error: lane 0: region starts at 16, inside the spec region (ends at 192), 0 write frames
    lane 1 not given: Error: two packet lanes: the clocks per byte of lane 1 are not given, 0 write frames
    19 clocks: Error: two packet lanes, and a byte on lane 1 takes 19 clocks: below 20 the host can be kept out of the store for ever, 0 write frames
    one lane, 16 clocks: Ok, 1 write frames
    |}]
;;

(* ---- version 3: the data table (ENGINE.md, Data table, rules 3, 5, 6 and 24) ---- *)

let table_loop w =
  Spec.(
    { name = "loop"; locs = [ loc "a" [ edge ~goto:"a" (always |> after w) (nop |> tbl_load |> reset 0) ] ] })
;;

let table_host lanes = { Spec.Host.default with tbl = true; pkt_lanes = lanes }

let%expect_test "rule 24c: the start and recover locations the loader refuses, one context and two" =
  let open Spec in
  (* "read" loads at once, so nobody may start there; "listen" and "stay" are safe *)
  let locs p =
    [ loc (p ^ "listen") [ edge ~goto:(p ^ "stay") (always |> after 40) nop ]
    ; loc (p ^ "stay") ~inv:(0, 500) ~policy:Layout.Policy.recover [ edge ~goto:(p ^ "read") (always |> after 60) nop ]
    ; loc (p ^ "read") [ edge ~goto:(p ^ "listen") always (nop |> tbl_load |> reset 0) ]
    ]
  in
  let quiet = [ loc "x" [ edge ~goto:"y" (always |> pin_hi 0) nop ]; loc "y" [ edge ~goto:"x" (always |> pin_lo 0) nop ] ] in
  let one = Loader.of_spec ~host:(table_host 0) { name = "one"; locs = locs "" } in
  let two = Loader.of_spec ~host:(table_host 0) ~contexts:2 ~start_b:2 { name = "two"; locs = quiet @ locs "b_" } in
  let answers i ~b = String.concat ~sep:" " (List.init 3 ~f:(fun k -> let f ~start ~recover = if Result.is_ok (Loader.check_entry i ~packet_lanes:0 ~b ~start ~recover ()) then "ok" else "no" in f ~start:k ~recover:0 ^ "/" ^ f ~start:0 ~recover:k)) in
  printf "one context, start/recover per location: %s\n" (answers one ~b:false);
  printf "two, B's: %s\n" (answers two ~b:true);
  let t = S.create () in
  let w = ref 0 in
  let tr = transport t w in
  printf "load: %s\n" (show (Loader.load tr one));
  w := 0;
  printf "start in read: %s\n" (show (Loader.start_checked ~loc:2 ~packet_lanes:0 tr one));
  printf "recover into read: %s\n" (show (Loader.start_checked ~recover:2 ~packet_lanes:0 tr one));
  printf "running %b, %d write frames\n" (S.status t land 0x80 <> 0) !w;
  printf "start in stay: %s\n" (show (Loader.start_checked ~loc:1 ~packet_lanes:0 tr one));
  printf "running %b\n" (S.status t land 0x80 <> 0);
  [%expect {|
    one context, start/recover per location: ok/ok ok/ok no/no
    two, B's: ok/ok ok/ok no/no
    load: Ok
    start in read: Error: location 2 as start location: a table operation can follow too soon with 0 packet lanes
    recover into read: Error: location 2 as recover location: a table operation can follow too soon with 0 packet lanes
    running false, 0 write frames
    start in stay: Ok
    running true
    |}]
;;

let%expect_test "header byte 14, and what the loader refuses because of it" =
  let i0 = Loader.of_spec ~host:(table_host 0) (table_loop 11)
  and i1 = Loader.of_spec ~host:(table_host 1) (table_loop 21)
  and i2 = Loader.of_spec ~host:(table_host 2) (table_loop 35)
  and none = Loader.of_spec (Protocols.uart_tx ~pin:0 ~n:16 ()) in
  List.iter [ "no table", none; "window 11", i0; "window 21", i1; "window 35", i2 ] ~f:(fun (n, i) ->
    printf "%s: byte 14 = %d;" n (List.nth_exn i.header 14);
    List.iter [ 0; 1; 2 ] ~f:(fun l -> printf " %d lanes %s;" l (if Result.is_ok (Loader.check_spacing i ~packet_lanes:l) then "ok" else "refused"));
    printf "\n");
  (match Loader.of_spec ~host:(table_host 1) (table_loop 15) with
   | (_ : Loader.image) -> printf "accepted\n"
   | exception _ -> printf "window 15 for one lane: no image\n");
  let t = S.create () in
  let w = ref 0 in
  let tr = transport t w in
  let with_byte k v (i : Loader.image) = { i with header = List.mapi i.header ~f:(fun j b -> if j = k then v else b) } in
  List.iter
    [ "byte 14 = 01", i0; "byte 14 = 11, the rule for two contexts", with_byte 14 0x11 i0; "byte 14 = 04", with_byte 14 4 i0; "byte 14 = 81", with_byte 14 0x81 i0; "format 4", with_byte 4 4 i0 ]
    ~f:(fun (n, i) ->
      w := 0;
      let r = show (Loader.load tr i) in
      printf "%s: %s, %d write frames\n" n r !w);
  printf "start with one packet lane on: %s\n" (show (Loader.start_checked ~packet_lanes:1 tr i0));
  printf "running %b\n" (S.status t land 0x80 <> 0);
  printf "start with none: %s\n" (show (Loader.start_checked ~packet_lanes:0 tr i0));
  printf "running %b\n" (S.status t land 0x80 <> 0);
  [%expect {|
    no table: byte 14 = 32; 0 lanes ok; 1 lanes ok; 2 lanes ok;
    window 11: byte 14 = 1; 0 lanes ok; 1 lanes refused; 2 lanes refused;
    window 21: byte 14 = 2; 0 lanes ok; 1 lanes ok; 2 lanes refused;
    window 35: byte 14 = 3; 0 lanes ok; 1 lanes ok; 2 lanes ok;
    window 15 for one lane: no image
    byte 14 = 01: Ok, 6 write frames
    byte 14 = 11, the rule for two contexts: Error: header bytes 13 to 19 do not agree: 1 contexts, table rule 0x11, main records 1, context B 0 from 0, stress 0x00, 0, 0 write frames
    byte 14 = 04: Error: header byte 14 is 0x04: a rule this loader does not know, 0 write frames
    byte 14 = 81: Error: header byte 14 is 0x81: a rule this loader does not know, 0 write frames
    format 4: Error: format version 4, chip has 5, 0 write frames
    start with one packet lane on: Error: the spec's table operations are safe with at most 0 packet lanes, 1 would be on
    running false
    start with none: Ok
    running true
    |}]
;;

let%expect_test "the table's region" =
  let try_ ?(regions = []) ~records ~base size = printf "%d records, %d bytes at %d: %s\n" records size base (show (Loader.table_region ~records ~regions ~base ~size)) in
  try_ ~records:8 ~base:256 256;
  try_ ~records:8 ~base:2048 2048;
  try_ ~records:8 ~base:4080 16;
  try_ ~records:8 ~base:256 100;
  try_ ~records:8 ~base:256 8;
  try_ ~records:8 ~base:4096 4096;
  try_ ~records:8 ~base:264 16;
  try_ ~records:8 ~base:240 16;
  try_ ~records:8 ~base:4096 16;
  try_ ~records:8 ~base:512 256 ~regions:[ 1, 700, 100 ];
  try_ ~records:8 ~base:512 256 ~regions:[ 1, 768, 100; 0, 412, 100 ];
  (* the table of largest sizes in ENGINE.md *)
  List.iter [ 1; 64; 65; 96; 97; 112; 113; 120; 121; 124; 125; 126; 127; 128 ] ~f:(fun records ->
    let fits size = List.exists (List.range 0 (4096 / size)) ~f:(fun k -> Result.is_ok (Loader.table_region ~records ~regions:[] ~base:(k * size) ~size)) in
    printf "%d:%s " records (match List.find [ 2048; 1024; 512; 256; 128; 64; 32; 16 ] ~f:fits with Some s -> Int.to_string s | None -> "none"));
  printf "\n";
  [%expect {|
    8 records, 256 bytes at 256: Ok
    8 records, 2048 bytes at 2048: Ok
    8 records, 16 bytes at 4080: Ok
    8 records, 100 bytes at 256: Error: table: 100 bytes, not a power of two from 16 to 2048
    8 records, 8 bytes at 256: Error: table: 8 bytes, not a power of two from 16 to 2048
    8 records, 4096 bytes at 4096: Error: table: 4096 bytes, not a power of two from 16 to 2048
    8 records, 16 bytes at 264: Error: table: base 264 is not a multiple of its size 16
    8 records, 16 bytes at 240: Error: table: starts at 240, inside the spec region (ends at 256)
    8 records, 16 bytes at 4096: Error: table: ends at 4112, past the store (4096)
    8 records, 256 bytes at 512: Error: table: overlaps lane 1's packet region
    8 records, 256 bytes at 512: Ok
    1:2048 64:2048 65:1024 96:1024 97:512 112:512 113:256 120:256 121:128 124:128 125:64 126:64 127:32 128:none
    |}]
;;

let%expect_test "load_table: bytes and registers land; settings are refused while running; a byte lost on the way is found" =
  let t = S.create () in
  let tr = transport t (ref 0) in
  let i = Loader.of_spec ~host:(table_host 0) (table_loop 11) in
  let bytes = List.init 32 ~f:(fun k -> 255 - k) in
  let regs () = hex (S.read t ~space:S.Space.csr ~addr:0x48 3) in
  printf "after reset: %s\n" (regs ());
  printf "%s\n" (show (Loader.load tr i));
  printf "%s\n" (show (Loader.load_table tr ~records:2 ~base:0x120 ~size:32 bytes));
  printf "registers %s; bytes %s\n" (regs ()) (hex (List.tl_exn (S.read t ~space:S.Space.pkt ~addr:0x120 5)));
  printf "the table's bytes do not touch the image check: valid %b\n" (List.hd_exn (S.read t ~space:S.Space.csr ~addr:0x13 1) land 0x80 <> 0);
  Loader.start tr;
  S.write t ~space:S.Space.csr ~addr:0x48 [ 0x33; 0x44 ];
  printf "written while running: %s; flags %02x\n" (regs ()) (flags t);
  S.stop t;
  Loader.table_off tr;
  printf "off: %s\n" (regs ());
  printf "read only: %s; " (show (Loader.load_table ~ro:true tr ~records:2 ~base:0x200 ~size:16 []));
  printf "%s\n" (regs ());
  printf "too many bytes: %s\n" (show (Loader.load_table tr ~records:2 ~base:0x200 ~size:16 bytes));
  let bad = transport ~corrupt_frame:0 t (ref 0) in
  printf "a bit lost: %s; registers %s\n" (show (Loader.load_table bad ~records:2 ~base:0x120 ~size:32 bytes)) (regs ());
  [%expect {|
    after reset: 00 00 00
    Ok
    Ok
    registers 12 85 00; bytes ff fe fd fc
    the table's bytes do not touch the image check: valid true
    written while running: 12 85 00; flags 19
    off: 12 00 00
    read only: Ok; 20 c4 00
    too many bytes: Error: table: 32 bytes given for a table of 16
    a bit lost: Error: table: read back differs from what was written; registers 20 c4 00
    |}]
;;

let%expect_test "format 5: the stress modes of A and B go with the image and reach their registers" =
  let t = S.create () in
  let tr = transport t (ref 0) in
  let csr a = List.hd_exn (S.read t ~space:S.Space.csr ~addr:a 1) in
  let spec name mode = Spec.{ name; locs = [ loc "l" [ edge ~stress:mode ~goto:"l" (always |> window 0 200) (nop |> reset 0) ] ] } in
  let ok = function Ok () -> () | Error e -> printf "Error: %s\n" e in
  List.iter [ 1, 2; 2, 3; 3, 0; 0, 1 ] ~f:(fun (a, b) ->
    S.stop t;
    let stress = Layout.Role.stress in
    let i =
      match Pair.join (Pair.side ~role:stress (spec "a" a)) (Pair.side ~role:stress (spec "b" b)) with
      | Ok p -> Pair.image p
      | Error e -> failwith (String.concat ~sep:"; " e)
    in
    ok (Loader.set_contexts tr ~dual:true ~role_b:stress);
    ok (Loader.load tr i);
    ok (Loader.start_checked ~warn:ignore ~role:stress ~packet_lanes:0 tr i);
    printf "pair, A %d and B %d: image byte 18 %02x, 0x02 bits 7:6 %d, 0x50 bits 3:2 %d, role of B still %d, running %b\n" a b (List.nth_exn i.header 18)
      (csr 0x02 lsr 6) ((csr 0x50 lsr 2) land 3) (csr 0x50 land 3) (S.status t land 0x80 <> 0));
  S.stop t;
  ok (Loader.set_contexts tr ~dual:false);
  let i = Loader.of_spec (spec "one" 2) in
  ok (Loader.load tr i);
  ok (Loader.start_checked ~warn:ignore ~role:Layout.Role.stress ~packet_lanes:0 tr i);
  printf "one spec, mode 2: 0x02 bits 7:6 %d\n" (csr 0x02 lsr 6);
  [%expect {|
    pair, A 1 and B 2: image byte 18 09, 0x02 bits 7:6 1, 0x50 bits 3:2 2, role of B still 2, running true
    pair, A 2 and B 3: image byte 18 0e, 0x02 bits 7:6 2, 0x50 bits 3:2 3, role of B still 2, running true
    pair, A 3 and B 0: image byte 18 03, 0x02 bits 7:6 3, 0x50 bits 3:2 0, role of B still 2, running true
    pair, A 0 and B 1: image byte 18 04, 0x02 bits 7:6 0, 0x50 bits 3:2 1, role of B still 2, running true
    one spec, mode 2: 0x02 bits 7:6 2
    |}]
;;

(* ---- version 4, F3: other inputs, outputs, wires ---- *)

let%expect_test "F3: the settings the loader refuses, and those it takes" =
  let no = Loader.no_pins in
  let lane ?(rx = true) ?(clocked = false) ?(code = Layout.Code.manchester) data = [ 0; 0; 0; Bool.to_int rx lor (Bool.to_int clocked lsl 1) lor (code lsl 3); data lsl 3 ] in
  let off = [ 0; 0; 0; 0; 0 ] in
  let try_ what ?(dual = false) ?(own = 0) ?(owners = 0) ?(open_drain = 0) ?(lanes = [ off; off ]) p =
    printf "%s: %s\n" what (Option.value (Loader.pins_fault p ~dual ~own ~owners ~open_drain ~lanes) ~default:"Ok")
  in
  let out ?b uo pin = Loader.output ?b ~uo pin in
  try_ "one context, A's settings" { no with alt_a = 0xFF; out_sel = out 4 0 lor out 7 3 };
  try_ "one context, alt_b" { no with alt_b = 1 };
  try_ "one context, B's pin on uo[5]" { no with out_sel = out 4 0 lor out ~b:true 5 1 };
  try_ "one context, wire_own" { no with wire_own = 4 };
  try_ "two contexts, B's settings" ~dual:true { no with alt_b = 1; out_sel = out ~b:true 5 1; wire_own = 4 };
  try_ "open drain read elsewhere" ~open_drain:3 { no with alt_a = 2 };
  try_ "open drain is B's pin, A reads elsewhere" ~dual:true ~own:3 ~open_drain:3 { no with alt_a = 2 };
  try_ "open drain is B's pin, B reads elsewhere" ~dual:true ~own:3 ~open_drain:3 { no with alt_b = 2 };
  try_ "open drain on an output" ~open_drain:4 { no with out_sel = out 6 2 };
  try_ "open drain is B's pin, A's logical pin on an output" ~dual:true ~own:4 ~open_drain:4 { no with out_sel = out 6 2 };
  try_ "open drain is B's pin and B's output" ~dual:true ~own:4 ~open_drain:4 { no with out_sel = out ~b:true 6 2 };
  try_ "Manchester by its own clock from ui" ~lanes:[ off; lane 2 ] { no with alt_a = 4 };
  try_ "the same with another pin on ui" ~lanes:[ off; lane 2 ] { no with alt_a = 2 };
  try_ "with a clock pin" ~lanes:[ off; lane ~clocked:true 2 ] { no with alt_a = 4 };
  try_ "NRZ from ui" ~lanes:[ off; lane ~code:Layout.Code.nrz 2 ] { no with alt_a = 4 };
  try_ "sending" ~lanes:[ off; lane ~rx:false 2 ] { no with alt_a = 4 };
  try_ "B's lane, A's setting" ~dual:true ~owners:8 ~lanes:[ off; lane 2 ] { no with alt_a = 4 };
  try_ "B's lane, B's setting" ~dual:true ~owners:8 ~lanes:[ off; lane 2 ] { no with alt_b = 4 };
  [%expect {|
    one context, A's settings: Ok
    one context, alt_b: alt_b is set and there is one context
    one context, B's pin on uo[5]: uo[5] shows a pin of B and there is one context
    one context, wire_own: wire_own gives a wire to B and there is one context
    two contexts, B's settings: Ok
    open drain read elsewhere: pins 0x02 are open drain and read another input: the spec would not see its own bus
    open drain is B's pin, A reads elsewhere: Ok
    open drain is B's pin, B reads elsewhere: B: pins 0x02 are open drain and read another input: the spec would not see its own bus
    open drain on an output: uo[6] shows pin 2, which is open drain: an output is never released
    open drain is B's pin, A's logical pin on an output: Ok
    open drain is B's pin and B's output: B: uo[6] shows pin 2, which is open drain: an output is never released
    Manchester by its own clock from ui: lane 1 receives Manchester by its own clock, which samples uio on the falling edge too: its data pin 2 reads another input
    the same with another pin on ui: Ok
    with a clock pin: Ok
    NRZ from ui: Ok
    sending: Ok
    B's lane, A's setting: Ok
    B's lane, B's setting: B: lane 1 receives Manchester by its own clock, which samples uio on the falling edge too: its data pin 2 reads another input
    |}]
;;

let%expect_test "F3: set over the host port, refused while running, looked at again by start; the warnings" =
  let t = S.create () in
  let tr = transport t (ref 0) in
  let warn s = printf "  warning: %s\n" s in
  let csr a = List.hd_exn (S.read t ~space:S.Space.csr ~addr:a 1) in
  let open Spec in
  let spec =
    { name = "wires"
    ; locs =
        [ loc "l" ~entry:(nop |> set 0 true) [ edge ~goto:"w" (always |> after 50000) (nop |> release 1) ]; compute "w" [ Op.mov Wires (Const 1) ] ~goto:"l" ]
    }
  in
  let i = Loader.of_spec spec in
  let p = { Loader.alt_a = 0x21; alt_b = 0; out_sel = Loader.output ~uo:4 0 lor Loader.output ~uo:6 1; wire_own = 0 } in
  printf "set: %s" (show (Loader.set_pins tr p));
  printf "; registers %s\n" (String.concat ~sep:" " (List.map (List.range 0x43 0x48) ~f:(fun a -> Printf.sprintf "%02x" (csr a))));
  printf "B's with one context: %s; alt_b still %02x\n" (show (Loader.set_pins tr { p with alt_b = 1 })) (csr 0x44);
  printf "load: %s\n" (show (Loader.load tr i));
  printf "start: %s\n" (show (Loader.start_checked ~warn ~packet_lanes:0 tr i));
  S.ticks t 40;
  S.write t ~space:S.Space.csr ~addr:0x43 [ 0xFF; 0xFF; 0xFF; 0xFF; 0xFF ];
  printf "written while running: registers %s, host_err cause %d\n" (String.concat ~sep:" " (List.map (List.range 0x43 0x48) ~f:(fun a -> Printf.sprintf "%02x" (csr a)))) (csr 6 land 7);
  S.stop t;
  S.write t ~space:S.Space.csr ~addr:4 [ 0x01 ];
  printf "open drain set afterwards, start: %s\n" (show (Loader.start_checked ~warn ~packet_lanes:0 tr i));
  S.write t ~space:S.Space.csr ~addr:4 [ 0 ];
  S.write t ~space:S.Space.csr ~addr:0x2D [ 0x20 ];
  printf "with the trace on:\n";
  printf "start: %s\n" (show (Loader.start_checked ~warn ~packet_lanes:0 tr i));
  S.stop t;
  let manchester = [ [ 0; 0; 0; 0; 0 ]; [ 4; 0; 0; 1 lor (Layout.Code.manchester lsl 3); 5 lsl 3 ] ] in
  printf "lane 1 receives Manchester on pin 5: set %s" (show (Loader.set_pins ~lanes:manchester tr p));
  printf ", start %s" (show (Loader.start_checked ~warn ~lanes:manchester ~packet_lanes:0 tr i));
  printf ", set with alt 0x01 %s\n" (show (Loader.set_pins ~lanes:manchester tr { p with alt_a = 1 }));
  printf "nothing set, trace on, a spec without wires:\n";
  printf "%s" (show (Loader.set_pins tr Loader.no_pins));
  let plain = Loader.of_spec { spec with locs = [ List.hd_exn spec.locs |> fun l -> { l with edges = [] } ] } in
  printf ", %s" (show (Loader.load tr plain));
  printf ", %s\n" (show (Loader.start_checked ~warn ~packet_lanes:0 tr plain));
  [%expect {|
    set: Ok; registers 21 00 08 09 00
    B's with one context: Error: alt_b is set and there is one context; alt_b still 00
    load: Ok
      warning: the spec releases pin 1, and uo[6] shows it: a released pin is 1 there
    start: Ok
    written while running: registers 21 00 08 09 00, host_err cause 1
    open drain set afterwards, start: Error: pins 0x01 are open drain and read another input: the spec would not see its own bus
    with the trace on:
      warning: the spec releases pin 1, and uo[6] shows it: a released pin is 1 there
      warning: the trace records uio only: it does not show the ui inputs, the outputs uo and the wires that this spec uses
    start: Ok
    lane 1 receives Manchester on pin 5: set Error: lane 1 receives Manchester by its own clock, which samples uio on the falling edge too: its data pin 5 reads another input, start Error: lane 1 receives Manchester by its own clock, which samples uio on the falling edge too: its data pin 5 reads another input, set with alt 0x01 Ok
    nothing set, trace on, a spec without wires:
    Ok, Ok, Ok
    |}]
;;
