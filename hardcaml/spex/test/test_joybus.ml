(* N64 / GameCube Joybus (WO-4.2 batch 2, 2026-12-07).
   The oracle is written from the community descriptions of the N64 and GameCube controller
   protocol as remembered, not from the specs: one open-drain data line pulled up; each bit a
   4 us cell starting with a fall, low for 1 us (a 1) or 3 us (a 0); a console command is bytes
   MSB first then a stop bit (a 1); the controller answers about 2 us later with bytes MSB first
   then its stop bit, 2 us low; N64: 0x00 (identify) answers 0x05 0x00 0x0x, 0x01 (status)
   answers 4 bytes (buttons, stick X, stick Y); GameCube: 0x40 0x03 0x00 (poll) answers 8 bytes
   [Memory: N64brew and the Nintendo GameCube controller protocol write-ups; not re-read]. Time:
   cycles at 40 MHz, 40 per microsecond.
   Measured (2026-12-07): the console's commands (N64 0x00 and 0x01, GameCube 0x40 0x03 0x00)
   reach the controller model, which answers; the console reads the answers (3, 4 and 8 bytes)
   up to the controller's stop bit and raises the IRQ; no controller is a TIMEOUT in "listen".
   The monitor reads both directions (a console frame ends with its stop bit pushed as 0x80, the
   answer follows at once), and logs a 0 held low for 4 us (TIMEOUT in "r_0") and a 3 us cell
   (UNEXPECTED in "r_hi"); the next exchange is still read.
   Found on the way: the answer came too soon for the monitor's idle rule (after a console frame
   it now takes the answer at once); the console's stop bit is pushed by the R2 partial push on
   the edge that ends the frame, before the IRQ; the controller model ended a command too early
   (a 1 bit before a byte boundary is high 3 us plus a location entry).
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: console: 1 and 0 widths swapped; no stop bit; a 2 us stop bit (survived at first:
   the model took any last bit as the stop; it now wants a 1); a 5 us cell; no reply timeout.
   Receiver: the 1 window into the stop's; a 0 sampled at 1.2 us; no cell window; LSB first;
   the console stop bit not pushed. Monitor: the answer needing idle time; no IRQ at the
   controller's stop. *)

open! Base
open! Stdio
open Spex
module H = Harness

let pin = 0
let u = 40
let tol = 12
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let b v k = (v lsr k) land 1

(* the line for bytes then a stop bit: a list of low / high lengths in cycles *)
let cells ?(stop_low = u) ?(widths = []) bytes =
  let bits = List.concat_map bytes ~f:(fun x -> List.init 8 ~f:(fun i -> b x (7 - i))) in
  List.concat_mapi bits ~f:(fun i x ->
    let lo = Option.value (List.Assoc.find widths ~equal:Int.equal i) ~default:(if x = 1 then u else 3 * u) in
    [ 0, lo; 1, (4 * u) - lo ])
  @ [ 0, stop_low; 1, 4 * u - stop_low ]
;;

let level_list l = List.concat_map l ~f:(fun (v, k) -> List.init k ~f:(fun _ -> v))

(* ---- the controller model: answers what it decodes on the line ---- *)
type controller =
  { gc : bool
  ; mutable prev : int
  ; mutable fall : int
  ; mutable bits : int list
  ; mutable last_rise : int
  ; mutable answer : int list (* levels to put out, one per cycle *)
  ; mutable now : int
  ; mutable seen : string list
  ; mute : bool
  }

let controller ?(gc = false) ?(mute = false) () = { gc; prev = 1; fall = -1; bits = []; last_rise = 0; answer = []; now = 0; seen = []; mute }

let reply c cmd =
  match cmd with
  | [ 0x00 ] | [ 0xFF ] -> Some (if c.gc then [ 0x09; 0x00; 0x03 ] else [ 0x05; 0x00; 0x02 ])
  | [ 0x01 ] when not c.gc -> Some [ 0x80; 0x10; 0x7F; 0x81 ]
  | [ 0x40; 0x03; 0x00 ] when c.gc -> Some [ 0x00; 0x80; 0x80; 0x80; 0x80; 0x80; 0x1F; 0x1F ]
  | _ -> None
;;

let step c lv =
  let answering = not (List.is_empty c.answer) in
  let line = match c.answer with x :: rest -> c.answer <- rest; lv land x | [] -> lv in
  let v = line land 1 in
  (* its own answer is not a command *)
  if answering then c.bits <- [];
  if v = 0 && c.prev = 1 then c.fall <- c.now;
  if v = 1 && c.prev = 0 && c.fall >= 0 && not answering
  then (
    c.bits <- (if c.now - c.fall < 2 * u then 1 else 0) :: c.bits;
    c.last_rise <- c.now);
  (* the console's command ends with its stop bit and more than 3 us of high line *)
  if v = 1 && List.length c.bits > 0 && c.now - c.last_rise = (7 * u / 2) && List.is_empty c.answer
  then (
    let bits = List.rev c.bits in
    c.bits <- [];
    if List.length bits % 8 = 1 && List.last_exn bits = 0
    then c.seen <- "a console stop bit that is not a 1" :: c.seen
    else if List.length bits % 8 = 1
    then (
      let bytes = List.chunks_of (List.take bits (List.length bits - 1)) ~length:8 |> List.map ~f:(List.fold ~init:0 ~f:(fun a x -> (a lsl 1) lor x)) in
      c.seen <- Printf.sprintf "command %s" (hex bytes) :: c.seen;
      match reply c bytes with
      | Some r when not c.mute -> c.answer <- level_list (cells ~stop_low:(2 * u) r)
      | _ -> ()));
  c.prev <- v;
  c.now <- c.now + 1;
  line
;;

(* ---- Drive ---- *)

let%expect_test "Joybus console (Drive): N64 identify and status, a GameCube poll, no controller" =
  let run ?(gc = false) ?mute cmd =
    let t = H.create () in
    let spec = Protocols.joybus_console ~pin ~u ~tol ~reply:(20 * u) in
    H.load t spec;
    H.set t.i.host.open_drain 1;
    H.set t.i.host.recover_loc 0;
    H.set t.i.host.rx_wm 31;
    let c = controller ~gc ?mute () in
    t.device <- (fun ~out ~oe -> step c (H.pullups ~out ~oe));
    H.start t ();
    H.push_frame t cmd;
    let irq = ref false and log = ref [] in
    let t0 = t.cycle in
    while t.cycle - t0 < 16000 do
      if not (H.getb t.o.status.irq) then H.cycle t
      else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
      else (irq := true; H.pulse t t.i.host.irq_ack 1)
    done;
    printf "controller saw %s; console read %s%s\n" (String.concat ~sep:"; " (List.rev c.seen)) (hex (H.drain_rx t)) (if !irq then " (IRQ)" else "");
    List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name)
  in
  run [ 0x00 ];
  run [ 0x01 ];
  run ~gc:true [ 0x40; 0x03; 0x00 ];
  run ~mute:true [ 0x01 ];
  [%expect {|
    controller saw command 00; console read 05 00 02 (IRQ)
    controller saw command 01; console read 80 10 7f 81 (IRQ)
    controller saw command 40 03 00; console read 00 80 80 80 80 80 1f 1f (IRQ)
    controller saw command 01; console read
      TIMEOUT in listen
    |}]
;;

(* ---- Check ---- *)

let%expect_test "Joybus monitor (Check): commands and answers, then faults" =
  let run wave =
    let t = H.create () in
    let spec = Protocols.joybus_monitor ~pin ~u ~tol ~idle_min:(10 * u) in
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
    List.iter !got ~f:(fun f -> printf "frame: %s\n" (hex f));
    List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
    printf "  monitor drove the pin: %b\n" (H.get t.o.pins_oe <> 0)
  in
  let idle k = [ 1, k ] in
  let exchange cmd ans = idle (20 * u) @ cells cmd @ idle (2 * u) @ cells ~stop_low:(2 * u) ans in
  run (level_list (exchange [ 0x01 ] [ 0x80; 0x10; 0x7F; 0x81 ] @ exchange [ 0x40; 0x03; 0x00 ] [ 0x00; 0x80; 0x80; 0x80 ] @ idle (20 * u)));
  (* a 0 bit low for 4 us; a cell of 3 us; then a good exchange *)
  let good = exchange [ 0x01 ] [ 0x12 ] @ idle (20 * u) in
  run (level_list (idle (20 * u) @ cells ~widths:[ 3, 4 * u ] [ 0x00 ] @ good));
  run (level_list (idle (20 * u) @ [ 0, u; 1, 2 * u ] @ cells [ 0x01 ] @ good));
  [%expect {|
    frame: 01 80
    frame: 80 10 7f 81
    frame: 40 03 00 80
    frame: 00 80 80 80
      monitor drove the pin: false
    frame: 01 80
    frame: 12
      TIMEOUT in r_0
      monitor drove the pin: false
    frame: 01 80
    frame: 12
      UNEXPECTED in r_hi
      monitor drove the pin: false
    |}]
;;

let%expect_test "Joybus spec sizes" =
  List.iter [ Protocols.joybus_console ~pin ~u ~tol ~reply:800; Protocols.joybus_monitor ~pin ~u ~tol ~idle_min:400 ] ~f:(fun (s : Spec.t) ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    joybus_console: 11 locations, warnings []
    joybus_monitor: 6 locations, warnings []
    |}]
;;
