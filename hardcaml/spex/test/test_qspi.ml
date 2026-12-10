(* QSPI flash reads, 1-1-4 and 1-4-4 (WO-4.2 batch 2, 2026-12-07).
   The oracle is a serial-flash model written from the usual quad-SPI flash datasheets as
   remembered, not from the specs: SPI mode 0 (inputs taken on SCK rising, outputs changed
   after SCK falling), CS low frames a command; Fast Read Quad Output (0x6B): the command and
   a 24-bit address MSB first on IO0, 8 dummy clocks, then data on IO3..IO0, 4 bits per clock,
   high nibble first, the address incrementing; Fast Read Quad I/O (0xEB): the command on IO0,
   the address on IO3..IO0 (6 clocks), a mode byte (2 clocks), 4 dummy clocks, then data as
   for 0x6B [Memory: Winbond W25Q-series instruction descriptions; not re-read]. Time: cycles,
   SCK half period [hp].
   Measured (2026-12-07): the controller reads the model's bytes in both modes (the model saw
   0x6B / 0xEB, the address and mode byte 0xA0), SCK phases at least 32 cycles, no cycle with
   two drivers on IO. The 1-1-4 monitor pushes command, address, dummy byte and data per
   transaction and raises the IRQ at CS's rise; CS rising in the address is a TIMEOUT in
   "cut", SCK high for 10 cycles (too short to take IO3..IO0 one per location) a TIMEOUT in
   "fast"; the next transaction is still read.
   Found on the way: (1) a watched change in the same cycle as a taken edge is not
   UNEXPECTED (that needs no edge to fire): CS rising with SCK falling was missed and SCK
   falling during the quad capture gave wrong bytes silently, so both have their own edges,
   first, to violation locations; (2) the bus-contention count found the 1-1-4 controller
   still driving IO0 for 5 cycles after the flash started (released one location after the
   last dummy clock's fall): it now releases IO0 for the whole dummy byte.
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: controller: IO0 sampled first; the 1-1-4 phase change loading a byte; IO3 / IO2
   swapped in the quad address; one dummy clock per byte; IO not released after the mode
   byte (survived at first: the model did not see two drivers; it now counts them); IO0
   driven in the dummy clocks; no push; LSB first. Monitor: four header bytes; no CS edge;
   no SCK-fall guard; IO1 / IO0 swapped; no IRQ. *)

open! Base
open! Stdio
open Spex
module H = Harness

let cs, sck, io0 = 0, 1, 4
let hp = 32
let mem i = ((i * 37) + 11) land 0xFF
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let b v p = (v lsr p) land 1

(* ---- the flash model ---- *)
type flash =
  { mutable prev : int
  ; mutable rises : int
  ; mutable cmd : int
  ; mutable addr : int
  ; mutable mode_bits : int
  ; mutable outk : int (* nibbles output *)
  ; mutable drive : int option (* IO3..IO0 *)
  ; mutable seen : string list
  }

let flash () = { prev = 1; rises = 0; cmd = 0; addr = 0; mode_bits = 0; outk = 0; drive = None; seen = [] }

let step f lv =
  let csv = b lv cs and sckv = b lv sck in
  if csv = 1
  then (
    if b f.prev cs = 0 then f.seen <- Printf.sprintf "cmd %02x addr %06x mode %02x, %d data nibbles out" f.cmd f.addr f.mode_bits f.outk :: f.seen;
    f.rises <- 0;
    f.cmd <- 0;
    f.addr <- 0;
    f.mode_bits <- 0;
    f.outk <- 0;
    f.drive <- None)
  else if sckv = 1 && b f.prev sck = 0
  then (
    f.rises <- f.rises + 1;
    let r = f.rises in
    let nib = (lv lsr io0) land 15 in
    if r <= 8
    then f.cmd <- (f.cmd lsl 1) lor b lv io0
    else if f.cmd = 0x6B && r <= 32
    then f.addr <- (f.addr lsl 1) lor b lv io0
    else if f.cmd = 0xEB && r <= 14
    then f.addr <- (f.addr lsl 4) lor nib
    else if f.cmd = 0xEB && r <= 16
    then f.mode_bits <- (f.mode_bits lsl 4) lor nib)
  else if sckv = 0 && b f.prev sck = 1
  then (
    let first = match f.cmd with 0x6B -> 40 | 0xEB -> 20 | _ -> Int.max_value in
    if f.rises >= first
    then (
      let byte = mem (f.addr + (f.outk / 2)) in
      f.drive <- Some (if f.outk % 2 = 0 then byte lsr 4 else byte land 15);
      f.outk <- f.outk + 1));
  f.prev <- lv;
  match f.drive with
  | Some n -> lv land lnot (15 lsl io0) lor (n lsl io0)
  | None -> lv
;;

(* ---- Drive ---- *)

let push_marked (t : H.t) l =
  List.iter l ~f:(fun (mark, byte) ->
    H.set t.i.host.tx_data byte;
    H.set t.i.host.tx_mark (if mark then 1 else 0);
    H.pulse t t.i.host.tx_push 1);
  H.set t.i.host.tx_mark 0
;;

let drive_run ?(v2 = false) ?(hp = hp) (mode, a, n) =
      let t = H.create () in
      let spec = (if v2 then Protocols.qspi_read_v2 else Protocols.qspi_read) ~mode ~cs ~sck ~io0 ~hp in
      if v2 then ignore (Spec.compile ~warn:(printf "warning: %s\n") ~host:(Protocols.qspi_v2_host ~io0) spec : _ array);
      H.load t spec;
      H.set t.i.host.rx_wm 31;
      if v2 then (H.set t.i.host.rx_group ((2 lsl 3) lor io0); H.set t.i.host.cnt_a 2);
      (* v2 sends the quad-phase bytes low nibble first: the host swaps them *)
      let sw x = if v2 then ((x land 15) lsl 4) lor (x lsr 4) else x in
      let f = flash () in
      let clash = ref 0 in
      let lo_min = ref Int.max_value and hi_min = ref Int.max_value and run = ref 0 and last = ref (-1) in
      t.device
      <- (fun ~out ~oe ->
           let lv = H.pullups ~out ~oe in
           let s = b lv sck in
           (* SCK phases while CS is low (before the start the pins read their pull-ups) *)
           if b lv cs = 1 then (last := -1; run := 0)
           else if s = !last then Int.incr run
           else (if !last = 0 then lo_min := Int.min !lo_min !run else if !last = 1 then hi_min := Int.min !hi_min !run; run := 1; last := s);
           (* two drivers: the flash outputs while the controller still drives IO *)
           if Option.is_some f.drive && oe land (15 lsl io0) <> 0 then Int.incr clash;
           step f lv);
      H.start t ();
      let ab = [ a lsr 16; (a lsr 8) land 0xFF; a land 0xFF ] in
      (match mode with
       | `O114 -> push_marked t ([ false, 0x6B ] @ List.map ab ~f:(fun x -> false, x) @ [ true, 0xFF ])
       | `IO144 -> push_marked t ([ true, 0xEB ] @ List.map ab ~f:(fun x -> false, sw x) @ [ true, sw 0xA0; false, 0; true, 0 ]));
      push_marked t (List.init n ~f:(fun _ -> false, 0));
      H.cycles t 12_000;
      ignore (H.cycle t);
      printf "%s\n" (String.concat ~sep:"; " (List.rev f.seen));
      printf "  read %s\n  flash %s\n  SCK low >= %d, high >= %d cycles; cycles with two drivers on IO: %d\n" (hex (H.drain_rx t)) (hex (List.init n ~f:(fun i -> mem (a + i)))) !lo_min !hi_min !clash;
      List.iter (H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name)
;;

let%expect_test "QSPI controller (Drive): 0x6B (1-1-4) and 0xEB (1-4-4) reads from a flash model" =
  List.iter [ `O114, 0x000123, 6; `IO144, 0x000456, 5 ] ~f:(fun x -> drive_run x);
  [%expect {|
    cmd 6b addr 000123 mode 00, 13 data nibbles out
      read 1a 3f 64 89 ae d3
      flash 1a 3f 64 89 ae d3
      SCK low >= 32, high >= 32 cycles; cycles with two drivers on IO: 0
    cmd eb addr 000456 mode a0, 11 data nibbles out
      read 79 9e c3 e8 0d
      flash 79 9e c3 e8 0d
      SCK low >= 32, high >= 32 cycles; cycles with two drivers on IO: 0
    |}]
;;

(* ---- Check: a 0x6B transaction from the testbench ---- *)

(* the bus, one level per cycle: the controller's pins, and the flash's data *)
let transaction ?(hp = 40) ?(cut = -1) a n =
  let f = flash () in
  let out = ref [] in
  let lv = ref 0b1 in
  let emit k = for _ = 1 to k do out := step f !lv :: !out done in
  let set p v = lv := if v = 1 then !lv lor (1 lsl p) else !lv land lnot (1 lsl p) in
  emit 50;
  set cs 0;
  emit hp;
  let bits = List.concat_map ([ 0x6B; a lsr 16; (a lsr 8) land 0xFF; a land 0xFF; 0xFF ]) ~f:(fun x -> List.init 8 ~f:(fun i -> b x (7 - i))) in
  let clocks = List.length bits + (2 * n) in
  List.iteri (bits @ List.init (2 * n) ~f:(fun _ -> 0)) ~f:(fun i bit ->
    if i = cut then (set cs 1; emit hp);
    if i < List.length bits then set io0 bit;
    emit hp;
    set sck 1;
    emit hp;
    set sck 0);
  ignore clocks;
  emit hp;
  set cs 1;
  emit 200;
  List.rev !out
;;

let monitor wave =
  let t = H.create () in
  let spec = Protocols.qspi_monitor_114 ~cs ~sck ~io0 in
  t.device <- (fun ~out:_ ~oe:_ -> 1);
  H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.set t.i.host.rx_wm 31;
  let w = ref wave in
  let t0 = t.cycle in
  t.device <- (fun ~out:_ ~oe:_ -> match !w with d :: rest -> w := rest; d | [] -> 1);
  H.start t ~role:Layout.Role.check ();
  let got = ref [] and log = ref [] in
  while t.cycle - t0 < List.length wave do
    if not (H.getb t.o.status.irq) then H.cycle t
    else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
    else (got := !got @ [ H.drain_rx t ]; H.pulse t t.i.host.irq_ack 1)
  done;
  List.iter !got ~f:(fun l -> printf "transaction: %s\n" (hex l));
  let rest = H.drain_rx t in
  if not (List.is_empty rest) then printf "  left in the RX FIFO: %s\n" (hex rest);
  List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s at cycle %d in %s\n" (H.kind_name v.kind) (v.ts - t0) (List.nth_exn spec.locs v.loc).name);
  printf "  monitor drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
;;

let%expect_test "QSPI 1-1-4 monitor (Check): a read, CS cut short, SCK too fast for the quad capture" =
  monitor (transaction 0x000123 4 @ transaction 0x000200 3);
  printf "flash: %s / %s\n" (hex (List.init 4 ~f:(fun i -> mem (0x123 + i)))) (hex (List.init 3 ~f:(fun i -> mem (0x200 + i))));
  (* CS rises in the middle of the address; then a good read *)
  monitor (transaction ~cut:13 0x000123 4 @ transaction 0x000200 3);
  (* the limit: SCK high for 10 cycles is too short to take IO3..IO0 one by one *)
  monitor (transaction ~hp:10 0x000123 2 @ transaction 0x000200 3);
  [%expect {|
    transaction: 6b 00 01 23 ff 1a 3f 64 89
    transaction: 6b 00 02 00 ff 0b 30 55
      monitor drove the pins: false
    flash: 1a 3f 64 89 / 0b 30 55
    transaction: 6b 6b 00 02 00 ff 0b 30 55
      TIMEOUT at cycle 1138 in cut
      monitor drove the pins: false
    transaction: 6b 00 01 23 ff 6b 00 02 00 ff 0b 30 55
      TIMEOUT at cycle 890 in fast
      monitor drove the pins: false
    |}]
;;

(* Phase 5 (2026-12-10): v2 with 4-pin groups (R8), same flash model as the oracle; then
   SCK half period 12, where v1's four capture locations no longer fit in the high phase.
   Planted bugs: mutation/mutate.py "phase5: qspi v2 ..." *)
let%expect_test "QSPI controller v2 (R8 groups): the same reads, then SCK half period 12" =
  printf "-- v2, hp 32\n";
  List.iter [ `O114, 0x000123, 6; `IO144, 0x000456, 5 ] ~f:(fun x -> drive_run ~v2:true x);
  printf "-- v2, hp 12\n";
  List.iter [ `O114, 0x000123, 6; `IO144, 0x000456, 5 ] ~f:(fun x -> drive_run ~v2:true ~hp:12 x);
  printf "-- v1, hp 12\n";
  List.iter [ `O114, 0x000123, 6; `IO144, 0x000456, 5 ] ~f:(fun x -> drive_run ~hp:12 x);
  [%expect {|
    -- v2, hp 32
    cmd 6b addr 000123 mode 00, 13 data nibbles out
      read 1a 3f 64 89 ae d3
      flash 1a 3f 64 89 ae d3
      SCK low >= 32, high >= 32 cycles; cycles with two drivers on IO: 0
    cmd eb addr 000456 mode a0, 11 data nibbles out
      read 79 9e c3 e8 0d
      flash 79 9e c3 e8 0d
      SCK low >= 32, high >= 32 cycles; cycles with two drivers on IO: 0
    -- v2, hp 12
    cmd 6b addr 000123 mode 00, 13 data nibbles out
      read 1a 3f 64 89 ae d3
      flash 1a 3f 64 89 ae d3
      SCK low >= 12, high >= 12 cycles; cycles with two drivers on IO: 0
    cmd eb addr 000456 mode a0, 11 data nibbles out
      read 79 9e c3 e8 0d
      flash 79 9e c3 e8 0d
      SCK low >= 12, high >= 12 cycles; cycles with two drivers on IO: 0
    -- v1, hp 12

      read
      flash 1a 3f 64 89 ae d3
      SCK low >= 18, high >= 12 cycles; cycles with two drivers on IO: 0
      TIMEOUT in q_hi

      read
      flash 79 9e c3 e8 0d
      SCK low >= 12, high >= 12 cycles; cycles with two drivers on IO: 0
      TIMEOUT in q_hi
    |}]
;;

let%expect_test "QSPI spec sizes and compiler warnings" =
  List.iter
    [ Protocols.qspi_read ~mode:`O114 ~cs ~sck ~io0 ~hp; Protocols.qspi_read ~mode:`IO144 ~cs ~sck ~io0 ~hp; Protocols.qspi_read_v2 ~mode:`O114 ~cs ~sck ~io0 ~hp; Protocols.qspi_read_v2 ~mode:`IO144 ~cs ~sck ~io0 ~hp; Protocols.qspi_monitor_114 ~cs ~sck ~io0 ]
    ~f:(fun (s : Spec.t) ->
      ignore (Spec.compile ~warn:ignore s : _ array);
      printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    qspi_read_114: 14 locations, warnings []
    qspi_read_144: 26 locations, warnings []
    qspi_read_114_v2: 11 locations, warnings []
    qspi_read_144_v2: 20 locations, warnings []
    qspi_monitor_114: 14 locations, warnings []
    |}]
;;

