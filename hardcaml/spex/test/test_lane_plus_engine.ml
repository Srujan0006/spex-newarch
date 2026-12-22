(* Lane plus engine (Protocols.with_uart_rx): the engine sends servo PPM frames on pin 0 while bit
   lane 0 receives an unrelated UART on pin 1. One automaton runs, not two: the lane does the UART
   bit timing and each location of the PPM spec has one extra edge that arms the lane again.

   Neither side may disturb the other:
   - the PPM line is compared cycle by cycle with and without UART traffic, and with plain ppm_tx;
   - every UART byte must arrive, in order, from a line driver written in this file.
   In lockstep with the model (harness).
   Mutants (mutation/mutate.py): the lane edge before the spec's own edges; the lane armed with
   the line low; the start bit not skipped. *)
open! Base
open! Stdio
open Spex
module H = Harness

let ppm_pin = 0
let uart_pin = 1

type line =
  { mutable start : int (* cycle of the first start bit *)
  ; n : int
  ; gap : int (* idle cycles after each stop bit *)
  ; bytes : int array
  ; bad_stop : int (* index of a byte sent with a low stop bit, or -1 *)
  }

(* 8N1, LSB first *)
let level l c =
  let period = (10 * l.n) + l.gap in
  let t = c - l.start in
  if t < 0 || t / period >= Array.length l.bytes
  then 1
  else (
    let k = t / period in
    match t % period / l.n with
    | 0 -> 0
    | b when b <= 8 -> (l.bytes.(k) lsr (b - 1)) land 1
    | 9 when k = l.bad_stop -> 0
    | _ -> 1)
;;

(** Run [spec] for [cycles] with PPM channel bytes [chans]; the PPM line from its start and the bytes
    received. The RX FIFO is read as the host would, as soon as it holds a byte. *)
let run ?line ~chans ~cycles spec =
  let t = H.create () in
  H.load ~rx_lanes:[ 0 ] t spec;
  Option.iter line ~f:(fun l -> Test_can.set_lane t 0 (Protocols.uart_rx_lane_cfg ~pin:uart_pin ~n:l.n));
  H.push_frame t chans;
  let base = t.cycle in
  let ppm = Array.create ~len:cycles 1 in
  t.device
  <- (fun ~out ~oe ->
       let c = t.cycle - base in
       let p = H.pin_level ~out ~oe ppm_pin in
       if c < cycles then ppm.(c) <- p;
       let u = match line with Some l -> level l c | None -> 1 in
       0xFC lor p lor (u lsl uart_pin));
  H.start t ();
  let rx = ref [] in
  while t.cycle - base < cycles do
    if H.getb t.o.status.rx_empty
    then H.cycle t
    else (
      rx := H.get t.o.status.rx_data :: !rx;
      H.pulse t t.i.host.rx_pop 1)
  done;
  if not (List.is_empty (H.drain_vlog t)) then print_endline "VIOLATION LOGGED";
  if H.getb t.o.status.rx_overflow then print_endline "RX OVERFLOW";
  ppm, List.rev !rx
;;

let falls a =
  List.filter (List.range 1 (Array.length a)) ~f:(fun i -> a.(i) = 0 && a.(i - 1) = 1)
;;

let edges a = List.filter (List.range 1 (Array.length a)) ~f:(fun i -> a.(i) <> a.(i - 1))
let same a b = Array.equal Int.equal a b
let bytes n = Array.init n ~f:(fun k -> ((k * 73) + 0x35) land 0xFF)

let quiet n = { start = Int.max_value / 2; n; gap = 0; bytes = [||]; bad_stop = -1 }

let%expect_test "servo PPM on the engine, 115,200 baud UART on the lane, at 40 MHz" =
  let u = 40 and n = 347 in
  let q = 1000 * u / 255 in
  let plain = Protocols.ppm_tx ~pin:ppm_pin ~u ~q ~sync_us:500 () in
  let both = Protocols.with_uart_rx ~pin:uart_pin plain in
  let chans = [ 0; 255 ] and cycles = 175_000 in
  let sent = bytes 48 in
  let busy, rx = run both ~chans ~cycles ~line:{ start = 1_000; n; gap = 0; bytes = sent; bad_stop = -1 } in
  let idle, none = run both ~chans ~cycles ~line:(quiet n) in
  let alone, _ = run plain ~chans ~cycles in
  let us = Float.of_int u in
  let f = falls busy in
  printf
    "channels: %s us\n"
    (String.concat
       ~sep:" "
       (List.map2_exn (List.drop_last_exn f) (List.tl_exn f) ~f:(fun a b -> Printf.sprintf "%.3f" (Float.of_int (b - a) /. us))));
  printf "UART: %d bytes sent back to back, %d received, all right %b\n" (Array.length sent) (List.length rx)
    (List.equal Int.equal rx (Array.to_list sent));
  printf "UART traffic: from cycle 1000 to %d, PPM from %d to %d\n" (1_000 + (Array.length sent * 10 * n)) (List.hd_exn f) (List.last_exn (edges busy));
  printf "PPM line with and without UART traffic, every cycle equal: %b (%d bytes without)\n" (same busy idle) (List.length none);
  let shift = List.hd_exn (edges busy) - List.hd_exn (edges alone) in
  (* the extra first location starts the sync interval differently; after it nothing differs *)
  printf "against ppm_tx alone: every edge shifted by the same %d cycles: %b\n" shift
    (List.equal Int.equal (edges busy) (List.map (edges alone) ~f:(( + ) shift)));
  [%expect {|
    channels: 1000.000 1994.500 us
    UART: 48 bytes sent back to back, 48 received, all right true
    UART traffic: from cycle 1000 to 167560, PPM from 19946 to 151726
    PPM line with and without UART traffic, every cycle equal: true (0 bytes without)
    against ppm_tx alone: every edge shifted by the same -40 cycles: true
    |}]
;;

(* The lane finishes a byte at every possible moment around the PPM edges: one byte, its start
   moved by one cycle per run, over the fall into the first low and the end of that low. *)
let%expect_test "a byte that ends at any cycle around an edge of the PPM line" =
  let u = 1 and n = 140 in
  let spec = Protocols.with_uart_rx ~pin:uart_pin (Protocols.ppm_tx ~pin:ppm_pin ~u ~q:3 ~sync_us:1600 ()) in
  let go start =
    run spec ~chans:[ 0 ] ~cycles:3_600 ~line:{ start; n; gap = 0; bytes = [| 0xA6; 0x59 |]; bad_stop = -1 }
  in
  let idle, _ = run spec ~chans:[ 0 ] ~cycles:3_600 ~line:(quiet n) in
  let runs = ref 0 and moved = ref 0 and lost = ref 0 in
  List.iter (List.take (edges idle) 2) ~f:(fun at ->
    for d = -14 to 14 do
      let ppm, rx = go (at - ((9 * n) + (n / 2)) + d) in
      Int.incr runs;
      if not (same ppm idle) then Int.incr moved;
      if not (List.equal Int.equal rx [ 0xA6; 0x59 ]) then Int.incr lost
    done);
  printf "%d runs: PPM line changed in %d, UART bytes wrong in %d\n" !runs !moved !lost;
  [%expect {| 58 runs: PPM line changed in 0, UART bytes wrong in 0 |}]
;;

(* Channel byte 0 is the worst case for the lane edge: eight locations left as soon as they are
   entered. The byte's stop bit is placed over them, at 29 phases per rate. *)
let%expect_test "the fastest UART: half a stop bit against the longest busy stretch" =
  let spec = Protocols.with_uart_rx ~pin:uart_pin (Protocols.ppm_tx ~pin:ppm_pin ~u:1 ~q:3 ~sync_us:1600 ()) in
  let idle, _ = run spec ~chans:[ 0; 0 ] ~cycles:4_800 ~line:(quiet 100) in
  let second = List.nth_exn (falls idle) 1 in
  List.iter [ 110; 130; 150 ] ~f:(fun n ->
    let lost = ref 0 and moved = ref 0 in
    for d = 0 to 28 do
      let start = second - 70 + (3 * d) - ((9 * n) + (n / 2)) in
      let ppm, rx =
        run spec ~chans:[ 0; 0 ] ~cycles:4_800 ~line:{ start; n; gap = 0; bytes = [| 0xA6; 0x59 |]; bad_stop = -1 }
      in
      if not (same ppm idle) then Int.incr moved;
      if not (List.equal Int.equal rx [ 0xA6; 0x59 ]) then Int.incr lost
    done;
    printf "%d cycles per bit (%d baud at 40 MHz): bytes wrong in %d of 29 phases, PPM changed in %d\n" n (40_000_000 / n) !lost !moved);
  [%expect {|
    110 cycles per bit (363636 baud at 40 MHz): bytes wrong in 3 of 29 phases, PPM changed in 0
    130 cycles per bit (307692 baud at 40 MHz): bytes wrong in 0 of 29 phases, PPM changed in 0
    150 cycles per bit (266666 baud at 40 MHz): bytes wrong in 0 of 29 phases, PPM changed in 0
    |}]
;;

let%expect_test "a low stop bit: that byte is delivered, the ones after it are right" =
  let n = 200 in
  let spec = Protocols.with_uart_rx ~pin:uart_pin (Protocols.ppm_tx ~pin:ppm_pin ~u:1 ~q:3 ~sync_us:2600 ()) in
  let _, rx =
    run spec ~chans:[ 0 ] ~cycles:12_000 ~line:{ start = 500; n; gap = 300; bytes = [| 0x11; 0x22; 0x33; 0x44 |]; bad_stop = 1 }
  in
  printf "sent 11 22 33 44, stop bit of 22 low; received %s\n" (String.concat ~sep:" " (List.map rx ~f:(Printf.sprintf "%02x")));
  [%expect {| sent 11 22 33 44, stop bit of 22 low; received 11 22 33 44 |}]
;;
