(* Capture a protocol, write its spec, check and play a device with it (src/learn.ml, 2026-12-18).
   Everything runs on the chip simulation through its SPI pins (Spi_host): the log is read at the
   speed a host gets, not from inside. The bus is a made-up three-wire shift register (select 0,
   clock 1, data 2; 4 bits, MSB first, data set up while the clock is low, taken on its rise) that no spec in
   this repository knows. The software device and the receiver below are the oracle: they do
   not share code with Learn. Each chip runs its own software device.
   Planted bugs: mutation/mutate.py "learn: ...". *)

open! Base
open! Stdio
open Spex
open Layout
module S = Spi_host

let cs, clk, dat = 1, 2, 4
let idle_pins = 0xFF land lnot (clk lor dat)

type fault =
  | None_
  | Short_clock (** one clock high time 40 % short *)
  | Data_while_high
  | Select_lost (** select goes up in the middle of a bit *)
  | Clock_stops
  | Three_bits

(** The sender: a list of (cycle, pins), each time within +-[jit] % of nominal. *)
let sender ?(fault = None_) ?(jit = 4) ?(fast = 1) ~seed bytes =
  let rs = Random.State.make [| seed |] in
  let t = ref 3000 in
  let pins = ref idle_pins in
  let out = ref [] in
  let wait n = t := !t + (n / fast * (100 - jit + Random.State.int rs ((2 * jit) + 1)) / 100) in
  let set m v =
    let p = if v then !pins lor m else !pins land lnot m in
    if p <> !pins then (pins := p; out := (!t, p) :: !out)
  in
  let stop = ref false in
  List.iteri bytes ~f:(fun f b ->
    let bad k = f = 1 && k = 2 in
    if not !stop
    then (
      set cs false;
      for k = 3 downto if Poly.equal fault Three_bits && f = 1 then 1 else 0 do
        if not !stop
        then (
          wait 800;
          set dat ((b lsr k) land 1 = 1);
          wait 900;
          if bad k && Poly.equal fault Clock_stops
          then stop := true
          else (
            set clk true;
            if bad k && Poly.equal fault Data_while_high
            then (wait 500; set dat ((b lsr k) land 1 = 0); wait 1100)
            else if bad k && Poly.equal fault Select_lost
            then (wait 800; set cs true; wait 800; set cs false)
            else wait (if bad k && Poly.equal fault Short_clock then 960 else 1600);
            set clk false))
      done;
      if not !stop
      then (
        wait 1200;
        set dat false;
        wait 1000;
        set cs true;
        wait 8_000)));
  List.rev !out
;;

let play_on (t : S.t) wave =
  let rest = ref wave in
  let level = ref idle_pins in
  let t0 = t.cycle in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       (match !rest with
        | (at, p) :: r when t.S.cycle - t0 >= at ->
          level := p;
          rest := r
        | _ -> ());
       !level)
;;

let le = List.foldi ~init:0 ~f:(fun k a b -> a lor (b lsl (8 * k)))

(** The host's loop: read the log until [cycles] have passed. *)
let drain (t : S.t) cycles =
  let stop = t.cycle + cycles in
  let log = ref [] in
  while t.cycle < stop do
    if S.status t land 4 <> 0
    then (
      let w = S.read t ~space:S.Space.vlog ~addr:0 6 in
      log := (le (List.drop w 2), (List.nth_exn w 1 lsr 2) land 0x3F, List.nth_exn w 1 land 3, List.hd_exn w) :: !log)
    else S.ticks t 50
  done;
  List.rev !log
;;

let config2 t v = S.write t ~space:S.Space.csr ~addr:0x2D [ v ]

let capture bytes ~seed =
  let t = S.create () in
  t.device <- (fun ~out:_ ~oe:_ -> idle_pins);
  S.load t (Learn.capture_spec ());
  S.start t ~role:Role.check ();
  S.ticks t 50;
  let wave = sender ~seed bytes in
  play_on t wave;
  let log = drain t (fst (List.last_exn wave) + 8000) in
  let dropped = List.hd_exn (S.read t ~space:S.Space.csr ~addr:0x23 1) in
  wave, List.map log ~f:(fun (at, _, _, pins) -> { Learn.at; pins }), dropped
;;

(** V1: the same capture spec with trace mode on; nothing is read until the run is over. *)
let capture_trace ?fault ~fast bytes ~seed =
  let t = S.create () in
  t.device <- (fun ~out:_ ~oe:_ -> idle_pins);
  S.load t (Learn.capture_spec ());
  config2 t 0x20;
  S.start t ~role:Role.check ();
  S.ticks t 50;
  let wave = sender ?fault ~fast ~seed bytes in
  play_on t wave;
  S.ticks t (fst (List.last_exn wave) + 500);
  S.stop t;
  let csr a = List.hd_exn (S.read t ~space:S.Space.csr ~addr:a 1) in
  let n = if csr 0x3C land 0x80 <> 0 then 256 else csr 0x2F in
  let raw = S.read t ~space:S.Space.coverage ~addr:0 (4 * n) in
  let entries = List.init n ~f:(fun k -> le (List.sub raw ~pos:((4 * k) + 1) ~len:3), List.nth_exn raw (4 * k)) in
  wave, Learn.of_trace entries, csr 0x23, csr 0x24
;;

let bytes seed n =
  let rs = Random.State.make [| seed |] in
  List.init n ~f:(fun _ -> Random.State.int rs 16)
;;

let captured = lazy (capture (bytes 1 8) ~seed:1)
let idle = 6_000

let learned =
  lazy
    (let _, l, _ = Lazy.force captured in
     Or_error.ok_exn (Learn.checker ~idle ~first:idle_pins l))
;;

let%expect_test "capture: every change of an unknown bus, at its cycle" =
  let wave, l, dropped = Lazy.force captured in
  let offs = List.map2_exn l wave ~f:(fun c (at, _) -> c.Learn.at - at) |> List.dedup_and_sort ~compare:Int.compare in
  printf "%d changes sent, %d captured, %d dropped; pins equal %b; capture time minus bus time: %d value(s)\n"
    (List.length wave) (List.length l) dropped
    (List.for_all2_exn l wave ~f:(fun c (_, p) -> c.Learn.pins = p))
    (List.length offs);
  [%expect {| 100 changes sent, 100 captured, 0 dropped; pins equal true; capture time minus bus time: 1 value(s) |}]
;;

let%expect_test "the learned spec" =
  let t = Lazy.force learned in
  List.iter (Learn.describe t) ~f:print_endline;
  [%expect {|
    start: pins 00000000 after 0..any cycles -> s_00000001_00000000
    s_00000001_00000000: pins 00000100 after 702..918 cycles -> s_00000000_00000100; pins 00000010 after 1473..1885 cycles -> s_00000000_00000010
    s_00000000_00000100: pins 00000110 after 774..1032 cycles -> s_00000100_00000110
    s_00000100_00000110: pins 00000100 after 1379..1833 cycles -> s_00000110_00000100
    s_00000110_00000100: pins 00000000 after 688..1336 cycles -> s_00000100_00000000; pins 00000110 after 1494..1895 cycles -> s_00000100_00000110
    s_00000100_00000000: pins 00000010 after 782..1032 cycles -> s_00000000_00000010; pins 00000001 after 870..1070 cycles -> s_00000000_00000001
    s_00000000_00000010: pins 00000000 after 1379..1815 cycles -> s_00000010_00000000
    s_00000010_00000000: pins 00000001 after 1960..2486 cycles -> s_00000000_00000001; pins 00000010 after 1473..1947 cycles -> s_00000000_00000010; pins 00000100 after 688..918 cycles -> s_00000000_00000100
    s_00000000_00000001: pins 00000000 after 6909..any cycles -> s_00000001_00000000
    |}]
;;

let check ?fault ~seed n =
  let t = S.create () in
  t.device <- (fun ~out:_ ~oe:_ -> idle_pins);
  let spec = Lazy.force learned in
  S.load t spec;
  config2 t 0x10;
  S.start t ~role:Role.check ();
  S.ticks t 50;
  let wave = sender ?fault ~seed (bytes (100 + seed) n) in
  play_on t wave;
  let log = drain t (fst (List.last_exn wave) + 8000) in
  let name loc = (List.nth_exn spec.locs loc).name in
  match log with
  | [] -> "no violation"
  | (_, loc, kind, pins) :: _ ->
    Printf.sprintf "%s in %s, pins %s" (List.nth_exn [ "AMBIGUOUS"; "UNEXPECTED"; "TIMEOUT"; "UNEXPECTED+TIMEOUT" ] kind) (name loc)
      (Learn.pattern (pins land 7))
;;

let%expect_test "the learned spec checks a second device: good frames pass, faults do not" =
  List.iter [ 2; 3 ] ~f:(fun seed -> printf "good device, seed %d: %s\n" seed (check ~seed 2));
  List.iter
    [ "one clock high time 40% short", Short_clock
    ; "data changes while the clock is high", Data_while_high
    ; "select lost in a bit", Select_lost
    ; "clock stops", Clock_stops
    ; "a frame of 3 bits (not learnable: no history of the count)", Three_bits
    ]
    ~f:(fun (what, fault) -> printf "%s: %s\n" what (check ~fault ~seed:4 2));
  [%expect {|
    good device, seed 2: no violation
    good device, seed 3: no violation
    one clock high time 40% short: UNEXPECTED in s_00000100_00000110, pins 00000100
    data changes while the clock is high: UNEXPECTED in s_00000100_00000110, pins 00000010
    select lost in a bit: UNEXPECTED in s_00000100_00000110, pins 00000111
    clock stops: TIMEOUT in s_00000000_00000100, pins 00000100
    a frame of 3 bits (not learnable: no history of the count): no violation
    |}]
;;

let%expect_test "trace mode: a bus too fast for the 8-entry log" =
  let fast = 40 in
  let wave, (first, l), log_lost, lost = capture_trace ~fast (bytes 1 6) ~seed:1 in
  let offs = List.map2 l wave ~f:(fun c (at, _) -> c.Learn.at - at) in
  printf "%d changes sent, %d in the trace, %d lost; the 8-entry log lost %d; levels before them %s\n" (List.length wave)
    (List.length l) lost log_lost (Learn.pattern first);
  printf "pins and times exact: %b\n"
    (List.for_all2_exn l wave ~f:(fun c (_, p) -> c.pins = p)
     && match offs with Ok o -> List.length (List.dedup_and_sort o ~compare:Int.compare) = 1 | _ -> false);
  (* a checker learned from the trace, on a second device at the same speed *)
  let spec = Or_error.ok_exn (Learn.checker ~idle:(idle / fast) ~first l) in
  List.iter [ "good device", None_; "one clock high time 40% short", Short_clock; "clock stops", Clock_stops ] ~f:(fun (what, fault) ->
    let t = S.create () in
    t.device <- (fun ~out:_ ~oe:_ -> idle_pins);
    S.load t spec;
    config2 t 0x10;
    S.start t ~role:Role.check ();
    S.ticks t 50;
    let wave = sender ~fault ~fast ~seed:4 (bytes 104 2) in
    play_on t wave;
    let log = drain t (fst (List.last_exn wave) + 500) in
    printf "%s: %d violation(s) in the log\n" what (List.length log));
  [%expect {|
    74 changes sent, 74 in the trace, 0 lost; the 8-entry log lost 66; levels before them 11111001
    pins and times exact: true
    good device: 0 violation(s) in the log
    one clock high time 40% short: 1 violation(s) in the log
    clock stops: 1 violation(s) in the log
    |}]
;;

(* the receiver of the made-up bus: the byte shifted in between select's fall and rise *)
let receive samples =
  let _, _, _, out =
    List.fold samples ~init:(idle_pins, 0, 0, []) ~f:(fun (last, v, n, out) p ->
      if last land cs <> 0 && p land cs = 0
      then p, 0, 0, out
      else if last land cs = 0 && p land cs <> 0
      then p, 0, 0, (v, n) :: out
      else if p land cs = 0 && last land clk = 0 && p land clk <> 0
      then p, (v lsl 1) lor (if p land dat <> 0 then 1 else 0), n + 1, out
      else p, v, n, out)
  in
  List.rev out
;;

let%expect_test "the chip plays the captured device; the learned spec accepts it" =
  let _, l, _ = Lazy.force captured in
  (* the first two frames *)
  let cut = List.filter l ~f:(fun c -> c.Learn.pins land cs <> 0) in
  let last = (List.nth_exn cut 1).at in
  let l2 = List.filter l ~f:(fun c -> c.Learn.at <= last) in
  let t = S.create () in
  let got = ref [] in
  t.device <- (fun ~out ~oe -> let p = out land oe lor (idle_pins land lnot oe) in got := (t.S.cycle, p) :: !got; p);
  S.load t (Or_error.ok_exn (Learn.player ~drive:7 ~first:idle_pins l2));
  config2 t 0x10;
  S.start t ();
  S.ticks t (last - (List.hd_exn l).at + 35_000);
  let line = List.rev !got in
  let hex = List.map ~f:(fun (v, n) -> Printf.sprintf "%x/%d bits" v n) in
  printf "sent by the captured device: %s\n" (String.concat ~sep:" " (List.map (List.take (bytes 1 8) 2) ~f:(Printf.sprintf "%x")));
  printf "received from the chip:      %s\n" (String.concat ~sep:" " (hex (receive (List.map line ~f:snd))));
  (* timing: the chip's changes against the capture's *)
  let changes =
    List.folding_map line ~init:idle_pins ~f:(fun last (at, p) -> p, if p <> last then Some at else None) |> List.filter_opt
  in
  let gaps l = List.map2_exn (List.drop_last_exn l) (List.tl_exn l) ~f:(fun a b -> b - a) in
  let err = List.map2_exn (gaps changes) (gaps (List.map l2 ~f:(fun c -> c.Learn.at))) ~f:(fun a b -> a - b) in
  printf "%d changes; interval error %d to %d cycles\n" (List.length changes)
    (List.reduce_exn err ~f:min) (List.reduce_exn err ~f:max);
  [%expect {|
    sent by the captured device: 8 b
    received from the chip:      8/4 bits b/4 bits
    26 changes; interval error 0 to 0 cycles
    |}]
;;
