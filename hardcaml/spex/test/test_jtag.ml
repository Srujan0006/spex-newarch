(* JTAG (IEEE 1149.1) on the engine alone (Phase 4, WO-4.1).
   The oracle is a TAP controller written from IEEE 1149.1's state diagram (16 states,
   moved by TMS on each rising TCK edge), not from the spec: the instruction register
   captures ...01 in Capture-IR and loads in Update-IR, Test-Logic-Reset selects IDCODE,
   an all-ones instruction selects BYPASS (one bit, captures 0), the IDCODE register's
   bit 0 is 1, shift registers move toward TDO on rising edges in Shift-IR / Shift-DR,
   and TDO changes on falling edges (high, pulled up, outside the shift states)
   [Memory: IEEE 1149.1-2013, clauses 6-8; not re-read].
   Measured (2026-12-05): IDCODE, BYPASS and short scans equal the oracle's bits; TCK
   period exactly 2 hp, TMS / TDI stable hp cycles before each rise; the fastest TCK is
   hp 6 (3.3 MHz at 40 MHz; hp 5 fails). The monitor decodes the same bytes without
   driving a pin and logs a 13-cycle TCK period (tmin 16) as UNEXPECTED at the predicted
   cycle.
   Planted bugs (by hand in src/protocols.ml, one at a time, 2026-12-05), each killed:
   host: the IR's last bit with TMS 0; one reset period instead of 8; TDI sampled
   instead of TDO; Update-DR skipped; a middle byte's bit 7 with TMS 1. Monitor: tmin
   ignored; Shift-DR not shifting; Exit1-DR not pushing; Update-IR / TMS 1 to
   Run-Test/Idle; Exit2-DR / TMS 0 to Update-DR; Select-IR / TMS 1 to Run-Test/Idle;
   Capture-DR not loading the bit counter. *)

open! Base
open! Stdio
open Spex
module H = Harness

let tck, tms, tdi, tdo = 0, 1, 2, 3

type st =
  | Tlr
  | Rti
  | Sel_dr
  | Cap_dr
  | Sh_dr
  | Ex1_dr
  | Pause_dr
  | Ex2_dr
  | Upd_dr
  | Sel_ir
  | Cap_ir
  | Sh_ir
  | Ex1_ir
  | Pause_ir
  | Ex2_ir
  | Upd_ir
[@@deriving sexp_of, equal]

(* IEEE 1149.1 TAP controller state diagram: next state for TMS = 0 / 1 *)
let next st m =
  match st, m with
  | Tlr, 0 -> Rti
  | Tlr, _ -> Tlr
  | Rti, 0 -> Rti
  | Rti, _ -> Sel_dr
  | Sel_dr, 0 -> Cap_dr
  | Sel_dr, _ -> Sel_ir
  | Cap_dr, 0 -> Sh_dr
  | Cap_dr, _ -> Ex1_dr
  | Sh_dr, 0 -> Sh_dr
  | Sh_dr, _ -> Ex1_dr
  | Ex1_dr, 0 -> Pause_dr
  | Ex1_dr, _ -> Upd_dr
  | Pause_dr, 0 -> Pause_dr
  | Pause_dr, _ -> Ex2_dr
  | Ex2_dr, 0 -> Sh_dr
  | Ex2_dr, _ -> Upd_dr
  | Upd_dr, 0 -> Rti
  | Upd_dr, _ -> Sel_dr
  | Sel_ir, 0 -> Cap_ir
  | Sel_ir, _ -> Tlr
  | Cap_ir, 0 -> Sh_ir
  | Cap_ir, _ -> Ex1_ir
  | Sh_ir, 0 -> Sh_ir
  | Sh_ir, _ -> Ex1_ir
  | Ex1_ir, 0 -> Pause_ir
  | Ex1_ir, _ -> Upd_ir
  | Pause_ir, 0 -> Pause_ir
  | Pause_ir, _ -> Ex2_ir
  | Ex2_ir, 0 -> Sh_ir
  | Ex2_ir, _ -> Upd_ir
  | Upd_ir, 0 -> Rti
  | Upd_ir, _ -> Sel_dr
;;

let ir_len = 4
let ir_capture = 0b0101
let idcode_instr = 0b0010
let bypass_instr = (1 lsl ir_len) - 1
let idcode = 0x1234_5679

(* the device under test: a single TAP with IR, IDCODE and BYPASS *)
type tap =
  { mutable st : st
  ; mutable ir : int
  ; mutable ir_sh : int
  ; mutable dr_sh : int
  ; mutable dr_len : int
  ; mutable tdo_v : int
  ; mutable prev_tck : int
  ; mutable rises : int
  ; mutable updates_ir : int list
  ; mutable updates_dr : int
  ; mutable now : int
  ; mutable last_rise : int
  ; mutable periods : int list (* rise to rise, cycles *)
  ; mutable highs : int list (* rise to fall *)
  ; mutable last_in : int * int (* (tms, tdi) and *)
  ; mutable in_changed : int (* the cycle they last changed *)
  ; mutable setups : int list (* cycles from that change to each rising edge *)
  }

let create_tap () =
  { st = Tlr
  ; ir = idcode_instr
  ; ir_sh = 0
  ; dr_sh = 0
  ; dr_len = 32
  ; tdo_v = 1
  ; prev_tck = 1 (* pulled up until the engine drives it *)
  ; rises = 0
  ; updates_ir = []
  ; updates_dr = 0
  ; now = 0
  ; last_rise = -1
  ; periods = []
  ; highs = []
  ; last_in = 1, 1
  ; in_changed = 0
  ; setups = []
  }
;;

let tap_device (d : tap) ~out ~oe =
  let lv p = H.pin_level ~out ~oe p in
  let k = lv tck in
  d.now <- d.now + 1;
  let inp = lv tms, lv tdi in
  if not (Poly.equal inp d.last_in)
  then (
    d.last_in <- inp;
    d.in_changed <- d.now);
  if d.prev_tck = 1 && k = 0 && d.last_rise >= 0 then d.highs <- (d.now - d.last_rise) :: d.highs;
  if d.prev_tck = 0 && k = 1
  then (
    if d.last_rise >= 0 then d.periods <- (d.now - d.last_rise) :: d.periods;
    d.last_rise <- d.now);
  if d.prev_tck = 0 && k = 1
  then (
    d.rises <- d.rises + 1;
    d.setups <- (d.now - d.in_changed) :: d.setups;
    let m = lv tms
    and i = lv tdi in
    (match d.st with
     | Cap_ir -> d.ir_sh <- ir_capture
     | Sh_ir -> d.ir_sh <- (d.ir_sh lsr 1) lor (i lsl (ir_len - 1))
     | Cap_dr ->
       if d.ir = bypass_instr
       then (
         d.dr_len <- 1;
         d.dr_sh <- 0)
       else (
         d.dr_len <- 32;
         d.dr_sh <- idcode)
     | Sh_dr -> d.dr_sh <- (d.dr_sh lsr 1) lor (i lsl (d.dr_len - 1))
     | _ -> ());
    d.st <- next d.st m;
    if equal_st d.st Tlr then d.ir <- idcode_instr)
  else if d.prev_tck = 1 && k = 0
  then (
    (match d.st with
     | Upd_ir ->
       d.ir <- d.ir_sh;
       d.updates_ir <- d.ir :: d.updates_ir
     | Upd_dr -> d.updates_dr <- d.updates_dr + 1
     | _ -> ());
    d.tdo_v
    <- (match d.st with
        | Sh_ir -> d.ir_sh land 1
        | Sh_dr -> d.dr_sh land 1
        | _ -> 1));
  d.prev_tck <- k;
  let lines = H.pullups ~out ~oe in
  lines land lnot (1 lsl tdo) lor (d.tdo_v lsl tdo)
;;

let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

(* the bits a single TAP returns for one scan, from the 1149.1 rules: the IR shift
   returns the capture value then the first IR bits shifted in; the DR shift returns
   the selected register's capture value, then the DR bits shifted in *)
let expected ~ir_byte ~dr =
  let bits_of_bytes l = List.concat_map l ~f:(fun b -> List.init 8 ~f:(fun k -> (b lsr k) land 1)) in
  let bytes_of_bits bs =
    List.chunks_of bs ~length:8
    |> List.map ~f:(fun ch -> List.foldi ch ~init:0 ~f:(fun k acc b -> acc lor (b lsl k)))
  in
  let through ~cap ~len inb =
    let reg = ref cap in
    List.map inb ~f:(fun b ->
      let o = !reg land 1 in
      reg := (!reg lsr 1) lor (b lsl (len - 1));
      o)
  in
  let ir_out = through ~cap:ir_capture ~len:ir_len (bits_of_bytes [ ir_byte ]) in
  let ir = ir_byte lsr (8 - ir_len) in
  let cap, len = if ir = bypass_instr then 0, 1 else idcode, 32 in
  let dr_out = through ~cap ~len (bits_of_bytes dr) in
  bytes_of_bits ir_out @ bytes_of_bits dr_out
;;

let host ?(hp = 8) ?(ahead = false) ?st () =
  let t = H.create () in
  H.set t.i.host.fetch_ahead (Bool.to_int ahead);
  H.load t (Protocols.jtag_host ~tck ~tms ~tdi ~tdo ~hp);
  let d = create_tap () in
  Option.iter st ~f:(fun st ->
    d.st <- st;
    d.ir <- bypass_instr);
  t.device <- tap_device d;
  H.start t ();
  t, d
;;

let scan t (d : tap) ~ir_byte ~dr =
  H.push_tx t (ir_byte :: dr);
  H.cycles t 6000;
  let got = H.drain_rx t in
  let exp = expected ~ir_byte ~dr in
  printf
    "IR %02x DR [%s]: RX [%s] %s; TAP in %s, IR %x, %d DR updates\n"
    ir_byte
    (hex dr)
    (hex got)
    (if List.equal Int.equal got exp then "= expected" else "EXPECTED [" ^ hex exp ^ "]")
    (Sexp.to_string (sexp_of_st d.st))
    d.ir
    d.updates_dr;
  List.iter (H.drain_vlog t) ~f:(fun v -> printf "  violation %s at %d\n" (H.kind_name v.kind) v.ts)
;;

let timing (d : tap) =
  let mn l = List.fold l ~init:Int.max_value ~f:Int.min
  and mx l = List.fold l ~init:0 ~f:Int.max in
  (* periods inside a scan only: the idle gaps between scans are long *)
  let inside = List.filter d.periods ~f:(fun p -> p < 100) in
  printf
    "TCK: %d rising edges, period %d..%d cycles, high %d..%d; TMS/TDI stable >= %d cycles before each rise\n"
    d.rises
    (mn inside)
    (mx inside)
    (mn d.highs)
    (mx d.highs)
    (mn d.setups)
;;

let%expect_test "JTAG host: read IDCODE, then BYPASS" =
  let t, d = host () in
  scan t d ~ir_byte:(idcode_instr lsl 4) ~dr:[ 0xFF; 0xFF; 0xFF; 0xFF ];
  scan t d ~ir_byte:(bypass_instr lsl 4) ~dr:[ 0xA5; 0x3C; 0x81 ];
  scan t d ~ir_byte:(idcode_instr lsl 4) ~dr:[ 0x00 ];
  timing d;
  [%expect {|
    IR 20 DR [ff ff ff ff]: RX [05 79 56 34 12] = expected; TAP in Rti, IR 2, 1 DR updates
    IR f0 DR [a5 3c 81]: RX [05 4a 79 02] = expected; TAP in Rti, IR f, 2 DR updates
    IR 20 DR [00]: RX [05 79] = expected; TAP in Rti, IR 2, 3 DR updates
    TCK: 145 rising edges, period 16..16 cycles, high 8..8; TMS/TDI stable >= 8 cycles before each rise
    |}]
;;


let%expect_test "JTAG host: the TAP starts in Pause-IR with BYPASS selected" =
  (* the 8 reset periods must bring any state to Test-Logic-Reset (IDCODE selected) *)
  let t, d = host ~st:Pause_ir () in
  scan t d ~ir_byte:(idcode_instr lsl 4) ~dr:[ 0xFF; 0xFF; 0xFF; 0xFF ];
  [%expect {| IR 20 DR [ff ff ff ff]: RX [05 79 56 34 12] = expected; TAP in Rti, IR 2, 1 DR updates |}]
;;

let%expect_test "JTAG host at the fastest TCK (half period 6 cycles: 3.3 MHz at 40 MHz)" =
  let t, d = host ~hp:6 () in
  scan t d ~ir_byte:(idcode_instr lsl 4) ~dr:[ 0xFF; 0xFF; 0xFF; 0xFF ];
  timing d;
  [%expect {|
    IR 20 DR [ff ff ff ff]: RX [05 79 56 34 12] = expected; TAP in Rti, IR 2, 1 DR updates
    TCK: 59 rising edges, period 12..12 cycles, high 6..6; TMS/TDI stable >= 6 cycles before each rise
    |}]
;;


(* ---- Check: a JTAG host in the testbench, written from the TAP diagram, drives
   TCK / TMS / TDI (TMS and TDI change with TCK's fall); the TAP above answers on TDO;
   the engine only watches ---- *)

(* TMS / TDI for each TCK period of one scan: reset, Run-Test/Idle, Select-DR,
   Select-IR, Capture-IR, Shift-IR, the IR bits (the last exits), Update-IR, Select-DR,
   Capture-DR, Shift-DR, the DR bits (the last exits), Update-DR, Run-Test/Idle *)
let periods ?(ir_bits = 8) ?pause_after ~ir_byte ~dr () =
  let bits n b = List.init n ~f:(fun k -> (b lsr k) land 1) in
  let shift bs = List.mapi bs ~f:(fun k b -> (if k = List.length bs - 1 then 1 else 0), b) in
  let fixed l = List.map l ~f:(fun m -> m, 1) in
  let dr_bits = List.concat_map dr ~f:(bits 8) in
  (* a DR scan paused after bit [k]: that bit exits (Exit1-DR), then Pause-DR twice,
     Exit2-DR, and back to Shift-DR for the rest *)
  let dr_part =
    match pause_after with
    | None -> shift dr_bits
    | Some k ->
      let first, rest = List.split_n dr_bits (k + 1) in
      shift first @ fixed [ 0; 0; 1; 0 ] @ shift rest
  in
  fixed [ 1; 1; 1; 1; 1; 1; 1; 1; 0; 1; 1; 0; 0 ]
  @ shift (bits ir_bits (ir_byte lsr (8 - ir_bits)))
  @ fixed [ 1; 1; 0; 0 ]
  @ dr_part
  @ fixed [ 1; 0 ]
;;

(* the bus, one cycle at a time: for period k, TCK low for [low k] cycles then high for
   [hp]; TMS / TDI take period k's values with TCK's fall *)
let bus ~hp ?(low = fun _ -> hp) ps (d : tap) =
  let wave =
    List.concat_mapi ps ~f:(fun k (m, i) ->
      List.init (low k) ~f:(fun _ -> 0, m, i) @ List.init hp ~f:(fun _ -> 1, m, i))
    @ List.init 50 ~f:(fun _ -> 0, 0, 1)
  in
  let wave = ref (List.init 20 ~f:(fun _ -> 0, 1, 1) @ wave) in
  fun ~out:_ ~oe:_ ->
    let k, m, i =
      match !wave with
      | x :: rest ->
        wave := rest;
        x
      | [] -> 0, 0, 1
    in
    let lines = (k lsl tck) lor (m lsl tms) lor (i lsl tdi) in
    tap_device d ~out:lines ~oe:0x07
;;

let monitor ?low ~hp ~tmin ps =
  let t = H.create () in
  let spec = Protocols.jtag_monitor ~tck ~tms ~tdo ~tmin in
  H.load t spec;
  H.start t ~role:Layout.Role.check ();
  let d = create_tap () in
  t.device <- bus ~hp ?low ps d;
  let t0 = t.cycle in
  H.cycles t (List.length ps * 2 * hp + 200);
  printf "RX [%s]\n" (hex (H.drain_rx t));
  List.iter (H.drain_vlog t) ~f:(fun v ->
    printf
      "%s at cycle %d (bus cycle %d) in %s\n"
      (H.kind_name v.kind)
      v.ts
      (v.ts - t0)
      (List.nth_exn spec.locs v.loc).name);
  printf "engine drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
;;

let%expect_test "JTAG monitor (Check): IDCODE scan, then a TCK period below tmin" =
  let hp = 10
  and tmin = 16 in
  let ps = periods ~ir_byte:(idcode_instr lsl 4) ~dr:[ 0xFF; 0xFF; 0xFF; 0xFF ] () in
  printf "expected TDO bytes [%s]\n" (hex (expected ~ir_byte:(idcode_instr lsl 4) ~dr:[ 0xFF; 0xFF; 0xFF; 0xFF ]));
  monitor ~hp ~tmin ps;
  (* period 30 (DR bit 4) gets a 3-cycle low phase: a 13-cycle TCK period *)
  let bad = 30 in
  monitor ~hp ~tmin ~low:(fun k -> if k = bad then 3 else hp) ps;
  let rise = 20 + (bad * 2 * hp) + 3 in
  printf "the short period's rising edge: bus cycle %d, + 2 synchroniser = %d\n" rise (rise + 2);
  [%expect {|
    expected TDO bytes [05 79 56 34 12]
    RX [05 79 56 34 12]
    engine drove the pins: false
    RX [05 39 2b 1a 09]
    UNEXPECTED at cycle 8885 (bus cycle 625) in sh_dr
    engine drove the pins: false
    the short period's rising edge: bus cycle 623, + 2 synchroniser = 625
    |}]
;;

let%expect_test "JTAG monitor (Check): a 4-bit IR scan, a paused DR scan, a reset through Select-IR" =
  (* the IR scan is the IR's length (4 bits): since R2 (2026-12-06) its captured bits are
     pushed right-aligned when the scan ends (05; before, they stayed unpushed), and Capture-DR
     reloads the bit counter so the DR bytes still line up. The DR scan pauses after
     bit 11 (Exit1-DR, Pause-DR, Exit2-DR, back to Shift-DR). Then 5 periods of TMS high
     from Run-Test/Idle (Select-DR, Select-IR, Test-Logic-Reset, which holds) and a
     BYPASS scan *)
  let hp = 10
  and tmin = 16 in
  let ps =
    periods ~ir_bits:4 ~pause_after:11 ~ir_byte:(idcode_instr lsl 4) ~dr:[ 0xFF; 0xFF; 0xFF; 0xFF ] ()
    @ [ 1, 1; 1, 1; 1, 1; 1, 1; 1, 1 ]
    @ List.drop (periods ~ir_byte:(bypass_instr lsl 4) ~dr:[ 0xA5; 0x3C ] ()) 8
  in
  printf "expected: IDCODE [%s], then BYPASS [%s]\n"
    (hex (List.drop (expected ~ir_byte:(idcode_instr lsl 4) ~dr:[ 0xFF; 0xFF; 0xFF; 0xFF ]) 1))
    (hex (expected ~ir_byte:(bypass_instr lsl 4) ~dr:[ 0xA5; 0x3C ]));
  monitor ~hp ~tmin ps;
  [%expect {|
    expected: IDCODE [79 56 34 12], then BYPASS [05 4a 79]
    RX [05 79 56 34 12 05 4a 79]
    engine drove the pins: false
    |}]
;;

let%expect_test "JTAG spec sizes and compiler warnings" =
  List.iter
    [ Protocols.jtag_host ~tck ~tms ~tdi ~tdo ~hp:8; Protocols.jtag_monitor ~tck ~tms ~tdo ~tmin:16 ]
    ~f:(fun (s : Spec.t) ->
      printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    jtag_host: 19 locations, warnings []
    jtag_monitor: 16 locations, warnings []
    |}]
;;

let%expect_test "JTAG host: two scans pushed back to back, each marked as a frame (R3)" =
  let t, d = host () in
  (* the first scan's last DR byte is marked, so the second scan's IR byte, already in
     the FIFO, is not shifted into the first scan's DR *)
  H.push_frame t [ idcode_instr lsl 4; 0xFF; 0xFF; 0xFF; 0xFF ];
  H.push_frame t [ bypass_instr lsl 4; 0xA5; 0x3C ];
  H.cycles t 12000;
  let got = H.drain_rx t in
  let exp = expected ~ir_byte:(idcode_instr lsl 4) ~dr:[ 0xFF; 0xFF; 0xFF; 0xFF ] @ expected ~ir_byte:(bypass_instr lsl 4) ~dr:[ 0xA5; 0x3C ] in
  printf "RX [%s] %s; %d DR updates\n" (hex got) (if List.equal Int.equal got exp then "= the two scans" else "EXPECTED [" ^ hex exp ^ "]") d.updates_dr;
  [%expect {| RX [05 79 56 34 12 05 4a 79] = the two scans; 2 DR updates |}]
;;
