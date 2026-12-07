(* 1-Wire device side, standard speed (WO-4.2 batch 2, 2026-12-07).
   The oracle is a 1-Wire master written from the Maxim 1-Wire descriptions as remembered, not
   from the specs: one open-drain line pulled up; a reset is the master holding the line low for
   at least 480 us; a device answers 15 to 60 us after the line rises with a presence pulse, 60 to
   240 us low; the master samples presence 70 us after releasing; time slots of 60 to 120 us,
   each starting with the master's fall: write 1 is low 1 to 15 us, write 0 low 60 to 120 us, and
   the device samples 15 to 60 us after the fall; read: the master pulls low for at least 1 us
   and samples within 15 us of its fall, a device sending 0 holding the line low; bytes go LSB
   first; READ ROM is 0x33 (the 8-byte ROM ID follows) [Memory: Maxim application note 126 and
   DS18B20 datasheet; not re-read]. Time: cycles at 40 MHz, 40 per microsecond.
   Measured (2026-12-07): the device answers the bench master's reset with a presence pulse,
   receives READ ROM (0x33) and answers the master's read slots with the 8-byte ID the host
   pushed beforehand, then receives a second command after a second reset (0xCC 0x44). The monitor
   reads reset, presence and bytes (one IRQ per presence), does not drive the line, and logs a
   300 us low (UNEXPECTED in "lo"), no presence and a presence 80 us after the rise (TIMEOUT in
   "rst_up"), a 150 us slot (UNEXPECTED in "rst_lo2").
   Found on the way: after a slot's 30 us sample the device waited for a rise, but a write 1's
   rise comes at 1 to 15 us: it waits for the line to be high (a level) now.
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: device: no presence pulse; the sample at 10 us (survived at first: the bench's write 1
   was 6 us low; it is 12 us now, still legal); MSB first; a 1 sent as 0; a 0 held only 5 us; the
   answer after no command byte; a reset not seen in the slots. Monitor: the reset minimum not
   checked; the presence window to 100 us; the sample at 10 us (likewise); a long slot not
   caught (first written leaving the 120 us edge: ineffective); no IRQ (survived at first: the
   test drained the FIFO at the end; it counts IRQs now). *)

open! Base
open! Stdio
open Spex
module H = Harness

let pin = 0
let u = 40
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let b v k = (v lsr k) land 1

(* ---- the master: its drive as (level, cycles) segments; samples taken from the line ---- *)
(* the master's own drive for a whole exchange, with samples taken through callbacks *)
let master_wave ~presence ~bits_out ~nread =
  let w = ref [] in
  let add v n = w := !w @ [ v, n ] in
  add 1 (100 * u);
  add 0 (480 * u);
  add 1 (70 * u);
  presence := List.length !w;
  add 1 (430 * u);
  List.iter bits_out ~f:(fun x -> if x = 1 then (add 0 (12 * u); add 1 (58 * u)) else (add 0 (60 * u); add 1 (10 * u)));
  for _ = 1 to nread * 8 do add 0 (2 * u); add 1 (13 * u); add 1 (55 * u) done;
  add 1 (200 * u);
  !w
;;

let%expect_test "1-Wire device (Drive): presence, READ ROM with the ID answered, then a second reset" =
  let t = H.create () in
  let spec = Protocols.onewire_device ~pin ~u ~cmd_bytes:1 in
  H.load t spec;
  H.set t.i.host.open_drain 1;
  H.set t.i.host.recover_loc 0;
  H.set t.i.host.rx_wm 31;
  H.start t ();
  let id = [ 0x28; 0xFF; 0x4C; 0x60; 0x91; 0x16; 0x04; 0x8E ] in
  let run ?(push = []) cmd nread =
    H.push_tx t push;
    let bits_out = List.concat_map cmd ~f:(fun x -> List.init 8 ~f:(fun i -> b x i)) in
    let presence = ref 0 in
    let wave = master_wave ~presence ~bits_out ~nread in
    (* expand, remembering where the samples are: presence at the start of segment [presence],
       read samples 15 us after each read slot's fall *)
    let levels = List.concat_map wave ~f:(fun (v, n) -> List.init n ~f:(fun _ -> v)) |> Array.of_list in
    let starts = List.folding_map wave ~init:0 ~f:(fun acc (_, n) -> acc + n, acc) |> Array.of_list in
    let pres_at = starts.(!presence) in
    let nw = List.length wave in
    let read_falls = List.init (nread * 8) ~f:(fun k -> starts.(nw - 1 - (3 * ((nread * 8) - k)))) in
    let line = Array.create ~len:(Array.length levels) 1 in
    let i = ref 0 in
    t.device
    <- (fun ~out ~oe ->
         let dev = H.pullups ~out ~oe land 1 in
         let v = if !i < Array.length levels then levels.(!i) land dev else dev in
         if !i < Array.length line then line.(!i) <- v;
         Int.incr i;
         0xFE lor v);
    H.cycles t (Array.length levels);
    let presence_seen = line.(pres_at) = 0 in
    let bits = List.map read_falls ~f:(fun f -> line.(f + (15 * u))) in
    let bytes = List.chunks_of bits ~length:8 |> List.map ~f:(List.foldi ~init:0 ~f:(fun i a x -> a lor (x lsl i))) in
    printf "presence %b; master read %s; device received %s\n" presence_seen (hex bytes) (hex (H.drain_rx t))
  in
  run ~push:id [ 0x33 ] 8;
  printf "(ROM ID %s)\n" (hex id);
  run [ 0xCC; 0x44 ] 0;
  List.iter (H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
  [%expect {|
    presence true; master read 28 ff 4c 60 91 16 04 8e; device received 33
    (ROM ID 28 ff 4c 60 91 16 04 8e)
    presence true; master read ; device received cc 44
    |}]
;;

(* ---- Check ---- *)

(* the line from (level, us) segments *)
let line segs = List.concat_map segs ~f:(fun (v, n) -> List.init (n * u) ~f:(fun _ -> v))
let reset_pres ?(rst = 500) ?(gap = 30) ?(pres = 120) () = [ 0, rst; 1, gap; 0, pres; 1, 300 - gap - pres ]
(* write 1: low 12 us (legal: 1 to 15), so a sample before 15 us is caught *)
let wr x = List.concat_map (List.init 8 ~f:(fun i -> b x i)) ~f:(fun v -> if v = 1 then [ 0, 12; 1, 58 ] else [ 0, 60; 1, 10 ])

let%expect_test "1-Wire monitor (Check): reset, presence, bytes, then faults" =
  let run segs =
    let wave = line ([ 1, 100 ] @ segs @ [ 1, 300 ]) in
    let t = H.create () in
    let spec = Protocols.onewire_monitor ~pin ~u in
    H.load t spec;
    H.set t.i.host.recover_loc 0;
    H.set t.i.host.rx_wm 31;
    let w = ref wave in
    t.device <- (fun ~out:_ ~oe:_ -> match !w with d :: rest -> w := rest; 0xFE lor d | [] -> 0xFF);
    H.start t ~role:Layout.Role.check ();
    let got = ref [] and log = ref [] and irqs = ref 0 in
    let t0 = t.cycle in
    while t.cycle - t0 < List.length wave + 50 do
      if not (H.getb t.o.status.irq) then H.cycle t
      else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
      else (Int.incr irqs; got := !got @ H.drain_rx t; H.pulse t t.i.host.irq_ack 1)
    done;
    let n_irq = !irqs in
    printf "bytes: %s (IRQs %d)\n" (hex (!got @ H.drain_rx t)) n_irq;
    List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
    printf "  monitor drove the pin: %b\n" (H.get t.o.pins_oe <> 0)
  in
  run (reset_pres () @ wr 0xCC @ wr 0x44 @ reset_pres () @ wr 0x33);
  (* a reset of 300 us; no presence; a presence after 80 us; a write-0 slot of 150 us *)
  run ([ 0, 300; 1, 300 ] @ reset_pres () @ wr 0x33);
  run ([ 0, 500; 1, 300 ] @ reset_pres () @ wr 0x33);
  run (reset_pres ~gap:80 () @ reset_pres () @ wr 0x33);
  run (reset_pres () @ [ 0, 150; 1, 20 ] @ reset_pres () @ wr 0x33);
  [%expect {|
    bytes: cc 44 33 (IRQs 2)
      monitor drove the pin: false
    bytes: 33 (IRQs 1)
      UNEXPECTED in lo
      monitor drove the pin: false
    bytes: 33 (IRQs 1)
      TIMEOUT in rst_up
      monitor drove the pin: false
    bytes: 33 (IRQs 1)
      TIMEOUT in rst_up
      monitor drove the pin: false
    bytes: 33 (IRQs 2)
      UNEXPECTED in rst_lo2
      monitor drove the pin: false
    |}]
;;

let%expect_test "1-Wire device spec sizes" =
  List.iter [ Protocols.onewire_device ~pin ~u ~cmd_bytes:1; Protocols.onewire_device ~pin ~u ~cmd_bytes:2; Protocols.onewire_monitor ~pin ~u ] ~f:(fun (s : Spec.t) ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    onewire_device: 15 locations, warnings []
    onewire_device: 18 locations, warnings []
    onewire_monitor: 10 locations, warnings []
    |}]
;;
