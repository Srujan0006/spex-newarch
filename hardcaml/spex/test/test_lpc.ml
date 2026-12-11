(* Intel LPC, I/O cycles (WO-4.2 batch 2, 2026-12-07).
   The oracle is an LPC I/O target written from the Intel LPC Interface Specification 1.1 as
   remembered, not from the specs: LCLK (33 MHz nominal), LFRAME# and LAD[3:0], driven after
   one LCLK rise and sampled on the next; a cycle starts with LFRAME# low and START 0000, then
   CYCTYPE+DIR (0000 I/O read, 0010 I/O write), a 16-bit address as 4 nibbles, most
   significant first, for a write the data as 2 nibbles, least significant first, then TAR (2
   clocks: 1111 then released), SYNC from the target (0000 ready, 0101 short wait, 0110 long
   wait), for a read the data (2 nibbles, low first), then TAR (2 clocks) [Memory: Intel LPC
   Interface Specification 1.1, chapters 4 and 5; not re-read]. Time: cycles, LCLK half period
   [hp] (the engine is the clock source: far below 33 MHz).
   Measured (2026-12-07): the host's I/O writes and reads reach the target model and read back
   its registers, with 0, 2 short or 3 long wait states, TAR 1111 then released and no cycle
   with two drivers on LAD; a SYNC of 1001 is a TIMEOUT in "sync_err", 12 wait states (8
   allowed) a TIMEOUT in "sync". The monitor decodes writes and reads (type, address, data)
   and logs a SYNC of 1001 (UNEXPECTED in "sync_r"), 12 wait states (TIMEOUT in "sync_r") and
   an LCLK too fast for its one-pin captures (TIMEOUT in "fast"); the next cycle is still read.
   START and SYNC are single pin guards on all four LAD lines; only the captures are one pin
   per location.
   Found on the way: a location whose edges are all exact times gets an automatic bound, and
   the first nibble's low phase had no clock reset (TIMEOUT in "o_lo").
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: host: LFRAME# low for the whole cycle (survived at first: the model ignored
   LFRAME# after START; it now aborts the cycle, as a target does); LAD3 / LAD0 swapped; the
   read path for writes; TAR not 1111; LAD not released after TAR; long waits refused
   (survived at first: the model sent short waits only); no wait limit; LAD1 for LAD2 in the
   read data; no IRQ. Monitor: START without LFRAME#; any SYNC taken as a wait; no wait limit;
   no fast guard; read data before SYNC ends. *)

open! Base
open! Stdio
open Spex
module H = Harness

let lclk, lframe, lad0 = 0, 1, 4
let hp = 32
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let b v p = (v lsr p) land 1
let nib lv = (lv lsr lad0) land 15

(* ---- the target ---- *)
type target =
  { regs : int array
  ; mutable prev : int
  ; mutable state : [ `Idle | `Cyc | `Addr of int | `Wdata of int | `Tar of int | `Sync of int | `Rdata of int | `Tar2 of int ]
  ; mutable write : bool
  ; mutable addr : int
  ; mutable data : int
  ; mutable drive : int option
  ; mutable next_drive : int option
  ; mutable seen : string list
  ; waits : int
  ; bad_sync : bool
  ; wait_code : int
  }

let target ?(waits = 2) ?(bad_sync = false) ?(long = false) () =
  { regs = Array.init 256 ~f:(fun i -> (i * 13) land 0xFF); prev = 0; state = `Idle; write = false; addr = 0; data = 0; drive = None; next_drive = None; seen = []; waits; bad_sync; wait_code = (if long then 0b0110 else 0b0101) }
;;

(* on each LCLK rise: sample, and choose what to drive after it *)
let step t lv =
  let bus = match t.drive with Some n -> lv land lnot (15 lsl lad0) lor (n lsl lad0) | None -> lv in
  if b lv lclk = 1 && b t.prev lclk = 0
  then (
    let n = nib bus in
    t.drive <- t.next_drive;
    t.next_drive <- None;
    (* LFRAME# low after START aborts the cycle (the host starts again) *)
    if b bus lframe = 0 && (match t.state with `Idle | `Cyc -> false | _ -> true)
    then (t.seen <- "abort (LFRAME# low)" :: t.seen; t.state <- `Idle; t.next_drive <- None);
    (match t.state with
     | `Idle -> if b bus lframe = 0 && n = 0 then t.state <- `Cyc
     | `Cyc ->
       t.write <- n = 2;
       t.addr <- 0;
       t.data <- 0;
       t.state <- (if n = 0 || n = 2 then `Addr 0 else `Idle)
     | `Addr k ->
       t.addr <- (t.addr lsl 4) lor n;
       t.state <- (if k < 3 then `Addr (k + 1) else if t.write then `Wdata 0 else `Tar 0)
     | `Wdata k ->
       t.data <- t.data lor (n lsl (4 * k));
       t.state <- (if k = 0 then `Wdata 1 else `Tar 0)
     | `Tar k ->
       if k = 0 && n <> 15 then t.seen <- "TAR not 1111" :: t.seen;
       if k = 1 then t.next_drive <- Some (if t.waits > 0 then t.wait_code else 0);
       t.state <- (if k = 0 then `Tar 1 else `Sync 0)
     | `Sync k ->
       if k < t.waits
       then (
         t.next_drive <- Some (if k + 1 < t.waits then t.wait_code else if t.bad_sync then 0b1001 else 0);
         t.state <- `Sync (k + 1))
       else (
         if t.write
         then (
           t.regs.(t.addr land 255) <- t.data;
           t.seen <- Printf.sprintf "I/O write %04x <- %02x" t.addr t.data :: t.seen;
           t.next_drive <- Some 15;
           t.state <- `Tar2 0)
         else (
           let d = t.regs.(t.addr land 255) in
           t.seen <- Printf.sprintf "I/O read %04x -> %02x" t.addr d :: t.seen;
           t.next_drive <- Some (d land 15);
           t.data <- d;
           t.state <- `Rdata 0))
     | `Rdata k ->
       if k = 0 then (t.next_drive <- Some (t.data lsr 4); t.state <- `Rdata 1) else (t.next_drive <- Some 15; t.state <- `Tar2 0)
     | `Tar2 k -> if k = 0 then t.state <- `Tar2 1 else t.state <- `Idle));
  t.prev <- lv;
  match t.drive with Some n -> lv land lnot (15 lsl lad0) lor (n lsl lad0) | None -> bus
;;

let swap x = ((x land 15) lsl 4) lor (x lsr 4)

(* ---- Drive ---- *)

let push_marked (t : H.t) l =
  List.iter l ~f:(fun (mark, byte) ->
    H.set t.i.host.tx_data byte;
    H.set t.i.host.tx_mark (if mark then 1 else 0);
    H.pulse t t.i.host.tx_push 1);
  H.set t.i.host.tx_mark 0
;;

let drive_run ?(v2 = false) ?(hp = hp) ?waits ?bad_sync ?long cycles =
  let t = H.create () in
  let spec = (if v2 then Protocols.lpc_host_v2 else Protocols.lpc_host) ~lclk ~lframe ~lad0 ~hp ~waits:8 in
  if v2 then H.load_v2 t spec (Protocols.lpc_v2_host ~lad0) else H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.set t.i.host.rx_wm 31;
  let tg = target ?waits ?bad_sync ?long () in
  let clash = ref 0 in
  t.device
  <- (fun ~out ~oe ->
       if Option.is_some tg.drive && oe land (15 lsl lad0) <> 0 then Int.incr clash;
       step tg (H.pullups ~out ~oe));
  H.start t ();
  (* v2 takes the low nibble first *)
  let push_marked t l = push_marked t (if v2 then List.map l ~f:(fun (m, x) -> m, swap x) else l) in
  let got = ref [] and log = ref [] in
  List.iter cycles ~f:(fun c ->
    (match c with
     | `W (a, d) -> push_marked t [ false, 0x02; false, a lsr 8; false, a land 0xFF; false, swap d ]
     | `R a -> push_marked t [ false, 0x00; false, a lsr 8; true, a land 0xFF ]);
    let t0 = t.cycle in
    let fin = ref false in
    while (not !fin) && t.cycle - t0 < 6000 do
      if not (H.getb t.o.status.irq) then H.cycle t
      else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
      else (got := !got @ List.map (H.drain_rx t) ~f:swap; H.pulse t t.i.host.irq_ack 1; fin := true)
    done);
  printf "target: %s\n  host read %s; cycles with two drivers on LAD: %d\n" (String.concat ~sep:"; " (List.rev tg.seen)) (hex !got) !clash;
  List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name)
;;

let%expect_test "LPC host (Drive): I/O writes and reads against a target model" =
  let run = drive_run ~v2:false in
  run [ `W (0x0080, 0x5A); `R 0x0080; `R 0x0013; `W (0x03F8, 0xC3); `R 0x03F8 ];
  run ~waits:0 [ `R 0x0021 ];
  run ~waits:3 ~long:true [ `R 0x0021 ];
  (* faults in the target: SYNC 1001; 12 wait states (the host allows 8) *)
  run ~bad_sync:true [ `R 0x0021 ];
  run ~waits:12 [ `R 0x0021 ];
  [%expect {|
    target: I/O write 0080 <- 5a; I/O read 0080 -> 5a; I/O read 0013 -> f7; I/O write 03f8 <- c3; I/O read 03f8 -> c3
      host read 5a f7 c3; cycles with two drivers on LAD: 0
    target: I/O read 0021 -> ad
      host read ad; cycles with two drivers on LAD: 0
    target: I/O read 0021 -> ad
      host read ad; cycles with two drivers on LAD: 0
    target: I/O read 0021 -> ad
      host read ; cycles with two drivers on LAD: 0
      TIMEOUT in sync_err
    target:
      host read ; cycles with two drivers on LAD: 0
      TIMEOUT in sync
    |}]
;;

(* ---- Check: cycles from the testbench (host and target models) ---- *)

let bus_wave ?(lhp = 40) ?(bad_sync = false) ?(waits = 2) ?(nibble_hold = true) cycles =
  let tg = target ~waits ~bad_sync () in
  let out = ref [] in
  let lv = ref (0b10 lor (15 lsl lad0)) in
  let emit k = for _ = 1 to k do out := step tg !lv :: !out done in
  let set_nib n = lv := !lv land lnot (15 lsl lad0) lor (n lsl lad0) in
  let clock () = emit lhp; lv := !lv lor 1; emit lhp; lv := !lv land lnot 1 in
  ignore nibble_hold;
  emit 100;
  List.iter cycles ~f:(fun c ->
    let nibs = match c with `W (a, d) -> [ 0; 2; a lsr 12; (a lsr 8) land 15; (a lsr 4) land 15; a land 15; d land 15; d lsr 4 ] | `R a -> [ 0; 0; a lsr 12; (a lsr 8) land 15; (a lsr 4) land 15; a land 15 ] in
    List.iteri nibs ~f:(fun i n -> if i = 0 then lv := !lv land lnot 2; set_nib n; clock (); lv := !lv lor 2);
    set_nib 15;
    clock ();
    set_nib 15;
    (* released: the pull-ups read 1111 until the target drives *)
    for _ = 1 to 2 + waits + (match c with `R _ -> 2 | `W _ -> 0) + 2 do clock () done;
    emit 100);
  List.rev !out
;;

(* v2 (R6, R8; 2026-12-11): LAD driven and sampled 4 pins at a time. Planted bugs:
   mutation/mutate.py "rework: lpc ..." *)
let%expect_test "LPC host v2 (4 LAD pins per edge): the same cycles, then half periods 14, 12, 10" =
  let five = [ `W (0x0080, 0x5A); `R 0x0080; `R 0x0013; `W (0x03F8, 0xC3); `R 0x03F8 ] in
  drive_run ~v2:true five;
  drive_run ~v2:true ~waits:0 [ `R 0x0021 ];
  drive_run ~v2:true ~bad_sync:true [ `R 0x0021 ];
  drive_run ~v2:true ~waits:12 [ `R 0x0021 ];
  List.iter [ 14; 12; 10 ] ~f:(fun hp -> printf "-- v2, hp %d\n" hp; drive_run ~v2:true ~hp five);
  printf "-- v1, hp 14\n";
  drive_run ~hp:14 five;
  [%expect {|
    target: I/O write 0080 <- 5a; I/O read 0080 -> 5a; I/O read 0013 -> f7; I/O write 03f8 <- c3; I/O read 03f8 -> c3
      host read 5a f7 c3; cycles with two drivers on LAD: 0
    target: I/O read 0021 -> ad
      host read ad; cycles with two drivers on LAD: 0
    target: I/O read 0021 -> ad
      host read ; cycles with two drivers on LAD: 0
      TIMEOUT in sync_err
    target:
      host read ; cycles with two drivers on LAD: 0
      TIMEOUT in sync
    -- v2, hp 14
    target: I/O write 0080 <- 5a; I/O read 0080 -> 5a; I/O read 0013 -> f7; I/O write 03f8 <- c3; I/O read 03f8 -> c3
      host read 5a f7 c3; cycles with two drivers on LAD: 0
    -- v2, hp 12
    target: I/O write 0080 <- 5a; I/O read 0080 -> 5a; I/O read 0013 -> f7; I/O write 03f8 <- c3; I/O read 03f8 -> c3
      host read 5a f7 c3; cycles with two drivers on LAD: 0
    -- v2, hp 10
    target: abort (LFRAME# low); abort (LFRAME# low); abort (LFRAME# low); abort (LFRAME# low)
      host read ; cycles with two drivers on LAD: 0
      TIMEOUT in tar_w
      TIMEOUT in tar_r
      TIMEOUT in tar_r
      TIMEOUT in tar_w
      TIMEOUT in tar_r
    -- v1, hp 14
    target: I/O write 0080 <- 5a; I/O read 0080 -> 5a; abort (LFRAME# low); I/O write 03f8 <- c3; I/O read 03f8 -> c3
      host read ; cycles with two drivers on LAD: 85
      TIMEOUT in rd_h
      TIMEOUT in sync_err
      TIMEOUT in rd_h
    |}]
;;

let check_run ?(v2 = false) wave =
  let t = H.create () in
  let spec = (if v2 then Protocols.lpc_monitor_v2 else Protocols.lpc_monitor) ~lclk ~lframe ~lad0 ~waits:(8 * 80) in
  if v2 then H.load_v2 t spec (Protocols.lpc_monitor_v2_host ~lad0) else H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.set t.i.host.rx_wm 31;
  let w = ref wave in
  t.device <- (fun ~out:_ ~oe:_ -> match !w with d :: rest -> w := rest; d | [] -> 0xF2);
  H.start t ~role:Layout.Role.check ();
  let got = ref [] and log = ref [] in
  let t0 = t.cycle in
  while t.cycle - t0 < List.length wave + 100 do
    if not (H.getb t.o.status.irq) then H.cycle t
    else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
    else (got := !got @ [ H.drain_rx t ]; H.pulse t t.i.host.irq_ack 1)
  done;
  List.iter !got ~f:(fun c ->
    match c with
    | [ ty; ah; al; d ] -> printf "%s %02x%02x %02x\n" (if ty = (if v2 then 0x02 else 0x80) then "write" else "read ") ah al (swap d)
    | l -> printf "cycle bytes %s\n" (hex l));
  let rest = H.drain_rx t in
  if not (List.is_empty rest) then printf "  left in the RX FIFO: %s\n" (hex rest);
  List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
  printf "  monitor drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
;;

let%expect_test "LPC monitor (Check): I/O cycles, then a bad SYNC, too many waits, a fast LCLK" =
  let run = check_run ~v2:false in
  run (bus_wave [ `W (0x0080, 0x5A); `R 0x0080; `R 0x0013 ]);
  run (bus_wave ~bad_sync:true [ `R 0x0013 ] @ bus_wave [ `R 0x0014 ]);
  run (bus_wave ~waits:12 [ `R 0x0013 ] @ bus_wave [ `R 0x0014 ]);
  run (bus_wave ~lhp:10 [ `R 0x0013 ] @ bus_wave [ `R 0x0014 ]);
  [%expect {|
    write 0080 5a
    read  0080 5a
    read  0013 f7
      monitor drove the pins: false
    cycle bytes 00 00 13 00 00 14 40
      UNEXPECTED in sync_r
      monitor drove the pins: false
    cycle bytes 00 00 13 00 00 14 40
      TIMEOUT in sync_r
      monitor drove the pins: false
    cycle bytes 00 00 00 14 40
      TIMEOUT in fast
      monitor drove the pins: false
    |}]
;;

let%expect_test "LPC monitor v2 (4 LAD pins per shift, commit): the same lines, then LCLK half periods 14, 12, 10" =
  let run = check_run ~v2:true in
  run (bus_wave [ `W (0x0080, 0x5A); `R 0x0080; `R 0x0013 ]);
  run (bus_wave ~bad_sync:true [ `R 0x0013 ] @ bus_wave [ `R 0x0014 ]);
  run (bus_wave ~waits:12 [ `R 0x0013 ] @ bus_wave [ `R 0x0014 ]);
  (* 10 is v1's "fast" case; at 6 the monitor cannot follow, and says so *)
  List.iter [ 14; 12; 10; 6 ] ~f:(fun lhp ->
    printf "-- v2, half period %d\n" lhp;
    run (bus_wave ~lhp [ `W (0x0080, 0x5A); `R 0x0013 ] @ bus_wave [ `R 0x0014 ]));
  [%expect {|
    write 0080 5a
    read  0080 5a
    read  0013 f7
      monitor drove the pins: false
    read  0014 04
      UNEXPECTED in sync_r
      monitor drove the pins: false
    read  0014 04
      TIMEOUT in sync_r
      monitor drove the pins: false
    -- v2, half period 14
    write 0080 5a
    read  0013 f7
    read  0014 04
      monitor drove the pins: false
    -- v2, half period 12
    write 0080 5a
    read  0013 f7
    read  0014 04
      monitor drove the pins: false
    -- v2, half period 10
    write 0080 5a
    read  0013 f7
    read  0014 04
      monitor drove the pins: false
    -- v2, half period 6
    read  0014 04
      TIMEOUT in fast
      TIMEOUT in fast
      monitor drove the pins: false
    |}]
;;

let%expect_test "LPC spec sizes and compiler warnings" =
  List.iter [ Protocols.lpc_host ~lclk ~lframe ~lad0 ~hp ~waits:8; Protocols.lpc_monitor ~lclk ~lframe ~lad0 ~waits:640; Protocols.lpc_host_v2 ~lclk ~lframe ~lad0 ~hp ~waits:8; Protocols.lpc_monitor_v2 ~lclk ~lframe ~lad0 ~waits:640 ] ~f:(fun (s : Spec.t) ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    lpc_host: 32 locations, warnings []
    lpc_monitor: 47 locations, warnings []
    lpc_host_v2: 26 locations, warnings []
    lpc_monitor_v2: 29 locations, warnings []
    |}]
;;
