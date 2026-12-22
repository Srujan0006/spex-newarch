(* How far off the nominal bit rate the CAN 2.0A and USB low-speed receivers still work,
   against a limit predicted from the bit stuffing rule.

   The prediction. An NRZ/NRZI receive lane with divider [n] restarts its bit grid on every
   edge and samples [h + k n] cycles after it, h = n / 2 (ENGINE.md, bit lane). Stuffing
   bounds the time between edges to [r] bit cells: r = 5 for CAN (a stuff bit after 5 equal
   bits), r = 7 for USB (a 0, then six ones, then the stuffed 0). If r cells last E cycles
   on the wire, the lane must take exactly r samples in them:
     h + (r - 1) n + 1 <= E <= h + r n
   (a sample due in the cycle of the next edge is not taken). A shorter run is never
   tighter. With a cell of P cycles, E is floor or ceiling of r P, so the limits are
     P_min = (h + (r - 1) n + 1) / r     P_max = (h + r n) / r
   about +-10 % for CAN and +-7 % for USB.

   The sweep. The transmitters are open loop, on their own clock: cell i starts at
   floor (i P), P an exact fraction. Each receiver runs at P_min, P_max, steps between
   them, and 0.1 cycle outside each limit, where it must fail. These are clean digital edges:
   no jitter, no edge asymmetry, no bus delay, so they are the receiver's limit, not a cable's.
   CAN also needs the chip's ACK dominant in the middle of the transmitter's ACK slot.
   Mutant (by hand, 2026-12-18): the sample point 2 cycles late in both lane.ml and
   lane_model.ml (so lockstep agrees): every sweep fails at its fast limit and passes 0.1
   cycle beyond its slow one. *)

open! Base
open! Stdio
open Spex
module H = Harness
module C = Can_node
module U = Test_usb

(* a cell length of num / den cycles *)
let cell_start ~num ~den i = i * num / den

(** CAN: one frame into the chip at [num / den] cycles per bit; the lane is set to [n]. *)
let can ~n ~num ~den (f : C.frame) =
  let t = H.create () in
  H.load t (Protocols.can_rx ~pin:0 ~n);
  let nbits = List.length (C.header_and_data f) in
  Test_can.set_lane t 1 { (Test_can.can_cfg ~dir:1 ~frame_bits:nbits ()) with div_int = n };
  H.set t.i.host.open_drain 1;
  let bits = Array.of_list (C.tx_bits f) in
  let slot = Array.length bits in
  let at = cell_start ~num ~den in
  let t0 = ref Int.max_value in
  let cell = ref 0 in
  let ack = ref false in
  t.device
  <- (fun ~out ~oe ->
       let k = t.H.cycle - !t0 in
       while k >= at (!cell + 1) do Int.incr cell done;
       let chip = if oe land 1 = 1 then out land 1 else 1 in
       if k = (at slot + at (slot + 1)) / 2 then ack := chip = 0;
       let b = if k >= 0 && !cell < slot then bits.(!cell) else 1 in
       0xFE lor (b land chip));
  H.start t ();
  H.cycles t 16;
  t0 := t.cycle;
  (* the last, partial byte comes with END, 8 bit times after the ACK slot *)
  let got = ref [] in
  while t.cycle - !t0 < at (slot + 14) do
    H.cycles t n;
    got := !got @ H.drain_rx t
  done;
  let rx = Test_can.unpack !got ~nbits in
  let data = List.equal Int.equal rx (C.header_and_data f) in
  data && !ack
;;

(** USB low speed: one DATA packet into the chip; the lane is set to 32 cycles per bit. *)
let usb ~num ~den ~pid data =
  let spec = Protocols.usb_ls_rx ~dm:U.dm ~dp:U.dp () in
  let t = H.create () in
  H.load t spec;
  Layout.Lane_cfg.iter2 t.i.host.lane0 U.rx_cfg ~f:H.set;
  let crc = U.crc16_usb (U.lsb_bits data) in
  let crc_bytes = [ crc land 0xFF; crc lsr 8 ] in
  (* SYNC, PID, data, CRC; stuffed; NRZI on D- from J (1); then SE0 twice *)
  let _, _, cells =
    List.fold
      (U.lsb_bits ([ 0x80; pid ] @ data @ crc_bytes))
      ~init:(0, 1, [])
      ~f:(fun (ones, level, acc) b ->
        if b = 0
        then 0, 1 - level, (1 - level) :: acc
        else if ones = 5
        then 0, 1 - level, (1 - level) :: level :: acc
        else ones + 1, level, level :: acc)
  in
  let dm = Array.of_list_rev cells in
  let last = Array.length dm in
  let at = cell_start ~num ~den in
  let t0 = ref Int.max_value in
  let cell = ref 0 in
  let seen = ref [] in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       let l = (List.nth_exn spec.locs (H.get t.o.status.cur_loc)).name in
       (match !seen with
        | x :: _ when String.equal x l -> ()
        | _ -> seen := l :: !seen);
       let k = t.H.cycle - !t0 in
       while k >= at (!cell + 1) do Int.incr cell done;
       let m, p =
         if k < 0 || !cell >= last + 2 then 1, 0
         else if !cell >= last then 0, 0
         else dm.(!cell), 1 - dm.(!cell)
       in
       0xFF land lnot ((1 lsl U.dm) lor (1 lsl U.dp)) lor (m lsl U.dm) lor (p lsl U.dp));
  H.start t ~role:Layout.Role.check ();
  H.cycles t 16;
  t0 := t.cycle;
  let got = ref [] in
  while t.cycle - !t0 < at (last + 4) do
    H.cycles t 64;
    got := !got @ H.drain_rx t
  done;
  let bad = List.exists !seen ~f:(fun l -> String.is_suffix l ~suffix:"error") in
  List.equal Int.equal !got ((pid :: data) @ crc_bytes)
  && (not bad)
  && List.mem !seen "eop" ~equal:String.equal
;;

(** Every rate in the predicted window must pass, 0.1 cycle outside it must fail. *)
let sweep ?(pct = 1) name ~n ~r run =
  let den = 10 * r in
  let h = n / 2 in
  let lo = 10 * (h + ((r - 1) * n) + 1)
  and hi = 10 * (h + (r * n)) in
  let off num = ((Float.of_int (n * den) /. Float.of_int num) -. 1.0) *. 100.0 in
  (* [pct] % of the cell, in units of 1 / den cycle *)
  let step = max 1 (pct * n * den / 100) in
  let inside = List.range lo hi ~stride:step @ [ hi ] in
  let failed = List.filter inside ~f:(fun num -> not (run ~num ~den)) in
  let edge num = if run ~num ~den then "PASSES" else "fails" in
  printf
    "%s: predicted %+.2f %% to %+.2f %% of the nominal rate; %d of %d rates in it pass%s; 0.1 cycle beyond: fast %s, slow %s\n"
    name
    (off hi)
    (off lo)
    (List.length inside - List.length failed)
    (List.length inside)
    (match failed with
     | [] -> ""
     | l -> " (FAILS at " ^ String.concat ~sep:" " (List.map l ~f:(fun x -> Printf.sprintf "%+.2f %%" (off x))) ^ ")")
    (edge (lo - r))
    (edge (hi + r))
;;

let%expect_test "CAN receive: rate sweep against the predicted limit" =
  let runs = { C.id = 0x000; data = [ 0x00; 0xFF; 0x00; 0xFF; 0x00; 0x00; 0xFF; 0xFF ] }
  and mixed = { C.id = 0x7C1; data = [ 0x00; 0x1F; 0x83; 0xE0; 0xF8; 0x3E; 0x0F; 0xC1 ] } in
  let go ~n ~pct what f = sweep ~pct (Printf.sprintf "CAN, %d cycles/bit, %s" n what) ~n ~r:5 (can ~n f) in
  go ~n:16 ~pct:1 "runs of 5" runs;
  go ~n:16 ~pct:1 "mixed" mixed;
  (* slower bit rates cost more cycles per frame: 2 % and 5 % steps (the 1 % steps passed
     here too, 2026-12-18) *)
  go ~n:20 ~pct:2 "runs of 5" runs;
  go ~n:48 ~pct:5 "runs of 5" runs;
  [%expect {|
    CAN, 16 cycles/bit, runs of 5: predicted -9.09 % to +9.59 % of the nominal rate; 20 of 20 rates in it pass; 0.1 cycle beyond: fast fails, slow fails
    CAN, 16 cycles/bit, mixed: predicted -9.09 % to +9.59 % of the nominal rate; 20 of 20 rates in it pass; 0.1 cycle beyond: fast fails, slow fails
    CAN, 20 cycles/bit, runs of 5: predicted -9.09 % to +9.89 % of the nominal rate; 11 of 11 rates in it pass; 0.1 cycle beyond: fast fails, slow fails
    CAN, 48 cycles/bit, runs of 5: predicted -9.09 % to +10.60 % of the nominal rate; 5 of 5 rates in it pass; 0.1 cycle beyond: fast fails, slow fails
    |}]
;;

let%expect_test "USB low-speed receive: rate sweep against the predicted limit" =
  sweep "USB, runs of 7" ~n:32 ~r:7 (usb ~pid:U.data0 [ 0xFF; 0xFF; 0xFF; 0xFF; 0xFF; 0xFF; 0xFF; 0xFF ]);
  sweep "USB, mixed" ~n:32 ~r:7 (usb ~pid:U.data1 [ 0x7E; 0xFC; 0xF9; 0xF3; 0xE7; 0xCF; 0x9F; 0x3F ]);
  [%expect {|
    USB, runs of 7: predicted -6.67 % to +7.18 % of the nominal rate; 16 of 16 rates in it pass; 0.1 cycle beyond: fast fails, slow fails
    USB, mixed: predicted -6.67 % to +7.18 % of the nominal rate; 16 of 16 rates in it pass; 0.1 cycle beyond: fast fails, slow fails
    |}]
;;
