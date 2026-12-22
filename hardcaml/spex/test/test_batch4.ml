(* RTL batch 4 (2026-12-18; ENGINE.md): inverted RX shift, running parity, the prescaler
   entry fix, the TX underrun flag, the execution digest and the proof tripwires. Every
   control bit is 0 after reset. Each test has its own oracle; RTL and model also run in
   lockstep. Planted bugs: mutation/mutate.py "B4:". *)

open! Base
open! Stdio
open Spex
open Layout
module H = Harness
module S = Spi_host

(* ---- prescaler entry (CSR 0x2D bit 4) ---- *)

(** Cycles from the edge into a /N location (which resets clock 0) to its [after k] edge. *)
let entry_delay ~ahead ~fix ~from_ ~into ~k ~wait =
  let open Spec in
  let spec =
    { name = "entry_rate"
    ; locs =
        [ loc "a" ~prescale:from_ [ edge ~goto:"b" (always |> pin_hi 0) (nop |> reset 0) ]
        ; loc "b" ~prescale:into [ edge ~goto:"c" (always |> after k) nop ]
        ; loc "c" []
        ]
    }
  in
  let t = H.create () in
  H.set t.i.host.pre_entry (Bool.to_int fix);
  H.set t.i.host.fetch_ahead (Bool.to_int ahead);
  H.load t spec;
  let pin = ref 0 in
  t.device <- (fun ~out:_ ~oe:_ -> !pin);
  H.start t ();
  H.cycles t (20 + wait);
  pin := 1;
  let taken = ref [] in
  while List.length !taken < 2 do
    H.cycle t;
    if H.getb t.o.status.taken then taken := t.cycle :: !taken
  done;
  match !taken with
  | [ b; a ] -> b - a
  | _ -> assert false
;;

let%expect_test "prescaler entry: a window into a /N location lasts its ticks" =
  List.iter [ 1, 8; 2, 64; 3, 512 ] ~f:(fun (into, n) ->
    List.iter [ false, false; true, false; true, true ] ~f:(fun (fix, ahead) ->
      let k = 4 in
      (* every phase of the free-running prescaler (twelve of them at /64 and /512) *)
      let d =
        List.map (List.range 0 n ~stride:(max 1 (n / 12))) ~f:(fun wait ->
          entry_delay ~ahead ~fix ~from_:0 ~into ~k ~wait)
      in
      let lo = List.reduce_exn d ~f:min
      and hi = List.reduce_exn d ~f:max in
      (* [after k] means k ticks: more than k - 1 and at most k ticks after the reset, plus the
         up to 3 cycles (2 of FETCH, 1 of decision) in which a tick can be missed *)
      printf "/1 into /%d, after %d, fix %b, fetch-ahead %b: %d to %d cycles (%d ticks = %d): %s\n" n k fix ahead lo hi
        k (k * n)
        (if lo > (k - 1) * n && hi <= (k * n) + 3 then "right" else "WRONG")));
  [%expect {|
    /1 into /8, after 4, fix false, fetch-ahead false: 12 to 19 cycles (4 ticks = 32): WRONG
    /1 into /8, after 4, fix true, fetch-ahead false: 28 to 35 cycles (4 ticks = 32): right
    /1 into /8, after 4, fix true, fetch-ahead true: 27 to 34 cycles (4 ticks = 32): right
    /1 into /64, after 4, fix false, fetch-ahead false: 71 to 130 cycles (4 ticks = 256): WRONG
    /1 into /64, after 4, fix true, fetch-ahead false: 199 to 258 cycles (4 ticks = 256): right
    /1 into /64, after 4, fix true, fetch-ahead true: 199 to 258 cycles (4 ticks = 256): right
    /1 into /512, after 4, fix false, fetch-ahead false: 540 to 1010 cycles (4 ticks = 2048): WRONG
    /1 into /512, after 4, fix true, fetch-ahead false: 1564 to 2034 cycles (4 ticks = 2048): right
    /1 into /512, after 4, fix true, fetch-ahead true: 1564 to 2034 cycles (4 ticks = 2048): right
    |}]
;;

(* A change seen in the first FETCH cycles of a /N location: its edge fires on entry and
   resets clock 0 to the change's age in the location's own ticks, so the next window is
   right too (with the old rate's age of 2 it would be 2 ticks, 1024 cycles, short). Into
   another location the entry restarts the clock again; only the self-loop keeps the age. *)
let%expect_test "prescaler entry: a pin change during entry" =
  List.iter [ 1, 8, false; 3, 512, false; 1, 8, true; 3, 512, true ] ~f:(fun (into, n, self) ->
    List.iter [ false; true ] ~f:(fun fix ->
      let k = 4 in
      let run wait =
        let open Spec in
        let t = H.create () in
        H.set t.i.host.pre_entry (Bool.to_int fix);
        H.load
          t
          { name = "entry_change"
          ; locs =
              [ loc "a" [ edge ~goto:"b" (always |> pin_hi 0) (nop |> reset 0) ]
              ; loc
                  "b"
                  ~prescale:into
                  [ edge
                      ~goto:(if self then "b" else "c")
                      (always |> rises 1)
                      (nop |> reset 0)
                  ; edge ~goto:"d" (always |> after k) nop
                  ]
              ; loc "c" ~prescale:into [ edge ~goto:"d" (always |> after k) nop ]
              ; loc "d" []
              ]
          };
        let pins = ref 0 in
        t.device <- (fun ~out:_ ~oe:_ -> !pins);
        H.start t ();
        H.cycles t (20 + wait);
        pins := 1;
        H.cycles t 1;
        (* pin 1 follows pin 0 by one cycle: seen in FETCH beat 0 of "b" *)
        pins := 3;
        let taken = ref [] in
        while List.length !taken < 3 do
          H.cycle t;
          if H.getb t.o.status.taken then taken := t.cycle :: !taken
        done;
        match !taken with
        | c :: b :: _ -> c - b
        | _ -> assert false
      in
      let d = List.map (List.range 0 n ~stride:(max 1 (n / 12))) ~f:run in
      let lo = List.reduce_exn d ~f:min
      and hi = List.reduce_exn d ~f:max in
      (* from the edge out of "b" (at most 5 cycles after the change) *)
      printf "/%d%s, after %d, fix %b: %d to %d cycles: %s\n" n (if self then " self-loop" else "") k fix lo hi
        (if lo > ((k - 1) * n) - 5 && hi <= (k * n) + 3 then "right" else "WRONG")));
  [%expect {|
    /8, after 4, fix false: 6 to 17 cycles: WRONG
    /8, after 4, fix true: 28 to 35 cycles: right
    /512, after 4, fix false: 534 to 1004 cycles: WRONG
    /512, after 4, fix true: 1558 to 2028 cycles: right
    /8 self-loop, after 4, fix false: 6 to 17 cycles: WRONG
    /8 self-loop, after 4, fix true: 22 to 33 cycles: right
    /512 self-loop, after 4, fix false: 534 to 1004 cycles: WRONG
    /512 self-loop, after 4, fix true: 1558 to 2028 cycles: right
    |}]
;;

(* ---- inverted shift and running parity ---- *)

(** Shift [bits] in one at a time, each paced by a TX token, pushing every 8; after the last
    bit go to "odd" or "even" by flag 6; from there a crc_init edge restarts the parity. *)
let parity_spec ~nbits ~restart =
  let open Spec in
  let name i = Printf.sprintf "b%d" i in
  let decide =
    [ edge ~goto:"odd" (always |> flag Flag.rx_parity) nop; edge ~goto:"even" always nop ]
  in
  { name = "parity"
  ; locs =
      List.concat
        (List.init nbits ~f:(fun i ->
           let next = if i = nbits - 1 then "decide" else name (i + 1) in
           let shift goto = edge ~goto (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load |> rx Rx_op.shift_msb ~pin:0) in
           if i % 8 = 7
           then
             [ loc (name i) [ shift (Printf.sprintf "p%d" i) ]
             ; loc (Printf.sprintf "p%d" i) [ edge ~goto:next always (nop |> rx Rx_op.push) ]
             ]
           else [ loc (name i) [ shift next ] ]))
      @ [ loc "decide" decide ]
      @ List.map [ "odd"; "even" ] ~f:(fun l ->
        loc l ~accepting:true
          [ edge ~goto:(name 0) (always |> pin_hi 7) (if restart then nop |> crc_init else nop) ])
  }
;;

let parity_run ~inv ~nbits ~words =
  let spec = parity_spec ~nbits ~restart:true in
  let t = H.create () in
  H.load t spec;
  H.apply_host t { Spec.Host.default with par_run = true; rx_inv = inv };
  let pins = ref 0 in
  t.device <- (fun ~out:_ ~oe:_ -> !pins);
  H.start t ();
  let rs = Random.State.make [| nbits |] in
  let wrong = ref 0
  and odd = ref 0
  and bad_bytes = ref 0 in
  for _ = 1 to words do
    let bits = List.init nbits ~f:(fun _ -> Random.State.int rs 2) in
    List.iter bits ~f:(fun b ->
      pins := b;
      H.cycles t 4;
      H.push_tx t [ 0 ];
      H.cycles t 14);
    let is_odd = List.sum (module Int) bits ~f:(fun b -> if inv then 1 - b else b) % 2 = 1 in
    let l = (List.nth_exn spec.locs (H.get t.o.status.cur_loc)).name in
    if is_odd then Int.incr odd;
    if not (String.equal l (if is_odd then "odd" else "even")) then Int.incr wrong;
    let want =
      List.chunks_of bits ~length:8
      |> List.filter ~f:(fun c -> List.length c = 8)
      |> List.map ~f:(List.fold ~init:0 ~f:(fun a b -> (2 * a) + if inv then 1 - b else b))
    in
    if not (List.equal Int.equal (H.drain_rx t) want) then Int.incr bad_bytes;
    pins := 0x80;
    H.cycles t 16;
    pins := 0
  done;
  printf "%d bits%s: %d words, %d odd; wrong parity %d, wrong bytes %d\n" nbits (if inv then ", inverted" else "")
    words !odd !wrong !bad_bytes
;;

let%expect_test "running parity over 5, 17 and 32 bits; inverted shifts" =
  List.iter [ 5; 17; 32 ] ~f:(fun nbits ->
    parity_run ~inv:false ~nbits ~words:12;
    parity_run ~inv:true ~nbits ~words:12);
  [%expect {|
    5 bits: 12 words, 5 odd; wrong parity 0, wrong bytes 0
    5 bits, inverted: 12 words, 7 odd; wrong parity 0, wrong bytes 0
    17 bits: 12 words, 3 odd; wrong parity 0, wrong bytes 0
    17 bits, inverted: 12 words, 9 odd; wrong parity 0, wrong bytes 0
    32 bits: 12 words, 6 odd; wrong parity 0, wrong bytes 0
    32 bits, inverted: 12 words, 6 odd; wrong parity 0, wrong bytes 0
    |}]
;;

(* a 4-pin group from pin 6 has two pins past the end: they read 0 inverted or not *)
let%expect_test "inverted group shift: the missing pins still read 0" =
  List.iter [ false; true ] ~f:(fun inv ->
    let open Spec in
    let t = H.create () in
    H.load t
      { name = "grp"
      ; locs =
          [ loc "a" [ edge ~goto:"b" (always |> after 8) (nop |> rx Rx_op.shift_msb ~pin:6) ]
          ; loc "b" [ edge ~goto:"c" always (nop |> rx Rx_op.push) ]
          ; loc "c" []
          ]
      };
    H.set t.i.host.rx_group ((2 lsl 3) lor 6);
    H.set t.i.host.rx_inv (Bool.to_int inv);
    t.device <- (fun ~out:_ ~oe:_ -> 0x40);
    H.start t ();
    H.cycles t 40;
    printf "inverted %b: %s\n" inv (String.concat ~sep:" " (List.map (H.drain_rx t) ~f:(Printf.sprintf "%02x"))));
  [%expect {|
    inverted false: 01
    inverted true: 02
    |}]
;;

(* ---- TX underrun ---- *)

let%expect_test "TX underrun: an engine load and a lane load from an empty FIFO, cleared by err_clear" =
  let open Spec in
  let show t what = printf "%s: underrun %d\n" what (H.get t.H.o.status.tx_underrun) in
  let t = H.create () in
  H.load t
    { name = "ld"; locs = [ loc "a" [ edge ~goto:"b" (always |> pin_hi 0) (nop |> tx Tx_op.load) ]; loc "b" [ edge ~goto:"a" (always |> pin_lo 0) nop ] ] };
  let pin = ref 0 in
  t.device <- (fun ~out:_ ~oe:_ -> !pin);
  H.start t ();
  H.push_tx t [ 0x55 ];
  let go () = pin := 1; H.cycles t 12; pin := 0; H.cycles t 12 in
  go ();
  show t "engine load with a byte there";
  go ();
  show t "engine load from the empty FIFO";
  H.pulse t t.i.host.err_clear 1;
  show t "after err_clear";
  let t = H.create () in
  H.load t (Protocols.can_tx ~pin:0 ~n:16 ());
  Test_can.set_lane t 0 { (Test_can.can_cfg ~dir:0 ~frame_bits:16 ()) with div_int = 16; readback = 0 };
  H.set t.i.host.pin_src Pin_src.lane0_and_engine;
  H.start t ();
  H.push_tx t [ 0x12 ];
  let first = ref None in
  for _ = 1 to 16 * 40 do
    H.cycle t;
    if H.getb t.o.status.tx_underrun && Option.is_none !first then first := Some t.model.lanes.(0).cnt
  done;
  show t "CAN lane, 16-bit frame, one byte given";
  printf "  first set at the lane's data bit %s\n" (match !first with Some n -> Int.to_string n | None -> "never");
  [%expect {|
    engine load with a byte there: underrun 0
    engine load from the empty FIFO: underrun 1
    after err_clear: underrun 0
    CAN lane, 16-bit frame, one byte given: underrun 1
      first set at the lane's data bit 9
    |}]
;;

(* ---- execution digest ---- *)

(* from the definition, not from the model: a 32-bit register as a list of bits, MSB first;
   per event 20 steps of x^32 + x^22 + x^2 + x + 1 over register xor (word, then 12 zeros) *)
let fold_digest d (taken, viol, kind, edge, loc, pins) =
  let bits v n = List.init n ~f:(fun k -> (v lsr (n - 1 - k)) land 1) in
  let word = [ taken; viol ] @ bits kind 2 @ bits (if taken = 1 then edge else 0) 2 @ bits loc 6 @ bits pins 8 @ List.init 12 ~f:(fun _ -> 0) in
  let x = List.map2_exn d word ~f:( lxor ) in
  Fn.apply_n_times ~n:20
    (fun r ->
      let top = List.hd_exn r in
      List.mapi (List.tl_exn r @ [ 0 ]) ~f:(fun i b ->
        let power = 31 - i in
        if List.mem [ 22; 2; 1; 0 ] power ~equal:Int.equal then b lxor top else b))
    x
;;

let value = List.fold ~init:0 ~f:(fun a b -> (2 * a) + b)

(** The UART transmitter sends [bytes]; the host pushes them after [lag] cycles; the watcher
    folds the digest from the status pulses. [pin] adds a fault: one bit of the bus flipped. *)
let digest_run ?(lag = 0) ?(flip = -2) ?(shift_time = 0) bytes =
  let t = H.create () in
  let spec = Protocols.uart_rx ~pin:0 ~n:16 in
  H.load t spec;
  let wave =
    List.concat_map bytes ~f:(fun b -> [ 0 ] @ List.init 8 ~f:(fun k -> (b lsr k) land 1) @ [ 1; 1 ])
    |> Array.of_list
  in
  let t0 = ref Int.max_value in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       let k = if t.H.cycle < !t0 then -1 else (t.H.cycle - !t0) / 16 in
       let b = if k >= 0 && k < Array.length wave then wave.(k) else 1 in
       0xFE lor if k = flip then 1 - b else b);
  H.cycles t (3 + shift_time);
  H.start t ~role:Role.check ();
  H.cycles t (40 + lag);
  t0 := t.cycle;
  let d = ref (List.init 32 ~f:(fun _ -> 0)) in
  let events = ref 0 in
  let loc = ref 0
  and pins = ref 0 in
  for _ = 1 to (16 * Array.length wave) + 60 do
    H.cycle t;
    let s = t.o.status in
    if H.getb s.taken || H.getb s.viol
    then (
      Int.incr events;
      d := fold_digest !d (H.get s.taken, H.get s.viol, (if H.getb s.viol then H.get s.viol_kind else 0), H.get s.taken_edge, !loc, !pins));
    (* the event's location and synchronised pins are those of the cycle before the pulse *)
    loc := H.get s.cur_loc;
    pins := t.model.pins_s
  done;
  let got = H.get t.o.status.digest in
  got, !events, got = value !d
;;

let%expect_test "execution digest: the definition, timing independence, one changed bit" =
  let msg = [ 0x55; 0xA3; 0x00; 0xFF ] in
  let show what (d, n, ok) = printf "%-34s %08x after %d events; oracle %s\n" what d n (if ok then "agrees" else "DIFFERS") in
  let base = digest_run msg in
  show "4 UART bytes" base;
  show "the same 777 cycles later" (digest_run ~lag:777 msg);
  show "another timestamp at start" (digest_run ~shift_time:1234 msg);
  show "one data bit flipped" (digest_run ~flip:14 msg);
  show "a stop bit low (violation path)" (digest_run ~flip:9 msg);
  let d0, _, _ = base in
  let same = List.filter (List.init 44 ~f:Fn.id) ~f:(fun k -> let d, _, _ = digest_run ~flip:k msg in d = d0) in
  printf "each of the 44 bit cells flipped in turn: %d change the digest; not cell %s\n" (44 - List.length same)
    (String.concat ~sep:" " (List.map same ~f:Int.to_string));
  [%expect {|
    4 UART bytes                       ac5bec5b after 44 events; oracle agrees
    the same 777 cycles later          ac5bec5b after 44 events; oracle agrees
    another timestamp at start         ac5bec5b after 44 events; oracle agrees
    one data bit flipped               bb680089 after 44 events; oracle agrees
    a stop bit low (violation path)    d397602f after 44 events; oracle agrees
    each of the 44 bit cells flipped in turn: 44 change the digest; not cell
    |}]
;;

(* ---- the new registers over SPI ---- *)

let%expect_test "batch 4 registers over SPI" =
  let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x")) in
  let t = S.create () in
  let csr a n = S.read t ~space:S.Space.csr ~addr:a n in
  printf "after reset: RX_MAP %s; 0x38-0x3F %s; 0x13 %s\n" (hex (csr 0x30 8)) (hex (csr 0x38 8)) (hex (csr 0x13 1));
  S.load t Spec.{ name = "und"; locs = [ loc "a" [ edge ~goto:"b" always (nop |> tx Tx_op.load) ]; loc "b" [] ] };
  S.start t ();
  S.ticks t 60;
  S.stop t;
  (* one event: edge 0 taken at location 0, pins as the pads read (pull-ups: ff) *)
  let want = value (fold_digest (List.init 32 ~f:(fun _ -> 0)) (1, 0, 0, 0, 0, 0xFF)) in
  let got = csr 0x38 4 in
  printf "one edge: digest %s (oracle %s); tripwires %s; 0x13 %s\n" (hex got)
    (if value (List.concat_map (List.rev got) ~f:(fun b -> List.init 8 ~f:(fun k -> (b lsr (7 - k)) land 1))) = want then "agrees" else "DIFFERS")
    (hex (List.map (csr 0x3C 1) ~f:(fun v -> v land 0x0F))) (hex (csr 0x13 1));
  S.write t ~space:S.Space.csr ~addr:0 [ 8 ];
  printf "after err_clear: 0x13 %s\n" (hex (csr 0x13 1));
  (* the tripwires cannot be set on the good engine: the port alone, its status inputs driven *)
  let module Sim = Hardcaml.Cyclesim.With_interface (Host_spi.I) (Host_spi.O) in
  let sim = Sim.create (Host_spi.create (Hardcaml.Scope.create ~flatten_design:true ())) in
  let i = Hardcaml.Cyclesim.inputs sim and o = Hardcaml.Cyclesim.outputs sim in
  let set r v = r := Hardcaml.Bits.of_int ~width:(Hardcaml.Bits.width !r) v in
  set i.st.trip 0b1010;
  set i.st.trace_full 1; (* V3: bits 7 and 6 of the same CSR *)
  set i.st.digest 0x12345678;
  set i.cs_n 1;
  let cyc n = for _ = 1 to n do Hardcaml.Cyclesim.cycle sim done in
  cyc 6;
  set i.cs_n 0;
  cyc 6;
  let byte b =
    List.fold (List.init 8 ~f:Fn.id) ~init:0 ~f:(fun a k ->
      set i.mosi ((b lsr (7 - k)) land 1);
      cyc 4;
      set i.sck 1;
      let m = Hardcaml.Bits.to_int !(o.miso) in
      cyc 4;
      set i.sck 0;
      (2 * a) + m)
  in
  let r = List.map [ 0x80; 0; 0x38; 0; 0; 0; 0; 0; 0 ] ~f:byte in
  printf "port alone, digest 12345678, tripwires 1010, trace full: %s\n" (hex (List.drop r 3));
  [%expect {|
    after reset: RX_MAP 00 01 02 03 04 05 06 07; 0x38-0x3F 00 00 00 00 00 00 00 ff; 0x13 00
    one edge: digest fd 0c f8 bf (oracle agrees); tripwires 00; 0x13 90
    after err_clear: 0x13 80
    port alone, digest 12345678, tripwires 1010, trace full: 78 56 34 12 8a 00
    |}]
;;

(** Every batch 4 option through the chip's pins (also recorded for the gate-level replay,
    test/vectors): two 4-pin shifts per byte from different RX map entries, a /8 location entered
    from /1, pin 1 following the parity flag, then the digest, tripwires and underrun flag. *)
let options_over_spi () =
  let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x")) in
  let t = S.create () in
  let csr a n = S.read t ~space:S.Space.csr ~addr:a n in
  let wr a l = S.write t ~space:S.Space.csr ~addr:a l in
  (* pins 2 to 7 step through a fixed pattern every 37 cycles *)
  t.device <- (fun ~out ~oe:_ -> (t.cycle / 37 * 0x2C land 0xFC) lor (out land 3));
  let open Spec in
  S.load t
    { name = "options"
    ; locs =
        [ loc "a" [ edge ~goto:"b" (always |> after 10) (nop |> reset 0) ]
        ; loc "b" ~prescale:1 [ edge ~goto:"c" (always |> after 3) (nop |> reset 0 |> rx Rx_op.shift_msb ~pin:1) ]
        ; loc "c" [ edge ~goto:"d" (always |> after 5) (nop |> reset 0 |> rx Rx_op.shift_msb ~pin:5) ]
        ; loc "d"
            [ edge ~goto:"a" (always |> after 5 |> flag Flag.rx_parity) (nop |> set 1 true |> reset 0 |> rx Rx_op.push)
            ; edge ~goto:"a" (always |> after 5) (nop |> set 1 false |> reset 0 |> rx Rx_op.push |> tx Tx_op.load)
            ]
        ]
    };
  wr 0x30 [ 0; (2 lsl 3) lor 2; 2; 3; 4; (2 lsl 3) lor 4; 6; 7 ];
  List.iter [ 0x00; 0x04; 0x08; 0x10; 0x1C ] ~f:(fun config2 ->
    wr 0x2D [ config2 ];
    S.start t ();
    S.ticks t 600;
    S.stop t;
    S.ticks t 4;
    let status = hex (csr 0x13 1) in
    let digest = hex (csr 0x38 4) and trip = hex (List.map (csr 0x3C 1) ~f:(fun v -> v land 0x0F)) in
    let rx = S.read t ~space:S.Space.rx ~addr:0 8 in
    printf "CONFIG2 %02x: RX %s; digest %s; tripwires %s; 0x13 %s\n" config2 (hex rx) digest trip status;
    wr 0 [ 8 ])
;;

let%expect_test "batch 4 options over SPI" =
  options_over_spi ();
  [%expect {|
    CONFIG2 00: RX 00 02 b5 65 18 cb 7d 20; digest 62 92 2e 17; tripwires 00; 0x13 90
    CONFIG2 04: RX d3 d6 86 38 eb 9e 41 f3; digest 46 44 40 ed; tripwires 00; 0x13 90
    CONFIG2 08: RX f6 a9 59 0c be 61 14 c7; digest e3 4e a4 2d; tripwires 00; 0x13 90
    CONFIG2 10: RX c9 9e eb 38 36 83 d3 20; digest f1 9d 9f 8e; tripwires 00; 0x13 90
    CONFIG2 1c: RX 7d cb 18 65 62 b2 00 5d; digest d2 d8 cc 16; tripwires 00; 0x13 90
    |}]
;;
