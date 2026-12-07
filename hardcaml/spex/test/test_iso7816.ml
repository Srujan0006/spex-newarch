(* ISO/IEC 7816-3 T=0, character layer (WO-4.2 batch 2, 2026-12-07).
   The oracle is a card model written from ISO/IEC 7816-3 as remembered, not from the specs: one
   open-drain I/O line, high at rest; after RST rises the card answers with the ATR within 400 to
   40000 clock cycles; a character is a start bit (low), 8 data bits, an even parity bit and a
   guard time of at least 2 ETU, so characters start 12 ETU apart at the least; in the direct
   convention (TS = 0x3B) the bits go LSB first, high = 1; in T=0 a receiver that finds a parity
   error pulls I/O low from 10.5 ETU for 1 to 2 ETU and the sender repeats the character; a T=0
   command is a 5-byte header from the reader, a procedure byte from the card (the INS byte to
   go on), then data, then SW1 SW2 [Memory: ISO/IEC 7816-3:2006 clauses 7, 8 and 10; not re-read].
   Time: [etu] cycles per ETU (40 here; 4166 for 372 card clocks at 3.57 MHz and 40 MHz).
   Measured (2026-12-07): the reader resets the card model and reads its ATR; it sends a command
   header (parity from the read-back bits) and reads the procedure byte and 90 00; it signals the
   error on an ATR character with bad parity (the model repeats it only then) and drops it; a
   card's error signal on a sent character is a TIMEOUT in "tx_err" and the reader halts. The
   monitor reads both directions, raises the IRQ after idle time, does not drive the line, and
   logs a parity error ("perr", then reads the repeat), an error signal after a good character
   ("esig") and a start 11.5 ETU after the last (UNEXPECTED in "g2").
   Found on the way: the error signal must be sampled inside its window (11 ETU, not 10.5 where
   it begins); a violation location whose edge fires in the first EVAL logs nothing (TIMEOUT
   needs a cycle with no edge); after a parity error the monitor recovered to idle and took the
   error signal for a start bit (perr / esig now log and continue); a start bit at 11 ETU cannot
   be told from an error signal (the test uses 11.5).
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: reader: odd parity; the parity read back at the send; the card's error not checked;
   MSB first (first written on one of the two loads: survived); a bad character pushed; no
   error signal (survived at first: the model repeated the character anyway; it now repeats only
   on the signal); RST never released. Monitor: parity not checked; no error-signal check; no
   guard-time rule (survived at first: the rule was half an ETU short in the spec); the repeat
   not read after an error; no IRQ. *)

open! Base
open! Stdio
open Spex
module H = Harness

let io, rst = 0, 1
let etu = 40
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let b v k = (v lsr k) land 1
let par x = Int.popcount x land 1

(* the line for a character: start, 8 bits LSB first, parity, 2 ETU guard (as levels) *)
let char_levels ?(bad_parity = false) x =
  let bits = [ 0 ] @ List.init 8 ~f:(fun i -> b x i) @ [ par x lxor if bad_parity then 1 else 0 ] @ [ 1; 1 ] in
  List.concat_map bits ~f:(fun v -> List.init etu ~f:(fun _ -> v))
;;

(* ---- the card ---- *)
type card =
  { mutable prev : int
  ; mutable now : int
  ; mutable rst_at : int
  ; mutable out : int list (* levels to put out *)
  ; mutable rx_start : int
  ; mutable rx_bits : int list
  ; mutable got : int list
  ; mutable seen : string list
  ; bad_in_atr : bool
  ; reject : int (* signal an error on the reader's character with this value *)
  }

let card ?(bad_in_atr = false) ?(reject = -1) () = { prev = 3; now = 0; rst_at = -1; out = []; rx_start = -1; rx_bits = []; got = []; seen = []; bad_in_atr; reject }
let atr = [ 0x3B; 0x02; 0x14; 0x50 ]

let step c lv =
  let line = match c.out with x :: rest -> c.out <- rest; lv land (lnot 1 lor x) | [] -> lv in
  let v = line land 1 in
  if b lv rst = 1 && b c.prev rst = 0 then c.rst_at <- c.now;
  if c.rst_at >= 0 && c.now - c.rst_at = 20 * etu
  then (
    c.out <- List.concat_mapi atr ~f:(fun i x -> char_levels ~bad_parity:(c.bad_in_atr && i = 1) x));
  (* the bad character (the second, 12 ETU after the first) is repeated if the reader signals
     the error: I/O low at 11 ETU of it *)
  if c.bad_in_atr && c.rst_at >= 0 && c.now - c.rst_at = (20 * etu) + (12 * etu) + (11 * etu)
  then if v = 0 then c.out <- c.out @ List.init etu ~f:(fun _ -> 1) @ char_levels 0x02 else c.seen <- "no error signal from the reader" :: c.seen;
  (* receiving the reader's characters while not sending *)
  if List.is_empty c.out && c.rst_at >= 0 && c.now - c.rst_at > 20 * etu
  then (
    if c.rx_start < 0 && v = 0 && c.prev land 1 = 1 then (c.rx_start <- c.now; c.rx_bits <- []);
    if c.rx_start >= 0
    then (
      let t = c.now - c.rx_start in
      if t % etu = etu / 2 && t / etu >= 1 && t / etu <= 9 then c.rx_bits <- c.rx_bits @ [ v ];
      if t = (10 * etu) + (etu / 2)
      then (
        let x = List.foldi (List.take c.rx_bits 8) ~init:0 ~f:(fun i a y -> a lor (y lsl i)) in
        let p = List.nth_exn c.rx_bits 8 in
        if p <> par x
        then c.seen <- Printf.sprintf "parity error in %02x" x :: c.seen
        else if x = c.reject && not (List.mem c.seen "rejected" ~equal:String.equal)
        then (c.seen <- "rejected" :: c.seen; c.out <- List.init etu ~f:(fun _ -> 0))
        else (
          c.got <- c.got @ [ x ];
          (* a 5-byte header: the procedure byte (INS), then SW1 SW2 = 90 00 *)
          if List.length c.got = 5
          then c.out <- List.init (2 * etu) ~f:(fun _ -> 1) @ char_levels (List.nth_exn c.got 1) @ char_levels 0x90 @ char_levels 0x00);
        c.rx_start <- -1)));
  c.prev <- line;
  c.now <- c.now + 1;
  line
;;

(* ---- Drive ---- *)

let%expect_test "ISO 7816 T=0 reader (Drive): ATR, a command header, a card error, a parity error" =
  let run ?bad_in_atr ?reject cmd =
    let t = H.create () in
    let spec = Protocols.iso7816_reader ~io ~rst ~etu ~trst:(10 * etu) ~idle:(30 * etu) in
    H.load t spec;
    H.set t.i.host.open_drain 1;
    H.set t.i.host.recover_loc 1;
    H.set t.i.host.rx_wm 31;
    let c = card ?bad_in_atr ?reject () in
    t.device <- (fun ~out ~oe -> step c (H.pullups ~out ~oe));
    H.start t ();
    let got = ref [] and log = ref [] in
    let wait_irq () =
      let t0 = t.cycle in
      let fin = ref false in
      while (not !fin) && t.cycle - t0 < 200 * etu do
        if not (H.getb t.o.status.irq) then H.cycle t
        else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
        else (got := !got @ [ H.drain_rx t ]; H.pulse t t.i.host.irq_ack 1; fin := true)
      done
    in
    wait_irq ();
    H.push_tx t cmd;
    wait_irq ();
    List.iter !got ~f:(fun l -> printf "received: %s\n" (hex l));
    printf "  card got %s; %s\n" (hex c.got) (String.concat ~sep:"; " (List.rev c.seen));
    List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name)
  in
  run [ 0x00; 0xB0; 0x00; 0x00; 0x10 ];
  run ~bad_in_atr:true [ 0x00; 0xA4; 0x04; 0x00; 0x07 ];
  run ~reject:0xA4 [ 0x00; 0xA4; 0x04; 0x00; 0x07 ];
  [%expect {|
    received: 3b 02 14 50
    received: b0 90 00
      card got 00 b0 00 00 10;
    received: 3b 14 50 02
    received: a4 90 00
      card got 00 a4 04 00 07;
    received: 3b 02 14 50
    received:
      card got 00; rejected
      TIMEOUT in tx_err
    |}]
;;

(* ---- Check ---- *)

let%expect_test "ISO 7816 T=0 monitor (Check): ATR and a command, then a parity error, an error signal, a short guard" =
  let run wave =
    let t = H.create () in
    let spec = Protocols.iso7816_monitor ~io ~etu ~idle:(30 * etu) in
    H.load t spec;
    H.set t.i.host.recover_loc 0;
    H.set t.i.host.rx_wm 31;
    let w = ref wave in
    t.device <- (fun ~out:_ ~oe:_ -> match !w with d :: rest -> w := rest; d | [] -> 1);
    H.start t ~role:Layout.Role.check ();
    let got = ref [] and log = ref [] in
    let t0 = t.cycle in
    while t.cycle - t0 < List.length wave + 50 do
      if not (H.getb t.o.status.irq) then H.cycle t
      else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
      else (got := !got @ [ H.drain_rx t ]; H.pulse t t.i.host.irq_ack 1)
    done;
    List.iter !got ~f:(fun l -> printf "characters: %s\n" (hex l));
    List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
    printf "  monitor drove the pin: %b\n" (H.get t.o.pins_oe <> 0)
  in
  let idle k = List.init (k * etu) ~f:(fun _ -> 1) in
  let chars l = List.concat_map l ~f:char_levels in
  run (idle 5 @ chars atr @ idle 40 @ chars [ 0x00; 0xB0; 0x00; 0x00; 0x10 ] @ idle 3 @ chars [ 0xB0; 0x90; 0x00 ] @ idle 40);
  (* a parity error, the receiver's error signal (10.5 to 11.5 ETU), the repeat 2 ETU later *)
  run (idle 5 @ List.take (char_levels ~bad_parity:true 0x14) (10 * etu) @ List.init (etu / 2) ~f:(fun _ -> 1) @ List.init etu ~f:(fun _ -> 0) @ idle 2 @ chars [ 0x14 ] @ idle 40);
  (* an error signal after a good character *)
  run (idle 5 @ List.take (char_levels 0x14) (10 * etu) @ List.init (etu / 2) ~f:(fun _ -> 1) @ List.init etu ~f:(fun _ -> 0) @ idle 2 @ chars [ 0x14 ] @ idle 40);
  (* the next character 11.5 ETU after the last (a start at 11 would look like an error signal) *)
  run (idle 5 @ List.take (char_levels 0x14) ((11 * etu) + (etu / 2)) @ chars [ 0x50 ] @ idle 40);
  [%expect {|
    characters: 3b 02 14 50
    characters: 00 b0 00 00 10 b0 90 00
      monitor drove the pin: false
    characters: 14
      TIMEOUT in perr
      monitor drove the pin: false
    characters: 14 14
      TIMEOUT in esig
      monitor drove the pin: false
      UNEXPECTED in g2
      TIMEOUT in perr
      monitor drove the pin: false
    |}]
;;

let%expect_test "ISO 7816 spec sizes" =
  List.iter [ Protocols.iso7816_reader ~io ~rst ~etu:4166 ~trst:20000 ~idle:60000; Protocols.iso7816_monitor ~io ~etu:4166 ~idle:60000 ] ~f:(fun (s : Spec.t) ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    iso7816_reader: 17 locations, warnings []
    iso7816_monitor: 10 locations, warnings []
    |}]
;;

