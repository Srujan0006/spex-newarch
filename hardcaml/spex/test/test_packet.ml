(* Packet mode (ENGINE.md, Packet mode; WO-3.1), RTL and model in lockstep (harness):
   any difference on any output, packet status included, raises.
   Planted bugs in src/model.ml, each fails a test below (2026-12-01, scripted edits,
   one at a time, model-only run): a packet write clears image_valid; the spec-region
   check lets a write at the region's last byte through; the RX room check ignores
   pkt_len; a TX lane starts before its head is full; lanes win the store port over the
   engine's FETCH. RTL planted bugs (mutation/mutate.py, packet mode) killed here or in
   test_spi_host.ml: lane 0 wins the port during FETCH, the spec-region check dropped (the
   0xBE case), pkt_len ignored, the byte written one address on (the read back), the
   write-back replacing the wrong byte or not abandoned for the engine, TX start before the head fills, host writes into the spec region; the
   write register overwritten while full, the write-back meeting a FETCH and the spec_locs
   corners are in test_port_corners.ml. Not covered here: two lanes competing, the host
   competing with a lane (formal P14 / P15 leave the requests free). *)

open! Base
open! Stdio
open Spex
open! Layout
module H = Harness
module M = Model

let steps d k = H.cycles d k

(* step until [cond]; a planted bug can make a wait endless, so give up after [limit]
   cycles with an exception (the expect test then fails instead of hanging) *)
let until ?(limit = 10_000) (d : H.t) what cond =
  let k = ref 0 in
  while not (cond ()) do
    if !k = limit then failwith ("timeout waiting for " ^ what);
    H.cycle d;
    Int.incr k
  done;
  !k
;;

let create () = H.create ()

(* write the spec's records, set spec_locs, check the image over the spec region only *)
let load (d : H.t) ~spec_locs spec =
  let h = d.i.host in
  let records = Spec.compile ~warn:ignore spec in
  Array.iteri records ~f:(fun loc record ->
    List.iteri (Spec.beats_of record) ~f:(fun b word ->
      H.set h.rec_waddr ((loc lsl 2) lor b);
      h.rec_wdata := word;
      H.pulse d h.rec_we 1));
  H.set h.spec_locs spec_locs;
  H.pulse d h.spec_locs_we 1;
  H.set h.crc_expect (M.store_crc32 ~words:(4 * spec_locs) (Spec.store_image spec));
  H.pulse d h.crc_expect_we 1;
  H.pulse d h.verify 1;
  ignore (until d "the sweep" (fun () -> not d.model.sweeping) : int);
  if not d.model.image_valid then failwith "load: image check failed"
;;

let start d = H.start d ()

let req (d : H.t) ~we ~addr ~data =
  let h = d.i.host in
  H.set h.pkt_we (Bool.to_int we);
  H.set h.pkt_addr addr;
  H.set h.pkt_wdata data;
  H.pulse d h.pkt_req 1
;;

(* one host packet access; returns the cycles until the port is free again *)
let host d ~we ~addr ~data =
  req d ~we ~addr ~data;
  1 + until ~limit:100 d "the packet port" (fun () -> not (M.pkt_busy d.model))
;;

let err (d : H.t) = Printf.sprintf "host_err %b cause %d" d.model.host_err d.model.host_err_cause
let clear_err (d : H.t) = H.pulse d d.i.host.err_clear 1

let set_pkt (d : H.t) l ~start ~len =
  let p = if l = 0 then d.i.host.pkt0 else d.i.host.pkt1 in
  H.set p.en 1;
  H.set p.start start;
  H.set p.len len
;;

let idle_spec =
  let open Spec in
  { name = "idle"; locs = [ loc "a" ~accepting:true []; loc "b" ~accepting:true [] ] }
;;

let%expect_test "host packet access: timing, the spec region, image_valid" =
  let d = create () in
  load d ~spec_locs:2 idle_spec;
  printf "spec_locs %d, image_valid %b\n" (M.spec_locs d.model) d.model.image_valid;
  let w = List.map [ 0x80, 0xDE; 0x81, 0xAD; 0x8F, 0xBE; 0x90, 0xEF ] ~f:(fun (a, b) -> host d ~we:true ~addr:a ~data:b) in
  let r =
    List.map [ 0x80; 0x81; 0x8F; 0x90; 0x82 ] ~f:(fun a ->
      let k = host d ~we:false ~addr:a ~data:0 in
      Printf.sprintf "%02x@%d" (M.pkt_rdata d.model) k)
  in
  printf "write cycles %s; reads %s\n"
    (String.concat ~sep:" " (List.map w ~f:Int.to_string)) (String.concat ~sep:" " r);
  printf "after packet writes: image_valid %b, %s\n" d.model.image_valid (err d);
  (* the spec region is bytes 0..127: its last byte is refused, the first above it taken *)
  let _ = host d ~we:true ~addr:0x7F ~data:0x55 in
  printf "write 0x7f: %s, image_valid %b\n" (err d) d.model.image_valid;
  clear_err d;
  let _ = host d ~we:true ~addr:0x7F ~data:0x55 in
  let _ = host d ~we:false ~addr:0x7F ~data:0 in
  printf "store byte 0x7f %02x (record data, unchanged)\n" (M.pkt_rdata d.model);
  clear_err d;
  (* a second request while one is pending is refused *)
  let h = d.i.host in
  H.set h.pkt_we 0;
  H.set h.pkt_addr 0x80;
  H.set h.pkt_req 1;
  H.cycle d;
  H.set h.pkt_addr 0x81;
  H.cycle d;
  H.set h.pkt_req 0;
  printf "request while busy: %s\n" (err d);
  steps d 3;
  printf "first read still served: %02x\n" (M.pkt_rdata d.model);
  clear_err d;
  (* verify again: the packet bytes are outside the checked region *)
  H.pulse d h.verify 1;
  req d ~we:false ~addr:0x80 ~data:0;
  printf "access during the sweep: %s\n" (err d);
  ignore (until d "the sweep" (fun () -> not d.model.sweeping) : int);
  printf "re-verify after packet traffic: image_valid %b\n" d.model.image_valid;
  H.set h.spec_locs 3;
  H.pulse d h.spec_locs_we 1;
  printf "spec_locs write: spec_locs %d, image_valid %b\n" (M.spec_locs d.model) d.model.image_valid;
  [%expect {|
    spec_locs 2, image_valid true
    write cycles 3 3 3 3; reads de@3 ad@3 be@3 ef@3 00@3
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

let lane_done (d : H.t) = Lane_model.equal_mode d.model.lanes.(0).mode Done

let%expect_test "packet RX lane: bytes into the region, a full region drops" =
  let bytes = [ 0x12; 0x34; 0xA5; 0xF0 ] in
  (* the last case starts 2 bytes below the spec region's end (3 locations = 0xC0): every
     byte is refused there, so the region never fills and nothing is written *)
  List.iter [ false, 0x100, 4; true, 0x100, 4; false, 0x100, 2; false, 0xBE, 4 ] ~f:(fun (busy, base, len) ->
    let d = create () in
    load d ~spec_locs:3 (lane_spec ~busy);
    Test_can.set_lane d 0 (lane_cfg ~dir:1 ~clk:1);
    set_pkt d 0 ~start:base ~len;
    (* data on pin 0, clock on pin 1: no clock edge until the lane runs, then a rising
       edge every 8 cycles with the data bit held across it, LSB first *)
    let c0 = ref Int.max_value in
    let bit k = if k < 32 then (List.nth_exn bytes (k / 8) lsr (k % 8)) land 1 else 1 in
    d.device
    <- (fun ~out:_ ~oe:_ ->
         let n = d.cycle in
         if n < !c0 then 0xFD else 0xFC lor ((((n - !c0) / 4) % 2) lsl 1) lor bit ((n - !c0) / 8));
    start d;
    ignore (until d "RX Run" (fun () -> Lane_model.equal_mode d.model.lanes.(0).mode Run) : int);
    c0 := d.cycle + 2;
    let k = ref 0 in
    while (not (lane_done d)) && !k < 1000 do H.cycle d; Int.incr k done;
    steps d 10;
    let got = List.init 4 ~f:(fun j -> M.byte_of d.model.rec_mem.((base + j) lsr 4) ((base + j) land 15)) in
    (* read the bytes back through the host port too: the RTL's store answers, in lockstep *)
    let back =
      List.init 4 ~f:(fun j ->
        if base + j < 0xC0 then "--"
        else (
          ignore (host d ~we:false ~addr:(base + j) ~data:0 : int);
          Printf.sprintf "%02x" (M.pkt_rdata d.model)))
    in
    printf "busy %b start %03x len %d: pkt_cnt %d, store %s, read back %s, rx lane0 drops %d, rx_overflow %b, rx FIFO %d, engine at %d halted %b\n"
      busy base len (M.pkt_cnt d.model 0) (String.concat ~sep:" " (List.map got ~f:(Printf.sprintf "%02x")))
      (String.concat ~sep:" " back)
      d.model.drops.(0) d.model.rx_ovf (Queue.length d.model.rx_fifo) d.model.cur_loc d.model.halted_viol);
  [%expect {|
    busy false start 100 len 4: pkt_cnt 4, store 12 34 a5 f0, read back 12 34 a5 f0, rx lane0 drops 0, rx_overflow false, rx FIFO 0, engine at 2 halted false
    busy true start 100 len 4: pkt_cnt 4, store 12 34 a5 f0, read back 12 34 a5 f0, rx lane0 drops 0, rx_overflow false, rx FIFO 0, engine at 1 halted false
    busy false start 100 len 2: pkt_cnt 2, store 12 34 00 00, read back 12 34 00 00, rx lane0 drops 2, rx_overflow true, rx FIFO 0, engine at 2 halted false
    busy false start 0be len 4: pkt_cnt 0, store 00 00 00 00, read back -- -- 00 00, rx lane0 drops 4, rx_overflow true, rx FIFO 0, engine at 2 halted false
    |}]
;;

let%expect_test "packet TX lane: bytes from the region, start after the head fills" =
  List.iter [ false; true ] ~f:(fun busy ->
    let d = create () in
    load d ~spec_locs:3 (lane_spec ~busy);
    Test_can.set_lane d 0 (lane_cfg ~dir:0 ~clk:0);
    set_pkt d 0 ~start:0x100 ~len:4;
    List.iteri [ 0xC3; 0x5A; 0x01; 0x80 ] ~f:(fun j b -> ignore (host d ~we:true ~addr:(0x100 + j) ~data:b : int));
    start d;
    ignore (until d "GO" (fun () -> d.model.pkt_on.(0)) : int);
    let go = d.cycle in
    ignore (until d "TX Run" (fun () -> Lane_model.equal_mode d.model.lanes.(0).mode Run) : int);
    let run = d.cycle in
    (* the line at each sample point (ph = div / 2) of the frame *)
    let bits = ref [] in
    let k = ref 0 in
    while (not (lane_done d)) && !k < 1000 do
      if Lane_model.equal_mode d.model.lanes.(0).mode Run && d.model.lanes.(0).ph = 4
      then bits := M.lane_out d.model 0 :: !bits;
      H.cycle d;
      Int.incr k
    done;
    let bits = List.rev !bits in
    let byte j = List.foldi (List.sub bits ~pos:(8 * j) ~len:8) ~init:0 ~f:(fun i a b -> a lor (b lsl i)) in
    printf "busy %b: GO to Run %d cycles, %d bits, bytes %s, pkt_cnt %d, TX FIFO untouched %b, engine halted %b\n"
      busy (run - go) (List.length bits)
      (String.concat ~sep:" " (List.init (List.length bits / 8) ~f:(fun j -> Printf.sprintf "%02x" (byte j))))
      (M.pkt_cnt d.model 0) (Queue.is_empty d.model.tx_fifo) d.model.halted_viol);
  [%expect {|
    busy false: GO to Run 7 cycles, 32 bits, bytes c3 5a 01 80, pkt_cnt 4, TX FIFO untouched true, engine halted false
    busy true: GO to Run 7 cycles, 32 bits, bytes c3 5a 01 80, pkt_cnt 4, TX FIFO untouched true, engine halted false
    |}]
;;

(* a spec_locs write discards a host request taken in the same cycle (its address was
   checked against the old spec region). Planted bug (mutation/mutate.py): the host
   request register kept on a spec_locs write; the RTL then writes 0x22, the model not *)
let%expect_test "a spec_locs write discards a waiting host request" =
  let d = create () in
  load d ~spec_locs:3 idle_spec;
  ignore (host d ~we:true ~addr:0x200 ~data:0x11 : int);
  let h = d.i.host in
  H.set h.pkt_we 1;
  H.set h.pkt_addr 0x201;
  H.set h.pkt_wdata 0x22;
  H.set h.pkt_req 1;
  H.set h.spec_locs 3;
  H.set h.spec_locs_we 1;
  H.cycle d;
  H.set h.pkt_req 0;
  H.set h.spec_locs_we 0;
  steps d 5;
  let rd a =
    ignore (host d ~we:false ~addr:a ~data:0 : int);
    M.pkt_rdata d.model
  in
  let a = rd 0x200 in
  let b = rd 0x201 in
  printf "0x200 %02x, 0x201 %02x, image_valid %b, %s\n" a b d.model.image_valid (err d);
  [%expect {| 0x200 11, 0x201 00, image_valid false, host_err false cause 0 |}]
;;

(* The store's byte mask: adjacent bytes written one right after the other, in both orders and
   across a word boundary, keep their neighbours. Oracle: a byte array kept by this test.
   Planted bugs: the mask shifted by one byte; the mask all ones (mutate.py). *)
let%expect_test "adjacent packet bytes written back to back" =
  let d = create () in
  load d ~spec_locs:2 idle_spec;
  let base = 0x80 in
  let want = Array.create ~len:48 0 in
  let write a v =
    want.(a - base) <- v;
    host d ~we:true ~addr:a ~data:v
  in
  let check what =
    let bad =
      List.filter (List.init 48 ~f:Fn.id) ~f:(fun k ->
        ignore (host d ~we:false ~addr:(base + k) ~data:0 : int);
        M.pkt_rdata d.model <> want.(k) || H.get d.o.status.pkt_rdata <> want.(k))
    in
    printf "%s: %d of 48 bytes wrong\n" what (List.length bad)
  in
  let cycles = List.init 48 ~f:(fun k -> write (base + k) ((k * 37) land 0xFF lxor 0xA5)) in
  printf "cycles per write: %s\n"
    (String.concat ~sep:" " (List.map (List.dedup_and_sort cycles ~compare:Int.compare) ~f:Int.to_string));
  check "ascending fill";
  List.iter [ 0x84, 0x00; 0x85, 0xFF; 0x86, 0x00 ] ~f:(fun (a, v) -> ignore (write a v : int));
  check "three neighbours, ascending";
  List.iter [ 0x9B, 0xFF; 0x9A, 0x00; 0x99, 0xFF ] ~f:(fun (a, v) -> ignore (write a v : int));
  check "three neighbours, descending";
  List.iter [ 0x8F, 0x11; 0x90, 0x22; 0x8E, 0x33; 0x91, 0x44 ] ~f:(fun (a, v) -> ignore (write a v : int));
  check "across a word boundary";
  [%expect {|
    cycles per write: 3
    ascending fill: 0 of 48 bytes wrong
    three neighbours, ascending: 0 of 48 bytes wrong
    three neighbours, descending: 0 of 48 bytes wrong
    across a word boundary: 0 of 48 bytes wrong
    |}]
;;
