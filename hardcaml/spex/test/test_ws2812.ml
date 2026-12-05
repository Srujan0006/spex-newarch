(* WS2812 LED data (Phase 4, WO-4.1).
   The oracle is an LED chain written from the WS2812B data sheet, not from the specs:
   a bit is a high pulse of T0H = 0.4 us (0) or T1H = 0.8 us (1) followed by a low of
   T0L = 0.85 us or T1L = 0.45 us, each +-150 ns; each LED keeps the first 24 bits (G,
   R, B, MSB first) and passes the rest on; a low of more than 50 us (RES) latches
   [Memory: WS2812B data sheet, timing table; not re-read]. 40 MHz: 40 cycles per us.
   Measured (2026-12-05): two LEDs latch GRB ff0080 / 015ac3, then 001000 / 200030;
   highs exactly 400 / 800 ns, lows 450 / 850 ns, no bad bit. The monitor decodes the
   bench driver's bytes without driving a pin and logs a 600 ns high, a 1 us high and
   a 500 ns bit period as one violation each at the predicted cycle.
   Planted bugs (by hand in src/protocols.ml, one at a time, 2026-12-05), each killed:
   driver: a 1 sent with T0H; LSB first; the bit period one cycle short; no latch time.
   Monitor: T0H window not checked; no lower bound on the period; LSB first; the
   sample point at T0H. *)

open! Base
open! Stdio
open Spex
module H = Harness

let pin = 0
let ns n = n * 40 / 1000
let t0h, t1h, t0l, t1l, tol = ns 400, ns 800, ns 850, ns 450, ns 150
let period = t0h + t0l
let res = ns 50_000
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

(* ---- the LED chain oracle ---- *)
type chain =
  { mutable now : int
  ; mutable prev : int
  ; mutable rose : int
  ; mutable fell : int
  ; mutable bits : int list (* this frame's bits, newest first *)
  ; mutable bad : string list
  ; mutable latched : int list list (* each latch: the colours (GRB words) *)
  ; mutable highs : int list
  ; mutable lows : int list
  }

let create_chain () =
  { now = 0; prev = 0; rose = -1; fell = -1; bits = []; bad = []; latched = []; highs = []; lows = [] }
;;

let chain_step (c : chain) ~leds lv =
  let t = c.now in
  c.now <- t + 1;
  let near x target = abs (x - target) <= tol in
  if c.prev = 0 && lv = 1
  then (
    (* a low before this rise: check it against the previous bit's TxL *)
    (match c.bits with
     | b :: _ when c.fell >= 0 ->
       let low = t - c.fell in
       c.lows <- low :: c.lows;
       if not (near low (if b = 1 then t1l else t0l))
       then c.bad <- Printf.sprintf "low %d ns after a %d" (low * 25) b :: c.bad
     | _ -> ());
    c.rose <- t);
  if c.prev = 1 && lv = 0
  then (
    let high = t - c.rose in
    c.highs <- high :: c.highs;
    c.fell <- t;
    if near high t0h
    then c.bits <- 0 :: c.bits
    else if near high t1h
    then c.bits <- 1 :: c.bits
    else c.bad <- Printf.sprintf "high %d ns" (high * 25) :: c.bad);
  if lv = 0 && c.fell >= 0 && t - c.fell = res + 1
  then (
    (* latch: LED k takes bits 24k .. 24k + 23 *)
    let bits = List.rev c.bits in
    let word l = List.fold l ~init:0 ~f:(fun acc b -> (acc lsl 1) lor b) in
    c.latched
    <- List.init leds ~f:(fun k ->
         let l = List.take (List.drop bits (24 * k)) 24 in
         if List.length l = 24 then word l else -1)
       :: c.latched;
    c.bits <- [];
    c.fell <- -1);
  c.prev <- lv
;;

let drive_run ~leds frames =
  let t = H.create () in
  H.load t (Protocols.ws2812_tx ~pin ~t0h ~t1h ~period ~reset_len:(res + ns 10_000));
  let c = create_chain () in
  t.device
  <- (fun ~out ~oe ->
       let lv = H.pin_level ~out ~oe pin in
       chain_step c ~leds (if oe land 1 = 0 then 0 else lv);
       H.pullups ~out ~oe);
  H.start t ();
  List.iter frames ~f:(fun bytes ->
    H.push_tx t bytes;
    H.cycles t ((List.length bytes * 8 * period) + res + ns 20_000));
  let mn l = List.fold l ~init:Int.max_value ~f:Int.min
  and mx l = List.fold l ~init:0 ~f:Int.max in
  List.iter (List.rev c.latched) ~f:(fun cols ->
    printf "latched: %s\n" (String.concat ~sep:" " (List.map cols ~f:(Printf.sprintf "GRB %06x"))));
  printf
    "high %d..%d ns, low %d..%d ns, bad bits [%s]\n"
    (mn c.highs * 25)
    (mx c.highs * 25)
    (mn c.lows * 25)
    (mx c.lows * 25)
    (String.concat ~sep:"; " (List.rev c.bad))
;;

let%expect_test "WS2812 driver (Drive): two LEDs, then a second frame" =
  drive_run ~leds:2 [ [ 0xFF; 0x00; 0x80; 0x01; 0x5A; 0xC3 ]; [ 0x00; 0x10; 0x00; 0x20; 0x00; 0x30 ] ];
  [%expect {|
    latched: GRB ff0080 GRB 015ac3
    latched: GRB 001000 GRB 200030
    high 400..800 ns, low 450..850 ns, bad bits []
    |}]
;;

(* ---- Check: a driver in the testbench; the engine only watches ---- *)
let wave ?(high = fun _ b -> if b = 1 then t1h else t0h) ?(low = fun _ b -> if b = 1 then t1l else t0l) bytes =
  let bits = List.concat_map bytes ~f:(fun b -> List.init 8 ~f:(fun k -> (b lsr (7 - k)) land 1)) in
  List.init (ns 5_000) ~f:(fun _ -> 0)
  @ List.concat_mapi bits ~f:(fun k b ->
    List.init (high k b) ~f:(fun _ -> 1) @ List.init (low k b) ~f:(fun _ -> 0))
  @ List.init (res + ns 5_000) ~f:(fun _ -> 0)
;;

let monitor w =
  let t = H.create () in
  let spec =
    Protocols.ws2812_monitor ~pin ~t0h ~t1h ~tol ~sample:(ns 600) ~pmin:(ns 650) ~pmax:(ns 1850) ~reset_min:res
  in
  H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.start t ~role:Layout.Role.check ();
  let w = ref w in
  let t0 = t.cycle in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       match !w with
       | x :: rest ->
         w := rest;
         0xFE lor x
       | [] -> 0xFE);
  H.cycles t (List.length !w + 100);
  printf "RX [%s]\n" (hex (H.drain_rx t));
  List.iter (H.drain_vlog t) ~f:(fun v ->
    printf "  %s at bus cycle %d in %s\n" (H.kind_name v.kind) (v.ts - t0) (List.nth_exn spec.locs v.loc).name);
  printf "  engine drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
;;

let%expect_test "WS2812 monitor (Check): a good frame, a 0.6 us high, a 1 us high, a short period" =
  let bytes = [ 0xFF; 0x00; 0x80; 0x5A ] in
  monitor (wave bytes);
  (* bit 17 (byte 2, bit 1: a 0) high for 600 ns: between the two widths *)
  monitor (wave ~high:(fun k b -> if k = 17 then ns 600 else if b = 1 then t1h else t0h) bytes);
  (* bit 3 (a 1) high for 1000 ns *)
  monitor (wave ~high:(fun k b -> if k = 3 then ns 1000 else if b = 1 then t1h else t0h) bytes);
  (* bit 9's low cut to 100 ns: bit 10 rises 0.5 us after bit 9 *)
  monitor (wave ~low:(fun k b -> if k = 9 then ns 100 else if b = 1 then t1l else t0l) bytes);
  let start k = ns 5_000 + (k * period) in
  printf
    "predicted (+2 synchroniser): bit 17's fall %d, TIMEOUT on bit 3 %d (the first cycle past the T1H window), bit 10's rise %d\n"
    (start 17 + ns 600 + 2)
    (start 3 + t1h + tol + 3)
    (start 9 + t0h + ns 100 + 2);
  [%expect {|
    RX [ff 00 80 5a]
      engine drove the pins: false
    RX [ff 00 01]
      UNEXPECTED at bus cycle 1076 in hi
      engine drove the pins: false
    RX [f0 08 05]
      TIMEOUT at bus cycle 391 in hi1
      engine drove the pins: false
    RX [ff 04 02]
      UNEXPECTED at bus cycle 672 in lo
      engine drove the pins: false
    predicted (+2 synchroniser): bit 17's fall 1076, TIMEOUT on bit 3 391 (the first cycle past the T1H window), bit 10's rise 672
    |}]
;;

let%expect_test "WS2812 spec sizes and compiler warnings" =
  List.iter
    [ Protocols.ws2812_tx ~pin ~t0h ~t1h ~period ~reset_len:res
    ; Protocols.ws2812_monitor ~pin ~t0h ~t1h ~tol ~sample:(ns 600) ~pmin:(ns 650) ~pmax:(ns 1850) ~reset_min:res
    ]
    ~f:(fun (s : Spec.t) ->
      printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    ws2812_tx: 10 locations, warnings []
    ws2812_monitor: 4 locations, warnings []
    |}]
;;
