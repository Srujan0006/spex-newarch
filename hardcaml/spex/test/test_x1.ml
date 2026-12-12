(* X1 (2026-12-11, branch limits): 128 locations (ENGINE.md, "128 locations"). Oracles from
   ENGINE.md's rules, not from the compiler: a ring of 127 locations is visited in order and
   wraps; an edge's target is stored complemented, so an unused slot is all zero; location 127
   cannot be an edge target, so the compiler takes 127 locations, not 128; a violation in
   location 100 is logged as 100 (bit 6 in the entry's byte 6, read over SPI as 7 bytes, byte 6
   pops); coverage of location 120 lands at {120, edge} and not at {56, edge}; packet bytes at
   store addresses above 4,095 work, and the spec region (64 x spec_locs bytes) refuses writes.
   Every engine run is in lockstep with the model (harness.ml). Planted bugs:
   mutation/mutate.py "X1:". *)
open! Base
open! Stdio
open Spex
open Layout
module Bits = Hardcaml.Bits
module H = Harness
module S = Spi_host

let ring n =
  let open Spec in
  { name = "ring"
  ; locs =
      List.init n ~f:(fun i ->
        loc (Printf.sprintf "l%d" i) [ edge ~goto:(Printf.sprintf "l%d" ((i + 1) % n)) (always |> after 2) (nop |> reset 0) ])
  }
;;

let%expect_test "a ring of 127 locations: every location visited in order, then the wrap" =
  let t = H.create () in
  H.load t (ring 127);
  H.start t ();
  let seen = ref [] in
  let last = ref (-1) in
  for _ = 1 to 127 * 12 do
    H.cycle t;
    let l = H.get t.o.status.cur_loc in
    if l <> !last then (seen := l :: !seen; last := l)
  done;
  let seen = List.rev !seen in
  let in_order = List.for_alli seen ~f:(fun k l -> l = k % 127) in
  printf "locations entered: %d, first %d, highest %d, in order and wrapping: %b\n" (List.length seen)
    (List.hd_exn seen) (List.fold seen ~init:0 ~f:Int.max) in_order;
  [%expect {| locations entered: 255, first 0, highest 126, in order and wrapping: true |}]
;;

let%expect_test "the compiler: 127 locations, not 128; targets stored complemented" =
  let ok n = match Spec.compile ~warn:ignore (ring n) with _ -> "compiles" | exception _ -> "refused" in
  printf "127 locations: %s; 128: %s\n" (ok 127) (ok 128);
  let r = (Spec.compile ~warn:ignore (ring 127)).(99) in
  let raw k = Bits.to_int (Bits.select r (header_bits + (edge_bits * (k + 1)) - 1) (header_bits + (edge_bits * (k + 1)) - loc_bits)) in
  let _, edges = Spec.decode r in
  printf "location 99: edge 0 stored %d, decoded %d; edge 1 stored %d (unused), decoded %d\n" (raw 0) edges.(0).target
    (raw 1) edges.(1).target;
  [%expect {|
    127 locations: compiles; 128: refused
    location 99: edge 0 stored 27, decoded 100; edge 1 stored 0 (unused), decoded 127
    |}]
;;

(* each location leaves once clock 0 >= 1 and resets clock 0; location 100 has a 20-cycle
   invariant and no edge, so it times out *)
let to_spec =
  let open Spec in
  { name = "timeout_at_100"
  ; locs =
      List.init 101 ~f:(fun i ->
        if i = 100
        then loc "l100" ~inv:(0, 20) ~policy:Policy.continue []
        else loc (Printf.sprintf "l%d" i) [ edge ~goto:(Printf.sprintf "l%d" (i + 1)) (always |> after 1) (nop |> reset 0) ])
  }
;;

let%expect_test "a TIMEOUT in location 100: logged as 100, over the port and over SPI" =
  let t = H.create () in
  H.load t to_spec;
  H.start t ();
  H.cycles t 1200;
  List.iter (H.drain_vlog t) ~f:(fun v -> printf "port: %s in location %d\n" (H.kind_name v.kind) v.loc);
  let s = S.create () in
  S.load s to_spec;
  S.start s ();
  S.ticks s 1200;
  let e = S.read s ~space:S.Space.vlog ~addr:0 7 in
  let w = List.foldi e ~init:0 ~f:(fun k acc b -> acc lor (b lsl (8 * k))) in
  printf "SPI: 7 bytes %s; loc %d, kind %d\n" (String.concat ~sep:" " (List.map e ~f:(Printf.sprintf "%02x")))
    (((w lsr 10) land 0x3F) lor (((w lsr 48) land 1) lsl 6)) ((w lsr 8) land 3);
  printf "after reading byte 6: log %s\n" (if S.status s land 0x04 = 0 then "empty (popped)" else "not empty");
  [%expect {|
    port: TIMEOUT in location 100
    SPI: 7 bytes ff 92 b8 21 05 00 01; loc 100, kind 2
    after reading byte 6: log empty (popped)
    |}]
;;

let%expect_test "coverage at location 120 is not folded onto location 56" =
  let t = H.create () in
  H.load t (ring 127);
  H.clear_coverage t;
  H.set t.i.host.cover_en 1;
  H.start t ();
  H.cycles t (127 * 12);
  H.pulse t t.i.host.stop 1;
  H.cycles t 10;
  let count l = let c, _, _ = H.coverage t ~loc:l ~e:0 in c in
  printf "edge 0 taken: location 120 %d, 56 %d, 126 %d\n" (count 120) (count 56) (count 126);
  [%expect {| edge 0 taken: location 120 2, 56 2, 126 2 |}]
;;

let%expect_test "packet bytes above 4 KB; the spec region refuses writes" =
  let s = S.create () in
  S.write s ~space:S.Space.csr ~addr:0x1E [ 100 ];
  (* spec region: 100 x 64 = 6400 bytes (0x1900) *)
  S.write s ~space:S.Space.pkt ~addr:0x1F00 [ 0xA1; 0xB2; 0xC3 ];
  S.ticks s 40;
  let back = S.read s ~space:S.Space.pkt ~addr:0x1F00 4 in
  printf "read at 0x1f00 (dummy byte first): %s\n" (String.concat ~sep:" " (List.map back ~f:(Printf.sprintf "%02x")));
  let flags () = List.hd_exn (S.read s ~space:S.Space.csr ~addr:6 1) in
  printf "flags before: %02x\n" (flags ());
  S.write s ~space:S.Space.pkt ~addr:0x18F0 [ 0x55 ];
  S.ticks s 40;
  printf "write at 0x18f0 (inside): flags %02x (host_err, cause %d)\n" (flags ()) (flags () land 7);
  (* a byte 4 KB lower must be a different byte: spec_locs 1, then 0x0f00 is outside the region *)
  let s = S.create () in
  S.write s ~space:S.Space.csr ~addr:0x1E [ 1 ];
  S.write s ~space:S.Space.pkt ~addr:0x1F00 [ 0xA1 ];
  S.write s ~space:S.Space.pkt ~addr:0x0F00 [ 0x77 ];
  S.ticks s 40;
  printf "0x1f00 then 0x0f00 written: 0x1f00 reads %02x, 0x0f00 reads %02x\n"
    (List.nth_exn (S.read s ~space:S.Space.pkt ~addr:0x1F00 2) 1) (List.nth_exn (S.read s ~space:S.Space.pkt ~addr:0x0F00 2) 1);
  S.write s ~space:S.Space.csr ~addr:0x1E [ 200 ];
  printf "spec_locs written 200 reads %d; written 128 reads " (List.hd_exn (S.read s ~space:S.Space.csr ~addr:0x1E 1));
  S.write s ~space:S.Space.csr ~addr:0x1E [ 128 ];
  printf "%d\n" (List.hd_exn (S.read s ~space:S.Space.csr ~addr:0x1E 1));
  [%expect {|
    read at 0x1f00 (dummy byte first): 00 a1 b2 c3
    flags before: 10
    write at 0x18f0 (inside): flags 1f (host_err, cause 7)
    0x1f00 then 0x0f00 written: 0x1f00 reads a1, 0x0f00 reads 77
    spec_locs written 200 reads 128; written 128 reads 128
    |}]
;;
