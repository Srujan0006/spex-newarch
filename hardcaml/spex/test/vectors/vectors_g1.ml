(* Chip vectors that use group 1's four additions, set up and read back through the pins alone:
   trace mode (V1), the lane clock (V2), byte compares (V3) and Ethernet align mode (V4).
   vectors_chip.txt holds version 1's traffic, so its replays never switch these on (found 2026-12-23).

   usage: vectors_g1.exe <dir>     writes <dir>/vectors_g1.txt, for synth/gl_replay.sh and synth/sdf_replay.sh (VEC=).
   Every scene checks its own result first: a recording of a wrong run must not become the reference.
   The recorded line holds one value per pin and cycle, so [at_fall] is not used here (project.v's falling-edge
   flop then reads the cycle before, as the test bench does). *)

open! Base
open! Stdio
open Spex
open Spex_test
module S = Spi_host

let want what ok = if not ok then failwith ("vectors_g1: " ^ what)
let csr t a = List.hd_exn (S.read t ~space:S.Space.csr ~addr:a 1)
let wr t a v = S.write t ~space:S.Space.csr ~addr:a [ v ]
let le = List.fold_right ~init:0 ~f:(fun b acc -> (256 * acc) + b)

(* 24 changes of two pins, some in successive cycles; the entries are read back and their times compared *)
let trace () =
  let t = S.create () in
  let gaps = List.init 24 ~f:(fun k -> if k % 4 = 0 then 1 else 3 + (7 * k)) in
  let from = ref 1_000_000_000 in
  let level = ref 0 in
  let due = ref [] in
  t.device <- (fun ~out:_ ~oe:_ ->
    (match !due with
     | (at, v) :: rest when t.cycle >= !from + at -> level := v; due := rest
     | _ -> ());
    !level);
  S.load t Test_trace.quiet_spec;
  wr t 0x2D 0x20;
  wr t 0x2E 0x03;
  let at = ref 0 in
  due := List.mapi gaps ~f:(fun k g -> at := !at + g; !at, (k + 1) % 4);
  S.start t ();
  from := t.cycle + 20;
  S.ticks t (!at + 60);
  S.stop t;
  want "trace count" (csr t 0x2F = 25 && csr t 0x3C = 0);
  let bytes = S.read t ~space:S.Space.coverage ~addr:0 100 in
  let entries = List.map (List.chunks_of bytes ~length:4) ~f:le in
  want "trace levels" (List.for_alli entries ~f:(fun k e -> e land 255 = k % 4));
  want "trace times" (List.equal Int.equal (List.map (List.drop entries 2) ~f:(fun e -> e lsr 8)) (List.tl_exn gaps))

let clock () =
  let open Test_clock in
  List.iter [ 0, 0, 2, 3; 1, 3, 4, 0; 0, 1, 8, 6 ] ~f:(fun (txl, m, d, delay) ->
    let t = S.create () in
    let cpol = m / 2 and cpha = m % 2 in
    let out = answers (m + 60) 4 and back = answers (m + 70) 4 in
    let tx_cfg, rx_cfg = Protocols.spi_lane_cfgs ~cpol ~cpha ~div:8 ~d ~mosi ~miso ~bits:32 () in
    S.load t (spec ~txl ());
    S.set_lane t txl tx_cfg;
    S.set_lane t (1 - txl) rx_cfg;
    let pick a b = if txl = 0 then a else b in
    let lo, hi =
      Layout.Pin_src.(pack [ sck, pick lane0_clock lane1_clock; mosi, pick lane0 lane1 ])
    in
    S.set_pin_src t lo;
    S.set_pin_src_hi t hi;
    let ans = Array.of_list (to_bits back) in
    let v, f = device ~d:delay ~now:(fun () -> t.cycle) ~cpol ~cpha ~answer:(fun k -> if k < 32 then ans.(k) else 1) () in
    t.device <- f;
    S.push_tx t out;
    S.start t ();
    S.ticks t 400;
    let rx = S.read t ~space:S.Space.rx ~addr:0 4 in
    want "lane clock: the device's bytes" (List.equal Int.equal (to_bytes (List.rev v.got)) out);
    want "lane clock: the chip's bytes" (List.equal Int.equal rx back))

let compares () =
  let open Spec in
  let t = S.create () in
  let show n flag pin next =
    loc n
      [ edge ~goto:next (always |> Spec.flag flag) (nop |> set pin true)
      ; edge ~goto:next always (nop |> set pin false)
      ]
  in
  S.load t
    { name = "flags"
    ; locs =
        [ loc "in" [ edge ~goto:"a" always (nop |> Test_match.shift8) ]
        ; show "a" Layout.Flag.match_a 0 "b"
        ; show "b" Layout.Flag.match_b 1 "c"
        ; show "c" Layout.Flag.match_inv 2 "end"
        ; loc "end" []
        ]
    };
  List.iter [ 0x30, 0x18; 5, 0xA1; 0x3D, 0x2C; 0x3F, 0xF7; 0x2D, 0x80 ] ~f:(fun (a, v) -> wr t a v);
  List.iter [ 0xA1, 1; 0xA9, 1; 0x21, 0; 0x2C, 2; 0x24, 2; 0xAC, 0; 0xFF, 4; 0xF7, 4; 0x7F, 0 ] ~f:(fun (byte, flags) ->
    t.device <- (fun ~out:_ ~oe:_ -> byte);
    S.start t ();
    S.ticks t 80;
    want (Printf.sprintf "compares of %02x" byte) (S.get t.o.pins_out land 7 = flags);
    S.stop t)

let align () =
  let open Test_align in
  let t = S.create () in
  let rs = Random.State.make [| 41 |] in
  let r = Spec.region spec in
  S.load ~rx_lanes:[ 0; 1 ] ~main:r.main_a t spec;
  let crc = Model.store_crc32 ~words:(2 * r.records) (Spec.store_image ~rx_lanes:[ 0; 1 ] spec) in
  wr t 0x1E r.records;
  wr t 0x40 r.main_a;
  S.write t ~space:S.Space.csr ~addr:0x18 (List.init 4 ~f:(fun k -> (crc lsr (8 * k)) land 0xFF));
  wr t S.csr_ctrl 0x10;
  S.ticks t 4200;
  Array.iter regions ~f:(fun (l, start, len) ->
    S.write t ~space:S.Space.lanes ~addr:((32 * l) + 24) [ start land 255; start lsr 8; len land 255; (len lsr 8) lor 0x80 ];
    S.set_lane t l cfg);
  (* half bits of 2 cycles, changing on clock edges *)
  let halves = ref [||] and from = ref 0 in
  t.device <- (fun ~out:_ ~oe:_ ->
    let k = (t.cycle - !from) / 2 in
    let v = if t.cycle >= !from && k < Array.length !halves then !halves.(k) else 1 in
    0xFF land lnot (1 lsl rd) lor (v lsl rd));
  S.write t ~space:S.Space.csr ~addr:S.csr_config [ 0x80; 0; 0 ];
  wr t S.csr_ctrl 1;
  S.push_tx t [ 0; 0 ];
  let send h f =
    let hs = lost h (wire f) in
    halves := hs;
    from := t.cycle + 4;
    S.ticks t ((2 * Array.length hs) + 60)
  in
  let bad = random_frame rs 64 and f = random_frame rs 64 and g = random_frame rs 77 in
  send 0 (List.mapi bad ~f:(fun k b -> if k = 30 then b lxor 4 else b));
  want "a bad frame is counted, not reported" (S.status t land 8 = 0 && csr t 0x29 = 1);
  let stored l f =
    let _, start, _ = regions.(l) in
    want "frame length" (le (S.read t ~space:S.Space.csr ~addr:(0x25 + (2 * l)) 2) = List.length f);
    want "frame bytes" (same f (List.tl_exn (S.read t ~space:S.Space.pkt ~addr:start (List.length f + 1))))
  in
  send 21 f;
  want "frame reported" (S.status t land 8 <> 0);
  stored 0 f;
  ignore (S.read t ~space:S.Space.rx ~addr:0 1 : int list);
  send 0 g;
  stored 1 g

let () =
  let dir = (Sys.get_argv ()).(1) in
  let buf = Buffer.create (1 lsl 22) and n = ref 0 and fresh = ref false in
  S.on_create := (fun _ -> fresh := true);
  S.on_tick := (fun t ->
    Int.incr n;
    let g = S.get in
    Printf.bprintf buf "%d %x %x %x %02x %x %x %x %x %x %02x %02x\n" (if !fresh then 1 else 0) (g t.i.cs_n) (g t.i.sck) (g t.i.mosi)
      (g t.i.pins_in) (g t.o.miso) (g t.o.irq) (g t.o.viol) (g t.o.entry) (g t.o.dbg) (g t.o.pins_out) (g t.o.pins_oe);
    fresh := false);
  List.iter [ "trace", trace; "lane clock", clock; "byte compares", compares; "Ethernet align", align ] ~f:(fun (name, f) ->
    let before = !n in
    f ();
    printf "%s: %d cycles\n" name (!n - before));
  Out_channel.write_all (dir ^ "/vectors_g1.txt") ~data:(Buffer.contents buf);
  printf "wrote %d group 1 chip vectors\n" !n
;;
