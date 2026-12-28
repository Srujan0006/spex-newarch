(* SWD, Arm Serial Wire Debug (Phase 4, WO-4.1).
   The oracle is an SW-DP target written from the ADIv5 rules, not from the specs: both
   sides sample SWDIO on SWCLK's rising edge, the target changes it after a rise; a line
   reset is at least 50 ones, and the JTAG-to-SWD sequence 0xE79E (LSB first) after a
   line reset selects SWD; a request is Start (1), APnDP, RnW, A[2], A[3], even parity
   over those four, Stop (0), Park (1); then one turnaround cycle, a 3-bit ACK (OK =
   1, 0, 0 in order; WAIT = 0, 1, 0), and for a read 32 data bits LSB first, even parity
   and a turnaround; for a write a turnaround, then 32 data bits and parity from the host.
   A request with a bad parity, stop or park bit gets no answer and the target waits
   for a line reset. DP registers: DPIDR (read, A 0x0), CTRL/STAT (A 0x4), SELECT (write,
   A 0x8), RDBUFF (read, A 0xC) [Memory: Arm ADIv5.2, chapter B4; not re-read].
   Measured (2026-12-05): connect (line reset, JTAG-to-SWD, line reset, idle), DPIDR,
   a write and read-back of CTRL/STAT all match the target; SWCLK period exactly 2 hp
   inside a transaction, no SWDIO contention, the host never changes SWDIO while SWCLK
   is high; a WAIT stops the engine with the ACK pushed (0x02, right-aligned by a partial
   push since R2, 2026-12-06; 0x40 before) and the FIFO consumed,
   and after a restart the retry succeeds; ACK 0 0 0 also stops it; write data pushed
   2000 cycles late stretches SWCLK (1794-cycle period) and arrives intact; hp 6 works.
   SWCLK needs a pull-down: a restart releases the pins (with a pull-up the restart
   made a rising edge and the retry failed). The monitor decodes the same traffic
   (connect quietly, then request, data and parity bytes; since R2 the read parity and
   the ACK arrive right-aligned, 0x00 or 0x01) and logs a bad-parity read
   (no ACK) and a low Park bit at the predicted cycle.
   Planted bugs (by hand in src/protocols.ml, one at a time, 2026-12-05), each killed:
   host: ACK bit 0 not checked; no turnaround before write data; SWDIO not released
   after Park; write parity not sent; no SWCLK stretch; a bad ACK without the
   turnaround; read data MSB first. Monitor: Park not checked; an ACK of 1 1 accepted;
   Stop 1 not treated as a line reset; a turnaround before read data. *)

open! Base
open! Stdio
open Spex
module H = Harness

let clk, dio = 0, 1
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let parity32 v = Int.popcount (v land 0xFFFF_FFFF) land 1
let dpidr = 0x2BA0_1477

(* the request byte, LSB first: Start, APnDP, RnW, A[2], A[3], parity, Stop, Park *)
let request ?(bad_parity = false) ~ap ~rnw ~a () =
  let a2 = (a lsr 2) land 1
  and a3 = (a lsr 3) land 1 in
  let p = (ap + rnw + a2 + a3) land 1 lxor if bad_parity then 1 else 0 in
  1 lor (ap lsl 1) lor (rnw lsl 2) lor (a2 lsl 3) lor (a3 lsl 4) lor (p lsl 5) lor (0 lsl 6) lor (1 lsl 7)
;;

let bytes32 v = List.init 4 ~f:(fun k -> (v lsr (8 * k)) land 0xFF)
let raw b = [ 0x00; b ]
let read_cmd ~ap ~a = [ 0x01; request ~ap ~rnw:1 ~a () ]
let write_cmd ~ap ~a v = [ 0x03; request ~ap ~rnw:0 ~a () ] @ bytes32 v @ [ parity32 v ]
let line_reset = List.concat (List.init 7 ~f:(fun _ -> raw 0xFF))
let connect = line_reset @ raw 0x9E @ raw 0xE7 @ line_reset @ raw 0x00

(* ---- the target oracle ---- *)
type phase =
  | Off (* SWD not selected, or locked out: waits for a line reset *)
  | Idle
  | Req of int list (* request bits after Start, newest first *)
  | Turn of int * (unit -> unit) (* rises left, then *)
  | Drive of int list * (unit -> unit) (* bits to put out after the next rises *)
  | Recv of int list (* write data bits received, newest first *)

type target =
  { mutable phase : phase
  ; mutable ones : int
  ; mutable last16 : int
  ; mutable selected : bool
  ; mutable out : int option (* the target's SWDIO drive *)
  ; mutable prev_clk : int
  ; mutable ctrl_stat : int
  ; mutable select : int
  ; mutable waits : int (* answer WAIT to this many requests *)
  ; mutable ack_override : int list option (* answer every request with these ACK bits *)
  ; mutable log : string list
  ; mutable write_req : int (* A of the write in progress *)
  ; mutable contention : int
  ; mutable now : int
  ; mutable last_rise : int
  ; mutable periods : int list
  ; mutable host_change_hi : int (* host SWDIO changes while SWCLK high *)
  ; mutable prev_host : int * int
  }

let create_target () =
  { phase = Off
  ; ones = 0
  ; last16 = 0
  ; selected = false
  ; out = None
  ; prev_clk = 0
  ; ctrl_stat = 0
  ; select = 0
  ; waits = 0
  ; ack_override = None
  ; log = []
  ; write_req = 0
  ; contention = 0
  ; now = 0
  ; last_rise = -1
  ; periods = []
  ; host_change_hi = 0
  ; prev_host = 0, 0
  }
;;

let note d s = d.log <- s :: d.log

let read_reg d a =
  match a with
  | 0x0 -> dpidr
  | 0x4 -> d.ctrl_stat
  | 0xC -> 0
  | _ -> 0
;;

(* one rising edge: sample [v], then set the next output *)
let on_rise d v =
  (* line reset and JTAG-to-SWD selection watch every sampled bit *)
  d.ones <- (if v = 1 then d.ones + 1 else 0);
  d.last16 <- ((d.last16 lsr 1) lor (v lsl 15)) land 0xFFFF;
  if d.ones = 50
  then (
    d.phase <- Off;
    d.out <- None;
    if d.selected then note d "line reset");
  if d.last16 = 0xE79E && not d.selected
  then (
    d.selected <- true;
    note d "SWD selected");
  match d.phase with
  | Off -> if d.selected && (d.last16 lsr 14) land 0x3 = 0 then d.phase <- Idle (* two idle bits *)
  | Idle -> if v = 1 then d.phase <- Req []
  | Req bits ->
    let bits = v :: bits in
    if List.length bits < 7
    then d.phase <- Req bits
    else (
      match List.rev bits with
      | [ ap; rnw; a2; a3; p; stop; park ] ->
        let a = (a2 lsl 2) lor (a3 lsl 3) in
        if (ap + rnw + a2 + a3 + p) land 1 <> 0 || stop <> 0 || park <> 1
        then (
          note d "bad request: no answer";
          d.phase <- Off)
        else if Option.is_some d.ack_override
        then (
          note d "ACK override";
          let a = Option.value_exn d.ack_override in
          d.phase <- Turn (1, fun () -> d.phase <- Drive (a, fun () -> d.phase <- Turn (1, fun () -> d.phase <- Idle))))
        else if d.waits > 0
        then (
          d.waits <- d.waits - 1;
          note d "WAIT";
          d.phase
          <- Turn
               ( 1
               , fun () ->
                   d.phase <- Drive ([ 0; 1; 0 ], fun () -> d.phase <- Turn (1, fun () -> d.phase <- Idle)) ))
        else if rnw = 1
        then (
          let value = if ap = 1 then 0 else read_reg d a in
          note d (Printf.sprintf "read %s 0x%X = %08x" (if ap = 1 then "AP" else "DP") a value);
          let data = List.init 32 ~f:(fun k -> (value lsr k) land 1) @ [ parity32 value ] in
          d.phase
          <- Turn
               ( 1
               , fun () ->
                   d.phase <- Drive ([ 1; 0; 0 ] @ data, fun () -> d.phase <- Turn (1, fun () -> d.phase <- Idle)) ))
        else (
          d.write_req <- a;
          d.phase
          <- Turn
               (1, fun () -> d.phase <- Drive ([ 1; 0; 0 ], fun () -> d.phase <- Turn (1, fun () -> d.phase <- Recv []))))
      | _ -> assert false)
  | Turn (k, next) -> if k > 1 then d.phase <- Turn (k - 1, next) else next ()
  | Drive _ -> ()
  | Recv bits ->
    let bits = v :: bits in
    if List.length bits < 33
    then d.phase <- Recv bits
    else (
      let bs = List.rev bits in
      let value = List.foldi (List.take bs 32) ~init:0 ~f:(fun k acc b -> acc lor (b lsl k)) in
      let p = List.last_exn bs in
      if p <> parity32 value
      then note d (Printf.sprintf "write DP 0x%X = %08x: PARITY BAD" d.write_req value)
      else (
        note d (Printf.sprintf "write DP 0x%X = %08x" d.write_req value);
        if d.write_req = 0x4 then d.ctrl_stat <- value;
        if d.write_req = 0x8 then d.select <- value);
      d.phase <- Idle)
;;

(* after the sampling at a rise, the target's output for the next period *)
let drive_after_rise d =
  match d.phase with
  | Drive (b :: rest, next) ->
    (* the bit is put out now and sampled by the host at the next rise; the target lets
       go of the line after that rise *)
    d.out <- Some b;
    d.phase <- Drive (rest, next)
  | Drive ([], next) ->
    d.out <- None;
    next ()
  | _ -> d.out <- None
;;

let target_device (d : target) ~out ~oe =
  d.now <- d.now + 1;
  let host_oe = (oe lsr dio) land 1 = 1
  and host_v = (out lsr dio) land 1 in
  (* SWCLK has a pull-down: the engine releases its pins while it restarts *)
  let c = if (oe lsr clk) land 1 = 1 then (out lsr clk) land 1 else 0 in
  if host_oe && Option.is_some d.out then d.contention <- d.contention + 1;
  let line = if host_oe then host_v else Option.value d.out ~default:1 in
  let host = Bool.to_int host_oe, host_v in
  if (not (Poly.equal host d.prev_host)) && c = 1 && d.prev_clk = 1 then d.host_change_hi <- d.host_change_hi + 1;
  d.prev_host <- host;
  if d.prev_clk = 0 && c = 1
  then (
    if d.last_rise >= 0 then d.periods <- (d.now - d.last_rise) :: d.periods;
    d.last_rise <- d.now;
    on_rise d line;
    drive_after_rise d);
  d.prev_clk <- c;
  let lines = H.pullups ~out ~oe in
  lines land lnot ((1 lsl dio) lor (1 lsl clk)) lor (line lsl dio) lor (c lsl clk)
;;

let host ?(hp = 8) () =
  let t = H.create () in
  H.load t (Protocols.swd_host ~clk ~dio ~hp);
  let d = create_target () in
  t.device <- target_device d;
  H.start t ();
  t, d
;;

(* push a command stream in FIFO-sized pieces, running until the engine is idle *)
let run t (d : target) cmds =
  List.iter (List.chunks_of cmds ~length:16) ~f:(fun ch ->
    H.feed t ch;
    H.cycles t 3000);
  printf "RX [%s]\n" (hex (H.drain_rx t));
  List.iter (List.rev d.log) ~f:(printf "  target: %s\n");
  d.log <- [];
  List.iter (H.drain_vlog t) ~f:(fun v -> printf "  violation %s\n" (H.kind_name v.kind))
;;

let timing (d : target) =
  let inside = List.filter d.periods ~f:(fun p -> p < 100) in
  printf
    "SWCLK period %d..%d cycles inside commands; SWDIO contention cycles %d; host changes while SWCLK high %d\n"
    (List.fold inside ~init:Int.max_value ~f:Int.min)
    (List.fold inside ~init:0 ~f:Int.max)
    d.contention
    d.host_change_hi
;;

let%expect_test "SWD host (Drive): connect, read DPIDR, write and read back CTRL/STAT" =
  let t, d = host () in
  run t d connect;
  run t d (read_cmd ~ap:0 ~a:0x0);
  printf "expected DPIDR bytes [%s], parity bit %d (bit 7 of the fifth byte)\n" (hex (bytes32 dpidr)) (parity32 dpidr);
  run t d (write_cmd ~ap:0 ~a:0x4 0x5000_0000 @ read_cmd ~ap:0 ~a:0x4);
  timing d;
  [%expect {|
    RX []
      target: SWD selected
      target: line reset
    RX [77 14 a0 2b 00]
      target: read DP 0x0 = 2ba01477
    expected DPIDR bytes [77 14 a0 2b], parity bit 0 (bit 7 of the fifth byte)
    RX [00 00 00 50 00]
      target: write DP 0x4 = 50000000
      target: read DP 0x4 = 50000000
    SWCLK period 16..38 cycles inside commands; SWDIO contention cycles 0; host changes while SWCLK high 0
    |}]
;;




let%expect_test "SWD host (Drive): a WAIT answer stops the engine; a restart retries" =
  let t, d = host () in
  run t d connect;
  d.waits <- 1;
  run t d (write_cmd ~ap:0 ~a:0x4 0x1234_5678);
  let spec = Protocols.swd_host ~clk ~dio ~hp:8 in
  printf "engine in %s, IRQ %b, TX FIFO empty %b\n"
    (List.nth_exn spec.locs (H.get t.o.status.cur_loc)).name
    (H.getb t.o.status.irq)
    (H.getb t.o.status.tx_empty);
  H.start t ();
  run t d (write_cmd ~ap:0 ~a:0x4 0x1234_5678 @ read_cmd ~ap:0 ~a:0x4);
  timing d;
  [%expect {|
    RX []
      target: SWD selected
      target: line reset
    RX [02]
      target: WAIT
    engine in nak, IRQ true, TX FIFO empty true
    RX [78 56 34 12 01]
      target: write DP 0x4 = 12345678
      target: read DP 0x4 = 12345678
    SWCLK period 16..38 cycles inside commands; SWDIO contention cycles 0; host changes while SWCLK high 0
    |}]
;;

let%expect_test "SWD host (Drive): a target holding SWDIO low (ACK 0 0 0) is not OK" =
  let t, d = host () in
  run t d connect;
  d.ack_override <- Some [ 0; 0; 0 ];
  run t d (read_cmd ~ap:0 ~a:0x0);
  let spec = Protocols.swd_host ~clk ~dio ~hp:8 in
  printf "engine in %s\n" (List.nth_exn spec.locs (H.get t.o.status.cur_loc)).name;
  [%expect {|
    RX []
      target: SWD selected
      target: line reset
    RX [00]
      target: ACK override
    engine in nak
    |}]
;;

let%expect_test "SWD host (Drive): write data pushed late stretches SWCLK" =
  let t, d = host () in
  run t d connect;
  (* the header and request now, the data 2000 cycles later *)
  let cmd = write_cmd ~ap:0 ~a:0x4 0xCAFE_F00D in
  H.push_tx t (List.take cmd 2);
  H.cycles t 2000;
  d.periods <- [];
  H.push_tx t (List.drop cmd 2);
  run t d (read_cmd ~ap:0 ~a:0x4);
  printf "longest SWCLK period %d cycles (the turnaround waiting for the data)\n" (List.fold d.periods ~init:0 ~f:Int.max);
  timing d;
  [%expect {|
    RX []
      target: SWD selected
      target: line reset
    RX [0d f0 fe ca 00]
      target: write DP 0x4 = cafef00d
      target: read DP 0x4 = cafef00d
    longest SWCLK period 1800 cycles (the turnaround waiting for the data)
    SWCLK period 16..38 cycles inside commands; SWDIO contention cycles 0; host changes while SWCLK high 0
    |}]
;;

let%expect_test "SWD host (Drive) at the fastest SWCLK (half period 6)" =
  let t, d = host ~hp:6 () in
  run t d (connect @ read_cmd ~ap:0 ~a:0x0);
  [%expect {|
    RX [77 14 a0 2b 00]
      target: SWD selected
      target: line reset
      target: read DP 0x0 = 2ba01477
    |}]
;;


(* ---- Check: an SWD host in the testbench (from the ADIv5 rules above) drives SWCLK
   and SWDIO; the target oracle answers; the engine only watches ---- *)

(* one period per entry: the host's SWDIO for the period (None: released) *)
let read_periods ?bad_parity ~ap ~a () =
  let rq = request ?bad_parity ~ap ~rnw:1 ~a () in
  List.init 8 ~f:(fun k -> Some ((rq lsr k) land 1)) @ List.init (1 + 3 + 33 + 1) ~f:(fun _ -> None)
;;

let write_periods ?(park = 1) ~ap ~a v =
  let rq = request ~ap ~rnw:0 ~a () land lnot 0x80 lor (park lsl 7) in
  List.init 8 ~f:(fun k -> Some ((rq lsr k) land 1))
  @ List.init (1 + 3 + 1) ~f:(fun _ -> None)
  @ List.init 32 ~f:(fun k -> Some ((v lsr k) land 1))
  @ [ Some (parity32 v) ]
;;

let raw_periods bytes = List.concat_map bytes ~f:(fun b -> List.init 8 ~f:(fun k -> Some ((b lsr k) land 1)))

let swd_bus ~hp periods (d : target) =
  (* the host changes SWDIO with SWCLK's fall: hp cycles low, then hp high *)
  let wave =
    List.concat_map periods ~f:(fun h -> List.init hp ~f:(fun _ -> 0, h) @ List.init hp ~f:(fun _ -> 1, h))
  in
  let wave = ref (List.init 20 ~f:(fun _ -> 0, Some 0) @ wave) in
  fun ~out:_ ~oe:_ ->
    let c, h =
      match !wave with
      | x :: rest ->
        wave := rest;
        x
      | [] -> 0, Some 0
    in
    let oe = (1 lsl clk) lor (match h with Some _ -> 1 lsl dio | None -> 0) in
    let out = (c lsl clk) lor (Option.value h ~default:0 lsl dio) in
    target_device d ~out ~oe
;;

let swd_monitor_run periods =
  let hp = 8 in
  let t = H.create () in
  let spec = Protocols.swd_monitor ~clk ~dio in
  H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.start t ~role:Layout.Role.check ();
  let d = create_target () in
  t.device <- swd_bus ~hp periods d;
  let t0 = t.cycle in
  let got = ref [] in
  while t.cycle - t0 < (List.length periods * 2 * hp) + 200 do
    if Queue.length t.model.rx_fifo >= 12 then got := !got @ H.drain_rx t (* the FIFO holds 16 bytes *) else H.cycle t
  done;
  printf "RX [%s]\n" (hex (!got @ H.drain_rx t));
  List.iter (List.rev d.log) ~f:(printf "  target: %s\n");
  List.iter (H.drain_vlog t) ~f:(fun v ->
    printf "  %s at bus cycle %d in %s\n" (H.kind_name v.kind) (v.ts - t0) (List.nth_exn spec.locs v.loc).name);
  printf "  engine drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
;;

let connect_periods =
  raw_periods ([ 0xFF; 0xFF; 0xFF; 0xFF; 0xFF; 0xFF; 0xFF ] @ [ 0x9E; 0xE7 ] @ [ 0xFF; 0xFF; 0xFF; 0xFF; 0xFF; 0xFF; 0xFF ] @ [ 0x00 ])
;;

let%expect_test "SWD monitor (Check): connect, read DPIDR, write and read CTRL/STAT; a bad request; a low Park bit" =
  let good =
    connect_periods
    @ read_periods ~ap:0 ~a:0x0 ()
    @ write_periods ~ap:0 ~a:0x4 0x5000_0000
    @ read_periods ~ap:0 ~a:0x4 ()
  in
  swd_monitor_run good;
  (* a read with a bad parity bit: the target does not answer (ACK reads 1 1 1) *)
  swd_monitor_run (connect_periods @ read_periods ~bad_parity:true ~ap:0 ~a:0x0 ());
  (* a write whose Park bit is 0; the target ignores it, so the data the host sends next
     sits where a request should be: the monitor parses it as one and logs it too *)
  swd_monitor_run (connect_periods @ write_periods ~park:0 ~ap:0 ~a:0x4 0x1);
  let hp = 8 in
  let c = List.length connect_periods in
  printf
    "predicted (+2 synchroniser): ACK bit 1 of the bad read at bus cycle %d, the Park rise at %d\n"
    (20 + ((c + 10) * 2 * hp) + hp + 2)
    (20 + ((c + 7) * 2 * hp) + hp + 2);
  [%expect {|
    RX [a5 77 14 a0 2b 00 a9 00 00 00 50 00 8d 00 00 00 50 00]
      target: SWD selected
      target: line reset
      target: read DP 0x0 = 2ba01477
      target: write DP 0x4 = 50000000
      target: read DP 0x4 = 50000000
      engine drove the pins: false
    RX [85]
      target: SWD selected
      target: line reset
      target: bad request: no answer
      UNEXPECTED at bus cycle 2366 in r_k1ok
      engine drove the pins: false
    RX []
      target: SWD selected
      target: line reset
      target: bad request: no answer
      UNEXPECTED at bus cycle 2318 in w_park
      UNEXPECTED at bus cycle 2446 in r_park
      engine drove the pins: false
    predicted (+2 synchroniser): ACK bit 1 of the bad read at bus cycle 2366, the Park rise at 2318
    |}]
;;


let%expect_test "SWD spec sizes and compiler warnings; duplicate location names are refused" =
  List.iter
    [ Protocols.swd_host ~clk ~dio ~hp:8; Protocols.swd_monitor ~clk ~dio ]
    ~f:(fun (s : Spec.t) ->
      printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  let dup : Spec.t =
    { name = "dup"; locs = [ Spec.loc "a" [ Spec.edge ~goto:"a" Spec.always Spec.nop ]; Spec.loc "a" [] ] }
  in
  (match Spec.compile dup with
   | _ -> printf "compiled\n"
   | exception e -> printf "%s\n" (Exn.to_string e));
  [%expect {|
    swd_host: 49 locations, warnings []
    swd_monitor: 42 locations, warnings []
    ("duplicate location name (an edge to it goes to the first)" dup a)
    |}]
;;
