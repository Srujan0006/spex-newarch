(* MIPI I3C SDR, private writes (WO-4.2 batch 2, 2026-12-07).
   The oracle is written from the MIPI I3C specification (and its public I3C Basic version) as
   remembered, not from the specs: SCL driven push-pull by the controller; START and STOP as
   in I2C (SDA falling / rising while SCL is high), data taken at SCL's rise and changed while
   it is low; a private write is START, the broadcast address 7'h7E with W, open drain, the
   targets' ACK (SDA pulled low), a repeated START, the target's dynamic address with W, open
   drain, its ACK, then data bytes MSB first, push-pull, each followed by a T-bit that makes
   the 9 bits' parity odd, then STOP [Memory: MIPI I3C Basic v1.0 sections 5.1.2 and 5.1.3;
   not re-read]. Time: cycles, [q] per quarter SCL period.
   Measured (2026-12-07): the controller's private writes reach the target model (header 0xFC,
   address, data with every T-bit good, STOP), SDA never driven high in the open-drain phases
   (the model counts it); a write to an absent address is a NACK: TIMEOUT in "nack". The
   monitor pushes the address and data per write and raises the IRQ at STOP, without driving
   the pins; one fault per run, each logged once and the next write still read: header 0xF8
   (TIMEOUT in "hdr_bad"), no ACK (TIMEOUT in "nack"), a flipped T-bit (TIMEOUT in "t_bad"),
   SDA changing while SCL is high in a data bit (UNEXPECTED in "d_h").
   Found on the way: I3C switches SDA between open drain and push-pull, but the pads' open-drain
   setting is a static host mask: SDA stays push-pull and open drain is emulated (release for 1,
   drive low for 0, chosen by flag 2); the T-bit parity needs the bits sent in rx_sr: the
   readback must come a quarter period after the send (in the send's own action the pin still
   shows the previous bit); the STOP's SCL rise looks like a data bit to a monitor (SDA rising
   in that bit is STOP); after a violation the rest of the transaction was taken for new
   headers (recovery now waits for STOP).
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: controller: an open-drain 1 driven high; even-parity T; the parity read back at the
   send; no repeated START; no ACK check; STOP after every byte; LSB first. Monitor: header not
   checked; ACK not checked; even parity; SDA not watched in a data bit; no wait for STOP after
   a violation; no IRQ. *)

open! Base
open! Stdio
open Spex
module H = Harness

let scl, sda = 0, 1
let q = 10
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let b v p = (v lsr p) land 1
let odd_t x = 1 - (Int.popcount x land 1)

(* ---- the target ---- *)
type target =
  { addr : int
  ; mutable prev : int
  ; mutable bits : int list
  ; mutable phase : [ `Idle | `Hdr | `Hack | `Sr | `Addr | `Aack | `Data | `T ]
  ; mutable byte : int
  ; mutable pull : bool
  ; mutable seen : string list
  ; mutable od_violations : int (* SDA driven high by the controller in an open-drain phase *)
  }

let target addr = { addr; prev = 3; bits = []; phase = `Idle; byte = 0; pull = false; seen = []; od_violations = 0 }

let step t ~oe lv =
  let lv = if t.pull then lv land lnot (1 lsl sda) else lv in
  let s_ = b lv scl and d = b lv sda and ps = b t.prev scl and pd = b t.prev sda in
  (match t.phase with
   | `Hdr | `Addr -> if b oe sda = 1 && d = 1 && not t.pull then t.od_violations <- t.od_violations + 1
   | _ -> ());
  if s_ = 1 && ps = 1 && d <> pd
  then (
    if d = 0
    then (
      (* START or repeated START *)
      t.bits <- [];
      t.phase <- (match t.phase with `Sr -> `Addr | _ -> `Hdr))
    else (
      if not (List.is_empty t.bits) then t.seen <- Printf.sprintf "STOP after %d stray bits" (List.length t.bits) :: t.seen;
      t.seen <- "STOP" :: t.seen;
      t.phase <- `Idle))
  else if s_ = 1 && ps = 0
  then (
    match t.phase with
    | `Hdr | `Addr | `Data ->
      t.bits <- d :: t.bits;
      if List.length t.bits = 8
      then (
        let v = List.fold (List.rev t.bits) ~init:0 ~f:(fun a x -> (a lsl 1) lor x) in
        t.bits <- [];
        t.byte <- v;
        match t.phase with
        | `Hdr -> t.seen <- Printf.sprintf "header %02x" v :: t.seen; t.phase <- `Hack
        | `Addr -> t.seen <- Printf.sprintf "address %02x" v :: t.seen; t.phase <- `Aack
        | _ -> t.phase <- `T)
    | `T ->
      t.seen <- Printf.sprintf "data %02x T %s" t.byte (if d = odd_t t.byte then "good" else "BAD") :: t.seen;
      t.phase <- `Data
    | _ -> ())
  else if s_ = 0 && ps = 1
  then (
    (* ACK: pull SDA low for the ACK clock, after the byte's last fall *)
    match t.phase with
    | `Hack when not t.pull -> if t.byte = 0xFC then t.pull <- true
    | `Aack when not t.pull -> if t.byte = (t.addr lsl 1) then t.pull <- true
    | `Hack -> t.pull <- false; t.phase <- `Sr
    | `Aack -> t.pull <- false; t.phase <- `Data
    | _ -> ());
  t.prev <- lv;
  lv
;;

(* ---- Drive ---- *)

let push_marked (t : H.t) l =
  List.iter l ~f:(fun (mark, byte) ->
    H.set t.i.host.tx_data byte;
    H.set t.i.host.tx_mark (if mark then 1 else 0);
    H.pulse t t.i.host.tx_push 1);
  H.set t.i.host.tx_mark 0
;;

let%expect_test "I3C SDR controller (Drive): private writes to a target model" =
  let run ~to_addr data =
    let t = H.create () in
    let spec = Protocols.i3c_private_write ~scl ~sda ~q in
    H.load t spec;
    let tg = target 0x2A in
    t.device <- (fun ~out ~oe -> step tg ~oe (H.pullups ~out ~oe));
    H.start t ();
    push_marked t ([ false, 0xFC; false, to_addr lsl 1 ] @ List.mapi data ~f:(fun i x -> i = List.length data - 1, x));
    H.cycles t (((List.length data + 3) * 9 * 4 * q) + 200);
    printf "target: %s; SDA driven high in open-drain phases: %d cycles\n" (String.concat ~sep:"; " (List.rev tg.seen)) tg.od_violations;
    List.iter (H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name)
  in
  run ~to_addr:0x2A [ 0x00; 0x01; 0xA5; 0xFF ];
  run ~to_addr:0x2A [ 0x80 ];
  (* no target at that address: NACK *)
  run ~to_addr:0x31 [ 0x12 ];
  [%expect {|
    target: header fc; address 54; data 00 T good; data 01 T good; data a5 T good; data ff T good; STOP after 1 stray bits; STOP; SDA driven high in open-drain phases: 0 cycles
    target: header fc; address 54; data 80 T good; STOP after 1 stray bits; STOP; SDA driven high in open-drain phases: 0 cycles
    target: header fc; address 62; SDA driven high in open-drain phases: 0 cycles
      TIMEOUT in nack
    |}]
;;

(* ---- Check ---- *)

(* the bus: SCL low 2q, high 2q; [t_flip] flips the T-bit of data byte k *)
let bus ?(hdr = 0xFC) ?(ack = true) ?(t_flip = -1) ?(glitch = false) addr data =
  let out = ref [] in
  let lv = ref 3 in
  let emit k = for _ = 1 to k do out := !lv :: !out done in
  let set p v = lv := if v = 1 then !lv lor (1 lsl p) else !lv land lnot (1 lsl p) in
  let bit v = set scl 0; emit q; set sda v; emit q; set scl 1; emit (2 * q) in
  emit 50;
  set sda 0; emit (2 * q);
  List.iter (List.init 8 ~f:(fun i -> b hdr (7 - i))) ~f:bit;
  bit (if ack then 0 else 1);
  (* repeated START *)
  set scl 0; emit q; set sda 1; emit q; set scl 1; emit q; set sda 0; emit q;
  List.iter (List.init 8 ~f:(fun i -> b (addr lsl 1) (7 - i))) ~f:bit;
  bit 0;
  List.iteri data ~f:(fun k x ->
    List.iteri (List.init 8 ~f:(fun i -> b x (7 - i))) ~f:(fun i v ->
      if glitch && k = 0 && i = 3
      then (set scl 0; emit q; set sda v; emit q; set scl 1; emit q; set sda (1 - v); emit q)
      else bit v);
    bit (odd_t x lxor if k = t_flip then 1 else 0));
  set scl 0; emit q; set sda 0; emit q; set scl 1; emit q; set sda 1; emit (3 * q);
  List.rev !out
;;

let%expect_test "I3C SDR monitor (Check): private writes, then a bad header, a NACK, a bad T-bit, a glitch" =
  let run wave =
    let t = H.create () in
    let spec = Protocols.i3c_monitor ~scl ~sda in
    H.load t spec;
    H.set t.i.host.recover_loc 0;
    H.set t.i.host.match_addr 0x7E;
    H.set t.i.host.rx_wm 31;
    let w = ref wave in
    t.device <- (fun ~out:_ ~oe:_ -> match !w with d :: rest -> w := rest; d | [] -> 3);
    H.start t ~loc:1 ~role:Layout.Role.check ();
    let got = ref [] and log = ref [] in
    let t0 = t.cycle in
    while t.cycle - t0 < List.length wave + 50 do
      if not (H.getb t.o.status.irq) then H.cycle t
      else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
      else (got := !got @ [ H.drain_rx t ]; H.pulse t t.i.host.irq_ack 1)
    done;
    List.iter !got ~f:(fun l -> printf "write: %s\n" (hex l));
    let rest = H.drain_rx t in
    if not (List.is_empty rest) then printf "  left in the RX FIFO: %s\n" (hex rest);
    List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
    printf "  monitor drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
  in
  run (bus 0x2A [ 0x00; 0x01; 0xA5 ] @ bus 0x10 [ 0xFF ]);
  run (bus ~hdr:0xF8 0x2A [ 0x01 ] @ bus 0x10 [ 0x02 ]);
  run (bus ~ack:false 0x2A [ 0x01 ] @ bus 0x10 [ 0x02 ]);
  run (bus ~t_flip:1 0x2A [ 0x01; 0x03; 0x07 ] @ bus 0x10 [ 0x02 ]);
  run (bus ~glitch:true 0x2A [ 0x01 ] @ bus 0x10 [ 0x02 ]);
  [%expect {|
    write: 54 00 01 a5
    write: 20 ff
      monitor drove the pins: false
    write: 20 02
      TIMEOUT in hdr_bad
      monitor drove the pins: false
    write: 20 02
      TIMEOUT in nack
      monitor drove the pins: false
    write: 54 01 20 02
      TIMEOUT in t_bad
      monitor drove the pins: false
    write: 54 20 02
      UNEXPECTED in d_h
      monitor drove the pins: false
    |}]
;;

let%expect_test "I3C spec sizes" =
  List.iter [ Protocols.i3c_private_write ~scl ~sda ~q; Protocols.i3c_monitor ~scl ~sda ] ~f:(fun (s : Spec.t) ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    i3c_private_write: 30 locations, warnings []
    i3c_monitor: 23 locations, warnings []
    |}]
;;
