(** Stress runs of the drawn protocols that passed. The Drive specs of d_<pick>.ml wait for a shortest time and have no longest one, so nothing in them can be
    stressed. Here each Drive spec is taken as it is, at its shortest times, and every time gets a longest one that the pick's source still allows, or a multiple
    where it has no limit. Then the chip sends at the earliest moment of every window, at the latest, and at random ones. Each run is judged by the model of the
    other side (written from the source) and, as a recorded wave, by the pick's Check spec, which must log nothing and give the host the right bytes.
    The coverage counters of the chip say which edges were used and how near to both ends of its window each one fired. aud is left out (its result is
    PARTIAL). Nothing here changes a spec or a result of the draw. *)

open! Base
open! Stdio
open Spex
open Dkit

(** [hi loc lo] is the longest time for an edge of [loc] whose shortest is [lo], both as clock values; None leaves the edge alone. *)
let widen ~hi ~mode (s : Spec.t) =
  { s with
    locs =
      List.map s.locs ~f:(fun (l : Spec.loc) ->
        { l with
          edges =
            List.map l.edges ~f:(fun (e : Spec.edge) ->
              match if e.guard.changed = 0 && e.guard.lo > 0 then hi l.name e.guard.lo else None with
              | Some h -> { e with guard = { e.guard with hi = h }; stress = mode }
              | None -> e)
        })
  }
;;

type outcome =
  { model_ok : bool
  ; check_ok : bool
  ; note : string
  ; edges : (string * int * int * int * int * int * int) list (** location, edge, lo, hi (-1: no window), count, smallest and largest clock value *)
  ; lost : bool (** the chip dropped a coverage update *)
  }

let limit = 0xFFF (* the counters hold 12 bits *)

(** One run of [spec] (already widened). [judge] gives the other side's verdict, empty if right. *)
let run ?host ?table ?(setup = ignore) ?recover ?idle ~device ~tx ~cycles ~judge ~check (spec : Spec.t) =
  let l = Fast.load ?host ?table ~setup:(fun h -> setup h; Spex_test.Harness.set h.i.host.cover_en 1; Spex_test.Harness.set h.i.host.cov_wait 1) spec in
  let chip = ref None in
  let r = drive ~role:Layout.Role.stress ?recover ?idle l ~device ~tx ~cycles ~stop:(fun t -> chip := Some t; false) in
  let t = Option.value_exn !chip in
  let main = t.h.model.main_locs in
  let edges =
    List.concat_mapi spec.locs ~f:(fun n (l : Spec.loc) ->
      List.mapi l.edges ~f:(fun k (e : Spec.edge) ->
        let w = t.h.model.cov_mem.(((n + if k >= 2 then main else 0) lsl 1) lor (k land 1)) in
        let windowed = e.guard.changed = 0 && e.guard.lo > 0 && e.guard.hi < Spec.max_clock && e.guard.hi > e.guard.lo in
        l.name, k, e.guard.lo, (if windowed then e.guard.hi else -1), (w lsr 24) land 0xFF, (w lsr 12) land limit, w land limit))
  in
  let said = judge r in
  let bad = match r.log with [] -> said | e :: _ -> Printf.sprintf "%s in %s; %s" e.kind e.loc said in
  let wave = List.map r.levels ~f:(fun (p, n) -> p, n * cycle) in
  let why = check wave in
  { model_ok = String.is_empty bad; check_ok = String.is_empty why; note = String.strip (bad ^ " " ^ why); edges; lost = t.o.cov_overrun }
;;

(** The Check spec on the wave that the chip made. *)
let listen ?recover ?(after = 500) ?(before = []) ?(same = List.equal Int.equal) (l : Fast.loaded) ~rx wave =
  let r = check ?recover ~after l (before @ wave) in
  match r.log with
  | e :: _ -> Printf.sprintf "Check: %s in %s at %d ns" e.kind e.loc e.at
  | [] -> if same r.rx rx then "" else "Check: wrong bytes " ^ String.concat ~sep:" " (List.map r.rx ~f:(Printf.sprintf "%02x"))
;;

let modes = [ "earliest", Layout.Stress.at_lo; "latest", Layout.Stress.at_hi; "random", Layout.Stress.random ]

(** The three runs of a pick, and a line of the table. *)
let table name ~hi (go : (Spec.t -> Spec.t) -> outcome) =
  let all = Fast.pmap modes ~f:(fun (m, mode) -> m, go (widen ~hi ~mode)) in
  let run m = List.Assoc.find_exn all m ~equal:String.equal in
  List.iter all ~f:(fun (m, o) -> if not (o.model_ok && o.check_ok) then printf "%s, %s: WRONG: %s\n" name m o.note);
  let used = List.filter ~f:(fun (_, _, _, h, n, _, _) -> h >= 0 && n > 0) in
  (* above 32,766 cycles the record holds both ends of a window halved, so an odd first moment becomes one cycle earlier (ENGINE.md, F1.1) *)
  let first (lo, h) = if h > 32_766 then lo land lnot 1 else lo in
  let early = List.map (used (run "earliest").edges) ~f:(fun (l, k, lo, h, n, a, b) -> l, k, first (lo, h), h, n, a, b) and late = used (run "latest").edges and random = used (run "random").edges in
  let cap = Int.min limit in
  let at_lo = List.count early ~f:(fun (_, _, lo, _, _, a, _) -> a = cap lo) and at_hi = List.count late ~f:(fun (_, _, _, h, _, _, b) -> b = cap h) in
  let spread = List.count random ~f:(fun (_, _, _, _, _, a, b) -> b > a) in
  let taken = List.count (run "random").edges ~f:(fun (_, _, _, _, n, _, _) -> n > 0) in
  printf "%-12s model and Check: %s; windows used %2d; fired at their first moment %2d, at their last %2d, at more than one in the random run %2d; edges used %2d of %2d%s\n" name
    (if List.for_all all ~f:(fun (_, o) -> o.model_ok && o.check_ok) then "right in all 3 runs" else "WRONG") (List.length random) at_lo at_hi spread taken (List.length (run "random").edges)
    (if List.exists all ~f:(fun (_, o) -> o.lost) then "; a coverage update was lost" else "");
  List.iter early ~f:(fun (l, k, lo, _, n, a, b) -> if a <> cap lo then printf "  %s/%d: first moment %d, fired %d times at %d to %d\n" l k lo n a b);
  let unused = List.filter_map (run "random").edges ~f:(fun (l, k, _, _, n, _, _) -> Option.some_if (n = 0) (Printf.sprintf "%s/%d" l k)) in
  if not (List.is_empty unused) then printf "  not used: %s\n" (String.concat ~sep:" " unused)
;;

let times n _ lo = Some (((lo + 1) * n) - 1)
let listed = String.concat ~sep:", "
let expect_ what ok = if ok then "" else what

let%expect_test "nes_gamepad" =
  let module D = D_nes_gamepad in
  let buttons = [ 0x5A; 0xFF; 0x00; 0xA5 ] in
  let m = Fast.load D.monitor in
  table "nes_gamepad" ~hi:(times 4) (fun w ->
    let s, device = D.pad ~buttons ~delay:320 in
    run (w (D.console ~n_latch:8 ~n_pre:12 ~n_low:8 ~n_high:8)) ~device ~tx:(List.map buttons ~f:(fun _ -> 1, false)) ~cycles:4000
      ~judge:(fun r -> listed (s.broken @ [ expect_ "wrong buttons" (List.equal Int.equal r.rx buttons) ] |> List.filter ~f:(fun s -> not (String.is_empty s))))
      ~check:(listen m ~rx:buttons));
  [%expect {| nes_gamepad  model and Check: right in all 3 runs; windows used  5; fired at their first moment  5, at their last  5, at more than one in the random run  5; edges used  6 of  6 |}]
;;

let%expect_test "adns5020" =
  let module D = D_adns5020 in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  (* [rend] is 8, not 5: the location is entered 4 cycles or more after the clock's reset, so 5 could not be met exactly *)
  table "adns5020" ~hi:(times 2) (fun w ->
    let s, device = D.sensor ~delay:120 in
    run (w (D.host { D.fast with rend = 8 })) ~device ~tx:(List.map [ 0x00; 0x8D; 0xA5; 0x0D; 0x8D; 0x5A; 0x0D ] ~f:(fun b -> b, false)) ~cycles:12_000
      ~judge:(fun r -> listed s.broken ^ expect_ "wrong data" (List.equal Int.equal r.rx [ 0x12; 0xA5; 0x5A ]))
      ~check:(listen m ~recover:D.recover ~before:D.start ~rx:[ 0x00; 0x12; 0x8D; 0xA5; 0x0D; 0xA5; 0x8D; 0x5A; 0x0D; 0x5A ]));
  [%expect {| adns5020     model and Check: right in all 3 runs; windows used 16; fired at their first moment 16, at their last 16, at more than one in the random run 16; edges used 22 of 22 |}]
;;

(* a = 21 us with every length up to 29 us for an a: inside the 20 % around 25 us *)
let%expect_test "rc_encode" =
  let module D = D_rc_encode in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  let want = String.concat (List.init 4 ~f:(fun _ -> D.word)) in
  table "rc_encode" ~hi:(fun _ lo -> Some (lo * 29 / 21)) (fun w ->
    run (w (D.encoder ~a:21_000)) ~idle:0 ~device:(fun ~out ~oe -> out land oe) ~tx:(List.concat_map [ D.word; D.word; D.word; D.word ] ~f:D.word_bytes) ~cycles:2_450_000
      ~judge:(fun r ->
        (* each length against 4, 12 and 124 times 25 us, 20 % around *)
        let off = List.filter (List.drop_last_exn (D.wire r)) ~f:(fun (v, n) -> not (List.exists (if v = 1 then [ 4; 12 ] else [ 4; 12; 124 ]) ~f:(fun k -> abs ((n * cycle) - (k * 25_000)) * 5 <= k * 25_000))) in
        expect_ (Printf.sprintf "%d lengths off" (List.length off)) (List.is_empty off) ^ expect_ "wrong number of pulses" (List.length (D.wire r) = 200))
      ~check:(listen m ~before:D.start ~rx:[] ~same:(fun got _ -> String.equal (D.rx_bits got) want)));
  [%expect {| rc_encode    model and Check: right in all 3 runs; windows used  7; fired at their first moment  7, at their last  7, at more than one in the random run  5; edges used 12 of 12 |}]
;;

let%expect_test "t55xx" =
  let module D = D_t55xx in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  (* field clocks: a 0 16 to 32, a 1 48 to 64, a write gap 8 to 20, the start gap 8 to 50; the sheet's own ends less one *)
  let hi loc lo =
    let k n = Some ((n * D.tc / cycle) - 1) in
    match loc with "bit" -> if lo > 12_000 then k 63 else k 31 | "start_gap" -> k 49 | "exit" -> k 100 | _ -> k 19
  in
  table "t55xx" ~hi (fun w ->
    let tx = List.concat_map [ D.c1; D.c2 ] ~f:(fun c -> List.mapi (D.bytes c) ~f:(fun k b -> b, k = 4)) in
    run (w (D.reader D.fast)) ~host:D.reader_host ~device:Spex_test.Harness.pullups ~tx ~cycles:(2 * 38 * 80 * D.tc / cycle)
      ~judge:(fun r -> let got = D.tag (List.map r.levels ~f:(fun (p, n) -> p land 1, n * cycle)) in expect_ (listed got) (List.equal String.equal got [ D.c1; D.c2 ]))
      ~check:(listen m ~before:D.start ~rx:(D.bytes D.c1 @ D.bytes D.c2)));
  [%expect {| t55xx        model and Check: right in all 3 runs; windows used  7; fired at their first moment  7, at their last  7, at more than one in the random run  4; edges used 11 of 11 |}]
;;

let%expect_test "mrf24j40" =
  let module D = D_mrf24j40 in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  let hi loc lo = match loc with "boot" | "calibrate" -> Some (lo * 5 / 4) | _ -> times 3 loc lo in
  table "mrf24j40" ~hi (fun w ->
    let s, device = D.radio ~delay:50 in
    let tx = List.concat_mapi D.sequence ~f:(fun k a -> let b = D.access_bytes a in (Bool.to_int (k = 6), false) :: List.mapi b ~f:(fun j x -> x, j = List.length b - 1)) in
    (* half a clock of 200 ns: what the Check spec can follow *)
    run (w (D.host ~hp:8 ~boot:10_000 ~cal:7680)) ~device ~tx ~cycles:125_000
      ~judge:(fun r ->
        listed s.broken ^ expect_ "wrong accesses" (String.equal (String.concat ~sep:" " (List.rev s.seen)) "S18=98 S18? L200=03 L200? S36=04 S36=00 S18?")
        ^ expect_ "wrong data" (List.equal Int.equal (List.map [ 3; 9; 15 ] ~f:(fun k -> Option.value (List.nth r.rx k) ~default:(-1))) [ 0x98; 0x03; 0x98 ]))
      ~check:(listen m ~recover:D.recover ~rx:D.all_bytes));
  [%expect {|
    host warning: mrf_monitor: pin 1 is not watched for 8 cycles between clear_high and rf_reset_not_cleared
    host warning: mrf_monitor: pin 2 is not watched for 8 cycles between clear_high and rf_reset_not_cleared
    mrf24j40     model and Check: right in all 3 runs; windows used  9; fired at their first moment  9, at their last  9, at more than one in the random run  6; edges used 15 of 15
    |}]
;;

let%expect_test "nrf24l01" =
  let module D = D_nrf24l01 in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  let hi loc lo = match loc with "ce_high" | "ce_low" -> Some (lo * 3 / 2) | _ -> times 2 loc lo in
  table "nrf24l01" ~hi (fun w ->
    let s, device = D.chip () in
    let tx = List.concat_map D.commands ~f:(fun (pulse, b) -> (Bool.to_int pulse, false) :: List.mapi b ~f:(fun j x -> x, j = List.length b - 1)) in
    run (w (D.host { D.fast with hp = 8; pulse = 600 })) ~device ~tx ~cycles:6000
      ~judge:(fun r -> listed s.broken ^ expect_ (D.or_none s.seen) (String.equal (D.or_none s.seen) "W05=4c, R05, payload, NOP, sent c3 01 fe 5a") ^ expect_ "wrong data" (List.equal Int.equal r.rx [ 0x0E; 0; 0x0E; 0x4C; 0x0E; 0; 0; 0; 0; 0x0E ]))
      ~check:(listen m ~rx:(List.drop_last_exn D.got @ [ 0x0E ])));
  [%expect {|
    host warning: nrf_monitor: pin 0 is not watched for 12 cycles between which and unknown_command
    host warning: nrf_monitor: pin 1 is not watched for 12 cycles between which and unknown_command
    host warning: nrf_monitor: pin 4 is not watched for 12 cycles between which and unknown_command
    nrf24l01     model and Check: right in all 3 runs; windows used  8; fired at their first moment  8, at their last  8, at more than one in the random run  5; edges used 15 of 15
    |}]
;;

let%expect_test "mlx90614" =
  let module D = D_mlx90614 in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  (* SDA at most 1.4 us after SCL falls; SCL high at most 45 us, which START and its set-up share; at least 10 kHz *)
  let hi loc lo =
    let us n = Some (D.us n - 1) in
    if lo = D.us 1 - 1 then Some 55 else match loc with "start" | "restart_high" -> us 20 | "bus_free" -> us 100 | _ -> if lo = fst D.fast - 1 then us 45 else us 42
  in
  table "mlx90614" ~hi (fun w ->
    let s, device = D.sensor () in
    let low, high = D.fast in
    let spec = w (D.reader ~low ~high) in
    run spec ~host:D.reader_host ~setup:(fun h -> Spex_test.Harness.set h.i.host.open_drain 3) ~recover:(D.index spec "give_up") ~device ~tx:(D.transfer_bytes @ D.transfer_bytes) ~cycles:420_000
      ~judge:(fun r -> listed s.broken ^ expect_ "wrong traffic" (String.equal (D.or_none s.seen) "S b4 07 S b5 P S b4 07 S b5 P") ^ expect_ (D.hex r.rx) (List.equal Int.equal r.rx (D.bytes 0x3AD2 @ D.bytes 0x3AD2)))
      ~check:(listen m ~recover:(D.index D.monitor "other_device") ~rx:(D.bytes 0x3AD2 @ D.bytes 0x3AD2)));
  [%expect {|
    mlx90614     model and Check: right in all 3 runs; windows used 23; fired at their first moment 23, at their last 23, at more than one in the random run 22; edges used 38 of 46
      not used: ack_high/1 pec/1 give_up/0 give_up/1 give_up_low/0 give_up_rise/0 give_up_high/0 again/1
    |}]
;;

let%expect_test "iec" =
  let module D = D_iec in
  let m = Fast.load D.monitor in
  (* ready for data to the first clock less than 200 us; the source gives the other times no upper end: 200 us for bits, 1 ms between bytes *)
  let hi loc _ =
    let us n = Some (D.us n - 1) in
    match loc with "first" | "after_eoi" -> us 198 | "setup" | "valid" -> us 200 | "which" -> us 200 | "between" | "let_go" -> us 1000 | "pause" -> us 1000 | _ -> None (* frame: waits for the listener *)
  in
  table "iec" ~hi (fun w ->
    let s, device = D.listener D.usual in
    let spec = w (D.talker D.fast) in
    run spec ~setup:(fun h -> Spex_test.Harness.set h.i.host.open_drain 7) ~recover:(D.index spec "give_up") ~device ~tx:[ 0x28, false; 0x41, false; 0xC5, true ] ~cycles:(D.us 18_000)
      ~judge:(fun _ -> listed s.broken ^ expect_ (D.or_none s.seen) (String.equal (D.or_none s.seen) "ATN:28, 41, c5:EOI"))
      ~check:(listen m ~recover:D.recover ~rx:D.got));
  [%expect {|
    iec          model and Check: right in all 3 runs; windows used  9; fired at their first moment  9, at their last  9, at more than one in the random run  5; edges used 18 of 20
      not used: give_up/0 give_up/1
    |}]
;;

let%expect_test "xfp" =
  let module D = D_xfp in
  let m = Fast.load ~host:D.host_settings D.monitor in
  let hi loc lo = match loc with "wait_40_ms" | "select_2_ms" -> Some (lo * 21 / 20) | _ -> times 3 loc lo in
  (* [hold] is 900 ns, not 300: the longest way into a location with this time takes about 30 cycles *)
  table "xfp" ~hi (fun w ->
    let s, device = D.xfp () in
    let spec = w (D.reader { D.fast with hold = 36 }) in
    run spec ~host:D.host_settings ~setup:(fun h -> Spex_test.Harness.set h.i.host.open_drain 3) ~recover:(D.index spec "give_up") ~device ~tx:D.script ~cycles:(D.us 48_000)
      ~judge:(fun r ->
        listed s.broken ^ expect_ "wrong traffic" (String.equal (D.or_none s.seen) "select S a0 80 S a1 P S a0 76 01 P S a0 80 02 S a1 P S a0 80 02 S a1 P deselect")
        ^ expect_ (D.hex r.rx) (String.equal (D.hex r.rx) "80 06 90 76 01 80 02 06 90 60 80 02 06 90 60"))
      ~check:(listen m ~recover:D.recover ~rx:D.got));
  [%expect {|
    host warning: xfp_monitor: pin 0 is not watched for 11 cycles between stop_high and wrong_length
    host warning: xfp_monitor: pin 0 is not watched for 8 cycles between first_high and number_of_bytes_missing
    host warning: xfp_monitor: pin 0 is not watched for 9 cycles between end_high and checking_is_off
    host warning: xfp_monitor: pin 1 is not watched for 11 cycles between stop_high and wrong_length
    host warning: xfp_monitor: pin 1 is not watched for 7 cycles between data_high and host_answers
    host warning: xfp_monitor: pin 1 is not watched for 7 cycles between memory_high and memory_acked
    host warning: xfp_monitor: pin 1 is not watched for 8 cycles between first_high and number_of_bytes_missing
    host warning: xfp_monitor: pin 1 is not watched for 9 cycles between end_high and checking_is_off
    host warning: xfp_monitor: pin 2 is not watched for 11 cycles between stop_high and wrong_length
    host warning: xfp_monitor: pin 2 is not watched for 8 cycles between first_high and number_of_bytes_missing
    host warning: xfp_monitor: pin 2 is not watched for 9 cycles between end_high and checking_is_off
    xfp          model and Check: right in all 3 runs; windows used 27; fired at their first moment 27, at their last 27, at more than one in the random run 24; edges used 59 of 67
      not used: address_next/1 ack_high/1 crc/1 give_up/0 give_up/1 give_up_low/0 give_up_rise/0 give_up_high/0
    |}]
;;

(* a dot of 1.75 ms with every length up to 2.25 ms for a dot: inside the 20 % around 2 ms (the draw's own runs have 20 ms and 0.4 ms) *)
let%expect_test "morse" =
  let module D = D_morse in
  let text = "PARIS 5" in
  let m = D.checker ~dot:(D.ms 2) in
  table "morse" ~hi:(fun _ lo -> if lo < 100 then None else Some (lo * 9 / 7)) (fun w ->
    run (w (D.keyer ~dot:1_750_000)) ~host:D.table_host ~table:true ~setup:(D.with_table D.drive_table) ~idle:0 ~device:(fun ~out ~oe -> out land oe)
      ~tx:(List.map (String.to_list text) ~f:(fun c -> Char.to_int c, false)) ~cycles:((D.dots text + 5) * (D.ms 23 / 10 / cycle))
      ~judge:(fun r -> let got, _ = D.read_text ~dot:(D.ms 2) (List.map r.levels ~f:(fun (p, n) -> p land 1, n * cycle)) in expect_ ("read as " ^ got) (String.equal got text))
      ~check:(listen m ~recover:D.recover ~rx:(D.host_bytes text)));
  [%expect {|
    morse        model and Check: right in all 3 runs; windows used  5; fired at their first moment  5, at their last  5, at more than one in the random run  0; edges used 40 of 45
      not used: bit_1/1 bit_0/1 look_up/1 elements/0 note_space/1
    |}]
;;

(* a bit may be 0.15 % off, which is less than one cycle, so only the idle time between two frames can be stressed *)
let%expect_test "flexray" =
  let module D = D_flexray in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  let frames = [ D.base; List.nth_exn D.others 1; D.base ] in
  let hi loc lo = if String.equal loc "after_frame" then times 4 loc lo else None in
  table "flexray" ~hi (fun w ->
    let tx = List.concat_map frames ~f:(fun f -> let b = D.bytes f in List.mapi b ~f:(fun k x -> x, k = List.length b - 1)) in
    run (w D.sender) ~device:Spex_test.Harness.pullups ~tx ~cycles:(3 * 200 * D.bit_cycles)
      ~judge:(fun r ->
        let got = D.read (List.map r.levels ~f:(fun (p, n) -> p land 1, n * cycle)) in
        expect_ (listed got) (List.equal String.equal got (List.map frames ~f:(fun f -> Printf.sprintf "TSS 15, %s, idle right" (D.hex (D.bytes f))))))
      ~check:(listen m ~before:[ 1, 20 * 400 ] ~rx:(List.concat_map frames ~f:D.bytes)));
  [%expect {|
    host warning: flexray_monitor: pin 0 is not watched for 15 cycles between header_start_low and header_bit
    host warning: flexray_monitor: pin 0 is not watched for 15 cycles between rest_start_low and rest_bit
    host warning: flexray_monitor: pin 0 is not watched for 9 cycles between header_start_low and header_bit
    host warning: flexray_monitor: pin 0 is not watched for 9 cycles between rest_start_low and rest_bit
    flexray      model and Check: right in all 3 runs; windows used  1; fired at their first moment  1, at their last  1, at more than one in the random run  1; edges used 11 of 11
    |}]
;;

(* two controls: a window that is too wide by 2 field clocks at its end, and one that begins 100 ns too early, must be seen by both judges *)
let%expect_test "the judges notice windows that are too wide" =
  let show name (o : outcome) = printf "%s: %s, %s: %s\n" name (if o.model_ok then "model silent" else "model says wrong") (if o.check_ok then "Check silent" else "Check says wrong") o.note in
  (let module D = D_t55xx in
   let m = Fast.load ~host:D.monitor_host D.monitor in
   let hi loc lo = if String.equal loc "bit" && lo > 12_000 then Some ((66 * D.tc / cycle) - 1) else None in
   show "t55xx, a 1 of 66 TC"
     (run (widen ~hi ~mode:Layout.Stress.at_hi (D.reader D.fast)) ~host:D.reader_host ~device:Spex_test.Harness.pullups ~tx:(List.mapi (D.bytes D.c1) ~f:(fun k b -> b, k = 4)) ~cycles:(38 * 80 * D.tc / cycle)
        ~judge:(fun r -> let got = D.tag (List.map r.levels ~f:(fun (p, n) -> p land 1, n * cycle)) in expect_ "another command" (List.equal String.equal got [ D.c1 ]))
        ~check:(listen m ~before:D.start ~rx:(D.bytes D.c1))));
  let module D = D_nes_gamepad in
  let m = Fast.load D.monitor in
  let s, device = D.pad ~buttons:[ 0x5A ] ~delay:320 in
  show "nes_gamepad, clock low 100 ns"
    (run (widen ~hi:(times 4) ~mode:Layout.Stress.at_lo (D.console ~n_latch:8 ~n_pre:12 ~n_low:4 ~n_high:12)) ~device ~tx:[ 1, false ] ~cycles:1000
       ~judge:(fun _ -> Option.value (List.last s.broken) ~default:"") ~check:(listen m ~rx:[ 0x5A ]));
  [%expect {|
    t55xx, a 1 of 66 TC: model says wrong, Check says wrong: another command Check: TIMEOUT in bit at 1224175 ns
    nes_gamepad, clock low 100 ns: model says wrong, Check says wrong: clock low 100 ns Check: UNEXPECTED in clock_low at 750 ns
    |}]
;;
