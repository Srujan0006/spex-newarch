(** iec, pick 8 of the draw (plans.txt): the Commodore serial bus. The controller tells device 8 to listen (0x28 with ATN low) and sends it two data bytes, the
    last one with the EOI handshake. Three open-drain wires, ATN, CLK and DATA; a line that somebody pulls is low, a released one high, and a 1 on DATA is
    high. Source: J. Derogee's IEC-bus document, pages 5 to 7 and the times of page 11. The listener below is written from that, not from the specs. All of it
    is simulation; the turn-round to a talking device is not covered. *)

open! Base
open! Stdio
open Spex
open Spec
open Layout
open Dkit

let atn = 0
and clk = 1
and data = 2

let us n = n * 1000 / cycle

(* ---- Drive ---- *)

(** The times in us that the controller sets. [release]: acknowledge to the release of ATN; [first]: ready for data to the first clock; [eoi]: the same after
    an EOI handshake. *)
type times =
  { setup : int
  ; valid : int
  ; between : int
  ; release : int
  ; first : int
  ; eoi : int
  }

(** The host pushes the command byte and the data bytes, the last one marked. Lowest bit first. *)
let talker t =
  let at n = always |> after (us n - 1) in
  let z = nop |> reset 0 in
  let next = z |> set clk false |> send_bit data |> tx Tx_op.shift |> cnt Cnt_op.dec in
  let limit = 0, us 1000 in
  { name = "iec_talker"
  ; locs =
      [ loc "idle" ~accepting:true ~entry:(nop |> set atn true |> set clk true |> set data true) [ edge ~goto:"attention" (always |> not_flag Flag.tx_empty) (z |> set atn false |> set clk false) ]
      ; (* no answer in 1 ms: no device *)
        loc "attention" ~policy:Policy.recover ~inv:limit [ edge ~goto:"between" (always |> pin_lo data) z ]
      ; loc "between" [ edge ~goto:"ready_to_send" (at t.between |> not_flag Flag.tx_empty) (nop |> set clk true |> tx Tx_op.load |> cnt Cnt_op.load8) ]
      ; loc "ready_to_send" [ edge ~goto:"wait_for_eoi" (always |> pin_hi data |> last_byte) nop; edge ~goto:"first" (always |> pin_hi data) z ]
      ; loc "wait_for_eoi" [ edge ~goto:"eoi" (always |> pin_lo data) nop ]
      ; loc "eoi" [ edge ~goto:"after_eoi" (always |> pin_hi data) z ]
      ; loc "after_eoi" [ edge ~goto:"setup" (at t.eoi) next ]
      ; loc "first" [ edge ~goto:"setup" (at t.first) next ]
      ; loc "setup" [ edge ~goto:"valid" (at t.setup) (z |> set clk true) ]
      ; loc "valid" [ edge ~goto:"frame" (at t.valid |> flag Flag.cnt_zero) (z |> set clk false |> set data true); edge ~goto:"setup" (at t.valid) next ]
      ; (* 1 us for the own release of DATA *)
        loc "frame" ~policy:Policy.recover ~inv:limit [ edge ~goto:"which" (at 1 |> pin_lo data) z ]
      ; loc "which"
          [ edge ~goto:"let_go" (always |> last_byte) nop; edge ~goto:"between" (at t.release |> pin_lo atn) (nop |> set atn true); edge ~goto:"between" (always |> pin_hi atn) nop ]
      ; loc "let_go" [ edge ~goto:"pause" (at t.between) (z |> set clk true) ]
      ; loc "pause" [ edge ~goto:"idle" (at 200) nop ]
      ; (* after an error: drop what the host still has here *)
        loc "give_up" ~entry:(nop |> set atn true |> set clk true |> set data true)
          [ edge ~goto:"give_up" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load); edge ~goto:"pause" always z ]
      ]
  }
;;

let index (s : Spec.t) name = fst (List.findi_exn s.locs ~f:(fun _ l -> String.equal l.name name))

(* ---- Check ---- *)

(** The host gets two bytes for each byte on the bus: first the level of ATN and whether EOI was given, bits 7 and 6, then the byte.
    Register 1: EOI. Not checked: DATA against the falling CLK, and the pause at the end. *)
let monitor =
  let z = nop |> reset 0 in
  let watch = bit atn lor bit clk lor bit data in
  let loc = loc ~policy:Policy.recover in
  let attention = edge ~goto:"attention" (always |> falls atn) z in
  let us n = n * 1000 in
  { name = "iec_monitor"
  ; locs =
      [ loc "idle" ~accepting:true [ attention ]
      ; (* CLK may fall with ATN or after it *)
        loc "attention" ~inv:(0, most (us 1000)) [ edge ~goto:"listener_there" (always |> falls data) nop ]
      ; loc "listener_there" [ edge ~goto:"ready_to_send" (always |> rises clk |> pin_lo data) nop ]
      ; loc "ready_to_send" ~watch [ edge ~goto:"ready_for_data" (always |> rises data) (z |> rx ~pin:atn Rx_op.shift_msb); attention ]
      ; loc "ready_for_data" ~watch
          [ edge ~goto:"status" (always |> falls clk |> at_most (us 200)) (z |> rx ~pin:clk Rx_op.shift_msb); edge ~goto:"eoi_hold" (always |> falls data |> at_least (us 200)) z; attention ]
      ; loc "eoi_hold" ~watch [ edge ~goto:"set_eoi" (always |> rises data |> at_least (us 80)) (z |> rx ~pin:clk Rx_op.shift_msb) ]
      ; compute "set_eoi" Op.[ mov (Reg 1) (Const 1) ] ~goto:"after_eoi"
      ; loc "after_eoi" ~watch [ edge ~goto:"status" (always |> falls clk) z ]
      ; loc "status" [ edge ~goto:"bit_setup" always (nop |> cnt Cnt_op.load8 |> rx_push_partial) ]
      ; loc "bit_setup" ~watch [ edge ~goto:"bit_valid" (always |> rises clk |> at_least (us 20)) (z |> rx ~pin:data Rx_op.shift_lsb |> cnt Cnt_op.dec); edge ~goto:"bit_setup" (always |> changes data) z ]
      ; loc "bit_valid" ~watch [ edge ~goto:"frame_acknowledge" (always |> falls clk |> at_least (us 20) |> flag Flag.cnt_zero) (z |> rx Rx_op.push); edge ~goto:"bit_setup" (always |> falls clk |> at_least (us 20)) z ]
      ; (* the talker's own release of DATA can come first *)
        loc "frame_acknowledge" ~watch ~inv:(0, most (us 1000)) [ edge ~goto:"was_eoi" (always |> falls data) z; edge ~goto:"frame_acknowledge" (always |> rises data) nop ]
      ; compute "was_eoi" Op.[ cmp (R 1) (Const 0); mov (Reg 1) (Const 0) ] ~cond:Zero ~goto:"between_bytes" ~otherwise:"let_go"
      ; loc "between_bytes" ~watch
          [ edge ~goto:"ready_to_send" (always |> rises clk |> at_least (us 100)) nop; edge ~goto:"between_bytes" (always |> rises atn |> at_least (us 20)) nop; attention ]
      ; (* after a last byte, and after a violation: until both lines are free *)
        loc "let_go" [ edge ~goto:"idle" (always |> pin_hi clk |> pin_hi data |> pin_hi atn) nop; attention ]
      ]
  }
;;

let recover = index monitor "let_go"

(* ---- the listener, from the document ---- *)

(** [answer]: to ATN and for the acknowledge; [hold_off]: to ready for data; [eoi] and [hold]: when it answers a missing clock, and for how long. In us. *)
type listening =
  { answer : int
  ; hold_off : int
  ; eoi : int
  ; hold : int
  }

type listener =
  { mutable now : int
  ; mutable p : int
  ; mutable t_clk : int
  ; mutable t_data : int
  ; mutable t_ack : int
  ; mutable t_rfd : int
  ; mutable pull : (int * bool) list (** DATA: from this time pulled or not *)
  ; mutable low : bool
  ; mutable step : [ `Idle | `Wait | `Ready | `Bits | `Ack ]
  ; mutable bits : int list
  ; mutable last : bool
  ; mutable broken : string list
  ; mutable seen : string list
  }

let listener ?(absent = false) ?(deaf = false) l =
  let s = { now = 0; p = 7; t_clk = 0; t_data = 0; t_ack = 0; t_rfd = 0; pull = []; low = false; step = `Idle; bits = []; last = false; broken = []; seen = [] } in
  let say fmt = Printf.ksprintf (fun x -> s.broken <- x :: s.broken) fmt in
  let least name since n = if s.now - since < n * 1000 then say "%s %d ns" name (s.now - since) in
  let later us v = s.pull <- s.pull @ [ s.now + (us * 1000), v ] in
  let device ~out ~oe =
    s.now <- s.now + cycle;
    (match s.pull with
     | (t, v) :: rest when s.now >= t ->
       s.low <- v;
       s.pull <- rest;
       (match s.step with `Wait when not v -> s.step <- `Ready; s.t_rfd <- s.now | `Ack when v -> s.t_ack <- s.now | _ -> ())
     | _ -> ());
    let host = (out land oe) lor (lnot oe land 0xFF) in
    let p = if s.low then host land lnot (bit data) else host in
    let rise x = has p x && not (has s.p x) and fall x = (not (has p x)) && has s.p x in
    if rise data || fall data then (if has p clk && has s.p clk && phys_equal s.step `Bits then say "DATA changes while it is valid"; s.t_data <- s.now);
    if fall atn && not absent then (s.step <- `Ack; s.pull <- []; s.last <- false; later l.answer true);
    if rise atn then least "acknowledge to the release of ATN" s.t_ack 20;
    if rise clk
    then (
      match s.step with
      | `Ack ->
        if s.last
        then (s.step <- `Idle; s.pull <- []; later 5 false)
        else (if List.length s.bits = 8 then least "between bytes" s.t_ack 100; s.step <- `Wait; later l.hold_off false)
      | `Bits -> least "set-up" (Int.max s.t_clk s.t_data) 20; s.bits <- Bool.to_int (has p data) :: s.bits
      | `Idle | `Wait | `Ready -> ());
    (match s.step with
     | `Ready when (not s.last) && has p clk && s.now - s.t_rfd >= l.eoi * 1000 -> s.last <- true; s.low <- true; later l.hold false; 
     | _ -> ());
    if fall clk
    then (
      match s.step with
      | `Ready ->
        if (not s.last) && s.now - s.t_rfd >= 200_000 then say "first clock after %d ns" (s.now - s.t_rfd);
        if s.low then say "clock in the EOI answer";
        s.step <- `Bits; s.bits <- []
      | `Bits ->
        least "data valid" s.t_clk 20;
        if List.length s.bits = 8
        then (
          let v = List.fold s.bits ~init:0 ~f:(fun a b -> (a * 2) + b) in
          s.seen <- Printf.sprintf "%s%02x%s" (if has p atn then "" else "ATN:") v (if s.last then ":EOI" else "") :: s.seen;
          s.step <- `Ack;
          if not deaf then later l.answer true)
      | `Idle | `Wait | `Ack -> ());
    if rise clk || fall clk then s.t_clk <- s.now;
    s.p <- p land 7;
    p
  in
  s, device
;;

let or_none = function [] -> "none" | l -> String.concat ~sep:", " (List.rev l)
let quick = { answer = 2; hold_off = 2; eoi = 202; hold = 82 }
let usual = { answer = 20; hold_off = 30; eoi = 250; hold = 90 }
let lazy_ = { answer = 900; hold_off = 2000; eoi = 900; hold = 200 }
let fast = { setup = 22; valid = 22; between = 102; release = 22; first = 2; eoi = 62 }
let base = { setup = 70; valid = 60; between = 150; release = 30; first = 40; eoi = 62 }
let slow = { setup = 200; valid = 200; between = 1000; release = 200; first = 190; eoi = 190 }

let run ?absent ?deaf ?(times = 1) t l =
  let s, device = listener ?absent ?deaf l in
  let spec = talker t in
  let loaded = Fast.load ~setup:(fun h -> Spex_test.Harness.set h.i.host.open_drain 7) spec in
  let tx = List.concat (List.init times ~f:(fun _ -> [ 0x28, false; 0x41, false; 0xC5, true ])) in
  let all = (26 * (t.setup + t.valid)) + (6 * t.between) + (5 * (l.answer + l.hold_off)) + l.eoi + l.hold + 1500 in
  drive ~recover:(index spec "give_up") loaded ~device ~tx ~cycles:(times * us all), s
;;

let settings = [ "fast", fast, quick; "typical", base, usual; "slow", slow, lazy_ ]

let%expect_test "Drive: LISTEN 8 and two data bytes, twice" =
  Fast.pmap settings ~f:(fun (name, t, l) -> let r, s = run ~times:2 t l in name, s.seen, s.broken, List.length r.log)
  |> List.iter ~f:(fun (name, seen, broken, log) -> printf "%s: listener saw %s; broken: %s; log entries: %d\n" name (or_none seen) (or_none broken) log);
  List.iter [ "no device", Some true, None; "no acknowledge", None, Some true ] ~f:(fun (name, absent, deaf) ->
    let r, s = run ?absent ?deaf base usual in
    printf "%s: listener saw %s; log: %s\n" name (or_none s.seen) (or_none (List.map r.log ~f:(fun e -> e.kind ^ " in " ^ e.loc))));
  [%expect {|
    fast: listener saw ATN:28, 41, c5:EOI, ATN:28, 41, c5:EOI; broken: none; log entries: 0
    typical: listener saw ATN:28, 41, c5:EOI, ATN:28, 41, c5:EOI; broken: none; log entries: 0
    slow: listener saw ATN:28, 41, c5:EOI, ATN:28, 41, c5:EOI; broken: none; log entries: 0
    no device: listener saw none; log: TIMEOUT in attention
    no acknowledge: listener saw ATN:28; log: TIMEOUT in frame
    |}]
;;

let%expect_test "the model notices wrong controllers" =
  List.iter
    [ "set-up 15 us", { base with setup = 15 }; "valid 15 us", { base with valid = 15 }; "between bytes 80 us", { base with between = 80 }; "ATN released after 10 us", { base with release = 10 }
    ; "first clock after 210 us, listener slow with EOI", { base with first = 210 } ]
    ~f:(fun (name, t) ->
      let _, s = run t { usual with eoi = 230 } in
      printf "%s: %s\n" name (or_none (List.dedup_and_sort s.broken ~compare:String.compare)));
  [%expect {|
    set-up 15 us: set-up 15000 ns
    valid 15 us: data valid 15000 ns
    between bytes 80 us: between bytes 80075 ns
    ATN released after 10 us: acknowledge to the release of ATN 10075 ns
    first clock after 210 us, listener slow with EOI: first clock after 210075 ns
    |}]
;;

let%expect_test "Drive, read by sigrok" =
  in_temp (fun dir ->
    Fast.pmap settings ~f:(fun (name, t, l) ->
      let r, _ = run t l in
      let d f filter n = sigrok ~ns:1000 ~dir ((7, 4000) :: r.levels) ~names:[ "atn"; "clk"; "data" ] ~decoder:f ~filter (name ^ n) in
      name, d "iec:data=data:clk=clk:atn=atn" "iec=gpib:eoi" "1", d "ieee488:dio1=data:clk=clk:atn=atn" "ieee488=laddr:data:eoi" "2")
    |> List.iter ~f:(fun (name, a, b) -> printf "%s: %s; ieee488 decoder: %s\n" name (String.concat ~sep:" | " a) (String.concat ~sep:" | " b)));
  [%expect {|
    fast: L8 |   | A |   |   | EOI; ieee488 decoder: Listen 8 | A | [c5] | EOI
    typical: L8 |   | A |   |   | EOI; ieee488 decoder: Listen 8 | A | [c5] | EOI
    slow: L8 |   | A |   |   | EOI; ieee488 decoder: Listen 8 | A | [c5] | EOI
    |}]
;;

(* ---- Check ---- *)

type fault =
  | Short_valid (** bit 3 of the first data byte *)
  | No_acknowledge
  | Short_pause

(** LISTEN 8 and two data bytes as a wave, and the moment of the planted fault. Times in us. *)
let wave ?fault (t : times) (l : listening) =
  let w = ref [] and now = ref 0 and at = ref 0 in
  let p ~atn:a ~clk:c ~data:d us =
    w := ((a lsl atn) lor (c lsl clk) lor (d lsl data), us * 1000) :: !w;
    now := !now + (us * 1000)
  in
  let is f = match fault, f with Some Short_valid, Short_valid | Some No_acknowledge, No_acknowledge | Some Short_pause, Short_pause -> true | _ -> false in
  let byte ~a ~first ~last ~pause (_ : int) =
    (* from CLK low and DATA low: a pause, ready to send, ready for data *)
    p ~atn:a ~clk:0 ~data:0 pause;
    if first && is Short_pause then at := !now;
    p ~atn:a ~clk:1 ~data:0 l.hold_off;
    if last then (p ~atn:a ~clk:1 ~data:1 l.eoi; p ~atn:a ~clk:1 ~data:0 l.hold; p ~atn:a ~clk:1 ~data:1 t.eoi) else p ~atn:a ~clk:1 ~data:1 t.first
  and bits ~a ~first v =
    for k = 0 to 7 do
      let d = (v lsr k) land 1 in
      p ~atn:a ~clk:0 ~data:d t.setup;
      let short = first && k = 3 && is Short_valid in
      p ~atn:a ~clk:1 ~data:d (if short then 10 else t.valid);
      if short then at := !now
    done
  in
  p ~atn:1 ~clk:1 ~data:1 50;
  p ~atn:0 ~clk:1 ~data:1 1;
  p ~atn:0 ~clk:0 ~data:1 (l.answer - 1);
  byte ~a:0 ~first:false ~last:false ~pause:t.between 0x28;
  bits ~a:0 ~first:false 0x28;
  p ~atn:0 ~clk:0 ~data:1 l.answer;
  p ~atn:0 ~clk:0 ~data:0 t.release;
  byte ~a:1 ~first:false ~last:false ~pause:(t.between - t.release) 0x41;
  bits ~a:1 ~first:true 0x41;
  if is No_acknowledge
  then (
    at := !now + 1_000_000;
    p ~atn:1 ~clk:0 ~data:1 1500;
    p ~atn:1 ~clk:1 ~data:1 t.first)
  else (
    p ~atn:1 ~clk:0 ~data:1 l.answer;
    byte ~a:1 ~first:true ~last:true ~pause:(if is Short_pause then 50 else t.between) 0xC5);
  bits ~a:1 ~first:false 0xC5;
  p ~atn:1 ~clk:0 ~data:1 l.answer;
  p ~atn:1 ~clk:0 ~data:0 20;
  p ~atn:1 ~clk:1 ~data:0 5;
  p ~atn:1 ~clk:1 ~data:1 200;
  List.rev !w, !at
;;

(** Two bits, ATN's level and EOI, as the chip pushes them. *)
let status ~atn ~eoi = (atn lsl 7) lor (eoi lsl 6)
let got = [ status ~atn:0 ~eoi:0; 0x28; status ~atn:1 ~eoi:0; 0x41; status ~atn:1 ~eoi:1; 0xC5 ]

let%expect_test "Check: correct traffic" =
  let m = Fast.load monitor in
  List.iter settings ~f:(fun (name, t, l) -> let w = fst (wave t l) in silent ~recover name m (w @ w) ~rx:(got @ got));
  [%expect {|
    silent: fast (5 phases)
    silent: typical (5 phases)
    silent: slow (5 phases)
    |}]
;;

let%expect_test "Check: the three faults of plans.txt" =
  let m = Fast.load monitor in
  let fault = faults ~recover m ~base:(fst (wave base usual)) in
  let w, at = wave ~fault:Short_valid base usual in
  fault "1. data valid for 10 us" ~faulty:w ~at ~want:("UNEXPECTED", "bit_valid") ();
  let w, at = wave ~fault:No_acknowledge base usual in
  fault "2. no acknowledge" ~faulty:w ~at ~want:("TIMEOUT", "frame_acknowledge") ();
  let w, at = wave ~fault:Short_pause base usual in
  fault "3. 50 us between two bytes" ~faulty:w ~at ~want:("UNEXPECTED", "between_bytes") ();
  [%expect {|
    traffic without a fault: nothing logged
    fault: 1. data valid for 10 us                                    caught at 5 of 5 phases: UNEXPECTED in bit_valid
    fault: 2. no acknowledge                                          caught at 5 of 5 phases: TIMEOUT in frame_acknowledge
    fault: 3. 50 us between two bytes                                 caught at 5 of 5 phases: UNEXPECTED in between_bytes
    |}]
;;
