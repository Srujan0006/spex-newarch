(* Ethernet align mode (V4; ENGINE.md, Ethernet align mode). The line comes from Eth_8023, an 802.3
   transmitter model that does not use the lane: Manchester half bits placed in continuous time (tenths of a
   cycle) from a random phase, each edge moved by up to 10 ns either way. One lane or the whole chip, RTL and
   model in lockstep. Expected bytes and results come from the encoder, not from the model.
   Planted bugs: mutation/mutate.py, "V4: ...". *)
open! Base
open! Stdio
open Spex
open Layout
module H = Harness
module E = Eth_8023
module L = Test_lane
module P = Test_packet
module M = Model

let rd = 2
let cfg = Protocols.eth10_rx_v2_lane ~rd
let halves bytes = Array.of_list (E.manchester_halves bytes)
let idle n = Array.create ~len:n 1
let wire f = halves (E.preamble @ f)
let random_frame rs n =
  let d = List.init (n - 4) ~f:(fun _ -> Random.State.int rs 256) in
  d @ E.fcs d

let lost h a = Array.subo a ~pos:h

(** The line as a function of time (tenths of a cycle), which must not go back. *)
let line ?(j = 4) ?(ppm = 0) ~rs ~from hs =
  let t0 = (10 * from) + Random.State.int rs 10 in
  let edges = Queue.create () in
  let level = ref 1 in
  let place k v =
    if v <> !level
    then (
      let t = 20 * k in
      Queue.enqueue edges (t0 + t + (t * ppm / 1_000_000) + Random.State.int rs ((2 * j) + 1) - j, v);
      level := v)
  in
  Array.iteri hs ~f:place;
  place (Array.length hs) 1;
  let now = ref 1 in
  fun t ->
    while (match Queue.peek edges with Some (at, _) -> at <= t | None -> false) do
      now := snd (Queue.dequeue_exn edges)
    done;
    !now

type got =
  { bytes : int list
  ; ok : bool
  ; hit : bool
  }

(** One lane: GO, the line, END after [quiet] cycles with no change once the line is over (8 is the
    spec's). [go_at]: a second GO in that cycle. [rearm]: GO again, as eth10_rx_v2, when the line goes
    quiet after a pattern with no good FCS. *)
let lane_run ?(cfg = cfg) ?j ?ppm ?(quiet = 8) ?go_at ?(rearm = false) ~seed hs =
  let rs = Random.State.make [| seed; 41 |] in
  let l = L.create cfg in
  let line = line ?j ?ppm ~rs ~from:20 hs in
  let over = 20 + (2 * Array.length hs) - 4 in
  let k = ref 0
  and since = ref 0
  and last = ref 1
  and ended = ref false in
  while not !ended do
    let half = line ((10 * !k) + 4) in
    let v = line ((10 * !k) + 9) in
    if v <> !last then since := 0 else Int.incr since;
    last := v;
    (* the lane sees the pin a cycle after its first flop *)
    ended := !k > over && !since = quiet + 1;
    let pin b = 0xFF land lnot (1 lsl rd) lor (b lsl rd) in
    let again =
      Option.exists go_at ~f:(Int.equal !k)
      || (rearm && (not !ended) && !since > quiet && l.L.model.sync_hit && not l.L.model.crc_ok)
    in
    L.cycle ~half:(pin half) l ~pins:(pin v) { Lane_model.no_cmd with go = !k = 5 || again; end_ = !ended };
    (* a push in the GO's own cycle is still the old frame's (the packet unit's rule) *)
    if again then Queue.clear l.L.rx;
    Int.incr k
  done;
  L.cycle l ~pins:0xFF Lane_model.no_cmd;
  L.cycle l ~pins:0xFF Lane_model.no_cmd;
  { bytes = Queue.to_list l.rx; ok = l.model.crc_ok; hit = l.model.sync_hit }

let good f g = g.ok && g.hit && List.equal Int.equal g.bytes f

let%expect_test "0 to 7.5 preamble bits lost, in half bits; then as far as it goes" =
  let rate h =
    List.count (List.range 0 20) ~f:(fun seed ->
      let rs = Random.State.make [| seed; h |] in
      let f = random_frame rs (64 + (seed % 5)) in
      good f (lane_run ~seed:((100 * h) + seed) (lost h (wire f))))
  in
  printf "good of 20, 0 to 15 half bits lost:";
  for h = 0 to 15 do printf " %d" (rate h) done;
  printf "\n40, 45, 48.5, 50 bits lost:";
  List.iter [ 80; 90; 97; 100 ] ~f:(fun h -> printf " %d" (rate h));
  printf "\n";
  [%expect {|
    good of 20, 0 to 15 half bits lost: 20 20 20 20 20 20 20 20 20 20 20 20 20 20 20 20
    40, 45, 48.5, 50 bits lost: 20 20 0 0
    |}]

let%expect_test "lengths, clock offset, other dividers" =
  let bad =
    List.filter [ 64; 65; 66; 67; 71; 100; 511; 1000; 1517; 1518 ] ~f:(fun n ->
      let rs = Random.State.make [| n |] in
      let f = random_frame rs n in
      not (good f (lane_run ~seed:n ~ppm:(if n % 2 = 0 then 100 else -100) (lost (n % 4) (wire f)))))
  in
  printf "wrong lengths: %s\n" (String.concat ~sep:" " (List.map bad ~f:Int.to_string));
  (* dividers 8 and 9, the half bits 4 or 4.5 cycles long; a half bit of the preamble lost *)
  let f = random_frame (Random.State.make [| 3 |]) 64 in
  let stretch = Array.concat_map ~f:(fun v -> [| v; v |]) in
  printf "divider 8: %b\n" (good f (lane_run ~cfg:{ cfg with div_int = 8 } ~quiet:16 ~seed:3 (stretch (lost 1 (wire f)))));
  [%expect {|
    wrong lengths:
    divider 8: true
    |}]

let%expect_test "every one-bit error in a 64-byte frame is refused, with the right count" =
  let f = random_frame (Random.State.make [| 9 |]) 64 in
  let r =
    List.init 512 ~f:(fun b ->
      let g = List.mapi f ~f:(fun i x -> if i = b / 8 then x lxor (1 lsl (b % 8)) else x) in
      let r = lane_run ~seed:b (wire g) in
      r.ok, List.equal Int.equal r.bytes g)
  in
  printf "called good %d, stored exactly as sent %d of 512\n" (List.count r ~f:fst) (List.count r ~f:snd);
  [%expect {| called good 0, stored exactly as sent 512 of 512 |}]

let%expect_test "idle bits after the frame, and a late END" =
  let f = random_frame (Random.State.make [| 11 |]) 64 in
  List.iter [ 8; 16; 24; 28; 36; 44 ] ~f:(fun quiet ->
    let rs = List.init 20 ~f:(fun seed -> lane_run ~quiet ~seed (wire f)) in
    printf "END after %d quiet cycles: good %d of 20, bytes stored %s\n" quiet (List.count rs ~f:(good f))
      (String.concat ~sep:" "
         (List.map (List.dedup_and_sort ~compare:Int.compare (List.map rs ~f:(fun r -> List.length r.bytes))) ~f:Int.to_string)));
  [%expect {|
    END after 8 quiet cycles: good 20 of 20, bytes stored 64
    END after 16 quiet cycles: good 20 of 20, bytes stored 64
    END after 24 quiet cycles: good 20 of 20, bytes stored 64
    END after 28 quiet cycles: good 20 of 20, bytes stored 64
    END after 36 quiet cycles: good 0 of 20, bytes stored 65
    END after 44 quiet cycles: good 0 of 20, bytes stored 65
    |}]

let%expect_test "what must not look like a frame, or like the wrong one" =
  let show what r = printf "%s: pattern %b, crc_ok %b, %d bytes\n" what r.hit r.ok (List.length r.bytes) in
  (* the idle line reads 1 1, which completes the pattern *)
  let rs = Random.State.make [| 12 |] in
  show "a preamble that just stops" (lane_run ~seed:1 (halves (List.init 8 ~f:(fun _ -> 0x55))));
  show "a short preamble that stops" (lane_run ~seed:1 (halves [ 0x55 ]));
  let f = random_frame rs 64 in
  let whole = f @ List.init 40 ~f:(fun _ -> Random.State.int rs 256) in
  let bad = List.mapi (whole @ E.fcs whole) ~f:(fun i b -> if i = 100 then b lxor 1 else b) in
  show "damaged frame whose first 64 bytes are a good frame" (lane_run ~seed:2 (wire bad));
  let inside = E.preamble @ List.init 60 ~f:(fun k -> k) @ E.preamble in
  let g = inside @ E.fcs inside in
  let r = lane_run ~seed:3 (wire g) in
  show "a whole preamble inside the data" r;
  printf "  as sent %b\n" (good g r);
  (* a data bit with no change in its middle: only that frame's bit is lost, the grid does not move *)
  let hs = wire f in
  let at = 2 * (64 + 200) in
  hs.(at + 1) <- hs.(at);
  let r = lane_run ~j:0 ~seed:4 hs in
  let wrong = List.map2_exn f r.bytes ~f:(fun a b -> Int.popcount (a lxor b)) |> List.sum (module Int) ~f:Fn.id in
  show "one data bit with no mid-bit change" r;
  printf "  bits that differ from the frame sent: at most one: %b\n" (wrong <= 1);
  (* GO in the middle of a frame: the rest is not a frame; the lane then takes the next one *)
  let next = random_frame rs 70 in
  let r = lane_run ~seed:5 ~go_at:800 (Array.concat [ wire f; idle 192; wire next ]) in
  printf "GO in the middle of a frame, then a good frame: %b\n" (good next r);
  [%expect {|
    a preamble that just stops: pattern true, crc_ok false, 0 bytes
    a short preamble that stops: pattern false, crc_ok false, 0 bytes
    damaged frame whose first 64 bytes are a good frame: pattern true, crc_ok false, 108 bytes
    a whole preamble inside the data: pattern true, crc_ok true, 80 bytes
      as sent true
    one data bit with no mid-bit change: pattern true, crc_ok false, 64 bytes
      bits that differ from the frame sent: at most one: true
    GO in the middle of a frame, then a good frame: true
    |}]

(** Good frames of [n] after a burst of 21 to 220 random half bits and [gap] idle ones. *)
let after_noise ~n ~gap =
  List.count (List.range 0 n) ~f:(fun seed ->
    let rs = Random.State.make [| seed; gap; 77 |] in
    let f = random_frame rs 64 in
    let noise = Array.init (21 + Random.State.int rs 200) ~f:(fun _ -> Random.State.int rs 2) in
    good f (lane_run ~rearm:true ~seed (Array.concat [ noise; idle gap; wire f ])))

let%expect_test "noise right before a good frame, with no quiet time" =
  printf "good of 100, with 0, 1, 2, 3 and 20 idle half bits between:";
  List.iter [ 0; 1; 2; 3; 20 ] ~f:(fun gap -> printf " %d" (after_noise ~n:100 ~gap));
  printf "\n";
  [%expect {| good of 100, with 0, 1, 2, 3 and 20 idle half bits between: 100 100 100 100 100 |}]

let%expect_test "align mode without the residual: NRZ, a sync word, then a counted frame" =
  (* 2-FSK style: sync 0x2DD4 MSB first, a 4-bit length field, bytes, CRC-16/CCITT (init 0x1D0F) counted *)
  let data = [ 0x31; 0x9C; 0x05 ] in
  let bits_msb w v = List.init w ~f:(fun k -> (v lsr (w - 1 - k)) land 1) in
  let body = bits_msb 4 (List.length data) @ List.concat_map data ~f:(bits_msb 8) in
  let crc =
    List.fold body ~init:0x1D0F ~f:(fun c b ->
      ((c lsl 1) land 0xFFFF) lxor if (c lsr 15) lxor b = 1 then 0x1021 else 0)
  in
  let sent = List.concat [ bits_msb 24 0xAAAAAA; bits_msb 16 0x2DD4; body; bits_msb 16 crc; [ 1; 1; 1; 1 ] ] in
  let c =
    { cfg with
      code = Code.nrz; div_int = 10; lsb_first = 0; crc_resid = 0; poly = 0x1021 lsl 16; init = 0x1D0F lsl 16; crc_width = 16
    ; sync = 0x2DD4; len_en = 1; len_pos = 3; len_max = 15; skip = 4; frame_bits = 124 }
  in
  let l = L.create c in
  let step pins k = L.cycle l ~pins k in
  for _ = 1 to 5 do step 0xFF Lane_model.no_cmd done;
  step 0xFF { Lane_model.no_cmd with go = true };
  List.iteri (1 :: sent) ~f:(fun i b ->
    for k = 1 to 10 do
      step (0xFF land lnot (1 lsl rd) lor (b lsl rd)) { Lane_model.no_cmd with crc = i = 3 && k = 1 }
    done);
  printf "bytes %s, crc_ok %b, done %b\n" (String.concat ~sep:" " (List.map (Queue.to_list l.rx) ~f:(Printf.sprintf "%02x")))
    l.model.crc_ok (Lane_model.equal_mode l.model.mode Done);
  [%expect {| bytes 31 9c 05, crc_ok true, done true |}]

let%expect_test "random settings with align on, lane RTL against model" =
  let hits = ref 0 and pushes = ref 0 and slips = ref 0 and oks = ref 0 in
  for seed = 1 to 300 do
    let rs = Random.State.make [| seed; 43 |] in
    let int n = Random.State.int rs n in
    let c = L.random_cfg rs in
    let c =
      { c with
        dir = Bool.to_int (int 10 <> 0); align = Bool.to_int (int 8 <> 0); code = (if int 3 = 0 then int 4 else 2)
      ; div_int = 4 + int 8; clk_pin_en = Bool.to_int (int 8 = 0); sync_mask = (1 lsl int 6) - 1
      ; frame_bits = (if int 8 = 0 then 0 else int 200); samp_lane = Bool.to_int (int 8 = 0)
      ; stuff = (if int 3 = 0 then int 3 else 0) }
    in
    (* some with a CRC that comes out right: a zero polynomial and the constant as its start *)
    let c = if int 4 = 0 then { c with poly = 0; init = crc32_residual lsr 1 lor (int 2 lsl 31); crc_resid = 1 } else c in
    let c = if int 4 = 0 then { c with init = 0; poly = crc32_residual; crc_resid = 1 } else c in
    let l = L.create c in
    let pins = ref 0xFF in
    for _ = 1 to 1500 do
      let bit = 1 lsl c.data_pin in
      if int 4 = 0 then pins := !pins lxor bit;
      if int 10 = 0 then pins := !pins lxor (1 lsl int 8);
      if int 40 = 0 && Queue.length l.L.fifo < 8 then Queue.enqueue l.fifo (int 256);
      let k : Lane_model.cmd =
        match int 200 with
        | 0 | 1 -> { Lane_model.no_cmd with go = true }
        | 2 -> { Lane_model.no_cmd with end_ = true }
        | 3 -> { Lane_model.no_cmd with crc = true }
        | 4 when int 3 = 0 -> { Lane_model.no_cmd with reset = true }
        | _ -> Lane_model.no_cmd
      in
      let was = l.model.hunt in
      let half = if int 2 = 0 then !pins else l.prev_pins in
      L.cycle ~half ~samp:(int 5 = 0) l ~pins:!pins k;
      if was && (not l.model.hunt) && not k.go then Int.incr hits;
      if l.model.slip then Int.incr slips;
      if l.model.crc_ok && c.align = 1 && c.crc_resid = 1 then Int.incr oks
    done;
    pushes := !pushes + Queue.length l.rx
  done;
  H.reached "align" [ "patterns", !hits, 200; "bytes", !pushes, 200; "slip", !slips, 200; "crc_ok in residual mode", !oks, 20 ];
  printf "patterns found %d, bytes %d, cycles with slip %d, cycles with crc_ok in residual mode %d\n" !hits !pushes !slips !oks;
  [%expect {| patterns found 1866, bytes 1118, cycles with slip 9931, cycles with crc_ok in residual mode 136 |}]

(* ---- the chip: eth10_rx_v2 ---- *)

let spec = Protocols.eth10_rx_v2 ~rd ()
let regions = Array.of_list Protocols.eth10_rx_v2_regions

type chip =
  { d : H.t
  ; rs : Random.State.t
  ; mutable next : int (** the region the host reads next *)
  ; mutable line : int -> int
  }

let byte (d : H.t) a =
  ignore (P.host d ~we:false ~addr:a ~data:0 : int);
  M.pkt_rdata d.model

let chip ?(give = 2) seed =
  let d = P.create () in
  let spec_locs = List.length spec.locs in
  P.load ~rx_lanes:[ 0; 1 ] d ~spec_locs spec;
  H.apply_host d Protocols.eth10_rx_v2_host;
  Array.iter regions ~f:(fun (l, start, len) ->
    P.set_pkt d l ~start ~len;
    Test_can.set_lane d l cfg);
  H.set d.i.host.rx_wm 31;
  let c = { d; rs = Random.State.make [| seed |]; next = 0; line = Fn.const 1 } in
  let pin v = 0xFF land lnot (1 lsl rd) lor (v lsl rd) in
  d.device
  <- (fun ~out:_ ~oe:_ ->
       let k = d.cycle in
       d.half <- Some (pin (c.line ((10 * k) + 4)));
       pin (c.line ((10 * k) + 9)));
  P.start d;
  H.push_tx d (List.init give ~f:(Fn.const 0));
  H.cycles d 40;
  c

(** Put [hs] on the line and run until it is over and [after] cycles more. *)
let send ?(after = 30) c hs =
  c.line <- line ~rs:c.rs ~from:(c.d.cycle + 4) hs;
  H.cycles c.d (4 + (2 * Array.length hs) + after)

let notices c = List.length (H.drain_rx c.d)

(** The host: read the next region in turn; [give]: hand it back. *)
let read ?(give = true) c =
  let _, start, _ = regions.(c.next) in
  let n = M.pkt_cnt c.d.model c.next in
  let bytes = List.init n ~f:(fun k -> byte c.d (start + k)) in
  if give then H.push_tx c.d [ 0 ];
  c.next <- 1 - c.next;
  bytes

let same = List.equal Int.equal
let bad_count c = c.d.model.cnt

let%expect_test "eth10_rx_v2: size, and the store it leaves" =
  let n = List.length spec.locs in
  let records = (Spec.region spec).records in
  printf "%d locations, bytes 0 to %d\n" n ((32 * records) - 1);
  Array.iter regions ~f:(fun (l, s, len) -> printf "region %d: bytes %d to %d, %d\n" l s (s + len - 1) len);
  let check rs = match Loader.packet_regions ~records rs with Ok () -> "accepted" | Error e -> e in
  printf "loader: %s\n" (check Protocols.eth10_rx_v2_regions);
  printf "one byte of overlap: %s\n" (check [ 0, 1024, 1537; 1, 2560, 1536 ]);
  printf "with 32 records: %s; with 33: %s\n" (match Loader.packet_regions ~records:32 Protocols.eth10_rx_v2_regions with Ok () -> "accepted" | Error e -> e)
    (match Loader.packet_regions ~records:33 Protocols.eth10_rx_v2_regions with Ok () -> "accepted" | Error e -> e);
  [%expect {|
    4 locations, bytes 0 to 255
    region 0: bytes 1024 to 2559, 1536
    region 1: bytes 2560 to 4095, 1536
    loader: accepted
    one byte of overlap: lanes 0 and 1: regions overlap
    with 32 records: accepted; with 33: lane 0: region starts at 1024, inside the spec region (ends at 1056)
    |}]

let%expect_test "eth10_rx_v2: two 1518-byte frames at the minimum gap, a third is lost, then it goes on" =
  let c = chip 1 in
  let f = Array.init 4 ~f:(fun _ -> random_frame c.rs 1518) in
  (* 9.6 us: 96 bits, 192 half bits; the host reads nothing until all three are over *)
  send c (Array.concat [ wire f.(0); idle 192; wire f.(1); idle 192; wire f.(2) ]);
  let n = notices c in
  let a = read c in
  let b = read c in
  printf "notices %d; first %b, second %b\n" n (same a f.(0)) (same b f.(1));
  H.cycles c.d 40;
  send c (wire f.(3));
  let n = notices c in
  printf "the next frame: notices %d, %b; bad frames %d, violations %d\n" n (same (read c) f.(3)) (bad_count c)
    (List.length (H.drain_vlog c.d));
  [%expect {|
    notices 2; first true, second true
    the next frame: notices 1, true; bad frames 0, violations 0
    |}]

let%expect_test "eth10_rx_v2: bad frames and noise are counted or ignored, and never reach the host" =
  let c = chip 2 in
  let good = Array.init 3 ~f:(fun k -> random_frame c.rs (64 + k)) in
  let bad = List.mapi good.(1) ~f:(fun i b -> if i = 20 then b lxor 4 else b) in
  let noise = Array.init 101 ~f:(fun _ -> Random.State.int c.rs 2) in
  let show what = printf "%s: notices %d, bad frames %d\n" what (notices c) (bad_count c) in
  send c noise;
  show "noise";
  send c (wire bad);
  show "a bad FCS";
  send c (Array.concat [ wire bad; idle 192; wire bad; idle 192; wire good.(0) ]);
  show "two bad frames and a good one, minimum gaps";
  printf "  read back %b\n" (same (read c) good.(0));
  send c (Array.subo (wire good.(1)) ~len:400);
  show "a frame cut short, as by a collision";
  send c (Array.concat [ noise; wire good.(2) ]);
  show "noise, then at once a good frame";
  printf "  read back %b; violations %d\n" (same (read c) good.(2)) (List.length (H.drain_vlog c.d));
  [%expect {|
    noise: notices 0, bad frames 0
    a bad FCS: notices 0, bad frames 1
    two bad frames and a good one, minimum gaps: notices 1, bad frames 3
      read back true
    a frame cut short, as by a collision: notices 0, bad frames 4
    noise, then at once a good frame: notices 1, bad frames 4
      read back true; violations 0
    |}]

let%expect_test "eth10_rx_v2: a frame cut at every half bit, then a good one" =
  (* the idle bits after the cut fill a byte at any moment, also in the cycle of the GO that arms the lane
     again: that byte must not become the next frame's first *)
  let c = chip 5 in
  let wrong = ref 0 in
  for cut = 400 to 447 do
    let f = random_frame c.rs 64 and g = random_frame c.rs 64 in
    send c (Array.concat [ Array.subo (wire f) ~len:cut; idle 192; wire g ]);
    if notices c <> 1 || not (same (read c) g) then Int.incr wrong;
    H.cycles c.d 40
  done;
  printf "wrong %d of 48, bad frames %d\n" !wrong (bad_count c);
  [%expect {| wrong 0 of 48, bad frames 48 |}]

let%expect_test "eth10_rx_v2: a frame too long for its region leaves the other region alone" =
  let c = chip 3 in
  let f0 = random_frame c.rs 1518 and long = random_frame c.rs 1600 in
  let _, s0, _ = regions.(0) and _, s1, _ = regions.(1) in
  (* lane 0's region ends where lane 1's begins, and lane 1's at the end of the store *)
  let mark = List.init 8 ~f:(fun k -> 0xA0 + k) in
  List.iteri mark ~f:(fun k v -> ignore (P.host c.d ~we:true ~addr:(s1 + k) ~data:v : int));
  send c (wire long);
  let drops = M.(c.d.model.drops.(0)) in
  printf "too long for region 0: notices %d, count %d, dropped %d, region 1 untouched %b\n" (notices c)
    (M.pkt_cnt c.d.model 0) drops (same mark (List.init 8 ~f:(fun k -> byte c.d (s1 + k))));
  ignore (read c : int list);
  H.cycles c.d 40;
  send c (wire f0);
  let first = List.init 1536 ~f:(fun k -> byte c.d (s0 + k)) in
  printf "then a good frame in region 1: %b, region 0 still holds the long frame's start %b\n" (same (read c) f0)
    (same first (List.take long 1536));
  [%expect {|
    too long for region 0: notices 1, count 1536, dropped 64, region 1 untouched true
    then a good frame in region 1: true, region 0 still holds the long frame's start true
    |}]

let%expect_test "eth10_rx_v2: the host gives the region back at any moment around a frame" =
  (* no region given at the start: the spec waits. The doorbell comes [at] cycles from the first edge of f:
     before it, f must arrive; later f is lost whole, and g after it must arrive *)
  let c = chip ~give:0 4 in
  let taken = ref 0 and lost_ = ref 0 and wrong = ref 0 in
  for at = -24 to 40 do
    let f = random_frame c.rs 64 and g = random_frame c.rs 65 in
    c.line <- line ~rs:c.rs ~from:(c.d.cycle + 40) (Array.concat [ wire f; idle 192; wire g ]);
    let bell = c.d.cycle + 40 + at in
    let stop = c.d.cycle + 40 + (2 * 2 * 8 * (72 + 73)) + 384 + 40 in
    while c.d.cycle < stop do
      if c.d.cycle = bell then H.push_tx c.d [ 0 ] else H.cycle c.d
    done;
    let n = notices c in
    let r = read ~give:false c in
    if n = 1 && same r f then Int.incr taken else if n = 1 && same r g then Int.incr lost_ else Int.incr wrong
  done;
  printf "doorbells in time %d, too late for the first frame %d, wrong %d; bad frames %d, violations %d (AMBIGUOUS, ignored)\n" !taken !lost_ !wrong
    (bad_count c) (List.length (H.drain_vlog c.d));
  [%expect {| doorbells in time 25, too late for the first frame 40, wrong 0; bad frames 0, violations 4 (AMBIGUOUS, ignored) |}]
;;

let%expect_test "over SPI: the whole receiver set up and read by the registers alone" =
  let module S = Spi_host in
  let t = S.create () in
  let rs = Random.State.make [| 41 |] in
  let csr a n = S.read t ~space:S.Space.csr ~addr:a n in
  let le = List.fold_right ~init:0 ~f:(fun b acc -> (256 * acc) + b) in
  printf "format version %d\n" (le (csr 0x14 1));
  (* only the spec's records are protected; the image check is then over them alone *)
  let n = List.length spec.locs in
  S.load ~rx_lanes:[ 0; 1 ] ~main:n t spec;
  let records = (Spec.region spec).records in
  let crc = Model.store_crc32 ~words:(2 * records) (Spec.store_image ~rx_lanes:[ 0; 1 ] spec) in
  S.write t ~space:S.Space.csr ~addr:0x1E [ records ];
  S.write t ~space:S.Space.csr ~addr:0x40 [ n ];
  S.write t ~space:S.Space.csr ~addr:0x18 (List.init 4 ~f:(fun k -> (crc lsr (8 * k)) land 0xFF));
  S.write t ~space:S.Space.csr ~addr:S.csr_ctrl [ 0x10 ];
  S.ticks t 4200;
  Array.iter regions ~f:(fun (l, start, len) ->
    S.write t ~space:S.Space.lanes ~addr:((32 * l) + 24) [ start land 255; start lsr 8; len land 255; (len lsr 8) lor 0x80 ];
    S.set_lane t l cfg);
  let now = ref (Fn.const 1) in
  let pin v = 0xFF land lnot (1 lsl rd) lor (v lsl rd) in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       t.at_fall <- Some (pin (!now ((10 * t.cycle) + 4)));
       pin (!now ((10 * t.cycle) + 9)));
  S.write t ~space:S.Space.csr ~addr:S.csr_config [ 0x80; 0; 0 ];
  S.write t ~space:S.Space.csr ~addr:S.csr_ctrl [ 1 ];
  S.push_tx t [ 0; 0 ];
  let wire_ ?(h = 0) f =
    let hs = lost h (wire f) in
    now := line ~rs ~from:(t.cycle + 4) hs;
    S.ticks t ((2 * Array.length hs) + 40)
  in
  let show name l f =
    let _, start, _ = regions.(l) in
    let n = le (csr (0x25 + (2 * l)) 2) in
    printf "%s: readable %b, region %d holds %d bytes, the frame %b; bad frames %d\n" name (S.status t land 8 <> 0) l n
      (same f (List.tl_exn (S.read t ~space:S.Space.pkt ~addr:start (List.length f + 1)))) (le (csr 0x29 1))
  in
  let bad = random_frame rs 64 in
  wire_ (List.mapi bad ~f:(fun k b -> if k = 30 then b lxor 4 else b));
  printf "a damaged frame: readable %b, bad frames %d\n" (S.status t land 8 <> 0) (le (csr 0x29 1));
  let f = random_frame rs 64 and g = random_frame rs 77 in
  wire_ ~h:21 f;
  show "10.5 bits lost" 0 f;
  ignore (S.read t ~space:S.Space.rx ~addr:0 1 : int list);
  wire_ g;
  show "the next frame" 1 g;
  [%expect {|
    format version 5
    a damaged frame: readable false, bad frames 1
    10.5 bits lost: readable true, region 0 holds 64 bytes, the frame true; bad frames 1
    the next frame: readable true, region 1 holds 77 bytes, the frame true; bad frames 1
    |}]
;;
