(* SD / SDIO in SD mode, CMD line and 4-bit data (WO-4.2 batch 2, 2026-12-07).
   The oracle is an SD card model written from the SD Physical Layer specification as
   remembered, not from the specs: CMD and DAT change after CLK falls and are sampled on its
   rise; a command is 48 bits MSB first: start 0, direction 1 (host), 6-bit index, 32-bit
   argument, CRC7 (x^7 + x^3 + 1, from 0, over the first 40 bits), end 1; an R1 response is
   the same with direction 0 and the card status, after NCR = 2..64 clocks; CMD17 (read single
   block) is followed, NAC clocks after the response, by a start bit 0 on DAT3..DAT0, the
   block as nibbles (DAT3 the MSB, high nibble first), a CRC16 (x^16 + x^12 + x^5 + 1, from 0)
   per data line over that line's bits, and an end bit 1 [Memory: SD Physical Layer
   Simplified Specification, bus timing and CRC sections; not re-read]. Time: cycles, CLK half
   period [hp]; the test card's block length is 8 bytes.
   Measured (2026-12-07): the host's commands reach the card model with good CRC7s (lane 0
   computes them), it takes the R1 responses (lane 1 checks their CRC7 in residual mode) and
   CMD17's 4-bit block with all four CRC16s good (checked by the host from the captured
   bytes), one IRQ per command, no cycle with two drivers on CMD and no CMD change while CLK
   is high; a response with a bad CRC is a TIMEOUT in "bad", no response a TIMEOUT in "r_lo".
   The CMD monitor reads host and card frames (the direction bit tells them apart) and logs a
   bad CRC7 in either as a TIMEOUT in "bad", the next frame still read.
   Found on the way: the compiler takes every recover-policy location as able to jump to any
   location, so the locations that run while TX lane 0 pops the FIFO have the halt policy, and
   lane 1 is declared RX ([rx_lanes]); a TX lane sends its CRC only after a CRC command.
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07): killed:
   lane: CRC7 poly x^7 + x^2 + 1; the wrong residual; TX on CLK rising (survived at first:
   the card model did not check when CMD changes; it now counts changes while CLK is high).
   Host: no CRC command; CMD not released; the response CRC not checked; no NCR timeout;
   DAT2 / DAT1 swapped; the data start not waited for; no IRQ. Monitor: start on a high CMD;
   CRC not checked. Equivalent: no clock for the end bit (CMD is released and pulled up, so
   the card reads the end bit at the next rise anyway). *)

open! Base
open! Stdio
open Spex
module H = Harness

let clk, cmd, dat0 = 1, 2, 4
let hp = 32
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let b v p = (v lsr p) land 1
let blk a = List.init 8 ~f:(fun i -> ((a + i) * 29 + 7) land 0xFF)

let crc7 bits = List.fold bits ~init:0 ~f:(fun c bit -> let fb = b c 6 lxor bit in let c = (c lsl 1) land 0x7F in if fb = 1 then c lxor 0x09 else c)
let crc16 bits = List.fold bits ~init:0 ~f:(fun c bit -> let fb = b c 15 lxor bit in let c = (c lsl 1) land 0xFFFF in if fb = 1 then c lxor 0x1021 else c)
let bits_of v n = List.init n ~f:(fun i -> b v (n - 1 - i))

(* a 48-bit CMD frame *)
let frame ?(bad_crc = false) ~host index arg =
  let first = [ 0; (if host then 1 else 0) ] @ bits_of index 6 @ bits_of arg 32 in
  let c = crc7 first lxor if bad_crc then 1 else 0 in
  first @ bits_of c 7 @ [ 1 ]
;;

(* ---- the card ---- *)
type card =
  { mutable prev : int
  ; mutable rx : int list (* bits since a start bit, newest first *)
  ; mutable receiving : bool
  ; mutable out_cmd : int list (* bits to put on CMD, one per CLK fall; -1 = released *)
  ; mutable out_dat : int list (* nibbles on DAT, one per fall; -1 = released *)
  ; mutable cmd_level : int
  ; mutable dat_level : int
  ; mutable seen : string list
  ; mutable bad_resp : bool
  ; mutable mute : bool
  }

let card () = { prev = 0xFF; rx = []; receiving = false; out_cmd = []; out_dat = []; cmd_level = -1; dat_level = -1; seen = []; bad_resp = false; mute = false }

let step c lv =
  let ck = b lv clk in
  (* the CMD and DAT levels on the bus: the card's when it drives, else the host's / pull-ups *)
  let bus = lv in
  let bus = if c.cmd_level >= 0 then bus land lnot (1 lsl cmd) lor (c.cmd_level lsl cmd) else bus in
  let bus = if c.dat_level >= 0 then bus land lnot (15 lsl dat0) lor (c.dat_level lsl dat0) else bus in
  if ck = 1 && b c.prev clk = 0
  then (
    let v = b bus cmd in
    if c.receiving
    then (
      c.rx <- v :: c.rx;
      if List.length c.rx = 47
      then (
        c.receiving <- false;
        let f = 0 :: List.rev c.rx in
        let field pos len = List.fold (List.sub f ~pos ~len) ~init:0 ~f:(fun a x -> (a lsl 1) lor x) in
        let ok = field 1 1 = 1 && field 47 1 = 1 && crc7 (List.take f 40) = field 40 7 in
        let index = field 2 6 and arg = field 8 32 in
        c.seen <- Printf.sprintf "CMD%d arg %08x CRC %s" index arg (if ok then "good" else "BAD") :: c.seen;
        if ok && not c.mute
        then (
          c.out_cmd <- [ -1; -1 ] @ frame ~bad_crc:c.bad_resp ~host:false index 0x00000900 @ [ -1 ];
          if index = 17
          then (
            let data = blk arg in
            let nibs = List.concat_map data ~f:(fun x -> [ x lsr 4; x land 15 ]) in
            let line k = List.map nibs ~f:(fun n -> b n k) in
            let crcs = List.init 4 ~f:(fun k -> bits_of (crc16 (line k)) 16) in
            let crc_nibs = List.init 16 ~f:(fun i -> List.foldi crcs ~init:0 ~f:(fun k a l -> a lor (List.nth_exn l i lsl k))) in
            c.out_dat <- List.init (2 + 50 + 4) ~f:(fun _ -> -1) @ [ 0 ] @ nibs @ crc_nibs @ [ 15; -1 ]))))
    else if v = 0 && c.cmd_level < 0 && List.is_empty c.out_cmd then (c.receiving <- true; c.rx <- []));
  if ck = 0 && b c.prev clk = 1
  then (
    (match c.out_cmd with x :: rest -> c.cmd_level <- x; c.out_cmd <- rest | [] -> c.cmd_level <- -1);
    match c.out_dat with x :: rest -> c.dat_level <- x; c.out_dat <- rest | [] -> c.dat_level <- -1);
  c.prev <- lv;
  bus
;;

(* ---- Drive ---- *)

let check_run ?(v2 = false) ?(hp = hp) ?(bad_resp = false) ?(mute = false) index arg nbytes =
  let t = H.create () in
  let spec = (if v2 then Protocols.sd_host_v2 else Protocols.sd_host) ~clk ~cmd ~dat0 ~hp ~ncr:64 ~nac:100 in
  if v2 then H.load_v2 ~rx_lanes:[ 1 ] t spec (Protocols.sd_v2_host ~dat0) else H.load t ~rx_lanes:[ 1 ] spec;
  Layout.Lane_cfg.iter2 t.H.i.host.lane0 (Protocols.sd_cmd_lane_cfg ~dir:0 ~clk ~cmd) ~f:H.set;
  Layout.Lane_cfg.iter2 t.H.i.host.lane1 (Protocols.sd_cmd_lane_cfg ~dir:1 ~clk ~cmd) ~f:H.set;
  H.set t.i.host.pin_src (Layout.Pin_src.lane0_and_engine lsl (3 * cmd));
  H.set t.i.host.recover_loc 0;
  H.set t.i.host.rx_wm 31;
  let c = card () in
  c.bad_resp <- bad_resp;
  c.mute <- mute;
  let clash = ref 0 and high_changes = ref 0 and prev = ref 0 in
  t.device
  <- (fun ~out ~oe ->
       if c.cmd_level >= 0 && oe land (1 lsl cmd) <> 0 then Int.incr clash;
       let lv = H.pullups ~out ~oe in
       (* the host must change CMD while CLK is low (the card samples on the rise) *)
       if oe land (1 lsl cmd) <> 0 && b lv clk = 1 && b !prev clk = 1 && b lv cmd <> b !prev cmd then Int.incr high_changes;
       prev := lv;
       step c lv);
  H.start t ();
  H.feed t ([ 0x40 lor index; arg lsr 24; (arg lsr 16) land 0xFF; (arg lsr 8) land 0xFF; arg land 0xFF ] @ List.init nbytes ~f:(fun _ -> 0));
  let irqs = ref 0 and log = ref [] and got = ref [] in
  let t0 = t.cycle in
  while t.cycle - t0 < 40_000 do
    if Queue.length t.model.rx_fifo >= 12 then got := !got @ H.drain_rx t (* the FIFO holds 16 bytes, the answer has 24 *)
    else if not (H.getb t.o.status.irq) then H.cycle t
    else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
    else (Int.incr irqs; H.pulse t t.i.host.irq_ack 1)
  done;
  let got = !got @ H.drain_rx t in
  printf "card saw: %s\n" (String.concat ~sep:"; " (List.rev c.seen));
  let resp, data = List.split_n got 6 in
  printf "  response bytes %s (direction, index, status, CRC7, end, idle)\n" (hex resp);
  if not (List.is_empty data)
  then (
    let block, crcb = List.split_n data 8 in
    let nibs l = List.concat_map l ~f:(fun x -> [ x lsr 4; x land 15 ]) in
    let ok = List.for_all [ 0; 1; 2; 3 ] ~f:(fun k ->
      crc16 (List.map (nibs block) ~f:(fun n -> b n k)) = List.fold (List.map (nibs crcb) ~f:(fun n -> b n k)) ~init:0 ~f:(fun a x -> (a lsl 1) lor x)) in
    printf "  block %s (card %s), CRC16 on DAT0..3 %s\n" (hex block) (hex (blk arg)) (if ok then "good" else "BAD"));
  printf "  IRQs %d; cycles with two drivers on CMD: %d; host CMD changes while CLK high: %d\n" !irqs !clash !high_changes;
  List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name)
;;

let%expect_test "SD host (Drive): CMD13 (response only), CMD17 (a 4-bit block), then card faults" =
  let run = check_run ~v2:false in
  run 13 0x00010000 0;
  run 17 0x00000040 16;
  run 13 0x00010000 0 ~bad_resp:true;
  run 13 0x00010000 0 ~mute:true;
  [%expect {|
    card saw: CMD13 arg 00010000 CRC good
      response bytes 1a 00 00 12 00 7f (direction, index, status, CRC7, end, idle)
      IRQs 1; cycles with two drivers on CMD: 0; host CMD changes while CLK high: 0
    card saw: CMD17 arg 00000040 CRC good
      response bytes 22 00 00 12 00 cf (direction, index, status, CRC7, end, idle)
      block 47 64 81 9e bb d8 f5 12 (card 47 64 81 9e bb d8 f5 12), CRC16 on DAT0..3 good
      IRQs 1; cycles with two drivers on CMD: 0; host CMD changes while CLK high: 0
    card saw: CMD13 arg 00010000 CRC good
      response bytes 1a 00 00 12 00 7b (direction, index, status, CRC7, end, idle)
      IRQs 0; cycles with two drivers on CMD: 0; host CMD changes while CLK high: 0
      TIMEOUT in bad
    card saw: CMD13 arg 00010000 CRC good
      response bytes  (direction, index, status, CRC7, end, idle)
      IRQs 0; cycles with two drivers on CMD: 0; host CMD changes while CLK high: 0
      TIMEOUT in r_lo
    |}]
;;

(* ---- Check: CMD frames from the testbench ---- *)

let cmd_wave frames =
  (* clock the bits of each frame on CMD (changed while CLK is low), idle 1 between *)
  let out = ref [] in
  let lv = ref (1 lsl cmd) in
  let cyc v k = for _ = 1 to k do out := v :: !out done in
  List.iter frames ~f:(fun bits ->
    List.iter ([ 1; 1; 1; 1 ] @ bits @ [ 1; 1; 1; 1 ]) ~f:(fun bit ->
      lv := !lv land lnot (1 lsl cmd) lor (bit lsl cmd);
      cyc !lv hp;
      cyc (!lv lor (1 lsl clk)) hp));
  List.rev !out
;;

(* v2 (R6, R8; 2026-12-11): the 4-bit block at v1's clock, then at the half periods v1
   cannot run. Planted bugs: mutation/mutate.py "rework: sd ..." *)
let%expect_test "SD host v2 (4 DAT pins per shift): CMD17 at half periods 32, 14, 12, 10" =
  List.iter [ 32; 14; 12; 10 ] ~f:(fun hp ->
    printf "-- v2, hp %d\n" hp;
    check_run ~v2:true ~hp 17 0x00000040 16);
  printf "-- v1, hp 14\n";
  check_run ~hp:14 17 0x00000040 16;
  [%expect {|
    -- v2, hp 32
    card saw: CMD17 arg 00000040 CRC good
      response bytes 22 00 00 12 00 cf (direction, index, status, CRC7, end, idle)
      block 47 64 81 9e bb d8 f5 12 (card 47 64 81 9e bb d8 f5 12), CRC16 on DAT0..3 good
      IRQs 1; cycles with two drivers on CMD: 0; host CMD changes while CLK high: 0
    -- v2, hp 14
    card saw: CMD17 arg 00000040 CRC good
      response bytes 22 00 00 12 00 cf (direction, index, status, CRC7, end, idle)
      block 47 64 81 9e bb d8 f5 12 (card 47 64 81 9e bb d8 f5 12), CRC16 on DAT0..3 good
      IRQs 1; cycles with two drivers on CMD: 0; host CMD changes while CLK high: 0
    -- v2, hp 12
    card saw: CMD17 arg 00000040 CRC good
      response bytes 22 00 00 12 00 cf (direction, index, status, CRC7, end, idle)
      block 47 64 81 9e bb d8 f5 12 (card 47 64 81 9e bb d8 f5 12), CRC16 on DAT0..3 good
      IRQs 1; cycles with two drivers on CMD: 0; host CMD changes while CLK high: 0
    -- v2, hp 10
    card saw: CMD17 arg 00000040 CRC good
      response bytes 22 00 00 12 00 cf (direction, index, status, CRC7, end, idle)
      block 47 64 81 9e bb d8 f5 12 (card 47 64 81 9e bb d8 f5 12), CRC16 on DAT0..3 good
      IRQs 1; cycles with two drivers on CMD: 0; host CMD changes while CLK high: 0
    -- v1, hp 14
    card saw: CMD17 arg 00000040 CRC good; CMD0 arg 00000000 CRC BAD; CMD0 arg 00000000 CRC BAD; CMD0 arg 00000000 CRC BAD
      response bytes 22 00 00 12 00 cf (direction, index, status, CRC7, end, idle)
      IRQs 0; cycles with two drivers on CMD: 0; host CMD changes while CLK high: 0
      TIMEOUT in b_hi
      TIMEOUT in r_lo
      TIMEOUT in r_lo
      TIMEOUT in r_lo
    |}]
;;

let%expect_test "SD CMD monitor (Check): a command and its response, then bad CRCs" =
  let run frames =
    let t = H.create () in
    let spec = Protocols.sd_cmd_monitor ~clk ~cmd in
    H.load t ~rx_lanes:[ 1 ] spec;
    Layout.Lane_cfg.iter2 t.H.i.host.lane1 (Protocols.sd_cmd_lane_cfg ~dir:1 ~clk ~cmd) ~f:H.set;
    H.set t.i.host.recover_loc 0;
    H.set t.i.host.rx_wm 31;
    let w = ref (cmd_wave frames) in
    let n = List.length !w in
    t.device <- (fun ~out:_ ~oe:_ -> match !w with d :: rest -> w := rest; d | [] -> 1 lsl cmd);
    H.start t ~role:Layout.Role.check ();
    let got = ref [] and log = ref [] in
    let t0 = t.cycle in
    while t.cycle - t0 < n + 200 do
      if not (H.getb t.o.status.irq) then H.cycle t
      else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
      else (got := !got @ [ H.drain_rx t ]; H.pulse t t.i.host.irq_ack 1)
    done;
    List.iter !got ~f:(fun f ->
      match f with
      | d :: _ -> printf "frame: %s CMD%d (%s)\n" (if b d 7 = 1 then "host" else "card") (d lsr 1 land 63) (hex f)
      | [] -> ());
    let rest = H.drain_rx t in
    if not (List.is_empty rest) then printf "  left in the RX FIFO: %s\n" (hex rest);
    List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
    printf "  monitor drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
  in
  run [ frame ~host:true 17 0x40; frame ~host:false 17 0x900 ];
  run [ frame ~bad_crc:true ~host:true 17 0x40; frame ~host:false 13 0x900 ];
  run [ frame ~host:true 13 0x10000; frame ~bad_crc:true ~host:false 13 0x900; frame ~host:true 13 0x10000 ];
  [%expect {|
    frame: host CMD17 (a2 00 00 00 81 3b)
    frame: card CMD17 (22 00 00 12 00 cf)
      monitor drove the pins: false
    frame: host CMD17 (a2 00 00 00 81 3f 1a 00 00 12 00 7f)
      TIMEOUT in bad
      monitor drove the pins: false
    frame: host CMD13 (9a 00 02 00 00 a7)
    frame: card CMD13 (1a 00 00 12 00 7b 9a 00 02 00 00 a7)
      TIMEOUT in bad
      monitor drove the pins: false
    |}]
;;

let%expect_test "SD spec sizes and compiler warnings" =
  List.iter [ Protocols.sd_host ~clk ~cmd ~dat0 ~hp ~ncr:64 ~nac:100; Protocols.sd_host_v2 ~clk ~cmd ~dat0 ~hp ~ncr:64 ~nac:100; Protocols.sd_cmd_monitor ~clk ~cmd ] ~f:(fun (s : Spec.t) ->
    ignore (Spec.compile ~warn:ignore ~rx_lanes:[ 1 ] s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    sd_host: 25 locations, warnings []
    sd_host_v2: 22 locations, warnings []
    sd_cmd_monitor: 5 locations, warnings []
    |}]
;;
