(* NEC infrared remote control (Phase 4, WO-4.1).
   The oracles are written from the NEC protocol description, not from the specs: a
   38 kHz carrier, pulse-distance coding with T = 562.5 us; a frame is a 9 ms (16T)
   burst, a 4.5 ms (8T) space, 32 bits LSB first (address, inverted address, command,
   inverted command), each a 1T burst then a 1T space (0) or 3T space (1), and a final
   1T burst; a repeat code is a 16T burst, a 4T (2.25 ms) space and a 1T burst. A
   receiver module removes the carrier and outputs the envelope inverted (low during a
   burst) [Memory: NEC protocol as described in Vishay and SB-Projects application
   notes; not re-read]. Time: [tc] cycles per T in the demodulated runs (the engine at
   /8, 8 ticks per T).
   Measured (2026-12-06): demodulated frames decode at the oracle with every burst exactly
   1.00 T and 72.09 T of idle between two frames pushed together; with the carrier, a
   16-cycle period (38.0 kHz at the test's T) and bursts of 1.05 T at the oracle's
   receiver module (its envelope detector holds 2 half periods). The receiver decodes
   the bench's frames without driving a pin, raises the IRQ on a repeat code, and logs a
   14T leader, a 2T space and a missing bit as one violation each at the predicted
   cycle (to within a /8 tick).
   Found on the way (2026-12-06): at /N an [at] window lasts N cycles, so a self-loop on
   it fires N times (the 2T sample shifted 8 bits); and a pin change seen during a FETCH
   is judged by its age in cycles against a clock counting ticks (a 2T space was judged
   3 ticks early). The receiver times the sample on clock 1 and stays in its location.
   Planted bugs (by hand in src/protocols.ml, one at a time, 2026-12-06), each killed:
   transmitter: a 1's space 2T; a 15T leader; the first byte MSB first; three bytes; nine
   bits in the first byte; the carrier half period one tick long; half the gap between
   frames. Receiver: no leader tolerance; the sample at 1T; MSB first; no idle gap
   before a leader; no IRQ on a repeat; a 1's space accepted from 2T; the sample a
   self-loop on clock 0 without a reset; the last byte not pushed. *)

open! Base
open! Stdio
open Spex
module H = Harness

let pin = 0
let u = 8 (* ticks per T at /8 *)
let tc = 8 * u (* cycles per T *)
let tol = 2
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

let runs levels =
  List.group levels ~break:( <> ) |> List.map ~f:(fun r -> List.hd_exn r, List.length r)
;;

(* ---- the receiver oracle on the demodulated line (low = burst) ---- *)
let decode ~tc levels =
  let in_t len = Float.of_int len /. Float.of_int tc in
  let near x k = Float.(abs (x - of_int k) <= 0.2) in
  let out = ref [] in
  let rec go = function
    | (0, m) :: (1, s) :: rest when near (in_t m) 16 && near (in_t s) 8 -> bits rest 0 [] []
    | (0, m) :: (1, s) :: (0, b) :: rest when near (in_t m) 16 && near (in_t s) 4 && near (in_t b) 1 ->
      out := "repeat" :: !out;
      go rest
    | _ :: rest -> go rest
    | [] -> ()
  and bits l k acc times =
    if k = 32
    then (
      match l with
      | (0, b) :: rest when near (in_t b) 1 ->
        let bytes = List.init 4 ~f:(fun j -> List.foldi (List.sub (List.rev acc) ~pos:(8 * j) ~len:8) ~init:0 ~f:(fun i a b -> a lor (b lsl i))) in
        let a, na, c, nc =
          match bytes with
          | [ a; b; c; d ] -> a, b, c, d
          | _ -> assert false
        in
        out
        := Printf.sprintf
             "frame %s%s; bursts %s T"
             (hex bytes)
             (if na = a lxor 0xFF && nc = c lxor 0xFF then "" else " (inverses differ)")
             (let mn = List.fold times ~init:Float.infinity ~f:Float.min
              and mx = List.fold times ~init:0. ~f:Float.max in
              if Float.(mn = mx) then Printf.sprintf "%.2f" mn else Printf.sprintf "%.2f..%.2f" mn mx)
           :: !out;
        go rest
      | _ ->
        out := "frame without its final burst" :: !out;
        go l)
    else (
      match l with
      | (0, b) :: (1, s) :: rest when near (in_t b) 1 && (near (in_t s) 1 || near (in_t s) 3) ->
        bits rest (k + 1) ((if near (in_t s) 3 then 1 else 0) :: acc) (in_t b :: times)
      | _ ->
        out := Printf.sprintf "frame broken at bit %d" k :: !out;
        go l)
  in
  go (runs levels);
  List.rev !out
;;

let tx_run ?carrier ~prescale ~u ~tc ~cycles frames =
  let t = H.create () in
  H.load t (Protocols.nec_tx ?carrier ~prescale ~pin ~u ());
  let levels = ref [] in
  t.device
  <- (fun ~out ~oe ->
       levels := H.pin_level ~out ~oe pin :: !levels;
       H.pullups ~out ~oe);
  H.start t ();
  List.iter frames ~f:(fun bytes ->
    H.push_tx t bytes;
    H.cycles t cycles);
  let lv = List.rev !levels in
  match carrier with
  | None ->
    List.iter (decode ~tc lv) ~f:print_endline;
    (* the high runs between frames (longer than 10T), up to the last fall *)
    let r = runs lv in
    let r = List.drop r 1 |> List.rev |> List.drop_while ~f:(fun (l, _) -> l = 1) |> List.rev in
    printf
      "idle between frames: [%s] T\n"
      (String.concat
         ~sep:" "
         (List.filter_map r ~f:(fun (l, n) ->
            if l = 1 && n > 10 * tc then Some (Printf.sprintf "%.2f" (Float.of_int n /. Float.of_int tc)) else None)))
  | Some h ->
    (* the receiver module: a burst is the carrier present; the line it outputs is low
       while a carrier edge came in the last carrier period. Measure the carrier too *)
    let a = Array.of_list lv in
    let last_edge = ref (-1000) in
    let periods = ref [] and highs = ref [] in
    let rise = ref (-1) in
    let env =
      Array.mapi a ~f:(fun i v ->
        if i > 0 && v <> a.(i - 1)
        then (
          last_edge := i;
          if v = 1
          then (
            if !rise >= 0 && i - !rise <= 4 * h then periods := (i - !rise) :: !periods;
            rise := i)
          else if !rise >= 0 then highs := (i - !rise) :: !highs);
        if i - !last_edge <= 2 * h then 0 else 1)
    in
    List.iter (decode ~tc (Array.to_list env)) ~f:print_endline;
    let mn l = List.fold l ~init:Int.max_value ~f:Int.min
    and mx l = List.fold l ~init:0 ~f:Int.max in
    printf
      "carrier period %d..%d cycles (%.1f kHz at T = 562.5 us), high %d..%d cycles\n"
      (mn !periods)
      (mx !periods)
      (Float.of_int tc /. 562.5 /. Float.of_int (mn !periods) *. 1000.)
      (mn !highs)
      (mx !highs)
;;

let%expect_test "NEC transmitter (Drive), demodulated output at /8: two frames pushed together" =
  tx_run ~prescale:Layout.Prescale.div8 ~u ~tc ~cycles:(400 * tc) [ [ 0x04; 0xFB; 0x08; 0xF7; 0x00; 0xFF; 0xA5; 0x5A ] ];
  [%expect {|
    frame 04 fb 08 f7; bursts 1.00 T
    frame 00 ff a5 5a; bursts 1.00 T
    idle between frames: [72.09] T
    |}]
;;

let%expect_test "NEC transmitter (Drive), 38 kHz carrier (T = 342 cycles, half period 8)" =
  tx_run ~carrier:8 ~prescale:Layout.Prescale.div1 ~u:342 ~tc:342 ~cycles:(200 * 342) [ [ 0x10; 0xEF; 0x81; 0x7E ] ];
  [%expect {|
    frame 10 ef 81 7e; bursts 1.05 T
    carrier period 16..16 cycles (38.0 kHz at T = 562.5 us), high 6..8 cycles
    |}]
;;

(* ---- Check: a remote in the testbench; the engine watches the demodulated line ---- *)
let wave ?(lead = 16.) ?(space_at = -1) ?(space_len = 1.) ?(bits = 32) bytes =
  let seg lv x = List.init (Float.to_int (x *. Float.of_int tc)) ~f:(fun _ -> lv) in
  let bs = List.concat_map bytes ~f:(fun b -> List.init 8 ~f:(fun k -> (b lsr k) land 1)) in
  seg 1 12.
  @ seg 0 lead
  @ seg 1 8.
  @ List.concat_mapi (List.take bs bits) ~f:(fun k b ->
    seg 0 1. @ seg 1 (if k = space_at then space_len else if b = 1 then 3. else 1.))
  @ (if bits = 32 then seg 0 1. else [])
  @ seg 1 20.
;;

let repeat = List.init (12 * tc) ~f:(fun _ -> 1) @ List.init (16 * tc) ~f:(fun _ -> 0) @ List.init (4 * tc) ~f:(fun _ -> 1) @ List.init tc ~f:(fun _ -> 0) @ List.init (20 * tc) ~f:(fun _ -> 1)

let monitor ?inverse ?(role = Layout.Role.check) waves =
  let t = H.create () in
  let spec = Protocols.nec_rx ?inverse ~prescale:Layout.Prescale.div8 ~pin ~u ~tol () in
  if Option.is_some inverse then H.load_v2 t spec Protocols.nec_rx_v2_host else H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.set t.i.host.rx_wm 31;
  H.start t ~role ();
  let w = ref (List.concat waves) in
  let t0 = t.cycle in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       match !w with
       | x :: rest ->
         w := rest;
         0xFE lor x
       | [] -> 0xFF);
  let irqs = ref [] and log = ref [] in
  let total = List.length !w + 100 in
  while t.cycle - t0 < total do
    if not (H.getb t.o.status.irq)
    then H.cycle t
    else if not (H.getb t.o.status.vlog_empty)
    then log := !log @ H.drain_vlog t
    else (
      irqs := (t.cycle - t0) :: !irqs;
      H.pulse t t.i.host.irq_ack 1)
  done;
  printf "RX [%s]\n" (hex (H.drain_rx t));
  List.iter (!log @ H.drain_vlog t) ~f:(fun v ->
    printf "  %s at line cycle %d in %s\n" (H.kind_name v.kind) (v.ts - t0) (List.nth_exn spec.locs v.loc).name);
  printf "  repeat IRQs at [%s]; engine drove the pins: %b\n"
    (String.concat ~sep:", " (List.rev_map !irqs ~f:Int.to_string))
    (H.get t.o.pins_oe <> 0)
;;

let f1 = [ 0x04; 0xFB; 0x08; 0xF7 ]
let f2 = [ 0x00; 0xFF; 0x16; 0xE9 ]

let%expect_test "NEC receiver (Check): frames and a repeat, a short leader, a bad space, a missing bit" =
  monitor [ wave f1; repeat; wave f2 ];
  monitor [ wave f1; wave ~lead:14. f2; wave f1 ];
  monitor [ wave f1; wave ~space_at:9 ~space_len:2. f2; wave f1 ];
  monitor [ wave f1; wave ~bits:31 f2; wave f1 ];
  (* frame 1 lasts 12 + 16 + 8 + (bits: 2T or 4T each) + 1 + 20 T; frame 2 starts there *)
  let flen bytes =
    let ones = List.sum (module Int) bytes ~f:Int.popcount in
    (12 + 16 + 8 + (2 * 32) + (2 * ones) + 1 + 20) * tc
  in
  let s2 = flen f1 in
  let bit_start k bytes =
    let bs = List.concat_map bytes ~f:(fun b -> List.init 8 ~f:(fun j -> (b lsr j) land 1)) in
    (36 * tc) + List.sum (module Int) (List.take bs k) ~f:(fun b -> (2 + (2 * b)) * tc)
  in
  printf
    "predicted (+2 synchroniser; /8 ticks: up to +8): short leader's rise %d; bit 9's early fall %d; missing bit: the 31st space's 3T + tol end %d\n"
    (s2 + (26 * tc) + 2)
    (s2 + bit_start 9 f2 + (3 * tc) + 2)
    (s2 + bit_start 30 f2 + (4 * tc) + (tol * 8) + 2);
  [%expect {|
    RX [04 fb 08 f7 00 ff 16 e9]
      repeat IRQs at [11848]; engine drove the pins: false
    RX [04 fb 08 f7 04 fb 08 f7]
      UNEXPECTED at line cycle 11458 in lead
      repeat IRQs at []; engine drove the pins: false
    RX [04 fb 08 f7 00 04 fb 08 f7]
      UNEXPECTED at line cycle 13570 in bs1
      repeat IRQs at []; engine drove the pins: false
    RX [04 fb 08 f7 00 ff 16 04 fb 08 f7]
      TIMEOUT at line cycle 18008 in bs3
      repeat IRQs at []; engine drove the pins: false
    predicted (+2 synchroniser; /8 ticks: up to +8): short leader's rise 11458; bit 9's early fall 13570; missing bit: the 31st space's 3T + tol end 18002
    |}]
;;

let%expect_test "NEC receiver (Drive): the same spec as a fixture's receiver" =
  monitor ~role:Layout.Role.drive [ wave f2 ];
  [%expect {|
    RX [00 ff 16 e9]
      repeat IRQs at []; engine drove the pins: false
    |}]
;;

let%expect_test "NEC spec sizes and compiler warnings (40 MHz at /64: T = 352 ticks, carrier 8 ticks)" =
  List.iter
    [ Protocols.nec_tx ~prescale:Layout.Prescale.div64 ~pin ~u:352 ()
    ; Protocols.nec_tx ~carrier:8 ~prescale:Layout.Prescale.div64 ~pin ~u:352 ()
    ; Protocols.nec_rx ~prescale:Layout.Prescale.div64 ~pin ~u:352 ~tol:70 ()
    ]
    ~f:(fun (s : Spec.t) ->
      ignore (Spec.compile ~warn:ignore s : _ array);
      printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    nec_tx: 17 locations, warnings []
    nec_tx: 17 locations, warnings []
    nec_rx: 13 locations, warnings []
    |}]
;;

(* ---- V3: the chip checks the inverse bytes (flag 13) ---- *)
let%expect_test "NEC receiver v2 (Check): whole frames with good inverses only" =
  monitor ~inverse:`All [ wave f1; repeat; wave f2 ];
  monitor ~inverse:`All [ wave f1; wave ~lead:14. f2; wave f1 ];
  monitor ~inverse:`All [ wave f1; wave ~bits:31 f2; wave f1 ];
  (* a wrong address inverse, a wrong command inverse, then good; a 16-bit address *)
  monitor ~inverse:`All [ wave [ 0x04; 0xFA; 0x08; 0xF7 ]; wave [ 0x04; 0xFB; 0x08; 0x77 ]; wave f1 ];
  let wide = [ 0x04; 0x12; 0x08; 0xF7 ] in
  monitor ~inverse:`All [ wave wide; wave f1 ];
  monitor ~inverse:`Command [ wave wide; wave [ 0x04; 0x12; 0x08; 0xF6 ]; wave f1 ];
  [%expect {|
    RX [04 fb 08 f7 00 ff 16 e9]
      repeat IRQs at [11848]; engine drove the pins: false
    RX [04 fb 08 f7 04 fb 08 f7]
      UNEXPECTED at line cycle 11458 in lead
      repeat IRQs at []; engine drove the pins: false
    RX [04 fb 08 f7 04 fb 08 f7]
      TIMEOUT at line cycle 18008 in bs3
      repeat IRQs at []; engine drove the pins: false
    RX [04 fb 08 f7]
      TIMEOUT at line cycle 5288 in chk1
      TIMEOUT at line cycle 18024 in chk3
      repeat IRQs at []; engine drove the pins: false
    RX [04 fb 08 f7]
      TIMEOUT at line cycle 4776 in chk1
      repeat IRQs at []; engine drove the pins: false
    RX [04 12 08 f7 04 fb 08 f7]
      TIMEOUT at line cycle 16872 in chk3
      repeat IRQs at []; engine drove the pins: false
    |}]
;;

let%expect_test "NEC receiver v2: every one-bit error in the four bytes is refused" =
  let one b k = List.mapi f2 ~f:(fun j v -> if j = b then v lxor (1 lsl k) else v) in
  let lines =
    List.map (List.range 0 4) ~f:(fun b ->
      monitor ~inverse:`All (List.map (List.range 0 8) ~f:(fun k -> wave (one b k)) @ [ wave f1 ]);
      let out = String.split_lines [%expect.output] in
      let ends s = List.count out ~f:(fun l -> String.is_suffix l ~suffix:s) in
      Printf.sprintf "byte %d: %s; TIMEOUT in chk1 %d, in chk3 %d, all violations %d" b (List.hd_exn out) (ends "in chk1") (ends "in chk3")
        (List.count out ~f:(fun l -> String.is_substring l ~substring:" at line cycle ")))
  in
  List.iter lines ~f:print_endline;
  [%expect {|
    byte 0: RX [04 fb 08 f7]; TIMEOUT in chk1 8, in chk3 0, all violations 8
    byte 1: RX [04 fb 08 f7]; TIMEOUT in chk1 8, in chk3 0, all violations 8
    byte 2: RX [04 fb 08 f7]; TIMEOUT in chk1 0, in chk3 8, all violations 8
    byte 3: RX [04 fb 08 f7]; TIMEOUT in chk1 0, in chk3 8, all violations 8
    |}]
;;

let%expect_test "NEC v2 sizes" =
  List.iter [ "none", None; "command", Some `Command; "all", Some `All ] ~f:(fun (n, inverse) ->
    let s = Protocols.nec_rx ?inverse ~prescale:Layout.Prescale.div64 ~pin ~u:352 ~tol:70 () in
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %s, %d locations\n" n s.name (List.length s.locs));
  [%expect {|
    none: nec_rx, 13 locations
    command: nec_rx_v2, 14 locations
    all: nec_rx_v2, 15 locations
    |}]
;;
