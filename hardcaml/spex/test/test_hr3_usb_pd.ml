(** USB Power Delivery on CC, held-out round 3. Oracle: USB PD R3.3 V1.0 (October 2026),
    Table 5.2 (4b5b), Table 5.3 (SOP), 5.3.1.1.4 (CRC-32), 5.3.1.1.1 (preamble), the BMC
    trailing edge rules and Tables 5.9 and 5.10. It is checked against the packet of Figure 5.1
    (payload 41 02, CRC 46B50D97h).

    One thing in the standard's example does not agree with its text: the wire bits that Figure
    5.1 prints for the CRC field carry the nibbles 4 6 B 5 0 D 9 7, which give the residual
    EE9EAD31. Sending the CRC least significant byte and nibble first, as the same figure's
    arrows show, gives 7 9 D 0 5 B 6 4 and the residual C704DD7B that 5.3.1.1.4 requires.
    The oracle follows the text; the figure's SOP, payload and EOP bits agree with it. *)

open! Base
open Spex
open Hr3
module P = Protocols.Usb_pd_bmc

let table =
  [| 0b11110; 0b01001; 0b10100; 0b10101; 0b01010; 0b01011; 0b01110; 0b01111
   ; 0b10010; 0b10011; 0b10110; 0b10111; 0b11010; 0b11011; 0b11100; 0b11101 |]
;;

let sync1 = 0b11000
and sync2 = 0b10001
and rst1 = 0b00111
and rst2 = 0b11001
and eop = 0b01101

let sop = [ sync1; sync1; sync1; sync2 ]
let hard_reset = [ rst1; rst1; rst1; rst2 ]

(** The CRC register of 5.3.1.1.4: bit 0 of byte 0 first. *)
let crc_reg bytes =
  List.fold bytes ~init:0xFFFFFFFF ~f:(fun c b ->
    List.fold (List.range 0 8) ~init:c ~f:(fun c i ->
      let fb = (c lsr 31) lxor ((b lsr i) land 1) in
      let c = (c lsl 1) land 0xFFFFFFFF in
      if fb = 1 then c lxor 0x04C11DB7 else c))
;;

(** The complemented remainder as a number whose bit 0 is sent first. *)
let crc32 bytes =
  let r = crc_reg bytes lxor 0xFFFFFFFF in
  List.fold (List.range 0 32) ~init:0 ~f:(fun a i -> a lor (((r lsr (31 - i)) land 1) lsl i))
;;

let with_crc p =
  let c = crc32 p in
  p @ List.init 4 ~f:(fun i -> (c lsr (8 * i)) land 0xFF)
;;

let nibbles = List.concat_map ~f:(fun b -> [ table.(b land 15); table.(b lsr 4) ])
let packet p = sop @ nibbles (with_crc p) @ [ eop ]
let sym_bits = List.concat_map ~f:(fun s -> List.init 5 ~f:(fun i -> (s lsr i) land 1))
let preamble = List.init 64 ~f:(fun i -> i % 2)
let str l = String.concat (List.map l ~f:Int.to_string)

let%expect_test "oracle against Figure 5.1" =
  let p = [ 0x41; 0x02 ] in
  Stdio.printf "CRC %08X residual %08X\n" (crc32 p) (crc_reg (with_crc p));
  ok "txCrc" (crc32 p = 0x46B50D97);
  ok "residual" (crc_reg (with_crc p) = 0xC704DD7B);
  (* row g of the figure, from the first bit of the SOP *)
  let fig =
    "0001100011000111000110010010100010101111010100111011101110100111111011110011111010110"
  in
  let mine = str (sym_bits (packet p)) in
  ok "length" (String.length fig = String.length mine);
  ok "SOP and payload" (String.equal (String.prefix fig 40) (String.prefix mine 40));
  ok "EOP" (String.equal (String.suffix fig 5) (String.suffix mine 5));
  Stdio.printf "CRC field as printed and as computed:\n%s\n%s\n" (String.sub fig ~pos:40 ~len:40)
    (String.sub mine ~pos:40 ~len:40);
  [%expect {|
    CRC 46B50D97 residual C704DD7B
    CRC field as printed and as computed:
    0101001110111011101001111110111100111110
    1111011001110110111111010111010111001010
    |}]
;;

let ctrl = [ 0x41; 0x02 ]
let caps = [ 0x61; 0x11; 0x2C; 0x91; 0x01; 0x08 ]
let long = List.init 30 ~f:(fun i -> i * 73 land 0xFF) (* header and 7 objects, the longest *)

(* ---- Drive ---- *)

(** CC with a pull-down; the other pins high. *)
let device ~out ~oe = H.pullups ~out ~oe land lnot (lnot oe land 1) land 0xFF

(** Reads the line as 5.3 describes it. [ui]: the expected cell, within the limits of Table
    5.9 (3.03 to 3.70 us). *)
let decode (trace : sample array) =
  let err = ref None in
  let fail fmt = Printf.ksprintf (fun s -> if Option.is_none !err then err := Some s) fmt in
  let runs =
    Array.to_list trace
    |> List.group ~break:(fun a b -> a.pins land 1 <> b.pins land 1 || a.oe land 1 <> b.oe land 1)
    |> List.map ~f:(fun l -> (List.hd_exn l).pins land 1, (List.hd_exn l).oe land 1 = 1, List.length l)
  in
  let cell n = n >= 122 && n <= 148
  and half n = n >= 60 && n <= 74 in
  let rec idle acc = function
    | (0, false, n) :: ((0, true, m) :: _ as r) ->
      if n + m < 1000 && not (List.is_empty acc) then fail "gap of %d cycles" (n + m);
      idle acc r
    | (0, true, m) :: ((1, true, _) :: _ as r) ->
      if m > 40 then fail "low for %d cycles before the preamble" m;
      cells acc [] r
    | [ (0, false, _) ] -> List.rev acc
    | (v, e, n) :: r ->
      fail "idle: level %d driven %b for %d" v e n;
      idle acc r
    | [] -> List.rev acc
  and cells acc b = function
    (* the end: low at once, or one cell high and then low; then released *)
    | (0, true, n) :: (((_, false, _) :: _ | []) as r) -> finish acc b n r
    | (1, true, h) :: (0, true, n) :: ((0, false, _) :: _ as r)
      when List.length b >= 64 && (List.length b - 64) % 5 = 0 ->
      if not (cell h) then fail "high for %d cycles at the end" h;
      finish acc b n r
    | (_, true, n) :: r when cell n -> cells acc (0 :: b) r
    | (_, true, n) :: (_, true, m) :: r when half n && half m -> cells acc (1 :: b) r
    | (v, e, n) :: r ->
      fail "level %d driven %b for %d cycles" v e n;
      if List.is_empty r then List.rev acc else cells acc b r
    | [] ->
      fail "cut off";
      List.rev acc
  and finish acc b n r =
    if n < 40 then fail "low held for %d cycles" n;
    if n > 23 * 40 then fail "driven for %d cycles after the end" n;
    let b = List.rev b in
    let pre, rest = List.split_n b 64 in
    if not (List.equal Int.equal pre preamble) then fail "preamble";
    if List.length rest % 5 <> 0 then fail "%d bits after the preamble" (List.length rest);
    let syms =
      List.chunks_of rest ~length:5
      |> List.map ~f:(List.foldi ~init:0 ~f:(fun i a x -> a lor (x lsl i)))
    in
    idle (syms :: acc) r
  in
  let fs = idle [] runs in
  fs, !err
;;

let mark syms = List.mapi syms ~f:(fun i b -> b, i = List.length syms - 1)
let messages = [ packet ctrl; packet caps; hard_reset; packet long ]

let run_tx ?(host = P.tx_host) ?(msgs = messages) ?(ui = 133) spec =
  let cycles =
    List.sum (module Int) msgs ~f:(fun m -> ((64 + (5 * List.length m)) * ui) + 1500) + 2000
  in
  let trace, _ = drive ~host spec ~device ~tx:(List.concat_map msgs ~f:mark) ~cycles in
  match decode trace with
  | _, Some e -> Some e
  | got, None -> if List.equal (List.equal Int.equal) got msgs then None else Some "wrong symbols"
;;

let%expect_test "Drive: messages of 2, 6 and 30 bytes and a hard reset" =
  Stdio.printf "%s\n" (Option.value (run_tx (P.tx ())) ~default:"ok");
  (* which messages end with a high trailing edge: both kinds are needed *)
  List.iter messages ~f:(fun m ->
    let ones = List.count (sym_bits m) ~f:(fun b -> b = 1) in
    (* the line starts low, 32 ones and 32 zeros of preamble, one more edge per one, and
       one edge per cell plus the trailing edge *)
    let edges = 64 + 32 + (5 * List.length m) + ones + 1 in
    Stdio.printf "%d symbols, trailing edge %s\n" (List.length m) (if edges % 2 = 1 then "high" else "low"));
  [%expect {|
    ok
    17 symbols, trailing edge low
    25 symbols, trailing edge high
    4 symbols, trailing edge high
    73 symbols, trailing edge low
    |}];
  let s = P.tx () in
  let run ?host spec = run_tx ?host ~msgs:[ packet ctrl; hard_reset ] spec in
  fault "62-bit preamble" (run ~host:{ P.tx_host with cnt_a = 31 } s);
  fault "4 bits a symbol" (run ~host:{ P.tx_host with cnt_b = 4 } s);
  fault "no middle edge in a 1 that starts high" (run (drop_edge s "bit" 1));
  fault "250 kbit/s" (run_tx ~ui:160 ~msgs:[ packet ctrl ] (P.tx ~ui:160 ()));
  fault "0.5 us low hold" (run (window s "tail" 0 19 19));
  fault "line released while high" (run (window (drop_edge s "tail" 0) "tail" 0 400 400));
  fault "20 us between frames" (run (P.tx ~gap:700 ()));
  [%expect {|
    fault: 62-bit preamble                                            caught: preamble
    fault: 4 bits a symbol                                            caught: 69 bits after the preamble
    fault: no middle edge in a 1 that starts high                     caught: wrong symbols
    fault: 250 kbit/s                                                 caught: level 1 driven true for 160 cycles
    fault: 0.5 us low hold                                            caught: low held for 20 cycles
    fault: line released while high                                   caught: driven for 15129 cycles after the end
    fault: 20 us between frames                                       caught: gap of 741 cycles
    |}]
;;

(* ---- Check ---- *)

(** Runs of (level, cycles) for a frame: each bit's cell, then the end of the line. *)
let bmc ?(ui = 133) ?(pre = preamble) syms =
  let h = ui / 2 in
  let level = ref 0 in
  let t n =
    level := 1 - !level;
    !level, n
  in
  let body =
    List.concat_map (pre @ sym_bits syms) ~f:(fun b ->
      if b = 0 then [ t ui ]
      else (
        let a = t h in
        [ a; t (ui - h) ]))
  in
  let tail = match t 0 with 1, _ -> [ 1, ui; 0, 60 ] | _ -> [ 0, 60 ] in
  body @ tail
;;

let gap = [ 0, 1100 ]
let mon w = check ~host:P.monitor_host (P.monitor ()) (gap @ w) ~after:1200

(** What the host does with the pushed symbols: frames end at a 0x00 (the monitor's mark);
    an SOP's first symbol reads 0x0C. Returns the payloads of frames that pass, else None. *)
let host_frames rx =
  let rec split cur = function
    | 0 :: r -> List.rev cur :: split [] r
    | s :: r -> split (s :: cur) r
    | [] -> if List.is_empty cur then [] else [ List.rev cur ]
  in
  List.map (List.filter (split [] rx) ~f:(Fn.non List.is_empty)) ~f:(fun f ->
    if List.equal Int.equal f hard_reset then Some [ -1 ]
    else (
      match f with
      | 0x0C :: a :: b :: c :: rest when List.equal Int.equal [ sync1; a; b; c ] sop ->
        (match List.rev rest with
         | e :: r when e = eop ->
           let nib s = Option.map (Array.findi table ~f:(fun _ x -> x = s)) ~f:fst in
           (match Option.all (List.map (List.rev r) ~f:nib) with
            | Some n when List.length n % 2 = 0 ->
              let bytes =
                List.chunks_of n ~length:2
                |> List.map ~f:(function [ l; h ] -> l lor (h lsl 4) | _ -> 0)
              in
              if crc_reg bytes = 0xC704DD7B then Some (List.drop_last_exn (List.drop_last_exn (List.drop_last_exn (List.drop_last_exn bytes)))) else None
            | _ -> None)
         | _ -> None)
      | _ -> None))
;;

let%expect_test "Check: good frames" =
  let w = List.concat_map messages ~f:(fun m -> bmc m @ gap) in
  let r = mon w in
  ok "frames"
    (List.equal (Option.equal (List.equal Int.equal)) (host_frames r.rx)
       [ Some ctrl; Some caps; Some [ -1 ]; Some long ]);
  Stdio.print_s [%sexp (r.violations : (string * string) list)];
  Stdio.print_s [%sexp ((mon (bmc (packet ctrl))).rx : int list)];
  (* 330 to 270 kbit/s, the limits of Table 5.9 *)
  List.iter [ 121; 122; 148 ] ~f:(fun ui ->
    let r = mon (bmc ~ui (packet caps)) in
    Stdio.printf "ui %d: %s\n" ui
      (match host_frames r.rx, r.violations with [ Some p ], [] when List.equal Int.equal p caps -> "ok" | _ -> "fails"));
  [%expect {|
    ()
    (0 12 24 24 17 9 10 20 30 15 19 27 30 11 23 14 10 13 0)
    ui 121: ok
    ui 122: ok
    ui 148: ok
    |}]
;;

let%expect_test "Check: planted faults on CC" =
  let good = bmc (packet ctrl) in
  let edit k f = List.concat_mapi good ~f:(fun i s -> if i = k then f s else [ s ]) in
  let len n (v, _) = [ v, n ] in
  let v w = monitor_verdict (mon w) in
  ok "no violation without a fault" (Option.is_none (v good));
  fault "a 100-cycle interval" (v (edit 120 (len 100)));
  fault "a 1 us glitch" (v (edit 97 (fun (l, n) -> [ l, n; 1 - l, 40; l, n ])));
  fault "a 0 of 180 cycles in the preamble" (v (edit 30 (len 180)));
  fault "frame stops inside a symbol" (v (bmc (packet ctrl) |> fun w -> List.take w 130 @ [ 0, 1200 ]));
  fault "frame stops inside the preamble" (v (List.take good 47 @ [ 0, 1200 ]));
  fault "next frame after 15 us" (v (good @ [ 0, 600 ] @ good));
  fault "250 kbit/s" (v (bmc ~ui:160 (packet ctrl)));
  let wrong = List.mapi (packet ctrl) ~f:(fun i s -> if i = 5 then s lxor 4 else s) in
  let r = mon (bmc wrong) in
  fault "a symbol bit wrong (monitor alone)" (monitor_verdict r);
  fault "a symbol bit wrong (host's 4b5b and CRC)"
    (match host_frames r.rx with [ Some _ ] -> None | _ -> Some "frame rejected");
  fault "48-bit preamble" (v (bmc ~pre:(List.take preamble 48) (packet ctrl)));
  let cut = List.drop_last_exn (packet ctrl) in
  fault "no EOP (monitor alone)" (v (bmc cut));
  fault "no EOP (host)"
    (match host_frames (mon (bmc cut)).rx with [ Some _ ] -> None | _ -> Some "frame rejected");
  let r = mon (edit 120 (len 100) @ [ 0, 1200 ] @ bmc (packet caps)) in
  ok "recovers" (List.exists (host_frames r.rx) ~f:(Option.equal (List.equal Int.equal) (Some caps)));
  [%expect {|
    fault: a 100-cycle interval                                       caught: UNEXPECTED in bit1
    fault: a 1 us glitch                                              caught: UNEXPECTED in bit1
    fault: a 0 of 180 cycles in the preamble                          caught: TIMEOUT in o1
    fault: frame stops inside a symbol                                caught: TIMEOUT in half0
    fault: frame stops inside the preamble                            caught: TIMEOUT in m0
    fault: next frame after 15 us                                     caught: UNEXPECTED in gap
    fault: 250 kbit/s                                                 caught: TIMEOUT in first
    fault: a symbol bit wrong (monitor alone)                         NOT CAUGHT
    fault: a symbol bit wrong (host's 4b5b and CRC)                   caught: frame rejected
    fault: 48-bit preamble                                            NOT CAUGHT
    fault: no EOP (monitor alone)                                     NOT CAUGHT
    fault: no EOP (host)                                              caught: frame rejected
    |}]
;;
