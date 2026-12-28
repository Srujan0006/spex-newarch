(* KNX TP1 at logic level: held-out round 2 (2026-12-11).

   The oracle is written from the KNX TP1 physical and data link description, not from the
   specs. [Source: en.wikipedia.org/wiki/KNX, TP1 section, read 2026-12-11]: 9600 bit/s,
   asynchronous and character oriented. [Memory, KNX System Specifications 3/2/2 and
   transceiver datasheets, not re-read]: a logical 0 is an active pulse of 35 us at the
   start of its bit (the transceiver's receive output is low during it), a logical 1 is
   no pulse; a character is a start bit (0), 8 data bits LSB first, an even parity bit and
   a stop bit (1), and characters of one telegram follow each other with 2 bit times of
   pause (13 bit times per character); a telegram's last octet is the check octet, the
   inverted XOR of the others; before a new telegram the bus is idle for 50 bit times.
   The oracle allows each pulse 35 +/- 10 us and each fall +/- 3 us of its nominal time
   (the start bit's fall plus k bit times).

   Time scale: u = 8 cycles per us (an 8 MHz engine, or the 40 MHz chip at every time 5
   times shorter); bit = 833 cycles (9603.8 bit/s), pulse 280 cycles. *)
open! Base
open! Stdio
open Spex
module H = Harness

let u = 8
let n = 833
let p = 35 * u
let txp = 0
let rxp = 1
let bit_us = 1e6 /. 9600.

(* ---- oracle: characters from a trace of the receive line (low = pulse) ---- *)
let decode (levels : int array) =
  let len = Array.length levels in
  let cyc us = Float.(to_int (round_nearest (us * of_int u))) in
  let tol = cyc 3. in
  let falls = ref [] in
  Array.iteri levels ~f:(fun i v -> if i > 0 && v = 0 && levels.(i - 1) = 1 then falls := i :: !falls);
  let falls = List.rev !falls in
  let errs = ref [] and chars = ref [] in
  let err fmt = Printf.ksprintf (fun s -> errs := s :: !errs) fmt in
  let low_len i =
    let j = ref i in
    while !j < len && levels.(!j) = 0 do Int.incr j done;
    !j - i
  in
  let rec go last = function
    | [] -> ()
    | s :: rest ->
      (match last with
       | Some l when Float.(<) (Float.of_int (s - l)) ((13. *. bit_us *. Float.of_int u) -. Float.of_int tol) ->
         err "character at %d only %.2f bits after the last" s (Float.of_int (s - l) /. (bit_us *. Float.of_int u))
       | _ -> ());
      let nominal k = s + cyc (Float.of_int k *. bit_us) in
      let bits = Array.create ~len:11 1 in
      let rest = ref rest in
      for k = 0 to 10 do
        let lo_ = nominal k - tol and hi_ = nominal k + tol in
        let f = if k = 0 then Some s else List.find !rest ~f:(fun f -> f >= lo_ && f <= hi_) in
        (* a fall between bits *)
        (match !rest with
         | f' :: _ when k > 0 && f' < lo_ -> err "fall at %d between bits (character at %d)" f' s
         | _ -> ());
        rest := List.filter !rest ~f:(fun f' -> f' > hi_);
        match f with
        | Some f ->
          bits.(k) <- 0;
          let w = Float.of_int (low_len f) /. Float.of_int u in
          if Float.(abs (w - 35.) > 10.) then err "pulse of %.2f us at %d" w f
        | None -> ()
      done;
      if bits.(0) <> 0 then err "no start bit at %d" s;
      if bits.(10) <> 1 then err "stop bit 0 in the character at %d" s;
      let byte = List.foldi (List.init 8 ~f:(fun i -> bits.(i + 1))) ~init:0 ~f:(fun i a b -> a lor (b lsl i)) in
      let ones = List.count (List.init 9 ~f:(fun i -> bits.(i + 1))) ~f:(fun b -> b = 1) in
      if ones % 2 <> 0 then err "parity error in the character at %d" s;
      chars := (s, byte) :: !chars;
      go (Some s) !rest
  in
  go None falls;
  List.rev !chars, List.rev !errs
;;

(* telegrams: characters closer than 50 bit times belong to one; check octet *)
let telegrams chars =
  let gap = Float.to_int (20. *. bit_us *. Float.of_int u) in
  List.group chars ~break:(fun (a, _) (b, _) -> b - a > gap)
  |> List.map ~f:(fun t ->
    let bytes = List.map t ~f:snd in
    let body = List.drop_last_exn bytes and cs = List.last_exn bytes in
    let x = List.fold body ~init:0 ~f:( lxor ) in
    fst (List.hd_exn t), bytes, cs = lnot x land 0xFF)
;;

let with_check bytes = bytes @ [ lnot (List.fold bytes ~init:0 ~f:( lxor )) land 0xFF ]
let t1 = with_check [ 0xBC; 0x11; 0x01; 0x09; 0x01; 0xE1; 0x00; 0x81 ]
let t2 = with_check [ 0xBC; 0x11; 0x02; 0x0A; 0x05; 0xE1; 0x00; 0x80 ]
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

let run_tx ?(label = "") spec =
  let levels = ref [] in
  let r =
    Hr2.drive spec ~cycles:(300 * n)
      ~setup:(fun t ->
        H.feed ~frame:true t t1;
        H.feed ~frame:true t t2)
      ~device:(fun ~cycle:_ ~out ~oe ->
        let tx = H.pin_level ~out ~oe txp in
        levels := tx :: !levels;
        (H.pullups ~out ~oe land lnot (1 lsl rxp)) lor (tx lsl rxp))
  in
  let chars, errs = decode (Array.of_list (List.rev !levels)) in
  List.iter (telegrams chars) ~f:(fun (at, bytes, ok) ->
    printf "%stelegram at %d: %s%s\n" label at (hex bytes) (if ok then "" else " (check octet wrong)"));
  let starts = List.map chars ~f:fst in
  (match List.zip_exn (List.drop_last_exn starts) (List.tl_exn starts) with
   | spacing ->
     let bits = List.map spacing ~f:(fun (a, b) -> Float.of_int (b - a) /. (bit_us *. Float.of_int u)) in
     printf "%scharacter spacing (bits): %s\n" label
       (String.concat ~sep:" " (List.map (List.dedup_and_sort bits ~compare:Float.compare) ~f:(Printf.sprintf "%.2f")))
   | exception _ -> ());
  (* one line per kind of oracle error: the first, and how many *)
  let kind e = String.concat ~sep:" " (List.take (String.split e ~on:' ') 2) in
  List.iter (List.group errs ~break:(fun a b -> not (String.equal (kind a) (kind b))) |> List.dedup_and_sort ~compare:(fun a b -> String.compare (kind (List.hd_exn a)) (kind (List.hd_exn b))))
    ~f:(fun g -> printf "%soracle: %s (%d like it)\n" label (List.hd_exn g) (List.count errs ~f:(fun e -> String.equal (kind e) (kind (List.hd_exn g)))));
  Hr2.print_viols r
;;

let tx () = Protocols.knx_tx ~tx:txp ~rx:rxp ~n ~p ~m:(p / 2) ~idle_bits:50 ()

let%expect_test "KNX TP1 transmitter (Drive): two telegrams" =
  run_tx (tx ());
  [%expect {|
    telegram at 4: bc 11 01 09 01 e1 00 81 3b
    telegram at 139117: bc 11 02 0a 05 e1 00 80 3e
    character spacing (bits): 12.99 62.98
    violations: none
    |}]
;;

let%expect_test "KNX TP1 transmitter: planted faults" =
  (* 1. odd parity *)
  run_tx ~label:"[odd parity] " (Hr2.edit (tx ()) "hi_ph" 0 (fun e -> { e with guard = { e.guard with flag_inv = true } }));
  (* 2. a 50 us pulse *)
  run_tx ~label:"[50 us] " (Protocols.knx_tx ~tx:txp ~rx:rxp ~n ~p:(50 * u) ~m:(p / 2) ~idle_bits:50 ());
  (* 3. 9000 bit/s *)
  run_tx ~label:"[9000 bit/s] " (Protocols.knx_tx ~tx:txp ~rx:rxp ~n:889 ~p ~m:(p / 2) ~idle_bits:50 ());
  (* 4. 1 bit of spacing (12 bits per character) *)
  let s = tx () in
  let s = List.fold [ 0; 1; 2 ] ~init:s ~f:(fun s k -> Hr2.edit s "tail" k (Hr2.win ((12 * n) - 1) ((12 * n) - 1))) in
  run_tx ~label:"[12 bits] " s;
  [%expect {|
    [odd parity] telegram at 4: bc 11 01 09 01 e1 00 81 3b
    [odd parity] telegram at 139117: bc 11 02 0a 05 e1 00 80 3e
    [odd parity] character spacing (bits): 12.99 62.98
    [odd parity] oracle: parity error in the character at 4 (18 like it)
    violations: none
    [50 us] telegram at 4: bc 11 01 09 01 e1 00 81 3b
    [50 us] telegram at 139117: bc 11 02 0a 05 e1 00 80 3e
    [50 us] character spacing (bits): 12.99 62.98
    [50 us] oracle: pulse of 50.00 us at 4 (128 like it)
    violations: none
    [9000 bit/s] telegram at 4: ff ff ff ff ff ff ff ff ff
    [9000 bit/s] telegram at 148469: ff ff ff ff ff ff ff ff ff
    [9000 bit/s] character spacing (bits): 13.87 67.21
    [9000 bit/s] oracle: fall at 241814 between bits (character at 240925) (110 like it)
    [9000 bit/s] oracle: parity error in the character at 240925 (18 like it)
    violations: none
    [12 bits] telegram at 4: bc 11 01 09 01 e1 00 81 3b
    [12 bits] telegram at 131621: bc 11 02 0a 05 e1 00 80 3e
    [12 bits] character spacing (bits): 12.00 61.98
    [12 bits] oracle: character at 10000 only 12.00 bits after the last (16 like it)
    violations: none
    |}]
;;

(* ---- Check: characters as the oracle's description makes them, with faults ---- *)
type fault =
  | Parity
  | Pulse of int (** us *)
  | Late of int * int (** bit, us *)

let char_wave ?(spacing = 13) ?fault byte =
  let c us = Float.(to_int (round_nearest (us * of_int u))) in
  let bits =
    let d = List.init 8 ~f:(fun i -> (byte lsr i) land 1) in
    let par = List.fold d ~init:0 ~f:( lxor ) in
    let par = match fault with Some Parity -> 1 - par | _ -> par in
    (0 :: d) @ [ par; 1 ]
  in
  let w = Array.create ~len:(c (Float.of_int spacing *. bit_us)) 1 in
  List.iteri bits ~f:(fun k b ->
    if b = 0
    then (
      let off = match fault with Some (Late (j, us)) when j = k -> c (Float.of_int us) | _ -> 0 in
      let width = match fault with Some (Pulse us) when k = 3 -> c (Float.of_int us) | _ -> c 35. in
      let s = c (Float.of_int k *. bit_us) + off in
      Array.fill w ~pos:s ~len:width 0));
  Array.to_list w
;;

let idle bits = List.init (Float.to_int (Float.of_int bits *. bit_us *. Float.of_int u)) ~f:(fun _ -> 1)
let wave parts = Array.of_list (idle 60 @ List.concat parts @ idle 10) |> Array.map ~f:(fun v -> (v lsl rxp) lor 0xFD)
let monitor () = Protocols.knx_monitor ~rx:rxp ~n ~pmin:(25 * u) ~pmax:(45 * u) ~tol:(6 * u) ()

let run_check ?label parts =
  let r = Hr2.check (monitor ()) (wave parts) in
  Option.iter label ~f:(printf "%s: ");
  printf "RX %s\n" (hex r.rx);
  Hr2.print_viols r
;;

let%expect_test "KNX TP1 monitor (Check): a clean telegram" =
  run_check [ List.concat_map t1 ~f:(fun b -> char_wave b) ];
  [%expect {|
    RX bc 11 01 09 01 e1 00 81 3b
    violations: none
    |}]
;;

let%expect_test "KNX TP1 monitor: planted bus faults" =
  let tel f = List.concat (List.mapi t1 ~f:(fun i b -> f i b)) in
  run_check ~label:"parity" [ tel (fun i b -> if i = 2 then char_wave ~fault:Parity b else char_wave b) ];
  run_check ~label:"60 us pulse" [ tel (fun i b -> if i = 1 then char_wave ~fault:(Pulse 60) b else char_wave b) ];
  run_check ~label:"bit 20 us late" [ tel (fun i b -> if i = 4 then char_wave ~fault:(Late (4, 20)) 0x00 else char_wave b) ];
  run_check ~label:"12-bit spacing" [ tel (fun i b -> if i = 5 then char_wave ~spacing:12 b else char_wave b) ];
  [%expect {|
    parity: RX bc 11 01 09 01 e1 00 81 3b
    violation: TIMEOUT at perr, t=79454
    60 us pulse: RX bc 01 09 01 e1 00 81 3b
    violation: TIMEOUT at bad_pulse, t=63702
    bit 20 us late: RX bc 11 01 09 e1 00 81 3b
    violation: TIMEOUT at bad_bit, t=96833
    12-bit spacing: RX bc 11 01 09 01 e1 00 81 3b
    violation: TIMEOUT at bad_stop, t=114173
    |}]
;;
