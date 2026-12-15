(* HD44780 character LCD, 4-bit bus (WO-4.2 held-out exercise, 2026-12-07).
   The oracle is written from the HD44780U datasheet as remembered, not from the specs:
   pins RS (0 instruction, 1 data), R/W (0 write), E (latched on its falling edge) and
   DB7..DB4 in 4-bit mode, the high nibble first, each nibble its own E pulse; write
   timing (VCC 4.5-5.5 V): E cycle tcycE >= 500 ns, E high PWEH >= 230 ns, RS and R/W set
   up tAS >= 40 ns before E rises and held tAH >= 10 ns after it falls, data set up tDSW
   >= 80 ns before E falls and held tH >= 10 ns; read: data valid tDDR <= 160 ns after E
   rises; reading with RS 0 gives the busy flag on DB7 (and the address counter); most
   instructions take 37 us, clear display and return home 1.52 ms; clear display is 0x01,
   return home 0x02, set DDRAM address 0x80 | a; data writes go to DDRAM at the address
   counter, which then increments [Memory: Hitachi HD44780U datasheet, AC characteristics
   and instruction table; not re-read]. Time: cycles at 40 MHz (25 ns).
   Measured (2026-12-07): the writer (R3 mark = RS) clears the model's display, sets the
   address and writes both lines correctly; at the model its tAS is 6 cycles (150 ns),
   PWEH 12, tcycE 42, tDSW 18, tH 36, all above the datasheet's minima, and it polls the
   busy flag (1164 busy reads during the 1.52 ms clear, 27 free). The monitor pushes RS
   and byte per write, follows busy-flag reads (busy 1 keeps writes out, 0 lets them in)
   and does not drive the pins. Thresholds are exact: E high 9 cycles is UNEXPECTED, 10
   passes (PWEH 10); RS and data 1 cycle before E is a TIMEOUT in "bad_as", 2 passes
   (tAS 2), 0 (the same cycle) makes the E fall UNEXPECTED. Faults, each logged once:
   data changing while E is high; a write 500 cycles after the last with no busy read
   (through "setupb", and with nothing changing between, in "busy"); a write after a
   read that returned busy.
   Found on the way: an [at] shorter than a location entry (tAS = 2) never fired (the
   writer hung: now [after]); a rise that came while the monitor went back from a setup
   location was lost, and a change in the same cycle as the rise was not seen: the
   setup locations now take rises themselves, with the change edge first and an
   early-rise edge second, so tAS, tcycE and the busy time are all checked with one
   clock window per edge; windows were a cycle strict (a clock reads n after n + 1
   cycles); bits left by a write cut short merged into the next RS byte (resync flushes
   them with an R2 partial push).
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: writer: RS inverted; low nibble first; D7 and D4 swapped; the busy flag never
   seen; one read pulse only; a 6-cycle E pulse. Monitor: data not watched while E is
   high; PWEH not checked; no early-rise check; the change edge after the rise edges; no
   busy time in "busy" (survived at first: every test write went through "setupb"; a
   write with nothing changing before it now kills it); the busy flag ignored; RS not
   pushed; D4 sampled from D5; resync not flushing. *)

open! Base
open! Stdio
open Spex
module H = Harness

let rs, rw, e, d4 = 0, 1, 2, 4
let tas, pweh, tlo = 2, 12, 30

(* ---- the LCD model (the oracle), already in 4-bit mode ---- *)

type lcd =
  { ddram : char array
  ; mutable ac : int
  ; mutable busy_until : int
  ; mutable now : int
  ; mutable prev : int (* pin levels last cycle *)
  ; mutable e_rise : int
  ; mutable rsrw_t : int
  ; mutable d_t : int
  ; mutable nib : int option
  ; mutable rnib : int (* read nibbles in this read *)
  ; mutable last_fall : int
  ; mutable last_write_fall : int
  ; mutable min_as : int
  ; mutable min_pw : int
  ; mutable min_cyc : int
  ; mutable min_dsw : int
  ; mutable min_h : int
  ; mutable reads_busy : int
  ; mutable reads_free : int
  ; mutable log : string list
  }

let lcd () =
  { ddram = Array.create ~len:128 ' '
  ; ac = 0
  ; busy_until = 0
  ; now = 0
  ; prev = 0
  ; e_rise = -1000
  ; rsrw_t = -1000
  ; d_t = -1000
  ; nib = None
  ; rnib = 0
  ; last_fall = -1000
  ; last_write_fall = -1000
  ; min_as = Int.max_value
  ; min_pw = Int.max_value
  ; min_cyc = Int.max_value
  ; min_dsw = Int.max_value
  ; min_h = Int.max_value
  ; reads_busy = 0
  ; reads_free = 0
  ; log = []
  }
;;

let b v p = (v lsr p) land 1

(* one cycle: [lv] are the pins as the host leaves them; returns the levels on the bus,
   with the LCD driving DB7..DB4 during a read *)
let lcd_step m lv =
  let busy = m.now < m.busy_until in
  let reading = b lv rw = 1 && b lv e = 1 && m.now - m.e_rise >= 7 in
  let lv =
    if reading
    then (
      let nib = if m.rnib = 0 then ((if busy then 8 else 0) lor ((m.ac lsr 4) land 7)) else m.ac land 15 in
      lv land lnot (0xF lsl d4) lor (nib lsl d4))
    else lv
  in
  let ch = lv lxor m.prev in
  if ch land ((1 lsl rs) lor (1 lsl rw)) <> 0 then m.rsrw_t <- m.now;
  if ch land (0xF lsl d4) <> 0 && b lv rw = 0
  then (
    (* the data hold: from a write's E fall to the first data change after it *)
    if m.d_t < m.last_write_fall then m.min_h <- Int.min m.min_h (m.now - m.last_write_fall);
    m.d_t <- m.now);
  if b ch e = 1 && b lv e = 1
  then (
    m.min_as <- Int.min m.min_as (m.now - m.rsrw_t);
    m.min_cyc <- Int.min m.min_cyc (m.now - m.e_rise);
    m.e_rise <- m.now);
  if b ch e = 1 && b lv e = 0
  then (
    m.min_pw <- Int.min m.min_pw (m.now - m.e_rise);
    m.last_fall <- m.now;
    if b lv rw = 0
    then (
      m.min_dsw <- Int.min m.min_dsw (m.now - m.d_t);
      m.last_write_fall <- m.now;
      let n = (lv lsr d4) land 15 in
      match m.nib with
      | None -> m.nib <- Some n
      | Some hi ->
        m.nib <- None;
        let byte = (hi lsl 4) lor n in
        if busy then m.log <- Printf.sprintf "write 0x%02x while busy" byte :: m.log;
        if b lv rs = 1
        then (
          m.ddram.(m.ac land 127) <- Char.of_int_exn byte;
          m.ac <- (m.ac + 1) land 127;
          m.busy_until <- m.now + 1720)
        else if byte = 0x01
        then (
          Array.fill m.ddram ~pos:0 ~len:128 ' ';
          m.ac <- 0;
          m.busy_until <- m.now + 60800;
          m.log <- "clear display" :: m.log)
        else if byte land 0xFE = 0x02
        then (
          m.ac <- 0;
          m.busy_until <- m.now + 60800;
          m.log <- "return home" :: m.log)
        else if byte land 0x80 <> 0
        then (
          m.ac <- byte land 0x7F;
          m.busy_until <- m.now + 1480;
          m.log <- Printf.sprintf "set DDRAM address 0x%02x" (byte land 0x7F) :: m.log)
        else (
          m.busy_until <- m.now + 1480;
          m.log <- Printf.sprintf "instruction 0x%02x" byte :: m.log))
    else (
      if m.rnib = 0 then if busy then m.reads_busy <- m.reads_busy + 1 else m.reads_free <- m.reads_free + 1;
      m.rnib <- 1 - m.rnib));
  m.prev <- lv;
  m.now <- m.now + 1;
  lv
;;

let line m a = String.init 16 ~f:(fun i -> m.ddram.(a + i))

(* ---- Drive ---- *)

let push_bytes (t : H.t) l =
  List.iter l ~f:(fun (mark, byte) ->
    H.set t.i.host.tx_data byte;
    H.set t.i.host.tx_mark (if mark then 1 else 0);
    H.pulse t t.i.host.tx_push 1);
  H.set t.i.host.tx_mark 0
;;

let writer_run v2 =
  let t = H.create () in
  if v2 then H.load_v2 t (Protocols.hd44780_writer_v2 ~rs ~rw ~e ~d4 ~tas ~pweh ~tlo) Protocols.hd44780_writer_v2_host else H.load t (Protocols.hd44780_writer ~rs ~rw ~e ~d4 ~tas ~pweh ~tlo);
  (* v2 takes the low nibble first *)
  let push_bytes t l = push_bytes t (if v2 then List.map l ~f:(fun (m, x) -> m, ((x land 15) lsl 4) lor (x lsr 4)) else l) in
  let m = lcd () in
  t.device <- (fun ~out ~oe -> lcd_step m (H.pullups ~out ~oe land lnot (if oe land (1 lsl e) = 0 then 1 lsl e else 0)));
  H.start t ();
  let text s = List.map (String.to_list s) ~f:(fun c -> true, Char.to_int c) in
  push_bytes t ([ false, 0x01; false, 0x80 ] @ text "Hello, SPEX!");
  H.cycles t 100_000;
  push_bytes t ([ false, 0xC0 ] @ text "held-out 6/6");
  H.cycles t 40_000;
  List.iter (List.rev m.log) ~f:print_endline;
  printf "line 1 [%s]\nline 2 [%s]\n" (line m 0) (line m 0x40);
  printf
    "min tAS %d, PWEH %d, tcycE %d, tDSW %d, tH %d cycles; busy-flag reads: %d busy, %d free\n"
    m.min_as m.min_pw m.min_cyc m.min_dsw m.min_h m.reads_busy m.reads_free
;;

let%expect_test "HD44780 writer (Drive): instructions and text, polling the busy flag" =
  writer_run false;
  [%expect {|
    clear display
    set DDRAM address 0x00
    set DDRAM address 0x40
    line 1 [Hello, SPEX!    ]
    line 2 [held-out 6/6    ]
    min tAS 6, PWEH 12, tcycE 42, tDSW 18, tH 36 cycles; busy-flag reads: 1164 busy, 27 free
    |}]
;;

(* v2 (R6, R8; 2026-12-11). Planted bugs: mutation/mutate.py "rework: hd44780 ..." *)
let%expect_test "HD44780 writer v2 (4 data pins per edge): the same instructions and text" =
  writer_run true;
  [%expect {|
    clear display
    set DDRAM address 0x00
    set DDRAM address 0x40
    line 1 [Hello, SPEX!    ]
    line 2 [held-out 6/6    ]
    min tAS 6, PWEH 12, tcycE 42, tDSW 18, tH 36 cycles; busy-flag reads: 1164 busy, 27 free
    |}]
;;

(* ---- Check: a bus waveform from the testbench ---- *)

(* the bus levels, one per cycle *)
type bus = { mutable lv : int; mutable out : int list }

let hold (s : bus) n = for _ = 1 to n do s.out <- s.lv :: s.out done
let pin_set (s : bus) p v = s.lv <- (if v = 1 then s.lv lor (1 lsl p) else s.lv land lnot (1 lsl p))
let data (s : bus) n = s.lv <- s.lv land lnot (0xF lsl d4) lor (n lsl d4)

(* a write of [byte]: RS, then each nibble: data, [setup] cycles, E high [pw] cycles, E
   low [lo] cycles *)
let write ?(setup = 4) ?(setup2 = 4) ?(pw = 12) ?(lo = 40) ?(change_in_e = false) s ~rsv byte =
  pin_set s rs rsv;
  pin_set s rw 0;
  List.iteri [ byte lsr 4; byte land 15 ] ~f:(fun i n ->
    data s n;
    hold s (if i = 0 then setup else setup2);
    pin_set s e 1;
    if change_in_e
    then (
      hold s (pw / 2);
      data s (n lxor 1);
      hold s (pw - (pw / 2)))
    else hold s pw;
    pin_set s e 0;
    hold s lo)
;;

(* a busy-flag read: two pulses; the LCD answers [busy] on DB7 in the first *)
let read_bf s ~busy =
  pin_set s rs 0;
  pin_set s rw 1;
  data s 0;
  hold s 4;
  List.iter [ busy; 0 ] ~f:(fun bf ->
    pin_set s e 1;
    hold s 7;
    data s (bf lsl 3);
    hold s 8;
    pin_set s e 0;
    hold s 2;
    data s 0;
    hold s 30);
  pin_set s rw 0;
  hold s 4
;;

let monitor ?(v2 = false) build =
  let s = { lv = 0; out = [] } in
  hold s 200;
  build s;
  hold s 3000;
  let wave = List.rev s.out in
  let t = H.create () in
  let spec = (if v2 then Protocols.hd44780_monitor_v2 else Protocols.hd44780_monitor) ~rs ~rw ~e ~d4 ~tas:2 ~pweh:10 ~tcyc:20 ~exec:1480 ~gap:150 in
  t.device <- (fun ~out:_ ~oe:_ -> 0);
  if v2 then H.load_v2 t spec (Protocols.hd44780_monitor_v2_host ~d4) else H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.set t.i.host.rx_wm 31;
  let w = ref wave in
  let t0 = t.cycle in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       match !w with
       | d :: rest ->
         w := rest;
         d
       | [] -> 0);
  H.start t ~role:Layout.Role.check ();
  H.cycles t (List.length wave);
  let got = H.drain_rx t in
  (* RS byte (0x80 data, 0x00 instruction), then the byte *)
  printf "RX FIFO: %s\n" (String.concat ~sep:" " (List.map got ~f:(Printf.sprintf "%02x")));
  List.iter (H.drain_vlog t) ~f:(fun v ->
    printf "  %s at cycle %d in %s\n" (H.kind_name v.kind) (v.ts - t0) (List.nth_exn spec.locs v.loc).name);
  printf "  monitor drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
;;

let%expect_test "HD44780 monitor (Check): writes, busy-flag reads, then planted faults" =
  let wait s n = hold s n in
  (* instructions and data: waits of 37 us (1480 cycles), or busy-flag reads *)
  monitor (fun s ->
    write s ~rsv:0 0x80;
    wait s 1500;
    write s ~rsv:1 (Char.to_int 'O');
    read_bf s ~busy:1;
    read_bf s ~busy:1;
    read_bf s ~busy:0;
    write s ~rsv:1 (Char.to_int 'K'));
  (* one fault per run, then a resync gap and a good write: an E pulse of 6 cycles; data
     changing while E is high; RS set 1 cycle before E rises; a write 500 cycles after
     the previous one with no busy-flag read; a read returning busy, then a write *)
  let after s = wait s 2000; write s ~rsv:1 (Char.to_int 'Z') in
  List.iter [ 9; 10 ] ~f:(fun pw ->
    printf "E high %d cycles (PWEH 10):\n" pw;
    monitor (fun s -> write s ~rsv:1 0x41 ~pw; after s));
  monitor (fun s -> write s ~rsv:1 0x41 ~change_in_e:true; after s);
  List.iter [ 0; 1; 2; 3 ] ~f:(fun k ->
    printf "RS and data set %d cycles before E rises:\n" k;
    monitor (fun s -> write s ~rsv:0 0x80; wait s 1500; read_bf s ~busy:0; wait s 50; write s ~rsv:1 0x41 ~setup:k; after s));
  (* R/W changed 4 cycles before E rises, RS and data with E *)
  printf "R/W 4 cycles before E rises, RS and data with it:\n";
  monitor (fun s -> write s ~rsv:0 0x80; wait s 1500; read_bf s ~busy:0; write s ~rsv:1 0x41 ~setup:0; after s);
  monitor (fun s -> write s ~rsv:1 0x41; wait s 500; write s ~rsv:1 0x42; after s);
  (* the same, with nothing changing between the two writes (0x44: both nibbles 4) *)
  monitor (fun s -> write s ~rsv:1 0x44; wait s 500; write s ~rsv:1 0x44; after s);
  monitor (fun s -> write s ~rsv:1 0x41; read_bf s ~busy:1; write s ~rsv:1 0x42; after s);
  [%expect {|
    RX FIFO: 00 80 80 4f 80 4b
      monitor drove the pins: false
    E high 9 cycles (PWEH 10):
    RX FIFO: 80 80 5a
      UNEXPECTED at cycle 215 in ew
      monitor drove the pins: false
    E high 10 cycles (PWEH 10):
    RX FIFO: 80 41 80 5a
      monitor drove the pins: false
    RX FIFO: 80 80 5a
      UNEXPECTED at cycle 212 in ew
      monitor drove the pins: false
    RS and data set 0 cycles before E rises:
    RX FIFO: 00 80 80 5a
      UNEXPECTED at cycle 1978 in setup
      monitor drove the pins: false
    RS and data set 1 cycles before E rises:
    RX FIFO: 00 80 80 5a
      TIMEOUT at cycle 1973 in bad_as
      monitor drove the pins: false
    RS and data set 2 cycles before E rises:
    RX FIFO: 00 80 80 41 80 5a
      monitor drove the pins: false
    RS and data set 3 cycles before E rises:
    RX FIFO: 00 80 80 41 80 5a
      monitor drove the pins: false
    R/W 4 cycles before E rises, RS and data with it:
    RX FIFO: 00 80 80 5a
      UNEXPECTED at cycle 1928 in setup
      monitor drove the pins: false
    RX FIFO: 80 41 80 5a
      UNEXPECTED at cycle 818 in setupb
      monitor drove the pins: false
    RX FIFO: 80 44 80 5a
      UNEXPECTED at cycle 818 in busy
      monitor drove the pins: false
    RX FIFO: 80 41 80 5a
      UNEXPECTED at cycle 420 in setupb
      monitor drove the pins: false
    |}]
;;

(* v1 samples a nibble for about 25 cycles after E falls and takes a data change in that
   time for a fault; v2 needs a few: the same writes with the next nibble set [lo] cycles
   after E falls *)
let%expect_test "HD44780 monitor v2 (4 data pins per shift): writes and faults, then short E lows" =
  let monitor = monitor ~v2:true in
  let after s = hold s 2000; write s ~rsv:1 (Char.to_int 'Z') in
  monitor (fun s ->
    write s ~rsv:0 0x80;
    hold s 1500;
    write s ~rsv:1 (Char.to_int 'O');
    read_bf s ~busy:1;
    read_bf s ~busy:0;
    write s ~rsv:1 (Char.to_int 'K'));
  List.iter [ 9; 10 ] ~f:(fun pw -> printf "E high %d cycles (PWEH 10):\n" pw; monitor (fun s -> write s ~rsv:1 0x41 ~pw; after s));
  monitor (fun s -> write s ~rsv:1 0x41 ~change_in_e:true; after s);
  monitor (fun s -> write s ~rsv:1 0x44; hold s 500; write s ~rsv:1 0x44; after s);
  List.iter [ 20; 16; 12 ] ~f:(fun lo -> printf "E low %d cycles:\n" lo; monitor (fun s -> write s ~rsv:1 0x5A ~lo; after s));
  [%expect {|
    RX FIFO: 00 80 80 4f 80 4b
      monitor drove the pins: false
    E high 9 cycles (PWEH 10):
    RX FIFO: 80 80 5a
      UNEXPECTED at cycle 215 in ew
      monitor drove the pins: false
    E high 10 cycles (PWEH 10):
    RX FIFO: 80 41 80 5a
      monitor drove the pins: false
    RX FIFO: 80 80 5a
      UNEXPECTED at cycle 212 in ew
      monitor drove the pins: false
    RX FIFO: 80 44 80 5a
      UNEXPECTED at cycle 818 in busy
      monitor drove the pins: false
    E low 20 cycles:
    RX FIFO: 80 5a 80 5a
      monitor drove the pins: false
    E low 16 cycles:
    RX FIFO: 80 5a 80 5a
      monitor drove the pins: false
    E low 12 cycles:
    RX FIFO: 80 5a 80 5a
      monitor drove the pins: false
    |}]
;;

let%expect_test "HD44780 monitor v1 with E low 20 cycles" =
  monitor (fun s -> write s ~rsv:1 0x5A ~lo:20; hold s 2000; write s ~rsv:1 (Char.to_int 'Z'));
  [%expect {|
    RX FIFO: 80 40 80 5a
      UNEXPECTED at cycle 254 in lo2
      monitor drove the pins: false
    |}]
;;

let%expect_test "HD44780 spec sizes and compiler warnings" =
  List.iter
    [ Protocols.hd44780_writer ~rs ~rw ~e ~d4 ~tas ~pweh ~tlo
    ; Protocols.hd44780_monitor ~rs ~rw ~e ~d4 ~tas:2 ~pweh:10 ~tcyc:20 ~exec:1480 ~gap:150
    ; Protocols.hd44780_writer_v2 ~rs ~rw ~e ~d4 ~tas ~pweh ~tlo
    ; Protocols.hd44780_monitor_v2 ~rs ~rw ~e ~d4 ~tas:2 ~pweh:10 ~tcyc:20 ~exec:1480 ~gap:150
    ]
    ~f:(fun (s : Spec.t) ->
      ignore (Spec.compile ~warn:ignore s : _ array);
      printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    hd44780_writer: 17 locations, warnings []
    hd44780_monitor: 20 locations, warnings [hd44780_monitor: location setup edge 1 waits on a pin change with a 1-cycle window [0, 0] on clock 2; a change during the 5-cycle entry fires up to 5 cycles late (fetch-ahead can only make an entry shorter, never longer); hd44780_monitor: location setup2 edge 1 waits on a pin change with a 1-cycle window [0, 0] on clock 2; a change during the 5-cycle entry fires up to 5 cycles late (fetch-ahead can only make an entry shorter, never longer); hd44780_monitor: location setupb edge 1 waits on a pin change with a 1-cycle window [0, 0] on clock 2; a change during the 5-cycle entry fires up to 5 cycles late (fetch-ahead can only make an entry shorter, never longer)]
    hd44780_writer_v2: 14 locations, warnings []
    hd44780_monitor_v2: 17 locations, warnings [hd44780_monitor_v2: location setup edge 1 waits on a pin change with a 1-cycle window [0, 0] on clock 2; a change during the 5-cycle entry fires up to 5 cycles late (fetch-ahead can only make an entry shorter, never longer); hd44780_monitor_v2: location setup2 edge 1 waits on a pin change with a 1-cycle window [0, 0] on clock 2; a change during the 5-cycle entry fires up to 5 cycles late (fetch-ahead can only make an entry shorter, never longer); hd44780_monitor_v2: location setupb edge 1 waits on a pin change with a 1-cycle window [0, 0] on clock 2; a change during the 5-cycle entry fires up to 5 cycles late (fetch-ahead can only make an entry shorter, never longer)]
    |}]
;;
