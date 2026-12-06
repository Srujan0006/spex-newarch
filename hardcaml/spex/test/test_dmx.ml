(* DMX512 (Phase 4, WO-4.1).
   The oracle is a DMX512 receiver written from the standard, not from the specs: the
   line idles marking (high); a packet is a break (low, at least 88 us at a receiver, 92
   us from a transmitter), a mark after break (at least 8 us at a receiver, 12 us from a
   transmitter), then slots at 250 kbit/s (4 us bits), each a start bit (0), 8 data bits
   LSB first and two stop bits (1), the first slot the start code; marks between slots
   and between packets may last up to 1 s [Memory: ANSI E1.11 (DMX512-A), timing table;
   not re-read]. Time unit: [u] cycles per microsecond.
   Measured (2026-12-06): the transmitter's packets decode at the oracle with breaks of
   exactly 92 us, MABs of 12 us and whole-bit levels; a host pushing late leaves marks
   between slots (1 and 76 us) and a pause longer than 100 us ends the packet. The
   receiver decodes the bench's packets without driving a pin, its MAB IRQ splits the
   RX FIFO into packets, and a short break, a short MAB and a low second stop bit each
   give one violation at the predicted cycle.
   Planted bugs (by hand in src/protocols.ml, one at a time, 2026-12-06), each killed:
   transmitter: one stop bit; the break half as long; the MAB one cycle short; MSB first;
   no MTBS wait. Receiver: no break minimum; the break timed from the stop-bit sample
   (clock 0) instead of the start bit's fall; no MAB minimum; second stop bit not
   checked; no IRQ at MAB; MSB first. *)

open! Base
open! Stdio
open Spex
module H = Harness

let pin = 0
let u = 4
let us x = x * u
let n = us 4
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

(* ---- the receiver oracle: decodes a level per cycle ---- *)
type frame =
  { brk : int
  ; mab : int
  ; slots : string list
  ; mtbs : int list (* marks between slots, in cycles *)
  }

let runs levels =
  (* (level, start, length) *)
  List.group levels ~break:( <> )
  |> List.folding_map ~init:0 ~f:(fun t r -> t + List.length r, (List.hd_exn r, t, List.length r))
;;

let decode levels =
  let a = Array.of_list levels in
  let len = Array.length a in
  let frames = ref [] in
  let cur = ref None in
  let close () =
    Option.iter !cur ~f:(fun f -> frames := { f with slots = List.rev f.slots; mtbs = List.rev f.mtbs } :: !frames);
    cur := None
  in
  let i = ref 1 in
  let last_end = ref 0 in
  while !i < len do
    if a.(!i - 1) = 1 && a.(!i) = 0
    then (
      let low = ref 0 in
      while !i + !low < len && a.(!i + !low) = 0 do
        Int.incr low
      done;
      if !low >= us 88
      then (
        close ();
        let high = ref 0 in
        let j = !i + !low in
        while j + !high < len && a.(j + !high) = 1 do
          Int.incr high
        done;
        cur := Some { brk = !low; mab = !high; slots = []; mtbs = [] };
        last_end := -1;
        i := j)
      else (
        match !cur with
        | Some f when !i + (11 * n) <= len ->
          let at k = a.(!i + (k * n) + (n / 2)) in
          let b = List.fold (List.init 8 ~f:Fn.id) ~init:0 ~f:(fun acc k -> acc lor (at (k + 1) lsl k)) in
          let s =
            Printf.sprintf "%02x%s" b (if at 0 = 0 && at 9 = 1 && at 10 = 1 then "" else " FRAMING")
          in
          cur
          := Some
               { f with
                 slots = s :: f.slots
               ; mtbs = (if !last_end >= 0 then (!i - !last_end) :: f.mtbs else f.mtbs)
               };
          last_end := !i + (11 * n);
          i := !i + (10 * n) + (n / 2)
        | _ -> Int.incr i))
    else Int.incr i
  done;
  close ();
  List.rev !frames
;;

let print_frames fs =
  List.iter fs ~f:(fun f ->
    printf
      "packet: break %d us, MAB %d us, slots [%s]%s\n"
      (f.brk / u)
      (f.mab / u)
      (String.concat ~sep:" " f.slots)
      (if List.for_all f.mtbs ~f:(fun m -> m = 0)
       then ""
       else
         Printf.sprintf
           ", marks between slots [%s] us"
           (String.concat ~sep:" " (List.map f.mtbs ~f:(fun m -> Int.to_string (m / u))))))
;;

let tx_run steps =
  let t = H.create () in
  H.load t (Protocols.dmx_tx ~pin ~n ~brk:(us 92) ~mab:(us 12) ~mtbs:(us 100));
  let levels = ref [] in
  t.device
  <- (fun ~out ~oe ->
       levels := H.pin_level ~out ~oe pin :: !levels;
       H.pullups ~out ~oe);
  H.start t ();
  List.iter steps ~f:(fun (bytes, wait) ->
    H.push_tx t bytes;
    H.cycles t wait);
  let lv = List.rev !levels in
  print_frames (decode lv);
  (* inside packets every level lasts a whole number of bits, except breaks and MABs *)
  let odd =
    runs lv
    |> Fn.flip List.drop 1 (* the idle before the first break *)
    |> List.filter ~f:(fun (_, _, l) -> l < us 50)
    |> List.filter ~f:(fun (_, _, l) -> l % n <> 0 && l <> us 12)
  in
  printf "runs that are not whole bits (or the MAB): %d\n" (List.length odd)
;;

let%expect_test "DMX512 transmitter (Drive): two packets" =
  tx_run
    [ [ 0x00; 0x01; 0x80; 0xFF; 0x55; 0x0F ], us 600; [ 0x17; 0xAA; 0x00 ], us 600 ];
  [%expect {|
    packet: break 92 us, MAB 12 us, slots [00 01 80 ff 55 0f]
    packet: break 92 us, MAB 12 us, slots [17 aa 00]
    runs that are not whole bits (or the MAB): 0
    |}]
;;

let%expect_test "DMX512 transmitter (Drive): a slow host makes marks between slots; a pause ends the packet" =
  (* the break and MAB take 104 us and a slot 44 us, so the start code ends at 148 us; the
     host pushes the next bytes at 150 and 270 us (marks of about 2 and 76 us, inside the
     100 us MTBS limit), then pauses: 100 us after the third slot the packet ends. The
     1 us mark is the run that is not whole bits (76 us happens to be 19 bits) *)
  tx_run [ [ 0x00 ], us 150; [ 0x11 ], us 120; [ 0x22 ], us 300; [ 0x00; 0x33 ], us 400 ];
  [%expect {|
    packet: break 92 us, MAB 12 us, slots [00 11 22], marks between slots [1 76] us
    packet: break 92 us, MAB 12 us, slots [00 33]
    runs that are not whole bits (or the MAB): 1
    |}]
;;

(* ---- Check: a transmitter in the testbench; the engine only watches ---- *)
let slot ?(stop2 = 1) b =
  let bits = (0 :: List.init 8 ~f:(fun k -> (b lsr k) land 1)) @ [ 1; stop2 ] in
  List.concat_map bits ~f:(fun v -> List.init n ~f:(fun _ -> v))
;;

let packet ?(brk = us 92) ?(mab = us 12) ?(bad_last = false) bytes =
  let k = List.length bytes in
  List.init brk ~f:(fun _ -> 0)
  @ List.init mab ~f:(fun _ -> 1)
  @ List.concat_mapi bytes ~f:(fun i b -> slot ~stop2:(if bad_last && i = k - 1 then 0 else 1) b)
  @ List.init (us 40) ~f:(fun _ -> 1)
;;

let monitor ?(role = Layout.Role.check) packets =
  let t = H.create () in
  let spec = Protocols.dmx_rx ~pin ~n ~brk_min:(us 88) ~mab_min:(us 8) in
  H.load t spec;
  H.set t.i.host.recover_loc 0;
  (* the RX watermark out of reach: IRQ comes from "mab" entry (and the log) *)
  H.set t.i.host.rx_wm 31;
  H.start t ~role ();
  let w = ref (List.init (us 20) ~f:(fun _ -> 1) @ List.concat packets) in
  let t0 = t.cycle in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       match !w with
       | x :: rest ->
         w := rest;
         0xFE lor x
       | [] -> 0xFF);
  (* the host: an IRQ with the log empty is "mab" entry: the RX FIFO is one packet. An
     IRQ with log entries: read the log (the IRQ stays up if "mab" was entered too) *)
  let got = ref [] in
  let irqs = ref [] in
  let log = ref [] in
  let total = List.length !w + 100 in
  while t.cycle - t0 < total do
    if not (H.getb t.o.status.irq)
    then H.cycle t
    else if not (H.getb t.o.status.vlog_empty)
    then log := !log @ H.drain_vlog t
    else (
      irqs := (t.cycle - t0) :: !irqs;
      got := H.drain_rx t :: !got;
      H.pulse t t.i.host.irq_ack 1)
  done;
  let rest = H.drain_rx t in
  List.iter (List.rev (rest :: !got)) ~f:(fun p -> if not (List.is_empty p) then printf "packet [%s]\n" (hex p));
  List.iter (!log @ H.drain_vlog t) ~f:(fun v ->
    printf "  %s at line cycle %d in %s\n" (H.kind_name v.kind) (v.ts - t0) (List.nth_exn spec.locs v.loc).name);
  printf "  IRQs at %s; engine drove the pins: %b\n"
    (String.concat ~sep:", " (List.rev_map !irqs ~f:Int.to_string))
    (H.get t.o.pins_oe <> 0)
;;

let p1 = [ 0x00; 0x10; 0x20; 0x30 ]
let p2 = [ 0x00; 0xA1; 0xB2 ]
let p3 = [ 0x00; 0x7E ]

let%expect_test "DMX512 receiver (Check): good packets, a short break, a short MAB, a low stop bit" =
  monitor [ packet p1; packet p2; packet p3 ];
  monitor [ packet p1; packet ~brk:(us 80) p2; packet p3 ];
  monitor [ packet p1; packet ~mab:(us 4) p2; packet p3 ];
  monitor [ packet p1; packet ~bad_last:true p2; packet p3 ];
  (* packet k starts after 20 us of idle and the packets before it; inside a packet, the
     break ends at brk, slot j starts at brk + mab + 11 n j; + 2 for the synchroniser *)
  let len ?(brk = us 92) ?(mab = us 12) bytes = brk + mab + (11 * n * List.length bytes) + us 40 in
  let s2 = us 20 + len p1 in
  printf
    "predicted (+5 FETCH +1 IRQ register for the IRQ): MAB IRQ (good) %d; short break's rise %d; short MAB's fall %d; low stop bit centre %d\n"
    (us 20 + us 92 + 2 + 6)
    (s2 + us 80 + 2)
    (s2 + us 92 + us 4 + 2)
    (s2 + us 92 + us 12 + (11 * n * 2) + (10 * n) + (n / 2) + 2);
  [%expect {|
    packet [00 10 20 30]
    packet [00 a1 b2]
    packet [00 7e]
      IRQs at 456, 1736, 2840; engine drove the pins: false
    packet [00 10 20 30 00 a1 b2]
    packet [00 7e]
      UNEXPECTED at line cycle 1682 in brk
      IRQs at 456, 2792; engine drove the pins: false
    packet [00 10 20 30]
    packet [a1 b2]
    packet [00 7e]
      UNEXPECTED at line cycle 1746 in mab
      IRQs at 456, 1736, 2808; engine drove the pins: false
    packet [00 10 20 30]
    packet [00 a1]
    packet [00 7e]
      TIMEOUT at line cycle 2299 in stop2
      IRQs at 456, 1736, 2840; engine drove the pins: false
    predicted (+5 FETCH +1 IRQ register for the IRQ): MAB IRQ (good) 456; short break's rise 1682; short MAB's fall 1746; low stop bit centre 2298
    |}]
;;

let%expect_test "DMX512 receiver (Drive): the same spec as a fixture's receiver" =
  monitor ~role:Layout.Role.drive [ packet p1; packet p3 ];
  [%expect {|
    packet [00 10 20 30]
    packet [00 7e]
      IRQs at 456, 1736; engine drove the pins: false
    |}]
;;

let%expect_test "DMX512 spec sizes and compiler warnings (40 MHz: 160 cycles per bit)" =
  List.iter
    [ Protocols.dmx_tx ~pin ~n:160 ~brk:(92 * 40) ~mab:(12 * 40) ~mtbs:(100 * 40)
    ; Protocols.dmx_rx ~pin ~n:160 ~brk_min:(88 * 40) ~mab_min:(8 * 40)
    ]
    ~f:(fun (s : Spec.t) ->
      ignore (Spec.compile ~warn:ignore s : _ array);
      printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    dmx_tx: 6 locations, warnings []
    dmx_rx: 6 locations, warnings []
    |}]
;;

let%expect_test "DMX512 transmitter (Drive): two packets pushed back to back, each marked (R3)" =
  let t = H.create () in
  H.load t (Protocols.dmx_tx ~pin ~n ~brk:(us 92) ~mab:(us 12) ~mtbs:(us 100));
  let levels = ref [] in
  t.device <- (fun ~out ~oe -> levels := H.pin_level ~out ~oe pin :: !levels; H.pullups ~out ~oe);
  H.start t ();
  H.push_frame t [ 0x00; 0x11; 0x22 ];
  H.push_frame t [ 0x00; 0x33 ];
  H.cycles t (us 800);
  print_frames (decode (List.rev !levels));
  [%expect {|
    packet: break 92 us, MAB 12 us, slots [00 11 22]
    packet: break 92 us, MAB 12 us, slots [00 33]
    |}]
;;
