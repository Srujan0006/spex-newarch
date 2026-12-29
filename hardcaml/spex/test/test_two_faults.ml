(* Listening checkers in context B beside a controller in A that breaks a rule, or whose device does (version 3; ENGINE.md, Two contexts, rule 9a).
   What B must log comes from a second monitor below, written from UM10204 (I2C) and the SPI mode 0 rules in clocks on the pads: it shares no code with the
   checkers. A must not notice B: every run is repeated with a B that does nothing, and A's pins and log must be the same in every clock.
   RTL and model run in lockstep. Planted bugs: mutation/mutate.py, "check: ...". *)

open! Base
open! Stdio
open Spex
open Spec
module H = Harness
module E = Two_env
module L = Layout

type seen = { at : int; where : string; kind : string }

(* ---- the monitors: called with the pads once a clock, they return what they object to ---- *)

(* limits in clocks of 25 ns: tLOW 1.3 us, tHIGH, tHD;STA, tSU;STA and tSU;STO 0.6 us, tVD;DAT and tVD;ACK 0.9 us (UM10204 Rev. 7.0 table 11, Fast-mode);
   [tmax]: the run's own limit for a clock line that stands still. The first violation of a transfer only, then nothing until the next START *)
let i2c_monitor ~tmax () =
  let now = ref 0 and scl = ref 1 and sda = ref 1 and last = ref 0 and state = ref `Off and got = ref [] and lows = ref [] in
  let name lo k = match lo, k with true, 0 -> "lo1" | true, 8 -> "ack_lo" | true, _ -> "lo" | false, 0 -> "hi1" | false, 8 -> "ack_hi" | false, _ -> "hi" in
  let bad kind where = got := { at = !now; where; kind } :: !got; state := `Off in
  let step pads =
    let c = pads land 1 and d = (pads lsr 1) land 1 in
    Int.incr now;
    let gone = !now - !last in
    let next s = state := s; last := !now in
    (match !state with
     | `Off -> if c = 1 && !scl = 1 && d < !sda then next `Start
     | `Start ->
       if c < !scl then (if gone < 24 then bad "UNEXPECTED" "start" else next (`Low 0))
       else if d <> !sda then bad "UNEXPECTED" "start"
       else if gone > tmax then bad "TIMEOUT" "start"
     | `Low k ->
       if c > !scl then (lows := gone :: !lows; if gone < 52 then bad "UNEXPECTED" (name true k) else next (`High k))
       else if d <> !sda && gone > 36 then bad "UNEXPECTED" (name true k)
       else if gone > tmax then bad "TIMEOUT" (name true k)
     | `High k ->
       if c < !scl then (if gone < 24 then bad "UNEXPECTED" (name false k) else next (`Low ((k + 1) % 9)))
       else if d <> !sda then (if k > 0 || gone < 24 then bad "UNEXPECTED" (name false k) else if d = 1 then state := `Off else next `Start)
       else if gone > tmax then bad "TIMEOUT" (name false k));
    scl := c;
    sda := d
  in
  step, (fun () -> List.rev !got), fun () -> !lows
;;

(* mode 0: [half] and [valid] in clocks; MOSI and MISO stand still while SCK is high; every violation *)
let spi_monitor ~half ~valid ~tmax () =
  let now = ref 0 and prev = ref 1 and last = ref 0 and told = ref false and got = ref [] and lows = ref [] in
  let step pads =
    Int.incr now;
    let now_ p = (pads lsr p) land 1 and was p = (!prev lsr p) land 1 in
    let gone = !now - !last in
    let bad kind = got := { at = !now; where = Printf.sprintf "xfer, pins %x" (pads land 15); kind } :: !got in
    if was 0 = 1 && now_ 0 = 0 then (last := !now; told := false)
    else if now_ 0 = 0
    then (
      if now_ 1 <> was 1
      then (
        if now_ 1 = 1 then lows := gone :: !lows;
        if gone < half then bad "UNEXPECTED" else (last := !now; told := false))
      else if (now_ 2 <> was 2 && now_ 1 = 1) || (now_ 3 <> was 3 && (now_ 1 = 1 || gone > valid)) then bad "UNEXPECTED"
      else if gone > tmax && not !told then (told := true; bad "TIMEOUT"));
    prev := pads
  in
  step, (fun () -> List.rev !got), fun () -> !lows
;;

(* ---- one run ---- *)

let run ~prep ~recover ~role ~lead ~tx ~monitor ~dev ~n a b =
  let p = E.join { a with Pair.role } b in
  let t = H.create () in
  E.load t p;
  H.clear_coverage t;
  prep t;
  let h = t.i.host in
  H.set h.recover_loc recover;
  H.set h.cover_en 1;
  let step, wrong, lows = monitor () and dev = dev () and a_pins = ref [] and clocks = ref 0 and zero = H.get t.o.status.timestamp in
  t.device <- (fun ~out ~oe ->
    let v = dev ~out ~oe in
    Int.incr clocks; step v; a_pins := ((out lsl 8) lor oe) :: !a_pins; v);
  H.cycles t (8 + lead);
  E.start t p;
  let log = ref [] in
  for k = 1 to n do
    (match List.Assoc.find tx k ~equal:Int.equal with Some x -> H.set h.tx_push 1; H.set h.tx_data x | None -> H.set h.tx_push 0);
    H.set h.vlog_pop (Bool.to_int (not (H.getb t.o.status.vlog_empty)));
    if not (H.getb t.o.status.vlog_empty)
    then (
      let w = H.get t.o.status.vlog_data in
      let loc = H.log_loc t w in
      log := (loc >= p.start_b, { at = H.log_time t w - zero; where = (List.nth_exn p.spec.locs loc).name; kind = H.kind_name ((w lsr 8) land 3) }, w land 15) :: !log);
    H.cycle t
  done;
  H.set h.vlog_pop 0;
  if not (H.getb t.o.status.running && H.getb t.o.status.running_b) then failwith "a context halted";
  if H.getb t.o.status.own_err || H.getb t.o.status.vlog_overflow then failwith "own_err or a lost log entry";
  let a_pins = !a_pins in (* before the coverage is read, which takes longer with more locations *)
  let _, _, _, lost, _ = E.coverage t p in
  if lost > 0 then failwith "coverage updates lost";
  let of_b, of_a = List.partition_tf (List.rev !log) ~f:(fun (b, _, _) -> b) in
  List.map of_b ~f:(fun (_, s, pins) -> s, pins), List.map of_a ~f:(fun (_, s, _) -> s), wrong (), lows (), a_pins
;;

(* as many records as the checker (a location without an overflow record is one): loading takes as long, so A draws the same random numbers in Stress *)
let rest (checker : Pair.side) =
  Pair.side ~role:L.Role.check { name = "rest"; locs = List.init (Spec.region (Spec.overflow_first checker.spec)).records ~f:(fun k -> loc (Int.to_string k) []) }
;;

(* run with the checker and with [rest] in its place; the checker's log must be the monitor's, 1 or 2 clocks later, A the same in both *)
let check ?(role = L.Role.drive) ?(quiet = false) ?(place = fun s _ -> "b:" ^ s) name ~checker ~prep ~recover ~tx ~monitor ~dev ~n a =
  List.map [ 0; 1 ] ~f:(fun lead ->
    let go = run ~prep ~recover ~role ~lead:(lead + 6) ~tx ~monitor ~dev ~n a in
    let got, a_log, want, lows, a_pins = go checker in
    let _, a_log', _, _, a_pins' = go (rest checker) in
    let show (s : seen) = Printf.sprintf "%s in %s" s.kind s.where in
    let got_s = List.map got ~f:(fun (s, pins) -> show { s with where = place (String.chop_prefix_exn s.where ~prefix:"b:") pins }) in
    let want_s = List.map want ~f:(fun s -> show { s with where = "b:" ^ s.where }) in
    if not (List.equal String.equal got_s want_s) then printf "%s: B logged [%s], the monitor says [%s]\n" name (String.concat ~sep:"; " got_s) (String.concat ~sep:"; " want_s);
    let late = List.map2 got want ~f:(fun (g, _) w -> g.at - w.at) in
    (match late with Ok l when List.for_all l ~f:(fun d -> d = 1 || d = 2) -> () | Ok l -> printf "%s: late by %s\n" name (String.concat ~sep:" " (List.map l ~f:Int.to_string)) | Unequal_lengths -> ());
    let same = List.equal Int.equal a_pins a_pins' && Poly.equal a_log a_log' in
    if not same
    then (
      let k = match List.findi (List.zip_exn (List.rev a_pins) (List.rev a_pins')) ~f:(fun _ (x, y) -> x <> y) with Some (k, _) -> k | None -> -1 in
      printf "%s: A is disturbed, first in clock %d\n" name k);
    if (not quiet) && lead = 0
    then
      printf "%s: B logs %s; A %s, its own log: %s\n" name (match got_s with [] -> "nothing" | l -> String.concat ~sep:"; " l)
        (if same then "the same as without B" else "DISTURBED") (match a_log with [] -> "empty" | l -> String.concat ~sep:"; " (List.map l ~f:show));
    (match late with Ok l -> l | Unequal_lengths -> []), lows)
;;

let edit (s : Spec.t) name f = { s with locs = List.map s.locs ~f:(fun l -> if String.equal l.name name then f l else l) }
let first e l = { l with edges = e :: l.edges }

(* ---- I2C: a write of [0x00 or an address, ...], then a second transfer that shows B back in step ---- *)

let ctrl = Protocols.i2c_controller_write ~scl:0 ~sda:1 ~q:13
let i2c_checker = Pair.side ~role:L.Role.check (Checkers.i2c ~valid:18 ~scl:0 ~sda:1 ~tlow:26 ~thigh:12 ~tmax:400 ())
let i2c_bus () = let d, _, _ = Test_spi_i2c.i2c_target ~addr:0x50 ~stretch:0 in d
let bytes at l = List.mapi l ~f:(fun k b -> at + k, b)
let two_transfers l = bytes 41 l @ bytes 9000 [ 0xA0; 0x5A ]

let i2c ?role ?quiet ?(tx = two_transfers [ 0xA0; 0x12; 0x55 ]) ?(dev = i2c_bus) ?(n = 12_000) name a =
  check ?role ?quiet name ~checker:i2c_checker ~prep:(fun (t : H.t) -> H.set t.i.host.open_drain 3) ~recover:(index_of ctrl "nack") ~tx ~monitor:(i2c_monitor ~tmax:802) ~dev ~n (Pair.side a)
;;

(* the pads with one fault from outside; [f] gets the clock, the clocks since SCL fell, SCL's falling edges so far and the levels *)
let with_fault f () =
  let bus = i2c_bus () and now = ref 0 and fell = ref 0 and falls = ref 0 and prev = ref 1 in
  fun ~out ~oe ->
    Int.incr now;
    let v = bus ~out ~oe in
    if !prev = 1 && v land 1 = 0 then (fell := !now; Int.incr falls);
    prev := v land 1;
    f ~sent_low:(lnot out land oe) ~gone:(!now - !fell) ~falls:!falls v
;;

let%expect_test "I2C: every fault is logged where and when it happens, and A runs as without B" =
  let late l = List.concat_map l ~f:fst in
  let all = ref [] in
  let i2c ?tx ?dev ?n name a = all := late (i2c ?tx ?dev ?n name a) @ !all in
  i2c "no fault" ctrl;
  i2c "the target's ACK 1.1 us after SCL falls, 3rd byte" ctrl
    ~dev:(with_fault (fun ~sent_low ~gone ~falls v -> if falls = 27 && gone < 44 && sent_low land 2 = 0 then v lor 2 else v));
  i2c "SCL low 1.0 us before the last byte's ACK" (edit ctrl "ack_lo2" (first (edge ~goto:"ack_hi" (always |> at 6 |> flag L.Flag.tx_empty) (nop |> set 0 true |> reset 0))));
  i2c "SCL low 1.0 us before bit 8" (edit ctrl "b_lo2" (first (edge ~goto:"b_hi" (always |> at 6 |> flag L.Flag.cnt_zero) (nop |> set 0 true |> reset 0))));
  (* without the controller's own watch on SDA, which would stop it *)
  let glitch v = edit ctrl "b_hi" (fun l -> first (edge ~goto:"b_hi" (always |> pin_hi 0 |> at 10 |> flag L.Flag.cnt_zero) (nop |> set 1 v)) { l with watch = 0 }) in
  i2c "SDA falls while SCL is high, bit 8 of the 3rd byte" (glitch false);
  i2c "SDA rises while SCL is high, bit 8 of the 1st byte" (glitch true);
  i2c "SCL stays high from the start, SDA low" ctrl ~tx:(bytes 41 [ 0x00 ]) ~dev:(fun () -> let b = i2c_bus () in fun ~out ~oe -> b ~out ~oe lor 1);
  i2c "SCL stays high from the start, SDA moves" ctrl ~tx:(bytes 41 [ 0xA0 ]) ~dev:(fun () -> let b = i2c_bus () in fun ~out ~oe -> b ~out ~oe lor 1);
  i2c "SCL stays low from the 13th falling edge" ctrl ~dev:(with_fault (fun ~sent_low:_ ~gone:_ ~falls v -> if falls >= 13 then v land 0xFE else v));
  printf "times logged, clocks after the pads: %d to %d\n" (List.reduce_exn !all ~f:min) (List.reduce_exn !all ~f:max);
  [%expect {|
    no fault: B logs nothing; A the same as without B, its own log: empty
    the target's ACK 1.1 us after SCL falls, 3rd byte: B logs UNEXPECTED in b:ack_lo; A the same as without B, its own log: empty
    SCL low 1.0 us before the last byte's ACK: B logs UNEXPECTED in b:ack_lo; UNEXPECTED in b:ack_lo; A the same as without B, its own log: empty
    SCL low 1.0 us before bit 8: B logs UNEXPECTED in b:lo; UNEXPECTED in b:lo; A the same as without B, its own log: empty
    SDA falls while SCL is high, bit 8 of the 3rd byte: B logs UNEXPECTED in b:hi; A the same as without B, its own log: TIMEOUT in a:ack_hi
    SDA rises while SCL is high, bit 8 of the 1st byte: B logs UNEXPECTED in b:hi; UNEXPECTED in b:hi; UNEXPECTED in b:lo1; UNEXPECTED in b:hi; UNEXPECTED in b:hi; A the same as without B, its own log: TIMEOUT in a:ack_hi; TIMEOUT in a:ack_hi; TIMEOUT in a:ack_hi; TIMEOUT in a:ack_hi; TIMEOUT in a:ack_hi
    SCL stays high from the start, SDA low: B logs TIMEOUT in b:start; UNEXPECTED in b:start; A the same as without B, its own log: TIMEOUT in a:ack_hi
    SCL stays high from the start, SDA moves: B logs UNEXPECTED in b:start; UNEXPECTED in b:start; UNEXPECTED in b:start; UNEXPECTED in b:start; A the same as without B, its own log: empty
    SCL stays low from the 13th falling edge: B logs TIMEOUT in b:lo; A the same as without B, its own log: empty
    times logged, clocks after the pads: 1 to 2
    |}]
;;

(* every timed edge of the controller fires at a random turn of a window that Fast-mode allows; SDA within tVD;DAT *)
let%expect_test "I2C: a controller in Stress with random legal timing gives no violation" =
  let random (s : Spec.t) =
    { s with
      locs =
        List.map s.locs ~f:(fun l ->
          { l with
            inv = Option.map l.inv ~f:(fun (c, _) -> c, 300)
          ; edges =
              List.map l.edges ~f:(fun e ->
                let window_ =
                  match l.name with
                  | "start" | "b_hi" | "ack_hi" | "stop_hi" -> Some (11, 60)
                  | "b_lo" | "ack_lo" | "stop_lo" -> Some (7, 16)
                  | "b_lo2" | "ack_lo2" | "stop_lo2" -> Some (17, 70)
                  | "stop_done" -> Some (25, 90)
                  | _ -> None
                in
                match window_ with None -> e | Some (lo, hi) -> { e with stress = L.Stress.random; guard = { e.guard with lo; hi } }) })
    }
  in
  let lows =
    List.concat_map [ 1; 2; 3; 4 ] ~f:(fun seed ->
      i2c ~role:L.Role.stress ~quiet:true "stress" (random ctrl) ~n:24_000
        ~tx:(bytes (41 + (97 * seed)) [ 0xA0; 0x12 * seed; 0xFF; 0x00; 0x55 ] @ bytes 13_000 [ 0xA0; 0xC3; seed; 0x80 ])
      |> List.concat_map ~f:snd)
  in
  printf "%d SCL low times, %d different, %d to %d clocks\n" (List.length lows) (List.length (List.dedup_and_sort lows ~compare)) (List.reduce_exn lows ~f:min)
    (List.reduce_exn lows ~f:max);
  [%expect {| 664 SCL low times, 45 different, 52 to 176 clocks |}]
;;

(* ---- SPI mode 0, half period 10 turns (1 MHz); the device's MISO within 4 turns ---- *)

let hp = 10
let spi_ctrl = Protocols.spi_controller_mode ~cpol:0 ~cpha:0 ~cs:0 ~sck:1 ~mosi:2 ~miso:3 ~hp
let spi_checker = Pair.side ~role:L.Role.check (Checkers.spi ~valid:4 ~cs:0 ~sck:1 ~mosi:2 ~miso:3 ~half:hp ~tmax:400 ())

(* a device that shifts [data] out on SCK's falling edges, [delay k] clocks after the k-th *)
let spi_dev ?(delay = fun _ -> 3) ?(stuck = false) () =
  let data = 0b1011_0010_0110_1101_0101 and sck = ref 0 and k = ref 0 and now = ref 0 and change = ref 0 and bit_ = ref 1 in
  fun ~out ~oe ->
    Int.incr now;
    let v = H.pullups ~out ~oe land 0xF7 in
    let v = if stuck then v land 0xFD else v in
    let c = (v lsr 1) land 1 in
    if c < !sck then (Int.incr k; change := !now + delay !k);
    sck := c;
    if !now = !change then bit_ := (data lsr (!k % 20)) land 1;
    v lor (!bit_ lsl 3)
;;

let spi ?role ?quiet ?(tx = bytes 41 [ 0x9F; 0x35; 0xEF ]) ?(dev = spi_dev ?delay:None ?stuck:None) ?(n = 3000) name a =
  check ?role ?quiet name ~checker:spi_checker ~place:(fun s pins -> Printf.sprintf "b:%s, pins %x" s pins) ~prep:ignore ~recover:0 ~tx
    ~monitor:(spi_monitor ~half:20 ~valid:8 ~tmax:802) ~dev ~n (Pair.side a)
;;

let%expect_test "SPI: every fault is logged where and when it happens, and A runs as without B" =
  let all = ref [] in
  let spi ?tx ?dev name a = all := List.concat_map (spi ?tx ?dev name a) ~f:fst @ !all in
  spi "no fault" spi_ctrl;
  spi "MISO 350 ns after SCK's 6th falling edge" spi_ctrl ~dev:(fun () -> spi_dev ~delay:(fun k -> if k = 6 then 14 else 3) ());
  spi "SCK low 300 ns, last byte" (edit spi_ctrl "xfer" (first (edge ~goto:"xfer" (always |> pin_lo 1 |> at 5 |> flag L.Flag.tx_empty) (nop |> set 1 true |> rx ~pin:3 L.Rx_op.shift_msb |> cnt L.Cnt_op.dec |> reset 0))));
  spi "MOSI rises while SCK is high, last byte" (edit spi_ctrl "xfer" (first (edge ~goto:"xfer" (always |> pin_hi 1 |> at 4 |> flag L.Flag.tx_empty) (nop |> set 2 true))));
  spi "SCK never moves" spi_ctrl ~dev:(fun () -> spi_dev ~stuck:true ());
  printf "times logged, clocks after the pads: %d to %d\n" (List.reduce_exn !all ~f:min) (List.reduce_exn !all ~f:max);
  [%expect {|
    no fault: B logs nothing; A the same as without B, its own log: empty
    MISO 350 ns after SCK's 6th falling edge: B logs UNEXPECTED in b:xfer, pins c; A the same as without B, its own log: empty
    SCK low 300 ns, last byte: B logs UNEXPECTED in b:xfer, pins 6; UNEXPECTED in b:xfer, pins e; UNEXPECTED in b:xfer, pins a; UNEXPECTED in b:xfer, pins 6; UNEXPECTED in b:xfer, pins e; UNEXPECTED in b:xfer, pins 6; UNEXPECTED in b:xfer, pins e; A the same as without B, its own log: empty
    MOSI rises while SCK is high, last byte: B logs UNEXPECTED in b:xfer, pins e; A the same as without B, its own log: empty
    SCK never moves: B logs TIMEOUT in b:xfer, pins c; A the same as without B, its own log: empty
    times logged, clocks after the pads: 1 to 2
    |}]
;;

let%expect_test "SPI: a controller in Stress with random legal timing gives no violation" =
  let random =
    edit spi_ctrl "xfer" (fun l -> { l with edges = List.map l.edges ~f:(fun e -> { e with stress = L.Stress.random; guard = { e.guard with lo = hp - 1; hi = 60 } }) })
  in
  let lows =
    List.concat_map [ 1; 2; 3; 4 ] ~f:(fun seed ->
      spi ~role:L.Role.stress ~quiet:true "stress" random ~n:12_000 ~tx:(bytes (41 + (97 * seed)) [ 0x9F; 0x35 * seed; 0xEF; 0x00; 0xFF ] @ bytes 7000 [ 0xA5; seed; 0x80 ])
      |> List.concat_map ~f:snd)
  in
  printf "%d SCK low times, %d different, %d to %d clocks\n" (List.length lows) (List.length (List.dedup_and_sort lows ~compare)) (List.reduce_exn lows ~f:min)
    (List.reduce_exn lows ~f:max);
  [%expect {| 512 SCK low times, 44 different, 20 to 138 clocks |}]
;;

(* ---- the UART listener beside an I2C controller, 115200 baud: 173 turns a bit, edges within a quarter of a bit ---- *)

let%expect_test "UART: an edge in the wrong place, a low stop bit and a silent line" =
  let n = 347 in
  let line bits_ () =
    (* pairs of a level and its length in clocks; the first edge comes in clock 500 *)
    let bus = i2c_bus () and now = ref 0 in
    fun ~out ~oe ->
      Int.incr now;
      let rec at t = function [] -> 1 | (v, len) :: r -> if t < len then v else at (t - len) r in
      bus ~out ~oe land 0xFB lor (at !now ((1, 500) :: bits_) lsl 2)
  in
  let byte ?(stop = 1) b = ((0, n) :: List.init 8 ~f:(fun j -> (b lsr j) land 1, n)) @ [ stop, n ] in
  let p b = E.join (Pair.side ctrl) b in
  List.iter
    [ "two good bytes", byte 0x55 @ byte 0xA7
    ; "the 3rd data bit ends 110 turns early", [ 0, n; 1, n; 0, n; 1, n - 220; 0, n + 220; 1, n; 1, n; 1, n; 1, n; 1, 4 * n ] @ byte 0x31
    ; "a start bit of 60 turns", [ 0, 120; 1, 4 * n ] @ byte 0x31
    ; "a stop bit that is low", byte ~stop:0 0x0F @ [ 1, 4 * n ] @ byte 0x31
    ; "the line never moves", []
    ]
    ~f:(fun (name, bits_) ->
      let checker = Pair.side ~role:L.Role.check (Checkers.uart ~pin:2 ~n:173 ~tol:43) in
      let t = H.create () in
      let pair = p checker in
      E.load t pair;
      H.set t.i.host.open_drain 3;
      let zero = H.get t.o.status.timestamp in
      t.device <- line bits_ ();
      H.cycles t 8;
      E.start t pair;
      H.push_tx t [ 0xA0; 0x12 ];
      H.cycles t 12_000;
      let log = List.map (H.drain_vlog t) ~f:(fun v -> Printf.sprintf "%s in %s, %d clocks after the start bit" (H.kind_name v.kind) (List.nth_exn pair.spec.locs v.loc).name (v.ts - zero - 500)) in
      printf "%s: bytes %s; log: %s\n" name (String.concat ~sep:" " (List.map (H.drain_rx t) ~f:(Printf.sprintf "%02x"))) (match log with [] -> "empty" | l -> String.concat ~sep:"; " l));
  [%expect {|
    two good bytes: bytes 55 a7; log: empty
    the 3rd data bit ends 110 turns early: bytes 31; log: UNEXPECTED in b:bits, 1169 clocks after the start bit
    a start bit of 60 turns: bytes 31; log: UNEXPECTED in b:start, 121 clocks after the start bit
    a stop bit that is low: bytes 31; log: TIMEOUT in b:bits, 3289 clocks after the start bit
    the line never moves: bytes ; log: empty
    |}]
;;
