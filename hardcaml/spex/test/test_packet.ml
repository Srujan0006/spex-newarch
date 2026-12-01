(* Packet mode (ENGINE.md, Packet mode; WO-3.1), on the reference model only: the RTL has
   no packet ports yet, so these tests drive [Model] directly. When the RTL follows they
   move to the lockstep harness.
   Planted bugs in src/model.ml, each fails a test below (2026-12-01, scripted edits,
   one at a time): a packet write clears image_valid; the spec-region check lets a write
   at the region's last byte through; the RX room check ignores pkt_len; a TX lane starts
   before its head is full; lanes win the store port over the engine's FETCH. Not
   covered yet: a byte meeting a full write register (needs a longer wait than any test
   makes), two lanes competing, the host competing with a lane. *)

open! Base
open! Stdio
open Spex
open! Layout
module M = Model

type d =
  { m : M.t
  ; mutable base : M.inputs (** CSR values, held every cycle *)
  ; mutable n : int
  ; mutable device : int -> int (** pins_in as a function of the cycle count *)
  }

let step ?(f = Fn.id) d =
  let i = f { d.base with pins_in = d.device d.n } in
  M.step d.m i;
  d.n <- d.n + 1
;;

let steps d k = for _ = 1 to k do step d done

(* step until [cond]; a planted bug can make a wait endless, so give up after [limit]
   cycles with an exception (the expect test then fails instead of hanging) *)
let until ?(limit = 10_000) d what cond =
  let k = ref 0 in
  while not (cond ()) do
    if !k = limit then failwith ("timeout waiting for " ^ what);
    step d;
    Int.incr k
  done;
  !k
;;

let create () =
  { m = M.create (); base = M.idle_inputs; n = 0; device = (fun _ -> 0xFF) }
;;

(* write the spec's records, set spec_locs, check the image over the spec region only *)
let load d ~spec_locs spec =
  let records = Spec.compile ~warn:ignore spec in
  Array.iteri records ~f:(fun loc record ->
    List.iteri (Spec.beats_of record) ~f:(fun b word ->
      step d ~f:(fun i -> { i with rec_we = true; rec_waddr = (loc lsl 2) lor b; rec_wdata = word })));
  step d ~f:(fun i -> { i with spec_locs_we = true; spec_locs });
  let crc = M.store_crc32 ~words:(4 * spec_locs) (Spec.store_image spec) in
  d.base <- { d.base with crc_expect = crc };
  step d ~f:(fun i -> { i with crc_expect_we = true });
  step d ~f:(fun i -> { i with verify = true });
  ignore (until d "the sweep" (fun () -> not d.m.sweeping) : int);
  if not d.m.image_valid then failwith "load: image check failed"
;;

let start d = step d ~f:(fun i -> { i with start = true; start_loc = 0 })

(* one host packet access; returns the cycles until the port is free again *)
let host d ~we ~addr ~data =
  step d ~f:(fun i -> { i with pkt_req = true; pkt_we = we; pkt_addr = addr; pkt_wdata = data });
  1 + until ~limit:100 d "the packet port" (fun () -> not (M.pkt_busy d.m))
;;

let err d = Printf.sprintf "host_err %b cause %d" d.m.host_err d.m.host_err_cause

let clear_err d = step d ~f:(fun i -> { i with err_clear = true })

let idle_spec =
  let open Spec in
  { name = "idle"; locs = [ loc "a" ~accepting:true []; loc "b" ~accepting:true [] ] }
;;

let%expect_test "host packet access: timing, the spec region, image_valid" =
  let d = create () in
  load d ~spec_locs:2 idle_spec;
  printf "spec_locs %d, image_valid %b\n" (M.spec_locs d.m) d.m.image_valid;
  let w = List.map [ 0x80, 0xDE; 0x81, 0xAD; 0x8F, 0xBE; 0x90, 0xEF ] ~f:(fun (a, b) -> host d ~we:true ~addr:a ~data:b) in
  let r =
    List.map [ 0x80; 0x81; 0x8F; 0x90; 0x82 ] ~f:(fun a ->
      let k = host d ~we:false ~addr:a ~data:0 in
      Printf.sprintf "%02x@%d" (M.pkt_rdata d.m) k)
  in
  printf "write cycles %s; reads %s\n"
    (String.concat ~sep:" " (List.map w ~f:Int.to_string)) (String.concat ~sep:" " r);
  printf "after packet writes: image_valid %b, %s\n" d.m.image_valid (err d);
  (* the spec region is bytes 0..127: its last byte is refused, the first above it taken *)
  let _ = host d ~we:true ~addr:0x7F ~data:0x55 in
  printf "write 0x7f: %s, image_valid %b\n" (err d) d.m.image_valid;
  clear_err d;
  let _ = host d ~we:true ~addr:0x7F ~data:0x55 in
  let _ = host d ~we:false ~addr:0x7F ~data:0 in
  printf "store byte 0x7f %02x (record data, unchanged)\n" (M.pkt_rdata d.m);
  clear_err d;
  (* a second request while one is pending is refused *)
  step d ~f:(fun i -> { i with pkt_req = true; pkt_we = false; pkt_addr = 0x80 });
  step d ~f:(fun i -> { i with pkt_req = true; pkt_we = false; pkt_addr = 0x81 });
  printf "request while busy: %s\n" (err d);
  steps d 3;
  printf "first read still served: %02x\n" (M.pkt_rdata d.m);
  clear_err d;
  (* verify again: the packet bytes are outside the checked region *)
  step d ~f:(fun i -> { i with verify = true });
  step d ~f:(fun i -> { i with pkt_req = true; pkt_addr = 0x80 });
  printf "access during the sweep: %s\n" (err d);
  ignore (until d "the sweep" (fun () -> not d.m.sweeping) : int);
  printf "re-verify after packet traffic: image_valid %b\n" d.m.image_valid;
  step d ~f:(fun i -> { i with spec_locs_we = true; spec_locs = 3 });
  printf "spec_locs write: spec_locs %d, image_valid %b\n" (M.spec_locs d.m) d.m.image_valid;
  [%expect {|
    spec_locs 2, image_valid true
    write cycles 2 2 2 2; reads de@3 ad@3 be@3 ef@3 00@3
    after packet writes: image_valid true, host_err false cause 0
    write 0x7f: host_err true cause 7, image_valid true
    store byte 0x7f 00 (record data, unchanged)
    request while busy: host_err true cause 7
    first read still served: de
    access during the sweep: host_err true cause 5
    re-verify after packet traffic: image_valid true
    spec_locs write: spec_locs 3, image_valid false
    |}]
;;

let lane_cfg ~dir ~clk : int Lane_cfg.t =
  { dir; div_int = 8; div_frac = 0; clk_pin_en = clk; clk_pin = 1; clk_edge = 0
  ; code = Code.nrz; stuff = 0; stuff_len = 5; poly = 0; init = 0; crc_width = 0; crc_inv = 0
  ; sync = 0; sync_mask = 0; data_pin = 0; lsb_first = 1; readback = 0; frame_bits = 32
  ; skip = 0; len_en = 0; len_pos = 0; len_max = 0; crc_resid = 0 }
;;

(* lane 0 GO, then wait for its done flag; with [busy] the engine instead bounces between
   two locations, so FETCH reads the store 4 cycles in every 6 *)
let lane_spec ~busy =
  let open Spec in
  if busy
  then
    { name = "busy"
    ; locs =
        [ loc "go" [ edge ~goto:"ping" always (nop |> lane (Lane_cmd.go 0)) ]
        ; loc "ping" [ edge ~goto:"pong" always nop ]
        ; loc "pong" [ edge ~goto:"ping" always nop ]
        ]
    }
  else
    { name = "quiet"
    ; locs =
        [ loc "go" [ edge ~goto:"wait" always (nop |> lane (Lane_cmd.go 0)) ]
        ; loc "wait" [ edge ~goto:"done" (always |> flag 8) nop ]
        ; loc "done" ~accepting:true []
        ]
    }
;;

let lane_done d = Lane_model.equal_mode d.m.lanes.(0).mode Done

let%expect_test "packet RX lane: bytes into the region, a full region drops" =
  let bytes = [ 0x12; 0x34; 0xA5; 0xF0 ] in
  List.iter [ false, 4; true, 4; false, 2 ] ~f:(fun (busy, len) ->
    let d = create () in
    load d ~spec_locs:3 (lane_spec ~busy);
    d.base <- { d.base with lane0 = lane_cfg ~dir:1 ~clk:1; pkt0 = { en = true; start = 0x100; len } };
    (* data on pin 0, clock on pin 1: no clock edge until the lane runs, then a rising
       edge every 8 cycles with the data bit held across it, LSB first *)
    let c0 = ref Int.max_value in
    let bit k = if k < 32 then (List.nth_exn bytes (k / 8) lsr (k % 8)) land 1 else 1 in
    d.device
    <- (fun n ->
         if n < !c0 then 0xFD else 0xFC lor ((((n - !c0) / 4) % 2) lsl 1) lor bit ((n - !c0) / 8));
    start d;
    ignore (until d "RX Run" (fun () -> Lane_model.equal_mode d.m.lanes.(0).mode Run) : int);
    c0 := d.n + 2;
    let k = ref 0 in
    while (not (lane_done d)) && !k < 1000 do step d; Int.incr k done;
    steps d 10;
    let got = List.init 4 ~f:(fun j -> M.byte_of d.m.rec_mem.((0x100 + j) lsr 4) ((0x100 + j) land 15)) in
    printf "busy %b len %d: pkt_cnt %d, store %s, rx lane0 drops %d, rx_overflow %b, rx FIFO %d, engine at %d halted %b\n"
      busy len (M.pkt_cnt d.m 0) (String.concat ~sep:" " (List.map got ~f:(Printf.sprintf "%02x")))
      d.m.drops.(0) d.m.rx_ovf (Queue.length d.m.rx_fifo) d.m.cur_loc d.m.halted_viol);
  [%expect {|
    busy false len 4: pkt_cnt 4, store 12 34 a5 f0, rx lane0 drops 0, rx_overflow false, rx FIFO 0, engine at 2 halted false
    busy true len 4: pkt_cnt 4, store 12 34 a5 f0, rx lane0 drops 0, rx_overflow false, rx FIFO 0, engine at 1 halted false
    busy false len 2: pkt_cnt 2, store 12 34 00 00, rx lane0 drops 2, rx_overflow true, rx FIFO 0, engine at 2 halted false
    |}]
;;

let%expect_test "packet TX lane: bytes from the region, start after the head fills" =
  List.iter [ false; true ] ~f:(fun busy ->
    let d = create () in
    load d ~spec_locs:3 (lane_spec ~busy);
    d.base <- { d.base with lane0 = lane_cfg ~dir:0 ~clk:0; pkt0 = { en = true; start = 0x100; len = 4 } };
    List.iteri [ 0xC3; 0x5A; 0x01; 0x80 ] ~f:(fun j b -> ignore (host d ~we:true ~addr:(0x100 + j) ~data:b : int));
    start d;
    ignore (until d "GO" (fun () -> d.m.pkt_on.(0)) : int);
    let go = d.n in
    ignore (until d "TX Run" (fun () -> Lane_model.equal_mode d.m.lanes.(0).mode Run) : int);
    let run = d.n in
    (* the line at each sample point (ph = div / 2) of the frame *)
    let bits = ref [] in
    let k = ref 0 in
    while (not (lane_done d)) && !k < 1000 do
      if Lane_model.equal_mode d.m.lanes.(0).mode Run && d.m.lanes.(0).ph = 4
      then bits := M.lane_out d.m 0 :: !bits;
      step d;
      Int.incr k
    done;
    let bits = List.rev !bits in
    let byte j = List.foldi (List.sub bits ~pos:(8 * j) ~len:8) ~init:0 ~f:(fun i a b -> a lor (b lsl i)) in
    printf "busy %b: GO to Run %d cycles, %d bits, bytes %s, pkt_cnt %d, TX FIFO untouched %b, engine halted %b\n"
      busy (run - go) (List.length bits)
      (String.concat ~sep:" " (List.init (List.length bits / 8) ~f:(fun j -> Printf.sprintf "%02x" (byte j))))
      (M.pkt_cnt d.m 0) (Queue.is_empty d.m.tx_fifo) d.m.halted_viol);
  [%expect {|
    busy false: GO to Run 7 cycles, 32 bits, bytes c3 5a 01 80, pkt_cnt 4, TX FIFO untouched true, engine halted false
    busy true: GO to Run 7 cycles, 32 bits, bytes c3 5a 01 80, pkt_cnt 4, TX FIFO untouched true, engine halted false
    |}]
;;
