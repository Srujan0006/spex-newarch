(* MIL-STD-1553B words (WO-4.2 batch 2, 2026-12-07).
   The oracle is written from MIL-STD-1553B as remembered, not from the specs: 1 Mb/s
   Manchester II bi-phase (a 1 is positive then negative in its bit time, a 0 the reverse);
   a word is 20 bit times: a 3-bit sync (positive 1.5 bits then negative 1.5 bits for a
   command or status word, the reverse for a data word), 16 data bits MSB first and an odd
   parity bit; words of a message follow each other without a gap [Memory: MIL-STD-1553B
   sections 4.3.3.1-4.3.3.5; not re-read]. At a logic-level transceiver interface the
   positive and negative halves are P and N, both low when the bus is idle. Time: cycles at
   40 MHz, a half bit is 20 cycles.
   Measured (2026-12-07): the transmitter's words (a receive command, two data words without a
   gap, later a status word) decode at the oracle with good syncs and parities, every half bit
   20 cycles. The monitor reads two messages of contiguous words (one IRQ per word), checks the
   16-bit odd parity in the engine (two location families for the second byte) and logs one
   fault per run, the next word still read: a parity error in either family (UNEXPECTED in
   "pme"), a half bit of 1.5 (UNEXPECTED in "m1"), a sync of 1 + 1.5 bits (UNEXPECTED in "cs").
   Found on the way: words pushed together drifted by a location entry each (the next word's
   first byte is now loaded during the parity bit, so its sync starts exactly at the bit's
   end); levels set by an entry action come 5 cycles after the edge (the idle levels are on
   the edge); contiguous words were not seen (a data sync after a parity 1 keeps N high: no
   rise; the parity bit's end now branches on the levels); after a violation the rest of the
   word was taken for syncs (a sync from an idle bus now needs a bit time of quiet).
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: transmitter: Manchester inverted; sync types swapped; a 2-bit sync half; N not
   complementary; a gap between words. Monitor: parity families swapped (each); no tolerance
   window on half bits; the sync half not checked; contiguous data words missed; no quiet
   before a sync; the sync type not pushed; no IRQ (survived at first: the test drained the
   FIFO whatever the IRQ; it now counts them). *)

open! Base
open! Stdio
open Spex
module H = Harness

let p, n = 0, 1
let h = 20
let tol = 4
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let b v k = (v lsr k) land 1
let odd_parity w = 1 - (Int.popcount w land 1)

(* the P / N levels of a word, one per cycle *)
let word ?(bad_parity = false) ?(halves = []) ~data w =
  let sync = if data then [ 0; 0; 0; 1; 1; 1 ] else [ 1; 1; 1; 0; 0; 0 ] in
  let bits = List.init 16 ~f:(fun i -> b w (15 - i)) @ [ odd_parity w lxor if bad_parity then 1 else 0 ] in
  let hs = sync @ List.concat_map bits ~f:(fun x -> [ x; 1 - x ]) in
  List.concat_mapi hs ~f:(fun i v ->
    let len = if i < 6 then h else Option.value (List.Assoc.find halves ~equal:Int.equal (i - 6)) ~default:h in
    List.init len ~f:(fun _ -> v lor ((1 - v) lsl n)))
;;

let idle k = List.init k ~f:(fun _ -> 0)

(* decode: a word starts where P or N rises from idle; each half sampled at its centre *)
let decode levels =
  let a = Array.of_list levels in
  let len = Array.length a in
  let out = ref [] in
  let i = ref 1 in
  while !i < len do
    if a.(!i) <> 0 && a.(!i - 1) = 0 || (!i > 1 && false)
    then (
      let s = !i in
      let rec words s =
        if s + (40 * h) > len || a.(s) = 0 then s
        else (
          let half k = let j = s + (k * h) + (h / 2) in if j < len then b a.(j) p else 0 in
          let data = half 0 = 0 in
          let sync_ok = List.for_all [ 0; 1; 2 ] ~f:(fun k -> half k = (if data then 0 else 1)) && List.for_all [ 3; 4; 5 ] ~f:(fun k -> half k = (if data then 1 else 0)) in
          let bits = List.init 17 ~f:(fun k -> if half (6 + (2 * k)) <> half (7 + (2 * k)) then half (6 + (2 * k)) else -1) in
          let wv = List.fold (List.take bits 16) ~init:0 ~f:(fun acc x -> (acc lsl 1) lor x) in
          let par = List.nth_exn bits 16 in
          out
          := Printf.sprintf "%s word %04x%s%s" (if data then "data" else "command/status") wv (if sync_ok then "" else " (bad sync)") (if List.mem bits (-1) ~equal:Int.equal then " (bad bit)" else if par = odd_parity wv then "" else " (bad parity)")
             :: !out;
          words (s + (40 * h)))
      in
      let e = words s in
      out := "  (idle)" :: !out;
      i := e)
    else Int.incr i
  done;
  List.rev !out
;;

(* ---- Drive ---- *)

let push_word (t : H.t) ~data w =
  List.iteri [ w lsr 8; w land 0xFF; odd_parity w lsl 7 ] ~f:(fun k x ->
    H.set t.i.host.tx_data x;
    H.set t.i.host.tx_mark (if data && k = 0 then 1 else 0);
    H.pulse t t.i.host.tx_push 1);
  H.set t.i.host.tx_mark 0
;;

let%expect_test "1553B word transmitter (Drive): a receive command with two data words, then a status word" =
  let t = H.create () in
  H.load t (Protocols.m1553_tx ~p ~n ~h);
  let levels = ref [] in
  t.device <- (fun ~out ~oe -> let lv = H.pullups ~out ~oe in levels := lv :: !levels; lv);
  H.start t ();
  H.cycles t 50;
  (* RT 5, receive, subaddress 1, 2 words: 00101 0 00001 00010 *)
  push_word t ~data:false 0x2822;
  push_word t ~data:true 0x1234;
  push_word t ~data:true 0xFFFF;
  H.cycles t (4 * 40 * h);
  push_word t ~data:false 0x2800;
  H.cycles t (2 * 40 * h);
  List.iter (decode (List.rev !levels |> List.map ~f:(fun v -> v land 3))) ~f:print_endline;
  [%expect {|
    command/status word 2822
    data word 1234
    data word ffff
      (idle)
    command/status word 2800
      (idle)
    |}]
;;

(* ---- Check ---- *)

let%expect_test "1553B monitor (Check): a message, then a parity error, a long half bit, a bad sync" =
  let run wave =
    let t = H.create () in
    let spec = Protocols.m1553_monitor ~p ~n ~h ~tol in
    H.load t spec;
    H.set t.i.host.recover_loc 0;
    H.set t.i.host.rx_wm 31;
    let w = ref wave in
    t.device <- (fun ~out:_ ~oe:_ -> match !w with d :: rest -> w := rest; d | [] -> 0);
    H.start t ~role:Layout.Role.check ();
    let got = ref [] and log = ref [] and irqs = ref 0 in
    let t0 = t.cycle in
    while t.cycle - t0 < List.length wave + 50 do
      if not (H.getb t.o.status.irq) then H.cycle t
      else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
      else (Int.incr irqs; got := !got @ H.drain_rx t; H.pulse t t.i.host.irq_ack 1)
    done;
    let rec words = function
      | ty :: hi :: lo :: rest -> Printf.sprintf "%s %04x" (if ty = 0x80 then "data" else "cmd/status") (((lnot hi land 0xFF) lsl 8) lor (lnot lo land 0xFF)) :: words rest
      | [] -> []
      | l -> [ Printf.sprintf "partial [%s]" (hex l) ]
    in
    let n_irq = !irqs in
    printf "words: %s (IRQs %d)\n" (String.concat ~sep:", " (words (!got @ H.drain_rx t))) n_irq;
    List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
    printf "  monitor drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
  in
  run (idle 100 @ word ~data:false 0x2822 @ word ~data:true 0x1234 @ word ~data:true 0xFFFF @ idle (8 * h) @ word ~data:false 0x2800 @ word ~data:true 0x8000 @ word ~data:true 0x0001 @ idle 100);
  let good = idle (8 * h) @ word ~data:false 0x2800 @ idle 100 in
  run (idle 100 @ word ~data:true ~bad_parity:true 0x1234 @ good);
  run (idle 100 @ word ~data:true ~bad_parity:true 0x1235 @ good);
  run (idle 100 @ word ~data:true ~halves:[ 9, 3 * h / 2 ] 0x1234 @ good);
  run (idle 100 @ List.init (2 * h) ~f:(fun _ -> 1) @ List.init (3 * h) ~f:(fun _ -> 2) @ word ~data:true 0x00FF @ good);
  [%expect {|
    words: cmd/status 2822, data 1234, data ffff, cmd/status 2800, data 8000, data 0001 (IRQs 6)
      monitor drove the pins: false
    words: data 1234, cmd/status 2800 (IRQs 1)
      UNEXPECTED in pme
      monitor drove the pins: false
    words: data 1235, cmd/status 2800 (IRQs 1)
      UNEXPECTED in pme
      monitor drove the pins: false
    words: data 1728, partial [ff] (IRQs 1)
      UNEXPECTED in m1
      monitor drove the pins: false
    words: cmd/status 2800 (IRQs 1)
      UNEXPECTED in cs
      monitor drove the pins: false
    |}]
;;

let%expect_test "1553B spec sizes" =
  List.iter [ Protocols.m1553_tx ~p ~n ~h; Protocols.m1553_monitor ~p ~n ~h ~tol ] ~f:(fun (s : Spec.t) ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    m1553_tx: 16 locations, warnings []
    m1553_monitor: 21 locations, warnings []
    |}]
;;
