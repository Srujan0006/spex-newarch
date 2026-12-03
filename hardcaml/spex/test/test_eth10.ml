(* 10BASE-T transmit (WO-3.2, transmit only on silicon):
   Protocols.eth10_tx on lane 0 in packet mode, RTL and model in lockstep (harness), the
   line decoded by Eth_8023, an 802.3 receiver written from the standard, not from the
   lane. Clock 40 MHz: a cycle is 25 ns, a bit 4 cycles.
   Measured (2026-12-03): every frame decodes with 62 bits before the SFD's final 11 (the
   full preamble and SFD), FCS ok, no positive level before the first cell, TP_IDL 300 ns
   (last bit 0) or 350 ns (last bit 1); link pulses 125 ns wide (the location change is the
   shortest dwell: 802.3's nominal is 100 ns [Memory]), every 15.974 ms at 40 MHz.
   Planted bugs (by hand in src/protocols.ml, one at a time, 2026-12-03), each killed: the
   CRC not armed (no FCS: FCS BAD); TP_IDL held 4 cycles (SHORT); the FCS init's target 0
   instead of all ones (FCS BAD); the doorbell not popped (frames repeat: tail BAD); the
   link pulse period halved; the enable one cycle early (25 ns positive before the
   preamble). The receiver itself: the CRC-32 check value and RFC 1071's checksum example,
   and the two bad-FCS frames below. *)

open! Base
open! Stdio
open Spex
open! Layout
module H = Harness
module E = Eth_8023
module P = Test_packet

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
  }
;;

type chip =
  { d : H.t
  ; samples : (int * int) Queue.t
  }

let chip ?nlp ?idl () =
  let d = P.create () in
  P.load d ~spec_locs (Protocols.eth10_tx ?nlp ?idl ~tdp ~tdn ());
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
    pulse +1, 125 ns
    pulse +1, 125 ns, 0.077 ms after the previous
    pulse +1, 125 ns, 0.077 ms after the previous
    pulse +1, 125 ns, 0.077 ms after the previous
    pulse +1, 125 ns, 0.077 ms after the previous
    |}]
;;

let%expect_test "10BASE-T TX: link test pulse period at 40 MHz (16 +- 8 ms)" =
  let c = chip () in
  H.cycles c.d 1_300_000;
  print_pulses (pulses c);
  [%expect {|
    pulse +1, 125 ns
    pulse +1, 125 ns, 15.974 ms after the previous
    |}]
;;
