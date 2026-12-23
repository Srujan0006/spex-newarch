(* Bit lane on its own: RTL ([Lane]) against the reference model ([Lane_model]) every
   cycle, under random configurations, commands and pin activity; then TX -> RX
   loopback for every line code and stuffing mode. *)

open! Base
open! Stdio
open! Hardcaml
open Spex
open Layout
module Sim = Cyclesim.With_interface (Lane.I) (Lane.O)

type lane =
  { sim : Sim.t
  ; i : Bits.t ref Lane.I.t
  ; o : Bits.t ref Lane.O.t
  ; model : Lane_model.t
  ; fifo : int Queue.t
  ; rx : int Queue.t
  ; mutable cycle : int
  ; mutable ps : int (** pins_s: the pins one cycle ago, as the model sees them *)
  ; mutable pq : int (** pins_q: two cycles ago *)
  ; mutable ph_ : int (** pins_h: the half-cycle sample, as the model sees it (as pins_s) *)
  ; mutable prev_pins : int
  }

let set r v = r := Bits.of_int ~width:(Bits.width !r) v
let get r = Bits.to_int !r

let create (cfg : int Lane_cfg.t) =
  let sim = Sim.create (Lane.create (Scope.create ~flatten_design:true ())) in
  let i = Cyclesim.inputs sim in
  (* outputs as seen before the clock edge: this cycle's strobes and the state *)
  let o = Cyclesim.outputs ~clock_edge:Before sim in
  i.clear := Bits.vdd;
  Cyclesim.cycle sim;
  (* pd/b1: registers reset asynchronously; Cyclesim ignores a reset port in [cycle] and loads
     reset values only in [Cyclesim.reset], so apply them here, where the clear edge did *)
  Cyclesim.reset sim;
  i.clear := Bits.gnd;
  Lane_cfg.iter2 i.cfg cfg ~f:set;
  { sim; i; o; model = Lane_model.create (); fifo = Queue.create (); rx = Queue.create (); cycle = 0; ps = 0; pq = 0; ph_ = 0; prev_pins = 0 }
;;

let cfg_of l = Lane_cfg.map l.i.cfg ~f:get

(** One cycle with command [k]. [pins] go into the synchroniser's first flop (the RTL's
    [sync1]); the model sees them a cycle later as [pins_s] and two cycles later as
    [pins_q], as in the chip. Both start at 0, the RTL pin registers' reset value. *)
let cycle ?half ?(samp = false) l ~pins (k : Lane_model.cmd) =
  let head = Queue.peek l.fifo in
  let pins_s = l.ps
  and pins_q = l.pq in
  (* the half-cycle sample: [half] if given, else the previous cycle's pins (as the
     harness) *)
  let pins_h = l.ph_ in
  let half = Option.value half ~default:l.prev_pins in
  l.prev_pins <- pins;
  l.pq <- l.ps;
  l.ps <- pins;
  l.ph_ <- half;
  set l.i.hsync half;
  set l.i.samp (Bool.to_int samp);
  set l.i.sync1 pins;
  set l.i.tx_head (Option.value head ~default:0);
  set l.i.tx_empty (Bool.to_int (Option.is_none head));
  set l.i.go (Bool.to_int k.go);
  set l.i.end_ (Bool.to_int k.end_);
  set l.i.crc_cmd (Bool.to_int k.crc);
  set l.i.reset (Bool.to_int k.reset);
  Cyclesim.cycle l.sim;
  let rtl =
    ( get l.o.out
    , get l.o.pop = 1
    , (if get l.o.push = 1 then Some (get l.o.push_data) else None)
    , [ get l.o.done_; get l.o.crc_ok; get l.o.sync_hit; get l.o.error ]
    , get l.o.err_kind )
  in
  let r_lost = get l.o.lost = 1 in
  let out_before = l.model.out in
  let flags_before = List.map (Lane_model.flags l.model) ~f:Bool.to_int in
  let kind_before = l.model.kind in
  let r_ck = get l.o.ck and r_strobe = get l.o.strobe = 1 in
  let ck_before = Lane_model.clock l.model (cfg_of l) in
  let s = Lane_model.step ~samp l.model (cfg_of l) k ~pins_s ~pins_q ~pins_h ~tx_head:head in
  let mdl = out_before, s.pop, s.push, flags_before, kind_before in
  let r_out, r_pop, r_push, r_flags, r_kind = rtl in
  if not
       (r_out = out_before
        && Bool.equal r_pop s.pop
        && Option.equal Int.equal r_push s.push
        && List.equal Int.equal r_flags flags_before
        && r_kind = kind_before
        && Bool.equal r_lost s.lost
        && r_ck = ck_before
        && Bool.equal r_strobe s.strobe)
  then
    raise_s
      [%message
        "lane RTL and model disagree"
          ~cycle:(l.cycle : int)
          (r_out : int)
          (r_pop : bool)
          (r_push : int option)
          (r_flags : int list)
          (r_kind : int)
          (r_lost : bool)
          ~mdl_lost:(s.lost : bool)
          ~mdl:(mdl : int * bool * int option * int list * int)];
  if s.pop then ignore (Queue.dequeue_exn l.fifo : int);
  Option.iter s.push ~f:(Queue.enqueue l.rx);
  l.cycle <- l.cycle + 1
;;

let random_cfg rs : int Lane_cfg.t =
  let int n = Random.State.int rs n in
  let width = int 33 in
  let left v = if width = 0 then 0 else (v land ((1 lsl width) - 1)) lsl (32 - width) in
  { dir = int 2
  ; div_int = 4 + int 20
  ; div_frac = (if int 2 = 0 then 0 else int 256)
  ; clk_pin_en = Bool.to_int (int 5 = 0)
  ; clk_pin = int 8
  ; clk_edge = int 2
  ; code = int 4
  ; stuff = int 3
  ; stuff_len = 1 + int 7
  ; poly = left (Random.State.bits rs)
  ; init = left (Random.State.bits rs)
  ; crc_width = width
  ; crc_inv = int 2
  ; sync = int 0x10000
  ; sync_mask = (if int 2 = 0 then 0 else int 0x10000)
  ; data_pin = int 8
  ; lsb_first = int 2
  ; readback = int 2
  ; frame_bits = int 40
  ; skip = (if int 4 = 0 then int 40 else 0)
  ; len_en = Bool.to_int (int 3 = 0)
  ; len_pos = int 40
  ; len_max = int 16
  ; crc_resid = Bool.to_int (int 3 = 0)
  ; ck_en = 0; cpol = 0; cpha = 0; samp_lane = 0; samp_dly = 0; align = 0
  }
;;

let%expect_test "lane RTL and model agree: 400 random configurations x 3000 cycles" =
  let pushes = ref 0
  and pops = ref 0
  and errors = ref 0
  and crc_oks = ref 0
  and dones = ref 0
  and len_set = ref 0
  and resid_oks = ref 0 in
  for seed = 1 to 400 do
    let rs = Random.State.make [| seed |] in
    let int n = Random.State.int rs n in
    let l = create (random_cfg rs) in
    for _ = 1 to 20 do
      Queue.enqueue l.fifo (int 256)
    done;
    let pins = ref (int 256) in
    let seen_done = ref false
    and seen_len = ref false in
    for _ = 1 to 3000 do
      (* the data pin follows the lane's own output half the time, like a bus *)
      if int 6 = 0 then pins := !pins lxor (1 lsl int 8);
      if int 2 = 0
      then (
        let p = (cfg_of l).data_pin in
        pins := (!pins land lnot (1 lsl p)) lor (l.model.out lsl p));
      let k : Lane_model.cmd =
        match int 60 with
        | 0 -> { Lane_model.no_cmd with go = true }
        | 1 -> { Lane_model.no_cmd with end_ = true }
        | 2 | 3 -> { Lane_model.no_cmd with crc = true }
        | 4 when int 4 = 0 -> { Lane_model.no_cmd with reset = true }
        | _ -> Lane_model.no_cmd
      in
      (* the half-cycle sample lies between the previous and this cycle's level: either,
         at random (a change early or late in the cycle) *)
      let half = if int 2 = 0 then !pins else l.prev_pins in
      cycle ~half l ~pins:!pins k;
      if l.model.error then Int.incr errors;
      if l.model.crc_ok then Int.incr crc_oks;
      if l.model.crc_ok && (cfg_of l).crc_resid = 1 then Int.incr resid_oks;
      if Lane_model.equal_mode l.model.mode Done then seen_done := true;
      if l.model.len_known then seen_len := true
    done;
    if !seen_done then Int.incr dones;
    if !seen_len then Int.incr len_set;
    pushes := !pushes + Queue.length l.rx;
    pops := !pops + (20 - Queue.length l.fifo)
  done;
  printf
    "pushes %d, pops %d, configurations reaching Done %d, cycles with error %d, with crc_ok %d, \
     with a length from the field %d; crc_ok cycles in CRC residual mode %d\n"
    !pushes !pops !dones !errors !crc_oks !len_set !resid_oks;
  [%expect {| pushes 1357, pops 3900, configurations reaching Done 41, cycles with error 28203, with crc_ok 157, with a length from the field 2; crc_ok cycles in CRC residual mode 65 |}]
;;

let%expect_test "V2: clock output and sampling by strobes, 300 random configurations x 1500 cycles" =
  let strobes = ref 0 and edges = ref 0 and taken = ref 0 and aborted = ref 0 in
  for seed = 1 to 300 do
    let rs = Random.State.make [| seed; 17 |] in
    let int n = Random.State.int rs n in
    let c = random_cfg rs in
    let l =
      create
        { c with
          ck_en = Bool.to_int (int 6 <> 0)
        ; cpol = int 2
        ; cpha = int 2
        ; samp_lane = Bool.to_int (int 6 <> 0)
        ; samp_dly = int 8
        ; clk_pin_en = Bool.to_int (int 10 = 0)
        ; div_int = 4 + int 6
        ; code = (if int 3 = 0 then int 4 else 0)
        ; readback = Bool.to_int (int 8 = 0)
        }
    in
    let pins = ref (int 256) in
    for _ = 1 to 1500 do
      if int 6 = 0 then pins := !pins lxor (1 lsl int 8);
      if int 40 = 0 && Queue.length l.fifo < 8 then Queue.enqueue l.fifo (int 256);
      let k : Lane_model.cmd =
        match int 150 with
        | 0 | 1 -> { Lane_model.no_cmd with go = true }
        | 2 -> { Lane_model.no_cmd with end_ = true }
        | 3 | 4 -> { Lane_model.no_cmd with crc = true }
        | 5 when int 2 = 0 -> { Lane_model.no_cmd with reset = true }
        | _ -> Lane_model.no_cmd
      in
      let before = l.model.act and run = Lane_model.equal_mode l.model.mode Run in
      let samp = int 5 = 0 in
      cycle ~samp l ~pins:!pins k;
      if l.model.act <> before then Int.incr edges;
      if get l.o.strobe = 1 then Int.incr strobes;
      if run && before = 1 && (k.go || k.end_ || k.reset) then Int.incr aborted;
      if run && samp && c.dir = 1 && (cfg_of l).samp_lane = 1 then Int.incr taken
    done
  done;
  printf "clock edges %d, strobes %d, clocks cut by a command %d, strobes at a running receiver %d\n" !edges !strobes
    !aborted !taken;
  [%expect {| clock edges 24714, strobes 12292, clocks cut by a command 894, strobes at a running receiver 13454 |}]
;;

(* ---- TX -> RX loopback ---- *)

let loopback ~code ~stuff ~stuff_len ~div_int ~div_frac bytes =
  let crc_width = 15 in
  let base : int Lane_cfg.t =
    { dir = 0
    ; div_int
    ; div_frac
    ; clk_pin_en = 0
    ; clk_pin = 0
    ; clk_edge = 0
    ; code
    ; stuff
    ; stuff_len
    ; poly = 0x4599 lsl (32 - crc_width)
    ; init = 0
    ; crc_width
    ; crc_inv = 0
    ; sync = 0
    ; sync_mask = 0
    ; data_pin = 0
    ; lsb_first = 1
    ; readback = 0
    ; frame_bits = 8 * List.length bytes
    ; skip = 0
    ; len_en = 0
    ; len_pos = 0
    ; len_max = 0
    ; crc_resid = 0
  ; ck_en = 0; cpol = 0; cpha = 0; samp_lane = 0; samp_dly = 0; align = 0
    }
  in
  let tx = create base in
  let rx = create { base with dir = 1; data_pin = 1 } in
  List.iter bytes ~f:(Queue.enqueue tx.fifo);
  (* the wire: TX out on pin 0, delayed 2 cycles (a synchroniser) onto pin 1 *)
  let d1 = ref 1
  and d2 = ref 1 in
  let go = { Lane_model.no_cmd with go = true }
  and crc = { Lane_model.no_cmd with crc = true } in
  let pins () = 0xFC lor !d2 lsl 1 lor tx.model.out in
  let step ktx krx =
    let p = pins () in
    cycle tx ~pins:p ktx;
    cycle rx ~pins:p krx;
    d2 := !d1;
    d1 := tx.model.out
  in
  (* let the idle-high line reach the lanes' pin registers (reset 0) before GO, or the
     armed RX lane takes the 0 -> 1 as a bit start *)
  for _ = 1 to 3 do
    step Lane_model.no_cmd Lane_model.no_cmd
  done;
  step Lane_model.no_cmd go;
  for _ = 1 to 3 do
    step Lane_model.no_cmd Lane_model.no_cmd
  done;
  step go crc;
  step crc Lane_model.no_cmd;
  let n = ref 0 in
  while (not (Lane_model.equal_mode rx.model.mode Done)) && !n < 20_000 && not rx.model.error do
    step Lane_model.no_cmd Lane_model.no_cmd;
    Int.incr n
  done;
  let got = Queue.to_list rx.rx in
  printf
    "code %d stuff %d/%d div %d+%d/256: %s, rx crc_ok %b, error %b, %d cycles\n"
    code
    stuff
    stuff_len
    div_int
    div_frac
    (if List.equal Int.equal got bytes then "bytes match" else "BYTES DIFFER")
    rx.model.crc_ok
    rx.model.error
    !n
;;

(* ---- WO-3.0 / WO-3.3: TX -> RX loopback through a jittered line ----

   10BASE-T rate: Manchester at divider 4 (10 Mb/s at 40 MHz). The TX lane's output is a
   level per cycle; each of its edges is placed in continuous time at its cycle, plus a
   random clock phase [phi] per frame (TX and RX clocks are not aligned), plus a random
   offset in [-j, +j] per edge, all in tenths of a cycle (2.5 ns at 40 MHz), and with
   [ppm] the TX clock runs that many parts per million fast (negative: slow). The RX
   lane's pin register samples that line once per cycle, 2 cycles later (the wire delay
   of [loopback]), and its half-cycle sample (pins_h) half a cycle before. Both lanes run
   RTL against the model every cycle. A frame passes if the RX lane ends with [crc_ok], no
   error and exactly the bytes sent.
   WO-3.0 (2026-11-30, the rule before WO-3.3): +-0 ns 1000/1000, +-2.5 ns 814, +-5 ns 599,
   +-10 ns 196 [Measured, PROGRESS].
   Planted bug (2026-11-30): an edge offset that is never applied ([d = 0]) makes every
   point 10/10 and fails the expect block. *)
let jitter_pass ?(ppm = 0) ?(nbytes = 20) ?(div = 4) ~j ~frames ~seed () =
  let rs = Random.State.make [| seed |] in
  let pass = ref 0 in
  for _ = 1 to frames do
    let bytes = 0x55 :: List.init nbytes ~f:(fun _ -> Random.State.int rs 256) in
    let crc_width = 15 in
    let base : int Lane_cfg.t =
      { dir = 0; div_int = div; div_frac = 0; clk_pin_en = 0; clk_pin = 0; clk_edge = 0
      ; code = Code.manchester; stuff = 0; stuff_len = 5
      ; poly = 0x4599 lsl (32 - crc_width); init = 0; crc_width; crc_inv = 0
      ; sync = 0; sync_mask = 0; data_pin = 0; lsb_first = 1; readback = 0
      ; frame_bits = 8 * List.length bytes; skip = 0; len_en = 0; len_pos = 0; len_max = 0
      ; crc_resid = 0
  ; ck_en = 0; cpol = 0; cpha = 0; samp_lane = 0; samp_dly = 0; align = 0 }
    in
    let tx = create base in
    let rx = create { base with dir = 1; data_pin = 1 } in
    List.iter bytes ~f:(Queue.enqueue tx.fifo);
    let phi = Random.State.int rs 10 in
    (* edges as (time in tenths, new level); the line idles high *)
    let edges = ref [ Int.min_value, 1 ] in
    let last = ref 1 in
    let k = ref 0 in
    let line_at t =
      List.fold !edges ~init:(Int.min_value, 1) ~f:(fun (bt, bl) (et, el) ->
        if et <= t && et >= bt then et, el else bt, bl)
      |> snd
    in
    let step ktx krx =
      (* a TX level set in step i holds from cycle i + 1; [loopback] gives the RX in step
         k the level of cycle k - 1, here the line at the end of that cycle, and the
         half-cycle sample the line half a cycle before. With j = 0 and ppm = 0 every edge
         sits at integer + phi, so the RX sees exactly [loopback]'s wire for any phi. An
         edge moves by at most j <= 10 tenths, so every edge that can reach this sample
         comes from an earlier step *)
      let p = 0xFC lor (line_at ((10 * (!k - 1)) + 9) lsl 1) lor tx.model.out in
      let h = 0xFC lor (line_at ((10 * (!k - 1)) + 4) lsl 1) lor tx.model.out in
      cycle tx ~pins:p ktx;
      cycle ~half:h rx ~pins:p krx;
      if tx.model.out <> !last
      then begin
        let d = Random.State.int rs ((2 * j) + 1) - j in
        let t = 10 * (!k + 1) in
        edges := (t + phi + d + (t * ppm / 1_000_000), tx.model.out) :: !edges;
        last := tx.model.out
      end;
      Int.incr k
    in
    let go = { Lane_model.no_cmd with go = true }
    and crc = { Lane_model.no_cmd with crc = true } in
    for _ = 1 to 3 do step Lane_model.no_cmd Lane_model.no_cmd done;
    step Lane_model.no_cmd go;
    for _ = 1 to 3 do step Lane_model.no_cmd Lane_model.no_cmd done;
    step go crc;
    step crc Lane_model.no_cmd;
    let n = ref 0 in
    while (not (Lane_model.equal_mode rx.model.mode Done)) && !n < 50_000 && not rx.model.error do
      step Lane_model.no_cmd Lane_model.no_cmd;
      Int.incr n
    done;
    if rx.model.crc_ok && (not rx.model.error) && List.equal Int.equal (Queue.to_list rx.rx) bytes
    then Int.incr pass
  done;
  !pass
;;

let%expect_test "TX -> RX loopback: every line code and stuffing mode" =
  let bytes = [ 0x00; 0xFF; 0xA5; 0x3C; 0x80; 0x01; 0xFE; 0x7F ] in
  loopback ~code:Code.nrz ~stuff:0 ~stuff_len:5 ~div_int:16 ~div_frac:0 bytes;
  loopback ~code:Code.nrz ~stuff:1 ~stuff_len:5 ~div_int:16 ~div_frac:0 bytes;
  loopback ~code:Code.nrz ~stuff:1 ~stuff_len:5 ~div_int:13 ~div_frac:77 bytes;
  loopback ~code:Code.nrzi ~stuff:2 ~stuff_len:6 ~div_int:16 ~div_frac:0 bytes;
  (* Manchester: the frame starts with a 1 bit (802.3 preamble style), see ENGINE.md *)
  loopback ~code:Code.manchester ~stuff:0 ~stuff_len:5 ~div_int:16 ~div_frac:0 (0x55 :: bytes);
  loopback ~code:Code.manchester ~stuff:0 ~stuff_len:5 ~div_int:20 ~div_frac:100 (0x55 :: bytes);
  [%expect {|
    code 0 stuff 0/5 div 16+0/256: bytes match, rx crc_ok true, error false, 1259 cycles
    code 0 stuff 1/5 div 16+0/256: bytes match, rx crc_ok true, error false, 1355 cycles
    code 0 stuff 1/5 div 13+77/256: bytes match, rx crc_ok true, error false, 1125 cycles
    code 1 stuff 2/6 div 16+0/256: bytes match, rx crc_ok true, error false, 1307 cycles
    code 2 stuff 0/5 div 16+0/256: bytes match, rx crc_ok true, error false, 1391 cycles
    code 2 stuff 0/5 div 20+100/256: bytes match, rx crc_ok true, error false, 1771 cycles
    |}]
;;

let%expect_test "WO-3.3: Manchester at divider 4 through a jittered line" =
  (* 10 frames per point here; the 1,000-frame measurement (PROGRESS) is the same test
     with SPEX_JITTER_FRAMES=1000, whose output then differs from this expect block *)
  let frames =
    Option.value_map (Sys.getenv "SPEX_JITTER_FRAMES") ~default:10 ~f:Int.of_string
  in
  List.iter [ 0; 1; 2; 3; 4; 5; 6 ] ~f:(fun j ->
    printf "jitter +-%d.%d ns: %d/%d frames pass\n" (j * 25 / 10) (j * 25 % 10)
      (jitter_pass ~j ~frames ~seed:j ()) frames);
  (* the TX clock 2000 ppm fast and slow (10 x 802.3's combined tolerance [Memory]) on
     200-byte frames, at +-10 ns *)
  List.iter [ 2000; -2000 ] ~f:(fun ppm ->
    printf "%+d ppm, 200-byte frames, jitter +-10.0 ns: %d/%d frames pass\n" ppm
      (jitter_pass ~ppm ~nbytes:200 ~j:4 ~frames ~seed:ppm ()) frames);
  (* other dividers (the tracker's thresholds scale with div_int): +-0.4 cycle of jitter *)
  List.iter [ 8; 16 ] ~f:(fun div ->
    printf "divider %d, jitter +-0.4 cycle: %d/%d frames pass\n" div
      (jitter_pass ~div ~j:4 ~frames ~seed:div ()) frames);
  [%expect {|
    jitter +-0.0 ns: 10/10 frames pass
    jitter +-2.5 ns: 10/10 frames pass
    jitter +-5.0 ns: 10/10 frames pass
    jitter +-7.5 ns: 10/10 frames pass
    jitter +-10.0 ns: 10/10 frames pass
    jitter +-12.5 ns: 10/10 frames pass
    jitter +-15.0 ns: 9/10 frames pass
    +2000 ppm, 200-byte frames, jitter +-10.0 ns: 10/10 frames pass
    -2000 ppm, 200-byte frames, jitter +-10.0 ns: 10/10 frames pass
    divider 8, jitter +-0.4 cycle: 10/10 frames pass
    divider 16, jitter +-0.4 cycle: 10/10 frames pass
    |}]
;;
