(** The 36 faults of surprise.txt, three for each pick, against the specs as they were when that list was pushed (commit 9dcc069). No spec was changed for them.

    What counts was written down here before the first run, from the "Catch" lines of the list: at every phase the first entry must be one of [accept] (kind, location) and
    lie between [from] and [till]. An empty [accept] means that the spec has no location which says what this fault breaks; then an entry of another name is no catch.
    An entry holds a location and the levels of the pins; for three faults the levels are needed to tell what happened, and [pins] asks for them. *)

open! Base
open Stdio
open Dkit
module E = Edit

let nth = List.nth_exn
let norm w = E.to_wave (E.of_wave w)
let us n = n * 1000

(** Every edge from [at] on comes [by] later. As [Edit.delay], but an edge that stays may meet the first one that moves. *)
let shift (e : E.t) ~at ~by =
  List.iter e.edges ~f:(fun (t, _) -> if t > at + by && t < at then raise_s [%message "an edge in the time that is cut" (t : int)]);
  { e with edges = List.map e.edges ~f:(fun (t, k) -> (if t >= at then t + by else t), k); length = e.length + by }
;;

let level (e : E.t) pin ~at = Bool.( <> ) (has e.first pin) (List.count e.edges ~f:(fun (t, k) -> k = pin && t <= at) % 2 = 1)

(** The STARTs and repeated STARTs: SDA falls while SCL is high. *)
let starts e ~scl ~sda = List.filter (E.falls e sda) ~f:(fun t -> level e scl ~at:(t - 1) && level e scl ~at:t)

let judge ?recover ?after ?(phases = phases) l ~base ~right =
  let run w = Fast.pmap phases ~f:(fun phase -> check ?recover ?after ~phase l (norm w)) in
  let clean = List.for_all (run base) ~f:(fun r -> List.is_empty r.log && right r.rx) in
  printf "base: %s\n" (if clean then "nothing logged, the right bytes" else "NOT CLEAN, so no fault below counts");
  fun name ?(within = 150) ?(pins = fun _ -> true) ~faulty ~from ~till ~accept () ->
    let results =
      List.map (run faulty) ~f:(fun r ->
        match r.log with
        | [] -> false, "no entry"
        | e :: _ ->
          let ok = clean && List.mem accept (e.kind, e.loc) ~equal:[%equal: string * string] && e.at >= from - within && e.at <= till + within && pins e.pins in
          ok, Printf.sprintf "%s in %s%s" e.kind e.loc (if e.at >= from - within && e.at <= till + within then "" else Printf.sprintf ", %d ns from the moment" (e.at - from)))
    in
    let caught = List.for_all results ~f:fst in
    let seen = List.map results ~f:snd |> List.sort_and_group ~compare:String.compare |> List.map ~f:(fun g -> Printf.sprintf "%s (%d of %d phases)" (List.hd_exn g) (List.length g) (List.length phases)) in
    printf "%s %s: %s\n" (if caught then "CAUGHT" else "MISSED") name (String.concat ~sep:"; " seen)
;;

let same a b = List.equal Int.equal a b

let%expect_test "nes_gamepad" =
  let module D = D_nes_gamepad in
  let m = Fast.load D.monitor in
  (* A and Start pressed: low on the wire *)
  let b = 0x6F in
  let rest high : wave = [ bit D.clk, us 20 - high - 1000 ] in
  let right r = same r [ b; b ] in
  let fast = E.of_wave (D.start @ D.fast b @ rest 200 @ D.fast b) in
  let fall = nth (E.falls fast D.clk) 0 in
  let fault = judge m ~base:(E.to_wave fast) ~right in
  fault "S1. first clock 25 ns after the latch" ~faulty:(E.to_wave (shift fast ~at:fall ~by:(-275))) ~from:(fall - 275) ~till:(fall - 75) ~accept:[ "UNEXPECTED", "before_clock" ] ();
  let base = E.of_wave (D.start @ D.read b @ rest 500 @ D.read b) in
  let fault = judge m ~base:(E.to_wave base) ~right in
  let fall = nth (E.falls base D.clk) 4 in
  fault "S2. clock high for 100 ns" ~faulty:(E.to_wave (shift base ~at:fall ~by:(-400))) ~from:(fall - 400) ~till:(fall - 400) ~accept:[ "UNEXPECTED", "clock_high" ] ();
  let nine = D.start @ D.read ~n:9 b @ rest 500 @ D.read b in
  let e = E.of_wave nine in
  fault "S3. nine clock pulses" ~faulty:nine ~from:(nth (E.falls e D.clk) 8) ~till:(nth (E.rises e D.latch) 1) ~accept:[ "UNEXPECTED", "done" ] ();
  [%expect {|
    base: nothing logged, the right bytes
    CAUGHT S1. first clock 25 ns after the latch: UNEXPECTED in before_clock (5 of 5 phases)
    base: nothing logged, the right bytes
    CAUGHT S2. clock high for 100 ns: UNEXPECTED in clock_high (5 of 5 phases)
    CAUGHT S3. nine clock pulses: UNEXPECTED in done (5 of 5 phases)
    |}]
;;

let%expect_test "adns5020" =
  let module D = D_adns5020 in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  let right r = same r [ 0x8D; 1; 0x0D; 1 ] in
  let read ?hp ?first () = D.command ?hp ?first ~d:0 ~tail:1000 (D.rd 1) @ D.quiet 2000 in
  let base = E.of_wave (D.start @ D.command ~d:0 ~tail:(us 30) (D.wr 1) @ D.quiet (us 30) @ read ()) in
  let fault = judge ~recover:D.recover m ~base:(E.to_wave base) ~right in
  let up = nth (E.rises base D.ncs) 0 in
  fault "S1. NCS high 5 us after a write" ~faulty:(E.to_wave (E.move base D.ncs ~at:up ~by:(-us 25))) ~from:(up - us 25) ~till:(up - us 25) ~accept:[ "UNEXPECTED", "write_end" ] ();
  let fifth = nth (E.rises base D.sclk) 4 in
  fault "S3. SDIO valid 40 ns before SCLK" ~within:400 ~faulty:(E.to_wave (E.move base D.sdio ~at:(fifth - 1000) ~by:960)) ~from:fifth ~till:fifth ~accept:[ "TIMEOUT", "data_too_late" ] ();
  let base = E.of_wave (D.start @ D.command ~hp:500 ~first:1000 ~d:0 ~tail:500 (D.wr 1) @ read ~hp:500 ~first:(us 22) ()) in
  let fault = judge ~recover:D.recover m ~base:(E.to_wave base) ~right in
  let fall = nth (E.falls base D.sclk) 16 and last = nth (E.rises base D.sclk) 23 in
  fault "S2. write to read 12 us" ~faulty:(E.to_wave (shift base ~at:fall ~by:(-us 18))) ~from:(last - us 18) ~till:(last - us 18) ~accept:[ "UNEXPECTED", "read_last_address_bit" ] ();
  [%expect {|
    base: nothing logged, the right bytes
    CAUGHT S1. NCS high 5 us after a write: UNEXPECTED in write_end (5 of 5 phases)
    CAUGHT S3. SDIO valid 40 ns before SCLK: TIMEOUT in data_too_late (5 of 5 phases)
    base: nothing logged, the right bytes
    CAUGHT S2. write to read 12 us: UNEXPECTED in read_last_address_bit (5 of 5 phases)
    |}]
;;

let%expect_test "rc_encode" =
  let module D = D_rc_encode in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  let w = "01f01f0011f0" in
  let word = D.word_wave w in
  let frame l = D.start @ List.concat l @ [ 0, us 1000 ] in
  let base = frame [ word; word; word; word ] in
  let fault = judge ~phases:D.phases m ~base ~right:(fun r -> String.equal (D.rx_bits r) (String.concat [ w; w; w; w ])) in
  let start k = length D.start + (k * length word) and bit k = k * us 800 in
  fault "S1. the third code word differs" ~faulty:(frame [ word; word; D.word_wave "01f00f0011f0"; word ]) ~from:(start 2 + bit 4) ~till:(start 4) ~accept:[] ();
  let odd = D.word_wave w ~alter:(fun k l -> if k = 7 then [ 12; 4; 4; 12 ] else l) in
  fault "S2. a bit long then short" ~within:400 ~faulty:(frame [ odd; odd; odd; odd ]) ~from:(start 0 + bit 7 + us 400) ~till:(start 0 + bit 8) ~accept:[ "UNEXPECTED", "second_high_of_1" ] ();
  let sync = start 2 + bit 12 in
  fault "S3. sync high for 40 us (WEAKER)" ~within:400 ~faulty:(E.to_wave (shift (E.of_wave base) ~at:(sync + us 100) ~by:(-us 60))) ~from:(sync + us 40) ~till:(sync + us 3140)
    ~accept:[ "UNEXPECTED", "sync_high" ] ();
  [%expect {|
    base: nothing logged, the right bytes
    MISSED S1. the third code word differs: no entry (2 of 2 phases)
    CAUGHT S2. a bit long then short: UNEXPECTED in second_high_of_1 (2 of 2 phases)
    CAUGHT S3. sync high for 40 us (WEAKER): UNEXPECTED in sync_high (2 of 2 phases)
    |}]
;;

let%expect_test "t55xx" =
  let module D = D_t55xx in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  let bits = D.command ~lock:0 ~data:0x5AC396F0 ~address:5 in
  let whole w = D.start @ w @ [ 1, us 2000 ] in
  let fault = judge ~phases:D.phases m ~base:(whole (D.wave bits)) ~right:(fun r -> same r (D.bytes bits)) in
  let gap = length D.start and tc = D.tc in
  fault "S1. start gap of 60 TC" ~faulty:(whole (D.wave ~t:{ D.typical with sgap = 60 } bits)) ~from:(gap + (50 * tc)) ~till:(gap + (60 * tc)) ~accept:[ "TIMEOUT", "start_gap" ] ();
  let w = whole (D.wave (bits ^ "0")) in
  let fall = nth (E.falls (E.of_wave w) D.field) 39 in
  fault "S2. a command of 39 bits" ~faulty:w ~from:fall ~till:(fall + (74 * tc)) ~accept:[ "UNEXPECTED", "end" ] ();
  let w = whole (D.wave bits ~bit_tc:(fun k n -> if k = 2 then 8 else n)) in
  let fall = nth (E.falls (E.of_wave w) D.field) 3 in
  fault "S3. a 0 of 8 TC" ~faulty:w ~from:fall ~till:fall ~accept:[ "UNEXPECTED", "bit" ] ();
  [%expect {|
    base: nothing logged, the right bytes
    CAUGHT S1. start gap of 60 TC: TIMEOUT in start_gap (2 of 2 phases)
    CAUGHT S2. a command of 39 bits: UNEXPECTED in end (2 of 2 phases)
    CAUGHT S3. a 0 of 8 TC: UNEXPECTED in bit (2 of 2 phases)
    |}]
;;

let%expect_test "mrf24j40" =
  let module D = D_mrf24j40 in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  (* the first bit is on SDI before CS falls *)
  let a ?answer x = [ fst (List.hd_exn (D.high 1)) lor ((List.hd_exn (D.access_bytes x) lsr 7) lsl D.sdi), 500 ] @ D.access ?answer x in
  let h ns = D.high ns in
  let base =
    E.of_wave
      (D.boot 2_200_000 @ a (Short_write (0x18, 0x98)) @ h 1000 @ a (Short_read 0x18) @ h 1000 @ a (Long_write (0x200, 0x03)) @ h 1000 @ a ~answer:0x03 (Long_read 0x200) @ h 1000
       @ a (Short_write (0x36, 0x04)) @ h 1000 @ a (Short_write (0x36, 0x00)) @ h 210_000 @ a (Short_read 0x18) @ h 1000)
  in
  let fault = judge ~recover:D.recover m ~base:(E.to_wave base) ~right:(fun r -> same r D.all_bytes) in
  (* the first rise of CS is not one: it is high from the start *)
  let up k = nth (E.rises base D.cs) k and down k = nth (E.falls base D.cs) k in
  let t = up 2 in
  let without = { base with edges = List.filter base.edges ~f:(fun (x, _) -> not (x >= t - 1000 && x < t)) } in
  fault "S1. a long write of 23 clocks" ~faulty:(E.to_wave (shift without ~at:t ~by:(-1000))) ~from:(t - 1000) ~till:(t - 1000) ~accept:[ "UNEXPECTED", "write_low" ] ~pins:(fun p -> has p D.cs) ();
  (* both edges at once: the entry is in the location before the last SCK edge, and CS high with SCK low there says that they came together *)
  let t = up 0 in
  fault "S2. CS high with the last SCK edge" ~faulty:(E.to_wave (shift base ~at:t ~by:(-500))) ~from:(t - 500) ~till:(t - 500) ~accept:[ "UNEXPECTED", "write_high"; "UNEXPECTED", "write_end" ]
    ~pins:(fun p -> has p D.cs && not (has p D.sck)) ();
  (* the same at the start: in idle, CS low with SCK high *)
  let t = down 1 in
  fault "S3. CS low with the first SCK edge" ~faulty:(E.to_wave (shift base ~at:(t + 500) ~by:(-500))) ~from:t ~till:t ~accept:[ "UNEXPECTED", "idle"; "UNEXPECTED", "first_low" ]
    ~pins:(fun p -> (not (has p D.cs)) && has p D.sck) ();
  [%expect {|
    host warning: mrf_monitor: pin 1 is not watched for 8 cycles between clear_high and rf_reset_not_cleared
    host warning: mrf_monitor: pin 2 is not watched for 8 cycles between clear_high and rf_reset_not_cleared
    base: nothing logged, the right bytes
    CAUGHT S1. a long write of 23 clocks: UNEXPECTED in write_low (5 of 5 phases)
    CAUGHT S2. CS high with the last SCK edge: UNEXPECTED in write_high (5 of 5 phases)
    CAUGHT S3. CS low with the first SCK edge: UNEXPECTED in idle (5 of 5 phases)
    |}]
;;

let%expect_test "nrf24l01" =
  let module D = D_nrf24l01 in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  let hp = 250 in
  let data = [ 0x11; 0x22; 0x33; 0x44 ] in
  let c bytes back = D.command ~hp bytes ~back in
  let load = c (0xA0 :: data) [ D.status; 0; 0; 0; 0 ] in
  let whole ?(load = load) ?(nop = [ 0xFF ]) () =
    let b = D.high 2000 @ c [ 0x25; 0x4C ] [ D.status; 0 ] @ D.high 500 @ c [ 0x05; 0 ] [ D.status; 0x4C ] @ D.high 500 @ load @ D.high 1500 in
    let t0 = length b in
    let n = c nop [ 0x2E; 0 ] in
    D.with_ce ~t0 ~t1:(t0 + 15_000) (b @ D.high 6000 @ n @ D.high (17_000 - length n)), t0 + 6000
  in
  let base, _ = whole () in
  let fault = judge m ~base ~right:(fun r -> same r ([ 0x25; 0x4C; 0x05; 0x4C; 0xA0 ] @ data @ [ 0x2E ])) in
  let w, t = whole ~nop:[ 0xFF; 0x00 ] () in
  fault "S1. NOP with a data byte" ~faulty:w ~from:(t + (17 * hp)) ~till:(t + (33 * hp)) ~accept:[ "UNEXPECTED", "nop_ends" ] ~pins:(fun p -> has p D.sck) ();
  (* the spec knows only NOP in a CE pulse, and compares each bit *)
  let w, t = whole ~nop:[ 0xFE ] () in
  fault "S2. the command 0xFE" ~faulty:w ~from:(t + (15 * hp)) ~till:(t + (17 * hp)) ~accept:[ "UNEXPECTED", "nop_low"; "TIMEOUT", "unknown_command" ] ~pins:(fun p -> not (has p D.mosi)) ();
  let part = List.take load (2 * 37) in
  let short = part @ [ fst (List.last_exn part) land lnot (bit D.sck), hp ] in
  let w, t = whole ~load:short () in
  let csn = t - 6000 - 1500 in
  fault "S3. a payload of 3 bytes and 5 bits" ~faulty:w ~from:csn ~till:csn ~accept:[ "UNEXPECTED", "write_low" ] ~pins:(fun p -> has p D.csn) ();
  [%expect {|
    host warning: nrf_monitor: pin 0 is not watched for 12 cycles between which and unknown_command
    host warning: nrf_monitor: pin 1 is not watched for 12 cycles between which and unknown_command
    host warning: nrf_monitor: pin 4 is not watched for 12 cycles between which and unknown_command
    base: nothing logged, the right bytes
    CAUGHT S1. NOP with a data byte: UNEXPECTED in nop_ends (5 of 5 phases)
    CAUGHT S2. the command 0xFE: UNEXPECTED in nop_low (5 of 5 phases)
    CAUGHT S3. a payload of 3 bytes and 5 bits: UNEXPECTED in write_low (5 of 5 phases)
    |}]
;;

(** SCL and SDA on the pins 0 and 1, [other] the levels of the rest. SDA changes [mid] after SCL falls. *)
type bus =
  { mutable w : wave (** the last one first *)
  ; mutable sda : int
  ; mutable other : int
  }

let bus () = { w = []; sda = 1; other = 0 }
let put b c a ns = b.w <- (b.other lor c lor (a lsl 1), ns) :: b.w; b.sda <- a
let clock b ~lo ~mid ~hi v = put b 0 b.sda mid; put b 0 v (lo - mid); put b 1 v hi
let byte ?(ack = 0) b clock v = List.iteri (List.init 8 ~f:(fun k -> (v lsr (7 - k)) land 1) @ [ ack ]) ~f:(fun k x -> clock b k x)
let wave_of b = List.rev b.w

let%expect_test "mlx90614" =
  let module D = D_mlx90614 in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  let usual b (_ : int) v = clock b ~lo:(us 10) ~mid:(us 5) ~hi:(us 10) v in
  let fast b k v = if k = 0 then clock b ~lo:(us 10) ~mid:(us 5) ~hi:(us 4) v else clock b ~lo:(us 4) ~mid:(us 2) ~hi:(us 4) v in
  let word ?(command = usual) ?(pec = true) () =
    let b = bus () in
    put b 1 1 (us 50); put b 1 0 (us 10);
    byte b usual 0xB4; byte b command 0x07;
    clock b ~lo:(us 10) ~mid:(us 5) ~hi:(us 10) 1; put b 1 0 (us 10);
    byte b usual 0xB5; byte b usual 0xD2; byte b usual 0x3A ~ack:(Bool.to_int (not pec));
    if pec then byte b usual 0x30;
    usual b 0 0; put b 1 1 (us 100);
    wave_of b
  in
  let base = word () in
  let fault = judge ~recover:(D.index D.monitor "other_device") m ~base ~right:(fun r -> same r (D.bytes 0x3AD2)) in
  let e = E.of_wave base in
  let rise k = nth (E.rises e D.scl) k in
  let t = rise 12 in
  fault "S1. SCL high for 60 us" ~faulty:(E.to_wave (shift e ~at:(t + us 10) ~by:(us 50))) ~from:(t + us 45) ~till:(t + us 60) ~accept:[ "TIMEOUT", "command_high" ] ();
  let w = word ~command:fast () in
  let f = E.of_wave w in
  printf "shifted by %d ns; " (length w - length base);
  fault "S2. one byte at 125 kHz" ~faulty:w ~from:(nth (E.rises f D.scl) 10) ~till:(nth (E.falls f D.scl) 18) ~accept:[] ();
  (* the spec has a name for a byte without an acknowledge, and none for a missing PEC *)
  let w = word ~pec:false () in
  let f = E.of_wave w in
  printf "shifted by %d ns; " (length w - length base);
  fault "S3. the PEC left out" ~faulty:w ~from:(nth (E.rises f D.scl) 45) ~till:(length w - us 100) ~accept:[] ();
  [%expect {|
    base: nothing logged, the right bytes
    CAUGHT S1. SCL high for 60 us: TIMEOUT in command_high (5 of 5 phases)
    shifted by -102000 ns; MISSED S2. one byte at 125 kHz: no entry (5 of 5 phases)
    shifted by -180000 ns; MISSED S3. the PEC left out: TIMEOUT in not_acknowledged (5 of 5 phases)
    |}]
;;

let%expect_test "iec" =
  let module D = D_iec in
  let m = Fast.load D.monitor in
  let w = ref [] in
  let p a c d t = w := ((a lsl D.atn) lor (c lsl D.clk) lor (d lsl D.data), us t) :: !w in
  let hold = ref 0 in
  let bits a v = for k = 0 to 7 do let d = (v lsr k) land 1 in p a 0 d 70; p a 1 d 60 done; p a 0 1 20 in
  p 1 1 1 50; p 0 0 1 100; p 0 0 0 200; p 0 1 0 50; p 0 1 1 40;
  bits 0 0x28;
  p 0 0 0 40; p 1 0 0 110; p 1 1 0 50; p 1 1 1 40;
  bits 1 0x41;
  p 1 0 0 150; p 1 1 0 50; p 1 1 1 250; p 1 1 0 100; hold := length !w; p 1 1 1 40;
  bits 1 0x42;
  p 1 0 0 20; p 1 1 0 5; p 1 1 1 2000;
  let base = E.of_wave (List.rev !w) in
  let hold = !hold in
  let status = D.status in
  let fault = judge ~recover:D.recover m ~base:(E.to_wave base) ~right:(fun r -> same r [ status ~atn:0 ~eoi:0; 0x28; status ~atn:1 ~eoi:0; 0x41; status ~atn:1 ~eoi:1; 0x42 ]) in
  let atn = nth (E.falls base D.atn) 0 and answer = nth (E.falls base D.data) 0 in
  fault "S1. ATN answered after 1500 us" ~faulty:(E.to_wave (shift base ~at:answer ~by:(us 1400))) ~from:(atn + us 1000) ~till:(atn + us 1500) ~accept:[ "TIMEOUT", "attention" ] ();
  fault "S2. EOI answer of 40 us" ~faulty:(E.to_wave (shift base ~at:hold ~by:(-us 60))) ~from:(hold - us 60) ~till:(hold - us 60) ~accept:[ "UNEXPECTED", "eoi_hold" ] ();
  let up = nth (E.rises base D.atn) 0 in
  fault "S3. ATN released after 5 us" ~faulty:(E.to_wave (E.move base D.atn ~at:up ~by:(-us 35))) ~from:(up - us 35) ~till:(up - us 35) ~accept:[ "UNEXPECTED", "between_bytes" ] ~pins:(fun p -> has p D.atn) ();
  [%expect {|
    base: nothing logged, the right bytes
    CAUGHT S1. ATN answered after 1500 us: TIMEOUT in attention (5 of 5 phases)
    CAUGHT S2. EOI answer of 40 us: UNEXPECTED in eoi_hold (5 of 5 phases)
    CAUGHT S3. ATN released after 5 us: UNEXPECTED in between_bytes (5 of 5 phases)
    |}]
;;

let%expect_test "xfp" =
  let module D = D_xfp in
  let m = Fast.load ~host:D.host_settings D.monitor in
  let b = bus () in
  let usual b (_ : int) v = clock b ~lo:5000 ~mid:1000 ~hi:5000 v in
  let send = List.iter ~f:(fun v -> byte b usual v) in
  let start () = put b 1 0 5000 and again () = usual b 0 1; put b 1 0 5000 and stop ns = usual b 0 0; put b 1 1 ns in
  b.other <- bit D.desel; put b 1 1 (us 20);
  b.other <- 0; put b 1 1 (us 2500);
  start (); send [ 0xA0; 0x80 ]; again (); send [ 0xA1; 0x06 ]; byte b usual ~ack:1 0x00; stop (us 50);
  start (); send [ 0xA0; 118; 1 ]; stop (us 45_000);
  let read () = start (); send [ 0xA0; 0x80; 2 ]; again (); send [ 0xA1; 0x06; 0x00 ]; byte b usual ~ack:1 (D.crc [ 0x80; 2; 6; 0 ]) in
  read (); stop (us 50); read (); stop (us 20);
  b.other <- bit D.desel; put b 1 1 (us 100);
  let base = E.of_wave (wave_of b) in
  printf "CRC-8 %02x\n" (D.crc [ 0x80; 2; 6; 0 ]);
  let good = [ 0x80; 2; 6; 0; 0x99 ] in
  let fault = judge ~recover:D.recover m ~base:(E.to_wave base) ~right:(fun r -> same r ([ 0x80; 6; 0; 118; 1 ] @ good @ good)) in
  let up = nth (E.rises base D.desel) 0 in
  fault "S1. deselected 3 us after the STOP" ~faulty:(E.to_wave (E.move base D.desel ~at:up ~by:(-us 17))) ~from:(up - us 17) ~till:(up - us 17) ~accept:[ "UNEXPECTED", "bus_free_20_us" ]
    ~pins:(fun p -> has p D.desel) ();
  (* read, its repeated START, write, read *)
  let s = starts base ~scl:D.scl ~sda:D.sda in
  let t = nth s 4 in
  fault "S2. repeated START held for 0.2 us" ~faulty:(E.to_wave (shift base ~at:(t + 5000) ~by:(-4800))) ~from:(t + 200) ~till:(t + 200) ~accept:[ "UNEXPECTED", "again" ] ();
  let t = nth s 3 in
  fault "S3. START 15 ms after a write" ~faulty:(E.to_wave (shift base ~at:t ~by:(-us 30_000))) ~from:(t - us 30_000) ~till:(t - us 30_000) ~accept:[ "UNEXPECTED", "write_40_ms" ] ();
  [%expect {|
    host warning: xfp_monitor: pin 0 is not watched for 11 cycles between stop_high and wrong_length
    host warning: xfp_monitor: pin 0 is not watched for 8 cycles between first_high and number_of_bytes_missing
    host warning: xfp_monitor: pin 0 is not watched for 9 cycles between end_high and checking_is_off
    host warning: xfp_monitor: pin 1 is not watched for 11 cycles between stop_high and wrong_length
    host warning: xfp_monitor: pin 1 is not watched for 7 cycles between data_high and host_answers
    host warning: xfp_monitor: pin 1 is not watched for 7 cycles between memory_high and memory_acked
    host warning: xfp_monitor: pin 1 is not watched for 8 cycles between first_high and number_of_bytes_missing
    host warning: xfp_monitor: pin 1 is not watched for 9 cycles between end_high and checking_is_off
    host warning: xfp_monitor: pin 2 is not watched for 11 cycles between stop_high and wrong_length
    host warning: xfp_monitor: pin 2 is not watched for 8 cycles between first_high and number_of_bytes_missing
    host warning: xfp_monitor: pin 2 is not watched for 9 cycles between end_high and checking_is_off
    CRC-8 99
    base: nothing logged, the right bytes
    CAUGHT S1. deselected 3 us after the STOP: UNEXPECTED in bus_free_20_us (5 of 5 phases)
    CAUGHT S2. repeated START held for 0.2 us: UNEXPECTED in again (5 of 5 phases)
    CAUGHT S3. START 15 ms after a write: UNEXPECTED in write_40_ms (5 of 5 phases)
    |}]
;;

let%expect_test "morse, ET A" =
  let module D = D_morse in
  let ms = D.ms in
  let base = E.of_wave (D.wave D.t20 D.et_a @ [ 0, ms 400 ]) in
  let fault = judge ~recover:D.recover ~phases:D.two_phases (D.checker ~dot:(ms 20)) ~base:(E.to_wave base) ~right:(fun r -> same r (D.host_bytes "ET A")) in
  let rise k = nth (E.rises base D.key) k and fall k = nth (E.falls base D.key) k in
  let space = fall 2 in
  fault "S1. a space of 2 dots in the A (WEAKER)" ~faulty:(E.to_wave (shift base ~at:(rise 3) ~by:(ms 20))) ~from:(space + ms 24) ~till:(space + ms 100)
    ~accept:[ "UNEXPECTED", "letter_space"; "UNEXPECTED", "space" ] ();
  fault "S3. a dot of 8 ms (WEAKER)" ~faulty:(E.to_wave (shift base ~at:(fall 0) ~by:(-ms 12))) ~from:(rise 0 + ms 8) ~till:(rise 0 + ms 68) ~accept:[ "UNEXPECTED", "dot" ] ();
  [%expect {|
    base: nothing logged, the right bytes
    CAUGHT S1. a space of 2 dots in the A (WEAKER): UNEXPECTED in letter_space (2 of 2 phases)
    CAUGHT S3. a dot of 8 ms (WEAKER): UNEXPECTED in dot (2 of 2 phases)
    |}]
;;

let%expect_test "morse, O" =
  let module D = D_morse in
  let ms = D.ms in
  let w s = D.wave D.t20 s @ [ 0, ms 400 ] in
  let fault = judge ~recover:D.recover ~phases:D.two_phases (D.checker ~dot:(ms 20)) ~base:(w "---") ~right:(fun r -> same r (D.host_bytes "O")) in
  let f = E.of_wave (w "----") in
  fault "S2. four dashes" ~faulty:(w "----") ~within:100_000 ~from:(nth (E.rises f D.key) 3) ~till:(nth (E.falls f D.key) 3 + ms 24) ~accept:[ "TIMEOUT", "no_such_character" ] ();
  [%expect {|
    base: nothing logged, the right bytes
    CAUGHT S2. four dashes: TIMEOUT in no_such_character (2 of 2 phases)
    |}]
;;

let%expect_test "aud" =
  let module D = D_aud in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  let idle = List.init 5 ~f:(fun _ -> 1, 3) in
  let first = D.branch (Long, 0x12345678) and second = D.branch (Short, 0x12349ABC) in
  (* AUDCK rises every 100 ns from 0 on and is high for 50; data and AUDSYNC change 20 ns after it *)
  let wave frames : E.t =
    let data = List.concat (List.folding_map (List.mapi frames ~f:(fun k f -> k, f)) ~init:D.idle_pins ~f:(fun was (k, (s, n)) ->
        let now = (s lsl D.sync) lor n in
        now, List.filter_map (List.range 0 5) ~f:(fun b -> Option.some_if (has (was lxor now) b) ((100 * k) + 20, b))))
    in
    let clock = List.concat (List.mapi frames ~f:(fun k _ -> ((100 * k) + 50, D.ck) :: (if k = 0 then [] else [ 100 * k, D.ck ]))) in
    { first = D.idle_pins lor bit D.ck; edges = List.stable_sort (clock @ data) ~compare:(fun (a, _) (b, _) -> Int.compare a b); length = 100 * List.length frames }
  in
  let before = idle @ first @ idle in
  let base = wave (before @ second @ idle) in
  let fault = judge ~after:20 m ~base:(E.to_wave base) ~right:(fun r -> same r (D.got [ Long, 0x12345678; Short, 0x12349ABC ])) in
  (* the address must end there: AUDSYNC is still low *)
  let five = List.take second 5 @ [ 0, 4 ] @ List.drop second 5 in
  let t = 100 * (List.length before + 5) in
  fault "S1. five nibbles after 1010" ~faulty:(E.to_wave (wave (before @ five @ idle))) ~from:t ~till:(t + 200) ~accept:[ "TIMEOUT", "end" ] ~pins:(fun p -> not (has p D.sync)) ();
  let t = nth (E.falls base D.sync) 0 in
  fault "S2. AUDSYNC falls 90 ns after AUDCK" ~faulty:(E.to_wave (E.move base D.sync ~at:t ~by:70)) ~from:(t + 70) ~till:(t + 180) ~accept:[] ();
  let t = nth (E.falls base D.sync) 1 in
  fault "S3. 0011 instead of the command" ~faulty:(E.to_wave (wave (before @ ((1, 3) :: List.tl_exn second) @ idle))) ~from:t ~till:(nth (E.rises base D.sync) 1) ~accept:[] ();
  [%expect {|
    host warning: aud_monitor: location nibbles_0_and_1 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_0_and_1 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_2_and_3 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_2_and_3 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_4_and_5 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_4_and_5 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_6_and_7 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_6_and_7 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    base: nothing logged, the right bytes
    MISSED S1. five nibbles after 1010: TIMEOUT in end (5 of 5 phases)
    MISSED S2. AUDSYNC falls 90 ns after AUDCK: TIMEOUT in nibbles_0_and_1 (3 of 5 phases); no entry (2 of 5 phases)
    MISSED S3. 0011 instead of the command: no entry (5 of 5 phases)
    |}]
;;

let%expect_test "flexray" =
  let module D = D_flexray in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  let good = D.bytes { id = 5; cycle = 0; payload = [ 0xA5; 0x3C ] } in
  printf "%s\n" (D.hex good);
  let ones n = List.init n ~f:(fun _ -> 1) in
  let frame ?(fes = [ 0; 1 ]) b = List.init D.tss_bits ~f:(fun _ -> 0) @ [ 1 ] @ List.concat_map b ~f:(fun v -> [ 1; 0 ] @ D.bits_of 8 v) @ fes in
  let line ?fes ?(idle = 20) b = List.map (ones 20 @ frame ?fes b @ ones idle @ frame good @ ones 30) ~f:(fun v -> v, 400) in
  let fault = judge m ~base:(line good) ~right:(fun r -> same r (good @ good)) in
  let fes = 20 + 116 in
  let t n = 400 * n in
  fault "S1. a wrong header CRC only" ~faulty:(line [ 0x20; 5; 3; 0xB3; 0x80; 0xA5; 0x3C; 0xD8; 0x64; 0x80 ]) ~from:(t (20 + 16 + 40 + 2 + 2)) ~till:(t (fes + 13)) ~accept:[] ();
  fault "S2. the low bit of the FES left out" ~faulty:(line ~fes:[ 1 ] good) ~from:(t fes) ~till:(t (fes + 12)) ~accept:[ "TIMEOUT", "no_frame_end"; "UNEXPECTED", "fes" ] ();
  fault "S3. 5 idle bits" ~faulty:(line ~idle:5 good) ~from:(t (fes + 7)) ~till:(t (fes + 7 + D.tss_bits)) ~accept:[ "UNEXPECTED", "idle_11_bits" ] ~pins:(fun p -> not (has p D.rxd)) ();
  [%expect {|
    host warning: flexray_monitor: pin 0 is not watched for 15 cycles between header_start_low and header_bit
    host warning: flexray_monitor: pin 0 is not watched for 15 cycles between rest_start_low and rest_bit
    host warning: flexray_monitor: pin 0 is not watched for 9 cycles between header_start_low and header_bit
    host warning: flexray_monitor: pin 0 is not watched for 9 cycles between rest_start_low and rest_bit
    20 05 02 b3 80 a5 3c 9f 18 c8
    base: nothing logged, the right bytes
    MISSED S1. a wrong header CRC only: no entry (5 of 5 phases)
    CAUGHT S2. the low bit of the FES left out: TIMEOUT in no_frame_end (5 of 5 phases)
    CAUGHT S3. 5 idle bits: UNEXPECTED in idle_11_bits (5 of 5 phases)
    |}]
;;
