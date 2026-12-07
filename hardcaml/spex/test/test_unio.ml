(* Microchip UNI/O (WO-4.2 batch 2, 2026-12-07).
   The oracle is an 11AAXXX slave model written from the Microchip UNI/O bus specification as
   remembered, not from the specs: one open-drain SCIO line; Manchester bits of period TE, a 0
   high then low, a 1 low then high; a standby pulse (high, 600 us) after power-up; each command
   starts with a header: SCIO low for tHDR (at least 5 us), then 0x55, MAK 1 and NoSAK (no
   slave answers); then bytes, each followed by MAK (the master: 1 to continue, 0 at the end)
   and SAK (the addressed slave: a 1; no edge at all is NoSAK); the device address of 11XX parts
   is 0xA0; READ is 0x03 with a 16-bit address, then the slave sends data bytes until MAK 0;
   WRITE is 0x6C with the address and data (a write enable before it is not modelled) [Memory:
   Microchip UNI/O Bus Specification DS22076 and 11AA02E48 datasheet; not re-read]. Time:
   cycles, [q] per quarter bit (TE = 4q = 400 cycles = 10 us at 40 MHz).
   Measured (2026-12-07): the master's READ returns the model's memory, its WRITE writes it, an
   absent slave (address 0xA2) is a TIMEOUT in "sak1" (no SAK); every master bit has its middle
   transition (the model checks). The monitor reads commands (READ with data, WRITE), raises the
   IRQ per command, does not drive the line, and logs a SAK on the header (TIMEOUT in "sakhdr"),
   a missing SAK and a bit without its transition (TIMEOUT in "bad"); the next command is still
   read.
   Found on the way: the byte must be loaded on the edge before the location that reads its
   first bit (a flag is read before the action's load); MAK 0's first half is high; the model
   kept its bit grid running after MAK 0 and after a missing SAK.
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: master: Manchester inverted (survived at first: the model read second halves only; it
   now checks the transition); header 0x5A; a short header low; SAK not checked; MAK 1 after the
   last write (likewise); read bits sampled at a quarter; MAK 1 after the last read; no IRQ.
   Monitor: the second half not checked against the first; NoSAK required on data; a SAK accepted
   on the header; MAK 0 not ending; data LSB first; no idle before the header. *)

open! Base
open! Stdio
open Spex
module H = Harness

let pin = 0
let q = 100
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let b v k = (v lsr k) land 1

(* ---- the slave: on the bit grid from the header's rise ---- *)
type slave =
  { mem : int array
  ; addr : int
  ; mutable prev : int
  ; mutable low_since : int
  ; mutable s : int (* grid origin, -1 outside a command *)
  ; mutable bits : int list (* the current byte's bits so far *)
  ; mutable bytes : int list
  ; mutable selected : bool
  ; mutable reading : bool
  ; mutable ptr : int
  ; mutable out : int option (* the byte the slave sends *)
  ; mutable now : int
  ; mutable seen : string list
  ; mutable last_mak : int
  ; mutable first : int
  }

let slave addr = { mem = Array.init 256 ~f:(fun i -> (i * 7 + 3) land 0xFF); addr; prev = 1; low_since = 0; s = -1; bits = []; bytes = []; selected = false; reading = false; ptr = 0; out = None; now = 0; seen = []; last_mak = 1; first = 1 }

(* does the slave pull the line low now? *)
let drive sl =
  if sl.s < 0 then false
  else (
    let t = sl.now - sl.s in
    let k = t / (4 * q) and ph = t % (4 * q) in
    let slot = k % 10 and byte = k / 10 in
    let first = ph < 2 * q in
    if slot = 9 && byte >= 1 && sl.selected then first (* SAK: a 1 *)
    else if slot < 8 && sl.reading && byte >= 5
    then (match sl.out with Some x -> if b x (7 - slot) = 1 then first else not first | None -> false)
    else false)
;;

let step sl lv =
  let pulled = drive sl in
  let line = if pulled then lv land lnot 1 else lv in
  let v = line land 1 in
  if v = 0 && sl.prev = 1 then sl.low_since <- sl.now;
  if v = 1 && sl.prev = 0 && sl.now - sl.low_since >= 200 && sl.s < 0
  then (sl.s <- sl.now; sl.bits <- []; sl.bytes <- []; sl.selected <- false; sl.reading <- false);
  if sl.s >= 0
  then (
    let t = sl.now - sl.s in
    let k = t / (4 * q) and ph = t % (4 * q) in
    let slot = k % 10 and byte = k / 10 in
    (* a bit the slave does not drive must be Manchester: its halves differ *)
    if ph = q then sl.first <- v;
    if ph = 3 * q && not pulled && v = sl.first && slot <> 9
    then sl.seen <- Printf.sprintf "no transition in byte %d slot %d" byte slot :: sl.seen;
    (* not addressed: the command is not this slave's (the master stops at the missing SAK) *)
    if ph = 3 * q && slot = 9 && byte >= 1 && not sl.selected then sl.s <- -1;
    if ph = 3 * q
    then (
      if slot < 8 then sl.bits <- sl.bits @ [ v ];
      if slot = 7
      then (
        let x = List.fold sl.bits ~init:0 ~f:(fun a y -> (a lsl 1) lor y) in
        sl.bits <- [];
        sl.bytes <- sl.bytes @ [ x ];
        if byte = 1 then sl.selected <- x = sl.addr;
        if sl.selected && byte = 4
        then (
          sl.ptr <- List.nth_exn sl.bytes 4 lor (List.nth_exn sl.bytes 3 lsl 8);
          if List.nth_exn sl.bytes 2 = 0x03 then (sl.reading <- true; sl.seen <- Printf.sprintf "read from %04x" sl.ptr :: sl.seen));
        if sl.selected && byte >= 5 && List.nth_exn sl.bytes 2 = 0x6C
        then (sl.mem.(sl.ptr land 255) <- x; sl.seen <- Printf.sprintf "write %04x <- %02x" sl.ptr x :: sl.seen; sl.ptr <- sl.ptr + 1));
      if slot = 8
      then (
        (* MAK: 0 ends the command after the SAK *)
        if byte = 0 && v = 0 then sl.seen <- "header MAK 0" :: sl.seen;
        sl.last_mak <- v;
        if v = 0 then sl.out <- None);
      if slot = 9 && List.nth_exn sl.bytes 0 <> 0x55 && byte = 0 then sl.seen <- "bad header" :: sl.seen);
    (* the next byte to send, at the start of each data slot group *)
    if ph = 0 && slot = 0 && sl.reading && byte >= 5
    then (sl.out <- Some sl.mem.(sl.ptr land 255); sl.ptr <- sl.ptr + 1);
    (* the command ends after the SAK following MAK 0 *)
    if ph = (4 * q) - 1 && slot = 9 && sl.last_mak = 0 then sl.s <- -1);
  sl.prev <- v;
  sl.now <- sl.now + 1;
  line
;;

(* ---- Drive ---- *)

let push_marked (t : H.t) l =
  List.iter l ~f:(fun (mark, byte) -> H.set t.i.host.tx_data byte; H.set t.i.host.tx_mark (if mark then 1 else 0); H.pulse t t.i.host.tx_push 1);
  H.set t.i.host.tx_mark 0
;;

let%expect_test "UNI/O master (Drive): READ, WRITE, READ back, an absent slave" =
  let run ~mode bytes nread =
    let t = H.create () in
    let spec = Protocols.unio_master ~mode ~pin ~q ~thdr:400 ~tstby:24000 in
    H.load t spec;
    H.set t.i.host.open_drain 1;
    H.set t.i.host.recover_loc 0;
    H.set t.i.host.rx_wm 31;
    let sl = slave 0xA0 in
    t.device <- (fun ~out ~oe -> step sl (H.pullups ~out ~oe));
    H.start t ();
    push_marked t (List.mapi bytes ~f:(fun i x -> i = List.length bytes - 1, x) @ List.init nread ~f:(fun _ -> false, 0));
    let log = ref [] and irq = ref false in
    let t0 = t.cycle in
    while t.cycle - t0 < 24000 + ((List.length bytes + nread + 2) * 10 * 4 * q) do
      if not (H.getb t.o.status.irq) then H.cycle t
      else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
      else (irq := true; H.pulse t t.i.host.irq_ack 1)
    done;
    printf "slave: %s; master read %s%s\n" (String.concat ~sep:"; " (List.rev sl.seen)) (hex (H.drain_rx t)) (if !irq then " (IRQ)" else "");
    List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name)
  in
  run ~mode:`Read [ 0xA0; 0x03; 0x00; 0x10 ] 3;
  printf "(memory 10..12: %s)\n" (hex (List.init 3 ~f:(fun i -> ((0x10 + i) * 7 + 3) land 0xFF)));
  run ~mode:`Write [ 0xA0; 0x6C; 0x00; 0x20; 0x11; 0x22 ] 0;
  run ~mode:`Read [ 0xA2; 0x03; 0x00; 0x10 ] 1;
  [%expect {|
    slave: read from 0010; master read 73 7a 81 (IRQ)
    (memory 10..12: 73 7a 81)
    slave: write 0020 <- 11; write 0021 <- 22; master read  (IRQ)
    slave: ; master read
      TIMEOUT in sak1
    |}]
;;

(* ---- Check: the line built slot by slot ---- *)

(* a bit's halves; [`Nosak] both high *)
let bit_levels = function `B 1 -> [ 0; 1 ] | `B _ -> [ 1; 0 ] | `Nosak -> [ 1; 1 ] | `Bad -> [ 0; 0 ]

let line ?(hdr = 400) slots =
  let halves = List.concat_map slots ~f:bit_levels in
  List.init 1200 ~f:(fun _ -> 1) @ List.init hdr ~f:(fun _ -> 0) @ List.concat_map halves ~f:(fun v -> List.init (2 * q) ~f:(fun _ -> v)) @ List.init 1200 ~f:(fun _ -> 1)
;;

let byte_slots ?(mak = 1) ?(sak = `B 1) x = List.init 8 ~f:(fun i -> `B (b x (7 - i))) @ [ `B mak; sak ]
let header ?(sak = `Nosak) () = byte_slots ~sak 0x55

let%expect_test "UNI/O monitor (Check): commands, then a SAK on the header, a missing SAK, a bad bit" =
  let run wave =
    let t = H.create () in
    let spec = Protocols.unio_monitor ~pin ~q ~thdr_min:200 in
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
    List.iter !got ~f:(fun l -> printf "command: %s\n" (hex l));
    List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
    printf "  monitor drove the pin: %b\n" (H.get t.o.pins_oe <> 0)
  in
  let cmd ?hsak ?(last_sak = `B 1) bytes = header ?sak:hsak () @ List.concat (List.mapi bytes ~f:(fun i x -> byte_slots ~mak:(if i = List.length bytes - 1 then 0 else 1) ~sak:(if i = List.length bytes - 1 then last_sak else `B 1) x)) in
  let good = line (cmd [ 0xA0; 0x03; 0x00; 0x10; 0x73; 0x7A ]) in
  run (good @ line (cmd [ 0xA0; 0x6C; 0x00; 0x20; 0x55 ]));
  run (line (cmd ~hsak:(`B 1) [ 0xA0; 0x03 ]) @ good);
  run (line (cmd ~last_sak:`Nosak [ 0xA0; 0x03 ]) @ good);
  run (line (header () @ [ `B 1; `Bad ] @ byte_slots 0) @ good);
  [%expect {|
    command: a0 03 00 10 73 7a
    command: a0 6c 00 20 55
      monitor drove the pin: false
    command: a0 03 00 10 73 7a
      TIMEOUT in sakhdr
      monitor drove the pin: false
    command: a0 03 a0 03 00 10 73 7a
      TIMEOUT in bad
      monitor drove the pin: false
    command: a0 03 00 10 73 7a
      TIMEOUT in bad
      monitor drove the pin: false
    |}]
;;

let%expect_test "UNI/O spec sizes" =
  List.iter
    [ Protocols.unio_master ~mode:`Read ~pin ~q ~thdr:400 ~tstby:24000; Protocols.unio_master ~mode:`Write ~pin ~q ~thdr:400 ~tstby:24000; Protocols.unio_monitor ~pin ~q ~thdr_min:200 ]
    ~f:(fun (s : Spec.t) ->
      ignore (Spec.compile ~warn:ignore s : _ array);
      printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    unio_read: 42 locations, warnings []
    unio_write: 28 locations, warnings []
    unio_monitor: 33 locations, warnings []
    |}]
;;
