(* MDIO, IEEE 802.3 Clause 22 (Phase 4, WO-4.1).
   The oracle is a PHY written from Clause 22, not from the specs: MDC at most 2.5 MHz,
   high and low at least 160 ns; the PHY samples MDIO on MDC rises (setup and hold 10 ns);
   a frame is 32 preamble ones, ST = 01, OP = 10 read / 01 write, a 5-bit PHY address, a
   5-bit register address, a turnaround (write: 10 from the station; read: Z, then the
   PHY drives 0), 16 data bits MSB first; on a read the PHY drives each bit 0 to 300 ns
   after a rise; MDIO is pulled up when nobody drives it [Memory: IEEE 802.3 clause 22.2.4
   and 22.3.4 timing; not re-read]. 40 MHz: 25 ns per cycle; the station's half period
   is 8 cycles (2.5 MHz).
   Measured (2026-12-06): the oracle PHY decodes the station's write, the read back (the
   station pushes 12 34), a read of a preset register and a read of an absent PHY (ff ff
   through the pull-up); preambles of 34 ones, MDC 200 ns high and low, the station's
   MDIO 200 ns before and after each rise, no contention, MDIO released after every
   frame. The monitor pushes ST..TA and the data as four bytes per frame without
   driving a pin, ignores a 20-bit preamble, and logs a missing PHY (turnaround 11), OP
   11, ST 00 and a 100 ns MDC high as one UNEXPECTED each at the predicted cycle.
   Found on the way: the station's later preamble locations are entered at a rise, so
   they need cnt 8, not 7 (31 ones; caught by the oracle). The monitor judges OP at
   OP0's fall: an immediate move would put that fall in the next FETCH and its clock
   reset would come late, failing the next minimum-low check (ENGINE.md, R1).
   Planted bugs (by hand in src/protocols.ml, one at a time, 2026-12-06), each killed:
   station: 7 preamble ones in a later location; a write turnaround of 11; driving the
   read turnaround; read data sampled on falls; the command bit inverted; MDC high one
   cycle short; LSB first; never releasing MDIO after a write. Monitor: no preamble
   restart on a 0; the OP check inverted; ST1 not checked; TA2 not checked; no minimum
   high time; the byte boundary one bit late. Equivalent: removing only wend's release
   (the idle entry releases MDIO too). *)

open! Base
open! Stdio
open Spex
module H = Harness

let mdc, mdio = 0, 1
let hp = 8
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

(* ---- the PHY oracle ---- *)
type phy =
  { addr : int
  ; regs : int array
  ; mutable now : int
  ; mutable prev_mdc : int
  ; mutable ones : int (* consecutive ones sampled *)
  ; mutable bits : int list (* frame bits after the preamble, newest first *)
  ; mutable in_frame : bool
  ; mutable drive : (int * int) option (* (from cycle, level) the PHY drives *)
  ; mutable sched : (int * int option) list (* (cycle, Some level | None = release) *)
  ; mutable log : string list
  ; mutable last_rise : int
  ; mutable last_fall : int
  ; mutable highs : int list
  ; mutable lows : int list
  ; mutable last_sta_change : int
  ; mutable setup : int
  ; mutable hold : int
  ; mutable prev_sta : int option
  ; mutable contention : int
  ; mutable preamble : int (* ones before this frame's ST *)
  }

let create_phy addr =
  let regs = Array.create ~len:32 0 in
  regs.(2) <- 0x0141;
  regs.(3) <- 0x0DD1;
  { addr; regs; now = 0; prev_mdc = 0; ones = 0; bits = []; in_frame = false; drive = None; sched = []
  ; log = []; last_rise = -1; last_fall = -1; highs = []; lows = []; last_sta_change = -1000
  ; setup = Int.max_value; hold = Int.max_value; prev_sta = None; contention = 0; preamble = 0 }
;;

let field bits lo len = List.fold (List.sub bits ~pos:lo ~len) ~init:0 ~f:(fun a b -> (a lsl 1) lor b)

(* called once per cycle with the station's drive of MDIO (None = released) and MDC;
   returns the MDIO line *)
let phy_step (p : phy) ~mdc_lv ~sta =
  let t = p.now in
  p.now <- t + 1;
  (* the PHY's own driver *)
  List.iter p.sched ~f:(fun (c, d) -> if c = t then p.drive <- Option.map d ~f:(fun l -> t, l));
  p.sched <- List.filter p.sched ~f:(fun (c, _) -> c > t);
  let phy_lv = Option.map p.drive ~f:snd in
  (match sta, phy_lv with
   | Some a, Some b when a <> b -> p.contention <- p.contention + 1
   | _ -> ());
  let line =
    match sta, phy_lv with
    | Some a, _ -> a
    | None, Some b -> b
    | None, None -> 1
  in
  (* station timing: its MDIO changes against MDC rises *)
  if Option.is_some sta && not (Option.equal Int.equal sta p.prev_sta)
  then (
    if p.last_rise >= 0 then p.hold <- Int.min p.hold (t - p.last_rise);
    p.last_sta_change <- t);
  p.prev_sta <- sta;
  if p.prev_mdc = 0 && mdc_lv = 1
  then (
    if p.last_fall >= 0 then p.lows <- (t - p.last_fall) :: p.lows;
    p.last_rise <- t;
    if Option.is_some sta then p.setup <- Int.min p.setup (t - p.last_sta_change);
    if not p.in_frame
    then
      if line = 1
      then p.ones <- p.ones + 1
      else (
        if p.ones >= 32 then (p.in_frame <- true; p.bits <- [ 0 ]; p.preamble <- p.ones);
        p.ones <- 0)
    else (
      p.bits <- line :: p.bits;
      let b = List.rev p.bits in
      let n = List.length b in
      let op = if n >= 4 then field b 2 2 else -1 in
      let phyad = if n >= 9 then field b 4 5 else -1 in
      let reg = if n >= 14 then field b 9 5 else 0 in
      (* a read for this PHY: Z for the first turnaround bit, then 0 and the data, each
         driven 100 ns (4 cycles) after a rise *)
      if n = 15 && op = 2 && phyad = p.addr
      then (
        let v = p.regs.(reg) in
        p.sched
        <- ((t + 4), Some 0)
           :: List.init 16 ~f:(fun k -> t + ((k + 1) * 2 * hp) + 4, Some ((v lsr (15 - k)) land 1))
           @ [ t + (17 * 2 * hp) + 4, None ]);
      if n = 32
      then (
        let st = field b 0 2 in
        let ta = field b 14 2 in
        let data = field b 16 16 in
        let what =
          match op with
          | 1 when phyad = p.addr ->
            p.regs.(reg) <- data;
            Printf.sprintf "write phy %d reg %d = %04x (turnaround %d%d)" phyad reg data (ta lsr 1) (ta land 1)
          | 1 -> Printf.sprintf "write phy %d reg %d = %04x, not this PHY" phyad reg data
          | 2 -> Printf.sprintf "read phy %d reg %d: line %04x%s" phyad reg data (if phyad = p.addr then " (this PHY)" else "")
          | _ -> Printf.sprintf "bad OP %d" op
        in
        p.log <- Printf.sprintf "preamble %d, %s%s" p.preamble (if st = 1 then "" else "BAD ST; ") what :: p.log;
        p.in_frame <- false;
        p.bits <- [];
        p.ones <- 0)));
  if p.prev_mdc = 1 && mdc_lv = 0
  then (
    if p.last_rise >= 0 then p.highs <- (t - p.last_rise) :: p.highs;
    p.last_fall <- t);
  p.prev_mdc <- mdc_lv;
  line
;;

let hdr ~op ~phy ~reg =
  (* 1 1 | ST 0 1 | OP | P4 P3 // P2 P1 P0 R4 R3 R2 R1 R0 *)
  let a = (0b1101 lsl 4) lor (op lsl 2) lor ((phy lsr 3) land 3)
  and b = ((phy land 7) lsl 5) lor (reg land 31) in
  [ a; b ]
;;

let write ~phy ~reg v = (0x03 :: hdr ~op:1 ~phy ~reg) @ [ v lsr 8; v land 0xFF ]
let read ~phy ~reg = 0x01 :: hdr ~op:2 ~phy ~reg

let station cmds =
  let t = H.create () in
  H.load t (Protocols.mdio_station ~mdc ~mdio ~hp);
  let p = create_phy 5 in
  t.device
  <- (fun ~out ~oe ->
       (* MDC has a pull-down: a restart releases the engine's pins for the entry fetch *)
       let mdc_lv = if (oe lsr mdc) land 1 = 1 then (out lsr mdc) land 1 else 0 in
       let sta = if (oe lsr mdio) land 1 = 1 then Some ((out lsr mdio) land 1) else None in
       let line = phy_step p ~mdc_lv ~sta in
       0xFC lor mdc_lv lor (line lsl mdio));
  H.start t ();
  (* after each frame: does the station still drive MDIO? *)
  let released =
    List.map cmds ~f:(fun c ->
      H.push_tx t c;
      H.cycles t (70 * 2 * hp);
      (H.get t.o.pins_oe lsr mdio) land 1 = 0)
  in
  List.iter (List.rev p.log) ~f:(printf "PHY: %s\n");
  printf "RX [%s]\n" (hex (H.drain_rx t));
  let mn l = List.fold l ~init:Int.max_value ~f:Int.min in
  printf
    "MDC high >= %d ns, low >= %d ns; station MDIO setup >= %d ns, hold >= %d ns; contention %d cycles; MDIO released after each frame [%s]\n"
    (mn p.highs * 25)
    (mn p.lows * 25)
    (p.setup * 25)
    (p.hold * 25)
    p.contention
    (String.concat ~sep:" " (List.map released ~f:Bool.to_string))
;;

let%expect_test "MDIO station (Drive): write, read back, read a preset register, read an absent PHY" =
  station [ write ~phy:5 ~reg:4 0x1234; read ~phy:5 ~reg:4; read ~phy:5 ~reg:2; read ~phy:7 ~reg:2 ];
  [%expect {|
    PHY: preamble 34, write phy 5 reg 4 = 1234 (turnaround 10)
    PHY: preamble 34, read phy 5 reg 4: line 1234 (this PHY)
    PHY: preamble 34, read phy 5 reg 2: line 0141 (this PHY)
    PHY: preamble 34, read phy 7 reg 2: line ffff
    RX [12 34 01 41 ff ff]
    MDC high >= 200 ns, low >= 200 ns; station MDIO setup >= 200 ns, hold >= 200 ns; contention 0 cycles; MDIO released after each frame [true true true true]
    |}]
;;

(* ---- Check: a station and PHY in the testbench (every bit changes after MDC falls) ---- *)
let frame ?(pre = 32) ?(st = 1) ?(op = 1) ?(ta = 2) ?(short = -1) ~phy ~reg data =
  let bits =
    List.init pre ~f:(fun _ -> 1)
    @ [ st lsr 1; st land 1; op lsr 1; op land 1 ]
    @ List.init 5 ~f:(fun k -> (phy lsr (4 - k)) land 1)
    @ List.init 5 ~f:(fun k -> (reg lsr (4 - k)) land 1)
    @ [ ta lsr 1; ta land 1 ]
    @ List.init 16 ~f:(fun k -> (data lsr (15 - k)) land 1)
  in
  (* (mdc, mdio) per cycle: low half then high half *)
  (* bit [short]'s high half lasts 4 cycles (100 ns) *)
  List.concat_mapi bits ~f:(fun k b -> List.init hp ~f:(fun _ -> 0, b) @ List.init (if k = short then 4 else hp) ~f:(fun _ -> 1, b))
  @ List.init (8 * hp) ~f:(fun _ -> 0, 1)
;;

let monitor ?(role = Layout.Role.check) frames =
  let t = H.create () in
  let spec = Protocols.mdio_monitor ~mdc ~mdio ~tmin:6 in
  (* the bus idles with MDC low from before the load *)
  t.device <- (fun ~out:_ ~oe:_ -> 0xFE);
  H.load t spec;
  H.set t.i.host.recover_loc 0;
  let w = ref (List.init (4 * hp) ~f:(fun _ -> 0, 1) @ List.concat frames) in
  let t0 = t.cycle in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       match !w with
       | (c, d) :: rest ->
         w := rest;
         0xFC lor c lor (d lsl mdio)
       | [] -> 0xFE);
  H.start t ~role ();
  H.cycles t (List.length !w + 50);
  printf "RX [%s]\n" (hex (H.drain_rx t));
  List.iter (H.drain_vlog t) ~f:(fun v ->
    printf "  %s at bus cycle %d in %s\n" (H.kind_name v.kind) (v.ts - t0) (List.nth_exn spec.locs v.loc).name);
  printf "  engine drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
;;

let wr = frame ~op:1 ~phy:5 ~reg:3 0x1234
let rd = frame ~op:2 ~ta:2 ~phy:5 ~reg:2 0x0141

let%expect_test "MDIO monitor (Check): write and read, no PHY, OP 11, ST 00, a short MDC high, a short preamble" =
  monitor [ wr; rd ];
  (* a 20-bit preamble: not a frame (no push, no violation); the read after it is *)
  monitor [ wr; frame ~pre:20 ~op:1 ~phy:5 ~reg:3 0x5555; rd ];
  monitor [ wr; frame ~op:2 ~ta:3 ~phy:9 ~reg:2 0xFFFF; rd ];
  monitor [ wr; frame ~op:3 ~phy:5 ~reg:2 0x0141; rd ];
  monitor [ wr; frame ~st:0 ~op:2 ~phy:5 ~reg:2 0x0141; rd ];
  monitor [ wr; frame ~short:40 ~op:2 ~phy:5 ~reg:2 0x0141; rd ];
  (* frame 2 starts after 4 hp of idle and frame 1 (64 periods + 8 hp); bit k's rise is
     at (2k + 1) hp into it; + 2 for the synchroniser *)
  let f2 = (4 * hp) + (64 * 2 * hp) + (8 * hp) in
  let rise k = f2 + (((2 * k) + 1) * hp) + 2 in
  printf
    "predicted: TA2's rise %d; OP0's fall %d; ST1's rise %d; bit 40's short high's fall %d\n"
    (rise 47) (rise 35 + hp) (rise 33) (rise 40 + 4);
  [%expect {|
    RX [52 8e 12 34 62 8a 01 41]
      engine drove the pins: false
    RX [52 8e 12 34 62 8a 01 41]
      engine drove the pins: false
    RX [52 8e 12 34 64 62 8a 01 41]
      UNEXPECTED at bus cycle 1882 in ta2
      engine drove the pins: false
    RX [52 8e 12 34 62 8a 01 41]
      UNEXPECTED at bus cycle 1698 in opchk
      engine drove the pins: false
    RX [52 8e 12 34 62 8a 01 41]
      UNEXPECTED at bus cycle 1658 in st1
      engine drove the pins: false
    RX [52 8e 12 34 62 62 8a 01 41]
      UNEXPECTED at bus cycle 1774 in b2_1
      engine drove the pins: false
    predicted: TA2's rise 1882; OP0's fall 1698; ST1's rise 1658; bit 40's short high's fall 1774
    |}]
;;

let%expect_test "MDIO spec sizes and compiler warnings" =
  List.iter [ Protocols.mdio_station ~mdc ~mdio ~hp; Protocols.mdio_monitor ~mdc ~mdio ~tmin:6 ] ~f:(fun (s : Spec.t) ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    mdio_station: 24 locations, warnings []
    mdio_monitor: 21 locations, warnings []
    |}]
;;
