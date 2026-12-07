(* RMII at 10 Mb/s (WO-4.2 batch 2, 2026-12-07).
   The oracle is written from the RMII specification and IEEE 802.3 as remembered, not from the
   specs: a 50 MHz REF_CLK; TX_EN with TXD[1:0] and CRS_DV with RXD[1:0] carry dibits, TXD0 /
   RXD0 the lower bit; each byte goes as four dibits, least significant first; at 10 Mb/s each
   dibit is held for 10 REF_CLK cycles (200 ns) and sampled once in them; a frame is 7 bytes
   0x55 of preamble, the SFD 0xD5, the data and the FCS (CRC-32, reflected 0x04C11DB7 from all
   ones, inverted, low byte first) [Memory: RMII Consortium specification 1.2; IEEE 802.3
   clauses 3 and 4; not re-read]. Time: cycles at 40 MHz, a dibit is 8 cycles.
   Measured (2026-12-07): the transmitter's frames, sampled by a PHY model every 8 cycles at
   each of the 8 phases, decode with good FCS at all of them (32 preamble dibits and the SFD;
   at phase 0, 33: TX_EN rises one cycle before the first dibit, where TXD shows 1, 0). The
   monitor reads frames at three phases of the dibit grid with good FCS (the host checks it),
   raises the IRQ per frame, does not drive the pins, ignores a corrupted preamble dibit
   (0, 1), lets a frame cut short through to the host (its FCS is bad) and logs a frame with no
   SFD as a TIMEOUT in "pre".
   Found on the way: TX_EN first rose with lane 1, a cycle before its first dibit, while TXD
   showed 1, 1 (the SFD's dibit): lane 1 now leads with a 0 dibit and TX_EN rises with lane 0;
   a [at 3] after a location entry never fires (the first data dibit is taken in "half").
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: transmitter: lanes 9 cycles apart; TX_EN with lane 1; TX_EN not cleared; no
   interframe gap. Lanes: MSB first; 9 cycles per bit. Monitor: RXD1 sampled first; period 9;
   the first dibit sampled in the SFD's; the SFD on RXD1 alone (survived at first: no test
   had a preamble dibit 0, 1; one does now); no SFD timeout; no IRQ. *)

open! Base
open! Stdio
open Spex
module H = Harness

let txen, txd0, txd1 = 0, 1, 2
let crs, rxd0, rxd1 = 4, 5, 6
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let b v p = (v lsr p) land 1

let crc32 data =
  let c = List.fold data ~init:0xFFFF_FFFF ~f:(fun c x ->
    let c = ref (c lxor x) in
    for _ = 1 to 8 do c := if !c land 1 = 1 then (!c lsr 1) lxor 0xEDB8_8320 else !c lsr 1 done;
    !c) in
  c lxor 0xFFFF_FFFF
;;

let frame payload =
  let f = crc32 payload in
  List.init 7 ~f:(fun _ -> 0x55) @ [ 0xD5 ] @ payload @ List.init 4 ~f:(fun i -> (f lsr (8 * i)) land 0xFF)
;;

let dibits bytes = List.concat_map bytes ~f:(fun x -> List.init 4 ~f:(fun k -> b x (2 * k), b x ((2 * k) + 1)))

(* the receiver's decode, as a MAC does it: preamble dibits (1, 0), the SFD ends at the first
   (1, 1); then bytes LSB first; the FCS checked *)
let decode ds =
  match List.findi ds ~f:(fun _ d -> Poly.(d = (1, 1))) with
  | None -> "no SFD"
  | Some (i, _) ->
    let pre = List.take ds i in
    if not (List.for_all pre ~f:(fun d -> Poly.(d = (1, 0)))) then "bad preamble"
    else (
      let bits = List.concat_map (List.drop ds (i + 1)) ~f:(fun (a, c) -> [ a; c ]) in
      let bytes = List.chunks_of bits ~length:8 |> List.filter ~f:(fun l -> List.length l = 8) |> List.map ~f:(List.foldi ~init:0 ~f:(fun i a x -> a lor (x lsl i))) in
      let data, fcs = List.split_n bytes (Int.max 0 (List.length bytes - 4)) in
      let f = crc32 data in
      Printf.sprintf "%d preamble dibits + SFD, frame [%s] FCS %s" (i + 1) (hex data) (if List.equal Int.equal fcs (List.init 4 ~f:(fun i -> (f lsr (8 * i)) land 0xFF)) then "good" else "BAD"))
;;

(* ---- Drive ---- *)

let pack bits = List.chunks_of bits ~length:8 |> List.map ~f:(List.foldi ~init:0 ~f:(fun i a x -> a lor (x lsl i)))

let%expect_test "RMII 10 Mb/s transmitter (Drive): frames sampled by a PHY at every phase of the dibit" =
  let run payloads =
    let t = H.create () in
    H.load t (Protocols.rmii10_tx ~txen ~txd0 ~txd1 ~ipg:384);
    H.set t.i.host.pin_src ((Layout.Pin_src.lane0 lsl (3 * txd0)) lor (Layout.Pin_src.lane1 lsl (3 * txd1)));
    let levels = ref [] in
    t.device <- (fun ~out ~oe -> let lv = H.pullups ~out ~oe in levels := lv :: !levels; lv);
    H.start t ();
    List.iter payloads ~f:(fun p ->
      let ds = dibits (frame p) in
      let d = List.length ds in
      Layout.Lane_cfg.iter2 t.H.i.host.lane0 (Protocols.rmii_lane_cfg ~pin:txd0 ~frame_bits:d) ~f:H.set;
      Layout.Lane_cfg.iter2 t.H.i.host.lane1 (Protocols.rmii_lane_cfg ~pin:txd1 ~frame_bits:(d + 1)) ~f:H.set;
      let odd = pack (0 :: List.map ds ~f:snd) and even = pack (List.map ds ~f:fst) in
      (* a byte of each in turn, lane 1 first; lane 1 may have one more *)
      let rec inter o e = match o, e with x :: o', y :: e' -> x :: y :: inter o' e' | o, [] -> o | [], e -> e in
      H.push_tx t (inter odd even);
      H.cycles t ((8 * d) + 500));
    let lv = Array.of_list (List.rev !levels) in
    (* TX_EN runs; within each, the PHY samples every 8 cycles at phase p *)
    let runs = ref [] and s = ref (-1) in
    (* TX_EN runs from a rise after a low (before the start the pins read their pull-ups) *)
    Array.iteri lv ~f:(fun i v -> if i = 0 then () else if b v txen = 1 && b lv.(i - 1) txen = 0 && !s < 0 then s := i else if b v txen = 0 && !s >= 0 then (runs := (!s, i) :: !runs; s := -1));
    List.iter (List.rev !runs) ~f:(fun (s, e) ->
      (* every sample point at which TX_EN is high *)
      let at p = List.init ((e - s - p + 7) / 8) ~f:(fun k -> let v = lv.(s + (8 * k) + p) in b v txd0, b v txd1) in
      let results = List.init 8 ~f:(fun p -> decode (at p)) in
      printf "TX_EN %d cycles:\n" (e - s);
      List.iter (List.dedup_and_sort results ~compare:String.compare) ~f:(fun r ->
        printf "  phases [%s]: %s\n" (String.concat ~sep:" " (List.filter_mapi results ~f:(fun p x -> if String.equal x r then Some (Int.to_string p) else None))) r))
  in
  run [ [ 0xFF; 0xFF; 0xFF; 0xFF; 0xFF; 0xFF; 0x02; 0x00; 0x5E; 0x10; 0x20; 0x30; 0x08; 0x06 ]; [ 0x00; 0xA5; 0x5A; 0x3C ] ];
  [%expect {|
    TX_EN 834 cycles:
      phases [1 2 3 4 5 6 7]: 32 preamble dibits + SFD, frame [ff ff ff ff ff ff 02 00 5e 10 20 30 08 06] FCS good
      phases [0]: 33 preamble dibits + SFD, frame [ff ff ff ff ff ff 02 00 5e 10 20 30 08 06] FCS good
    TX_EN 514 cycles:
      phases [1 2 3 4 5 6 7]: 32 preamble dibits + SFD, frame [00 a5 5a 3c] FCS good
      phases [0]: 33 preamble dibits + SFD, frame [00 a5 5a 3c] FCS good
    |}]
;;

(* ---- Check ---- *)

let rx_wave ?(phase = 0) ?(cut = -1) ?(junk = false) ?(bad_pre = false) payloads =
  let out = ref [] in
  let emit v k = for _ = 1 to k do out := v :: !out done in
  emit 0 (100 + phase);
  List.iter payloads ~f:(fun p ->
    let ds = dibits (if junk then List.init 7 ~f:(fun _ -> 0x55) @ [ 0x55; 0x55; 0x55 ] @ p else frame p) in
    let ds = if cut >= 0 then List.take ds cut else ds in
    (* a corrupted preamble dibit: RXD1 high, RXD0 low (not an SFD) *)
    let ds = if bad_pre then List.mapi ds ~f:(fun i d -> if i = 10 then (0, 1) else d) else ds in
    (* CRS_DV with RXD 00 for a while (the PHY locking), then the dibits *)
    emit (1 lsl crs) 40;
    List.iter ds ~f:(fun (a, c) -> emit ((1 lsl crs) lor (a lsl rxd0) lor (c lsl rxd1)) 8);
    emit 0 400);
  List.rev !out
;;

let%expect_test "RMII 10 Mb/s receive monitor (Check): frames at three phases, then faults" =
  let run wave =
    let t = H.create () in
    let spec = Protocols.rmii10_monitor ~crs_dv:crs ~rxd0 ~rxd1 ~sfd:320 in
    H.load t spec;
    H.set t.i.host.recover_loc 0;
    H.set t.i.host.rx_wm 31;
    let w = ref wave in
    t.device <- (fun ~out:_ ~oe:_ -> match !w with d :: rest -> w := rest; d | [] -> 0);
    H.start t ~role:Layout.Role.check ();
    let got = ref [] and log = ref [] in
    let t0 = t.cycle in
    while t.cycle - t0 < List.length wave + 50 do
      if not (H.getb t.o.status.irq) then H.cycle t
      else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
      else (got := !got @ [ H.drain_rx t ]; H.pulse t t.i.host.irq_ack 1)
    done;
    List.iter !got ~f:(fun f ->
      let data, fcs = List.split_n f (Int.max 0 (List.length f - 4)) in
      let c = crc32 data in
      printf "frame [%s] FCS %s\n" (hex data) (if List.equal Int.equal fcs (List.init 4 ~f:(fun i -> (c lsr (8 * i)) land 0xFF)) then "good" else "BAD"));
    List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
    printf "  monitor drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
  in
  List.iter [ 0; 3; 6 ] ~f:(fun phase -> run (rx_wave ~phase [ [ 0x01; 0x02; 0x03; 0xF0 ]; [ 0xAA; 0x55 ] ]));
  (* a frame cut 2 dibits early (the FCS's last bits missing); no SFD *)
  run (rx_wave ~cut:62 [ [ 0x01; 0x02; 0x03; 0xF0; 0x11; 0x22; 0x33 ] ] @ rx_wave [ [ 0x7E ] ]);
  run (rx_wave ~junk:true [ [ 0x01; 0x02 ] ] @ rx_wave [ [ 0x7E ] ]);
  (* a preamble dibit 0, 1 is not taken for the SFD *)
  run (rx_wave ~bad_pre:true [ [ 0x01; 0x02; 0x03 ] ]);
  [%expect {|
    frame [01 02 03 f0] FCS good
    frame [aa 55] FCS good
      monitor drove the pins: false
    frame [01 02 03 f0] FCS good
    frame [aa 55] FCS good
      monitor drove the pins: false
    frame [01 02 03 f0] FCS good
    frame [aa 55] FCS good
      monitor drove the pins: false
    frame [01 02 03] FCS BAD
    frame [7e] FCS good
      monitor drove the pins: false
    frame [7e] FCS good
      TIMEOUT in pre
      monitor drove the pins: false
    frame [01 02 03] FCS good
      monitor drove the pins: false
    |}]
;;

let%expect_test "RMII spec sizes" =
  List.iter [ Protocols.rmii10_tx ~txen ~txd0 ~txd1 ~ipg:384; Protocols.rmii10_monitor ~crs_dv:crs ~rxd0 ~rxd1 ~sfd:320 ] ~f:(fun (s : Spec.t) ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    rmii10_tx: 5 locations, warnings []
    rmii10_monitor: 5 locations, warnings []
    |}]
;;

