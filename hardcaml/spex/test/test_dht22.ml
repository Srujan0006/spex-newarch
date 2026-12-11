(* DHT22 / AM2302 temperature and humidity sensor (WO-4.2 batch 2, 2026-12-07).
   The oracle is a sensor model written from the AM2302 datasheet as remembered, not from the
   specs: one open-drain data line with a pull-up; the host pulls it low for at least 1 ms and
   releases it; the sensor pulls it low 20 to 40 us later for 80 us, releases it for 80 us,
   then sends 40 bits MSB first: each 50 us low, then high for 26 to 28 us (0) or 70 us (1);
   after the last bit it holds the line low 50 us and releases it; the data are humidity x10
   (16 bits), temperature x10 (16 bits, the MSB the sign) and a checksum, the low 8 bits of
   the sum of the 4 bytes [Memory: Aosong AM2302 datasheet; not re-read]. Time: cycles at
   40 MHz, 40 per microsecond.
   Measured (2026-12-07): the host's 1.1 ms start is answered by the sensor model; it reads RH
   65.2 % / T 23.5 C, RH 100.0 % / T -10.1 C (the sign bit) and a reading whose checksum the
   host finds bad (the engine cannot add bytes), one IRQ each; with a silent sensor it logs a
   TIMEOUT in "rel". The monitor reads two exchanges and logs a 600 us start (UNEXPECTED in
   "st"), a 40 us bit high (UNEXPECTED in "bh0": neither a 0 nor a 1), a 100 us response low
   (TIMEOUT in "rl"), a 25 us bit low (UNEXPECTED in "bl0"), each time reading the next one.
   Found on the way: after a violation each bit's low was taken for a too-short start (a start
   now needs the line high 100 us first, longer than any high in a reading).
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: host: the start a third as long; the line never released. Bits (shared): sampled at
   15 us; LSB first; 4 bytes; the low not timed (survived at first: no test had a short bit
   low; the 25 us case is new); the 0 window to 47 us; no IRQ. Monitor: the start minimum not
   checked; no quiet before a start. *)

open! Base
open! Stdio
open Spex
module H = Harness

let d = 0
let u = 40
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let bt v k = (v lsr k) land 1

let reading ?(bad_sum = false) ~rh ~temp () =
  let t16 = if temp < 0 then 0x8000 lor -temp else temp in
  let b = [ rh lsr 8; rh land 0xFF; t16 lsr 8; t16 land 0xFF ] in
  b @ [ (List.fold b ~init:0 ~f:( + ) land 0xFF) lxor if bad_sum then 1 else 0 ]
;;

(* the sensor's low intervals after the host's release, in cycles: [hi1] the high of a 1;
   [lo_resp] the response low; [bit_lo] each bit's low *)
let sensor_lows ?(hi1 = 70) ?(lo_resp = 80) ?(bit_lo = 50) bytes =
  let t = ref (30 * u) and out = ref [] in
  let low n = out := (!t, !t + n) :: !out; t := !t + n in
  let high n = t := !t + n in
  low (lo_resp * u); high (80 * u);
  List.iter bytes ~f:(fun x -> for k = 7 downto 0 do low (bit_lo * u); high ((if bt x k = 1 then hi1 else 27) * u) done);
  low (50 * u);
  List.rev !out
;;

(* the line as seen by the sensor model: it answers a start low of at least 1 ms *)
type sensor = { mutable now : int; mutable low_since : int; mutable lows : (int * int) list; mutable rel : int; mutable starts : string list; answers : int list list ref }

let sensor answers = { now = 0; low_since = -1; lows = []; rel = -1; starts = []; answers = ref answers }

let step s host_lv =
  let me = List.exists s.lows ~f:(fun (a, b) -> s.now - s.rel >= a && s.now - s.rel < b) in
  let line = if me then 0 else host_lv in
  (if not me then
     if host_lv = 0 && s.low_since < 0 then s.low_since <- s.now
     else if host_lv = 1 && s.low_since >= 0 then (
       let len = s.now - s.low_since in
       s.low_since <- -1;
       if len >= 1000 * u then (
         s.starts <- s.starts @ [ Printf.sprintf "start %d us" (len / u) ];
         match !(s.answers) with
         | a :: rest -> s.answers := rest; s.lows <- sensor_lows a; s.rel <- s.now
         | [] -> ())
       else if s.rel < 0 || s.now - s.rel > 6000 * u then s.starts <- s.starts @ [ Printf.sprintf "start too short (%d us): no answer" (len / u) ]));
  s.now <- s.now + 1;
  line
;;

let parse bytes =
  match bytes with
  | [ a; b; c; e; sum ] ->
    let rh = (a lsl 8) lor b and t = (c lsl 8) lor e in
    let t = if t land 0x8000 <> 0 then -(t land 0x7FFF) else t in
    Printf.sprintf "RH %d.%d %%, T %s%d.%d C%s" (rh / 10) (rh % 10) (if t < 0 then "-" else "") (abs t / 10) (abs t % 10) (if (a + b + c + e) land 0xFF = sum then "" else " (bad checksum)")
  | l -> Printf.sprintf "[%s]" (hex l)
;;

(* the host or monitor run: every IRQ drains a reading *)
let collect (t : H.t) (spec : Spec.t) ~cycles =
  let got = ref [] and log = ref [] in
  let t0 = t.cycle in
  while t.cycle - t0 < cycles do
    if not (H.getb t.o.status.irq) then H.cycle t
    else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
    else (got := !got @ [ H.drain_rx t ]; H.pulse t t.i.host.irq_ack 1)
  done;
  List.iter !got ~f:(fun r -> printf "reading: %s\n" (parse r));
  let rest = H.drain_rx t in
  if not (List.is_empty rest) then printf "  left in the FIFO: %s\n" (hex rest);
  List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name)
;;

(* ---- Drive ---- *)

let host_run v2 =
  let t = H.create () in
  let spec = (if v2 then Protocols.dht22_host_v2 else Protocols.dht22_host) ~d ~u ~tstart:(1100 * u) in
  if v2 then H.load_v2 t spec Protocols.dht22_v2_host else H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.set t.i.host.rx_wm 31;
  let s = sensor [ reading ~rh:652 ~temp:235 (); reading ~rh:1000 ~temp:(-101) (); reading ~bad_sum:true ~rh:0 ~temp:0 () ] in
  t.device <- (fun ~out ~oe -> step s (H.pullups ~out ~oe land 1));
  H.start t ();
  H.cycles t 50;
  for _ = 1 to 4 do
    H.set t.i.host.tx_data 0;
    H.pulse t t.i.host.tx_push 1;
    collect t spec ~cycles:(8000 * u)
  done;
  List.iter s.starts ~f:(printf "sensor saw: %s\n")
;;

let%expect_test "DHT22 host (Drive): three readings, the last with a bad checksum, then a silent sensor" =
  host_run false;
  [%expect {|
    reading: RH 65.2 %, T 23.5 C
    reading: RH 100.0 %, T -10.1 C
    reading: RH 0.0 %, T 0.0 C (bad checksum)
      TIMEOUT in rel
    sensor saw: start 1100 us
    sensor saw: start 1100 us
    sensor saw: start 1100 us
    sensor saw: start 1100 us
    |}]
;;

(* v2 (R5, R7; 2026-12-11): the checksum on chip; the bad reading must not reach the host.
   Planted bugs: mutation/mutate.py "rework: dht22 ..." *)
let%expect_test "DHT22 host v2 (checksum on chip, commit): the same four requests" =
  host_run true;
  [%expect {|
    reading: RH 65.2 %, T 23.5 C
    reading: RH 100.0 %, T -10.1 C
      TIMEOUT in sum_bad
      TIMEOUT in rel
    sensor saw: start 1100 us
    sensor saw: start 1100 us
    sensor saw: start 1100 us
    sensor saw: start 1100 us
    |}]
;;


(* ---- Check ---- *)

(* a whole exchange as line levels: the host's start low, its release, the sensor's lows *)
let exchange ?(start = 1100) ?hi1 ?lo_resp ?bit_lo bytes =
  let lows = sensor_lows ?hi1 ?lo_resp ?bit_lo bytes in
  let len = snd (List.last_exn lows) + (100 * u) in
  List.init (200 * u) ~f:(fun _ -> 1) @ List.init (start * u) ~f:(fun _ -> 0) @ List.init len ~f:(fun i -> if List.exists lows ~f:(fun (a, b) -> i >= a && i < b) then 0 else 1)
;;

let check_run ?(v2 = false) wv =
  let t = H.create () in
  let spec = (if v2 then Protocols.dht22_monitor_v2 else Protocols.dht22_monitor) ~d ~u in
  if v2 then H.load_v2 t spec (Protocols.dht22_v2_host) else H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.set t.i.host.rx_wm 31;
  let w = ref wv in
  t.device <- (fun ~out:_ ~oe:_ -> match !w with x :: rest -> w := rest; x | [] -> 1);
  H.start t ~role:Layout.Role.check ();
  collect t spec ~cycles:(List.length wv + 50);
  printf "  monitor drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
;;

let%expect_test "DHT22 monitor (Check): readings, then a short start, a 40 us bit high, a long response low, a 25 us bit low" =
  let run = check_run ~v2:false in
  let r1 = reading ~rh:652 ~temp:235 () and r2 = reading ~rh:1000 ~temp:(-101) () in
  run (exchange r1 @ exchange r2);
  run (exchange ~start:600 r1 @ exchange r2);
  run (exchange ~hi1:40 r1 @ exchange r2);
  run (exchange ~lo_resp:100 r1 @ exchange r2);
  run (exchange ~bit_lo:25 r1 @ exchange r2);
  [%expect {|
    reading: RH 65.2 %, T 23.5 C
    reading: RH 100.0 %, T -10.1 C
      monitor drove the pins: false
    reading: RH 100.0 %, T -10.1 C
      UNEXPECTED in st
      monitor drove the pins: false
    reading: RH 100.0 %, T -10.1 C
      UNEXPECTED in bh0
      monitor drove the pins: false
    reading: RH 100.0 %, T -10.1 C
      TIMEOUT in rl
      monitor drove the pins: false
    reading: RH 100.0 %, T -10.1 C
      UNEXPECTED in bl0
      monitor drove the pins: false
    |}]
;;

let%expect_test "DHT22 monitor v2 (Check): the same lines, then a bad checksum" =
  let run = check_run ~v2:true in
  let r1 = reading ~rh:652 ~temp:235 () and r2 = reading ~rh:1000 ~temp:(-101) () in
  run (exchange r1 @ exchange r2);
  run (exchange ~start:600 r1 @ exchange r2);
  run (exchange ~hi1:40 r1 @ exchange r2);
  run (exchange ~lo_resp:100 r1 @ exchange r2);
  run (exchange ~bit_lo:25 r1 @ exchange r2);
  run (exchange r1 @ exchange (reading ~bad_sum:true ~rh:652 ~temp:235 ()) @ exchange r2);
  [%expect {|
    reading: RH 65.2 %, T 23.5 C
    reading: RH 100.0 %, T -10.1 C
      monitor drove the pins: false
    reading: RH 100.0 %, T -10.1 C
      UNEXPECTED in st
      monitor drove the pins: false
    reading: RH 100.0 %, T -10.1 C
      UNEXPECTED in bh0
      monitor drove the pins: false
    reading: RH 100.0 %, T -10.1 C
      TIMEOUT in rl
      monitor drove the pins: false
    reading: RH 100.0 %, T -10.1 C
      UNEXPECTED in bl0
      monitor drove the pins: false
    reading: RH 65.2 %, T 23.5 C
    reading: RH 100.0 %, T -10.1 C
      TIMEOUT in sum_bad
      monitor drove the pins: false
    |}]
;;

let%expect_test "DHT22 spec sizes" =
  List.iter [ Protocols.dht22_host ~d ~u ~tstart:(1100 * u); Protocols.dht22_monitor ~d ~u; Protocols.dht22_host_v2 ~d ~u ~tstart:(1100 * u); Protocols.dht22_monitor_v2 ~d ~u ] ~f:(fun (s : Spec.t) ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    dht22_host: 27 locations, warnings []
    dht22_monitor: 28 locations, warnings []
    dht22_host_v2: 29 locations, warnings []
    dht22_monitor_v2: 30 locations, warnings []
    |}]
;;
