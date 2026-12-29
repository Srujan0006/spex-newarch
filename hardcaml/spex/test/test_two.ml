(* Two contexts (version 3; ENGINE.md, Two contexts), directed tests: the demo pairs with coverage, one spec in Drive and Check at once, a device that breaks
   a timing rule, short pulses, both in Stress, halt with running lanes, a refused start, use without ownership, the joint compiler and the loader.
   RTL and model run in lockstep in all but the compiler tests. Planted bugs: mutation/mutate.py, "two: ...". *)

open! Base
open! Stdio
open Spex
open Spec
module H = Harness
module E = Two_env
module L = Layout

let i2c_dev () = let d, log, _ = Test_spi_i2c.i2c_target ~addr:0x50 ~stretch:0 in d, log
let kind = H.kind_name

(* names and log lines of a pair *)
let where (p : Pair.t) loc = (List.nth_exn p.spec.locs loc).name

(* start a pair with coverage, push [tx], run [n] clocks with [dev] outside; print what the coverage memory holds of the edges taken *)
let run_pair ?cov_wait ?halt_both ?(prep = fun (_ : H.t) -> ()) ?(recover = 0, 0) ?(lead = 0) ?(tx = []) ~dev ~n (p : Pair.t) =
  let t = H.create () in
  E.load ?cov_wait ?halt_both t p;
  H.clear_coverage t;
  prep t;
  let h = t.i.host in
  H.set h.recover_loc (fst recover);
  H.set h.recover_loc_b (snd recover);
  H.set h.cover_en 1;
  t.device <- dev;
  H.cycles t (8 + lead);
  E.start t p;
  let q = ref tx and taken = ref 0 and log = ref [] in
  for k = 1 to n do
    (match !q with
     | x :: r when k > 40 && not (H.getb t.o.status.tx_full) -> H.set h.tx_push 1; H.set h.tx_data x; q := r
     | _ -> H.set h.tx_push 0);
    H.set h.vlog_pop (Bool.to_int (not (H.getb t.o.status.vlog_empty)));
    if not (H.getb t.o.status.vlog_empty) then log := H.get t.o.status.vlog_data :: !log;
    H.cycle t;
    if H.getb t.o.status.taken then Int.incr taken
  done;
  H.set h.tx_push 0;
  H.set h.vlog_pop 0;
  let running = H.getb t.o.status.running, H.getb t.o.status.running_b in
  let sum, hit, all, lost, full = E.coverage t p in
  t, !taken, running, sum, hit, all, lost, full, List.rev_map !log ~f:(fun w -> { H.ts = H.log_time t w; loc = H.log_loc t w; kind = (w lsr 8) land 3; pins = w land 255 })
;;

(* ---- the demo pairs ---- *)

let check_spi = Pair.side ~role:L.Role.check (Checkers.spi ~cs:0 ~sck:1 ~mosi:2 ~miso:3 ~half:4 ~tmax:400 ())

(* an outside I2C controller, quarter [q] in clocks: write a pointer, read 3 bytes, then a write of 2 *)
let outside_i2c ~addr ~q () =
  let module I = Test_table_devices.I2c in
  let ack _ = () and got _ = () in
  let one = I.start q @ List.concat_map [ addr * 2; 0x10 ] ~f:(I.send q ~ack) @ I.start q @ I.send q ~ack ((addr * 2) + 1) @ I.recv q ~got 0 @ I.recv q ~got 0 @ I.recv q ~got 1 @ I.stop q in
  let steps = ref ((3, 60, ignore) :: (one @ I.start q @ List.concat_map [ addr * 2; 0x20; 0xAA; 0x55 ] ~f:(I.send q ~ack) @ I.stop q)) and k = ref 0 in
  fun ~out ~oe ->
    match !steps with
    | [] -> I.mix 3 ~out ~oe
    | (v, len, _) :: r -> Int.incr k; if !k >= len then (k := 0; steps := r); I.mix v ~out ~oe
;;

let uart_line ~n data =
  let bits = Array.of_list (List.concat_map data ~f:(fun b -> (0 :: List.init 8 ~f:(fun j -> (b lsr j) land 1)) @ [ 1 ])) in
  let k = ref (-500) in
  fun () -> Int.incr k; if !k < 0 || !k / n >= Array.length bits then 1 else bits.(!k / n)
;;

let table t =
  Table_env.fill t ~base:0xC00 (List.init 256 ~f:(fun k -> k * 7 land 255));
  Table_env.set_table t ~base:0xC00 ~size:256;
  H.set t.i.host.open_drain 3
;;

let demo name ?prep ?tx ?recover ~dev ~n p =
  List.iter [ false; true ] ~f:(fun cov_wait ->
    let t, taken, running, sum, hit, all, lost, full, log = run_pair ~cov_wait ?prep ?tx ?recover ~dev:(dev ()) ~n p in
    if full then failwith "a coverage counter is full: the sums say nothing";
    if sum.(0) + sum.(1) + lost <> taken then failwith (Printf.sprintf "edges taken %d, in the memory %d, lost %d" taken (sum.(0) + sum.(1)) lost);
    if not (fst running && snd running) then failwith "a context halted";
    if H.getb t.o.status.own_err then failwith "own_err";
    printf "%s, cov_wait %d: %d coverage updates lost of %d; edges covered A %d of %d, B %d of %d; violations %d\n" name (Bool.to_int cov_wait) lost taken hit.(0)
      all.(0) hit.(1) all.(1) (List.length log))
;;

let od (t : H.t) = H.set t.i.host.open_drain 3
let i2c_bytes = [ 0xA0; 0x00; 0x12; 0xFF; 0x55 ]

(* a quarter of an SCL period in turns: 25 is 200 kHz, 13 is 385 kHz *)
let i2c_ctrl q = Pair.side (Protocols.i2c_controller_write ~scl:0 ~sda:1 ~q)
(* the Fast-mode limits of UM10204 Rev. 7.0 table 11 in turns of 50 ns: tLOW 1.3 us; tHIGH, tHD;STA, tSU;STA, tSU;STO 0.6 us; [valid]: tVD;DAT, tVD;ACK 0.9 us *)
let i2c_check ?valid () = Pair.side ~role:L.Role.check (Checkers.i2c ?valid ~scl:0 ~sda:1 ~tlow:26 ~thigh:12 ~tmax:400 ())

let%expect_test "demo pair 1: I2C controller and I2C checker, 385 kHz" =
  demo "I2C controller + checker" ~prep:od ~tx:i2c_bytes ~dev:(fun () -> fst (i2c_dev ())) ~n:7500 (E.join (i2c_ctrl 13) (i2c_check ()));
  [%expect {|
    I2C controller + checker, cov_wait 0: 0 coverage updates lost of 261; edges covered A 14 of 15, B 13 of 14; violations 0
    I2C controller + checker, cov_wait 1: 0 coverage updates lost of 261; edges covered A 14 of 15, B 13 of 14; violations 0
    |}]
;;

let%expect_test "demo pair 2: SPI controller and SPI checker, 2.5 MHz" =
  demo "SPI controller + checker" ~tx:[ 0x9F; 0; 0xA5; 0x7E; 1; 0xFF ] ~dev:(fun () -> Test_two_faults.spi_dev ()) ~n:1500
    (E.join (Pair.side (Protocols.spi_controller_mode ~cpol:0 ~cpha:0 ~cs:0 ~sck:1 ~mosi:2 ~miso:3 ~hp:4)) check_spi);
  [%expect {|
    SPI controller + checker, cov_wait 0: 35 coverage updates lost of 246; edges covered A 6 of 7, B 5 of 5; violations 0
    SPI controller + checker, cov_wait 1: 0 coverage updates lost of 246; edges covered A 7 of 7, B 5 of 5; violations 0
    |}]
;;

let device kind = Pair.side ~address:0x50 ~host:(Devices.i2c_memory_host ~lanes:0 ()) (Devices.i2c_memory ~lanes:0 ~scl:0 ~sda:1 kind)

let%expect_test "demo pair 3: I2C EEPROM from the table and I2C checker, outside controller at 400 kHz" =
  demo "EEPROM + checker" ~prep:table ~dev:(outside_i2c ~addr:0x50 ~q:25) ~n:11000 (E.join (device `Eeprom) (i2c_check ()));
  [%expect {|
    EEPROM + checker, cov_wait 0: 105 coverage updates lost of 357; edges covered A 12 of 24, B 13 of 14; violations 0
    EEPROM + checker, cov_wait 1: 0 coverage updates lost of 357; edges covered A 19 of 24, B 14 of 14; violations 0
    |}]
;;

let%expect_test "demo pair 4: I2C controller and UART receiver on other pins, 115200 baud" =
  demo "I2C controller + UART" ~prep:od ~tx:i2c_bytes ~n:16000
    ~dev:(fun () -> let i = fst (i2c_dev ()) and u = uart_line ~n:347 [ 0x55; 0; 0xFF; 0xA5 ] in fun ~out ~oe -> i ~out ~oe land 0xFB lor (u () lsl 2))
    (E.join (i2c_ctrl 13) (Pair.side ~role:L.Role.check (Checkers.uart ~pin:2 ~n:173 ~tol:43)));
  [%expect {|
    I2C controller + UART, cov_wait 0: 3 coverage updates lost of 203; edges covered A 14 of 15, B 5 of 5; violations 0
    I2C controller + UART, cov_wait 1: 0 coverage updates lost of 203; edges covered A 14 of 15, B 5 of 5; violations 0
    |}]
;;

let%expect_test "demo pair 5: I2C sensor from the table and I2C checker, outside controller at 400 kHz" =
  demo "sensor + checker" ~prep:table ~dev:(outside_i2c ~addr:0x50 ~q:25) ~n:11000 (E.join (device `Registers) (i2c_check ()));
  [%expect {|
    sensor + checker, cov_wait 0: 107 coverage updates lost of 361; edges covered A 13 of 26, B 13 of 14; violations 0
    sensor + checker, cov_wait 1: 0 coverage updates lost of 361; edges covered A 21 of 26, B 14 of 14; violations 0
    |}]
;;

(* ---- a controller spec in Check is no checker (rule 9a) ---- *)

let%expect_test "a controller spec in Check does not check the bus" =
  (* the owner's test of 2026-12-26: SCL never moves; SDA is low only while the spec looks for an ACK. 3 bytes, 0 violations *)
  let spec = Protocols.i2c_controller_write ~scl:0 ~sda:1 ~q:25 in
  let names = Array.of_list (List.map spec.locs ~f:(fun l -> l.name)) in
  let t = H.create () and at = ref 0 in
  t.device <- (fun ~out:_ ~oe:_ -> if String.equal names.(!at) "ack_hi" then 0xFD else 0xFF);
  H.load t spec;
  H.push_tx t [ 0xA0; 0x55; 0x12 ];
  H.start t ~role:L.Role.check ();
  let been = ref [] and viol = ref 0 in
  for _ = 1 to 8000 do
    H.cycle t;
    let now = H.get t.o.status.cur_loc in
    if H.getb t.o.status.viol then Int.incr viol;
    if now <> !at then been := names.(now) :: !been;
    at := now
  done;
  let n s = List.count !been ~f:(String.equal s) in
  printf "SCL never moves: %d violations, %d bits, %d ACKs, %d STOP\n" !viol (n "b_hi") (n "ack_hi") (n "stop_done");
  [%expect {| SCL never moves: 0 violations, 24 bits, 3 ACKs, 1 STOP |}];
  List.iter (Spec.unconfirmed spec) ~f:(fun (_, l) -> printf "%s\n" l);
  [%expect {|
    i2c_ctrl_write: location idle edge 0 sets pin 1 to 0 and no edge confirms it before the pin's next change: in Check this spec does not check pin 1 there
    i2c_ctrl_write: location start edge 0 sets pin 0 to 0 and no edge confirms it before the pin's next change: in Check this spec does not check pin 0 there
    i2c_ctrl_write: location b_lo edge 0 sends on or releases pin 1 and no edge confirms it before the pin's next change: in Check this spec does not check pin 1 there
    i2c_ctrl_write: location b_hi edge 0 sets pin 0 to 0 and no edge confirms it before the pin's next change: in Check this spec does not check pin 0 there
    i2c_ctrl_write: location b_hi edge 1 sets pin 0 to 0 and no edge confirms it before the pin's next change: in Check this spec does not check pin 0 there
    i2c_ctrl_write: location ack_lo edge 0 sets pin 1 to 1 and no edge confirms it before the pin's next change: in Check this spec does not check pin 1 there
    i2c_ctrl_write: location ack_hi edge 0 sets pin 0 to 0 and no edge confirms it before the pin's next change: in Check this spec does not check pin 0 there
    i2c_ctrl_write: location ack_hi edge 1 sets pin 0 to 0 and no edge confirms it before the pin's next change: in Check this spec does not check pin 0 there
    i2c_ctrl_write: location stop_lo edge 0 sets pin 1 to 0 and no edge confirms it before the pin's next change: in Check this spec does not check pin 1 there
    i2c_ctrl_write: location stop_hi edge 0 sets pin 1 to 1 and no edge confirms it before the pin's next change: in Check this spec does not check pin 1 there
    i2c_ctrl_write: the entry of location nack sets pin 0 to 0 and no edge confirms it before the pin's next change: in Check this spec does not check pin 0 there
    |}]
;;

let%expect_test "the warning for a spec that does not read back the pins it changes" =
  (* the smallest cases, one property each *)
  let two name a b = { name; locs = [ loc "x" [ edge ~goto:"y" (always |> after 9) a ]; loc "y" [ b ] ] } in
  let low = nop |> set 0 false and back = nop |> set 0 true in
  List.iter
    [ two "confirmed by the next edge" low (edge ~goto:"x" (always |> pin_lo 0 |> after 9) nop)
    ; two "tested at the wrong level" low (edge ~goto:"x" (always |> pin_hi 0 |> after 9) nop)
    ; two "another pin tested" low (edge ~goto:"x" (always |> pin_lo 1 |> after 9) nop)
    ; two "changed again first" low (edge ~goto:"x" (always |> after 9) back)
    ; two "never tested, never changed again" low (edge ~goto:"y" (always |> changes 3) nop)
    ; two "a bit sent, then read" (nop |> send_bit 0) (edge ~goto:"x" (always |> pin_hi 0 |> after 9) nop)
    ; two "released, then read" (nop |> release 0) (edge ~goto:"x" (always |> pin_hi 0 |> after 9) nop)
    ; { name = "one of two ways out is blind"
      ; locs = [ loc "x" [ edge ~goto:"y" (always |> after 9) low ]; loc "y" [ edge ~goto:"x" (always |> falls 0) nop; edge ~goto:"x" (always |> after 9) nop ] ] }
    ; { name = "an entry action"; locs = [ loc "x" ~entry:low [ edge ~goto:"y" (always |> after 9) nop ]; loc "y" [ edge ~goto:"x" (always |> after 9) nop ] ] }
    ; { name = "confirmed two locations on"
      ; locs = [ loc "x" [ edge ~goto:"y" (always |> after 9) low ]; loc "y" [ edge ~goto:"z" (always |> after 9) nop ]; loc "z" [ edge ~goto:"x" (always |> falls 0) nop ] ] }
    ]
    ~f:(fun s -> printf "%s: %d\n" s.name (List.length (Spec.unconfirmed s)));
  [%expect {|
    confirmed by the next edge: 0
    tested at the wrong level: 1
    another pin tested: 1
    changed again first: 2
    never tested, never changed again: 1
    a bit sent, then read: 0
    released, then read: 0
    one of two ways out is blind: 1
    an entry action: 1
    confirmed two locations on: 0
    |}];
  (* the listening checkers change no pin *)
  List.iter [ (i2c_check ()).spec; check_spi.spec; Checkers.uart ~pin:2 ~n:173 ~tol:43 ] ~f:(fun s -> printf "%s: %d\n" s.name (List.length (Spec.unconfirmed s)));
  [%expect {|
    i2c_check: 0
    spi_check: 0
    uart_check: 0
    |}];
  (* the images for one context *)
  let drives (s : Spec.t) = List.exists (Spec.all_actions s) ~f:(fun (_, _, a) -> a.drive_mask <> 0 || Option.is_some a.tx_pin) in
  let blind, rest = List.partition_tf (Images.all ()) ~f:(fun i -> not (List.is_empty (Spec.unconfirmed i.spec))) in
  let change, silent = List.partition_tf rest ~f:(fun i -> drives i.spec) in
  let show what l = printf "%d %s: %s\n" (List.length l) what (String.concat ~sep:" " (List.map l ~f:(fun (i : Images.t) -> i.name))) in
  show "warned" blind;
  show "change pins and confirm each change" change;
  show "change no pin" silent;
  [%expect {|
    32 warned: uart_tx qspi_read dht22 eth10_tx spi_lane i2c_eeprom i2c_sensor spi_flash onewire_sensor margin_uart margin_i2c margin_onewire uart_tx_115200 spi_ctrl_m0 spi_target_m0 spi_ctrl_m1 spi_target_m1 spi_ctrl_m2 spi_target_m2 spi_ctrl_m3 spi_target_m3 i2c_write_100k i2c_read_100k i2c_write_400k i2c_read_400k i2c_target can_tx_500k can_rx_500k can_uart usb_ls_tx jtag_host swd_host
    0 change pins and confirm each change:
    13 change no pin: timeout keep quadrature modbus_rx smbus lpc_monitor a429_monitor cec_monitor eth10_rx eth10_rx_v2 capture uart_rx_115200 usb_ls_rx
    |}];
  (* the joint compiler warns for a context in Check, not for one in Drive *)
  let clock role = Pair.side ~role { name = "clock"; locs = [ loc "h" [ edge ~goto:"l" (always |> after 20) (nop |> set 4 true |> reset 0) ]; loc "l" [ edge ~goto:"h" (always |> after 20) (nop |> set 4 false |> reset 0) ] ] } in
  let rest = Pair.side { name = "rest"; locs = [ loc "l" [] ] } in
  List.iter [ "Drive", L.Role.drive; "Check", L.Role.check ] ~f:(fun (n, r) -> printf "B in %s:\n%s" n (String.concat (List.map (E.join rest (clock r)).warnings ~f:(fun w -> w ^ "\n"))));
  [%expect {|
    B in Drive:
    B in Check:
    B: clock: location h edge 0 sets pin 4 to 1 and no edge confirms it before the pin's next change: in Check this spec does not check pin 4 there
    B: clock: location l edge 0 sets pin 4 to 0 and no edge confirms it before the pin's next change: in Check this spec does not check pin 4 there
    |}]
;;

(* ---- a device that breaks one timing rule ---- *)

let%expect_test "an I2C target whose ACK comes too late: B logs it, A finishes" =
  (* UM10204 Rev. 7.0 table 11: tVD;ACK at most 0.9 us in Fast-mode, from SCL falling to SDA valid: 36 clocks, 18 turns. SCL is low for 26 turns, 1.3 us.
     The target answers its address and the first two bytes in time and the third byte's ACK 1.1 us after SCL falls, still before SCL rises *)
  List.iter [ 0, 44; 1, 44; 0, 45; 0, 47 ] ~f:(fun (lead, delay) ->
    let q = 13 in
    let p = E.join (i2c_ctrl q) (i2c_check ~valid:18 ()) in
    let bus, log = i2c_dev () in
    let now = ref 0 and prev = ref 3 and falls = ref 0 and scl_fell = ref 0 and pad_fell = ref (-1) in
    let dev ~out ~oe =
      Int.incr now;
      let v = bus ~out ~oe in
      if !prev land 1 = 1 && v land 1 = 0 then (Int.incr falls; scl_fell := !now);
      (* the 27th fall of SCL begins the third byte's ACK *)
      let engine_low = lnot out land oe land 2 <> 0 in
      let v = if !falls = 27 && !now < !scl_fell + delay && not engine_low then v lor 2 else v in
      if !falls = 27 && !now >= !scl_fell + delay && !pad_fell < 0 && v land 2 = 0 then pad_fell := !now;
      prev := v;
      v
    in
    let created = ref None in
    let _, _, running, _, _, _, lost, _, vs =
      run_pair ~prep:(fun t -> od t; created := Some (H.get t.o.status.timestamp - !now)) ~lead ~tx:i2c_bytes ~recover:(index_of (i2c_ctrl q).spec "nack", 0) ~dev ~n:7500 p in
    ignore (created : int option ref);
    let zero = Option.value_exn !created in
    printf "ACK %d clocks after SCL, start phase %d: bus %s; running %b %b; %d coverage updates lost; log:%s\n" delay lead (String.concat ~sep:" " (log ())) (fst running) (snd running) lost
      (String.concat (List.map vs ~f:(fun v -> Printf.sprintf " %s in %s, %d clocks after the pin" (kind v.kind) (where p v.loc) (v.ts - zero - !pad_fell)))));
  [%expect {|
    ACK 44 clocks after SCL, start phase 0: bus START A:a0+ 00+ 12+ ff+ 55+ STOP; running true true; 0 coverage updates lost; log: UNEXPECTED in b:ack_lo, 1 clocks after the pin
    ACK 44 clocks after SCL, start phase 1: bus START A:a0+ 00+ 12+ ff+ 55+ STOP; running true true; 0 coverage updates lost; log: UNEXPECTED in b:ack_lo, 1 clocks after the pin
    ACK 45 clocks after SCL, start phase 0: bus START A:a0+ 00+ 12+ ff+ 55+ STOP; running true true; 0 coverage updates lost; log: UNEXPECTED in b:ack_lo, 2 clocks after the pin
    ACK 47 clocks after SCL, start phase 0: bus START A:a0+ 00+ 12+ ff+ 55+ STOP; running true true; 0 coverage updates lost; log: UNEXPECTED in b:ack_lo, 2 clocks after the pin
    |}]
;;

(* ---- short pulses (rule 2b) ---- *)

let%expect_test "short pulses: what each context sees" =
  let count name = { name; locs = [ loc "l" [ edge ~goto:"l" (always |> changes 3) nop ] ] } in
  let p = E.join (Pair.side (count "a")) (Pair.side ~role:L.Role.check (count "b")) in
  List.iter [ 1; 2; 3 ] ~f:(fun width ->
    List.iter [ 0; 1 ] ~f:(fun phase ->
      let k = ref 0 in
      let dev ~out:_ ~oe:_ =
        Int.incr k;
        let c = !k - 60 - phase in
        (* 20 pulses, 40 clocks apart *)
        if c >= 0 && c < 800 && c % 40 < width then 0xF7 else 0xFF
      in
      let _, _, _, sum, _, _, lost, _, _ = run_pair ~dev ~n:1000 p in
      printf "20 pulses of %d clock%s, phase %d: A sees %d changes, B %d (lost updates %d)\n" width (if width = 1 then "" else "s") phase sum.(0) sum.(1) lost));
  [%expect {|
    20 pulses of 1 clock, phase 0: A sees 0 changes, B 40 (lost updates 0)
    20 pulses of 1 clock, phase 1: A sees 40 changes, B 0 (lost updates 0)
    20 pulses of 2 clocks, phase 0: A sees 40 changes, B 40 (lost updates 0)
    20 pulses of 2 clocks, phase 1: A sees 40 changes, B 40 (lost updates 0)
    20 pulses of 3 clocks, phase 0: A sees 40 changes, B 40 (lost updates 0)
    20 pulses of 3 clocks, phase 1: A sees 40 changes, B 40 (lost updates 0)
    |}]
;;

(* ---- both in Stress (rule 2c) ---- *)

let%expect_test "both contexts in Stress: not the same choices" =
  let s name = { name; locs = [ loc "l" [ edge ~stress:L.Stress.random ~goto:"l" (always |> window 0 200) (nop |> reset 0) ] ] } in
  let p = E.join (Pair.side ~role:L.Role.stress (s "a")) (Pair.side ~role:L.Role.stress (s "b")) in
  let t = H.create () in
  E.load t p;
  H.set t.i.host.stress_mode_b (H.get t.i.host.stress_mode);
  E.start t p;
  let n = 40_000 in
  let fires = Array.create ~len:(n + 1) false in
  H.cycles t 30;
  for k = 0 to n - 1 do H.cycle t; fires.(k) <- H.getb t.o.status.taken done;
  let of_ctx c = List.filter (List.range 0 (n - 2)) ~f:(fun k -> k land 1 = c && fires.(k)) in
  let a = of_ctx 0 and b = of_ctx 1 in
  let together = List.count a ~f:(fun k -> fires.(k + 1)) and before = List.count b ~f:(fun k -> fires.(k + 1)) in
  let fair l = List.length l > 1000 && List.length l < 1500 in
  (* two independent draws of 1 in 16: 1 in 16 of a context's 1250 is 78; shared bits would give half, 600 *)
  printf "each fires about once in 16 of its turns: %b %b; the other in the next clock in less than one of 10: %b %b\n" (fair a) (fair b) (together * 10 < List.length a)
    (before * 10 < List.length b);
  [%expect {| each fires about once in 16 of its turns: true true; the other in the next clock in less than one of 10: true true |}]
;;

(* ---- halt, stop, start (rules 12 to 15a) ---- *)

(* a lane that sends (0) or receives (1) at 16 clocks a bit for ever, shown on or read from [pin] *)
let lane_cfg ~dir ~pin : int L.Lane_cfg.t =
  { dir; div_int = 16; div_frac = 0; clk_pin_en = 0; clk_pin = 0; clk_edge = 0; code = 0; stuff = 0; stuff_len = 1; poly = 0; init = 0; crc_width = 0; crc_inv = 0
  ; sync = 0; sync_mask = 0; data_pin = pin; lsb_first = 0; readback = 0; frame_bits = 0xFFFF; skip = 0; len_en = 0; len_pos = 0; len_max = 0; crc_resid = 0
  ; ck_en = 0; cpol = 0; cpha = 0; samp_lane = 0; samp_dly = 0; align = 0 }
;;

(* starts lane [l]; [stop_at]: a TIMEOUT halts it then *)
let with_lane name l ?stop_at () =
  { name
  ; locs =
      [ loc "go" ~entry:(if l = 0 then nop |> set 4 true else nop) [ edge ~goto:"run" always (nop |> lane (L.Lane_cmd.go l) |> reset 0) ]
      ; loc "run" ?inv:(Option.map stop_at ~f:(fun n -> 0, n)) [ edge ~goto:"run" (always |> after 20 |> changes 7) (nop |> reset 0) ]
      ]
  }
;;

let%expect_test "a halt resets the halted context's lanes and no other's" =
  let mode (t : H.t) l = Sexp.to_string (Lane_model.sexp_of_mode t.model.lanes.(l).mode) in
  List.iter [ `A, false; `B, false; `A, true ] ~f:(fun (who, halt_both) ->
    let stop_at c = if Poly.equal c who then Some 100 else None in
    let a = Pair.side ~lane_pins:[ 4, 0 ] (with_lane "a" 0 ?stop_at:(stop_at `A) ()) and b = Pair.side ~rx_lanes:[ 1 ] (with_lane "b" 1 ?stop_at:(stop_at `B) ()) in
    let p = E.join a b in
    let t = H.create () in
    E.load ~halt_both t p;
    let h = t.i.host in
    L.Lane_cfg.iter2 h.lane0 (lane_cfg ~dir:0 ~pin:4) ~f:H.set;
    L.Lane_cfg.iter2 h.lane1 (lane_cfg ~dir:1 ~pin:5) ~f:H.set;
    H.set h.pin_src (1 lsl 12);
    (* a clock of both levels, so that the pin moves while the lane runs *)
    H.push_tx t (List.init 24 ~f:(fun _ -> 0x55));
    t.device <- (fun ~out ~oe -> H.pullups ~out ~oe land 0xDF lor (((t.cycle / 40) land 1) lsl 5));
    let level = ref 1 and last_move = ref 0 in
    t.trace <- Some (fun v -> (* pin 4 *) let v = (v lsr 4) land 1 in if v <> !level then (level := v; last_move := t.cycle));
    E.start t p;
    H.cycles t 80;
    let before = mode t 0 ^ "/" ^ mode t 1 in
    let halted () = if Poly.equal who `A then H.getb t.o.status.halted_viol else H.getb t.o.status.halted_viol_b in
    H.run_until ~limit:1000 t halted;
    let at = t.cycle in
    H.cycles t 3;
    let after = mode t 0 ^ "/" ^ mode t 1 in
    let left = Queue.length t.model.tx_fifo and got = Queue.length t.model.rx_fifo in
    H.cycles t 400;
    printf "%s halts%s: lanes %s before, %s after; pin 4 moves on: %b; running %b %b; TX bytes %s; RX bytes arrive after the halt: %b; own_err %b\n"
      (if Poly.equal who `A then "A" else "B") (if halt_both then ", halt_both" else "") before after (!last_move > at + 5)
      (H.getb t.o.status.running) (H.getb t.o.status.running_b)
      (if Queue.length t.model.tx_fifo = left then "stay" else "go on being sent")
      (Queue.length t.model.rx_fifo > got) (H.getb t.o.status.own_err));
  [%expect {|
    A halts: lanes Run/Run before, Idle/Run after; pin 4 moves on: false; running false true; TX bytes stay; RX bytes arrive after the halt: true; own_err false
    B halts: lanes Run/Run before, Run/Idle after; pin 4 moves on: true; running true false; TX bytes go on being sent; RX bytes arrive after the halt: false; own_err false
    A halts, halt_both: lanes Run/Run before, Idle/Idle after; pin 4 moves on: false; running false false; TX bytes stay; RX bytes arrive after the halt: false; own_err false
    |}]
;;

let%expect_test "outputs: ENTRY follows A, VIOL either context, IRQ the chip" =
  (* A stays in one location; B changes location at 40 clocks and times out later. Then the same with the two specs swapped *)
  let quiet = { name = "quiet"; locs = [ loc "l" [ edge ~goto:"l" (always |> changes 3) nop ] ] } in
  let busy =
    { name = "busy"
    ; locs = [ loc "one" [ edge ~goto:"two" (always |> at 20) (nop |> reset 0) ]; loc "two" ~inv:(0, 30) ~policy:L.Policy.halt [ edge ~goto:"two" (always |> changes 3) nop ] ]
    }
  in
  List.iter [ "B", quiet, busy; "A", busy, quiet ] ~f:(fun (who, a, b) ->
    let p = E.join (Pair.side a) (Pair.side b) in
    let t = H.create () in
    E.load t p;
    E.start t p;
    let st = t.o.status in
    H.cycles t 16;
    let entry = ref 0 and entry_b = ref 0 and viol = ref 0 and irq0 = H.getb st.irq in
    let count r s = if H.getb s then Int.incr r in
    for _ = 1 to 150 do
      H.cycle t;
      count entry st.in_entry;
      count entry_b st.in_entry_b;
      count viol st.viol
    done;
    printf "%s changes location and halts: ENTRY high %d clocks (B's own flag %d), VIOL %d, IRQ %b before and %b after\n" who !entry !entry_b !viol irq0 (H.getb st.irq));
  [%expect {|
    B changes location and halts: ENTRY high 0 clocks (B's own flag 6), VIOL 1, IRQ false before and true after
    A changes location and halts: ENTRY high 6 clocks (B's own flag 0), VIOL 1, IRQ false before and true after
    |}]
;;

let%expect_test "a coverage update that waits when everything stops is still written" =
  (* A and B take an edge on the same pin change, so B's update waits behind A's; the stop comes just then *)
  let s name = { name; locs = [ loc "l" ~inv:(0, 300) [ edge ~goto:"l" (always |> changes 3) nop ] ] } in
  let p = E.join (Pair.side ~role:L.Role.check (s "a")) (Pair.side ~role:L.Role.check (s "b")) in
  let t = H.create () in
  E.load t p;
  H.clear_coverage t;
  H.set t.i.host.cover_en 1;
  let v = ref 0xFF in
  t.device <- (fun ~out:_ ~oe:_ -> !v);
  E.start t p;
  H.cycles t 50;
  v := 0xF7;
  H.run_until ~limit:20 t (fun () -> Option.is_some t.model.cov_waiting);
  H.pulse t t.i.host.stop 1;
  let waiting = Option.is_some t.model.cov_waiting || Option.is_some t.model.s1 in
  let sum, _, _, lost, _ = E.coverage t p in
  printf "on its way at the stop: %b; A's edge counted %d, B's %d, lost %d\n" waiting sum.(0) sum.(1) lost;
  [%expect {| on its way at the stop: true; A's edge counted 1, B's 1, lost 0 |}]
;;

let%expect_test "start: both together, refused as a whole; stop stops both" =
  let s name = { name; locs = [ loc "x" [ edge ~goto:"y" always nop ]; loc "y" [] ] } in
  let p = E.join (Pair.side (s "a")) (Pair.side (s "b")) in
  let t = H.create () in
  E.load t p;
  let st = t.o.status and h = t.i.host in
  let show what = printf "%s: running %b %b, at %d and %d, refused %b (cause %d)\n" what (H.getb st.running) (H.getb st.running_b) (H.get st.cur_loc) (H.get st.cur_loc_b)
    (H.getb st.host_err) (H.get st.host_err_cause) in
  List.iter [ "B's start location", 2, 0; "B's recover location", 0, 2 ] ~f:(fun (what, l, r) ->
    H.set h.start_loc_b l;
    H.set h.recover_loc_b r;
    E.start t p;
    H.cycles t 4;
    show (what ^ " outside the store");
    H.pulse t h.err_clear 1);
  H.set h.start_loc_b 0;
  H.set h.recover_loc_b 1;
  (* a start in either turn: A begins in its next turn, B a clock later *)
  List.iter [ 0; 1 ] ~f:(fun turn ->
    while t.model.turn <> turn do H.cycle t done;
    let from = t.cycle in
    E.start t p;
    let first c = while not (c ()) do H.cycle t done; t.cycle - from in
    let a = first (fun () -> H.getb st.running) in
    let b = first (fun () -> H.getb st.running_b) in
    printf "start with the last turn %s: A runs after %d clocks, B after %d\n" (if turn = 0 then "A's" else "B's") a b;
    H.cycles t 40;
    show "later";
    H.pulse t h.stop 1;
    H.cycles t 2;
    show "stopped");
  [%expect {|
    B's start location outside the store: running false false, at 0 and 0, refused true (cause 4)
    B's recover location outside the store: running false false, at 0 and 0, refused true (cause 4)
    start with the last turn A's: A runs after 2 clocks, B after 3
    later: running true true, at 1 and 1, refused false (cause 0)
    stopped: running false false, at 1 and 1, refused false (cause 0)
    start with the last turn B's: A runs after 1 clocks, B after 2
    later: running true true, at 1 and 1, refused false (cause 0)
    stopped: running false false, at 1 and 1, refused false (cause 0)
    |}]
;;

(* ---- use without ownership (rules 5, 8 and 9), round the compiler's back ---- *)

let%expect_test "flags of a part are seen by its owner alone" =
  (* the owner works until the flag is 1 and goes to "hit"; the other context only waits for the same flag (rule 8) *)
  let owner name f work = { name; locs = [ loc "go" [ edge ~goto:"l" always (snd work) ]; loc "l" ([ edge ~goto:"hit" (always |> flag f) nop ] @ fst work); loc "hit" [] ] } in
  let other name f = { name; locs = [ loc "l" [ edge ~goto:"hit" (always |> flag f) nop ]; loc "hit" [] ] } in
  let push = [ edge ~goto:"l" (always |> after 10) (nop |> rx L.Rx_op.push |> reset 0) ], nop in
  List.iter
    [ "rx_full", L.Flag.rx_full, push; "lane 0 done", L.Flag.lane_done 0, ([], nop |> lane (L.Lane_cmd.go 0)); "crc_good", L.Flag.crc_good, push ]
    ~f:(fun (what, f, work) ->
      List.iter [ `A; `B ] ~f:(fun who ->
        List.iter [ 0; 1 ] ~f:(fun role ->
          let t = H.create () in
          let o = owner "o" f work and x = other "x" f in
          let a, b = if Poly.equal who `A then o, x else x, o in
          let start_b = List.length a.locs in
          Table_env.load ~check:false ~start_b t { name = "x"; locs = (Pair.rename "a:" a).locs @ (Pair.rename "b:" b).locs } Host.default;
          let h = t.i.host in
          H.set h.dual 1;
          H.set h.owners (if Poly.equal who `A then 0 else 63);
          H.set h.start_loc_b 0;
          H.set h.recover_loc_b 0;
          H.set h.role_b role;
          H.set h.crc_cfg (if f = L.Flag.crc_good then 1 else 0);
          L.Lane_cfg.iter2 h.lane0 (lane_cfg ~dir:0 ~pin:4) ~f:H.set;
          H.set h.lane0.frame_bits 8;
          H.cycles t 2;
          H.push_tx t [ 0x11 ];
          H.start t ~role ();
          H.cycles t 2000;
          let at_a = H.get t.o.status.cur_loc = start_b - 1 and at_b = H.get t.o.status.cur_loc_b = List.length b.locs - 1 in
          let mine, others = if Poly.equal who `A then at_a, at_b else at_b, at_a in
          printf "%s, %s owns it, %s: the owner sees it %b, the other %b\n" what (if Poly.equal who `A then "A" else "B") (if role = 0 then "Drive" else "Check") mine others)));
  [%expect {|
    rx_full, A owns it, Drive: the owner sees it true, the other false
    rx_full, A owns it, Check: the owner sees it true, the other false
    rx_full, B owns it, Drive: the owner sees it true, the other false
    rx_full, B owns it, Check: the owner sees it true, the other false
    lane 0 done, A owns it, Drive: the owner sees it true, the other false
    lane 0 done, A owns it, Check: the owner sees it true, the other false
    lane 0 done, B owns it, Drive: the owner sees it true, the other false
    lane 0 done, B owns it, Check: the owner sees it true, the other false
    crc_good, A owns it, Drive: the owner sees it true, the other false
    crc_good, A owns it, Check: the owner sees it true, the other false
    crc_good, B owns it, Drive: the owner sees it true, the other false
    crc_good, B owns it, Check: the owner sees it true, the other false
    |}]
;;

let%expect_test "own_err names the context and the part; Check and Drive differ" =
  let one name action = { name; locs = [ loc "l" [ edge ~goto:"m" (always |> after 10) action ]; loc "m" [] ] } in
  let rest = { name = "rest"; locs = [ loc "l" [] ] } in
  let uses =
    [ "sets a pin", nop |> set 0 false; "sends a bit", nop |> send_bit 0; "loads", nop |> tx L.Tx_op.load; "pushes", nop |> rx L.Rx_op.push
    ; "GO lane 0", nop |> lane (L.Lane_cmd.go 0); "END lane 1", nop |> lane (L.Lane_cmd.end_ 1); "resets the lanes", nop |> lane L.Lane_cmd.reset
    ; "table home", nop |> tbl_home; "table store", nop |> tbl_store; "table load", nop |> tbl_load ]
  in
  let show own owners role user (what, action) =
    let t = H.create () in
    let a, b = if user = 0 then one "u" action, rest else rest, one "u" action in
    let spec = { name = "x"; locs = (Pair.rename "a:" a).locs @ (Pair.rename "b:" b).locs } in
    let start_b = List.length a.locs in
    Table_env.load ~check:false ~start_b t spec Host.default;
    let h = t.i.host in
    Table_env.set_table t ~base:0xC00 ~size:256;
    H.set h.dual 1; H.set h.own own; H.set h.owners owners; H.set h.role_b role; H.set h.start_loc_b 0; H.set h.recover_loc_b 0;
    H.cycles t 2;
    H.push_tx t [ 0x11 ];
    H.start t ~role ();
    H.cycles t 60;
    let st = t.o.status in
    let r = if H.getb st.own_err then (let v = H.get st.own_err_what in Printf.sprintf "%s part %d" (if v lsr 3 = 0 then "A" else "B") (v land 7)) else "-" in
    H.pulse t h.err_clear 1;
    H.cycle t;
    if H.getb st.own_err then failwith "err_clear does not clear own_err";
    ignore what;
    r, Queue.length t.model.tx_fifo, Queue.length t.model.rx_fifo, H.get st.drops
  in
  List.iter uses ~f:(fun u ->
    let f own owners role user = let r, _, _, _ = show own owners role user u in r in
    printf "%-17s A without: Drive %s, Check %s; B without: Drive %s, Check %s; owners: %s %s\n" (fst u) (f 0xFF 63 0 0) (f 0xFF 63 1 0) (f 0 0 0 1) (f 0 0 1 1) (f 0 0 0 0) (f 0xFF 63 0 1));
  let _, tx, _, _ = show 0 0 0 1 ("", nop |> tx L.Tx_op.load) and _, _, rx, drops = show 0 0 0 1 ("", nop |> rx L.Rx_op.push) in
  printf "a load without the TX FIFO takes %d bytes; a push without the RX FIFO leaves %d bytes, drop counters %d\n" (1 - tx) rx drops;
  [%expect {|
    sets a pin        A without: Drive A part 0, Check -; B without: Drive B part 0, Check -; owners: - -
    sends a bit       A without: Drive A part 0, Check -; B without: Drive B part 0, Check -; owners: - -
    loads             A without: Drive A part 1, Check A part 1; B without: Drive B part 1, Check B part 1; owners: - -
    pushes            A without: Drive A part 2, Check -; B without: Drive B part 2, Check -; owners: - -
    GO lane 0         A without: Drive A part 3, Check A part 3; B without: Drive B part 3, Check B part 3; owners: - -
    END lane 1        A without: Drive A part 4, Check A part 4; B without: Drive B part 4, Check B part 4; owners: - -
    resets the lanes  A without: Drive A part 3, Check A part 3; B without: Drive B part 3, Check B part 3; owners: - -
    table home        A without: Drive A part 5, Check A part 5; B without: Drive B part 5, Check B part 5; owners: - -
    table store       A without: Drive A part 5, Check A part 5; B without: Drive B part 5, Check B part 5; owners: - -
    table load        A without: Drive A part 5, Check A part 5; B without: Drive B part 5, Check B part 5; owners: - -
    a load without the TX FIFO takes 0 bytes; a push without the RX FIFO leaves 0 bytes, drop counters 0
    |}]
;;

(* ---- the joint compiler (rules 7, 9, 10, 11, 21, 24) ---- *)

let refusals ?own ?owners what a b =
  match Pair.join ?own ?owners a b with
  | Ok p -> printf "%s: accepted, own 0x%02x, owners 0x%02x, B from location %d\n" what p.own p.owners p.start_b
  | Error e -> printf "%s: refused\n%s" what (String.concat (List.map e ~f:(fun l -> "    " ^ l ^ "\n")))
;;

let%expect_test "the joint compiler refuses real conflicts only, and names them" =
  let q = 13 in
  let uart ?role ?(pin = 2) () = Pair.side ?role (Protocols.uart_rx ~pin ~n:173) in
  refusals "controller and checker" (i2c_ctrl q) (i2c_check ());
  refusals "two UART receivers" (uart ()) (uart ~pin:3 ());
  refusals "a receiver and a receiver in Check" (uart ()) (uart ~role:L.Role.check ~pin:3 ());
  let counts host = Pair.side ~host ~role:L.Role.check { name = "c"; locs = [ loc "l" [ edge ~goto:"l" (always |> rises 0) (nop |> cnt 3) ] ] } in
  let d = Host.default in
  refusals "cnt_b 8 and 9, both used" (counts d) (counts { d with cnt_b = 9 });
  refusals "cnt_a 7 and 9, not used" (counts d) (counts { d with cnt_a = 9 });
  (* a setting only one of them uses is that one's, whether A or B *)
  let merged a b = (E.join a b).host.cnt_b in
  let none cnt_b = Pair.side ~host:{ d with cnt_b } ~role:L.Role.check { name = "n"; locs = [ loc "l" [] ] } in
  let nine = counts { d with cnt_b = 9 } in
  printf "cnt_b 9 used by A alone, B's record says 5: %d; by B alone, A's says 5: %d\n" (merged nine (none 5)) (merged (none 5) nine);
  let address a = Pair.side ~address:a ~role:L.Role.check { name = "t"; locs = [ loc "l" [ edge ~goto:"l" (always |> rises 0 |> flag L.Flag.addr_match) nop ] ] } in
  refusals "two I2C addresses" (address 0x50) (address 0x51);
  let ctrl = i2c_ctrl q in
  refusals "the controller in Check as A" { ctrl with role = L.Role.check } ctrl;
  refusals "the controller in Check as B" ctrl { ctrl with role = L.Role.check };
  refusals "the controller in Drive twice" ctrl ctrl;
  refusals ~own:0 ~owners:0 "B drives A's pin" (uart ()) (Pair.side { name = "p"; locs = [ loc "l" [ edge ~goto:"l" (always |> after 50) (nop |> set 4 true) ] ] });
  let l0 ?(strobe = []) ?(role = 0) l = Pair.side ~role ~strobe { name = "l"; locs = [ loc "l" [ edge ~goto:"l" (always |> after 50 |> flag (L.Flag.lane_done l)) (nop |> lane (L.Lane_cmd.go l)) ] ] } in
  refusals ~own:0 ~owners:0b1000 "lane 1 without its FIFO, on A's strobe" (l0 0) (l0 ~strobe:[ 1, 0 ] 1);
  refusals ~own:0 ~owners:0 "a flag of A's lane, in Check" (uart ()) (l0 ~role:L.Role.check 0);
  let reads what g a = refusals ~own:0 ~owners:0 what (uart ()) (Pair.side ~role:L.Role.check { name = "r"; locs = [ loc "l" [ edge ~goto:"l" g a ] ] }) in
  reads "tx_empty of A's FIFO, in Check" (always |> after 50 |> flag L.Flag.tx_empty) (nop |> reset 0);
  reads "a load from A's FIFO, in Check" (always |> after 50) (nop |> tx L.Tx_op.load |> reset 0);
  let long n = Pair.side { name = "long"; locs = List.init n ~f:(fun k -> loc (Int.to_string k) []) } in
  refusals "40 and 24 locations" (long 40) (long 24);
  refusals "40 and 25 locations" (long 40) (long 25);
  let close w = Pair.side ~host:{ d with tbl = true; pkt_lanes = 0 } { name = "t"; locs = [ loc "l" [ edge ~goto:"l" (always |> after w) (nop |> tbl_store |> reset 0) ] ] } in
  refusals "a store every 10 turns" (close 9) (long 1);
  refusals "a store every 9 turns" (close 8) (long 1);
  [%expect {|
    controller and checker: accepted, own 0x00, owners 0x00, B from location 13
    two UART receivers: refused
        B uses the RX FIFO and does not own it
    a receiver and a receiver in Check: accepted, own 0x00, owners 0x00, B from location 3
    cnt_b 8 and 9, both used: refused
        both specs use cnt_b: A needs 8, B needs 9
    cnt_a 7 and 9, not used: accepted, own 0x00, owners 0x00, B from location 1
    cnt_b 9 used by A alone, B's record says 5: 9; by B alone, A's says 5: 9
    two I2C addresses: refused
        both specs use address: A needs 80, B needs 81
    the controller in Check as A: refused
        B uses the TX FIFO and does not own it
    the controller in Check as B: refused
        B uses the TX FIFO and does not own it
    the controller in Drive twice: refused
        B drives pins it does not own: 0x03
        B uses the TX FIFO and does not own it
    B drives A's pin: refused
        B drives pins it does not own: 0x10
    lane 1 without its FIFO, on A's strobe: refused
        B uses the TX FIFO and does not own it
        lane 1 samples on lane 0's strobe and they have different owners
    a flag of A's lane, in Check: refused
        B uses the TX FIFO and does not own it
        B uses lane 0 and does not own it
    tx_empty of A's FIFO, in Check: refused
        B uses the TX FIFO and does not own it
    a load from A's FIFO, in Check: refused
        B uses the TX FIFO and does not own it
    40 and 24 locations: accepted, own 0x00, owners 0x00, B from location 40
    40 and 25 locations: accepted, own 0x00, owners 0x00, B from location 40
    a store every 10 turns: accepted, own 0x00, owners 0x00, B from location 1
    a store every 9 turns: refused
        A: ("table operations too close"
     (errs
      ("t: location l edge 0 can fire 9 cycles after a start at location l: a table operation needs 10 (0 packet lanes)"
       "t: location l edge 0 can fire 9 cycles after location l edge 0: a table operation needs 10 (0 packet lanes)")))
    |}]
;;

let%expect_test "the warning for two edges on two turns in a row" =
  let names gap = List.filter_map (Images.all ()) ~f:(fun i -> match Spec.fires_twice ~gap i.spec with [] -> None | l -> Some (i.name, List.length l)) in
  let show l = String.concat ~sep:" " (List.map l ~f:(fun (n, k) -> Printf.sprintf "%s:%d" n k)) in
  let engine = names 2 and all = names 1 in
  printf "of %d images, by the engine alone: %s\nonly if pins change on two turns in a row: %s\n" (List.length (Images.all ())) (show engine)
    (show (List.filter all ~f:(fun (n, _) -> not (List.Assoc.mem engine n ~equal:String.equal))));
  let p a b = (E.join a b).warnings in
  let demo = [ i2c_ctrl 13, i2c_check (); device `Eeprom, i2c_check (); device `Registers, i2c_check (); i2c_ctrl 13, Pair.side ~role:L.Role.check (Checkers.uart ~pin:2 ~n:173 ~tol:43) ] in
  let slow (s : Pair.side) = { s with gap = 2 } in
  List.iter demo ~f:(fun (a, b) -> List.iter (p (slow a) (slow b)) ~f:(printf "%s\n"));
  (match Spec.fires_twice (Checkers.spi ~cs:0 ~sck:1 ~mosi:2 ~miso:3 ~half:0 ~tmax:400 ()) with w :: _ -> printf "%s\n" w | [] -> printf "none\n");
  (* without a stated gap the joint compiler gives the warning, with the context's name *)
  let fast (s : Pair.side) = { s with gap = 1 } in
  let w = p (fast (device `Eeprom)) (fast (i2c_check ())) in
  printf "EEPROM and checker, gap not stated: %d warnings for A, %d for B; the first: %s\n" (List.count w ~f:(String.is_prefix ~prefix:"A: "))
    (List.count w ~f:(String.is_prefix ~prefix:"B: ")) (List.hd_exn w);
  [%expect {|
    of 45 images, by the engine alone: lpc_monitor:6 eth10_tx:1 eth10_rx:2 spi_flash:9 can_uart:2
    only if pins change on two turns in a row: keep:2 quadrature:8 modbus_rx:1 a429_monitor:4 cec_monitor:1 eth10_rx_v2:6 i2c_eeprom:18 i2c_sensor:20 onewire_sensor:2 spi_target_m0:11 spi_target_m1:8 spi_target_m2:11 spi_target_m3:8 i2c_target:15 can_tx_500k:1
    spi_check: location xfer takes edge 0 and can take edge 0 one turn later (only if pins 0x02 change on two turns in a row: state the shortest time between changes to rule it out): a coverage update can be lost
    EEPROM and checker, gap not stated: 18 warnings for A, 6 for B; the first: A: i2c_eeprom: location addr takes edge 1 and can take edge 0 one turn later (only if pins 0x02 change on two turns in a row: state the shortest time between changes to rule it out): a coverage update can be lost
    |}]
;;

(* ---- loader and host port (rules 19, 21, 24a) ---- *)

let%expect_test "the least distance between two table operations, one context and two" =
  (* one operation again and again, n + 1 turns apart; the smallest distance the compiler takes. ENGINE.md, Two contexts, rule 24: 6/7, 10/12, 18/22;
     Data table, rule 23: 7/8, 13/14, 25/25 *)
  let ok ~contexts ~lanes op n =
    let locs = [ loc "s" [ edge ~goto:"l" (always |> after 200) (nop |> reset 0) ]; loc "l" [ edge ~goto:"l" (always |> after n) (nop |> op |> reset 0) ] ] in
    (* a start counts as a store: its messages would hide the smaller distance after a load *)
    not (List.exists (Spec.table_spacing ~contexts ~lanes { name = "again"; locs }) ~f:(fun e -> not (String.is_substring e ~substring:"after a start")))
  in
  let least ~contexts ~lanes op = 1 + List.find_exn (List.range 1 60) ~f:(ok ~contexts ~lanes op) in
  List.iter [ 1; 2 ] ~f:(fun contexts ->
    List.iter [ 0; 1; 2 ] ~f:(fun lanes ->
      printf "%d context%s, %d packet lanes: %d after a load, %d after a store\n" contexts (if contexts = 1 then "" else "s") lanes (least ~contexts ~lanes tbl_load) (least ~contexts ~lanes tbl_store)));
  [%expect {|
    1 context, 0 packet lanes: 7 after a load, 12 after a store
    1 context, 1 packet lanes: 17 after a load, 22 after a store
    1 context, 2 packet lanes: 31 after a load, 36 after a store
    2 contexts, 0 packet lanes: 6 after a load, 10 after a store
    2 contexts, 1 packet lanes: 11 after a load, 15 after a store
    2 contexts, 2 packet lanes: 16 after a load, 20 after a store
    |}]
;;

let%expect_test "an image runs only with the number of contexts it was compiled for; settings and status over the host port" =
  let module S = Spi_host in
  let t = S.create () in
  let tr = S.frame t in
  let csr a = List.hd_exn (S.read t ~space:S.Space.csr ~addr:a 1) in
  let show what r = printf "%s: %s\n" what (match r with Ok () -> "Ok" | Error e -> e) in
  let one = Loader.of_spec (Protocols.uart_tx ~pin:0 ~n:16 ()) in
  let p = E.join (i2c_ctrl 13) (i2c_check ()) in
  let two = Pair.image p in
  printf "header bytes 12 to 19: one context %s, two %s\n" (String.concat ~sep:" " (List.map (List.sub one.header ~pos:12 ~len:8) ~f:Int.to_string)) (String.concat ~sep:" " (List.map (List.sub two.header ~pos:12 ~len:8) ~f:Int.to_string));
  show "two-context image, dual 0" (Loader.load tr two);
  show "set two contexts" (Loader.set_contexts tr ~dual:true ~role_b:p.role_b ~own:p.own ~owners:p.owners);
  show "one-context image, dual 1" (Loader.load tr one);
  let mark k v (i : Loader.image) = { i with header = List.mapi i.header ~f:(fun j b -> if j = k then v else b) } in
  show "no mark" (Loader.load tr (mark 13 0 two));
  show "mark and table rule disagree" (Loader.load tr (mark 14 0 two));
  show "B from past the end" (Loader.load tr (mark 15 60 two));
  show "two-context image, dual 1" (Loader.load tr two);
  printf "cov_wait came with dual: CSR 0x50 = %02x; own %02x, owners %02x\n" (csr 0x50) (csr 0x51) (csr 0x52);
  show "start" (Loader.start_checked ~packet_lanes:0 tr two);
  S.ticks t 40;
  printf "status byte %02x, B's status %02x, B at %d (its first location is %d), own_err %02x\n" (csr 0x13 land 0 lor S.status t) (csr 0x55) (csr 0x56) p.start_b (csr 0x57);
  S.write t ~space:S.Space.csr ~addr:0x51 [ 0xFF ];
  printf "own written while running: reads %02x, host_err cause %d\n" (csr 0x51) (csr 6 land 7);
  S.write t ~space:S.Space.csr ~addr:0x50 [ 0x00 ];
  printf "mode written while running: reads %02x, host_err cause %d\n" (csr 0x50) (csr 6 land 7);
  S.stop t;
  show "one context, wait bit off" (Loader.set_contexts tr ~dual:false);
  printf "CSR 0x50 = %02x\n" (csr 0x50);
  show "start of the two-context image, dual 0" (Loader.start_checked ~packet_lanes:0 tr two);
  show "one-context image, dual 0" (Loader.load tr one);
  show "two contexts without the wait bit, if told so" (Loader.set_contexts tr ~cov_wait:false ~dual:true);
  printf "CSR 0x50 = %02x\n" (csr 0x50);
  [%expect {|
    header bytes 12 to 19: one context 3 1 32 3 0 0 0 0, two 23 2 48 13 13 8 0 0
    two-context image, dual 0: the image was compiled for 2 contexts, the chip is set to 1
    set two contexts: Ok
    one-context image, dual 1: the image was compiled for 1 context, the chip is set to 2
    no mark: header byte 13 is 0: the image does not say for how many contexts it was compiled
    mark and table rule disagree: header bytes 13 to 19 do not agree: 2 contexts, table rule 0x00, main records 13, context B 8 from 13, stress 0x00, 0
    B from past the end: context A's records end at record 75, context B starts at 13
    two-context image, dual 1: Ok
    cov_wait came with dual: CSR 0x50 = a1; own 00, owners 00
    start: Ok
    status byte 80, B's status a0, B at 0 (its first location is 13), own_err 00
    own written while running: reads 00, host_err cause 1
    mode written while running: reads a1, host_err cause 1
    one context, wait bit off: Ok
    CSR 0x50 = 00
    start of the two-context image, dual 0: the image was compiled for 2 contexts, the chip is set to 1
    one-context image, dual 0: Ok
    two contexts without the wait bit, if told so: Ok
    CSR 0x50 = 80
    |}]
;;

(* ---- the start of a packet (rule 26a) ---- *)

let%expect_test "a packet's first bit: how much later with two contexts" =
  (* clocks from the turn that gives GO to the lane's first bit, over every phase between GO and the other context's changes of location (12 clocks apart, as
     often as it can) and the other lane's bytes (32 clocks apart, as often as they can) *)
  let range ~dual ~lane:l ~busy_b ~other ~stay =
    let go = nop |> lane (L.Lane_cmd.go l) in
    let first = nop |> lane (L.Lane_cmd.go (1 - l)) in
    let a =
      { name = "a"
      ; locs =
          [ loc "z" [ edge ~goto:"go" (always |> after 1) ((if other then first else nop) |> reset 0) ]
          ; loc "go" ~policy:L.Policy.continue [ edge ~goto:(if stay then "go" else "run") (always |> changes 7) go ]; loc "run" []
          ]
      }
    in
    let b = if busy_b then { name = "b"; locs = [ loc "x" [ edge ~goto:"y" always nop ]; loc "y" [ edge ~goto:"x" always nop ] ] } else { name = "b"; locs = [ loc "x" []; loc "y" [] ] } in
    let t = H.create () in
    let spec = { name = "x"; locs = (Pair.rename "a:" a).locs @ (Pair.rename "b:" b).locs } in
    Table_env.load ~check:false ~start_b:(if dual then 3 else 0) t spec Host.default;
    let h = t.i.host in
    H.set h.dual (Bool.to_int dual); H.set h.start_loc_b 0; H.set h.recover_loc_b 0;
    List.iter [ h.lane0, h.pkt0, 0x800; h.lane1, h.pkt1, 0xA00 ] ~f:(fun (cfg, pkt, base) ->
      L.Lane_cfg.iter2 cfg { (lane_cfg ~dir:0 ~pin:4) with div_int = 4 } ~f:H.set;
      H.set pkt.start base; H.set pkt.len 64; H.set pkt.en 1);
    let pin = ref 0x80 in
    t.device <- (fun ~out:_ ~oe:_ -> 0x7F lor !pin);
    (* pin 7 gives GO, [phase] clocks after the start *)
    let one phase =
      H.pulse t h.stop 1;
      H.cycles t 6;
      H.start t ();
      let k = ref 0 and limit = ref 400 and told = ref (-1) and ran = ref (-1) in
      while !ran < 0 && !limit > 0 do
        Int.decr limit;
        Int.incr k;
        if !k = phase then pin := !pin lxor 0x80;
        H.cycle t;
        if !told < 0 && t.model.pkt_on.(l) then told := t.cycle;
        if !told >= 0 && (match t.model.lanes.(l).mode with Run -> true | _ -> false) then ran := t.cycle
      done;
      if !ran < 0 then failwith "the lane did not start";
      !ran - !told
    in
    let l = List.map (List.range 60 (if other then 156 else 84)) ~f:one in
    Printf.sprintf "%d to %d" (List.reduce_exn l ~f:min) (List.reduce_exn l ~f:max) in
  List.iter [ 0; 1 ] ~f:(fun l ->
    List.iter [ false; true ] ~f:(fun other ->
      let f ~dual ~busy_b ~stay = range ~dual ~lane:l ~busy_b ~other ~stay in
      printf "lane %d, the other lane %s: one context %s (%s in the same location); two contexts, B still %s, B busy %s (%s in the same location)\n" l (if other then "sends" else "is off")
        (f ~dual:false ~busy_b:false ~stay:false) (f ~dual:false ~busy_b:false ~stay:true) (f ~dual:true ~busy_b:false ~stay:false) (f ~dual:true ~busy_b:true ~stay:false)
        (f ~dual:true ~busy_b:true ~stay:true)));
  [%expect {|
    lane 0, the other lane is off: one context 5 to 5 (3 to 3 in the same location); two contexts, B still 3 to 3, B busy 3 to 7 (3 to 4 in the same location)
    lane 0, the other lane sends: one context 5 to 5 (3 to 3 in the same location); two contexts, B still 3 to 3, B busy 3 to 7 (3 to 4 in the same location)
    lane 1, the other lane is off: one context 5 to 5 (3 to 3 in the same location); two contexts, B still 3 to 3, B busy 3 to 7 (3 to 4 in the same location)
    lane 1, the other lane sends: one context 5 to 6 (3 to 4 in the same location); two contexts, B still 3 to 3, B busy 3 to 8 (3 to 6 in the same location)
    |}]
;;

let%expect_test "starting a driving spec in Check warns from the image alone" =
  let show what i ~role ~role_b = printf "%s: %s\n" what (match Loader.blind_warnings i ~role ~role_b with [] -> "no warning" | l -> String.concat ~sep:" | " l) in
  let drive = L.Role.drive and check = L.Role.check in
  let one s = Loader.of_spec s in
  let w = one (i2c_ctrl 13).spec and c = one (i2c_check ()).spec in
  show "controller in Drive" w ~role:drive ~role_b:check;
  show "controller in Check" w ~role:check ~role_b:drive;
  show "checker in Check" c ~role:check ~role_b:check;
  let p = Pair.image (E.join (i2c_ctrl 13) (i2c_check ())) in
  show "the pair, B in Check" p ~role:drive ~role_b:check;
  show "the pair, both in Check" p ~role:check ~role_b:check;
  let q = Pair.image (E.join (i2c_check ()) (Pair.side (Protocols.uart_tx ~pin:2 ~n:173 ()))) in
  show "a driving spec as B in Check" q ~role:check ~role_b:check;
  [%expect {|
    controller in Drive: no warning
    controller in Check: in the Check role this spec does not check every pin it changes: it goes on by its own timers there (compile it to see where)
    checker in Check: no warning
    the pair, B in Check: no warning
    the pair, both in Check: A: in the Check role this spec does not check every pin it changes: it goes on by its own timers there (compile it to see where)
    a driving spec as B in Check: B: in the Check role this spec does not check every pin it changes: it goes on by its own timers there (compile it to see where)
    |}]
;;

let%expect_test "F1.9: a pair has 128 records at most, main and overflow together" =
  (* [n] locations in a ring, the first [o] with a third edge and so an overflow record *)
  let spec name n o =
    let to_ k = Printf.sprintf "l%d" (k % n) in
    { name; locs = List.init n ~f:(fun k ->
        loc (to_ k)
          (edge ~goto:(to_ (k + 1)) (always |> at 20) (nop |> reset 0)
           :: (if k < o then [ edge ~goto:(to_ (k + 1)) (always |> at 30) (nop |> reset 0); edge ~goto:(to_ (k + 1)) (always |> at 40) (nop |> reset 0) ] else []))) }
  in
  List.iter [ (60, 4), (60, 4); (60, 4), (60, 5); (40, 24), (40, 24); (40, 25), (40, 24) ] ~f:(fun ((na, oa), (nb, ob)) ->
    printf "%d + %d and %d + %d: %s\n" na oa nb ob
      (match Pair.join (Pair.side (spec "a" na oa)) (Pair.side (spec "b" nb ob)) with
       | Ok p -> Printf.sprintf "accepted, B from record %d" (List.nth_exn (Pair.image p).header 16)
       | Error e -> "refused: " ^ String.concat ~sep:"; " e));
  [%expect {|
    60 + 4 and 60 + 4: accepted, B from record 64
    60 + 4 and 60 + 5: refused: 64 + 65 = 129 records, the chip has 128
    40 + 24 and 40 + 24: accepted, B from record 64
    40 + 25 and 40 + 24: refused: 65 + 64 = 129 records, the chip has 128
    |}]
;;

(* ---- F3: what the joint compiler says about other inputs, outputs and wires ---- *)

let%expect_test "F3: the joint compiler: wires, outputs, one source per logical pin" =
  let one name ops = { name; locs = [ loc "l" [ edge ~goto:"w" (always |> after 9) nop ]; compute "w" ops ~goto:"l" ] } in
  let quiet = Pair.side { name = "quiet"; locs = [ loc "l" [] ] } in
  let wire v = Pair.side (one "w" [ Op.mov Wires (Const v) ]) in
  let show what ?own ?wire_own a b =
    match Pair.join ?own ?wire_own a b with
    | Ok p ->
      printf "%s: accepted, own 0x%02x, alt %02x %02x, out_sel %04x, wire_own %d\n" what p.own p.pins.alt_a p.pins.alt_b p.pins.out_sel p.pins.wire_own;
      List.iter p.warnings ~f:(printf "    warning: %s\n")
    | Error e -> printf "%s: refused\n%s" what (String.concat (List.map e ~f:(fun l -> "    " ^ l ^ "\n")))
  in
  show "A sets wire 0, B wires 1 and 2" (wire 1) (wire 6);
  show "both set wire 1" (wire 3) (wire 2);
  show "a constant 0 for the other's wire" ~wire_own:2 (wire 1) (wire 2);
  show "told that B owns all" ~wire_own:7 (wire 1) quiet;
  show "an and with a constant of its own bits" ~wire_own:6 (Pair.side (one "w" [ Op.and_ Wires (R 0) (Const 1) ])) quiet;
  show "an and with another's bit" ~wire_own:6 (Pair.side (one "w" [ Op.and_ Wires (R 0) (Const 3) ])) quiet;
  show "a register" ~wire_own:6 (Pair.side (one "w" [ Op.mov Wires (R 0) ])) quiet;
  let drives ?alt ?outputs ?lane_pins p = Pair.side ?alt ?outputs ?lane_pins { name = "d"; locs = [ loc "l" ~entry:(nop |> set p true) [] ] } in
  let reads p = Pair.side { name = "r"; locs = [ loc "l" [ edge ~goto:"l" (always |> rises p) nop ] ] } in
  show "A shows pin 0 and B reads uio[0]" (drives ~outputs:[ 4, 0 ] 0) (reads 0);
  show "the same with uio[0] kept by A" ~own:0 (drives ~outputs:[ 4, 0 ] 0) (reads 0);
  show "both drive pin 0, A on uo[4]" (drives ~outputs:[ 4, 0 ] 0) (drives 0);
  show "the same, A's from lane 0" (drives ~outputs:[ 4, 0 ] ~lane_pins:[ 0, 0 ] 0) (drives 0);
  show "both on uio[0]" (drives 0) (drives 0);
  show "one output for two" (drives ~outputs:[ 4, 0 ] 0) (drives ~outputs:[ 4, 1 ] 1);
  show "pin 4 on an output" (drives ~outputs:[ 4, 4 ] 4) quiet;
  show "a pin that is released" (Pair.side ~outputs:[ 4, 0 ] { name = "z"; locs = [ loc "l" ~entry:(nop |> release 0) [] ] }) quiet;
  [%expect {|
    A sets wire 0, B wires 1 and 2: accepted, own 0x00, alt 00 00, out_sel 0000, wire_own 6
    both set wire 1: refused
        B: w operation 0 sets a wire it does not own: 0x2
    a constant 0 for the other's wire: accepted, own 0x00, alt 00 00, out_sel 0000, wire_own 2
    told that B owns all: refused
        A: w operation 0 sets a wire it does not own: 0x1
    an and with a constant of its own bits: accepted, own 0x00, alt 00 00, out_sel 0000, wire_own 6
    an and with another's bit: accepted, own 0x00, alt 00 00, out_sel 0000, wire_own 6
        warning: A: w operation 0: the bits it writes to wires it does not own (0x2) are not known; they are ignored
    a register: accepted, own 0x00, alt 00 00, out_sel 0000, wire_own 6
        warning: A: w operation 0: the bits it writes to wires it does not own (0x6) are not known; they are ignored
    A shows pin 0 and B reads uio[0]: accepted, own 0x01, alt 00 00, out_sel 0008, wire_own 0
        warning: B: r: location l takes edge 0 and can take edge 0 one turn later (only if pins 0x01 change on two turns in a row: state the shortest time between changes to rule it out): a coverage update can be lost
    the same with uio[0] kept by A: accepted, own 0x00, alt 00 00, out_sel 0008, wire_own 0
        warning: B: r: location l takes edge 0 and can take edge 0 one turn later (only if pins 0x01 change on two turns in a row: state the shortest time between changes to rule it out): a coverage update can be lost
        warning: A owns uio pins 0x01 and drives them besides the outputs that show them; the other context reads them
    both drive pin 0, A on uo[4]: accepted, own 0x01, alt 00 00, out_sel 0008, wire_own 0
    the same, A's from lane 0: refused
        logical pin 0 has one source for both: A needs lane 0, B needs the engine
    both on uio[0]: refused
        B drives pins it does not own: 0x01
    one output for two: refused
        uo[4] shows two pins
    pin 4 on an output: refused
        uo[4] cannot show logical pin 4
    a pin that is released: accepted, own 0x01, alt 00 00, out_sel 0008, wire_own 0
        warning: A: releases pin 0, and uo[4] shows it: a released pin is 1 there
    |}]
;;
