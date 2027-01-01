(** flexray, pick 12 of the draw (plans.txt): one static FlexRay frame of channel A with 2 bytes of payload at 2.5 Mbit/s, on the logic side of a transceiver.
    Sources as plans.txt names them. On the wire: TSS (15 bits low), FSS (1), before each byte a byte start sequence (1, 0), the 5 header bytes, the payload, the
    24-bit frame CRC, FES (0, 1), and 11 bits of idle. Check calculates the frame CRC itself on the chip, bit by bit, with compute records: a bit has 16 of our
    clock cycles and the longest way takes exactly 16. All of it is simulation. *)

open! Base
open! Stdio
open Spex
open Spec
open Layout
open Dkit

let rxd = 0
let bit_cycles = 16
let tss_bits = 15
let idle_bits = 11

(* ---- Drive ---- *)

(** The host pushes the whole frame, header CRC and frame CRC included, the last byte marked. *)
let sender =
  let at bits = always |> at ((bits * bit_cycles) - 1) in
  let go v = nop |> set rxd v |> reset 0 in
  let next = nop |> send_bit rxd |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0 in
  let byte a = a |> tx Tx_op.load_rev |> cnt Cnt_op.load8 in
  { name = "flexray_sender"
  ; locs =
      [ loc "idle" ~accepting:true ~entry:(nop |> set rxd true) [ edge ~goto:"tss" (always |> not_flag Flag.tx_empty) (byte (go false)) ]
      ; loc "tss" [ edge ~goto:"fss_and_high" (at tss_bits) (go true) ]
      ; loc "fss_and_high" [ edge ~goto:"bss_low" (at 2) (go false) ]
      ; loc "bss_high" [ edge ~goto:"bss_low" (at 1) (go false) ]
      ; loc "bss_low" [ edge ~goto:"bits" (at 1) next ]
      ; loc "bits"
          [ edge ~goto:"byte_end" (always |> flag Flag.cnt_zero) nop; edge ~goto:"bits" (at 1) next ]
      ; (* a guard holds one flag, so the question for the last byte has its own location *)
        loc "byte_end" [ edge ~goto:"fes_low" (at 1 |> last_byte) (go false); edge ~goto:"bss_high" (at 1) (byte (go true)) ]
      ; loc "fes_low" [ edge ~goto:"after_frame" (at 1) (go true) ]
      ; loc "after_frame" [ edge ~goto:"idle" (at (1 + idle_bits)) nop ]
      ]
  }
;;

(* ---- Check ---- *)

(** Registers 2, 1, 0: the CRC, high byte first. Register 3: the bytes to come, first 3, then what the length in the third byte says (up to 250 bytes of payload).
    Clock 0: since the falling edge in the last byte start sequence, clock 1: since the last sample. A bit is taken 10 cycles after its start. The host gets every
    byte as it comes, and the log says whether the frame was good. Not checked on the chip: the header CRC, which the host can calculate from the bytes, and the
    bits between two samples. *)
let monitor_host = { Host.default with cnt_b = 8 }

let monitor =
  let loc ?(watch = 0) ?inv name edges = loc ?inv name ~watch ~policy:Policy.recover edges in
  let error name = Spec.loc name ~policy:Policy.recover ~inv:(0, 0) [] in
  (* an edge [n] bits after the last reset of clock 0, one cycle more or less *)
  let bits n g = g |> window ((n * bit_cycles) - 2) (n * bit_cycles) in
  let falls_ n = always |> falls rxd |> bits n and rises_ n = always |> rises rxd |> bits n in
  let sample = nop |> rx ~pin:rxd Rx_op.shift_msb |> cnt Cnt_op.dec |> reset 1 in
  (* one byte and its CRC; [finish] takes it from the last bit on, with the byte in the receiver *)
  let byte name finish =
    let n s = name ^ "_" ^ s in
    let shift_left = Op.[ add ~flags:true (Reg 0) (R 0) (R 0); adc ~flags:true (Reg 1) (R 1) (R 1); adc ~flags:true (Reg 2) (R 2) (R 2) ] in
    [ (* the low bit of the byte start sequence: an edge can only come at its end. The first sample is 2 cycles late, after any edge up to 600 ns *)
      loc (n "start_low") ~watch:(bit rxd)
        [ edge ~goto:(n "start_low") (rises_ 1) nop; edge ~goto:(n "crc_1") (always |> pin_hi rxd |> after 25) sample; edge ~goto:(n "crc_0") (always |> pin_lo rxd |> after 25) sample ]
    ; compute (n "crc_0") shift_left ~cond:Carry ~goto:(n "crc_xor") ~otherwise:(n "bit")
    ; compute (n "crc_1") shift_left ~cond:Carry ~goto:(n "bit") ~otherwise:(n "crc_xor")
    ; compute (n "crc_xor") Op.[ xor (Reg 0) (R 0) (Const 0xCB); xor (Reg 1) (R 1) (Const 0x6D); xor (Reg 2) (R 2) (Const 0x5D) ] ~goto:(n "bit")
    ; (let next = always |> after ~clk:1 (bit_cycles - 1) |> not_flag Flag.cnt_zero in
       loc (n "bit") [ edge ~goto:(n "crc_1") (next |> pin_hi rxd) sample; edge ~goto:(n "crc_0") (next |> pin_lo rxd) sample; edge ~goto:finish (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push |> cnt Cnt_op.load_b) ])
    ]
  in
  (* the falling edge 10 bits after the last one *)
  let next_byte name goto = loc name [ edge ~goto (falls_ 10) (nop |> reset 0); edge ~goto:"no_byte_start" (always |> pin_lo rxd) nop; edge ~goto:"no_byte_start" (always |> after (10 * bit_cycles + 1)) nop ] in
  { name = "flexray_monitor"
  ; locs =
      [ (* after a violation: until the line was high for 11 bits *)
        loc "lost" ~watch:(bit rxd) [ edge ~goto:"lost" (always |> changes rxd) (nop |> reset 0); edge ~goto:"idle" (always |> pin_hi rxd |> after ((idle_bits * bit_cycles) - 1)) nop ]
      ; Spec.loc "idle" ~accepting:true [ edge ~goto:"start" (always |> falls rxd) (nop |> reset 0 |> cnt Cnt_op.load_b) ]
      ; compute "start" Op.[ mov (Reg 2) (Const 0xFE); mov (Reg 1) (Const 0xDC); mov (Reg 0) (Const 0xBA); mov (Reg 3) (Const 3) ] ~goto:"tss"
      ; loc "tss" ~watch:(bit rxd) ~inv:(0, tss_bits * bit_cycles) [ edge ~goto:"fss" (rises_ tss_bits) (nop |> reset 0) ]
      ; loc "fss" ~watch:(bit rxd) ~inv:(0, 2 * bit_cycles) [ edge ~goto:"header_start_low" (falls_ 2) (nop |> reset 0) ]
      ]
      @ byte "header" "header_count"
      @ [ compute "header_count" Op.[ sub ~flags:true (Reg 3) (R 3) (Const 1) ] ~cond:Zero ~goto:"length" ~otherwise:"header_next"
        ; next_byte "header_next" "header_start_low"
        ; (* bits 7 to 1 are the number of words; 2 more header bytes and 3 of the CRC *)
          compute "length" Op.[ and_ (Reg 3) Rx (Const 0xFE); add (Reg 3) (R 3) (Const 5) ] ~goto:"rest_next"
        ; next_byte "rest_next" "rest_start_low"
        ]
      @ byte "rest" "rest_count"
      @ [ compute "rest_count" Op.[ sub ~flags:true (Reg 3) (R 3) (Const 1) ] ~cond:Zero ~goto:"fes" ~otherwise:"rest_next"
        ; loc "fes" [ edge ~goto:"crc_is_0" (rises_ 10) (nop |> reset 0); edge ~goto:"no_frame_end" (always |> after ((10 * bit_cycles) + 1)) nop ]
        ; (* after the CRC's own bits the register is 0; each step keeps the carry if a byte is not 0 *)
          compute "crc_is_0" Op.[ add ~flags:true (Reg 3) (R 0) (Const 0xFF); adc ~flags:true (Reg 3) (R 1) (Const 0xFF); adc ~flags:true (Reg 3) (R 2) (Const 0xFF) ] ~cond:Carry ~goto:"wrong_frame_crc"
            ~otherwise:"idle_11_bits"
        ; (* half a bit less than 1 + 11 bits: the next frame may start right after them, also when the bits are short *)
          loc "idle_11_bits" ~watch:(bit rxd) [ edge ~goto:"idle" (always |> after (((1 + idle_bits) * bit_cycles) - 8)) nop ]
        ; error "wrong_frame_crc"; error "no_byte_start"; error "no_frame_end"
        ]
  }
;;

(* ---- the frame, from the specification ---- *)

(** [width] bits, highest first. *)
let bits_of width v = List.init width ~f:(fun k -> (v lsr (width - 1 - k)) land 1)
let value l = List.fold l ~init:0 ~f:(fun a b -> (a * 2) + b)

let crc ~width ~poly ~init bits =
  List.fold bits ~init ~f:(fun r b -> let out = (r lsr (width - 1)) land 1 in let r = (r lsl 1) land ((1 lsl width) - 1) in if out <> b then r lxor poly else r)
;;

type frame =
  { id : int
  ; cycle : int
  ; payload : int list
  }

(** The bytes of the frame: a data frame (null frame bit 1) that is neither a sync nor a start-up frame. *)
let bytes { id; cycle; payload } =
  let sync_to_length = bits_of 2 0 @ bits_of 11 id @ bits_of 7 (List.length payload / 2) in
  let header = bits_of 3 1 @ sync_to_length @ bits_of 11 (crc ~width:11 ~poly:0x385 ~init:0x01A sync_to_length) @ bits_of 6 cycle in
  let all = header @ List.concat_map payload ~f:(bits_of 8) in
  List.chunks_of (all @ bits_of 24 (crc ~width:24 ~poly:0x5D6DCB ~init:0xFEDCBA all)) ~length:8 |> List.map ~f:value
;;

type fault =
  | Long_start
  | No_start
  | Wrong_crc

(** Levels in bits; also the bit at which a fault shows. *)
let line ?fault frame =
  let is f = match fault, f with Some Long_start, Long_start | Some No_start, No_start | Some Wrong_crc, Wrong_crc -> true | _ -> false in
  let l = List.init tss_bits ~f:(fun _ -> 0) @ [ 1 ] in
  let all = bytes frame in
  let last = List.length all - 1 in
  let body =
    List.concat_mapi all ~f:(fun k b ->
      let b = if k = last && is Wrong_crc then b lxor 1 else b in
      (if k = 6 && is No_start then [] else [ 1; 0 ]) @ bits_of 8 b)
  in
  l @ body @ [ 0; 1 ]
;;

(** The wave at [bit_ns] for a bit, high for [before] and [after] bits around it. *)
let wave ?fault ?(bit_ns = 400.) ?(before = 20) ?(after = 12) frame : wave =
  let l = List.init before ~f:(fun _ -> 1) @ line ?fault frame @ List.init (after - 1) ~f:(fun _ -> 1) in
  let t k = Float.iround_nearest_exn (Float.of_int k *. bit_ns) in
  (* bit 1 of the byte start sequence before the sixth byte *)
  let long = before + tss_bits + 1 + 50 + 1 in
  List.mapi l ~f:(fun k v -> v, t (k + 1) - t k + match fault with Some Long_start when k = long -> 200 | _ -> 0)
;;

(** The frames in the levels, read at the middle of each bit, counted from the last falling edge, as the specification's receivers do. *)
let read levels =
  let edges = List.folding_map levels ~init:0 ~f:(fun t (v, ns) -> t + ns, (t, v)) |> Array.of_list in
  let fin = List.sum (module Int) levels ~f:snd in
  let at t = let v = ref 1 in Array.iter edges ~f:(fun (e, x) -> if e <= t then v := x); !v in
  let falls_after t = Array.fold edges ~init:(None, 1) ~f:(fun (found, was) (e, v) -> (if Option.is_none found && e >= t && v = 0 && was = 1 then Some e else found), v) |> fst in
  let rec frames t =
    match falls_after t with
    | None -> []
    | Some tss ->
      let rise = Array.find_map_exn edges ~f:(fun (e, v) -> if e > tss && v = 1 then Some e else None) in
      let rec go f got =
        (* f: the falling edge of a byte start sequence *)
        let b = value (List.init 8 ~f:(fun k -> at (f + 600 + (400 * k)))) in
        let got = b :: got in
        match at (f + 3800), falls_after (f + 3800) with
        | 1, Some next when next <= f + 4100 -> go next got
        | 0, _ when at (f + 4200) = 1 -> List.rev got, f + 4000
        | _ -> List.rev (-1 :: got), fin
      in
      let first = Option.value_exn (falls_after rise) in
      let got, e = go first [] in
      let idle = match falls_after e with Some n -> n - e | None -> fin - e in
      Printf.sprintf "TSS %d, %s, idle %s" ((rise - tss) / 400) (String.concat ~sep:" " (List.map got ~f:(Printf.sprintf "%02x"))) (if idle >= (idle_bits * 400) then "right" else "short") :: (if e >= fin then [] else frames e)
  in
  frames 0
;;

let base = { id = 5; cycle = 12; payload = [ 0xA5; 0x3C ] }
let others = [ { id = 1; cycle = 0; payload = [ 0; 0 ] }; { id = 1023; cycle = 63; payload = [ 0xFF; 0xFF ] }; { id = 0x2AA; cycle = 21; payload = [ 0x55; 0xAA ] } ]
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

let%expect_test "Drive: a frame, then another; read by the model and by sigrok" =
  let frames = [ base; List.nth_exn others 1 ] in
  let tx = List.concat_map frames ~f:(fun f -> let b = bytes f in List.mapi b ~f:(fun k x -> x, k = List.length b - 1)) in
  let r = drive (Fast.load sender) ~device:Spex_test.Harness.pullups ~tx ~cycles:(2 * 150 * bit_cycles) in
  List.iter frames ~f:(fun f -> printf "given: %s\n" (hex (bytes f)));
  let levels = List.map r.levels ~f:(fun (p, n) -> p land 1, n * cycle) in
  List.iter (read levels) ~f:(printf "on the wire: %s\n");
  in_temp (fun dir ->
    let levels = (1, 400) :: r.levels in
    List.iter (sigrok ~dir levels ~names:[ "rxd" ] ~decoder:"flexray:channel=rxd:bitrate=2500000:channel_type=A" ~filter:"flexray=tss:id:length:header-crc:cycle:data-byte:frame-crc:cid-delimiter:warnings" "fr") ~f:(printf "sigrok: %s\n"));
  [%expect {|
    given: 20 05 02 b3 8c a5 3c f1 df 38
    given: 23 ff 02 54 7f ff ff 4c 1a 08
    on the wire: TSS 15, 20 05 02 b3 8c a5 3c f1 df 38, idle right
    on the wire: TSS 15, 23 ff 02 54 7f ff ff 4c 1a 08, idle right
    sigrok: Transmission start sequence
    sigrok: Frame ID: 5
    sigrok: Payload length: 1
    sigrok: Header CRC: 0x2CE (OK)
    sigrok: Cycle: 12
    sigrok: Data byte 0: 0xa5
    sigrok: Data byte 1: 0x3c
    sigrok: Frame CRC: 0xF1DF38 (OK)
    sigrok: Frame end sequence
    sigrok: Transmission start sequence
    sigrok: Frame ID: 1023
    sigrok: Payload length: 1
    sigrok: Header CRC: 0x151 (OK)
    sigrok: Cycle: 63
    sigrok: Data byte 0: 0xff
    sigrok: Data byte 1: 0xff
    sigrok: Frame CRC: 0x4C1A08 (OK)
    sigrok: Frame end sequence
    |}]
;;

(* ---- Check ---- *)

let%expect_test "Check: correct traffic" =
  let m = Fast.load ~host:monitor_host monitor in
  silent "base, 2.5 Mbit/s" m (wave base) ~rx:(bytes base);
  silent "0.15 % short, two frames" m (wave ~bit_ns:399.4 base @ wave ~bit_ns:399.4 ~before:0 base) ~rx:(bytes base @ bytes base);
  silent "0.15 % long, two frames" m (wave ~bit_ns:400.6 base @ wave ~bit_ns:400.6 ~before:0 base) ~rx:(bytes base @ bytes base);
  List.iter others ~f:(fun f -> silent (hex (bytes f)) m (wave f) ~rx:(bytes f));
  [%expect {|
    host warning: flexray_monitor: pin 0 is not watched for 15 cycles between header_start_low and header_bit
    host warning: flexray_monitor: pin 0 is not watched for 15 cycles between rest_start_low and rest_bit
    host warning: flexray_monitor: pin 0 is not watched for 9 cycles between header_start_low and header_bit
    host warning: flexray_monitor: pin 0 is not watched for 9 cycles between rest_start_low and rest_bit
    silent: base, 2.5 Mbit/s (5 phases)
    silent: 0.15 % short, two frames (5 phases)
    silent: 0.15 % long, two frames (5 phases)
    silent: 20 01 03 46 80 00 00 74 c9 64 (5 phases)
    silent: 23 ff 02 54 7f ff ff 4c 1a 08 (5 phases)
    silent: 22 aa 03 2e 15 55 aa e2 0c 4e (5 phases)
    |}]
;;

(* any one wrong bit in the 80 bits of the frame: not a comparison with a stored frame *)
let%expect_test "Check: each bit of the frame wrong, one at a time" =
  let m = Fast.load ~host:monitor_host monitor in
  let w = wave base in
  let first = 20 + tss_bits + 1 in
  let positions = List.concat (List.init 10 ~f:(fun b -> List.init 8 ~f:(fun k -> first + (10 * b) + 2 + k))) in
  let seen =
    Fast.pmap positions ~f:(fun j -> let r = check ~phase:6 m (List.mapi w ~f:(fun k (v, n) -> (if k = j then 1 - v else v), n)) in match r.log with [] -> "nothing" | e :: _ -> e.loc)
  in
  List.sort_and_group seen ~compare:String.compare |> List.iter ~f:(fun g -> printf "%s: %d\n" (List.hd_exn g) (List.length g));
  [%expect {|
    host warning: flexray_monitor: pin 0 is not watched for 15 cycles between header_start_low and header_bit
    host warning: flexray_monitor: pin 0 is not watched for 15 cycles between rest_start_low and rest_bit
    host warning: flexray_monitor: pin 0 is not watched for 9 cycles between header_start_low and header_bit
    host warning: flexray_monitor: pin 0 is not watched for 9 cycles between rest_start_low and rest_bit
    no_byte_start: 6
    no_frame_end: 1
    wrong_frame_crc: 73
    |}]
;;

let%expect_test "Check: the three faults of plans.txt" =
  let m = Fast.load ~host:monitor_host monitor in
  let fault = faults m ~base:(wave base) in
  let ns bits = bits * 400 in
  (* the sixth byte start sequence begins 50 bits after the first, at bit 20 + 15 + 1 *)
  let first = 20 + tss_bits + 1 in
  fault "1. low for 600 ns in a byte start (weaker)" ~faulty:(wave ~fault:Long_start base) ~at:(ns (first + 50 + 2) + 200) ~want:("UNEXPECTED", "rest_start_low") ();
  (* the seventh byte follows at once: its first bits are 0, where the sequence has 1 and then an edge *)
  fault "2. a byte start sequence left out" ~faulty:(wave ~fault:No_start base) ~at:(ns (first + 60 + 1)) ~within:400 ~want:("TIMEOUT", "no_byte_start") ();
  fault "3. one wrong bit in the frame CRC" ~faulty:(wave ~fault:Wrong_crc base) ~at:(ns (first + 100 + 1)) ~within:600 ~want:("TIMEOUT", "wrong_frame_crc") ();
  [%expect {|
    host warning: flexray_monitor: pin 0 is not watched for 15 cycles between header_start_low and header_bit
    host warning: flexray_monitor: pin 0 is not watched for 15 cycles between rest_start_low and rest_bit
    host warning: flexray_monitor: pin 0 is not watched for 9 cycles between header_start_low and header_bit
    host warning: flexray_monitor: pin 0 is not watched for 9 cycles between rest_start_low and rest_bit
    traffic without a fault: nothing logged
    fault: 1. low for 600 ns in a byte start (weaker)                 caught at 5 of 5 phases: UNEXPECTED in rest_start_low
    fault: 2. a byte start sequence left out                          caught at 5 of 5 phases: TIMEOUT in no_byte_start
    fault: 3. one wrong bit in the frame CRC                          caught at 5 of 5 phases: TIMEOUT in wrong_frame_crc
    |}]
;;
