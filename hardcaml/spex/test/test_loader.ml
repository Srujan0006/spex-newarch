(* Host loader (src/loader.ml) through the chip's SPI pins only: image header and size,
   the spec region written (format 2: SPEC_LOCS, then spec_locs locations, zero records
   after the spec's own), verify and image_valid before start; refusals before any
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
  printf "nonzero store bytes after location 2: %d\n" (List.count (List.drop i.store (3 * 64)) ~f:(fun x -> x <> 0));
  printf "CRC-32 matches the model's: %b\n"
    (Loader.crc32 i.store
     = Model.store_crc32 ~words:(4 * 3) (Spec.store_image ~spec_locs:3 (Protocols.uart_tx ~pin:0 ~n:16 ())));
  let c = Loader.of_spec ~rx_lanes:[ 1 ] (Protocols.can_uart_bridge ~can_pin:0 ~uart_pin:1 ~n:Test_can.n ~baud:16) in
  printf "CAN bridge needs lanes: %d\n" (List.nth_exn c.header 6 lsr 4);
  [%expect {|
    208 bytes; header 53 50 45 58 04 40 04 20 71 b2 68 a2 03 01 00 00
    nonzero store bytes after location 2: 0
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
  (* and junk in location 2 (inside the UART spec's region: the zero fill clears it) and in
     location 63 (the packet area: the loader leaves it alone) *)
  List.iter [ 2; 63 ] ~f:(fun loc ->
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
    ; "a store byte flipped", { i with store = List.mapi i.store ~f:(fun j b -> if j = 100 then b lxor 0x80 else b) }
    ]
    ~f:(fun (name, img) ->
      w := 0;
      printf "%s: %s; write frames %d\n" name (show (Loader.load tr img)) !w);
  [%expect {|
    format version 1: Error: format version 1, chip has 4; write frames 0
    needs 3 lanes: Error: needs 3 lanes, chip has 2; write frames 0
    a store byte flipped: Error: image CRC c24407bc does not match its header a268b271; write frames 0
    |}]
;;

let%expect_test "a corrupted transfer: image_valid 0, load fails, start refused" =
  let t = S.create () in
  let w = ref 0 in
  (* frame 0 is stop, 1 SPEC_LOCS, frame k + 2 is location k: corrupt location 1 on the wire *)
  let tr = transport ~corrupt_frame:3 t w in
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
    ~f:(fun (name, r) -> printf "%s: %s\n" name (show (Loader.packet_regions ~spec_locs:3 r)));
  (* over SPI: one lane-space frame per region, none when refused (the byte layout is
     test_spi_host.ml's packet_over_spi) *)
  let t = S.create () in
  List.iter [ [ 0, 0x123, 0x45; 1, 0x200, 0x10 ]; [ 0, 0x10, 0x45 ] ] ~f:(fun r ->
    let w = ref 0 in
    let res = Loader.set_packet_regions (transport t w) ~spec_locs:3 r in
    printf "set %d regions: %s, %d write frames\n" (List.length r) (show res) !w);
  [%expect {|
    two lanes: Ok
    inside the spec region: Error: lane 0: region starts at 176, inside the spec region (ends at 192)
    past the store: Error: lane 1: region ends at 4097, past the store (4096)
    empty: Error: lane 0: empty region
    overlap: Error: lanes 0 and 1: regions overlap
    lane 2: Error: lane 2: no such lane
    set 2 regions: Ok, 2 write frames
    set 1 regions: Error: lane 0: region starts at 16, inside the spec region (ends at 192), 0 write frames
    |}]
;;

(* ---- version 3: the data table (ENGINE.md, Data table, rules 3, 5, 6 and 24) ---- *)

let table_loop w =
  Spec.(
    { name = "loop"; locs = [ loc "a" [ edge ~goto:"a" (always |> after w) (nop |> tbl_load |> reset 0) ] ] })
;;

let table_host lanes = { Spec.Host.default with tbl = true; pkt_lanes = lanes }

let%expect_test "header byte 14, and what the loader refuses because of it" =
  let i0 = Loader.of_spec ~host:(table_host 0) (table_loop 7)
  and i1 = Loader.of_spec ~host:(table_host 1) (table_loop 13)
  and i2 = Loader.of_spec ~host:(table_host 2) (table_loop 30)
  and none = Loader.of_spec (Protocols.uart_tx ~pin:0 ~n:16 ()) in
  List.iter [ "no table", none; "window 7", i0; "window 13", i1; "window 30", i2 ] ~f:(fun (n, i) ->
    printf "%s: byte 14 = %d;" n (List.nth_exn i.header 14);
    List.iter [ 0; 1; 2 ] ~f:(fun l -> printf " %d lanes %s;" l (if Result.is_ok (Loader.check_spacing i ~packet_lanes:l) then "ok" else "refused"));
    printf "\n");
  (match Loader.of_spec ~host:(table_host 1) (table_loop 12) with
   | (_ : Loader.image) -> printf "accepted\n"
   | exception _ -> printf "window 12 for one lane: no image\n");
  let t = S.create () in
  let w = ref 0 in
  let tr = transport t w in
  let with_byte k v (i : Loader.image) = { i with header = List.mapi i.header ~f:(fun j b -> if j = k then v else b) } in
  List.iter
    [ "byte 14 = 01", i0; "byte 14 = 11, the rule for two contexts", with_byte 14 0x11 i0; "byte 14 = 04", with_byte 14 4 i0; "byte 14 = 81", with_byte 14 0x81 i0; "format 3", with_byte 4 3 i0 ]
    ~f:(fun (n, i) ->
      w := 0;
      let r = show (Loader.load tr i) in
      printf "%s: %s, %d write frames\n" n r !w);
  printf "start with one packet lane on: %s\n" (show (Loader.start_checked ~packet_lanes:1 tr i0));
  printf "running %b\n" (S.status t land 0x80 <> 0);
  printf "start with none: %s\n" (show (Loader.start_checked ~packet_lanes:0 tr i0));
  printf "running %b\n" (S.status t land 0x80 <> 0);
  [%expect {|
    no table: byte 14 = 0; 0 lanes ok; 1 lanes ok; 2 lanes ok;
    window 7: byte 14 = 1; 0 lanes ok; 1 lanes refused; 2 lanes refused;
    window 13: byte 14 = 2; 0 lanes ok; 1 lanes ok; 2 lanes refused;
    window 30: byte 14 = 3; 0 lanes ok; 1 lanes ok; 2 lanes ok;
    window 12 for one lane: no image
    byte 14 = 01: Ok, 5 write frames
    byte 14 = 11, the rule for two contexts: Error: header bytes 13 to 15 do not agree: 1 contexts, table rule 0x11, context B from 0, 0 write frames
    byte 14 = 04: Error: header byte 14 is 0x04: a table rule this loader does not know, 0 write frames
    byte 14 = 81: Error: header byte 14 is 0x81: a table rule this loader does not know, 0 write frames
    format 3: Error: format version 3, chip has 4, 0 write frames
    start with one packet lane on: Error: the spec's table operations are safe with at most 0 packet lanes, 1 would be on
    running false
    start with none: Ok
    running true
    |}]
;;

let%expect_test "the table's region" =
  let try_ ?(regions = []) ~spec_locs ~base size = printf "spec_locs %d, %d bytes at %d: %s\n" spec_locs size base (show (Loader.table_region ~spec_locs ~regions ~base ~size)) in
  try_ ~spec_locs:4 ~base:256 256;
  try_ ~spec_locs:4 ~base:2048 2048;
  try_ ~spec_locs:4 ~base:4080 16;
  try_ ~spec_locs:4 ~base:256 100;
  try_ ~spec_locs:4 ~base:256 8;
  try_ ~spec_locs:4 ~base:4096 4096;
  try_ ~spec_locs:4 ~base:264 16;
  try_ ~spec_locs:4 ~base:240 16;
  try_ ~spec_locs:4 ~base:4096 16;
  try_ ~spec_locs:4 ~base:512 256 ~regions:[ 1, 700, 100 ];
  try_ ~spec_locs:4 ~base:512 256 ~regions:[ 1, 768, 100; 0, 412, 100 ];
  (* the table of largest sizes in ENGINE.md *)
  List.iter [ 1; 32; 33; 48; 49; 56; 57; 60; 61; 62; 63; 64 ] ~f:(fun spec_locs ->
    let fits size = List.exists (List.range 0 (4096 / size)) ~f:(fun k -> Result.is_ok (Loader.table_region ~spec_locs ~regions:[] ~base:(k * size) ~size)) in
    printf "%d:%s " spec_locs (match List.find [ 2048; 1024; 512; 256; 128; 64; 32; 16 ] ~f:fits with Some s -> Int.to_string s | None -> "none"));
  printf "\n";
  [%expect {|
    spec_locs 4, 256 bytes at 256: Ok
    spec_locs 4, 2048 bytes at 2048: Ok
    spec_locs 4, 16 bytes at 4080: Ok
    spec_locs 4, 100 bytes at 256: Error: table: 100 bytes, not a power of two from 16 to 2048
    spec_locs 4, 8 bytes at 256: Error: table: 8 bytes, not a power of two from 16 to 2048
    spec_locs 4, 4096 bytes at 4096: Error: table: 4096 bytes, not a power of two from 16 to 2048
    spec_locs 4, 16 bytes at 264: Error: table: base 264 is not a multiple of its size 16
    spec_locs 4, 16 bytes at 240: Error: table: starts at 240, inside the spec region (ends at 256)
    spec_locs 4, 16 bytes at 4096: Error: table: ends at 4112, past the store (4096)
    spec_locs 4, 256 bytes at 512: Error: table: overlaps lane 1's packet region
    spec_locs 4, 256 bytes at 512: Ok
    1:2048 32:2048 33:1024 48:1024 49:512 56:512 57:256 60:256 61:128 62:128 63:64 64:none
    |}]
;;

let%expect_test "load_table: bytes and registers land; settings are refused while running; a byte lost on the way is found" =
  let t = S.create () in
  let tr = transport t (ref 0) in
  let i = Loader.of_spec ~host:(table_host 0) (table_loop 7) in
  let bytes = List.init 32 ~f:(fun k -> 255 - k) in
  let regs () = hex (S.read t ~space:S.Space.csr ~addr:0x48 3) in
  printf "after reset: %s\n" (regs ());
  printf "%s\n" (show (Loader.load tr i));
  printf "%s\n" (show (Loader.load_table tr ~spec_locs:1 ~base:0x120 ~size:32 bytes));
  printf "registers %s; bytes %s\n" (regs ()) (hex (List.tl_exn (S.read t ~space:S.Space.pkt ~addr:0x120 5)));
  printf "the table's bytes do not touch the image check: valid %b\n" (List.hd_exn (S.read t ~space:S.Space.csr ~addr:0x13 1) land 0x80 <> 0);
  Loader.start tr;
  S.write t ~space:S.Space.csr ~addr:0x48 [ 0x33; 0x44 ];
  printf "written while running: %s; flags %02x\n" (regs ()) (flags t);
  S.stop t;
  Loader.table_off tr;
  printf "off: %s\n" (regs ());
  printf "read only: %s; " (show (Loader.load_table ~ro:true tr ~spec_locs:1 ~base:0x200 ~size:16 []));
  printf "%s\n" (regs ());
  printf "too many bytes: %s\n" (show (Loader.load_table tr ~spec_locs:1 ~base:0x200 ~size:16 bytes));
  let bad = transport ~corrupt_frame:0 t (ref 0) in
  printf "a bit lost: %s; registers %s\n" (show (Loader.load_table bad ~spec_locs:1 ~base:0x120 ~size:32 bytes)) (regs ());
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
