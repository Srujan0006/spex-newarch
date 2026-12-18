(* F-05: reset in the middle of an SPI command, an image load and a coverage update, all through
   the chip's pins (Chip.Sim_top). The oracle is ENGINE.md, Reset and Image validation, and
   host_spi.ml's register map, not the RTL: a reset clears every register to its reset value
   (CSRs, FIFOs, image_valid, the SPI shifter) and leaves the two SRAMs (location store,
   coverage) as they are. So after a reset: image_valid is 0 and start is refused until a new
   check sweep; that sweep passes without rewriting the store when the store was complete; a
   coverage word is the value before the interrupted update or after it, never a mix; and the
   next SPI frame is read from its first bit.

   Simulation limit: the reset is applied between two clock edges, as the synchroniser in
   project.v releases it. Its assertion is asynchronous on silicon; an SRAM write cut by a
   reset edge close to the clock is not modelled here. *)
open! Base
open! Stdio
open Spex
module S = Spi_host

let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

(* rst_n low for [n] cycles: every register to its reset value, as create does *)
let reset ?(n = 3) (t : S.t) =
  t.i.clear := Hardcaml.Bits.vdd;
  Hardcaml.Cyclesim.reset t.sim;
  S.ticks t n;
  t.i.clear := Hardcaml.Bits.gnd;
  S.ticks t 2
;;

let csr t a n = S.read t ~space:S.Space.csr ~addr:a n
let image t = List.hd_exn (csr t 0x13 1)
let flags t = List.hd_exn (csr t 6 1)
let spec = Protocols.uart_tx ~pin:0 ~n:16 ()

let state (t : S.t) =
  let im = image t and f = flags t in
  Printf.sprintf "image_valid %d verify_busy %d, CONFIG %s, host_err %d" (im lsr 7) ((im lsr 6) land 1)
    (hex (csr t 1 3)) ((f lsr 3) land 1)
;;

(* start, then: running? and the host error cause *)
(* host_err is sticky: a refused start leaves it set until the host clears it *)
let try_start (t : S.t) =
  S.start t ();
  let running = S.status t land 0x80 <> 0 and f = flags t in
  S.stop t;
  Printf.sprintf "start: running %b, host_err %d cause %d" running ((f lsr 3) land 1) (f land 7)
;;

(* one frame, bit by bit, with a reset after [cut] SCK periods; [after] decides what the host
   does next: raise CS_n, or (not knowing about the reset) clock out the rest *)
let frame_with_reset (t : S.t) bytes ~cut ~after =
  S.set t.i.cs_n 0;
  S.ticks t (2 * t.half);
  let bits = List.concat_map bytes ~f:(fun b -> List.init 8 ~f:(fun k -> (b lsr (7 - k)) land 1)) in
  List.iteri bits ~f:(fun k bit ->
    if k = cut then (
      reset t;
      match after with `Raise_cs -> S.set t.i.cs_n 1; S.ticks t (2 * t.half) | `Keep_going -> ());
    if k < cut || Poly.(after = `Keep_going)
    then (
      S.set t.i.mosi bit;
      S.ticks t t.half;
      S.set t.i.sck 1;
      S.ticks t t.half;
      S.set t.i.sck 0));
  S.ticks t t.half;
  S.set t.i.cs_n 1;
  S.ticks t (2 * t.half)
;;

let%expect_test "reset in the middle of an SPI command" =
  (* a CSR write of CONFIG, START_LOC, RECOVER_LOC = 31 2a 15, cut inside each of its bytes *)
  let cmd = [ S.Space.csr; 0; 1; 0x31; 0x2A; 0x15 ] in
  List.iter [ 4; 12; 20; 28; 36; 44 ] ~f:(fun cut ->
    List.iter [ `Raise_cs; `Keep_going ] ~f:(fun after ->
      let t = S.create () in
      S.write t ~space:S.Space.csr ~addr:1 [ 0x0F; 0x07; 0x03 ];
      frame_with_reset t cmd ~cut ~after;
      let r = hex (csr t 1 3) in
      (* the next frame is read from its first bit *)
      S.write t ~space:S.Space.csr ~addr:1 [ 0x05; 0x06; 0x07 ];
      printf "cut at bit %2d, then %-10s: CONFIG..RECOVER %s; next frame writes %s\n" cut
        (match after with `Raise_cs -> "CS_n high" | `Keep_going -> "the rest")
        r (hex (csr t 1 3))));
  [%expect {|
    cut at bit  4, then CS_n high : CONFIG..RECOVER 00 00 00; next frame writes 05 06 07
    cut at bit  4, then the rest  : CONFIG..RECOVER 00 00 00; next frame writes 05 06 07
    cut at bit 12, then CS_n high : CONFIG..RECOVER 00 00 00; next frame writes 05 06 07
    cut at bit 12, then the rest  : CONFIG..RECOVER 00 00 00; next frame writes 05 06 07
    cut at bit 20, then CS_n high : CONFIG..RECOVER 00 00 00; next frame writes 05 06 07
    cut at bit 20, then the rest  : CONFIG..RECOVER 00 00 00; next frame writes 05 06 07
    cut at bit 28, then CS_n high : CONFIG..RECOVER 00 00 00; next frame writes 05 06 07
    cut at bit 28, then the rest  : CONFIG..RECOVER 00 00 00; next frame writes 05 06 07
    cut at bit 36, then CS_n high : CONFIG..RECOVER 00 00 00; next frame writes 05 06 07
    cut at bit 36, then the rest  : CONFIG..RECOVER 00 00 00; next frame writes 05 06 07
    cut at bit 44, then CS_n high : CONFIG..RECOVER 00 00 00; next frame writes 05 06 07
    cut at bit 44, then the rest  : CONFIG..RECOVER 00 00 00; next frame writes 05 06 07
    |}]
;;

let%expect_test "reset in the middle of an image load" =
  let records = Spec.compile ~warn:ignore spec in
  let crc = Model.store_crc32 (Spec.store_image spec) in
  let write_record t loc =
    let r = records.(loc) in
    S.write t ~space:S.Space.records ~addr:(loc lsl 6)
      (List.init 64 ~f:(fun k -> Hardcaml.Bits.to_int (Hardcaml.Bits.select r ((8 * k) + 7) (8 * k))))
  in
  let expect t = S.write t ~space:S.Space.csr ~addr:0x18 (List.init 4 ~f:(fun k -> (crc lsr (8 * k)) land 0xFF)) in
  let verify ?(wait = 4200) t = S.write t ~space:S.Space.csr ~addr:0 [ 0x10 ]; S.ticks t wait in
  (* 1. reset after one of three records *)
  let t = S.create () in
  write_record t 0;
  reset t;
  let st = state t in
  printf "after a reset between records: %s\n  %s\n" st (try_start t);
  expect t;
  verify t;
  printf "  sweep with location 1 and 2 never written: %s\n" (state t);
  write_record t 1; write_record t 2; expect t; verify t;
  let st = state t in
  printf "  after writing them: %s; %s\n" st (try_start t);
  (* 2. a complete store, reset during the check sweep *)
  let t = S.create () in
  Array.iteri records ~f:(fun loc _ -> write_record t loc);
  expect t;
  verify ~wait:2000 t;
  printf "sweep in progress: %s\n" (state t);
  reset t;
  let st = state t in
  printf "after a reset during the sweep: %s\n  %s\n" st (try_start t);
  expect t;
  verify t;
  let st = state t in
  printf "  sweep again, nothing rewritten: %s; %s\n" st (try_start t);
  (* 3. a reset while running: the engine is Idle afterwards and must be verified again *)
  S.start t ();
  S.push_tx t [ 0x55 ];
  S.ticks t 100;
  printf "running before the reset: %b\n" (S.status t land 0x80 <> 0);
  reset t;
  let running = S.status t land 0x80 <> 0 in
  printf "after a reset while running: running %b; %s\n" running (state t);
  [%expect {|
    after a reset between records: image_valid 0 verify_busy 0, CONFIG 00 00 00, host_err 0
      start: running false, host_err 1 cause 4
      sweep with location 1 and 2 never written: image_valid 0 verify_busy 0, CONFIG 00 00 00, host_err 1
      after writing them: image_valid 1 verify_busy 0, CONFIG 00 00 00, host_err 1; start: running true, host_err 1 cause 4
    sweep in progress: image_valid 0 verify_busy 1, CONFIG 00 00 00, host_err 0
    after a reset during the sweep: image_valid 0 verify_busy 0, CONFIG 00 00 00, host_err 0
      start: running false, host_err 1 cause 4
      sweep again, nothing rewritten: image_valid 1 verify_busy 0, CONFIG 00 00 00, host_err 1; start: running true, host_err 1 cause 4
    running before the reset: true
    after a reset while running: running false; image_valid 0 verify_busy 0, CONFIG 00 00 00, host_err 0
    |}]
;;

(* A coverage update reads a word and writes it back two cycles later. Reset at each of 48
   consecutive cycle offsets across three bit times of a UART byte (an edge fires every 16
   cycles), then read the coverage words. Oracle (ENGINE.md, Coverage: the store is an SRAM the
   reset does not clear; an update is one write of the whole word): from offset k to k + 1 each
   word's count rises by 0 or 1, and a visited word's min and max equal those of an uncut run
   (every visit of this spec has the same timing). A torn word, a write of stale data after the
   reset, or an update counted twice breaks one of the two. *)
let%expect_test "reset in the middle of a coverage update" =
  let words (t : S.t) =
    List.concat_map [ 0; 1; 2 ] ~f:(fun loc ->
      List.init 2 ~f:(fun e ->
        let b = S.read t ~space:S.Space.coverage ~addr:((loc lsl 4) lor (e lsl 2)) 4 in
        List.foldi b ~init:0 ~f:(fun k a x -> a lor (x lsl (8 * k)))))
  in
  let count w = w lsr 24 and rest w = w land 0xFF_FFFF in
  let begin_run () =
    let t = S.create () in
    S.load t spec;
    S.start t ~cover:true ();
    S.push_tx t [ 0xA5; 0x3C ];
    t
  in
  let full =
    let t = begin_run () in
    S.ticks t 1000;
    S.stop t;
    words t
  in
  let cut k =
    let t = begin_run () in
    S.ticks t k;
    reset t;
    words t
  in
  printf "uncut run: %s\n" (String.concat ~sep:" " (List.map full ~f:(Printf.sprintf "%08x")));
  let prev = ref (cut 199) and steps = ref 0 and bad = ref [] in
  for k = 200 to 247 do
    let w = cut k in
    List.iteri (List.zip_exn !prev w) ~f:(fun j (a, b) ->
      let d = count b - count a in
      if d = 1 then Int.incr steps;
      if d < 0 || d > 1 || (count b > 0 && rest b <> rest (List.nth_exn full j))
      then bad := Printf.sprintf "offset %d word %d: %08x after %08x" k j b a :: !bad);
    prev := w
  done;
  printf "48 offsets: %d single-count steps, %d words breaking the oracle\n" !steps (List.length !bad);
  List.iter (List.rev !bad) ~f:print_endline;
  [%expect {|
    uncut run: 010cf0cf 00000000 0200f00f 1000f00f 0100f00f 0100f00f
    48 offsets: 3 single-count steps, 0 words breaking the oracle
    |}]
;;
