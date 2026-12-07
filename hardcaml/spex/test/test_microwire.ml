(* MicroWire serial EEPROM, 93C46 in x16 organisation (WO-4.2 batch 2, 2026-12-07).
   The oracle is a 93C46 model written from the Microchip / Atmel 93C46 datasheets as
   remembered, not from the specs: CS high selects; DI is taken on SK rising; an instruction is
   a start bit (the first 1 on DI after CS rises), a 2-bit opcode and a 6-bit address (x16): READ
   10, WRITE 01, ERASE 11, and 00 with the address's top bits choosing EWEN (11), EWDS (00),
   ERAL (10), WRAL (01); READ outputs a dummy 0 after the last address bit, then the 16 data bits
   MSB first, each changing after an SK rise; WRITE takes 16 data bits and starts writing when CS
   falls, if writes are enabled (EWEN), taking up to tWC; with CS high again before a start bit,
   DO shows the status: 0 busy, 1 ready [Memory: Microchip 93LC46B / Atmel AT93C46 datasheets,
   instruction set and timing; not re-read]. Time: cycles, SK half period [hp].
   Measured (2026-12-07): the controller runs EWEN, WRITE (the ready poll waits out the model's
   3000-cycle busy time), READ (the data and the dummy 0), ERASE, EWDS and a refused WRITE,
   against the model (no instruction while busy); the monitor decodes READ and WRITE (opcode by
   pin guards at its two SK rises), raises the IRQ per instruction, does not drive the pins, and
   logs a dummy bit of 1 (TIMEOUT in "dummy") and DI changing while SK is high (UNEXPECTED).
   Found on the way: (1) a clock reset on the edge into a /N location from a /1 location has
   already counted 2 at /1 when the /N counting starts (the edge's cycle and the first fetch
   cycle; ENGINE.md says the new header applies from beat 1): [after 4] at /1 into /512 is 1004
   cycles, into /8 12 cycles, and /8 into /8 32 (the last test): the ready poll looked at once
   and took the stale DO; it now waits [after 4]; (2) a READ's last data bit, taken at an SK
   fall, has no rise after it: its byte completes in the high location; (3) the first EEPROM
   model fixed the ready status when CS rose and changed DO in the cycle of the SK rise (now
   computed each cycle, and DO 6 cycles after the rise, as tPD).
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: controller: DI changed while SK is high; DO sampled at the rise; no ready poll (first
   written with a guard that was not "never": flag 0 inverted is R3's last_byte; rerun with an
   empty window); CS not lowered before the poll; busy taken as ready; the status sampled at once;
   LSB first. Monitor: READ and WRITE swapped; the dummy not checked; read data at rises
   (survived at first: the model changed DO in the rise's cycle); the start bit not waited for;
   DI not watched; the last byte at falls not pushed; no IRQ. *)

open! Base
open! Stdio
open Spex
module H = Harness

let cs, sk, di, do_ = 0, 1, 2, 3
let hp = 20
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let b v k = (v lsr k) land 1

(* ---- the EEPROM ---- *)
type eeprom =
  { mem : int array
  ; mutable prev : int
  ; mutable started : bool
  ; mutable bits : int list
  ; mutable out : int list (* DO bits still to send after rises *)
  ; mutable do_level : int option
  ; mutable ewen : bool
  ; mutable busy_until : int
  ; mutable pending : (int * int) option (* address, value to write at CS fall *)
  ; mutable now : int
  ; mutable seen : string list
  ; mutable status : bool (* CS high after a write, before a start bit: DO is busy / ready *)
  ; mutable hist : int list (* DO levels of the last 6 cycles, newest first *)
  ; bad_dummy : bool
  }

let eeprom ?(bad_dummy = false) () =
  { mem = Array.init 64 ~f:(fun i -> (i * 0x1111) land 0xFFFF); prev = 0; started = false; bits = []; out = []; do_level = None; ewen = false; busy_until = 0; pending = None; now = 0; seen = []; status = false; hist = []; bad_dummy }
;;

let step e lv =
  let c = b lv cs and s = b lv sk and d = b lv di in
  if c = 1 && b e.prev cs = 0
  then (
    e.started <- false;
    e.bits <- [];
    e.out <- [];
    (* status: busy or ready, while no start bit has come *)
    e.status <- e.busy_until > 0;
    e.do_level <- None);
  if c = 0 && b e.prev cs = 1
  then (
    (match e.pending with
     | Some (a, v) ->
       if e.ewen
       then (e.mem.(a) <- v; e.busy_until <- e.now + 3000; e.seen <- Printf.sprintf "write %02x <- %04x" a v :: e.seen)
       else e.seen <- Printf.sprintf "write %02x refused (EWDS)" a :: e.seen
     | None -> ());
    e.pending <- None;
    e.status <- false;
    e.do_level <- None);
  if c = 1 && s = 1 && b e.prev sk = 0
  then (
    match e.out with
    | x :: rest -> e.do_level <- Some x; e.out <- rest
    | [] ->
      if not e.started
      then (
        if d = 1
        then (
          if e.now < e.busy_until then e.seen <- "an instruction while busy" :: e.seen;
          e.started <- true; e.status <- false; e.bits <- []; e.do_level <- None))
      else (
        e.bits <- e.bits @ [ d ];
        let nb = List.length e.bits in
        let field pos len = List.fold (List.sub e.bits ~pos ~len) ~init:0 ~f:(fun a x -> (a lsl 1) lor x) in
        if nb = 8
        then (
          let op = field 0 2 and a = field 2 6 in
          match op with
          | 2 ->
            e.seen <- Printf.sprintf "read %02x" a :: e.seen;
            e.do_level <- Some (if e.bad_dummy then 1 else 0);
            e.out <- List.init 16 ~f:(fun i -> b e.mem.(a) (15 - i))
          | 0 ->
            (match a lsr 4 with
             | 3 -> e.ewen <- true; e.seen <- "EWEN" :: e.seen
             | 0 -> e.ewen <- false; e.seen <- "EWDS" :: e.seen
             | _ -> e.seen <- "ERAL/WRAL (not modelled)" :: e.seen)
          | 3 -> if e.ewen then (e.mem.(a) <- 0xFFFF; e.busy_until <- e.now + 3000); e.seen <- Printf.sprintf "erase %02x" a :: e.seen
          | _ -> ())
        else if nb = 24 && field 0 2 = 1
        then e.pending <- Some (field 2 6, field 8 16)));
  e.prev <- lv;
  e.now <- e.now + 1;
  let lvl = if e.status then Some (if e.now < e.busy_until then 0 else 1) else e.do_level in
  let x = match lvl with Some x -> x | None -> 1 in
  (* DO follows tPD (6 cycles) after the rise that changed it *)
  e.hist <- x :: List.take e.hist 5;
  let x = List.nth_exn e.hist (List.length e.hist - 1) in
  lv land lnot (1 lsl do_) lor (x lsl do_)
;;

(* the host's packing: the instruction's bits, padded with leading zeros to whole bytes *)
let pack bits =
  let pad = (8 - (List.length bits % 8)) % 8 in
  List.chunks_of (List.init pad ~f:(fun _ -> 0) @ bits) ~length:8 |> List.map ~f:(List.fold ~init:0 ~f:(fun a x -> (a lsl 1) lor x))
;;

let bits_of v k = List.init k ~f:(fun i -> b v (k - 1 - i))
let instr op a = [ 1 ] @ bits_of op 2 @ bits_of a 6

(* ---- Drive ---- *)

let%expect_test "MicroWire controller (Drive): EWEN, WRITE with the ready poll, READ, ERASE, EWDS" =
  let t = H.create () in
  let spec = Protocols.mw_controller ~cs ~sk ~di ~do_ ~hp ~tcs:10 ~twc:40 in
  H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.set t.i.host.rx_wm 31;
  let e = eeprom () in
  t.device <- (fun ~out ~oe -> step e (H.pullups ~out ~oe));
  H.start t ();
  let log = ref [] in
  let run ?(poll = false) ?(read = false) bits =
    let bytes = pack bits @ if read then [ 0; 0 ] else [] in
    List.iteri bytes ~f:(fun k x ->
      H.set t.i.host.tx_data x;
      H.set t.i.host.tx_mark (if poll && k = List.length bytes - 1 then 1 else 0);
      H.pulse t t.i.host.tx_push 1);
    H.set t.i.host.tx_mark 0;
    let t0 = t.cycle in
    let fin = ref false in
    while (not !fin) && t.cycle - t0 < 30_000 do
      if not (H.getb t.o.status.irq) then H.cycle t
      else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
      else (fin := true; H.pulse t t.i.host.irq_ack 1)
    done;
    let got = H.drain_rx t in
    if read then printf "  read data %s (dummy bit %d)\n" (hex (List.drop got (List.length got - 2))) (b (List.nth_exn got (List.length got - 3)) 0);
    printf "  instruction done after %d cycles\n" (t.cycle - t0)
  in
  run (instr 0 0x30);
  run ~poll:true (instr 1 0x05 @ bits_of 0xBEEF 16);
  run ~read:true (instr 2 0x05);
  run ~poll:true (instr 3 0x06);
  run ~read:true (instr 2 0x06);
  run (instr 0 0x00);
  run ~poll:true (instr 1 0x07 @ bits_of 0x1234 16);
  run ~read:true (instr 2 0x07);
  printf "EEPROM: %s\n" (String.concat ~sep:"; " (List.rev e.seen));
  List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
  [%expect {|
      instruction done after 1080 cycles
      instruction done after 5159 cycles
      read data be ef (dummy bit 0)
      instruction done after 2144 cycles
      instruction done after 4057 cycles
      read data ff ff (dummy bit 0)
      instruction done after 2146 cycles
      instruction done after 1076 cycles
      instruction done after 2765 cycles
      read data 77 77 (dummy bit 0)
      instruction done after 2144 cycles
    EEPROM: EWEN; write 05 <- beef; read 05; erase 06; read 06; EWDS; write 07 refused (EWDS); read 07
    |}]
;;

(* ---- Check ---- *)

let bus ?(bad_dummy = false) ?(glitch = false) seqs =
  let e = eeprom ~bad_dummy () in
  e.ewen <- true;
  let out = ref [] in
  let lv = ref 0 in
  let emit k = for _ = 1 to k do out := step e !lv :: !out done in
  let set p v = lv := if v = 1 then !lv lor (1 lsl p) else !lv land lnot (1 lsl p) in
  emit 50;
  List.iter seqs ~f:(fun (bits, extra) ->
    set cs 1;
    emit hp;
    List.iteri (bits @ List.init extra ~f:(fun _ -> 0)) ~f:(fun i x ->
      set di x;
      emit hp;
      set sk 1;
      if glitch && i = 10 then (emit (hp / 2); set di (1 - x); emit (hp - (hp / 2))) else emit hp;
      set sk 0);
    emit hp;
    set cs 0;
    set di 0;
    emit (4 * hp));
  List.rev !out
;;

let%expect_test "MicroWire monitor (Check): READ and WRITE, then a dummy bit of 1, DI changing while SK is high" =
  let run wave =
    let t = H.create () in
    let spec = Protocols.mw_monitor ~cs ~sk ~di ~do_ in
    H.load t spec;
    H.set t.i.host.recover_loc 0;
    H.set t.i.host.rx_wm 31;
    let w = ref wave in
    t.device <- (fun ~out:_ ~oe:_ -> match !w with d :: rest -> w := rest; d | [] -> 8);
    H.start t ~role:Layout.Role.check ();
    let got = ref [] and log = ref [] in
    let t0 = t.cycle in
    while t.cycle - t0 < List.length wave + 50 do
      if not (H.getb t.o.status.irq) then H.cycle t
      else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
      else (got := !got @ [ H.drain_rx t ]; H.pulse t t.i.host.irq_ack 1)
    done;
    List.iter !got ~f:(fun l -> printf "instruction: %s\n" (hex l));
    List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
    printf "  monitor drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
  in
  let rd a = (List.init 7 ~f:(fun _ -> 0) @ instr 2 a), 16 in
  let wr a v = (List.init 7 ~f:(fun _ -> 0) @ instr 1 a @ bits_of v 16), 0 in
  run (bus [ rd 0x05; wr 0x05 0xBEEF; (List.init 7 ~f:(fun _ -> 0) @ instr 0 0x30), 0 ]);
  run (bus ~bad_dummy:true [ rd 0x05 ] @ bus [ rd 0x06 ]);
  run (bus ~glitch:true [ rd 0x05 ] @ bus [ rd 0x06 ]);
  [%expect {|
    instruction: 85 55 55
    instruction: 45 be ef
    instruction: 30
      monitor drove the pins: false
    instruction: 86 66 66
      TIMEOUT in dummy
      monitor drove the pins: false
    instruction: 86 66 66
      UNEXPECTED in ardh
      monitor drove the pins: false
    |}]
;;

let%expect_test "MicroWire spec sizes" =
  List.iter [ Protocols.mw_controller ~cs ~sk ~di ~do_ ~hp ~tcs:10 ~twc:40; Protocols.mw_monitor ~cs ~sk ~di ~do_ ] ~f:(fun (s : Spec.t) ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    mw_controller: 10 locations, warnings []
    mw_monitor: 28 locations, warnings []
    |}]
;;

(* the clock across a prescale change (found here: the ready poll at /512 looked at once) *)
let%expect_test "a clock reset on the edge into a /N location from a /1 one" =
  List.iter [ Layout.Prescale.div8, Layout.Prescale.div8, "a /8, b /8"; Layout.Prescale.div1, Layout.Prescale.div8, "a /1, b /8"; Layout.Prescale.div1, Layout.Prescale.div512, "a /1, b /512" ] ~f:(fun (pa, pb, name) ->
      let spec : Spec.t =
        { name = "pre"
        ; locs =
            [ Spec.loc "a" ~prescale:pa [ Spec.edge ~goto:"b" Spec.(always |> at 20) Spec.(nop |> set 0 true |> reset 0) ]
            ; Spec.loc "b" ~prescale:pb [ Spec.edge ~goto:"c" Spec.(always |> after 4) Spec.(nop |> set 0 false) ]
            ; Spec.loc "c" ~accepting:true []
            ]
        }
      in
      let t = H.create () in
      H.load t spec;
      let ch = ref [] and last = ref (-1) and now = ref 0 in
      t.device <- (fun ~out ~oe -> let d = out land oe land 1 in if d <> !last then (ch := (!now, d) :: !ch; last := d); Int.incr now; H.pullups ~out ~oe);
      H.start t ();
      H.cycles t 3000;
      match List.rev !ch with
      | [ _; (r, 1); (f, 0) ] -> printf "%s: 'after 4' in b fires %d cycles after a's edge\n" name (f - r)
      | _ -> printf "%s: unexpected\n" name);
  [%expect {|
    a /8, b /8: 'after 4' in b fires 32 cycles after a's edge
    a /1, b /8: 'after 4' in b fires 12 cycles after a's edge
    a /1, b /512: 'after 4' in b fires 1004 cycles after a's edge
    |}]
;;
