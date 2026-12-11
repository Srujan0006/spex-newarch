(* ARINC 429 words (WO-4.2 batch 2, 2026-12-07).
   The oracle is written from ARINC 429 as remembered, not from the specs: bipolar
   return-to-zero on a twisted pair: HI (+10 V) for a 1 and LO (-10 V) for a 0 during the
   first half of the bit time, NULL (0 V) in the second half; high speed 100 kb/s, low speed
   12.0 to 14.5 kb/s; a word is 32 bits: the label in bits 1 to 8, sent first and MSB first
   (the label's octal digits read from bit 1), SDI bits 9 to 10, data bits 11 to 29, SSM bits
   30 to 31, bit 32 the odd parity over the word, the other bits sent from bit 9 upwards; at
   least 4 bit times of NULL between words [Memory: ARINC Specification 429 Part 1, sections
   2.1-2.3; not re-read]. At a logic-level line driver interface HI is A high (B low), LO is B
   high (A low), NULL both low. Time: cycles at 40 MHz; high speed: a half bit is 200 cycles.
   Measured (2026-12-07): the transmitter's words decode at the oracle with RZ halves of exactly
   200 cycles, odd parity made by the engine (the host's bit 32 is ignored), the label MSB first
   (the host reverses it into byte 0) and a 4-bit gap between words pushed together; also at low
   speed (12.5 kb/s, 1600-cycle halves). The monitor reads three words (one IRQ each, bytes as on
   the line), checks the 32-bit odd parity in the engine (two location families per byte, flag
   6 covering 8 bits) and logs one fault per run, the next word still read: a parity error in
   either family (TIMEOUT in "par_bad", the word still pushed), a half bit of h/2 (UNEXPECTED in
   "hA1o"), both lines high (UNEXPECTED in "z2o"), a 2-bit gap (UNEXPECTED in "gap").
   Found on the way: after a violation the rest of a word was read as a new one (a word from an
   idle line now needs a bit time of NULL first; the test leads with 3 half bits of NULL).
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: transmitter: the first byte MSB first; even parity; no null half for a 1; B not driven
   for a 0; a 3-bit gap; the parity family not toggled; the mark ignored (8 bits from the 4th
   byte); 9 bits per byte. Monitor: the last parity check swapped; a middle family swapped; early
   transitions allowed; the other line not checked at a 1; the gap not checked; no NULL before a
   word; no IRQ; bits taken from B. *)

open! Base
open! Stdio
open Spex
module H = Harness

let a, b = 0, 1
let h = 200
let tol = 8
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let bt v k = (v lsr k) land 1

(* ---- the word, from its fields: the 32 bits in line order (bit 1 first) ---- *)
let bits ?(bad_parity = false) ~label ~sdi ~data ~ssm () =
  let lab = List.init 8 ~f:(fun i -> bt label (7 - i)) in
  let rest = List.init 2 ~f:(bt sdi) @ List.init 19 ~f:(bt data) @ List.init 2 ~f:(bt ssm) in
  let w = lab @ rest in
  let ones = List.count w ~f:(fun x -> x = 1) in
  w @ [ (if ones % 2 = 0 then 1 else 0) lxor if bad_parity then 1 else 0 ]
;;

(* the A / B levels of a word, one per cycle: [high] overrides a bit's first half length *)
let wave ?(high = []) ?(both = -1) bs =
  List.concat_mapi bs ~f:(fun i x ->
    let hl = Option.value (List.Assoc.find high ~equal:Int.equal i) ~default:h in
    let lv = if i = both then 3 else if x = 1 then 1 else 2 in
    List.init hl ~f:(fun _ -> lv) @ List.init ((2 * h) - hl) ~f:(fun _ -> 0))
;;

let null k = List.init k ~f:(fun _ -> 0)

(* decode: a bit starts where A or B rises from NULL; sampled at its first half's centre;
   the second half must be NULL; the next bit one bit time later; a word is 32 bits *)
let decode ?(h = h) levels =
  let v = Array.of_list levels in
  let len = Array.length v in
  let out = ref [] in
  let last_end = ref (-1) in
  let i = ref 1 in
  while !i < len do
    if v.(!i) <> 0 && v.(!i - 1) = 0 && !i + (64 * h) <= len
    then (
      let s = !i in
      let gap = if !last_end < 0 then "" else Printf.sprintf " (gap %d bits)" ((s - !last_end) / (2 * h)) in
      let bad = ref [] in
      let bs =
        List.init 32 ~f:(fun k ->
          let c = s + (2 * k * h) in
          let x = v.(c + (h / 2)) and nl = v.(c + (3 * h / 2)) in
          if nl <> 0 then bad := Printf.sprintf "bit %d not RZ" (k + 1) :: !bad;
          if v.(c) = 0 || v.(c - 1) <> 0 || v.(c + h - 1) <> x || v.(c + h) <> 0 then bad := Printf.sprintf "bit %d timing" (k + 1) :: !bad;
          match x with 1 -> 1 | 2 -> 0 | _ -> bad := Printf.sprintf "bit %d level %d" (k + 1) x :: !bad; 0)
      in
      let f lo n = List.foldi (List.sub bs ~pos:lo ~len:n) ~init:0 ~f:(fun j acc x -> acc lor (x lsl j)) in
      let label = List.fold (List.take bs 8) ~init:0 ~f:(fun acc x -> (acc lsl 1) lor x) in
      let par = if List.count bs ~f:(fun x -> x = 1) % 2 = 1 then "" else " (bad parity)" in
      out := Printf.sprintf "label %03o sdi %d data %05x ssm %d%s%s%s" label (f 8 2) (f 10 19) (f 29 2) par gap (String.concat (List.rev_map !bad ~f:(fun x -> ", " ^ x))) :: !out;
      last_end := s + (64 * h);
      i := s + (64 * h))
    else Int.incr i
  done;
  List.rev !out
;;

(* the host's 4 bytes: line bits 8k+1 .. 8k+8 LSB first; bit 32 left 0 (the engine's) *)
let bytes_of bs = List.init 4 ~f:(fun k -> List.foldi (List.sub bs ~pos:(8 * k) ~len:8) ~init:0 ~f:(fun j acc x -> if k = 3 && j = 7 then acc else acc lor (x lsl j)))

(* ---- Drive ---- *)

let push_word (t : H.t) bs =
  List.iteri (bytes_of bs) ~f:(fun k x ->
    H.set t.i.host.tx_data x;
    H.set t.i.host.tx_mark (if k = 3 then 1 else 0);
    H.pulse t t.i.host.tx_push 1);
  H.set t.i.host.tx_mark 0
;;

let%expect_test "ARINC 429 transmitter (Drive): two words pushed together, then a third" =
  let t = H.create () in
  H.load t (Protocols.a429_tx ~a ~b ~h ~gap:4);
  let levels = ref [] in
  t.device <- (fun ~out ~oe -> let lv = H.pullups ~out ~oe in levels := lv :: !levels; lv);
  H.start t ();
  H.cycles t 50;
  push_word t (bits ~label:0o310 ~sdi:1 ~data:0x5A5A5 ~ssm:3 ());
  push_word t (bits ~label:0o001 ~sdi:0 ~data:0x00001 ~ssm:0 ());
  H.cycles t (2 * 40 * 2 * h);
  push_word t (bits ~label:0o377 ~sdi:3 ~data:0x7FFFF ~ssm:2 ());
  H.cycles t (50 * 2 * h);
  (* before the engine drives the pins they are pulled up: start from the first NULL *)
  let lv = List.rev !levels |> List.map ~f:(fun v -> v land 3) |> List.drop_while ~f:(fun v -> v <> 0) in
  List.iter (decode lv) ~f:print_endline;
  [%expect {|
    label 310 sdi 1 data 5a5a5 ssm 3
    label 001 sdi 0 data 00001 ssm 0 (gap 4 bits)
    label 377 sdi 3 data 7ffff ssm 2 (gap 11 bits)
    |}]
;;

let%expect_test "ARINC 429 transmitter (Drive): low speed (12.5 kb/s), two words" =
  let h = 1600 in
  let t = H.create () in
  H.load t (Protocols.a429_tx ~a ~b ~h ~gap:4);
  let levels = ref [] in
  t.device <- (fun ~out ~oe -> let lv = H.pullups ~out ~oe in levels := lv :: !levels; lv);
  H.start t ();
  H.cycles t 50;
  push_word t (bits ~label:0o203 ~sdi:2 ~data:0x2468A ~ssm:1 ());
  push_word t (bits ~label:0o204 ~sdi:0 ~data:0x13579 ~ssm:3 ());
  H.cycles t (80 * 2 * h);
  let lv = List.rev !levels |> List.map ~f:(fun v -> v land 3) |> List.drop_while ~f:(fun v -> v <> 0) in
  List.iter (decode ~h lv) ~f:print_endline;
  [%expect {|
    label 203 sdi 2 data 2468a ssm 1
    label 204 sdi 0 data 13579 ssm 3 (gap 4 bits)
    |}]
;;

(* ---- Check ---- *)

let check_run ?(v2 = false) wv =
  let t = H.create () in
  let spec = (if v2 then Protocols.a429_monitor_v2 else Protocols.a429_monitor) ~a ~b ~h ~tol in
  if v2 then H.load_v2 t spec (Protocols.commit_host) else H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.set t.i.host.rx_wm 31;
  let w = ref wv in
  t.device <- (fun ~out:_ ~oe:_ -> match !w with d :: rest -> w := rest; d | [] -> 0);
  H.start t ~role:Layout.Role.check ();
  let got = ref [] and log = ref [] and irqs = ref 0 in
  let t0 = t.cycle in
  while t.cycle - t0 < List.length wv + 50 do
    if not (H.getb t.o.status.irq) then H.cycle t
    else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
    else (Int.incr irqs; got := !got @ H.drain_rx t; H.pulse t t.i.host.irq_ack 1)
  done;
  let n_irq = !irqs in
  printf "bytes: %s (IRQs %d)\n" (hex (!got @ H.drain_rx t)) n_irq;
  List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
  printf "  monitor drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
;;

let%expect_test "ARINC 429 monitor (Check): words, then a parity error, a short half bit, both lines high, a short gap" =
  let run = check_run ~v2:false in
  let w1 = bits ~label:0o310 ~sdi:1 ~data:0x5A5A5 ~ssm:3 () and w2 = bits ~label:0o001 ~sdi:0 ~data:0x00001 ~ssm:0 () in
  let good = null (8 * h) @ wave w2 @ null 100 in
  run (null (3 * h) @ wave w1 @ null (8 * h) @ wave w2 @ null (20 * h) @ wave (bits ~label:0o377 ~sdi:3 ~data:0x7FFFF ~ssm:2 ()) @ null 100);
  run (null (3 * h) @ wave (bits ~bad_parity:true ~label:0o310 ~sdi:1 ~data:0x5A5A5 ~ssm:3 ()) @ good);
  run (null (3 * h) @ wave (bits ~bad_parity:true ~label:0o001 ~sdi:0 ~data:0x00001 ~ssm:0 ()) @ good);
  run (null (3 * h) @ wave ~high:[ 12, h / 2 ] w1 @ good);
  run (null (3 * h) @ wave ~both:20 w1 @ good);
  run (null (3 * h) @ wave w1 @ null (4 * h) @ wave w2 @ good);
  [%expect {|
    bytes: 13 95 96 f6 80 04 00 80 ff ff ff df (IRQs 3)
      monitor drove the pins: false
    bytes: 13 95 96 76 80 04 00 80 (IRQs 1)
      TIMEOUT in par_bad
      monitor drove the pins: false
    bytes: 80 04 00 00 80 04 00 80 (IRQs 1)
      TIMEOUT in par_bad
      monitor drove the pins: false
    bytes: 13 80 04 00 80 (IRQs 1)
      UNEXPECTED in hA1o
      monitor drove the pins: false
    bytes: 13 95 80 04 00 80 (IRQs 1)
      UNEXPECTED in z2o
      monitor drove the pins: false
    bytes: 13 95 96 f6 80 04 00 80 (IRQs 2)
      UNEXPECTED in gap
      monitor drove the pins: false
    |}]
;;

(* v2 (R5; 2026-12-11): only whole words with good parity may reach the host. Planted bugs:
   mutation/mutate.py "rework: arinc ..." *)
let%expect_test "ARINC 429 monitor v2 (word commit): the same lines" =
  let run = check_run ~v2:true in
  let w1 = bits ~label:0o310 ~sdi:1 ~data:0x5A5A5 ~ssm:3 () and w2 = bits ~label:0o001 ~sdi:0 ~data:0x00001 ~ssm:0 () in
  let good = null (8 * h) @ wave w2 @ null 100 in
  run (null (3 * h) @ wave w1 @ null (8 * h) @ wave w2 @ null (20 * h) @ wave (bits ~label:0o377 ~sdi:3 ~data:0x7FFFF ~ssm:2 ()) @ null 100);
  run (null (3 * h) @ wave (bits ~bad_parity:true ~label:0o310 ~sdi:1 ~data:0x5A5A5 ~ssm:3 ()) @ good);
  run (null (3 * h) @ wave (bits ~bad_parity:true ~label:0o001 ~sdi:0 ~data:0x00001 ~ssm:0 ()) @ good);
  run (null (3 * h) @ wave ~high:[ 12, h / 2 ] w1 @ good);
  run (null (3 * h) @ wave ~both:20 w1 @ good);
  run (null (3 * h) @ wave w1 @ null (4 * h) @ wave w2 @ good);
  [%expect {|
    bytes: 13 95 96 f6 80 04 00 80 ff ff ff df (IRQs 3)
      monitor drove the pins: false
    bytes: 80 04 00 80 (IRQs 1)
      TIMEOUT in par_bad
      monitor drove the pins: false
    bytes: 80 04 00 80 (IRQs 1)
      TIMEOUT in par_bad
      monitor drove the pins: false
    bytes: 80 04 00 80 (IRQs 1)
      UNEXPECTED in hA1o
      monitor drove the pins: false
    bytes: 80 04 00 80 (IRQs 1)
      UNEXPECTED in z2o
      monitor drove the pins: false
    bytes: 13 95 96 f6 80 04 00 80 (IRQs 2)
      UNEXPECTED in gap
      monitor drove the pins: false
    |}]
;;

let%expect_test "ARINC 429 spec sizes" =
  List.iter [ Protocols.a429_tx ~a ~b ~h ~gap:4; Protocols.a429_monitor ~a ~b ~h ~tol; Protocols.a429_monitor_v2 ~a ~b ~h ~tol ] ~f:(fun (s : Spec.t) ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    a429_tx: 22 locations, warnings []
    a429_monitor: 33 locations, warnings []
    a429_monitor_v2: 33 locations, warnings []
    |}]
;;
