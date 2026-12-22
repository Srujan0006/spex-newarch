(* Lane clock output (V2; ENGINE.md, Lane clock output): the chip as an SPI controller, in lockstep
   with the model (harness), against an SPI device written here from the bus definition: it looks only
   at CS, SCK and MOSI on the pads. [d] = cycles from an SCK or CS edge at the pad to the device's
   answer on MISO. Planted bugs: mutation/mutate.py, "V2: ...". *)
open! Base
open! Stdio
open Spex
open Layout
module H = Harness

let cs, sck, mosi, miso = 0, 1, 2, 3

type device =
  { mutable sel : bool
  ; mutable level : int
  ; mutable got : int list (* MOSI bits, newest first *)
  ; mutable sent : int
  ; mutable miso : (int * int) list (* newest first: from this cycle on, this level *)
  ; mutable edges : int list (* SCK edges while selected, newest first *)
  ; mutable mosi_at : int (* the last MOSI change *)
  ; mutable last_mosi : int
  ; mutable setup : int (* least time MOSI was stable before a sampling edge *)
  ; mutable hold : int (* least time from a sampling edge to the next MOSI change *)
  ; mutable sampled_at : int
  ; mutable stray : int (* SCK edges while not selected, once the chip drives the pin *)
  ; mutable driven : bool
  }

(** An SPI target, MSB first: [answer k] is its k-th bit. It leaves MISO at 1 when not selected. *)
let device ?(d = 1) ~now ~cpol ~cpha ~answer () =
  let v =
    { sel = false; level = cpol; got = []; sent = 0; miso = [ -1, 1 ]; edges = []; mosi_at = 0; last_mosi = 1
    ; setup = 9999; hold = 9999; sampled_at = -9999; stray = 0; driven = false }
  in
  let put c b = v.miso <- (c + d, b) :: List.take v.miso 12 in
  let f ~out ~oe =
       let c = now () in
       let pad p = H.pin_level ~out ~oe p in
       let sel = pad cs = 0 in
       let k = pad sck and m = pad mosi in
       if sel && not v.sel
       then (
         v.sent <- 0;
         if cpha = 0
         then (
           put c (answer 0);
           v.sent <- 1));
       if v.sel && not sel then put c 1;
       if k <> v.level
       then
         if sel
         then (
           v.edges <- c :: v.edges;
           let leading = k <> cpol in
           if Bool.equal leading (cpha = 0)
           then (
             (* the sampling edge: the level just before it *)
             v.got <- v.last_mosi :: v.got;
             v.setup <- min v.setup (c - v.mosi_at);
             v.sampled_at <- c)
           else (
             put c (answer v.sent);
             v.sent <- v.sent + 1))
         else if v.driven && (oe lsr sck) land 1 = 1 then v.stray <- v.stray + 1;
       if m <> v.last_mosi
       then (
         if sel then v.hold <- min v.hold (c - v.sampled_at);
         v.mosi_at <- c);
       v.level <- k;
       v.driven <- (oe lsr sck) land 1 = 1;
       v.last_mosi <- m;
       v.sel <- sel;
       let level = match List.find v.miso ~f:(fun (from, _) -> from <= c) with Some (_, b) -> b | None -> 1 in
       (out land oe lor (0xFF land lnot oe)) land lnot (1 lsl miso) lor (level lsl miso)
  in
  v, f
;;

let attach ?d (t : H.t) ~cpol ~cpha ~answer =
  let v, f = device ?d ~now:(fun () -> t.cycle) ~cpol ~cpha ~answer () in
  t.device <- f;
  v
;;

(* the sending lane's settings, the receiving lane's, and the pins *)
let set_up (t : H.t) ~txl (tx_cfg, rx_cfg) =
  Test_can.set_lane t txl tx_cfg;
  Test_can.set_lane t (1 - txl) rx_cfg;
  let lo, hi =
    Pin_src.pack
      [ sck, (if txl = 0 then Pin_src.lane0_clock else Pin_src.lane1_clock)
      ; mosi, (if txl = 0 then Pin_src.lane0 else Pin_src.lane1)
      ]
  in
  H.set t.i.host.pin_src lo;
  H.set t.i.host.pin_src_hi hi
;;

(* one transfer from the TX FIFO; [wait]: the lane whose Done ends it *)
let spec ?(crc = false) ?(last = []) ~txl () =
  let open Spec in
  let rxl = 1 - txl in
  { name = "spi_once"
  ; locs =
      [ loc
          "sel" (* the clock's idle level is on the pin before CS falls *)
          ~entry:(nop |> set cs true |> set sck true |> set mosi true)
          [ edge ~goto:"arm" always (nop |> set cs false |> lane (Lane_cmd.go rxl)) ]
      ; loc "arm" [ edge ~goto:"tx" always (nop |> lane (Lane_cmd.go txl)) ]
      ; loc "tx" (last @ [ edge ~goto:(if crc then "crc" else "rx") (always |> flag (Flag.lane_done txl)) (if crc then nop |> lane (Lane_cmd.crc txl) else nop) ])
      ; loc "crc" [ edge ~goto:"rx" (always |> flag (Flag.lane_done txl)) nop ]
      ; loc "rx" [ edge ~goto:"end" (always |> flag (Flag.lane_done rxl)) (nop |> set cs true) ]
      ; loc "end" ~accepting:true ~policy:Policy.continue []
      ]
  }
;;

let to_bits bytes = List.concat_map bytes ~f:(fun b -> List.init 8 ~f:(fun k -> (b lsr (7 - k)) land 1))

let to_bytes bits =
  List.chunks_of bits ~length:8 |> List.map ~f:(List.fold ~init:0 ~f:(fun a b -> (2 * a) + b))
;;

let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let min_half v = match v.edges with _ :: older when not (List.is_empty older) -> List.fold2_exn (List.drop_last_exn v.edges) older ~init:9999 ~f:(fun a x y -> min a (x - y)) | _ -> 0

type result =
  { v : device
  ; rx : int list
  ; ended : bool
  ; idle_ok : bool
  }

let answers seed n =
  let rs = Random.State.make [| seed; 23 |] in
  List.init n ~f:(fun _ -> Random.State.int rs 256)
;;

(* [t]: a chip with the spec loaded, used again after a stop *)
let transfer ?(txl = 0) ?(div_frac = 0) ?(d = 1) ?t ~cpol ~cpha ~div ~delay ~out ~back () =
  let t = match t with Some t -> t | None -> let t = H.create () in H.load ~rx_lanes:[ 1 - txl ] t (spec ~txl ()); t in
  H.pulse t t.i.host.stop 1;
  H.cycles t 10;
  let bits = 8 * List.length out in
  set_up t ~txl (Protocols.spi_lane_cfgs ~div_frac ~cpol ~cpha ~div ~d ~mosi ~miso ~bits ());
  let ans = Array.of_list (to_bits back) in
  let v = attach ~d:delay t ~cpol ~cpha ~answer:(fun k -> if k < Array.length ans then ans.(k) else 1) in
  H.push_tx t out;
  H.start t ();
  H.cycles t ((bits * (div + 1)) + 80);
  { v
  ; rx = H.drain_rx t
  ; ended = t.model.cur_loc = 5
  ; idle_ok = v.level = cpol && not v.sel
  }
;;

let%expect_test "all four modes, both directions, whole and fractional dividers: bytes, edges, pulse widths" =
  let bad = ref 0 and n = ref 0 in
  List.iter [ 4, 0; 5, 0; 8, 0; 4, 128; 6, 37 ] ~f:(fun (div, div_frac) ->
    let half = ref 9999 and setup = ref 9999 and hold = ref 9999 in
    List.iter [ 0; 1; 2; 3 ] ~f:(fun m ->
      List.iter [ 0; 1 ] ~f:(fun txl ->
        let cpol = m / 2 and cpha = m % 2 in
        let out = answers (m + 10) 5 and back = answers (m + 20) 5 in
        let r = transfer ~txl ~div_frac ~d:3 ~cpol ~cpha ~div ~delay:1 ~out ~back () in
        Int.incr n;
        half := min !half (min_half r.v);
        setup := min !setup r.v.setup;
        hold := min !hold r.v.hold;
        let ok =
          List.equal Int.equal (to_bytes (List.rev r.v.got)) out
          && List.equal Int.equal r.rx back
          && List.length r.v.edges = 80
          && r.v.stray = 0
          && r.ended
          && r.idle_ok
        in
        if not ok
        then (
          Int.incr bad;
          printf "  mode %d, sender lane %d, div %d: out %s got %s; back %s rx %s; %d edges, stray %d\n" m txl div
            (hex out) (hex (to_bytes (List.rev r.v.got))) (hex back) (hex r.rx) (List.length r.v.edges) r.v.stray)));
    printf "div %d + %d/256: shortest clock half %d cycles, MOSI setup %d, hold %d\n" div div_frac !half !setup !hold);
  printf "%d transfers of 5 bytes each way, %d wrong\n" !n !bad;
  [%expect {|
    div 4 + 0/256: shortest clock half 2 cycles, MOSI setup 2, hold 2
    div 5 + 0/256: shortest clock half 2 cycles, MOSI setup 2, hold 3
    div 8 + 0/256: shortest clock half 4 cycles, MOSI setup 4, hold 4
    div 4 + 128/256: shortest clock half 2 cycles, MOSI setup 2, hold 2
    div 6 + 37/256: shortest clock half 3 cycles, MOSI setup 3, hold 3
    40 transfers of 5 bytes each way, 0 wrong
    |}]
;;

let%expect_test "which sample delay D works for which MISO delay d (all four modes)" =
  let formula_wrong = ref 0 in
  let t = H.create () in
  H.load ~rx_lanes:[ 1 ] t (spec ~txl:0 ());
  List.iter [ 4; 5; 8 ] ~f:(fun div ->
    printf "div %d:" div;
    for delay = 0 to 6 do
      let ok =
        List.filter (List.range 1 9) ~f:(fun d ->
          List.for_all [ 0; 1; 2; 3 ] ~f:(fun m ->
            let out = answers (m + (10 * d)) 3 and back = answers (m + (7 * delay) + d) 3 in
            let r = transfer ~t ~d ~cpol:(m / 2) ~cpha:(m % 2) ~div ~delay ~out ~back () in
            if not (List.equal Int.equal (to_bytes (List.rev r.v.got)) out) then failwith "MOSI wrong";
            List.equal Int.equal r.rx back))
      in
      let h = div / 2 in
      let want = List.filter (List.range 1 9) ~f:(fun d -> d >= 3 + delay - h && d <= 2 + delay + div - h) in
      if not (List.equal Int.equal ok want) then Int.incr formula_wrong;
      printf "  d=%d: %s" delay (match ok with [] -> "none" | l -> Printf.sprintf "%d-%d" (List.hd_exn l) (List.last_exn l))
    done;
    printf "\n");
  printf "rows that differ from ENGINE.md's formula: %d\n" !formula_wrong;
  [%expect {|
    div 4:  d=0: 1-4  d=1: 2-5  d=2: 3-6  d=3: 4-7  d=4: 5-8  d=5: 6-8  d=6: 7-8
    div 5:  d=0: 1-5  d=1: 2-6  d=2: 3-7  d=3: 4-8  d=4: 5-8  d=5: 6-8  d=6: 7-8
    div 8:  d=0: 1-6  d=1: 1-7  d=2: 1-8  d=3: 2-8  d=4: 3-8  d=5: 4-8  d=6: 5-8
    rows that differ from ENGINE.md's formula: 0
    |}]
;;

let%expect_test "the last bits still arrive after the sender is done: D = 8 at divider 4" =
  let t = H.create () in
  H.load ~rx_lanes:[ 1 ] t (spec ~txl:0 ());
  let tx_done = ref 0 and rx_done = ref 0 and cs_up = ref 0 in
  t.on_cycle
  <- Some
       (fun ~inputs:_ ~outputs:_ ->
         let done_ l = Lane_model.equal_mode t.model.lanes.(l).mode Done in
         if done_ 0 && !tx_done = 0 then tx_done := t.cycle;
         if done_ 1 && !rx_done = 0 then rx_done := t.cycle;
         if !rx_done > 0 && !cs_up = 0 && H.pin_level ~out:(H.get t.o.pins_out) ~oe:(H.get t.o.pins_oe) cs = 1 then cs_up := t.cycle);
  let back = [ 0xA5; 0x3C; 0x81 ] in
  let r = transfer ~t ~d:8 ~cpol:0 ~cpha:0 ~div:4 ~delay:6 ~out:[ 1; 2; 3 ] ~back () in
  printf "received %s; receiver done %d cycles after the sender, CS high %d cycles after the receiver\n" (hex r.rx)
    (!rx_done - !tx_done) (!cs_up - !rx_done);
  [%expect {| received a5 3c 81; receiver done 6 cycles after the sender, CS high 1 cycles after the receiver |}]
;;

let%expect_test "a CRC command after the data: the clock pauses at its idle level, no extra bit" =
  List.iter [ 0; 1; 2; 3 ] ~f:(fun m ->
    let cpol = m / 2 and cpha = m % 2 in
    let t = H.create () in
    H.load ~rx_lanes:[ 1 ] t (spec ~crc:true ~txl:0 ());
    let tx_cfg, rx_cfg = Protocols.spi_lane_cfgs ~cpol ~cpha ~div:4 ~d:3 ~mosi ~miso ~bits:16 () in
    (* CRC-7, as on an SD card *)
    set_up t ~txl:0 ({ tx_cfg with crc_width = 7; poly = 0x09 lsl 25 }, { rx_cfg with frame_bits = 23 });
    let ans = Array.of_list (to_bits [ 0xC3; 0x5A; 0x7E ]) in
    let v = attach ~d:1 t ~cpol ~cpha ~answer:(fun k -> ans.(min k 23)) in
    H.push_tx t [ 0x40; 0x95 ];
    H.start t ();
    H.cycles t 300;
    let bits = List.rev v.got in
    let crc =
      List.fold (List.take bits 16) ~init:0 ~f:(fun c b ->
        let fb = ((c lsr 6) land 1) lxor b in
        ((c lsl 1) land 0x7F) lxor if fb = 1 then 0x09 else 0)
    in
    let sent = List.fold (List.drop bits 16) ~init:0 ~f:(fun a b -> (2 * a) + b) in
    let e = List.rev v.edges in
    let gap = List.nth_exn e 32 - List.nth_exn e 31 in
    printf "mode %d: %d bits, CRC %02x, computed here %02x; clock pause %d cycles, shortest half %d; received %s\n" m
      (List.length bits) sent crc gap (min_half v) (hex (H.drain_rx t)));
  [%expect {|
    mode 0: 23 bits, CRC 18, computed here 18; clock pause 6 cycles, shortest half 2; received c3 5a
    mode 1: 23 bits, CRC 18, computed here 18; clock pause 6 cycles, shortest half 2; received c3 5a
    mode 2: 23 bits, CRC 18, computed here 18; clock pause 6 cycles, shortest half 2; received c3 5a
    mode 3: 23 bits, CRC 18, computed here 18; clock pause 6 cycles, shortest half 2; received c3 5a
    |}]
;;

let%expect_test "an abort returns the clock to its idle level in the next cycle" =
  let open Spec in
  let cpol = 1 and cpha = 0 in
  let abort what cmd =
    let bad = ref 0 and cut = ref 0 in
    (* the command at each of the eight cycles of a bit *)
    for phase = 0 to 7 do
      let t = H.create () in
      let last = if String.equal what "stop" then [] else [ edge ~goto:"tx" (always |> at (60 + phase)) (nop |> lane cmd) ] in
      H.load ~lane_check:false t (spec ~last ~txl:0 ());
      set_up t ~txl:0 (Protocols.spi_lane_cfgs ~cpol ~cpha ~div:8 ~d:3 ~mosi ~miso ~bits:64 ());
      H.push_tx t (List.init 8 ~f:(fun _ -> 0x55));
      H.start t ();
      let from = t.cycle in
      for _ = 1 to 200 do
        H.set t.i.host.stop (Bool.to_int (String.equal what "stop" && t.cycle = from + 60 + phase));
        let before = t.model.lanes.(0) in
        let act = before.act and run = Lane_model.equal_mode before.mode Run and cnt = before.cnt in
        H.cycle t;
        let l = t.model.lanes.(0) in
        let aborted = run && (Lane_model.equal_mode l.mode Idle || l.cnt < cnt) in
        if aborted && act = 1 then Int.incr cut;
        if aborted || not (Lane_model.equal_mode l.mode Run) then if l.act <> 0 then Int.incr bad
      done
    done;
    printf "%-6s an active clock was cut %d times in 8; cycles away from the idle level after it or outside Run: %d\n" what !cut !bad
  in
  abort "END" (Lane_cmd.end_ 0);
  abort "reset" Lane_cmd.reset;
  abort "GO" (Lane_cmd.go 0);
  abort "stop" Lane_cmd.none;
  [%expect {|
    END    an active clock was cut 4 times in 8; cycles away from the idle level after it or outside Run: 0
    reset  an active clock was cut 4 times in 8; cycles away from the idle level after it or outside Run: 0
    GO     an active clock was cut 4 times in 8; cycles away from the idle level after it or outside Run: 0
    stop   an active clock was cut 4 times in 8; cycles away from the idle level after it or outside Run: 0
    |}]
;;

let%expect_test "spec spi_lane: packet mode, CS moved by the engine only, 10 MHz at 40 MHz" =
  let region = 0x800 in
  List.iter [ 0, 300, 0, 3, 1; 1, 300, 0, 3, 1; 0, 2, 3, 3, 1; 0, 1, 3, 3, 1; 0, 20, 1, 8, 6 ] ~f:(fun (tx, n, m, d, delay) ->
    let t = Test_packet.create () in
    Test_packet.load t ~spec_locs:16 (Protocols.spi_lane ~tx ~cs ~sck ~mosi ());
    let cpol = m / 2 and cpha = m % 2 in
    set_up t ~txl:tx (Protocols.spi_lane_cfgs ~cpol ~cpha ~div:4 ~d ~mosi ~miso ~bits:(8 * n) ());
    (* the sender's region is one byte longer than the frame: a one-byte region sends 0xFF, a limit of
       packet mode since the frozen chip (BUGS N39) *)
    Test_packet.set_pkt t tx ~start:region ~len:(n + 1);
    Test_packet.set_pkt t (1 - tx) ~start:(region + 0x400) ~len:n;
    let ok = ref 0 and halves = ref 9999 and took = ref 0 in
    Test_packet.start t;
    for k = 1 to 2 do
      let out = answers (k + 40) n and back = answers (k + 50) n in
      List.iteri out ~f:(fun j b -> ignore (Test_packet.host t ~we:true ~addr:(region + j) ~data:b : int));
      let ans = Array.of_list (to_bits back) in
      let v = attach ~d:delay t ~cpol ~cpha ~answer:(fun k -> if k < Array.length ans then ans.(k) else 1) in
      H.push_tx t [ 0 ];
      ignore (Test_packet.until ~limit:20_000 t "the end of the transfer" (fun () -> not (H.getb t.o.status.rx_empty)) : int);
      ignore (H.drain_rx t : int list);
      H.cycles t 12;
      let e = List.rev v.edges in
      took := List.last_exn e - List.hd_exn e;
      halves := min !halves (min_half v);
      let rd = List.init n ~f:(fun j ->
        ignore (Test_packet.host t ~we:false ~addr:(region + 0x400 + j) ~data:0 : int);
        H.get t.o.status.pkt_rdata)
      in
      if List.equal Int.equal (to_bytes (List.rev v.got)) out && List.equal Int.equal rd back && v.stray = 0 then Int.incr ok
    done;
    printf "sender lane %d, mode %d, D %d, d %d, %d bytes each way: %d of 2 transfers right; %d clock cycles from the first to the last edge, shortest half %d\n"
      tx m d delay n !ok !took !halves);
  [%expect {|
    sender lane 0, mode 0, D 3, d 1, 300 bytes each way: 2 of 2 transfers right; 9598 clock cycles from the first to the last edge, shortest half 2
    sender lane 1, mode 0, D 3, d 1, 300 bytes each way: 2 of 2 transfers right; 9598 clock cycles from the first to the last edge, shortest half 2
    sender lane 0, mode 3, D 3, d 1, 2 bytes each way: 2 of 2 transfers right; 62 clock cycles from the first to the last edge, shortest half 2
    sender lane 0, mode 3, D 3, d 1, 1 bytes each way: 2 of 2 transfers right; 30 clock cycles from the first to the last edge, shortest half 2
    sender lane 0, mode 1, D 8, d 6, 20 bytes each way: 2 of 2 transfers right; 638 clock cycles from the first to the last edge, shortest half 2
    |}]
;;

let%expect_test "random lane commands, settings and stops with clocks on: RTL and model agree" =
  let strobes = ref 0 and clocked = ref 0 in
  for seed = 1 to 60 do
    let rs = Random.State.make [| seed; 29 |] in
    let int n = Random.State.int rs n in
    let open Spec in
    let n = 6 in
    let cmd () = List.nth_exn Lane_cmd.[ go 0; go 1; go 0; go 1; end_ 0; end_ 1; crc 0; crc 1; reset ] (int 9) in
    let name k = Printf.sprintf "l%d" (k % n) in
    let sp =
      { name = "commands"
      ; locs =
          List.init n ~f:(fun k ->
            loc (name k) ~policy:Policy.continue
              ~entry:(if k = 0 then nop |> set 0 true |> set 1 true |> set 2 true else nop)
              [ edge ~goto:(name (k + 1 + int 3)) (always |> after (int 200)) (nop |> lane (cmd ()) |> reset 0) ])
      }
    in
    let t = H.create ~internal:true () in
    (* the strobes on their way are compared too: a stop or a lane reset that keeps them shows on no
       pin, since the GO that a stopped receiver needs drops them as well *)
    let reg = match Hardcaml.Cyclesim.lookup_reg_by_name t.sim "f_strobes" with Some r -> r | None -> failwith "no register f_strobes" in
    H.load ~lane_check:false t sp;
    let h = t.i.host in
    let settings () =
      let tl = int 2 in
      let bits = 1 + int 40 in
      let a, b = Protocols.spi_lane_cfgs ~div_frac:(if int 2 = 0 then 0 else int 256) ~cpol:(int 2) ~cpha:(int 2) ~div:(4 + int 5) ~d:(1 + int 8) ~mosi:2 ~miso:3 ~bits () in
      let a = { a with crc_width = int 9; stuff = int 3; stuff_len = 1 + int 6; readback = Bool.to_int (int 6 = 0) } in
      set_up t ~txl:tl (a, { b with crc_width = int 9; samp_lane = Bool.to_int (int 8 <> 0) })
    in
    settings ();
    let level = ref 0xFF in
    t.device <- (fun ~out ~oe -> if int 5 = 0 then level := !level lxor (1 lsl int 8); out land oe lor (!level land lnot oe));
    H.start t ();
    for _ = 1 to 2000 do
      H.set h.tx_push (Bool.to_int (int 40 = 0));
      H.set h.tx_data (int 256);
      H.set h.rx_pop (Bool.to_int (int 20 = 0));
      H.set h.stop (Bool.to_int (int 900 = 0));
      H.cycle t;
      H.set h.stop 0;
      if Hardcaml.Cyclesim.Reg.to_int reg <> t.model.strobes then failwith "the strobes on their way differ";
      if t.model.strobes <> 0 then Int.incr strobes;
      if Array.exists t.model.lanes ~f:(fun l -> l.act = 1) then Int.incr clocked;
      let idle = Array.for_all t.model.lanes ~f:(fun l -> Lane_model.equal_mode l.mode Idle) in
      if idle && int 10 = 0 then (H.set h.tx_push 0; settings (); H.cycle t; H.cycle t);
      if not (H.getb t.o.status.running) && int 5 = 0 then H.start t ()
    done
  done;
  printf "60 specs x 2000 cycles in lockstep; cycles with the clock active %d, with strobes on their way %d\n" !clocked !strobes;
  [%expect {| 60 specs x 2000 cycles in lockstep; cycles with the clock active 11792, with strobes on their way 23436 |}]
;;

let%expect_test "over SPI: byte 28 of each lane, pin_src_hi, and one transfer set up by the registers alone" =
  let module S = Spi_host in
  let t = S.create () in
  let csr a = List.hd_exn (S.read t ~space:S.Space.csr ~addr:a 1) in
  printf "0x3E after reset %02x" (csr 0x3E);
  S.set_pin_src_hi t 0xA5;
  printf ", written %02x\n" (csr 0x3E);
  List.iter [ 0, 0, 2, 3; 1, 3, 4, 0; 0, 1, 8, 6 ] ~f:(fun (txl, m, d, delay) ->
    let t = S.create () in
    let cpol = m / 2 and cpha = m % 2 in
    let out = answers (m + 60) 4 and back = answers (m + 70) 4 in
    let tx_cfg, rx_cfg = Protocols.spi_lane_cfgs ~cpol ~cpha ~div:8 ~d ~mosi ~miso ~bits:32 () in
    S.load t (spec ~txl ());
    S.set_lane t txl tx_cfg;
    S.set_lane t (1 - txl) rx_cfg;
    let lo, hi =
      Pin_src.pack
        [ sck, (if txl = 0 then Pin_src.lane0_clock else Pin_src.lane1_clock); mosi, (if txl = 0 then Pin_src.lane0 else Pin_src.lane1) ]
    in
    S.set_pin_src t lo;
    S.set_pin_src_hi t hi;
    let ans = Array.of_list (to_bits back) in
    let v, f = device ~d:delay ~now:(fun () -> t.cycle) ~cpol ~cpha ~answer:(fun k -> if k < 32 then ans.(k) else 1) () in
    t.device <- f;
    S.push_tx t out;
    S.start t ();
    S.ticks t 400;
    let rx = S.read t ~space:S.Space.rx ~addr:0 5 in
    printf "sender lane %d, mode %d, D %d, d %d: sent %s got %s; device %s received %s\n" txl m d delay (hex out)
      (hex (to_bytes (List.rev v.got))) (hex back) (hex rx));
  [%expect {|
    0x3E after reset 00, written a5
    sender lane 0, mode 0, D 2, d 3: sent 68 93 a8 6f got 68 93 a8 6f; device 9c 10 49 5f received 9c 10 49 5f 00
    sender lane 1, mode 3, D 4, d 0: sent 7d 17 95 91 got 7d 17 95 91; device 60 bb 70 b2 received 60 bb 70 b2 00
    sender lane 0, mode 1, D 8, d 6: sent c6 2b 8e 06 got c6 2b 8e 06; device d2 dd 5e fa received d2 dd 5e fa 00
    |}]
;;
