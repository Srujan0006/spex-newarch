(** IEEE 488.1 (GPIB) handshake, held-out round 3. IEEE 488.1 is not public, so the oracle is
    the published event list of the handshake: J. R. Drummond, "Parallel Communications"
    (PHY 406F, University of Toronto, 1997), "List of Events for IEEE488 Handshake Process",
    with T1 = 2 us for open-collector drivers [Memory: IEEE 488.1, not checked against the text].
    The listeners below follow the list's acceptor steps; the checker follows its source steps. *)

open! Base
open Spex
open Hr3
module P = Protocols.Gpib
module T = P.Talker_pins
module M = P.Monitor_pins

(* ---- Drive: a 74HC595, and listeners on the wired-AND lines ---- *)

type listener =
  { accept : int (** cycles from DAV's fall to NDAC released *)
  ; ready : int (** cycles from DAV's rise to NRFD released *)
  ; mutable nrfd : int
  ; mutable ndac : int
  ; mutable timer : int
  }

let listener (accept, ready) = { accept; ready; nrfd = 0; ndac = 0; timer = 0 }

let step l ~dav =
  if dav = 0
  then (
    if l.ndac = 0
    then (
      (* event 7: not ready, takes the byte; event 8: accepted *)
      if l.nrfd = 1 then l.timer <- 0;
      l.nrfd <- 0;
      l.timer <- l.timer + 1;
      if l.timer > l.accept
      then (
        l.ndac <- 1;
        l.timer <- 0)))
  else if l.ndac = 1
  then (
    (* event 13 *)
    l.ndac <- 0;
    l.timer <- 0)
  else if l.nrfd = 0
  then (
    (* event 14 *)
    l.timer <- l.timer + 1;
    if l.timer > l.ready then l.nrfd <- 1)
;;

let t1 = 80

(** Run the talker; [atn] gives the controller's ATN level. Returns the bytes as the
    listeners take them (with EOI), the first rule broken, and the order of line events. *)
let talk ?(atn = fun _ -> 1) ?(cycles = 12_000) ?(tx = []) spec delays =
  let ls = List.map delays ~f:listener in
  let cycle = ref 0
  and sr = ref 0
  and q = ref 0
  and prev = ref 0xFF
  and data_at = ref 0
  and atn_at = ref (-1)
  and got = ref []
  and events = ref []
  and err = ref None in
  let fail fmt = Printf.ksprintf (fun s -> if Option.is_none !err then err := Some s) fmt in
  let device ~out ~oe =
    let p = H.pullups ~out ~oe in
    let b x k = (x lsr k) land 1 in
    let rise k = b p k = 1 && b !prev k = 0
    and fall k = b p k = 0 && b !prev k = 1 in
    Int.incr cycle;
    if rise T.sck then sr := ((!sr lsl 1) lor b p T.ser) land 0xFF;
    let old = !q in
    if rise T.rck then q := !sr;
    if !q <> old || b p T.eoi <> b !prev T.eoi then data_at := !cycle;
    let dav = b p T.dav in
    if dav = 0 && b !prev T.dav = 0 && !q <> old then fail "data changed while DAV was low";
    let nrfd () = List.fold ls ~init:1 ~f:(fun a l -> a land l.nrfd)
    and ndac () = List.fold ls ~init:1 ~f:(fun a l -> a land l.ndac) in
    let nrfd0 = nrfd ()
    and ndac0 = ndac () in
    if fall T.dav && !cycle > 100
    then (
      events := "DAV low" :: !events;
      (* event 3: both high is an error; event 6: only after NRFD is high *)
      if nrfd0 = 0 then fail "DAV low while a listener was not ready";
      if ndac0 = 1 then fail "DAV low with NDAC high";
      if !cycle - !data_at < t1 then fail "DAV %d cycles after the data" (!cycle - !data_at);
      if !atn_at >= 0 && !cycle - !atn_at > 20 then fail "a byte started during ATN";
      got := (lnot !q land 0xFF, b p T.eoi = 0) :: !got);
    if rise T.dav && !cycle > 100
    then (
      events := "DAV high" :: !events;
      if ndac0 = 0 then fail "DAV high before every listener accepted");
    List.iter ls ~f:(step ~dav);
    if nrfd () <> nrfd0 then events := (if nrfd0 = 0 then "NRFD high" else "NRFD low") :: !events;
    if ndac () <> ndac0 then events := (if ndac0 = 0 then "NDAC high" else "NDAC low") :: !events;
    let a = atn !cycle in
    if a = 0 && !atn_at < 0 then atn_at := !cycle;
    if a = 1 then atn_at := -1;
    prev := p;
    p
    land lnot ((1 lsl T.nrfd) lor (1 lsl T.ndac) lor (1 lsl T.atn))
    lor (nrfd () lsl T.nrfd)
    lor (ndac () lsl T.ndac)
    lor (a lsl T.atn)
  in
  (* the harness runs some cycles before the spec starts: the device ignores them *)
  let _, t = drive spec ~push_at:150 ~device ~tx ~cycles in
  List.rev !got, !err, List.rev !events, H.getb t.o.status.irq
;;

let msg = List.map [ 0x2A; 0x49; 0x44; 0x4E; 0x3F; 0xFF; 0x00; 0x80 ] ~f:(fun b -> b, false) @ [ 0x0A, true ]
let same = List.equal (fun (a, b) (c, d) -> a = c && Bool.equal b d)

let%expect_test "oracle: the order of events with two listeners" =
  (* the published list: 5 NRFD high, 6 DAV low, 7 NRFD low, 9 NDAC high (the last listener),
     10 DAV high, 13 NDAC low (the first), 15 NRFD high (the last) *)
  let _, err, ev, _ = talk ~tx:(List.take msg 2) (P.talker ()) [ 5, 30; 90, 400 ] in
  ok "no rule broken" (Option.is_none err);
  Stdio.print_endline (String.concat ~sep:", " ev);
  let cycle = [ "NRFD high"; "DAV low"; "NRFD low"; "NDAC high"; "DAV high"; "NDAC low" ] in
  ok "order" (List.equal String.equal ev (cycle @ cycle @ [ "NRFD high" ]));
  [%expect {| NRFD high, DAV low, NRFD low, NDAC high, DAV high, NDAC low, NRFD high, DAV low, NRFD low, NDAC high, DAV high, NDAC low, NRFD high |}]
;;

let run_tx ?atn ?cycles ?(delays = [ 5, 30; 90, 400 ]) spec =
  match talk ?atn ?cycles ~tx:msg spec delays with
  | _, Some e, _, _ -> Some e
  | got, None, _, _ -> if same got msg then None else Some (Printf.sprintf "%d bytes, or wrong" (List.length got))
;;

let%expect_test "Drive: talker" =
  let show name r = Stdio.printf "%-34s %s\n" name (Option.value r ~default:"ok") in
  let s = P.talker () in
  show "fast listener" (run_tx ~delays:[ 1, 1 ] s);
  show "fast and slow listeners" (run_tx s);
  show "listener slow to be ready" (run_tx ~cycles:20_000 ~delays:[ 3, 900; 700, 5 ] s);
  let atn c = if c > 2000 && c < 4000 then 0 else 1 in
  show "ATN in the middle" (run_tx ~atn s);
  let got, err, _, irq = talk ~tx:msg s [] in
  Stdio.printf "no listener: %d bytes, IRQ %b, %s\n" (List.length got) irq (Option.value err ~default:"no rule broken");
  [%expect {|
    fast listener                      ok
    fast and slow listeners            ok
    listener slow to be ready          ok
    ATN in the middle                  ok
    no listener: 0 bytes, IRQ true, no rule broken
    |}];
  fault "T1 of 1 us" (run_tx ~delays:[ 1, 1 ] (P.talker ~t1:40 ()));
  let unmask s name k pin =
    map_edge s name k (fun e -> { e with guard = { e.guard with mask = e.guard.mask land lnot (1 lsl pin) } })
  in
  fault "does not wait for NRFD" (run_tx (unmask s "settle" 2 T.nrfd));
  fault "does not wait for NDAC" (run_tx (unmask s "valid" 0 T.ndac));
  fault "EOI never asserted" (run_tx (drop_edge s "bit_done" 1));
  fault "DIO1 first" (run_tx (action s "idle" 0 (Spec.tx Layout.Tx_op.load)));
  fault "ATN ignored" (run_tx ~atn (unmask (drop_edge s "settle" 0) "idle" 0 T.atn));
  let got, err, _, irq = talk ~tx:msg (drop_edge s "settle" 1) [] in
  fault "no error without a listener"
    (if irq then None else Some (Printf.sprintf "no IRQ (%d bytes, %s)" (List.length got) (Option.value err ~default:"no rule broken")));
  [%expect {|
    fault: T1 of 1 us                                                 caught: DAV 41 cycles after the data
    fault: does not wait for NRFD                                     caught: DAV low while a listener was not ready
    fault: does not wait for NDAC                                     caught: DAV high before every listener accepted
    fault: EOI never asserted                                         caught: 9 bytes, or wrong
    fault: DIO1 first                                                 caught: 9 bytes, or wrong
    fault: ATN ignored                                                caught: a byte started during ATN
    fault: no error without a listener                                caught: no IRQ (0 bytes, no rule broken)
    |}]
;;

(* ---- Check ---- *)

let pins ?(eoi = 1) ?(atn = 1) ~dio ~dav ~nrfd ~ndac () =
  dio land 7 lor (eoi lsl M.eoi) lor (dav lsl M.dav) lor (nrfd lsl M.nrfd) lor (ndac lsl M.ndac)
  lor (atn lsl M.atn)
;;

(** One transfer in the order of the event list; [prev] is what was on DIO before. Each step
    can be replaced by name. *)
let transfer ?(steps = fun _ w -> w) ?(t1 = 100) ~prev (byte, last) =
  let low b = lnot b land 0xFF in
  let eoi = if last then 0 else 1 in
  let p = pins ~eoi ~dio:(low byte) in
  List.concat_map
    [ "after DAV", [ pins ~dio:(low prev) ~dav:1 ~nrfd:0 ~ndac:1 (), 8 ]
    ; "NDAC low", [ pins ~dio:(low prev) ~dav:1 ~nrfd:0 ~ndac:0 (), 20 ]
    ; "settle", [ p ~dav:1 ~nrfd:0 ~ndac:0 (), t1 / 2; p ~dav:1 ~nrfd:1 ~ndac:0 (), t1 / 2 ]
    ; "valid", [ p ~dav:0 ~nrfd:1 ~ndac:0 (), 12 ]
    ; "accepting", [ p ~dav:0 ~nrfd:0 ~ndac:0 (), 30 ]
    ; "accepted", [ p ~dav:0 ~nrfd:0 ~ndac:1 (), 15 ]
    ]
    ~f:(fun (n, w) -> steps n w)
;;

let wave ?steps ?t1 m =
  let start = [ pins ~dio:7 ~dav:1 ~nrfd:0 ~ndac:0 (), 30 ] in
  let _, w =
    List.foldi m ~init:(0, start) ~f:(fun i (prev, w) (b, l) ->
      (* before the first byte NDAC is low already *)
      let steps n s =
        if i = 0 && String.equal n "after DAV" then [] else Option.value steps ~default:(fun _ s -> s) n s
      in
      b, w @ transfer ~steps ?t1 ~prev (b, l))
  in
  w @ [ pins ~dio:7 ~dav:1 ~nrfd:0 ~ndac:1 (), 8; pins ~dio:7 ~dav:1 ~nrfd:0 ~ndac:0 (), 30 ]
;;

let mon w = check ~host:P.monitor_host (P.monitor ()) w ~after:20
let seen = List.map ~f:(fun (b, l) -> lnot b land 7 lor if l then 0 else 8)

let%expect_test "Check: good transfers" =
  let r = mon (wave msg) in
  Stdio.print_s [%sexp (r : report)];
  ok "low bits and EOI" (List.equal Int.equal r.rx (seen msg));
  List.iter [ 82; 80; 78 ] ~f:(fun t1 ->
    Stdio.printf "T1 %d: %d violations\n" t1 (List.length (mon (wave ~t1 msg)).violations));
  (* a stalled listener is legal *)
  let slow n w = if String.equal n "accepting" then List.map w ~f:(fun (p, _) -> p, 70_000) else w in
  ok "stall" (List.is_empty (mon (wave ~steps:slow (List.take msg 2))).violations);
  [%expect {|
    ((rx (13 14 11 9 8 8 15 15 5)) (violations ()))
    T1 82: 0 violations
    T1 80: 0 violations
    T1 78: 7 violations
    |}]
;;

let%expect_test "Check: planted faults on the bus" =
  let v steps = monitor_verdict (mon (wave ~steps msg)) in
  let at name f n w = if String.equal n name then f w else w in
  ok "no violation without a fault" (Option.is_none (v (fun _ w -> w)));
  let bitx k = List.map ~f:(fun (p, c) -> p lxor (1 lsl k), c) in
  fault "T1 of 1 us" (monitor_verdict (mon (wave ~t1:40 msg)));
  let no_nrfd = List.map ~f:(fun (p, c) -> p land lnot (1 lsl M.nrfd), c) in
  fault "DAV low while NRFD is low" (v (fun n w -> at "valid" no_nrfd n (at "settle" no_nrfd n w)));
  fault "NRFD rises in the cycle DAV falls" (v (at "settle" no_nrfd));
  fault "NDAC high while NRFD is still high" (v (at "accepting" (bitx M.nrfd) |> fun f n w -> at "valid" (fun w -> w @ [ fst (List.hd_exn w) lor (1 lsl M.ndac), 12 ]) n (f n w)));
  fault "DAV withdrawn before NDAC is high" (v (at "accepted" (fun w -> (pins ~dio:0 ~dav:1 ~nrfd:0 ~ndac:0 (), 20) :: w)));
  fault "NRFD high before DAV is withdrawn" (v (at "accepted" (bitx M.nrfd)));
  fault "DIO1 changes while DAV is low" (v (at "accepting" (bitx M.dio1)));
  fault "DIO1 changes between two handshake steps"
    (v (at "accepting" (fun w -> [ fst (List.hd_exn w), 12 ] @ bitx M.dio1 w)));
  fault "DIO1 changes in the cycle DAV falls" (v (at "valid" (fun w -> bitx M.dio1 w @ w)));
  fault "EOI changes while DAV is low" (v (at "accepted" (bitx M.eoi)));
  (* DIO4-8 are not on the chip's pins: the wave is the same with and without this fault *)
  fault "DIO8 changes while DAV is low" (v (fun _ w -> w));
  [%expect {|
    fault: T1 of 1 us                                                 caught: UNEXPECTED in ready
    fault: DAV low while NRFD is low                                  caught: UNEXPECTED in ready
    fault: NRFD rises in the cycle DAV falls                          NOT CAUGHT
    fault: NDAC high while NRFD is still high                         caught: UNEXPECTED in valid
    fault: DAV withdrawn before NDAC is high                          caught: TIMEOUT in skew
    fault: NRFD high before DAV is withdrawn                          caught: UNEXPECTED in accepting
    fault: DIO1 changes while DAV is low                              caught: TIMEOUT in skew
    fault: DIO1 changes between two handshake steps                   caught: TIMEOUT in skew
    fault: DIO1 changes in the cycle DAV falls                        caught: TIMEOUT in skew
    fault: EOI changes while DAV is low                               caught: TIMEOUT in skew
    fault: DIO8 changes while DAV is low                              NOT CAUGHT
    |}]
;;
