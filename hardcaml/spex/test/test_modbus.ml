(* Modbus RTU (WO-4.2 batch 2, 2026-12-07).
   The oracle is a slave model written from the Modbus over Serial Line specification as
   remembered, not from the specs: RTU characters are 11 bits, here 8E1 (start, 8 data bits
   LSB first, even parity, stop); a frame's characters follow each other with at most 1.5
   character times of silence (more and the frame is incomplete: discarded); frames are
   separated by at least 3.5 character times (fixed 750 us and 1.75 ms above 19200 baud); a
   frame is the slave address, the function code, data and a CRC-16 (polynomial 0xA001
   reflected, initial 0xFFFF) sent low byte first; Read Holding Registers (0x03) asks for a
   start address and a count (2 bytes each) and is answered with a byte count and the
   registers, high byte first [Memory: Modbus over Serial Line V1.02 sections 2.5.1, and the
   Modbus Application Protocol V1.1b; not re-read]. Time: the runs use a 4 MHz engine clock
   (19200 baud: 208 cycles per bit) so that frames stay short; at 40 MHz (2083 cycles per
   bit) the specs are compiled in the sizes test.
   Measured (2026-12-07): the master's request (11 03 00 02 00 03 + CRC) reaches the slave
   model with good parity and CRC, characters back to back, DE framing the request; it reads
   the 11-byte response (one IRQ; the host finds the CRC good, or bad for a planted error) and
   logs a parity error (TIMEOUT in "rpar"), a 2.3-character gap (TIMEOUT in "gap_bad") and no
   answer within 100 ms (TIMEOUT in "wait"). The monitor reads request and response as two
   frames and logs a parity error, a 2-character gap, frames only 2 characters apart (the
   second taken as a gap in the first) and a low stop bit (TIMEOUT in "rstop"); after each
   fault the bytes so far stay in the FIFO ahead of the next frame (no flush; the host's CRC
   check rejects the merged frame).
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: master: odd parity; DE not raised; a 2-bit gap between characters; no response
   timeout; no IRQ. Receive half: odd parity; a gap limit of 3.5; the stop bit not checked
   (survived at first: no test had a low stop bit; that case is new); the frame end at 1.5; MSB
   first. Monitor: no IRQ; no silence before a frame. Four first tries did not build or matched
   three places: rewritten. *)

open! Base
open! Stdio
open Spex
module H = Harness

let txd, rxd, de = 0, 1, 2
let n = 208
let t15 = 33 * n / 2 / 8
let t35 = 77 * n / 2 / 8
let tresp = 4_000 * 100 / 512 (* 100 ms at 4 MHz *)
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

let crc16 bytes =
  List.fold bytes ~init:0xFFFF ~f:(fun c b ->
    let c = ref (c lxor b) in
    for _ = 1 to 8 do c := if !c land 1 = 1 then (!c lsr 1) lxor 0xA001 else !c lsr 1 done;
    !c)
;;

let with_crc b = let c = crc16 b in b @ [ c land 0xFF; c lsr 8 ]
let crc_ok b = match List.rev b with hi :: lo :: rest -> crc16 (List.rev rest) = (hi lsl 8) lor lo | _ -> false

(* one 8E1 character as levels, one per cycle; [bad_par] flips the parity *)
let char ?(bad_par = false) ?(bad_stop = false) x =
  let bits = List.init 8 ~f:(fun i -> (x lsr i) land 1) in
  let par = (List.count bits ~f:(fun b -> b = 1) % 2) lxor if bad_par then 1 else 0 in
  List.concat_map ([ 0 ] @ bits @ [ par; (if bad_stop then 0 else 1) ]) ~f:(fun b -> List.init n ~f:(fun _ -> b))
;;

(* a frame's levels; [gap_after] (index, cycles of silence) *)
let frame ?(bad_par = -1) ?(bad_stop = -1) ?(gap_after = (-1, 0)) bytes =
  List.concat_mapi bytes ~f:(fun i x -> char ~bad_par:(i = bad_par) ~bad_stop:(i = bad_stop) x @ if i = fst gap_after then List.init (snd gap_after) ~f:(fun _ -> 1) else [])
;;

(* ---- the slave: decodes the request from TXD while DE is high, answers on RXD ---- *)
type slave = { addr : int; regs : int array; mutable now : int; mutable prev : int; mutable start : int; mutable cur : int list; mutable bytes : int list; mutable last_end : int; mutable errs : string list; mutable reply : int list; mutable seen : string list; mutable gaps : int list; fault : [ `None | `Silent | `Bad_par | `Gap | `Bad_crc ] }

let slave ?(fault = `None) addr = { addr; regs = Array.init 16 ~f:(fun i -> 0x1000 + (i * 0x111)); now = 0; prev = 1; start = -1; cur = []; bytes = []; last_end = -1; errs = []; reply = []; seen = []; gaps = []; fault }

let answer s req =
  match req with
  | [ a; 0x03; sh; sl; ch; cl; _; _ ] when a = s.addr ->
    let st = (sh lsl 8) lor sl and cnt = (ch lsl 8) lor cl in
    let data = List.concat (List.init cnt ~f:(fun i -> let r = s.regs.(st + i) in [ r lsr 8; r land 0xFF ])) in
    let b = with_crc ([ a; 0x03; 2 * cnt ] @ data) in
    let b = if Poly.equal s.fault `Bad_crc then List.mapi b ~f:(fun i x -> if i = List.length b - 1 then x lxor 1 else x) else b in
    (match s.fault with
     | `Silent -> []
     | `Bad_par -> frame ~bad_par:3 b
     | `Gap -> frame ~gap_after:(2, 25 * n) b
     | _ -> frame b)
  | _ -> []
;;

let sstep s ~line ~drive_en =
  (* the request: 8E1 at TXD while DE is high *)
  let x = if drive_en then line else 1 in
  if s.start < 0 && x = 0 && s.prev = 1 then (
    if s.last_end >= 0 && not (List.is_empty s.bytes) then s.gaps <- (s.now - s.last_end) :: s.gaps;
    s.start <- s.now);
  if s.start >= 0 then (
    let k = (s.now - s.start - (n / 2)) in
    if k >= 0 && k % n = 0 then (
      let i = k / n in
      if i >= 1 && i <= 9 then s.cur <- s.cur @ [ x ];
      if i = 10 then (
        let bits = s.cur in
        let v = List.foldi (List.take bits 8) ~init:0 ~f:(fun j a b -> a lor (b lsl j)) in
        if List.count bits ~f:(fun b -> b = 1) % 2 <> 0 then s.errs <- s.errs @ [ "parity" ];
        if x <> 1 then s.errs <- s.errs @ [ "stop" ];
        s.bytes <- s.bytes @ [ v ];
        s.cur <- [];
        s.start <- -1;
        s.last_end <- s.now + (n / 2))));
  (* 3.5 characters of silence: the request ends; the answer after another 3.5 *)
  if s.start < 0 && (not (List.is_empty s.bytes)) && s.now = s.last_end + (77 * n / 2) then (
    let req = s.bytes in
    s.seen <- s.seen @ [ Printf.sprintf "%s (CRC %s%s)" (hex req) (if crc_ok req then "good" else "bad") (String.concat (List.map s.errs ~f:(( ^ ) ", "))) ];
    s.bytes <- []; s.errs <- [];
    if crc_ok req then s.reply <- List.init (77 * n / 2) ~f:(fun _ -> 1) @ answer s req);
  s.prev <- x;
  s.now <- s.now + 1;
  match s.reply with b :: rest -> s.reply <- rest; b | [] -> 1
;;

(* the host's view of a response *)
let show bytes = Printf.sprintf "%s (CRC %s)" (hex bytes) (if crc_ok bytes then "good" else "bad")

(* ---- Drive ---- *)

let%expect_test "Modbus RTU master (Drive): Read Holding Registers, then a bad-parity, a gapped, a bad-CRC and no answer" =
  let run ?fault ?(cycles = 60 * 11 * n) req =
    let t = H.create () in
    let spec = Protocols.modbus_master ~txd ~rxd ~de ~n ~t15 ~t35 ~tresp in
    H.load t spec;
    H.set t.i.host.recover_loc 0;
    H.set t.i.host.rx_wm 31;
    let s = slave ?fault 0x11 in
    let out = ref 1 in
    t.device <- (fun ~out:o ~oe -> let lv = H.pullups ~out:o ~oe in let r = sstep s ~line:(lv land 1) ~drive_en:((lv lsr de) land 1 = 1) in out := r; (lv land lnot (1 lsl rxd)) lor (r lsl rxd));
    H.start t ();
    let b = with_crc req in
    List.iteri b ~f:(fun i x -> H.set t.i.host.tx_data x; H.set t.i.host.tx_mark (if i = List.length b - 1 then 1 else 0); H.pulse t t.i.host.tx_push 1);
    H.set t.i.host.tx_mark 0;
    let got = ref [] and log = ref [] in
    let t0 = t.cycle in
    while t.cycle - t0 < cycles do
      if not (H.getb t.o.status.irq) then H.cycle t
      else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
      else (got := !got @ [ H.drain_rx t ]; H.pulse t t.i.host.irq_ack 1; H.cycle t)
    done;
    List.iter s.seen ~f:(printf "slave saw: %s\n");
    printf "  gaps between request characters: %s cycles\n" (String.concat ~sep:" " (List.map (List.dedup_and_sort s.gaps ~compare) ~f:Int.to_string));
    List.iter !got ~f:(fun r -> printf "  response: %s\n" (show r));
    let rest = H.drain_rx t in
    if not (List.is_empty rest) then printf "  left in the FIFO: %s\n" (hex rest);
    List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name)
  in
  let req = [ 0x11; 0x03; 0x00; 0x02; 0x00; 0x03 ] in
  run req;
  run ~fault:`Bad_par req;
  run ~fault:`Gap req;
  run ~fault:`Bad_crc req;
  (* the response timeout is 100 ms: 400k cycles *)
  run ~fault:`Silent ~cycles:450_000 req;
  [%expect {|
    slave saw: 11 03 00 02 00 03 a6 9b (CRC good)
      gaps between request characters: 0 cycles
      response: 11 03 06 12 22 13 33 14 44 ec 78 (CRC good)
    slave saw: 11 03 00 02 00 03 a6 9b (CRC good)
      gaps between request characters: 0 cycles
      left in the FIFO: 11 03 06
      TIMEOUT in rpar
    slave saw: 11 03 00 02 00 03 a6 9b (CRC good)
      gaps between request characters: 0 cycles
      left in the FIFO: 11 03 06
      TIMEOUT in gap_bad
    slave saw: 11 03 00 02 00 03 a6 9b (CRC good)
      gaps between request characters: 0 cycles
      response: 11 03 06 12 22 13 33 14 44 ec 79 (CRC bad)
    slave saw: 11 03 00 02 00 03 a6 9b (CRC good)
      gaps between request characters: 0 cycles
      TIMEOUT in wait
    |}]
;;

(* ---- Check ---- *)

let%expect_test "Modbus RTU monitor (Check): request and response, then a parity error, a 2-character gap, frames 2 characters apart, a low stop bit" =
  let run wv =
    let t = H.create () in
    let spec = Protocols.modbus_monitor ~rxd ~n ~t15 ~t35 in
    H.load t spec;
    H.set t.i.host.recover_loc 0;
    H.set t.i.host.rx_wm 31;
    let w = ref wv in
    t.device <- (fun ~out:_ ~oe:_ -> match !w with x :: rest -> w := rest; x lsl rxd | [] -> 1 lsl rxd);
    H.start t ~role:Layout.Role.check ();
    let got = ref [] and log = ref [] in
    let t0 = t.cycle and len = List.length wv in
    while t.cycle - t0 < len + 50 do
      if not (H.getb t.o.status.irq) then H.cycle t
      else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
      else (got := !got @ [ H.drain_rx t ]; H.pulse t t.i.host.irq_ack 1; H.cycle t)
    done;
    List.iter !got ~f:(fun r -> printf "frame: %s\n" (show r));
    let rest = H.drain_rx t in
    if not (List.is_empty rest) then printf "  left in the FIFO: %s\n" (hex rest);
    List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
    printf "  monitor drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
  in
  let quiet k = List.init (k * 11 * n) ~f:(fun _ -> 1) in
  let req = with_crc [ 0x11; 0x03; 0x00; 0x02; 0x00; 0x03 ] and rsp = with_crc [ 0x11; 0x03; 0x06; 0x12; 0x22; 0x13; 0x33; 0x14; 0x44 ] in
  run (quiet 5 @ frame req @ quiet 5 @ frame rsp @ quiet 5);
  run (quiet 5 @ frame ~bad_par:2 req @ quiet 5 @ frame rsp @ quiet 5);
  run (quiet 5 @ frame ~gap_after:(3, 22 * n) req @ quiet 5 @ frame rsp @ quiet 5);
  run (quiet 5 @ frame req @ quiet 2 @ frame rsp @ quiet 5 @ frame req @ quiet 5);
  run (quiet 5 @ frame ~bad_stop:4 req @ quiet 5 @ frame rsp @ quiet 5);
  [%expect {|
    frame: 11 03 00 02 00 03 a6 9b (CRC good)
    frame: 11 03 06 12 22 13 33 14 44 ec 78 (CRC good)
      monitor drove the pins: false
    frame: 11 03 11 03 06 12 22 13 33 14 44 ec 78 (CRC bad)
      TIMEOUT in rpar
      monitor drove the pins: false
    frame: 11 03 00 02 11 03 06 12 22 13 33 14 44 ec 78 (CRC bad)
      TIMEOUT in gap_bad
      monitor drove the pins: false
    frame: 11 03 00 02 00 03 a6 9b 11 03 00 02 00 03 a6 9b (CRC bad)
      TIMEOUT in gap_bad
      monitor drove the pins: false
    frame: 11 03 00 02 11 03 06 12 22 13 33 14 44 ec 78 (CRC bad)
      TIMEOUT in rstop
      monitor drove the pins: false
    |}]
;;

(* Phase 5 (2026-12-09): the monitor v2 checks the CRC on chip (R7) and commits good frames
   (R5). Same lines as above plus a frame with a bad CRC. The oracle is the standard's frame
   rules (above): the host must read exactly the frames that are whole, have good parity
   and stop bits, no gap over 1.5 characters and a good CRC; every other frame is a
   violation and none of its bytes reach the host. Planted bugs: mutation/mutate.py
   "phase5:" (CRC not checked, commit missing, CRC not restarted per frame). *)
let%expect_test "Modbus RTU monitor v2 (CRC on chip, frame commit): only good frames reach the host" =
  let run wv =
    let t = H.create () in
    let spec = Protocols.modbus_monitor_v2 ~rxd ~n ~t15 ~t35 in
    ignore (Spec.compile ~warn:(printf "warning: %s\n") ~host:Protocols.modbus_v2_host spec : _ array);
    H.load t spec;
    H.set t.i.host.recover_loc 0;
    H.set t.i.host.rx_wm 31;
    H.set t.i.host.rx_commit 1;
    H.set t.i.host.crc_cfg 2;
    let w = ref wv in
    t.device <- (fun ~out:_ ~oe:_ -> match !w with x :: rest -> w := rest; x lsl rxd | [] -> 1 lsl rxd);
    H.start t ~role:Layout.Role.check ();
    let got = ref [] and log = ref [] in
    let t0 = t.cycle and len = List.length wv in
    while t.cycle - t0 < len + 50 do
      if not (H.getb t.o.status.irq) then H.cycle t
      else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
      else (got := !got @ [ H.drain_rx t ]; H.pulse t t.i.host.irq_ack 1; H.cycle t)
    done;
    List.iter !got ~f:(fun r -> printf "frame: %s\n" (show r));
    let rest = H.drain_rx t in
    if not (List.is_empty rest) then printf "  left in the FIFO: %s\n" (hex rest);
    List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name)
  in
  let quiet k = List.init (k * 11 * n) ~f:(fun _ -> 1) in
  let req = with_crc [ 0x11; 0x03; 0x00; 0x02; 0x00; 0x03 ] and rsp = with_crc [ 0x11; 0x03; 0x06; 0x12; 0x22; 0x13; 0x33; 0x14; 0x44 ] in
  let bad_crc = List.mapi rsp ~f:(fun i b -> if i = 10 then b lxor 1 else b) in
  printf "-- good request and response\n"; run (quiet 5 @ frame req @ quiet 5 @ frame rsp @ quiet 5);
  printf "-- parity error in the request\n"; run (quiet 5 @ frame ~bad_par:2 req @ quiet 5 @ frame rsp @ quiet 5);
  printf "-- 2-character gap in the request\n"; run (quiet 5 @ frame ~gap_after:(3, 22 * n) req @ quiet 5 @ frame rsp @ quiet 5);
  printf "-- frames 2 characters apart\n"; run (quiet 5 @ frame req @ quiet 2 @ frame rsp @ quiet 5 @ frame req @ quiet 5);
  printf "-- low stop bit in the request\n"; run (quiet 5 @ frame ~bad_stop:4 req @ quiet 5 @ frame rsp @ quiet 5);
  printf "-- bad CRC in the response\n"; run (quiet 5 @ frame req @ quiet 5 @ frame bad_crc @ quiet 5 @ frame req @ quiet 5);
  [%expect {|
    -- good request and response
    frame: 11 03 00 02 00 03 a6 9b (CRC good)
    frame: 11 03 06 12 22 13 33 14 44 ec 78 (CRC good)
    -- parity error in the request
    frame: 11 03 06 12 22 13 33 14 44 ec 78 (CRC good)
      TIMEOUT in rpar
    -- 2-character gap in the request
    frame: 11 03 06 12 22 13 33 14 44 ec 78 (CRC good)
      TIMEOUT in gap_bad
    -- frames 2 characters apart
    frame: 11 03 00 02 00 03 a6 9b (CRC good)
      TIMEOUT in gap_bad
    -- low stop bit in the request
    frame: 11 03 06 12 22 13 33 14 44 ec 78 (CRC good)
      TIMEOUT in rstop
    -- bad CRC in the response
    frame: 11 03 00 02 00 03 a6 9b (CRC good)
    frame: 11 03 00 02 00 03 a6 9b (CRC good)
      TIMEOUT in crc_bad
    |}]
;;

let%expect_test "Modbus RTU spec sizes (at 40 MHz, 19200 baud)" =
  let n = 2083 in
  let t15 = 33 * n / 2 / 8 and t35 = 77 * n / 2 / 8 and tresp = 40_000 * 100 / 512 in
  List.iter [ Protocols.modbus_master ~txd ~rxd ~de ~n ~t15 ~t35 ~tresp; Protocols.modbus_monitor ~rxd ~n ~t15 ~t35; Protocols.modbus_monitor_v2 ~rxd ~n ~t15 ~t35 ] ~f:(fun (s : Spec.t) ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    modbus_master: 15 locations, warnings []
    modbus_monitor: 9 locations, warnings []
    modbus_monitor_v2: 10 locations, warnings []
    |}]
;;
