(** SAE J1850 VPW, held-out round 3. SAE J1850 itself is not public, so the oracle is from
    two documents that restate it: Motorola S12BDLC Block Guide V01.03 (symbols: Figure 4-2
    and 4.1.2; transmit limits: Table 4-1; receive limits: Table 4-3) and AUTOSAR
    SWS CRC Library R22-11, Table 7.2 (CRC-8 results for given bytes; residue C4). *)

open! Base
open Spex
open Hr3
module P = Protocols.J1850_vpw

(** Cycles per microsecond. 40 is the chip's clock; the fault runs use 5 (a frame at 40 is a
    quarter of a million cycles), with the spec built for the same rate. *)
let rate = ref 40

let at_rate r f =
  let old = !rate in
  rate := r;
  Exn.protect ~f ~finally:(fun () -> rate := old)
;;

let crc8_raw bytes =
  List.fold bytes ~init:0xFF ~f:(fun c b ->
    Fn.apply_n_times ~n:8
      (fun c -> if c land 0x80 <> 0 then (c lsl 1) lxor 0x11D else c lsl 1)
      (c lxor b))
;;

let crc8 b = crc8_raw b lxor 0xFF

(** (active, microseconds) after SOF, MSB first; bits alternate passive and active. *)
let symbols bytes =
  let bits = List.concat_map bytes ~f:(fun b -> List.init 8 ~f:(fun i -> (b lsr (7 - i)) land 1)) in
  (1, 200)
  :: List.mapi bits ~f:(fun i b ->
    if i % 2 = 0 then 0, (if b = 1 then 128 else 64) else 1, if b = 1 then 64 else 128)
;;

let frame data = data @ [ crc8 data ]

let%expect_test "oracle against published values" =
  List.iter
    [ [ 0; 0; 0; 0 ], 0x59
    ; [ 0xF2; 0x01; 0x83 ], 0x37
    ; [ 0x0F; 0xAA; 0x00; 0x55 ], 0x79
    ; [ 0x00; 0xFF; 0x55; 0x11 ], 0xB8
    ; [ 0x33; 0x22; 0x55; 0xAA; 0xBB; 0xCC; 0xDD; 0xEE; 0xFF ], 0xCB
    ; [ 0x92; 0x6B; 0x55 ], 0x8C
    ; [ 0xFF; 0xFF; 0xFF; 0xFF ], 0x74
    ]
    ~f:(fun (b, want) ->
      ok "crc" (crc8 b = want);
      ok "residue" (crc8_raw (frame b) = 0xC4));
  (* the definition of the bits (4.1.2): 0 = passive 64 or active 128, 1 = passive 128 or
     active 64; every byte starts passive *)
  Stdio.print_s [%sexp (symbols [ 0b00110101 ] : (int * int) list)];
  [%expect {| ((1 200) (0 64) (1 128) (0 128) (1 64) (0 64) (1 64) (0 64) (1 64)) |}]
;;

(* ---- receiver with the transmitter limits of Table 4-1 ---- *)

(** Frames seen on the bus: levels and lengths in cycles, split at the gaps between frames. *)
let decode (trace : sample array) =
  let err = ref None in
  let fail fmt = Printf.ksprintf (fun s -> if Option.is_none !err then err := Some s) fmt in
  let runs =
    Array.to_list trace
    |> List.map ~f:(fun x -> x.pins land 1)
    |> List.group ~break:( <> )
    |> List.map ~f:(fun l -> List.hd_exn l, List.length l)
  in
  let near len nom = len >= (nom - 2) * !rate && len <= (nom + 2) * !rate in
  let finish bits acc =
    if List.length bits % 8 <> 0 then fail "%d bits" (List.length bits);
    let bytes =
      List.chunks_of (List.rev bits) ~length:8
      |> List.map ~f:(List.fold ~init:0 ~f:(fun a b -> (a * 2) + b))
    in
    if crc8_raw bytes <> 0xC4 then fail "CRC";
    bytes :: acc
  in
  let rec idle acc = function
    | (0, len) :: rest ->
      if len < 298 * !rate && not (List.is_empty acc) then fail "gap of %d us" (len / !rate);
      sof acc rest
    | r -> sof acc r
  and sof acc = function
    | (1, len) :: rest ->
      if not (near len 200) then fail "SOF of %d us" (len / !rate);
      bits acc [] rest
    | _ -> List.rev acc
  and bits acc b = function
    | (0, len) :: rest when len > 238 * !rate -> idle (finish b acc) ((0, len) :: rest)
    | (v, len) :: rest ->
      let s = near len 64
      and l = near len 128 in
      if not (s || l) then fail "symbol of %d us" (len / !rate);
      bits acc ((if Bool.( = ) (v = 0) l then 1 else 0) :: b) rest
    | [] ->
      fail "cut off";
      List.rev acc
  in
  let fs = idle [] runs in
  fs, !err
;;

let mark bytes = List.mapi bytes ~f:(fun i b -> b, i = List.length bytes - 1)

(** The bus: high if the engine or [other] drives it, pulled down otherwise. *)
let bus ?(other = fun ~cycle:_ ~level:_ -> 0) () =
  let cycle = ref 0
  and level = ref 0 in
  fun ~out ~oe ->
    Int.incr cycle;
    let mine = out land oe land 1 in
    let v = mine lor other ~cycle:!cycle ~level:!level in
    level := v;
    v
;;

let f1 = frame [ 0x68; 0x6A; 0xF1; 0x01; 0x00 ]
let f2 = frame [ 0xFF; 0x00; 0xA5; 0x5A ]
let f3 = frame (List.init 11 ~f:(fun i -> i * 37 land 0xFF)) (* 12 bytes, the longest *)

let time frames =
  List.sum (module Int) frames ~f:(fun f ->
    (List.sum (module Int) (symbols f) ~f:snd + 320) * !rate)
  + (400 * !rate)
;;

let run_tx ?(frames = [ f1; f2; f3 ]) spec =
  let trace, _ =
    drive spec ~device:(bus ()) ~tx:(List.concat_map frames ~f:mark) ~cycles:(time frames)
  in
  match decode trace with
  | _, Some e -> Some e
  | got, None -> if List.equal (List.equal Int.equal) got frames then None else Some "wrong bytes"
;;

let%expect_test "Drive: three frames back to back" =
  let show name frames =
    Stdio.printf "%s: %s\n" name (Option.value (run_tx ~frames (P.tx ~per_us:!rate ())) ~default:"ok")
  in
  show "40 cycles a microsecond, one frame" [ frame [ 0x5A ] ];
  at_rate 5 @@ fun () ->
  show "5 cycles a microsecond, three frames" [ f1; f2; f3 ];
  [%expect {|
    40 cycles a microsecond, one frame: ok
    5 cycles a microsecond, three frames: ok
    |}];
  let s = P.tx ~per_us:!rate () in
  let run = run_tx ~frames:[ f2; frame [ 0x5A ] ] in
  fault "SOF of 160 us" (run (window s "sof" 0 (160 * !rate) (160 * !rate)));
  fault "active 1 as long as an active 0"
    (run (window s "active" 0 ((128 * !rate) - 1) ((128 * !rate) - 1)));
  fault "LSB first" (run (action s "next" 2 (Spec.tx Layout.Tx_op.load)));
  fault "150 us between frames" (run (window s "idle" 1 (150 * !rate) 0xFFFF));
  fault "passive 0 of 68 us" (run (window s "passive0" 1 (68 * !rate) (68 * !rate)));
  fault "no look at the frame-end mark" (run (drop_edge s "next" 0));
  [%expect {|
    fault: SOF of 160 us                                              caught: SOF of 160 us
    fault: active 1 as long as an active 0                            caught: CRC
    fault: LSB first                                                  caught: CRC
    fault: 150 us between frames                                      caught: symbol of 150 us
    fault: passive 0 of 68 us                                         caught: symbol of 68 us
    fault: no look at the frame-end mark                              caught: CRC
    |}]
;;

(** Another node that starts its frame [delay] cycles after the engine's SOF and then times
    its own symbols at [speed] per mille, releasing and driving the same wire. It gives up
    when it finds the bus active in its passive time (it lost). *)
let contender ?(delay = 10) ?(speed = 1000) bytes =
  let syms = ref (symbols bytes)
  and state = ref `Idle
  and lost = ref false in
  let len u = u * !rate * 1000 / speed in
  let f ~cycle ~level =
    match !state with
    | `Idle ->
      if level = 1 then state := `Wait (cycle + delay);
      0
    | `Wait c ->
      if cycle >= c
      then (
        match !syms with
        | (v, u) :: r ->
          syms := r;
          state := `Sym (v, cycle, len u)
        | [] -> state := `Done);
      0
    | `Done -> 0
    | `Sym (v, t0, l) ->
      let dt = cycle - t0 in
      (* passive: the bus must have fallen after 20 us; from 32 us before... an edge close
         to the end of the symbol is the other node sending the same bit *)
      if v = 0 && level = 1 && dt > 20 * !rate && dt < l - (20 * !rate)
      then (
        lost := true;
        state := `Done;
        0)
      else if dt >= l || (v = 0 && level = 1 && dt > 20 * !rate)
      then (
        match !syms with
        | (v, u) :: r ->
          syms := r;
          state := `Sym (v, cycle, len u);
          v
        | [] ->
          state := `Done;
          0)
      else v
  in
  f, lost
;;

(** Both nodes send; what is on the bus, with the receive limits of Table 4-3 (the monitor
    spec is not used). *)
let arbitrate ?speed spec mine theirs =
  let other, lost = contender ?speed theirs in
  let trace, t = drive spec ~device:(bus ~other ()) ~tx:(mark mine) ~cycles:(time [ theirs ] + (100 * !rate)) in
  let runs =
    Array.to_list trace
    |> List.map ~f:(fun x -> x.pins land 1)
    |> List.group ~break:( <> )
    |> List.map ~f:(fun l -> List.hd_exn l, List.length l / !rate)
  in
  let rec skip = function (0, _) :: r -> skip r | (_, sof) :: r when sof >= 164 && sof < 240 -> Some r | _ -> None in
  let rec bits acc = function
    | (v, l) :: r ->
      if v = 0 && l >= 164 then Some (List.rev acc)
      else if l < 32 || l >= 164 then None
      else bits ((if Bool.( = ) (v = 0) (l >= 96) then 1 else 0) :: acc) r
    | [] -> None
  in
  let bytes =
    Option.bind (skip runs) ~f:(bits [])
    |> Option.map ~f:(fun b ->
      List.chunks_of b ~length:8 |> List.map ~f:(List.fold ~init:0 ~f:(fun a b -> (a * 2) + b)))
  in
  let irq = H.getb t.o.status.irq in
  let who =
    match bytes with
    | Some b when List.equal Int.equal b mine -> "mine"
    | Some b when List.equal Int.equal b theirs -> "theirs"
    | Some _ -> "a third frame"
    | None -> "garbage"
  in
  who, irq, !lost
;;

let%expect_test "Drive: arbitration (0 wins over 1)" =
  at_rate 5 @@ fun () ->
  let lo = frame [ 0x08; 0x11; 0x22 ]
  and hi = frame [ 0x48; 0x11; 0x22 ] in
  let lo2 = frame [ 0x08; 0x11; 0x20 ] in
  let show name ?speed mine theirs =
    let who, irq, other_lost = arbitrate ?speed (P.tx ~per_us:!rate ()) mine theirs in
    Stdio.printf "%-36s on the bus: %s, engine's IRQ %b, other node lost %b\n" name who irq other_lost
  in
  show "engine higher priority" lo hi;
  show "engine lower priority" hi lo;
  show "differ in byte 3" lo lo2;
  let hi7 = frame [ 0x88; 0x11; 0x22 ] in
  show "differ in bit 7, a passive one" hi7 lo;
  show "same, the other node 1% fast" ~speed:1010 hi lo;
  show "other wins, 1% slow" ~speed:990 hi lo;
  [%expect {|
    engine higher priority               on the bus: mine, engine's IRQ false, other node lost true
    engine lower priority                on the bus: theirs, engine's IRQ true, other node lost false
    differ in byte 3                     on the bus: theirs, engine's IRQ true, other node lost false
    differ in bit 7, a passive one       on the bus: theirs, engine's IRQ true, other node lost false
    same, the other node 1% fast         on the bus: theirs, engine's IRQ true, other node lost false
    other wins, 1% slow                  on the bus: theirs, engine's IRQ true, other node lost false
    |}];
  let v ?(mine = hi) spec =
    match arbitrate spec mine lo with
    | "theirs", true, _ -> None
    | who, irq, _ -> Some (Printf.sprintf "%s, IRQ %b" who irq)
  in
  fault "no arbitration in a passive 1" (v ~mine:hi7 (drop_edge (P.tx ~per_us:!rate ()) "passive1" 2));
  fault "no arbitration in a passive 0" (v (drop_edge (P.tx ~per_us:!rate ()) "passive0" 2));
  [%expect {|
    fault: no arbitration in a passive 1                              caught: a third frame, IRQ false
    fault: no arbitration in a passive 0                              caught: garbage, IRQ false
    |}]
;;

(* ---- Check ---- *)

let wave syms = List.map syms ~f:(fun (v, u) -> v, u * !rate)
let full f = symbols f @ [ 0, 320 ]
let mon syms = check (P.monitor ~per_us:!rate ()) (wave ((0, 260) :: syms)) ~after:10
let inv = List.map ~f:(fun b -> b lxor 0xFF)

let%expect_test "Check: good frames" =
  let fs = frame [ 0x5A ] in
  let r = mon (full fs) in
  ok "40 cycles a microsecond" (List.equal Int.equal (inv r.rx) fs && List.is_empty r.violations);
  at_rate 5 @@ fun () ->
  let all = [ f1; f2; f3; frame [ 0 ]; frame [ 0xFF ] ] in
  let r = mon (List.concat_map all ~f:full) in
  ok "bytes" (List.equal Int.equal (inv r.rx) (List.concat all));
  Stdio.print_s [%sexp (r.violations : (string * string) list)];
  (* the corners of Table 4-3 *)
  List.iter [ 32, 96, 164; 95, 163, 239 ] ~f:(fun (s, l, sof) ->
    let w = List.map (symbols f1) ~f:(fun (v, u) -> v, if u = 64 then s else if u = 128 then l else sof) in
    let r = mon (w @ [ 0, 320 ]) in
    Stdio.printf "short %d long %d SOF %d: %s\n" s l sof
      (if List.equal Int.equal (inv r.rx) f1 && List.is_empty r.violations then "ok" else "fails"));
  [%expect {|
    ()
    short 32 long 96 SOF 164: ok
    short 95 long 163 SOF 239: ok
    |}]
;;

let%expect_test "Check: planted faults on the bus" =
  at_rate 5 @@ fun () ->
  let edit k f = List.concat_mapi (full f1) ~f:(fun i s -> if i = k then f s else [ s ]) in
  let len u (v, _) = [ v, u ] in
  let v w = monitor_verdict (mon w) in
  ok "no violation without a fault" (Option.is_none (v (full f1)));
  fault "SOF of 140 us" (v (edit 0 (len 140)));
  fault "SOF of 250 us (a break)" (v (edit 0 (len 250)));
  fault "a 20 us symbol" (v (edit 9 (len 20)));
  fault "a 10 us glitch in a passive symbol" (v (edit 11 (fun (v, u) -> [ v, 30; 1 - v, 10; v, u - 40 ])));
  fault "an active symbol of 170 us" (v (edit 10 (len 170)));
  fault "frame ends after 12 bits" (v (List.take (symbols f1) 13 @ [ 0, 400 ]));
  fault "next frame 220 us after the last" (v (symbols f1 @ [ 0, 220 ] @ full f2));
  (* these two leave every symbol legal *)
  let flipped = List.mapi f1 ~f:(fun i b -> if i = 2 then b lxor 0x10 else b) in
  let r = mon (full flipped) in
  fault "a data bit wrong, symbols legal (monitor alone)" (monitor_verdict r);
  fault "a data bit wrong, symbols legal (host's CRC)"
    (if crc8_raw (inv r.rx) <> 0xC4 then Some "residue is not C4" else None);
  fault "a frame with no bytes (SOF, then end of data)" (v ([ 1, 200; 0, 320 ] @ full f1));
  (* after a fault the next frame is read *)
  let r = mon (edit 9 (len 20) @ full f2) in
  ok "recovers" (List.is_suffix (inv r.rx) ~suffix:f2 ~equal:Int.equal);
  [%expect {|
    fault: SOF of 140 us                                              caught: UNEXPECTED in sof
    fault: SOF of 250 us (a break)                                    caught: TIMEOUT in sof
    fault: a 20 us symbol                                             caught: UNEXPECTED in passive_first
    fault: a 10 us glitch in a passive symbol                         caught: UNEXPECTED in passive
    fault: an active symbol of 170 us                                 caught: TIMEOUT in active_long
    fault: frame ends after 12 bits                                   caught: TIMEOUT in passive_long
    fault: next frame 220 us after the last                           caught: UNEXPECTED in eod
    fault: a data bit wrong, symbols legal (monitor alone)            NOT CAUGHT
    fault: a data bit wrong, symbols legal (host's CRC)               caught: residue is not C4
    fault: a frame with no bytes (SOF, then end of data)              caught: TIMEOUT in passive_long
    |}]
;;
