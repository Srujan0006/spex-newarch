(* UART with a parity bit, 8E1 and 8O1, on data flag 6 (the parity of rx_sr; 2026-12-05).
   The oracle is the asynchronous serial frame, written from the standard framing and
   not from the specs: idle high, a start bit (0), 8 data bits LSB first, a parity bit
   that makes the number of ones in data + parity even (E) or odd (O), a stop bit (1);
   a receiver finds the start bit's falling edge and samples each bit at its centre
   [Memory: common asynchronous framing, as in EIA/TIA-232 UARTs; not re-read]. *)

open! Base
open! Stdio
open Spex
module H = Harness

let pin = 0
let n = 32
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let par ~odd b = (Int.popcount b + if odd then 1 else 0) land 1

(* ---- the oracle receiver: decodes the line, one level per cycle ---- *)
let decode ~odd levels =
  let a = Array.of_list levels in
  let len = Array.length a in
  let out = ref [] in
  let i = ref 1 in
  while !i < len do
    if a.(!i - 1) = 1 && a.(!i) = 0 && !i + (10 * n) + (n / 2) < len
    then (
      let at k = a.(!i + (k * n) + (n / 2)) in
      let b = List.fold (List.init 8 ~f:(fun k -> k)) ~init:0 ~f:(fun acc k -> acc lor (at (k + 1) lsl k)) in
      out
      := Printf.sprintf
           "%02x%s%s%s"
           b
           (if at 0 = 0 then "" else " START BAD")
           (if at 9 = par ~odd b then "" else " PARITY BAD")
           (if at 10 = 1 then "" else " STOP BAD")
         :: !out;
      i := !i + (10 * n) + (n / 2))
    else Int.incr i
  done;
  List.rev !out
;;

let%expect_test "UART 8E1 / 8O1 transmitter (Drive): parity from flag 6" =
  List.iter [ false; true ] ~f:(fun odd ->
    let t = H.create () in
    H.load t (Protocols.uart_tx_parity ~odd ~pin ~n);
    let levels = ref [] in
    t.device
    <- (fun ~out ~oe ->
         levels := H.pin_level ~out ~oe pin :: !levels;
         H.pullups ~out ~oe);
    H.start t ();
    let bytes = [ 0x00; 0x01; 0x7F; 0x80; 0xA5; 0xFF ] in
    H.push_tx t bytes;
    H.cycles t (List.length bytes * 12 * n);
    let lv = List.rev !levels in
    (* every run of equal levels inside the frames is a whole number of bits; the idle line before and after is not a run
       of bits (its end is where the test stops) *)
    let runs =
      List.group lv ~break:( <> ) |> List.map ~f:List.length |> List.filter ~f:(fun r -> r < 20 * n)
    in
    printf
      "%s: %s; runs whole bits: %b\n"
      (if odd then "8O1" else "8E1")
      (String.concat ~sep:", " (decode ~odd lv))
      (List.for_all (List.drop_last_exn (List.drop runs 1)) ~f:(fun r -> r % n = 0)));
  [%expect {|
    8E1: 00, 01, 7f, 80, a5, ff; runs whole bits: true
    8O1: 00, 01, 7f, 80, a5, ff; runs whole bits: true
    |}]
;;

(* ---- receive: the testbench sends frames ---- *)
let frame ?(flip_parity = false) ?(stop = 1) ~odd b =
  let p = par ~odd b lxor if flip_parity then 1 else 0 in
  let bits = (0 :: List.init 8 ~f:(fun k -> (b lsr k) land 1)) @ [ p; stop; 1 ] in
  List.concat_map bits ~f:(fun v -> List.init n ~f:(fun _ -> v))
;;

let rx_run ~role ~odd frames =
  let t = H.create () in
  let spec = Protocols.uart_rx_parity ~odd ~pin ~n in
  H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.start t ~role ();
  let w = ref (List.init (4 * n) ~f:(fun _ -> 1) @ List.concat frames @ List.init (4 * n) ~f:(fun _ -> 1)) in
  let t0 = t.cycle in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       match !w with
       | x :: rest ->
         w := rest;
         0xFE lor x
       | [] -> 0xFF);
  H.cycles t (List.length !w + 50);
  printf "RX [%s]\n" (hex (H.drain_rx t));
  List.iter (H.drain_vlog t) ~f:(fun v ->
    printf "  %s at line cycle %d in %s\n" (H.kind_name v.kind) (v.ts - t0) (List.nth_exn spec.locs v.loc).name);
  printf "  engine drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
;;

let%expect_test "UART 8E1 / 8O1 receiver (Drive) and monitor (Check): parity and framing errors" =
  let bytes = [ 0x00; 0x01; 0x7F; 0x80; 0xA5; 0xFF ] in
  rx_run ~role:Layout.Role.drive ~odd:false (List.map bytes ~f:(frame ~odd:false));
  rx_run ~role:Layout.Role.drive ~odd:true (List.map bytes ~f:(frame ~odd:true));
  rx_run ~role:Layout.Role.check ~odd:false [ frame ~odd:false 0x31; frame ~flip_parity:true ~odd:false 0x32; frame ~odd:false 0x33 ];
  rx_run ~role:Layout.Role.check ~odd:true [ frame ~odd:true 0x31; frame ~flip_parity:true ~odd:true 0x32; frame ~odd:true 0x33 ];
  rx_run ~role:Layout.Role.check ~odd:false [ frame ~odd:false 0x31; frame ~stop:0 ~odd:false 0x32; frame ~odd:false 0x33 ];
  (* frame 2 starts at 4n + 12n; its parity centre is 9.5 bits in, its stop centre 10.5.
     The parity TIMEOUT comes 6 cycles after the synchronised centre: the "par" fetch (5)
     and its bound, the first EVAL cycle; the stop TIMEOUT 1 cycle after its centre *)
  let f2 = (4 * n) + (12 * n) in
  printf
    "parity centre %d (+2 synchroniser %d), stop centre %d (+2 %d)\n"
    (f2 + (9 * n) + (n / 2))
    (f2 + (9 * n) + (n / 2) + 2)
    (f2 + (10 * n) + (n / 2))
    (f2 + (10 * n) + (n / 2) + 2);
  [%expect {|
    RX [00 01 7f 80 a5 ff]
      engine drove the pins: false
    RX [00 01 7f 80 a5 ff]
      engine drove the pins: false
    RX [31 33]
      TIMEOUT at line cycle 824 in par
      engine drove the pins: false
    RX [31 33]
      TIMEOUT at line cycle 824 in par
      engine drove the pins: false
    RX [31 33]
      TIMEOUT at line cycle 851 in stop
      engine drove the pins: false
    parity centre 816 (+2 synchroniser 818), stop centre 848 (+2 850)
    |}]
;;

let%expect_test "UART parity spec sizes and compiler warnings" =
  List.iter
    [ Protocols.uart_tx_parity ~odd:false ~pin ~n; Protocols.uart_rx_parity ~odd:true ~pin ~n ]
    ~f:(fun (s : Spec.t) ->
      printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    uart_tx_8e1: 5 locations, warnings []
    uart_rx_8o1: 5 locations, warnings []
    |}]
;;
