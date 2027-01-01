(** aud, pick 11 of the draw (plans.txt): the branch trace of a Renesas SH7058 on AUDATA3 to AUDATA0, AUDSYNC and AUDCK at 10 MHz, the slowest clock that the
    manual allows: 4 of our clock cycles for each AUDCK cycle. Source: the hardware manual's section 20.2 and 20.3 and tables 27.7 and 27.17. While AUDSYNC is high
    the data is 0011; a branch is 1011 or 1010 and then, with AUDSYNC low, the address in 8 or 4 nibbles, the lowest first. Data and AUDSYNC change up to 40 ns
    after AUDCK rises. All of it is simulation. *)

open! Base
open! Stdio
open Spex
open Spec
open Layout
open Dkit

(* pins 0 to 3: AUDATA0 to AUDATA3 *)
let sync = 4
let ck = 5
let idle_pins = 0b01_0011

(* ---- Drive ---- *)

(** The host pushes one byte for each AUDCK cycle, the pins while AUDCK is high ([frame]); without one the idle value goes out. One location does all of it with
    edges to itself, which take one cycle each: AUDCK falls 2 cycles after it rose, and rises with new data 2 cycles later. *)
let tracer =
  let fall = always |> at 1 and rise = always |> after 3 in
  let low = nop |> set ck false in
  let idle a = List.fold (List.range 0 6) ~init:a ~f:(fun a p -> set p (has idle_pins p || p = ck) a) in
  { name = "aud_tracer"
  ; locs =
      [ loc "start" ~entry:(idle nop) [ edge ~goto:"trace" always (nop |> reset 0) ]
      ; loc "trace" ~accepting:true
          [ edge ~goto:"trace" (fall |> not_flag Flag.tx_empty) (low |> tx Tx_op.load |> cnt Cnt_op.load_a); edge ~goto:"trace" fall low
          ; edge ~goto:"trace" (rise |> not_flag Flag.cnt_zero) (nop |> send_bit 0 |> tx_width 8 |> cnt Cnt_op.dec |> reset 0); edge ~goto:"trace" rise (idle nop |> reset 0) ]
      ]
  }
;;

let tracer_host = { Host.default with cnt_a = 1 }

type size =
  | Long
  | Short

let nibbles = function Long -> 8 | Short -> 4

(** The nibbles of a branch with AUDSYNC: the command, the address, one idle value. *)
let branch (size, address) = ((1, match size with Long -> 0b1011 | Short -> 0b1010) :: List.init (nibbles size) ~f:(fun k -> 0, (address lsr (4 * k)) land 15)) @ [ 1, 0b0011 ]
let frame (s, n) = (1 lsl ck) lor (s lsl sync) lor n

(* ---- Check ---- *)

(** Clock 0: since AUDCK was first seen low in the last cycle; data is taken there. The host gets, for each branch, the command and the address in nibbles in the
    order of the bus, two in a byte, the first one high, and the last one alone. Two nibbles for each location: the one that enters it, and one more after
    which the byte goes to the host. A location change costs 4 cycles, all that an AUDCK cycle has, so the edges wait for a level and not for a change.
    Not checked: the duty of AUDCK, its shortest cycle, the idle value. Branches with 4 and 8 address bits are left alone. *)
let monitor =
  let loc ?(most = 4) name edges = loc name ~policy:Policy.recover ~inv:(0, most) edges in
  let low = always |> pin_lo ck in
  (* from the third cycle after the last fall on: not the rest of that low time *)
  let next = low |> window 2 4 in
  (* in the idle location the third edge counts only from the sixth cycle on, so its first AUDCK cycle can pass unused *)
  let next_idle = low |> window 2 8 in
  let take = nop |> rx ~pin:0 Rx_op.shift_msb |> reset 0 in
  let pair name goto =
    loc name
      [ edge ~goto:name (next |> pin_lo sync |> not_flag Flag.cnt_zero) (take |> cnt Cnt_op.dec)
      ; edge ~goto:name (always |> at 0 |> flag Flag.cnt_zero) (nop |> rx Rx_op.push)
      ; edge ~goto (next |> pin_lo sync |> flag Flag.cnt_zero) (take |> cnt Cnt_op.load_a)
      ; edge ~goto:"address_too_short" (always |> pin_hi sync |> after 2) nop
      ]
  in
  let command n goto = edge ~goto (next_idle |> pin_hi sync |> pin_hi 3 |> pin_lo 2 |> pin_hi 1 |> if n = 1 then pin_hi 0 else pin_lo 0) (take |> cnt Cnt_op.load_a) in
  { name = "aud_monitor"
  ; locs =
      [ Spec.loc "begin" [ edge ~goto:"wait" (always |> pin_hi ck) nop ]
      ; (* also after a violation *)
        Spec.loc "wait" [ edge ~goto:"idle" (low |> pin_hi sync) (nop |> reset 0) ]
      ; loc "idle" ~most:8 [ command 1 "nibbles_0_and_1"; command 0 "nibbles_4_and_5"; edge ~goto:"idle" next_idle (nop |> reset 0) ]
      ; pair "nibbles_0_and_1" "nibbles_2_and_3"
      ; pair "nibbles_2_and_3" "nibbles_4_and_5"
      ; pair "nibbles_4_and_5" "nibbles_6_and_7"
      ; pair "nibbles_6_and_7" "end"
      ; loc "end" [ edge ~goto:"idle" (next |> pin_hi sync) (nop |> rx_push_partial |> reset 0) ]
      ; Spec.loc "address_too_short" ~policy:Policy.recover ~inv:(0, 0) []
      ]
  }
;;

let monitor_host = { Host.default with cnt_a = 1; rx_group = Some (4, 0) }

(* ---- the bus, from the manual ---- *)

(** The branches on the wires, sampled when AUDCK rises, and the rules that the levels break. Time in ns. *)
let read_trace levels =
  let now = ref 0 and prev = ref (fst (List.hd_exn levels)) and t_rise = ref None and t_fall = ref 0 in
  let broken = ref [] and samples = ref [] in
  let say s = if not (List.mem !broken s ~equal:String.equal) then broken := s :: !broken in
  List.iter levels ~f:(fun (p, ns) ->
    let rise = has p ck && not (has !prev ck) and fall = has !prev ck && not (has p ck) in
    if rise
    then (
      Option.iter !t_rise ~f:(fun t ->
        let cycle = !now - t in
        if cycle > 100 then say (Printf.sprintf "cycle %d ns" cycle);
        let high = 100 * (!t_fall - t) / cycle in
        if high < 40 || high > 60 then say (Printf.sprintf "duty %d %%" high));
      (* the values before this edge *)
      samples := !prev land 31 :: !samples;
      t_rise := Some !now);
    if fall then t_fall := !now;
    if (p lxor !prev) land 31 <> 0 then Option.iter !t_rise ~f:(fun t -> if !now - t > 40 then say (Printf.sprintf "data %d ns after AUDCK" (!now - t)));
    prev := p;
    now := !now + ns);
  let rec go acc = function
    | [] -> List.rev acc
    | p :: rest when p = idle_pins -> go acc rest
    | p :: rest when has p sync && p land 0b1100 = 0b1000 ->
      let a, rest = List.split_while rest ~f:(fun p -> not (has p sync)) in
      if List.length a <> 1 lsl (p land 3) then say (Printf.sprintf "%d nibbles after %d" (List.length a) (p land 15));
      go (Printf.sprintf "%d:%x" (List.length a) (List.foldi a ~init:0 ~f:(fun k v n -> v lor ((n land 15) lsl (4 * k)))) :: acc) rest
    | p :: rest -> say (Printf.sprintf "idle value %02x" p); go acc rest
  in
  let seen = go [] (List.rev !samples) in
  seen, List.rev !broken
;;

let branches = [ Long, 0x0012_A5C7; Short, 0x9F3E ]
let or_none = function [] -> "none" | l -> String.concat ~sep:", " l

let%expect_test "Drive: two branches at 10 MHz" =
  let l = Fast.load ~host:tracer_host tracer in
  let r = drive l ~device:(fun ~out ~oe -> (out land oe) lor (lnot oe land idle_pins)) ~tx:(List.concat_map branches ~f:branch |> List.map ~f:(fun f -> frame f, false)) ~cycles:200 in
  (* without the first cycles, before AUDCK runs *)
  let seen, broken = read_trace (List.map (List.drop r.levels 1) ~f:(fun (p, n) -> p land 63, n * cycle)) in
  printf "seen: %s; broken: %s\n" (or_none seen) (or_none broken);
  [%expect {|
    host warning: aud_tracer: location trace edge 0: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_tracer: location trace edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    seen: 8:12a5c7, 4:9f3e; broken: none
    |}]
;;

(* AUDATA and AUDSYNC change with the rising AUDCK, where sigrok samples all of them: it takes the new value of each *)
let%expect_test "Drive, read by sigrok" =
  in_temp (fun dir ->
    let l = Fast.load ~host:tracer_host tracer in
    let r = drive l ~device:(fun ~out ~oe -> (out land oe) lor (lnot oe land idle_pins)) ~tx:(List.concat_map branches ~f:branch |> List.map ~f:(fun f -> frame f, false)) ~cycles:200 in
    printf "%s\n" (String.concat ~sep:" | " (sigrok ~dir r.levels ~names:[ "d0"; "d1"; "d2"; "d3"; "sync"; "ck" ] ~decoder:"aud:audck=ck:naudsync=sync:audata3=d3:audata2=d2:audata1=d1:audata0=d0" "aud")));
  [%expect {|
    host warning: aud_tracer: location trace edge 0: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_tracer: location trace edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    0x0012A5C7 | 0x00129F3E
    |}]
;;

(* ---- Check ---- *)

type fault =
  | Long_cycle of int (** this AUDCK cycle of the trace *)
  | Short_address
  | Late of int

(** The trace as a wave, AUDCK rising at the start of each cycle, data and AUDSYNC [delay] ns after it. Also the start of each cycle. *)
let wave ?fault ?(period = 100) ?(high = 50) ?(delay = 20) ?(before = 5) list =
  let frames = List.init before ~f:(fun _ -> 1, 3) @ List.concat_map list ~f:branch @ List.init 4 ~f:(fun _ -> 1, 3) in
  (* the last nibble of the first address, which is the last one with AUDSYNC low before the first idle value *)
  let frames = match fault with Some Short_address -> List.filteri frames ~f:(fun k _ -> k <> before + 8) | _ -> frames in
  let changes = ref [] and now = ref 0 and starts = ref [] in
  List.iteri frames ~f:(fun k (s, n) ->
    let long = match fault with Some (Long_cycle j) -> j = k | _ -> false in
    let period, high = if long then 2 * period, 2 * high else period, high in
    let delay = match fault with Some (Late j) when j = k -> 90 | _ -> delay in
    starts := !now :: !starts;
    changes := (!now + delay, `Data ((s lsl sync) lor n)) :: (!now + high, `Ck 0) :: (!now, `Ck 1) :: !changes;
    now := !now + period);
  let at = List.sort (List.rev !changes) ~compare:(fun (a, _) (b, _) -> Int.compare a b) in
  let rec go pins = function
    | [] -> []
    | (t, c) :: rest ->
      let pins = match c with `Ck v -> (pins land 31) lor (v lsl ck) | `Data d -> (pins land (1 lsl ck)) lor d in
      (pins, (match rest with (t', _) :: _ -> t' | [] -> !now) - t) :: go pins rest
  in
  go idle_pins at |> List.filter ~f:(fun (_, ns) -> ns > 0), Array.of_list (List.rev !starts)
;;

let got list =
  List.concat_map list ~f:(fun b ->
    let n = List.drop_last_exn (branch b) |> List.map ~f:snd in
    List.chunks_of n ~length:2 |> List.map ~f:(function [ a; b ] -> (a lsl 4) lor b | l -> List.hd_exn l lsl 4))
;;

let%expect_test "Check: correct traffic at 10 MHz" =
  let m = Fast.load ~host:monitor_host monitor in
  let w ?high ~delay () = let w = fst (wave ?high ~delay branches) in let seen, broken = read_trace w in printf "the model reads %s, broken: %s; " (or_none seen) (or_none broken); w in
  List.iter [ 0; 20; 40 ] ~f:(fun delay -> silent ~after:20 (Printf.sprintf "data %d ns after AUDCK" delay) m (w ~delay ()) ~rx:(got branches));
  [%expect {|
    host warning: aud_monitor: location nibbles_0_and_1 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_0_and_1 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_2_and_3 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_2_and_3 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_4_and_5 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_4_and_5 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_6_and_7 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_6_and_7 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    the model reads 8:12a5c7, 4:9f3e, broken: none; silent: data 0 ns after AUDCK (5 phases)
    the model reads 8:12a5c7, 4:9f3e, broken: none; silent: data 20 ns after AUDCK (5 phases)
    the model reads 8:12a5c7, 4:9f3e, broken: none; silent: data 40 ns after AUDCK (5 phases)
    |}]
;;

(* How far it holds: at how many of the 25 starting moments in our clock cycle the traffic is taken right, with nothing logged *)
let%expect_test "Check: the duty of AUDCK, and a clock a little faster than 10 MHz" =
  let m = Fast.load ~host:monitor_host monitor in
  List.iter [ 100, 50; 100, 40; 100, 60; 99, 50; 97, 48; 95, 48; 90, 45; 80, 40; 50, 25 ] ~f:(fun (period, high) ->
    let right =
      Fast.pmap (List.init 25 ~f:Fn.id) ~f:(fun phase ->
        let r = check ~after:20 ~phase m (fst (wave ~period ~high branches)) in
        List.is_empty r.log && List.equal Int.equal r.rx (got branches))
      |> List.count ~f:Fn.id
    in
    printf "cycle %d ns, high %d ns: right at %d of 25\n" period high right);
  [%expect {|
    host warning: aud_monitor: location nibbles_0_and_1 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_0_and_1 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_2_and_3 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_2_and_3 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_4_and_5 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_4_and_5 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_6_and_7 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_6_and_7 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    cycle 100 ns, high 50 ns: right at 25 of 25
    cycle 100 ns, high 40 ns: right at 25 of 25
    cycle 100 ns, high 60 ns: right at 25 of 25
    cycle 99 ns, high 50 ns: right at 25 of 25
    cycle 97 ns, high 48 ns: right at 25 of 25
    cycle 95 ns, high 48 ns: right at 25 of 25
    cycle 90 ns, high 45 ns: right at 15 of 25
    cycle 80 ns, high 40 ns: right at 0 of 25
    cycle 50 ns, high 25 ns: right at 0 of 25
    |}]
;;

let%expect_test "Check: a long AUDCK cycle and a late nibble at each place of the two branches" =
  let m = Fast.load ~host:monitor_host monitor in
  let count name f ks =
    let caught =
      Fast.pmap (List.cartesian_product ks phases) ~f:(fun (k, phase) -> match (check ~after:20 ~phase m (fst (wave ~fault:(f k) branches))).log with [] -> 0 | _ -> 1) |> List.sum (module Int) ~f:Fn.id
    in
    printf "%s: an entry in %d of %d runs\n" name caught (List.length ks * List.length phases)
  in
  (* the command is cycle 5, the first address 6 to 13; the second command 15 and its address 16 to 19 *)
  let inside = List.range 6 14 @ List.range 16 20 in
  count "cycle of 200 ns" (fun k -> Long_cycle k) inside;
  count "nibble 90 ns after AUDCK" (fun k -> Late k) inside;
  [%expect {|
    host warning: aud_monitor: location nibbles_0_and_1 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_0_and_1 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_2_and_3 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_2_and_3 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_4_and_5 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_4_and_5 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_6_and_7 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_6_and_7 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    cycle of 200 ns: an entry in 60 of 60 runs
    nibble 90 ns after AUDCK: an entry in 6 of 60 runs
    |}]
;;

(* Could any spec see the fault 3? Data may change up to 40 ns after AUDCK rises, and AUDCK is high for at least that long, so late data is a change while AUDCK is
   low. If our samples show the change together with the next rising AUDCK, they are also the samples of data that the manual allows. *)
let%expect_test "Check: at how many moments the samples show a nibble that changes 90 ns after AUDCK" =
  List.iter [ 50; 60; 70; 80; 90 ] ~f:(fun late ->
    let seen =
      List.count (List.init 25 ~f:Fn.id) ~f:(fun phase ->
        (* cycle 9 of the trace: its data at [late], AUDCK falls at 50 and rises at 100; one sample every 25 ns *)
        let samples = List.init 4 ~f:(fun k -> phase + (25 * k)) in
        List.exists (List.zip_exn (List.drop_last_exn samples) (List.tl_exn samples)) ~f:(fun (a, b) -> a >= 50 && a < late && b >= late && b < 100))
    in
    printf "change after %d ns: seen while AUDCK is low at %d of 25\n" late seen);
  [%expect {|
    change after 50 ns: seen while AUDCK is low at 0 of 25
    change after 60 ns: seen while AUDCK is low at 10 of 25
    change after 70 ns: seen while AUDCK is low at 20 of 25
    change after 80 ns: seen while AUDCK is low at 20 of 25
    change after 90 ns: seen while AUDCK is low at 10 of 25
    |}]
;;

let%expect_test "Check: the three faults of plans.txt" =
  let m = Fast.load ~host:monitor_host monitor in
  let base, starts = wave branches in
  let fault = faults ~after:20 m ~base in
  let f = Long_cycle 9 in
  let w, _ = wave ~fault:f branches in
  (* known 150 ns after the fall before *)
  fault "1. an AUDCK cycle of 200 ns" ~faulty:w ~at:(starts.(9) + 100) ~want:("TIMEOUT", "nibbles_2_and_3") ();
  let w, _ = wave ~fault:Short_address branches in
  fault "2. 7 nibbles instead of 8" ~faulty:w ~at:(starts.(13) + 20) ~within:400 ~want:("TIMEOUT", "address_too_short") ();
  let w, _ = wave ~fault:(Late 9) branches in
  fault "3. a nibble 90 ns after AUDCK" ~faulty:w ~at:(starts.(9) + 90) ~want:("UNEXPECTED", "nibbles_2_and_3") ~pins:(fun p -> not (has p ck)) ();
  [%expect {|
    host warning: aud_monitor: location nibbles_0_and_1 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_0_and_1 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_2_and_3 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_2_and_3 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_4_and_5 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_4_and_5 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_6_and_7 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_6_and_7 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    traffic without a fault: nothing logged
    fault: 1. an AUDCK cycle of 200 ns                                caught at 5 of 5 phases: TIMEOUT in nibbles_2_and_3
    fault: 2. 7 nibbles instead of 8                                  caught at 5 of 5 phases: TIMEOUT in address_too_short
    fault: 3. a nibble 90 ns after AUDCK                              NOT CAUGHT at 5 of 5 phases: no entry
    |}]
;;
