open! Base
open! Stdio
open Spex
module H = Harness

(* ---------------- SPI ---------------- *)

let cs, sck, mosi, miso = 0, 1, 2, 3
let bitv v p = (v lsr p) land 1

(* An SPI mode-0 target: samples MOSI on SCK rise, shifts MISO on SCK fall,
   replies with [replies] one byte per transfer. Also records SCK half periods. *)
let spi_target replies =
  let replies = ref replies in
  let cur = ref 0 in
  let rx = ref 0 in
  let nbits = ref 0 in
  let got = ref [] in
  let prev_cs = ref 1 in
  let prev_sck = ref 0 in
  let miso_v = ref 0 in
  let last_sck_edge = ref (-1) in
  let half_periods = ref [] in
  let now = ref 0 in
  let load () =
    (match !replies with
     | r :: rest ->
       cur := r;
       replies := rest
     | [] -> cur := 0);
    nbits := 0;
    rx := 0;
    miso_v := bitv !cur 7
  in
  let device ~out ~oe =
    Int.incr now;
    let lv p = H.pin_level ~out ~oe p in
    let c = lv cs
    and k = lv sck in
    if !prev_cs = 1 && c = 0 then load ();
    if c = 0 && k <> !prev_sck
    then (
      if !last_sck_edge >= 0 then half_periods := (!now - !last_sck_edge) :: !half_periods;
      last_sck_edge := !now);
    if c = 0 && !prev_sck = 0 && k = 1
    then (
      rx := ((!rx lsl 1) lor lv mosi) land 0xFF;
      Int.incr nbits;
      if !nbits = 8
      then (
        got := !rx :: !got;
        nbits := 0))
    else if c = 0 && !prev_sck = 1 && k = 0
    then (
      if !nbits = 0 then load () else miso_v := bitv !cur (7 - !nbits));
    if c = 1 then last_sck_edge := -1;
    prev_cs := c;
    prev_sck := k;
    let lines = H.pullups ~out ~oe in
    lines land lnot (1 lsl miso) lor (!miso_v lsl miso)
  in
  device, (fun () -> List.rev !got), fun () -> !half_periods
;;

let%expect_test "SPI controller mode 0, 2.5 MHz SCK from 40 MHz" =
  let t = H.create () in
  let hp = 8 in
  H.load t (Protocols.spi_controller ~cs ~sck ~mosi ~miso ~hp);
  let device, got, halves = spi_target [ 0xC3; 0x5A; 0x01; 0x80 ] in
  t.device <- device;
  H.start t ();
  H.push_tx t [ 0x9F; 0x00; 0xA5; 0x7E ];
  H.run_until t (fun () -> H.getb t.o.status.tx_empty && H.get t.o.status.cur_loc = 0 && t.cycle > 500);
  H.cycles t 20;
  let pr l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x")) in
  printf "target received (MOSI): %s\n" (pr (got ()));
  printf "controller received (MISO): %s\n" (pr (H.drain_rx t));
  let groups = List.sort (halves ()) ~compare |> List.group ~break:( <> ) in
  printf "SCK half periods (cycles x count): %s\n"
    (List.map groups ~f:(fun g -> Printf.sprintf "%d x %d" (List.hd_exn g) (List.length g))
     |> String.concat ~sep:", ");
  printf "CS high at end: %d\n" (H.pin_level ~out:(H.get t.o.pins_out) ~oe:(H.get t.o.pins_oe) cs);
  [%expect {|
    target received (MOSI): 9f 00 a5 7e
    controller received (MISO): c3 5a 01 80
    SCK half periods (cycles x count): 8 x 60, 24 x 3
    CS high at end: 1
    |}]
;;

(* ---- SPI controller, all four modes ----
   The target below is written from the mode table, not from the spec:
     mode  CPOL CPHA  SCK idle  MOSI changes                         MISO sampled
       0     0   0    low       before the first rise, then on falls   rise
       1     0   1    low       rise                                   fall
       2     1   0    high      before the first fall, then on rises   fall
       3     1   1    high      fall                                   rise
   So the target samples MOSI on the sampling edge and changes MISO on the other one (CPHA 0:
   first bit at CS fall), [delay] cycles after it sees that edge. *)

type wire =
  { got : int list (* bytes the target read on MOSI *)
  ; pulses : int list (* SCK pulses in each CS-low window *)
  ; halves : int list (* cycles between SCK edges inside a byte *)
  ; gaps : int list (* cycles from a byte's last edge to the next byte's first *)
  ; idle_ok : bool (* SCK at its idle level whenever CS is high, fell or rose *)
  ; lead : int list (* CS fall to the first edge *)
  ; lag : int list (* the last edge to CS rise *)
  ; setup : int (* smallest MOSI-change to sampling-edge time *)
  ; hold : int (* smallest sampling-edge to MOSI-change time *)
  }

let spi_mode_target ~mode ~delay replies =
  let cpol = mode / 2
  and cpha = mode % 2 in
  let replies = ref replies
  and cur = ref 0
  and sent = ref 0
  and rx = ref 0
  and nbits = ref 0
  and got = ref []
  and pulses = ref []
  and halves = ref []
  and gaps = ref []
  and lead = ref []
  and lag = ref []
  and setup = ref Int.max_value
  and hold = ref Int.max_value
  and idle_ok = ref true
  and edges = ref 0
  and now = ref 0
  and prev_cs = ref 1
  and prev_sck = ref cpol
  and prev_mosi = ref 0
  and last_edge = ref 0
  and cs_fell = ref 0
  and last_mosi = ref 0
  and last_sample = ref None
  and miso_v = ref 0
  and due = ref [] in
  (* the next bit of the reply, on a changing edge *)
  let present () =
    if !sent % 8 = 0
    then (
      match !replies with
      | r :: rest ->
        cur := r;
        replies := rest
      | [] -> cur := 0);
    due := !due @ [ !now + delay, bitv !cur (7 - (!sent % 8)) ];
    Int.incr sent
  in
  let device ~out ~oe =
    Int.incr now;
    let lv p = H.pin_level ~out ~oe p in
    let c = lv cs
    and k = lv sck
    and m = lv mosi in
    (* before the first CS-low window the controller may not have driven SCK yet *)
    (* from the first transfer on: before it the pins are not yet driven *)
    if (!cs_fell > 0 || !prev_cs <> c) && (c = 1 || !prev_cs <> c) && k <> cpol then idle_ok := false;
    if !prev_cs = 1 && c = 0
    then (
      cs_fell := !now;
      edges := 0;
      nbits := 0;
      sent := 0;
      last_sample := None;
      if cpha = 0 then present ());
    if c = 0 && m <> !prev_mosi
    then (
      last_mosi := !now;
      Option.iter !last_sample ~f:(fun s -> hold := min !hold (!now - s));
      last_sample := None);
    if c = 0 && k <> !prev_sck
    then (
      if !edges = 0 then lead := (!now - !cs_fell) :: !lead
      else if !edges % 16 = 0 then gaps := (!now - !last_edge) :: !gaps
      else halves := (!now - !last_edge) :: !halves;
      last_edge := !now;
      Int.incr edges;
      let leading = k <> cpol in
      if Bool.equal leading (cpha = 0)
      then (
        (* the sampling edge *)
        setup := min !setup (!now - !last_mosi);
        last_sample := Some !now;
        rx := ((!rx lsl 1) lor m) land 0xFF;
        Int.incr nbits;
        if !nbits % 8 = 0 then got := !rx :: !got)
      else present () (* CPHA 0: the eighth trailing edge already shows the next byte's bit *));
    if !prev_cs = 0 && c = 1
    then (
      pulses := (!edges / 2) :: !pulses;
      lag := (!now - !last_edge) :: !lag);
    prev_cs := c;
    prev_sck := k;
    prev_mosi := m;
    (match !due with
     | (at, v) :: rest when !now >= at ->
       miso_v := v;
       due := rest
     | _ -> ());
    let lines = H.pullups ~out ~oe in
    lines land lnot (1 lsl miso) lor (!miso_v lsl miso)
  in
  let result () =
    { got = List.rev !got
    ; pulses = List.rev !pulses
    ; halves = !halves
    ; gaps = !gaps
    ; idle_ok = !idle_ok
    ; lead = !lead
    ; lag = !lag
    ; setup = !setup
    ; hold = !hold
    }
  in
  device, result
;;

let mode_tx = [ 0x00; 0xFF; 0xA5; 0x01 ]
let mode_rx = [ 0xA5; 0x01; 0x00; 0xFF ]

(* one transfer of [mode_tx]; the host's RX bytes, what the target saw, violations *)
let run_mode ?(delay = 0) ~mode ~hp () =
  let t = H.create () in
  H.load t (Protocols.spi_controller_mode ~cpol:(mode / 2) ~cpha:(mode % 2) ~cs ~sck ~mosi ~miso ~hp);
  let device, result = spi_mode_target ~mode ~delay mode_rx in
  t.device <- device;
  H.push_tx t mode_tx;
  H.start t ();
  H.cycles t ((8 * List.length mode_tx * 2 * (hp + 8)) + 200);
  H.drain_rx t, result (), List.length (H.drain_vlog t)
;;

let mode_ok (rx, w, viol) =
  List.equal ( = ) rx mode_rx && List.equal ( = ) w.got mode_tx && viol = 0
  && List.equal ( = ) w.pulses [ 8 * List.length mode_tx ] && w.idle_ok
;;

let spread l =
  List.sort l ~compare
  |> List.group ~break:( <> )
  |> List.map ~f:(fun g -> Printf.sprintf "%d x %d" (List.hd_exn g) (List.length g))
  |> String.concat ~sep:", "
;;

let%expect_test "SPI controller, modes 0 to 3, 1 MHz and hp 8" =
  List.iter [ 20; 8 ] ~f:(fun hp ->
    for mode = 0 to 3 do
      let rx, w, viol = run_mode ~mode ~hp () in
      let pr l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x")) in
      printf
        "mode %d hp %d: MOSI %s, MISO %s, pulses %s, idle level ok %b, violations %d\n\
        \  half periods %s; byte gaps %s; CS lead %s, lag %s; MOSI setup %d, hold %d\n"
        mode hp (pr w.got) (pr rx) (spread w.pulses) w.idle_ok viol (spread w.halves) (spread w.gaps)
        (spread w.lead) (spread w.lag) w.setup w.hold
    done);
  [%expect {|
    mode 0 hp 20: MOSI 00 ff a5 01, MISO a5 01 00 ff, pulses 32 x 1, idle level ok true, violations 0
      half periods 20 x 60; byte gaps 32 x 3; CS lead 26 x 1, lag 25 x 1; MOSI setup 20, hold 20
    mode 1 hp 20: MOSI 00 ff a5 01, MISO a5 01 00 ff, pulses 32 x 1, idle level ok true, violations 0
      half periods 20 x 60; byte gaps 32 x 3; CS lead 20 x 1, lag 31 x 1; MOSI setup 20, hold 20
    mode 2 hp 20: MOSI 00 ff a5 01, MISO a5 01 00 ff, pulses 32 x 1, idle level ok true, violations 0
      half periods 20 x 60; byte gaps 32 x 3; CS lead 26 x 1, lag 25 x 1; MOSI setup 20, hold 20
    mode 3 hp 20: MOSI 00 ff a5 01, MISO a5 01 00 ff, pulses 32 x 1, idle level ok true, violations 0
      half periods 20 x 60; byte gaps 32 x 3; CS lead 20 x 1, lag 31 x 1; MOSI setup 20, hold 20
    mode 0 hp 8: MOSI 00 ff a5 01, MISO a5 01 00 ff, pulses 32 x 1, idle level ok true, violations 0
      half periods 8 x 60; byte gaps 20 x 3; CS lead 14 x 1, lag 13 x 1; MOSI setup 8, hold 8
    mode 1 hp 8: MOSI 00 ff a5 01, MISO a5 01 00 ff, pulses 32 x 1, idle level ok true, violations 0
      half periods 8 x 60; byte gaps 20 x 3; CS lead 8 x 1, lag 19 x 1; MOSI setup 8, hold 8
    mode 2 hp 8: MOSI 00 ff a5 01, MISO a5 01 00 ff, pulses 32 x 1, idle level ok true, violations 0
      half periods 8 x 60; byte gaps 20 x 3; CS lead 14 x 1, lag 13 x 1; MOSI setup 8, hold 8
    mode 3 hp 8: MOSI 00 ff a5 01, MISO a5 01 00 ff, pulses 32 x 1, idle level ok true, violations 0
      half periods 8 x 60; byte gaps 20 x 3; CS lead 8 x 1, lag 19 x 1; MOSI setup 8, hold 8
    |}]
;;

let%expect_test "SPI controller: every hp from 3 to 8, modes 0 to 3" =
  for mode = 0 to 3 do
    List.iter (List.range 3 9) ~f:(fun hp ->
      let ((_, w, _) as r) = run_mode ~mode ~hp () in
      printf "mode %d hp %d: %b, half periods %s\n" mode hp (mode_ok r) (spread w.halves))
  done;
  [%expect {|
    mode 0 hp 3: true, half periods 3 x 60
    mode 0 hp 4: true, half periods 4 x 60
    mode 0 hp 5: true, half periods 5 x 60
    mode 0 hp 6: true, half periods 6 x 60
    mode 0 hp 7: true, half periods 7 x 60
    mode 0 hp 8: true, half periods 8 x 60
    mode 1 hp 3: true, half periods 3 x 60
    mode 1 hp 4: true, half periods 4 x 60
    mode 1 hp 5: true, half periods 5 x 60
    mode 1 hp 6: true, half periods 6 x 60
    mode 1 hp 7: true, half periods 7 x 60
    mode 1 hp 8: true, half periods 8 x 60
    mode 2 hp 3: true, half periods 3 x 60
    mode 2 hp 4: true, half periods 4 x 60
    mode 2 hp 5: true, half periods 5 x 60
    mode 2 hp 6: true, half periods 6 x 60
    mode 2 hp 7: true, half periods 7 x 60
    mode 2 hp 8: true, half periods 8 x 60
    mode 3 hp 3: true, half periods 3 x 60
    mode 3 hp 4: true, half periods 4 x 60
    mode 3 hp 5: true, half periods 5 x 60
    mode 3 hp 6: true, half periods 6 x 60
    mode 3 hp 7: true, half periods 7 x 60
    mode 3 hp 8: true, half periods 8 x 60
    |}]
;;

let%expect_test "SPI controller: largest device delay on MISO, by hp" =
  List.iter [ 3; 4; 5; 6; 8; 12; 20 ] ~f:(fun hp ->
    let largest mode =
      let rec go d = if d <= 3 * hp && mode_ok (run_mode ~delay:d ~mode ~hp ()) then go (d + 1) else d - 1 in
      go 0
    in
    printf "hp %2d: modes 0 to 3: %d %d %d %d cycles\n" hp (largest 0) (largest 1) (largest 2) (largest 3));
  [%expect {|
    hp  3: modes 0 to 3: 0 0 0 0 cycles
    hp  4: modes 0 to 3: 1 1 1 1 cycles
    hp  5: modes 0 to 3: 2 2 2 2 cycles
    hp  6: modes 0 to 3: 3 3 3 3 cycles
    hp  8: modes 0 to 3: 5 5 5 5 cycles
    hp 12: modes 0 to 3: 9 9 9 9 cycles
    hp 20: modes 0 to 3: 17 17 17 17 cycles
    |}]
;;

let%expect_test "SPI controller, modes 0 to 3: specs compile without warnings, hp 2 is refused" =
  for mode = 0 to 3 do
    let make hp = Protocols.spi_controller_mode ~cpol:(mode / 2) ~cpha:(mode % 2) ~cs ~sck ~mosi ~miso ~hp in
    let s = make 20 in
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s], hp 2 refused %b\n"
      s.name
      (List.length s.locs)
      (String.concat ~sep:"; " (Spec.warnings s))
      (Result.is_error (Result.try_with (fun () -> make 2)))
  done;
  [%expect {|
    spi_ctrl_m0: 4 locations, warnings [], hp 2 refused true
    spi_ctrl_m1: 3 locations, warnings [], hp 2 refused true
    spi_ctrl_m2: 4 locations, warnings [], hp 2 refused true
    spi_ctrl_m3: 3 locations, warnings [], hp 2 refused true
    |}]
;;

(* ---------------- I2C ---------------- *)

let scl, sda = 0, 1

(* An I2C target with address [addr]: ACKs its address and every data byte, stores
   them, and optionally stretches SCL for [stretch] cycles after each ACK. Lines are
   open-drain with pull-ups. Also watches the bus for illegal SDA changes. *)
let i2c_target ~addr ~stretch =
  let sda_low = ref false in
  let scl_low_until = ref 0 in
  let now = ref 0 in
  let prev_scl = ref 1
  and prev_sda = ref 1 in
  let bits = ref 0
  and sh = ref 0
  and in_ack = ref false
  and active = ref false
  and first = ref true
  and addressed = ref false in
  let log = ref [] in
  let scl_fell = ref 0
  and longest_low = ref 0 in
  let device ~out ~oe =
    Int.incr now;
    let eng_low p = (oe lsr p) land 1 = 1 && (out lsr p) land 1 = 0 in
    let scl_l = if eng_low scl || !now < !scl_low_until then 0 else 1 in
    let sda_l = if eng_low sda || !sda_low then 0 else 1 in
    if scl_l = 1 && !prev_scl = 1 && sda_l <> !prev_sda
    then (
      if sda_l = 0
      then (
        log := "START" :: !log;
        active := true;
        first := true;
        addressed := false;
        bits := 0;
        sh := 0)
      else (
        log := "STOP" :: !log;
        active := false));
    if !active && !prev_scl = 0 && scl_l = 1 && not !in_ack
    then (
      sh := ((!sh lsl 1) lor sda_l) land 0xFF;
      Int.incr bits);
    if !active && !prev_scl = 1 && scl_l = 0
    then
      if !in_ack
      then (
        in_ack := false;
        sda_low := false;
        if stretch > 0 then scl_low_until := !now + stretch)
      else if !bits = 8
      then (
        bits := 0;
        let ack =
          if !first then (
            addressed := !sh lsr 1 = addr;
            !addressed)
          else !addressed
        in
        log := Printf.sprintf "%s%02x%s" (if !first then "A:" else "") !sh (if ack then "+" else "-") :: !log;
        first := false;
        in_ack := true;
        sda_low := ack);
    if !prev_scl = 1 && scl_l = 0 then scl_fell := !now;
    if !prev_scl = 0 && scl_l = 1 then longest_low := max !longest_low (!now - !scl_fell);
    prev_scl := scl_l;
    prev_sda := sda_l;
    0xFC lor (sda_l lsl sda) lor (scl_l lsl scl)
  in
  device, (fun () -> List.rev !log), fun () -> !longest_low
;;

let run_i2c ?(q = 25) ~addr_on_bus ~stretch bytes =
  let t = H.create () in
  (* q = 25: 400 kHz at 40 MHz, 100 cycles per bit; q = 100: 100 kHz *)
  let spec = Protocols.i2c_controller_write ~scl ~sda ~q in
  H.load t spec;
  H.set t.i.host.open_drain 0b11;
  H.set t.i.host.recover_loc (Spec.index_of spec "nack");
  let device, log, longest_low = i2c_target ~addr:0x50 ~stretch in
  t.device <- device;
  H.start t ();
  H.push_tx t ((addr_on_bus lsl 1) :: bytes);
  H.run_until t (fun () -> H.getb t.o.status.tx_empty && H.get t.o.status.cur_loc = 0 && t.cycle > 3000);
  H.cycles t 50;
  printf "bus: %s\n" (String.concat ~sep:" " (log ()));
  List.iter (H.drain_vlog t) ~f:(fun v ->
    printf "%s in %s at cycle %d\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name v.ts);
  printf "longest SCL low: %d cycles\n" (longest_low ())
;;

let%expect_test "I2C controller write, 400 kHz" =
  run_i2c ~addr_on_bus:0x50 ~stretch:0 [ 0x00; 0x12; 0x34 ];
  [%expect {|
    bus: START A:a0+ 00+ 12+ 34+ STOP
    longest SCL low: 50 cycles
    |}]
;;

let%expect_test "I2C: target stretches SCL by 300 cycles after each ACK" =
  run_i2c ~addr_on_bus:0x50 ~stretch:300 [ 0xBE; 0xEF ];
  [%expect {|
    bus: START A:a0+ be+ ef+ STOP
    longest SCL low: 300 cycles
    |}]
;;

let%expect_test "I2C: nobody at the address -> NACK is a TIMEOUT, then STOP" =
  run_i2c ~addr_on_bus:0x51 ~stretch:0 [];
  [%expect {|
    bus: START A:a2- STOP
    TIMEOUT in ack_hi at cycle 5124
    longest SCL low: 75 cycles
    |}]
;;

(* the parameters of the image i2c_write_100k (src/images.ml) *)
let%expect_test "I2C controller write at 100 kHz" =
  run_i2c ~q:100 ~addr_on_bus:0x50 ~stretch:0 [ 0x00; 0x12; 0x34 ];
  run_i2c ~q:100 ~addr_on_bus:0x50 ~stretch:1200 [ 0xBE; 0xEF ];
  [%expect {|
    bus: START A:a0+ 00+ 12+ 34+ STOP
    longest SCL low: 200 cycles
    bus: START A:a0+ be+ ef+ STOP
    longest SCL low: 1200 cycles
    |}]
;;
