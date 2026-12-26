open! Base
open! Stdio
open Spex
module H = Harness

let cs, sck, mosi, miso = 0, 1, 2, 3
let bitv v p = (v lsr p) land 1

(* A software SPI controller. [hp] = cycles from a leading SCK edge to the trailing
   edge, [hp_b] (default [hp]) from a trailing edge to the next leading one, so an
   uneven duty cycle is [hp_b <> hp]. SCK runs without gaps between bytes, CS falls
   [lead] cycles before the first edge and rises [lead] cycles after the last. Returns
   the bytes it read on MISO. *)
let spi_controller ?hp_b ~cpol ~cpha ~hp ~lead bytes =
  let hp_b = Option.value hp_b ~default:hp in
  let per = hp + hp_b in
  let n = 8 * List.length bytes in
  let bytes = Array.of_list bytes in
  let t0 = 20 in
  let first = t0 + lead in
  let last = first + ((n - 1) * per) + hp in
  let t_end = last + lead in
  let now = ref 0 in
  let got = Array.create ~len:(Array.length bytes) 0 in
  let tx_bit k = if k < 0 || k >= n then 0 else bitv bytes.(k / 8) (7 - (k % 8)) in
  let device ~out ~oe =
    let t = !now in
    Int.incr now;
    let c = if t >= t0 && t < t_end then 0 else 1 in
    (* number of SCK edges that have happened by time t *)
    let edges =
      if t < first then 0
      else (
        let d = t - first in
        min (2 * n) ((2 * (d / per)) + if d % per >= hp then 2 else 1))
    in
    let k = if cpol = 0 then edges % 2 else 1 - (edges % 2) in
    let bit_index =
      if cpha = 0 then edges / 2 (* changes on trailing edges *) else (edges - 1) / 2
    in
    let m = tx_bit (max bit_index 0) in
    (* sample MISO on the sampling edge *)
    if t >= first && t <= last && ((t - first) % per = 0 || (t - first) % per = hp)
    then (
      let j = edges - 1 in
      let sampling = if cpha = 0 then j % 2 = 0 else j % 2 = 1 in
      if sampling
      then (
        let b = j / 2 in
        let v = H.pin_level ~out ~oe miso in
        got.(b / 8) <- (got.(b / 8) lsl 1) lor v));
    let lines = H.pullups ~out ~oe land lnot 0b0111 in
    lines lor c lor (k lsl sck) lor (m lsl mosi)
  in
  device, t_end, fun () -> Array.to_list got |> List.map ~f:(fun v -> v land 0xFF)
;;

let pr l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

let run ?setup ?hp_b ~mode ~hp () =
  let cpol = mode / 2
  and cpha = mode % 2 in
  let t = H.create () in
  let spec = Protocols.spi_target ?setup ~cpol ~cpha ~cs ~sck ~mosi ~miso () in
  H.load t spec;
  H.push_tx t [ 0xC3; 0x5A; 0x01; 0x80 ];
  H.start t ();
  let sent = [ 0x9F; 0x00; 0xA5; 0x7E ] in
  let device, t_end, got = spi_controller ?hp_b ~cpol ~cpha ~hp ~lead:(2 * hp + 12) sent in
  let base = t.cycle in
  t.device <- device;
  H.run_until t (fun () -> t.cycle - base > t_end + 30);
  let rx = H.drain_rx t in
  let viol = H.drain_vlog t in
  let ok = List.equal ( = ) rx sent && List.equal ( = ) (got ()) [ 0xC3; 0x5A; 0x01; 0x80 ] in
  ok, rx, got (), viol, (List.nth_exn spec.locs 0).name
;;

let%expect_test "SPI target, modes 0 to 3 at 1 MHz SCK (40 MHz engine)" =
  for mode = 0 to 3 do
    let ok, rx, got, viol, _ = run ~mode ~hp:20 () in
    printf "mode %d: target got %s, controller got %s, %d violations, %s\n" mode (pr rx) (pr got)
      (List.length viol) (if ok then "OK" else "FAIL")
  done;
  [%expect {|
    mode 0: target got 9f 00 a5 7e, controller got c3 5a 01 80, 0 violations, OK
    mode 1: target got 9f 00 a5 7e, controller got c3 5a 01 80, 0 violations, OK
    mode 2: target got 9f 00 a5 7e, controller got c3 5a 01 80, 0 violations, OK
    mode 3: target got 9f 00 a5 7e, controller got c3 5a 01 80, 0 violations, OK
    |}]
;;

(* Fastest SCK each mode passes at, and what happens faster: overspeed is a violation
   (UNEXPECTED from the setup check in Protocols.spi_target, or AMBIGUOUS), never silent
   corruption, at every half period from 2 cycles up to the limit.
   Mutants (run by hand, 2026-11-10; each brought back "controller got c3 da 01 80" with
   no violation): the setup window removed (in_time = identity); SCK not watched in
   "xfer". Re-run on the F3 byte boundary (2026-11-14): see PROGRESS.md. *)
let%expect_test "SPI target: top speed per mode" =
  for mode = 0 to 3 do
    let rec find hp = if hp > 40 then None else
        let ok, _, _, viol, _ = run ~mode ~hp () in
        if ok && List.is_empty viol then Some hp else find (hp + 1)
    in
    (* search from fast to slow; the first passing half period is the limit *)
    let h = Option.value (find 2) ~default:0 in
    (* no false alarm at any slower speed, up to 1 MHz *)
    let slower_ok =
      List.for_all (List.range h 21) ~f:(fun hp ->
        let ok, _, _, viol, _ = run ~mode ~hp () in
        ok && List.is_empty viol)
    in
    (* every faster half period fails loudly: a violation, never silently wrong data *)
    let faster_loud =
      List.for_all (List.range 2 h) ~f:(fun hp ->
        let ok, _, _, viol, _ = run ~mode ~hp () in
        (not ok) && not (List.is_empty viol))
    in
    let ok, rx, got, viol, _ = run ~mode ~hp:(h - 1) () in
    printf "mode %d: passes at hp=%d (%.2f MHz) and every hp up to 20: %b; every hp from 2 below it fails with a violation: %b; hp=%d: %s, target got %s, controller got %s, violations: %s\n"
      mode h (40.0 /. Float.of_int (2 * h)) slower_ok faster_loud (h - 1)
      (if ok then "OK" else "FAIL")
      (pr rx) (pr got)
      (String.concat ~sep:"," (List.map viol ~f:(fun v -> H.kind_name v.kind)))
  done;
  [%expect {|
    mode 0: passes at hp=4 (5.00 MHz) and every hp up to 20: true; every hp from 2 below it fails with a violation: true; hp=3: FAIL, target got , controller got ff ff ff ff, violations: UNEXPECTED
    mode 1: passes at hp=5 (4.00 MHz) and every hp up to 20: true; every hp from 2 below it fails with a violation: true; hp=4: FAIL, target got 9f, controller got c3 80 00 00, violations: AMBIGUOUS
    mode 2: passes at hp=4 (5.00 MHz) and every hp up to 20: true; every hp from 2 below it fails with a violation: true; hp=3: FAIL, target got , controller got ff ff ff ff, violations: UNEXPECTED
    mode 3: passes at hp=5 (4.00 MHz) and every hp up to 20: true; every hp from 2 below it fails with a violation: true; hp=4: FAIL, target got 9f, controller got c3 80 00 00, violations: AMBIGUOUS
    |}]
;;

(* Uneven duty cycle (review F5, 2026-11-14): with an even SCK the setup rule is never
   the limit on its own (MISO always has a whole half period), so here only the phase
   from the edge that changes MISO to the sampling edge is shortened, the other phase
   stays at 12 cycles. CPHA 0 changes MISO on trailing edges and samples on leading
   ones (that phase is [hp_b]); CPHA 1 changes on leading edges and samples on trailing
   ones ([hp]). Expected: every phase at or above a threshold passes with no violation,
   every shorter one fails with a violation. Planted bug in the same sweep: the setup
   window removed ([~setup:0]) must give silently wrong data at some phase. *)
let%expect_test "SPI target: uneven SCK duty cycle, setup phase swept" =
  let run_phase ?setup ~mode s =
    if mode % 2 = 0 then run ?setup ~mode ~hp:12 ~hp_b:s () else run ?setup ~mode ~hp:s ~hp_b:12 ()
  in
  for mode = 0 to 3 do
    let res = List.map (List.range 2 13) ~f:(fun s ->
      let ok, _, _, viol, _ = run_phase ~mode s in
      s, ok && List.is_empty viol, (not ok) && not (List.is_empty viol)) in
    let thr = List.find_map res ~f:(fun (s, pass, _) -> if pass then Some s else None) in
    let thr = Option.value thr ~default:0 in
    let above = List.for_all res ~f:(fun (s, pass, _) -> s < thr || pass) in
    let below = List.for_all res ~f:(fun (s, _, loud) -> s >= thr || loud) in
    let silent =
      List.filter_map (List.range 2 13) ~f:(fun s ->
        let ok, _, _, viol, _ = run_phase ~setup:0 ~mode s in
        if (not ok) && List.is_empty viol then Some s else None)
    in
    printf "mode %d: setup phase >= %d cycles passes: %b; every shorter phase fails with a violation: %b; with setup 0 (planted bug) silently wrong at phase %s\n"
      mode thr above below
      (String.concat ~sep:"," (List.map silent ~f:Int.to_string))
  done;
  [%expect {|
    mode 0: setup phase >= 4 cycles passes: true; every shorter phase fails with a violation: true; with setup 0 (planted bug) silently wrong at phase 2
    mode 1: setup phase >= 4 cycles passes: true; every shorter phase fails with a violation: true; with setup 0 (planted bug) silently wrong at phase 2
    mode 2: setup phase >= 4 cycles passes: true; every shorter phase fails with a violation: true; with setup 0 (planted bug) silently wrong at phase 2
    mode 3: setup phase >= 4 cycles passes: true; every shorter phase fails with a violation: true; with setup 0 (planted bug) silently wrong at phase 2
    |}]
;;

(* The RTL's SPI target with a controller on an unrelated clock (BUGS N52): each change of CS, SCK and MOSI is seen on time or one
   cycle late. The tests above have every edge in step with the chip's clock, and pass one half period faster in modes 0 and 2.
   Planted: without the setup check ([~setup:0]) half periods of 4 cycles come out right in these runs, so it is that check which
   refuses them. *)
let%expect_test "SPI target on the RTL, controller clock unrelated" =
  let one ?setup ~mode ~hp seed =
    let cpol = mode / 2 and cpha = mode % 2 in
    let t = H.create () in
    H.load t (Protocols.spi_target ?setup ~cpol ~cpha ~cs:0 ~sck:1 ~mosi:2 ~miso:3 ());
    let reply = [ 0xC3; 0x5A; 0x01; 0x80 ] and sent = [ 0x9F; 0x00; 0xA5; 0x7E ] in
    H.push_tx t reply;
    H.start t ();
    let dev, t_end, got = spi_controller ~cpol ~cpha ~hp ~lead:((2 * hp) + 12) sent in
    let rnd = Random.State.make [| seed |] in
    let before = ref 0xFF and base = t.cycle in
    t.device
    <- (fun ~out ~oe ->
         let now = dev ~out ~oe in
         let late = (now lxor !before) land 7 land Random.State.int rnd 8 in
         before := now;
         now lxor late);
    H.run_until t (fun () -> t.cycle - base > t_end + 30);
    let rx = H.drain_rx t in
    let quiet = List.is_empty (H.drain_vlog t) in
    match quiet, List.equal ( = ) rx sent && List.equal ( = ) (got ()) reply with
    | true, true -> `Ok
    | false, _ -> `Violation
    | true, false -> `Silent
  in
  let line name ?setup mode hp =
    let r = List.init 6 ~f:(one ?setup ~mode ~hp) in
    let n v = List.count r ~f:(Poly.equal v) in
    printf "%smode %d hp %d: %d right, %d with a violation, %d wrong and silent\n" name mode hp (n `Ok) (n `Violation) (n `Silent)
  in
  for mode = 0 to 3 do
    line "" mode 4;
    line "" mode 5
  done;
  line "no setup check, " ~setup:0 0 4;
  [%expect {|
    mode 0 hp 4: 0 right, 6 with a violation, 0 wrong and silent
    mode 0 hp 5: 6 right, 0 with a violation, 0 wrong and silent
    mode 1 hp 4: 0 right, 6 with a violation, 0 wrong and silent
    mode 1 hp 5: 6 right, 0 with a violation, 0 wrong and silent
    mode 2 hp 4: 0 right, 6 with a violation, 0 wrong and silent
    mode 2 hp 5: 6 right, 0 with a violation, 0 wrong and silent
    mode 3 hp 4: 0 right, 6 with a violation, 0 wrong and silent
    mode 3 hp 5: 6 right, 0 with a violation, 0 wrong and silent
    no setup check, mode 0 hp 4: 6 right, 0 with a violation, 0 wrong and silent
    |}]
;;
