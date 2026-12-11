(* SSI (synchronous serial interface) absolute encoders: held-out round 2 (2026-12-11).

   The oracle is written from the public description of SSI [Source:
   en.wikipedia.org/wiki/Synchronous_Serial_Interface, read 2026-12-11], not from the
   specs: CLOCK and DATA idle high; the first falling clock edge makes the encoder freeze
   its value; with the first rising edge it puts out the MSB and with each further rising
   edge the next bit; after n rising edges the word is out, and with rising edge n + 1
   DATA goes low; it stays low for the monoflop time tm after the last clock edge, then
   goes high (ready). A clock before tm has passed gets the same word again
   (retransmission). Clock rates 100 kHz to 2 MHz. The page does not say on which edge the
   master samples; the oracle master reads DATA just before each falling edge 2 .. n + 1
   (the encoder changes it only after rising edges). tm is encoder specific (the page
   gives no value): 20 us here [Estimate, typical datasheet range 15-25 us, Memory].

   Engine: 40 MHz (u = 40 cycles per us), 13-bit encoder, 1 MHz clock (h = 20 cycles). *)
open! Base
open! Stdio
open Spex
module H = Harness

let u = 40
let clk = 0
let data = 1
let nbits = 13
let tm = 20 * u

(* ---- oracle: the encoder (a device that answers the master's clock) ---- *)
module Encoder = struct
  type t =
    { n : int
    ; tm : int
    ; dly : int (** cycles from a rising edge to the new DATA level *)
    ; values : int Queue.t
    ; mutable prev : int
    ; mutable ready : bool
    ; mutable word : int
    ; mutable k : int
    ; mutable last_edge : int
    ; mutable out : int
    ; mutable pending : (int * int) list
    ; mutable reads : int list (** words latched, in order *)
    }

  let create ?(dly = 2) ~n ~tm values =
    { n; tm; dly; values = Queue.of_list values; prev = 1; ready = true; word = 0; k = 0
    ; last_edge = 0; out = 1; pending = []; reads = [] }
  ;;

  let step e ~cycle ~clk =
    if e.prev = 1 && clk = 0
    then (
      if e.ready
      then (
        e.word <- Option.value (Queue.dequeue e.values) ~default:0;
        e.reads <- e.word :: e.reads;
        e.ready <- false;
        e.k <- 0)
      else if e.k > e.n then e.k <- 0 (* retransmission: the same word again *);
      e.last_edge <- cycle)
    else if e.prev = 0 && clk = 1
    then (
      e.k <- e.k + 1;
      let v = if e.k <= e.n then (e.word lsr (e.n - e.k)) land 1 else 0 in
      e.pending <- e.pending @ [ cycle + e.dly, v ];
      e.last_edge <- cycle);
    e.prev <- clk;
    (match e.pending with
     | (c, v) :: rest when c <= cycle ->
       e.out <- v;
       e.pending <- rest
     | _ -> ());
    if (not e.ready) && clk = 1 && cycle - e.last_edge >= e.tm && List.is_empty e.pending
    then (
      e.ready <- true;
      e.out <- 1);
    e.out
  ;;
end

(* ---- oracle: the master's side of the bus, judged from a trace of (clk, data) ---- *)
let check_master ~n ~tm (trace : (int * int) array) =
  let errs = ref [] and words = ref [] in
  let err fmt = Printf.ksprintf (fun s -> errs := s :: !errs) fmt in
  let hmin = u / 4 and hmax = 5 * u in
  (* clock edges: (cycle, new level) *)
  let edges =
    List.filter_mapi (Array.to_list trace) ~f:(fun i (c, _) ->
      if i > 0 && c <> fst trace.(i - 1) then Some (i, c) else None)
  in
  if fst trace.(0) <> 1 then err "clock does not idle high";
  (* bursts: split where the clock stays high longer than a half period may last *)
  let rec bursts acc cur = function
    | [] -> List.rev (if List.is_empty cur then acc else List.rev cur :: acc)
    | ((i, _) as e) :: rest ->
      (match cur with
       | (j, 1) :: _ when i - j > hmax -> bursts (List.rev cur :: acc) [ e ] rest
       | _ -> bursts acc (e :: cur) rest)
  in
  let last_end = ref None in
  List.iter (bursts [] [] edges) ~f:(fun b ->
    let first = fst (List.hd_exn b) in
    (match !last_end with
     | Some e when first - e < tm -> err "read at %d only %d cycles after the last (tm = %d)" first (first - e) tm
     | _ -> ());
    if snd trace.(first - 1) <> 1 then err "read at %d started while DATA was low (encoder not ready)" first;
    let bad =
      List.filter_map (List.zip_exn (List.drop_last_exn b) (List.tl_exn b)) ~f:(fun ((i, _), (j, _)) ->
        if j - i < hmin || j - i > hmax then Some (j - i) else None)
    in
    if not (List.is_empty bad)
    then
      err "read at %d: %d half periods outside %d..%d cycles (first %d)" first (List.length bad) hmin hmax
        (List.hd_exn bad);
    let falls = List.filter_map b ~f:(fun (i, c) -> if c = 0 then Some i else None) in
    let rises = List.count b ~f:(fun (_, c) -> c = 1) in
    if List.length falls <> n + 1 || rises <> n + 1
    then err "read at %d: %d falling and %d rising edges (want %d each)" first (List.length falls) rises (n + 1)
    else
      words
      := List.fold (List.tl_exn falls) ~init:0 ~f:(fun acc i -> (acc lsl 1) lor snd trace.(i - 1)) :: !words;
    last_end := Some (fst (List.last_exn b)));
  List.rev !words, List.rev !errs
;;

(* words from the master's RX bytes: ceil(n / 8) bytes per word, MSB first *)
let words_of_bytes ~n bytes =
  let per = (n + 7) / 8 in
  List.chunks_of bytes ~length:per
  |> List.map ~f:(fun bs -> List.fold bs ~init:0 ~f:(fun a b -> (a lsl 8) lor b) lsr ((8 * per) - n))
;;

let values = [ 0x1ABC; 0x0001; 0x1FFF; 0x0A5A ]

let run_master ?(label = "") spec =
  let enc = Encoder.create ~n:nbits ~tm values in
  let trace = ref [] in
  let r =
    Hr2.drive
      spec
      ~cycles:(5 * 1500)
      ~setup:(fun t -> H.push_tx t [ 0; 0; 0; 0 ])
      ~device:(fun ~cycle ~out ~oe ->
        let c = H.pin_level ~out ~oe clk in
        let d = Encoder.step enc ~cycle ~clk:c in
        trace := (c, d) :: !trace;
        (H.pullups ~out ~oe land lnot (1 lsl data)) lor (d lsl data))
  in
  let words, errs = check_master ~n:nbits ~tm (Array.of_list (List.rev !trace)) in
  printf "%sencoder latched %s\n" label (String.concat ~sep:" " (List.rev_map enc.reads ~f:(Printf.sprintf "%04x")));
  printf "%soracle read     %s\n" label (String.concat ~sep:" " (List.map words ~f:(Printf.sprintf "%04x")));
  printf "%sRX words        %s\n" label (String.concat ~sep:" " (List.map (words_of_bytes ~n:nbits r.rx) ~f:(Printf.sprintf "%04x")));
  List.iter errs ~f:(printf "%soracle: %s\n" label);
  Hr2.print_viols r
;;

let master () = Protocols.ssi_master ~clk ~data ~bits:nbits ~h:20 ~tp:(25 * u) ()

let%expect_test "SSI master (Drive): four reads of a 13-bit encoder at 1 MHz" =
  run_master (master ());
  [%expect {|
    encoder latched 1abc 0001 1fff 0a5a
    oracle read     1abc 0001 1fff 0a5a
    RX words        1abc 0001 1fff 0a5a
    violations: none
    |}]
;;

(* Planted faults in the master, each must be rejected by the oracle *)
let%expect_test "SSI master: planted faults" =
  let m = master () in
  (* 1. one clock period too few: the last bit is never clocked out *)
  run_master ~label:"[12 bits] " (Protocols.ssi_master ~clk ~data ~bits:12 ~h:20 ~tp:(25 * u) ());
  (* 2. a 2.5 MHz clock (half period 8 cycles = 200 ns, the standard's floor is 250 ns) *)
  run_master ~label:"[2.5 MHz] " (Protocols.ssi_master ~clk ~data ~bits:nbits ~h:8 ~tp:(25 * u) ());
  (* 3. no wait for the encoder: the read starts without the DATA-high (ready) check and
     with a pause of 2 us *)
  run_master
    ~label:"[no tm] "
    (Hr2.edit (Protocols.ssi_master ~clk ~data ~bits:nbits ~h:20 ~tp:(2 * u) ()) "idle" 0 (fun e ->
       { e with guard = { e.guard with mask = 0; value = 0 } }));
  (* 4. sampling on the rising edge: the last-bit window one half period early *)
  run_master ~label:"[early sample] " (Hr2.edit m "hi" 0 (Hr2.win ((((2 * nbits) - 1) * 20) - 21) ((((2 * nbits) - 1) * 20) - 21)));
  [%expect {|
    [12 bits] encoder latched 1abc 0001 1fff 0a5a
    [12 bits] oracle read
    [12 bits] RX words        1abc 0000 1ffe 0a5a
    [12 bits] oracle: read at 1001: 13 falling and 13 rising edges (want 14 each)
    [12 bits] oracle: read at 2502: 13 falling and 13 rising edges (want 14 each)
    [12 bits] oracle: read at 4003: 13 falling and 13 rising edges (want 14 each)
    [12 bits] oracle: read at 5504: 13 falling and 13 rising edges (want 14 each)
    violations: none
    [2.5 MHz] encoder latched 1abc 0001 1fff 0a5a
    [2.5 MHz] oracle read     1abc 0001 1fff 0a5a
    [2.5 MHz] RX words        1abc 0001 1fff 0a5a
    [2.5 MHz] oracle: read at 1001: 27 half periods outside 10..200 cycles (first 8)
    [2.5 MHz] oracle: read at 2218: 27 half periods outside 10..200 cycles (first 8)
    [2.5 MHz] oracle: read at 3435: 27 half periods outside 10..200 cycles (first 8)
    [2.5 MHz] oracle: read at 4652: 27 half periods outside 10..200 cycles (first 8)
    violations: none
    [no tm] encoder latched 1abc
    [no tm] oracle read
    [no tm] RX words        1abc 1abc 1abc 1abc
    [no tm] oracle: read at 81: 56 falling and 56 rising edges (want 14 each)
    violations: none
    [early sample] encoder latched 1abc
    [early sample] oracle read
    [early sample] RX words        1abc 0af1 0bc6 0f1a 1c6a 11ab 06af 1abc 0af1 0bc6
    [early sample] oracle: read at 1001: 163 falling and 162 rising edges (want 14 each)
    violations: none
    |}]
;;

(* ---- Check: the bus as the oracle's master and encoder make it, with faults ---- *)
let bus ?(h = 20) ?(n = nbits) ?(gap = 30 * u) ?(fault = fun ~read:_ ~cycle:_ cd -> cd) words =
  let enc = Encoder.create ~n:nbits ~tm words in
  let out = ref [] and cycle = ref 0 in
  let emit read c =
    let d = Encoder.step enc ~cycle:!cycle ~clk:c in
    let c, d = fault ~read ~cycle:!cycle (c, d) in
    out := (c lor (d lsl 1) lor 0xFC) :: !out;
    Int.incr cycle
  in
  List.iteri words ~f:(fun read _ ->
    for _ = 1 to gap do emit read 1 done;
    for _ = 1 to n + 1 do
      for _ = 1 to h do emit read 0 done;
      for _ = 1 to h do emit read 1 done
    done);
  for _ = 1 to gap do emit (List.length words) 1 done;
  Array.of_list (List.rev !out)
;;

let monitor () =
  Protocols.ssi_monitor ~clk ~data ~bits:nbits ~hmin:(u / 4) ~hmax:(5 * u) ~tm_min:(15 * u) ~tm_max:(30 * u) ~dly:u ()
;;

let run_check ?label wave =
  let r = Hr2.check ~host:(Protocols.ssi_monitor_host ~bits:nbits) (monitor ()) wave in
  Option.iter label ~f:(printf "%s: ");
  printf "RX words %s\n" (String.concat ~sep:" " (List.map (words_of_bytes ~n:nbits r.rx) ~f:(Printf.sprintf "%04x")));
  Hr2.print_viols r
;;

let%expect_test "SSI monitor (Check): clean reads" =
  run_check (bus values);
  (* a 100 kHz clock and a 2 MHz one *)
  run_check (bus ~h:200 [ 0x1234 ]);
  run_check (bus ~h:10 [ 0x0F0F ]);
  [%expect {|
    RX words 1abc 0001 1fff 0a5a
    violations: none
    RX words 1234
    violations: none
    RX words 0f0f
    violations: none
    |}]
;;

(* read r starts at r * 1760: 1200 cycles of idle, then 14 clock periods of 40 cycles
   (low first); rising edge n + 1 is at 1740 into the read *)
let%expect_test "SSI monitor: planted bus faults" =
  let read r = r * 1760 in
  (* 1. DATA glitches for 3 cycles while the clock is low (read 1, period 5) *)
  run_check ~label:"glitch"
    (bus values ~fault:(fun ~read:_ ~cycle (c, d) ->
       let k = cycle - (read 1 + 1200 + 200 + 5) in
       if k >= 0 && k < 3 then c, 1 - d else c, d));
  (* 2. the clock stops high for 10 us in the middle of read 2 (period 6) *)
  let w = bus values in
  let at = read 2 + 1200 + 240 + 25 in
  let stall = Array.concat [ Array.sub w ~pos:0 ~len:at; Array.create ~len:400 w.(at - 1); Array.sub w ~pos:at ~len:(Array.length w - at) ] in
  run_check ~label:"stall" stall;
  (* 3. a burst one clock short: 13 periods *)
  run_check ~label:"short burst" (bus ~n:(nbits - 1) [ 0x1ABC ]);
  (* 4. the monoflop ends after 5 us: the encoder raises DATA early *)
  run_check ~label:"short tm"
    (bus [ 0x1ABC; 0x0001 ] ~fault:(fun ~read:_ ~cycle (c, d) -> if cycle >= 1740 + 200 && cycle < 1740 + 800 then c, 1 else c, d));
  (* 5. DATA stays high after rising edge n + 1 (an encoder that does not answer) *)
  run_check ~label:"no low after the word"
    (bus [ 0x1FFF ] ~fault:(fun ~read:_ ~cycle:_ (c, _) -> c, 1));
  [%expect {|
    glitch: RX words 1abc 0001 1fff 0a5a
    violation: UNEXPECTED at l0, t=3168
    violation: UNEXPECTED at l0, t=3171
    stall: RX words 1abc 0001 0a5a
    violation: TIMEOUT at stall, t=5191
    short burst: RX words 001a
    violation: TIMEOUT at stall, t=1911
    short tm: RX words 1abc 0001
    violation: UNEXPECTED at mono, t=1943
    violation: TIMEOUT at mono, t=2944
    no low after the word: RX words 1fff
    violation: TIMEOUT at mono, t=2944
    |}]
;;
