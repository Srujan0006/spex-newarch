(* MIDI 1.0 serial link and running status: held-out round 2 (2026-12-11).

   The oracle is written from the MIDI 1.0 Detailed Specification [Memory, MMA 1996,
   sections "Hardware" and "Running status", not re-read; the 31,250 baud rate checked
   at en.wikipedia.org/wiki/MIDI, 2026-12-11]: asynchronous serial at 31.25 kbaud +/- 1%,
   a start bit, 8 data bits LSB first, a stop bit. A byte with bit 7 set is a status byte;
   channel voice messages 8n, 9n, An, Bn, En carry two data bytes and Cn, Dn one; under
   running status a channel message may omit its status byte when it equals the previous
   one; real-time bytes F8..FF may appear anywhere, even between the data bytes of a
   message, and do not change running status; system common (F1..F7) and exclusive (F0)
   cancel it. A data byte with no running status, and a status byte that cuts a channel
   message short, are errors of the sender.

   Time scale: u = 8 cycles per us (8 MHz), n = 256 cycles per bit (31,250 baud
   exactly; 1280 at the chip's 40 MHz). *)
open! Base
open! Stdio
open Spex
module H = Harness

let n = 256
let pin = 0
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

(* ---- oracle: bytes from the line (UART at 31,250 baud +/- 1%) ---- *)
let decode ~bit (levels : int array) =
  let len = Array.length levels in
  let errs = ref [] and bytes = ref [] in
  let err fmt = Printf.ksprintf (fun s -> errs := s :: !errs) fmt in
  let i = ref 1 in
  while !i < len do
    if levels.(!i) = 0 && levels.(!i - 1) = 1
    then (
      let s = !i in
      let at k = s + Float.to_int (Float.of_int bit *. (Float.of_int k +. 0.5)) in
      if at 9 >= len then i := len
      else (
        (* every edge inside the frame must be within 1% (with the sample at the middle,
           1% over 10 bits is 0.1 bit) of a bit boundary *)
        for j = s + 1 to at 9 do
          if levels.(j) <> levels.(j - 1)
          then (
            let pos = Float.of_int (j - s) /. Float.of_int bit in
            if Float.(abs (pos - round_nearest pos) > 0.1) then err "edge at %d, %.2f bits into the byte at %d" j pos s)
        done;
        let b = List.foldi (List.init 8 ~f:(fun k -> levels.(at (k + 1)))) ~init:0 ~f:(fun k a v -> a lor (v lsl k)) in
        if levels.(at 0) <> 0 then err "start bit high at %d" s;
        if levels.(at 9) <> 1 then err "framing error (stop bit low) in the byte at %d" s;
        bytes := (s, b) :: !bytes;
        i := at 9))
    else Int.incr i
  done;
  List.rev !bytes, List.rev !errs
;;

(* ---- oracle: the running-status parser ---- *)
let data_bytes st = match st lsr 4 with 0xC | 0xD -> 1 | _ -> 2

type sys = Free | Count of int

let parse bytes =
  let msgs = ref [] and errs = ref [] in
  let rs = ref None and cur = ref None and sys = ref (Count 0) in
  let err fmt = Printf.ksprintf (fun s -> errs := s :: !errs) fmt in
  let emit s d = msgs := Printf.sprintf "%02x %s" s (hex d) :: !msgs in
  List.iteri bytes ~f:(fun i b ->
    if b >= 0xF8
    then msgs := Printf.sprintf "rt %02x" b :: !msgs
    else if b >= 0x80
    then (
      (match !rs, !cur with
       | Some s, Some _ -> err "byte %d: status %02x cuts %02x short" i b s
       | _ -> ());
      cur := None;
      if b < 0xF0
      then (rs := Some b; cur := Some []; sys := Count 0)
      else (
        rs := None;
        msgs := Printf.sprintf "sys %02x" b :: !msgs;
        sys := (match b with 0xF0 -> Free | 0xF1 | 0xF3 -> Count 1 | 0xF2 -> Count 2 | _ -> Count 0)))
    else
      match !rs, !cur, !sys with
      | Some s, d, _ ->
        let d = Option.value d ~default:[] @ [ b ] in
        if List.length d = data_bytes s then (emit s d; cur := None) else cur := Some d
      | None, _, Free -> ()
      | None, _, Count k when k > 0 -> sys := Count (k - 1)
      | None, _, _ -> err "byte %d: data %02x with no running status" i b);
  List.rev !msgs, List.rev !errs
;;

(* a byte stream as the line carries it: [gap] bits of idle before each byte *)
let line ?(bit = n) ?(gap = 1) ?(stop_low = -1) bytes =
  List.concat_mapi bytes ~f:(fun i b ->
    let bits = (List.init gap ~f:(fun _ -> 1)) @ (0 :: List.init 8 ~f:(fun k -> (b lsr k) land 1)) @ [ (if i = stop_low then 0 else 1) ] in
    List.concat_map bits ~f:(fun v -> List.init bit ~f:(fun _ -> v)))
  @ List.init (4 * bit) ~f:(fun _ -> 1)
;;

let show ?(label = "") (bytes, errs) =
  let msgs, perrs = parse (List.map bytes ~f:snd) in
  printf "%sbytes %s\n%smessages: %s\n" label (hex (List.map bytes ~f:snd)) label (String.concat ~sep:"; " msgs);
  List.iter (errs @ perrs) ~f:(printf "%soracle: %s\n" label)
;;

(* running status: note on, a second note on without its status, a clock byte inside a
   message, a program change and a second one under running status, a controller *)
let stream = [ 0x90; 0x3C; 0x64; 0x40; 0x64; 0x43; 0xF8; 0x64; 0xC0; 0x05; 0x06; 0xB0; 0x07; 0x7F; 0xF0; 0x7E; 0x01; 0xF7 ]

let run_tx ?(label = "") spec =
  let levels = ref [] in
  let r =
    Hr2.drive spec ~cycles:((List.length stream + 2) * 11 * n)
      ~setup:(fun t -> H.push_tx t stream)
      ~device:(fun ~cycle:_ ~out ~oe ->
        levels := H.pin_level ~out ~oe pin :: !levels;
        H.pullups ~out ~oe)
  in
  show ~label (decode ~bit:n (Array.of_list (List.rev !levels)));
  Hr2.print_viols r
;;

let tx () = Protocols.midi_tx ~pin ~n ()

let%expect_test "MIDI transmitter (Drive): a running-status stream" =
  run_tx (tx ());
  [%expect {|
    bytes 90 3c 64 40 64 43 f8 64 c0 05 06 b0 07 7f f0 7e 01 f7
    messages: 90 3c 64; 90 40 64; rt f8; 90 43 64; c0 05; c0 06; b0 07 7f; sys f0; sys f7
    violations: none
    |}]
;;

let%expect_test "MIDI transmitter: planted faults" =
  (* 1. 1.6% slow (260 cycles per bit) *)
  run_tx ~label:"[260] " (Protocols.midi_tx ~pin ~n:260 ());
  (* 2. MSB first *)
  run_tx ~label:"[msb] " (Hr2.edit (tx ()) "idle" 0 (fun e -> { e with action = { e.action with tx_op = Layout.Tx_op.load_rev } }));
  (* 3. 7 data bits *)
  run_tx ~label:"[7 bits] " (Hr2.edit (tx ()) "idle" 0 (fun e -> { e with action = { e.action with cnt_op = Layout.Cnt_op.load7 } }));
  [%expect {|
    [260] bytes 90 3c 64 40 64 43 f8 64 c0 05 06 b0 07 7f f0 7e 01 f7
    [260] messages: 90 3c 64; 90 40 64; rt f8; 90 43 64; c0 05; c0 06; b0 07 7f; sys f0; sys f7
    [260] oracle: edge at 2086, 8.12 bits into the byte at 6
    [260] oracle: edge at 4432, 7.11 bits into the byte at 2612
    [260] oracle: edge at 4952, 9.14 bits into the byte at 2612
    [260] oracle: edge at 7298, 8.12 bits into the byte at 5218
    [260] oracle: edge at 7558, 9.14 bits into the byte at 5218
    [260] oracle: edge at 9644, 7.11 bits into the byte at 7824
    [260] oracle: edge at 9904, 8.12 bits into the byte at 7824
    [260] oracle: edge at 10164, 9.14 bits into the byte at 7824
    [260] oracle: edge at 12510, 8.12 bits into the byte at 10430
    [260] oracle: edge at 12770, 9.14 bits into the byte at 10430
    [260] oracle: edge at 14856, 7.11 bits into the byte at 13036
    [260] oracle: edge at 15116, 8.12 bits into the byte at 13036
    [260] oracle: edge at 15376, 9.14 bits into the byte at 13036
    [260] oracle: edge at 20328, 8.12 bits into the byte at 18248
    [260] oracle: edge at 20588, 9.14 bits into the byte at 18248
    [260] oracle: edge at 22674, 7.11 bits into the byte at 20854
    [260] oracle: edge at 25800, 9.14 bits into the byte at 23460
    [260] oracle: edge at 28406, 9.14 bits into the byte at 26066
    [260] oracle: edge at 30492, 7.11 bits into the byte at 28672
    [260] oracle: edge at 30752, 8.12 bits into the byte at 28672
    [260] oracle: edge at 33618, 9.14 bits into the byte at 31278
    [260] oracle: edge at 35964, 8.12 bits into the byte at 33884
    [260] oracle: edge at 36224, 9.14 bits into the byte at 33884
    [260] oracle: edge at 41176, 8.12 bits into the byte at 39096
    [260] oracle: edge at 41436, 9.14 bits into the byte at 39096
    [260] oracle: edge at 44042, 9.14 bits into the byte at 41702
    violations: none
    [msb] bytes 09 3c 26 02 26 c2 1f 26 03 a0 60 0d e0 fe 0f 7e 80 ef
    [msb] messages: c2 1f; c2 26; c2 03; a0 60 0d; rt fe; e0 0f 7e
    [msb] oracle: byte 0: data 09 with no running status
    [msb] oracle: byte 1: data 3c with no running status
    [msb] oracle: byte 2: data 26 with no running status
    [msb] oracle: byte 3: data 02 with no running status
    [msb] oracle: byte 4: data 26 with no running status
    [msb] oracle: byte 17: status ef cuts 80 short
    violations: none
    [7 bits] bytes 90 91 c0 6e f8 0e 85 08 1d ff fe a0 ff
    [7 bits] messages: c0 6e; rt f8; c0 0e; 85 08 1d; rt ff; rt fe; rt ff
    [7 bits] oracle: framing error (stop bit low) in the byte at 6
    [7 bits] oracle: framing error (stop bit low) in the byte at 6936
    [7 bits] oracle: framing error (stop bit low) in the byte at 10270
    [7 bits] oracle: framing error (stop bit low) in the byte at 13866
    [7 bits] oracle: framing error (stop bit low) in the byte at 17200
    [7 bits] oracle: framing error (stop bit low) in the byte at 20796
    [7 bits] oracle: framing error (stop bit low) in the byte at 24130
    [7 bits] oracle: framing error (stop bit low) in the byte at 27208
    [7 bits] oracle: framing error (stop bit low) in the byte at 30036
    [7 bits] oracle: framing error (stop bit low) in the byte at 34656
    [7 bits] oracle: byte 1: status 91 cuts 90 short
    [7 bits] oracle: byte 2: status c0 cuts 91 short
    violations: none
    |}]
;;

(* ---- Check ---- *)
let monitor () = Protocols.midi_monitor ~pin ~n ()

let run_check ?label ?stop_low ?(bit = n) bytes =
  let w = Array.of_list (line ~bit ?stop_low bytes) |> Array.map ~f:(fun v -> v lor 0xFE) in
  let r = Hr2.check ~host:Protocols.midi_monitor_host (monitor ()) w in
  Option.iter label ~f:(printf "%s: ");
  let _, ferrs = decode ~bit:n (Array.map w ~f:(fun v -> v land 1)) in
  let _, perrs = parse bytes in
  printf "RX %s\n" (hex r.rx);
  List.iter (ferrs @ perrs) ~f:(printf "  oracle: %s\n");
  Hr2.print_viols r
;;

let%expect_test "MIDI monitor (Check): a clean running-status stream" =
  run_check stream;
  [%expect {|
    host warning: midi_monitor: cnt op 3 loads cnt_b = 0: cnt_zero is true at once
    RX 90 3c 64 40 64 43 f8 64 c0 05 06 b0 07 7f f0 7e 01 f7
    violations: none
    |}]
;;

let%expect_test "MIDI monitor: planted faults" =
  run_check ~label:"data first" [ 0x3C; 0x64; 0x90; 0x3C; 0x64 ];
  run_check ~label:"note cut short" [ 0x90; 0x3C; 0x80; 0x3C; 0x40 ];
  run_check ~label:"program change cut short" [ 0xC0; 0xF8; 0xB0; 0x07; 0x7F ];
  run_check ~label:"framing" ~stop_low:2 [ 0x90; 0x3C; 0x64; 0x40; 0x64 ];
  run_check ~label:"data after F6" [ 0x90; 0x3C; 0x64; 0xF6; 0x40 ];
  [%expect {|
    host warning: midi_monitor: cnt op 3 loads cnt_b = 0: cnt_zero is true at once
    data first: RX 3c 64 90 3c 64
      oracle: byte 0: data 3c with no running status
      oracle: byte 1: data 64 with no running status
    violation: TIMEOUT at err_data, t=2478
    violation: TIMEOUT at err_data, t=5294
    host warning: midi_monitor: cnt op 3 loads cnt_b = 0: cnt_zero is true at once
    note cut short: RX 90 3c 80 3c 40
      oracle: byte 2: status 80 cuts 90 short
    violation: TIMEOUT at err_2, t=8092
    host warning: midi_monitor: cnt op 3 loads cnt_b = 0: cnt_zero is true at once
    program change cut short: RX c0 f8 b0 07 7f
      oracle: byte 2: status b0 cuts c0 short
    violation: TIMEOUT at err_2, t=8080
    host warning: midi_monitor: cnt op 3 loads cnt_b = 0: cnt_zero is true at once
    framing: RX 90 3c 40 64
      oracle: framing error (stop bit low) in the byte at 5888
    violation: TIMEOUT at ferr, t=8330
    host warning: midi_monitor: cnt op 3 loads cnt_b = 0: cnt_zero is true at once
    data after F6: RX 90 3c 64 f6 40
      oracle: byte 4: data 40 with no running status
    violations: none
    |}]
;;
