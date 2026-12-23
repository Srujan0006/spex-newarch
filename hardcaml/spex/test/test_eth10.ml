(* 10BASE-T transmit (WO-3.2, transmit only on silicon):
   Protocols.eth10_tx on lane 0 in packet mode, RTL and model in lockstep (harness), the
   line decoded by Eth_8023, an 802.3 receiver written from the standard, not from the
   lane. Clock 40 MHz: a cycle is 25 ns, a bit 4 cycles.
   Measured (2026-12-03): every frame decodes with 62 bits before the SFD's final 11 (the
   full preamble and SFD), FCS ok, no positive level before the first cell, TP_IDL 300 ns
   (last bit 0) or 350 ns (last bit 1); link pulses every 15.974 ms at 40 MHz.
   Link pulse width (2026-12-05): nlp's entry action turns the pulse on and a timed
   self-loop edge (no fetch) turns it off, so the width is set per cycle by [lpw]: lpw 5,
   6, 7 measured 75, 100, 125 ns; lpw 6 gives the nominal 100 ns. (Before, idle's edge
   turned it on and nlp's entry turned it off: one location change, 125 ns.) Receivers
   must accept 0.6 BT to 2.0 BT [Source: UNH-IOL 10BASE-T Embedded MAU Test Suite v5.3,
   test 14.2.4, citing IEEE 802.3-2008 14.3.1.3.2 and Figure 14-12].
   Planted bugs (by hand in src/protocols.ml, one at a time, 2026-12-03), each killed: the
   CRC not armed (no FCS: FCS BAD); TP_IDL held 4 cycles (SHORT); the FCS init's target 0
   instead of all ones (FCS BAD); the doorbell not popped (frames repeat: tail BAD); the
   link pulse period halved; the enable one cycle early (25 ns positive before the
   preamble); 2026-12-05: lpw 5 (75 ns pulses) and lpw 7 (125 ns). The receiver itself: the CRC-32 check value and RFC 1071's checksum example,
   and the two bad-FCS frames below. *)

open! Base
open! Stdio
open Spex
open! Layout
module H = Harness
module E = Eth_8023
module P = Test_packet
module M = Model

let tdp, tdn = 0, 1
let ns c = 25 * c
let spec_locs = 5
let region = 64 * spec_locs

let lane_cfg ?(init = Protocols.eth10_crc_init) ?(crc_width = 32) ~bytes () : int Lane_cfg.t =
  { dir = 0
  ; div_int = 4
  ; div_frac = 0
  ; clk_pin_en = 0
  ; clk_pin = 0
  ; clk_edge = 0
  ; code = Code.manchester
  ; stuff = 0
  ; stuff_len = 0
  ; poly = Protocols.eth10_poly
  ; init
  ; crc_width
  ; crc_inv = 1
  ; sync = 0
  ; sync_mask = 0
  ; data_pin = 0
  ; lsb_first = 1
  ; readback = 0
  ; frame_bits = 8 * bytes
  ; skip = 0
  ; len_en = 0
  ; len_pos = 0
  ; len_max = 0
  ; crc_resid = 0
  ; ck_en = 0; cpol = 0; cpha = 0; samp_lane = 0; samp_dly = 0; align = 0
  }
;;

type chip =
  { d : H.t
  ; samples : (int * int) Queue.t
  }

let chip ?nlp ?lpw ?idl () =
  let d = P.create () in
  P.load d ~spec_locs (Protocols.eth10_tx ?nlp ?lpw ?idl ~tdp ~tdn ());
  H.set d.i.host.pin_src (Pin_src.lane0_and_engine lor (Pin_src.not_lane0_and_engine lsl 3));
  P.set_pkt d 0 ~start:region ~len:(4096 - region);
  let samples = Queue.create () in
  let on = ref false in
  d.device
  <- (fun ~out ~oe ->
       if !on then Queue.enqueue samples (H.pin_level ~out ~oe tdp, H.pin_level ~out ~oe tdn);
       H.pullups ~out ~oe);
  P.start d;
  on := true;
  { d; samples }
;;

(** Write [bytes] (preamble to data) into the region and ring the doorbell. *)
let send ?init ?crc_width c bytes =
  List.iteri bytes ~f:(fun j b -> ignore (P.host c.d ~we:true ~addr:(region + j) ~data:b : int));
  Test_can.set_lane c.d 0 (lane_cfg ?init ?crc_width ~bytes:(List.length bytes) ());
  H.push_tx c.d [ 0x00 ];
  H.cycles c.d ((32 * List.length bytes) + 400)
;;

let report ~sent c =
  let samples = Queue.to_list c.samples in
  Queue.clear c.samples;
  List.iter (E.decode samples) ~f:(function
    | E.Pulse { at; width; level } -> printf "  pulse %+d at cycle %d, %d ns\n" level at (ns width)
    | E.Frame f ->
      let n = List.length f.bytes in
      let fr = List.take f.bytes (max 0 (n - 4)) in
      printf
        "  frame: %d bits before the SFD's 11, %d bytes + %d bits, FCS %s, matches sent %b, \
         positive %d ns before, TP_IDL %d ns (>= 250: %s), tail %s\n    %s\n"
        f.preamble_bits n f.extra_bits (if f.fcs_ok then "ok" else "BAD")
        (List.equal Int.equal fr sent) (ns f.pre) (ns f.idl)
        (if ns f.idl >= 250 then "ok" else "SHORT")
        (if f.tail_ok then "positive then idle" else "BAD")
        (E.describe fr))
;;

let mac_a = [ 0x02; 0x00; 0x00; 0x00; 0x00; 0x0A ]
let mac_b = [ 0x02; 0x00; 0x00; 0x00; 0x00; 0x0B ]
let ip_a = [ 192; 168; 1; 10 ]
let ip_b = [ 192; 168; 1; 11 ]

let%expect_test "oracle: CRC-32 check value, internet checksum" =
  (* CRC-32 of "123456789" is 0xCBF43926 [Source: the CRC catalogue, CRC-32/ISO-HDLC] *)
  printf "crc32 %08x\n" (E.crc32 (List.map (String.to_list "123456789") ~f:Char.to_int));
  (* RFC 1071 section 3's example: the sum 0xddf2 of 00 01 f2 03 f4 f5 f6 f7, so the
     checksum is its complement 0x220d *)
  printf "checksum %04x\n" (E.inet_checksum [ 0x00; 0x01; 0xf2; 0x03; 0xf4; 0xf5; 0xf6; 0xf7 ]);
  [%expect {|
    crc32 cbf43926
    checksum 220d
    |}]
;;

let%expect_test "10BASE-T TX: ARP and ping, decoded by an 802.3 receiver" =
  let c = chip () in
  let frames =
    [ "ARP request", E.arp_request ~sha:mac_a ~spa:ip_a ~tpa:ip_b
    ; "ARP reply", E.arp_reply ~sha:mac_a ~spa:ip_a ~tha:mac_b ~tpa:ip_b
    ; ( "ICMP echo request"
      , E.ping ~reply:false ~src_mac:mac_a ~dst_mac:mac_b ~src_ip:ip_a ~dst_ip:ip_b ~id:0x1234 ~seq:1
          (List.init 32 ~f:(fun i -> 0x61 + (i % 23))) )
    ; ( "ICMP echo reply"
      , E.ping ~reply:true ~src_mac:mac_a ~dst_mac:mac_b ~src_ip:ip_a ~dst_ip:ip_b ~id:0x1234 ~seq:1
          (List.init 32 ~f:(fun i -> 0x61 + (i % 23))) )
    ]
  in
  List.iter frames ~f:(fun (label, f) ->
    printf "%s (%d bytes):\n" label (List.length f + 4);
    send c (E.preamble @ f);
    report ~sent:f c);
  [%expect {|
    ARP request (64 bytes):
      frame: 62 bits before the SFD's 11, 64 bytes + 0 bits, FCS ok, matches sent true, positive 0 ns before, TP_IDL 300 ns (>= 250: ok), tail positive then idle
        02:00:00:00:00:0a > ff:ff:ff:ff:ff:ff ARP request 192.168.1.10 (02:00:00:00:00:0a) asks/tells 192.168.1.11 (00:00:00:00:00:00)
    ARP reply (64 bytes):
      frame: 62 bits before the SFD's 11, 64 bytes + 0 bits, FCS ok, matches sent true, positive 0 ns before, TP_IDL 300 ns (>= 250: ok), tail positive then idle
        02:00:00:00:00:0a > 02:00:00:00:00:0b ARP reply 192.168.1.10 (02:00:00:00:00:0a) asks/tells 192.168.1.11 (02:00:00:00:00:0b)
    ICMP echo request (78 bytes):
      frame: 62 bits before the SFD's 11, 78 bytes + 0 bits, FCS ok, matches sent true, positive 0 ns before, TP_IDL 350 ns (>= 250: ok), tail positive then idle
        02:00:00:00:00:0a > 02:00:00:00:00:0b IPv4 192.168.1.10 > 192.168.1.11 (hdr cks ok) ICMP echo request id 4660 seq 1, 32 data bytes (cks ok)
    ICMP echo reply (78 bytes):
      frame: 62 bits before the SFD's 11, 78 bytes + 0 bits, FCS ok, matches sent true, positive 0 ns before, TP_IDL 350 ns (>= 250: ok), tail positive then idle
        02:00:00:00:00:0a > 02:00:00:00:00:0b IPv4 192.168.1.10 > 192.168.1.11 (hdr cks ok) ICMP echo reply id 4660 seq 1, 32 data bytes (cks ok)
    |}]
;;

let%expect_test "10BASE-T TX: a 1518-byte frame from the packet region" =
  let c = chip () in
  (* ICMP echo with 1472 data bytes: IPv4 20 + ICMP 8 + 1472 = 1500, the largest data field *)
  let f =
    E.ping ~reply:false ~src_mac:mac_a ~dst_mac:mac_b ~src_ip:ip_a ~dst_ip:ip_b ~id:7 ~seq:9
      (List.init 1472 ~f:(fun i -> (i * 37) land 0xFF))
  in
  printf "%d bytes with the FCS:\n" (List.length f + 4);
  send c (E.preamble @ f);
  report ~sent:f c;
  [%expect {|
    1518 bytes with the FCS:
      frame: 62 bits before the SFD's 11, 1518 bytes + 0 bits, FCS ok, matches sent true, positive 0 ns before, TP_IDL 300 ns (>= 250: ok), tail positive then idle
        02:00:00:00:00:0a > 02:00:00:00:00:0b IPv4 192.168.1.10 > 192.168.1.11 (hdr cks ok) ICMP echo request id 7 seq 9, 1472 data bytes (cks ok)
    |}]
;;

(* Negative controls for the receiver and the lane's FCS: (1) the lane's CRC off and the host
   appending the FCS with one bit flipped; (2) the lane's init computed forward through the
   preamble instead of backward (the USB mutant's twin). Both must read FCS BAD. *)
let%expect_test "10BASE-T TX: bad FCS frames are caught" =
  let c = chip () in
  let f = E.arp_request ~sha:mac_a ~spa:ip_a ~tpa:ip_b in
  let bad = List.mapi (E.fcs f) ~f:(fun i b -> if i = 0 then b lxor 1 else b) in
  printf "host FCS with one bit flipped:\n";
  send ~crc_width:0 c (E.preamble @ f @ bad);
  report ~sent:f c;
  printf "lane init run forward through the preamble:\n";
  let forward = Protocols.lane_crc_after ~poly:Protocols.eth10_poly ~init:0xFFFF_FFFF E.preamble in
  send ~init:forward c (E.preamble @ f);
  report ~sent:f c;
  [%expect {|
    host FCS with one bit flipped:
      frame: 62 bits before the SFD's 11, 64 bytes + 0 bits, FCS BAD, matches sent true, positive 0 ns before, TP_IDL 300 ns (>= 250: ok), tail positive then idle
        02:00:00:00:00:0a > ff:ff:ff:ff:ff:ff ARP request 192.168.1.10 (02:00:00:00:00:0a) asks/tells 192.168.1.11 (00:00:00:00:00:00)
    lane init run forward through the preamble:
      frame: 62 bits before the SFD's 11, 64 bytes + 0 bits, FCS BAD, matches sent true, positive 0 ns before, TP_IDL 350 ns (>= 250: ok), tail positive then idle
        02:00:00:00:00:0a > ff:ff:ff:ff:ff:ff ARP request 192.168.1.10 (02:00:00:00:00:0a) asks/tells 192.168.1.11 (00:00:00:00:00:00)
    |}]
;;

let pulses c =
  let ps =
    List.filter_map (E.decode (Queue.to_list c.samples)) ~f:(function
      | E.Pulse { at; width; level } -> Some (at, width, level)
      | E.Frame _ -> None)
  in
  Queue.clear c.samples;
  ps
;;

let print_pulses ps =
  List.iteri ps ~f:(fun k (at, width, level) ->
    let gap =
      if k = 0
      then ""
      else (
        let at0, _, _ = List.nth_exn ps (k - 1) in
        Printf.sprintf ", %.3f ms after the previous" (Float.of_int (ns (at - at0)) /. 1e6))
    in
    printf "  pulse %+d, %d ns%s\n" level (ns width) gap)
;;

let%expect_test "10BASE-T TX: link test pulses (period scaled to 8 x 512 cycles)" =
  let c = chip ~nlp:8 () in
  H.cycles c.d (4 * 8 * 512);
  print_pulses (pulses c);
  [%expect {|
    pulse +1, 100 ns
    pulse +1, 100 ns, 0.077 ms after the previous
    pulse +1, 100 ns, 0.077 ms after the previous
    pulse +1, 100 ns, 0.077 ms after the previous
    pulse +1, 100 ns, 0.077 ms after the previous
    |}]
;;

let%expect_test "10BASE-T TX: link test pulse period at 40 MHz (16 +- 8 ms)" =
  let c = chip () in
  H.cycles c.d 1_300_000;
  print_pulses (pulses c);
  [%expect {|
    pulse +1, 100 ns
    pulse +1, 100 ns, 15.974 ms after the previous
    |}]
;;

(* ---- receive (WO-3.3): Protocols.eth10_rx on lane 0, RD on pin [rd] ----
   The line comes from Eth_8023's transmitter model: Manchester half bits placed in
   continuous time (tenths of a cycle, 2.5 ns at 40 MHz) from a random phase, each edge
   moved by a random offset in [-j, +j], the transmit clock [ppm] off; TP_IDL and idle
   read 1. The chip samples RD once per cycle and at the falling edge half a cycle before
   (harness [half]). RTL and model run in lockstep. The test acts as the host: at the eof
   location it reads pkt_cnt bytes from the region, deframes them (Eth_8023.deframe:
   find the SFD, check the FCS), and pushes the acknowledgement.
   Measured (2026-12-04): every frame comes back exactly at +-10 ns of jitter, also a
   1518-byte frame with the transmit clock +-500 ppm off and a frame with 3 preamble
   octets; a flipped FCS bit reads FCS BAD.
   Planted bugs (by hand in src/protocols.ml, one at a time, 2026-12-04), each killed: END
   after 3 quiet cycles (frames cut); the frame-in-progress counter not loaded (END on an
   idle line, frames lost); eof not waiting for the acknowledgement (LEFT eof); the quiet
   clock not reset on a change; the lane not re-armed after a frame. The tracker's own
   planted bugs are in mutation/mutate.py (test_lane.ml). *)
let rd = 2

let rx_cfg : int Lane_cfg.t =
  { (lane_cfg ~bytes:0 ()) with
    dir = 1
  ; poly = 0
  ; init = 0
  ; crc_width = 0
  ; crc_inv = 0
  ; data_pin = rd
  ; frame_bits = 0xFFFF
  }
;;

let rx_chip () =
  let d = P.create () in
  P.load d ~spec_locs (Protocols.eth10_rx ~rd ());
  P.set_pkt d 0 ~start:region ~len:(4096 - region);
  Test_can.set_lane d 0 rx_cfg;
  P.start d;
  d
;;

let eof_loc = 2

(** Send [wire] (preamble to FCS) on RD and return what the host deframes. *)
let receive ?(j = 0) ?(ppm = 0) ~seed d wire =
  let rs = Random.State.make [| seed |] in
  let halves = Array.of_list (Eth_8023.manchester_halves wire) in
  (* edges (tenths, level) of the line: idle 1, then the halves (2 cycles each), then 1 *)
  let t0 = 10 * (d.H.cycle + 20) + Random.State.int rs 10 in
  let edges = ref [] in
  let level = ref 1 in
  let place k v =
    if v <> !level
    then (
      let t = 20 * k in
      let jit = Random.State.int rs ((2 * j) + 1) - j in
      edges := (t0 + t + (t * ppm / 1_000_000) + jit, v) :: !edges;
      level := v)
  in
  Array.iteri halves ~f:(fun k v -> place k v);
  place (Array.length halves) 1;
  let edges = List.rev !edges in
  let line_at t = List.fold edges ~init:1 ~f:(fun l (et, v) -> if et <= t then v else l) in
  let pin_of v = 0xFF land lnot (1 lsl rd) lor (v lsl rd) in
  d.device
  <- (fun ~out:_ ~oe:_ ->
       let k = d.cycle in
       d.half <- Some (pin_of (line_at ((10 * k) + 4)));
       pin_of (line_at ((10 * k) + 9)));
  ignore (P.until ~limit:(40 * (Array.length halves + 100)) d "eof" (fun () -> d.model.cur_loc = eof_loc) : int);
  let n = M.pkt_cnt d.model 0 in
  let stored =
    List.init n ~f:(fun a ->
      ignore (P.host d ~we:false ~addr:(region + a) ~data:0 : int);
      M.pkt_rdata d.model)
  in
  (* the spec holds the frame until the host acknowledges it *)
  if d.model.cur_loc <> eof_loc then printf "  LEFT eof BEFORE THE ACKNOWLEDGEMENT\n";
  H.cycles d 50;
  if d.model.cur_loc <> eof_loc then printf "  LEFT eof BEFORE THE ACKNOWLEDGEMENT\n";
  H.push_tx d [ 0x00 ];
  ignore (P.until d "arm" (fun () -> d.model.cur_loc <> eof_loc) : int);
  n, E.deframe stored
;;

let print_rx ~sent (n, (f : E.deframed)) =
  let len = List.length f.octets in
  let fr = List.take f.octets (max 0 (len - 4)) in
  printf "  stored %d bytes; %d bits before the SFD's 11, %d octets + %d bits, FCS %s, matches sent %b\n    %s\n"
    n f.lead_bits len f.tail_bits (if f.ok then "ok" else "BAD")
    (List.equal Int.equal fr sent) (E.describe fr)
;;

let%expect_test "10BASE-T RX: ARP, ping and a 1518-byte frame, decoded by the host" =
  let d = rx_chip () in
  let frames =
    [ "ARP request", E.arp_request ~sha:mac_b ~spa:ip_b ~tpa:ip_a
    ; "ARP reply", E.arp_reply ~sha:mac_b ~spa:ip_b ~tha:mac_a ~tpa:ip_a
    ; ( "ICMP echo request"
      , E.ping ~reply:false ~src_mac:mac_b ~dst_mac:mac_a ~src_ip:ip_b ~dst_ip:ip_a ~id:0x4321 ~seq:2
          (List.init 32 ~f:(fun i -> 0x61 + (i % 23))) )
    ; ( "ICMP echo reply"
      , E.ping ~reply:true ~src_mac:mac_b ~dst_mac:mac_a ~src_ip:ip_b ~dst_ip:ip_a ~id:0x4321 ~seq:2
          (List.init 32 ~f:(fun i -> 0x61 + (i % 23))) )
    ; ( "1518 bytes"
      , E.ping ~reply:false ~src_mac:mac_b ~dst_mac:mac_a ~src_ip:ip_b ~dst_ip:ip_a ~id:5 ~seq:6
          (List.init 1472 ~f:(fun i -> (i * 53) land 0xFF)) )
    ]
  in
  List.iteri frames ~f:(fun k (label, f) ->
    printf "%s (%d bytes), jitter +-10 ns:\n" label (List.length f + 4);
    print_rx ~sent:f (receive ~j:4 ~seed:k d (E.preamble @ f @ E.fcs f)));
  [%expect {|
    ARP request (64 bytes), jitter +-10 ns:
      stored 72 bytes; 62 bits before the SFD's 11, 64 octets + 0 bits, FCS ok, matches sent true
        02:00:00:00:00:0b > ff:ff:ff:ff:ff:ff ARP request 192.168.1.11 (02:00:00:00:00:0b) asks/tells 192.168.1.10 (00:00:00:00:00:00)
    ARP reply (64 bytes), jitter +-10 ns:
      stored 72 bytes; 62 bits before the SFD's 11, 64 octets + 0 bits, FCS ok, matches sent true
        02:00:00:00:00:0b > 02:00:00:00:00:0a ARP reply 192.168.1.11 (02:00:00:00:00:0b) asks/tells 192.168.1.10 (02:00:00:00:00:0a)
    ICMP echo request (78 bytes), jitter +-10 ns:
      stored 86 bytes; 62 bits before the SFD's 11, 78 octets + 0 bits, FCS ok, matches sent true
        02:00:00:00:00:0b > 02:00:00:00:00:0a IPv4 192.168.1.11 > 192.168.1.10 (hdr cks ok) ICMP echo request id 17185 seq 2, 32 data bytes (cks ok)
    ICMP echo reply (78 bytes), jitter +-10 ns:
      stored 86 bytes; 62 bits before the SFD's 11, 78 octets + 0 bits, FCS ok, matches sent true
        02:00:00:00:00:0b > 02:00:00:00:00:0a IPv4 192.168.1.11 > 192.168.1.10 (hdr cks ok) ICMP echo reply id 17185 seq 2, 32 data bytes (cks ok)
    1518 bytes (1518 bytes), jitter +-10 ns:
      stored 1526 bytes; 62 bits before the SFD's 11, 1518 octets + 0 bits, FCS ok, matches sent true
        02:00:00:00:00:0b > 02:00:00:00:00:0a IPv4 192.168.1.11 > 192.168.1.10 (hdr cks ok) ICMP echo request id 5 seq 6, 1472 data bytes (cks ok)
    |}]
;;

let%expect_test "10BASE-T RX: a bad FCS, a short preamble, clock offset" =
  let d = rx_chip () in
  let f = E.arp_request ~sha:mac_b ~spa:ip_b ~tpa:ip_a in
  let bad = List.mapi (E.fcs f) ~f:(fun i b -> if i = 3 then b lxor 0x80 else b) in
  printf "FCS with one bit flipped:\n";
  print_rx ~sent:f (receive ~j:4 ~seed:10 d (E.preamble @ f @ bad));
  (* a repeater may drop leading preamble bits: send only 3 preamble octets *)
  printf "3 preamble octets instead of 7:\n";
  print_rx ~sent:f (receive ~j:4 ~seed:11 d (List.drop E.preamble 4 @ f @ E.fcs f));
  List.iter [ 500; -500 ] ~f:(fun ppm ->
    let g =
      E.ping ~reply:false ~src_mac:mac_b ~dst_mac:mac_a ~src_ip:ip_b ~dst_ip:ip_a ~id:9 ~seq:9
        (List.init 1472 ~f:(fun i -> (i * 29) land 0xFF))
    in
    printf "1518 bytes, transmit clock %+d ppm, jitter +-10 ns:\n" ppm;
    print_rx ~sent:g (receive ~j:4 ~ppm ~seed:ppm d (E.preamble @ g @ E.fcs g)));
  [%expect {|
    FCS with one bit flipped:
      stored 72 bytes; 62 bits before the SFD's 11, 64 octets + 0 bits, FCS BAD, matches sent true
        02:00:00:00:00:0b > ff:ff:ff:ff:ff:ff ARP request 192.168.1.11 (02:00:00:00:00:0b) asks/tells 192.168.1.10 (00:00:00:00:00:00)
    3 preamble octets instead of 7:
      stored 68 bytes; 30 bits before the SFD's 11, 64 octets + 0 bits, FCS ok, matches sent true
        02:00:00:00:00:0b > ff:ff:ff:ff:ff:ff ARP request 192.168.1.11 (02:00:00:00:00:0b) asks/tells 192.168.1.10 (00:00:00:00:00:00)
    1518 bytes, transmit clock +500 ppm, jitter +-10 ns:
      stored 1526 bytes; 62 bits before the SFD's 11, 1518 octets + 0 bits, FCS ok, matches sent true
        02:00:00:00:00:0b > 02:00:00:00:00:0a IPv4 192.168.1.11 > 192.168.1.10 (hdr cks ok) ICMP echo request id 9 seq 9, 1472 data bytes (cks ok)
    1518 bytes, transmit clock -500 ppm, jitter +-10 ns:
      stored 1526 bytes; 62 bits before the SFD's 11, 1518 octets + 0 bits, FCS ok, matches sent true
        02:00:00:00:00:0b > 02:00:00:00:00:0a IPv4 192.168.1.11 > 192.168.1.10 (hdr cks ok) ICMP echo request id 9 seq 9, 1472 data bytes (cks ok)
    |}]
;;
