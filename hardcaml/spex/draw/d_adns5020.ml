(** adns5020, pick 2 of the draw (plans.txt): a host and an Avago ADNS-5020-EN mouse sensor on NCS, SCLK and the shared SDIO line. Source: the data sheet's
    pages 8, 9 and 11 to 13. SCLK rests high; both sides put a bit out on its fall and take it on its rise. The sensor model is written from the data
    sheet, not from the specs. All of it is simulation. *)

open! Base
open! Stdio
open Spex
open Spec
open Layout
open Dkit

let ncs = 0
and sclk = 1
and sdio = 2

(* ---- Drive ---- *)

(** Times in cycles. [srad] last address bit to the data, [wend] last bit of a write to NCS high, [rend] the same for a read, [gap] NCS high. *)
type times =
  { hp : int
  ; srad : int
  ; wend : int
  ; rend : int
  ; gap : int
  }

(** The host pushes a command byte (bit 7 set: write) and, for a write, the data byte. The answer to a read goes to the RX FIFO. *)
let host { hp; srad; wend; rend; gap } =
  let at n = always |> after (n - 1) in
  let fall_bit = nop |> set sclk false |> send_bit sdio |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0 in
  let rise = nop |> set sclk true |> reset 0 in
  let load = nop |> tx Tx_op.load_rev |> cnt Cnt_op.load8 in
  let byte name ~last =
    [ loc (name ^ "_low") [ edge ~goto:(name ^ "_high") (at hp) rise ]
    ; loc (name ^ "_high") [ edge ~goto:last (always |> flag Flag.cnt_zero) nop; edge ~goto:(name ^ "_low") (at hp) fall_bit ]
    ]
  in
  { name = "adns_host"
  ; locs =
      [ loc "idle" ~accepting:true ~entry:(nop |> set ncs true |> set sclk true |> release sdio)
          [ edge ~goto:"select" (always |> not_flag Flag.tx_empty) (load |> set ncs false |> reset 0) ]
      ; loc "select" [ edge ~goto:"wcmd_low" (at hp |> flag Flag.tx_bit) fall_bit; edge ~goto:"rcmd_low" (at hp) fall_bit ]
      ]
      @ byte "wcmd" ~last:"wait_data"
      @ [ loc "wait_data" [ edge ~goto:"second" (always |> not_flag Flag.tx_empty) load ]; loc "second" [ edge ~goto:"wdata_low" (at hp) fall_bit ] ]
      @ byte "wdata" ~last:"write_end"
      @ [ loc "write_end" [ edge ~goto:"gap" (at wend) (nop |> set ncs true |> release sdio |> reset 0) ] ]
      @ byte "rcmd" ~last:"turn"
      @ [ (* the address bit stays for half a clock after the rise, then the line is free for the sensor *)
          loc "turn" [ edge ~goto:"srad" (at hp) (nop |> release sdio |> cnt Cnt_op.load8) ]
        ; loc "srad" [ edge ~goto:"data_low" (at srad) (nop |> set sclk false |> reset 0) ]
        ; loc "data_low" [ edge ~goto:"data_high" (at hp) (rise |> rx ~pin:sdio Rx_op.shift_msb |> cnt Cnt_op.dec) ]
        ; loc "data_high" [ edge ~goto:"read_end" (always |> flag Flag.cnt_zero) (nop |> rx Rx_op.push); edge ~goto:"data_low" (at hp) (nop |> set sclk false |> reset 0) ]
        ; loc "read_end" [ edge ~goto:"gap" (at rend) (nop |> set ncs true |> reset 0) ]
        ; loc "gap" [ edge ~goto:"idle" (at gap) nop ]
        ]
  }
;;

(** The smallest times of the data sheet, with one cycle more where the wire is sampled; 525 ns after NCS rises the sensor has let SDIO go (at most 500). *)
let fast = { hp = 20; srad = 160; wend = 800; rend = 5; gap = 21 }
let base = { hp = 40; srad = 200; wend = 1200; rend = 8; gap = 32 }
let slow = { hp = 200; srad = 1600; wend = 8000; rend = 50; gap = 210 }

(* ---- Check ---- *)

(** Clock 0: since the last rise of SCLK. Clock 1: since the last bit of the last write. Clock 2: since SDIO changed, SCLK fell or NCS fell. Each command's two
    bytes go to the host. It starts when 30 us have gone by, so that the first write is not judged against the start. Not checked: the set-up time and the
    period of the last bit before tSWW or tSWR, and the duty. *)
let monitor_host = { Host.default with cnt_a = 7; cnt_b = 6 }

let monitor =
  let loc = Spec.loc ~policy:Policy.recover ~watch:(bit ncs lor bit sclk) in
  let rise ?(clk = 0) ns = always |> rises sclk |> pin_lo ncs |> at_least ~clk ns and fall ns = always |> falls sclk |> pin_lo ncs |> at_least ns in
  let take = nop |> rx ~pin:sdio Rx_op.shift_msb |> reset 0 in
  let late = edge ~goto:"data_too_late" (always |> rises sclk |> pin_lo ncs |> window ~clk:2 0 (least 120 - 1)) nop in
  let moved here = edge ~goto:here (always |> changes sdio |> pin_lo sclk |> pin_lo ncs) (nop |> reset 2) in
  let f = nop |> reset 2 in
  let low name next = loc name [ late; moved name; edge ~goto:next (rise 1000) (take |> cnt Cnt_op.dec) ] in
  let high name ~last ~last_do next = loc name [ edge ~goto:last (fall 500 |> flag Flag.cnt_zero) last_do; edge ~goto:next (fall 500) f ] in
  let push = f |> rx Rx_op.push in
  { name = "adns_monitor"
  ; locs =
      [ Spec.loc "settle" [ edge ~goto:"lost" (always |> after ~clk:1 (least 30_000)) nop ]
      ; (* after a violation: until NCS is high *)
        Spec.loc "lost" [ edge ~goto:"idle" (always |> pin_hi ncs) nop ]
      ; loc "idle" ~accepting:true [ edge ~goto:"selected" (always |> falls ncs |> pin_hi sclk) f ]
      ; loc "selected" [ edge ~goto:"first_low" (fall 500) f ]
      ; loc "first_low" [ late; moved "first_low"; edge ~goto:"direction" (rise 1000) take ]
      ; loc "direction"
          [ edge ~goto:"write_cmd_low" (fall 500 |> flag Flag.rx_bit0) (f |> cnt Cnt_op.load_a); edge ~goto:"read_cmd_low" (fall 500) (f |> cnt Cnt_op.load_b) ]
      ; low "write_cmd_low" "write_cmd_high"
      ; high "write_cmd_high" ~last:"write_data_low" ~last_do:(push |> cnt Cnt_op.load_a) "write_cmd_low"
      ; low "write_data_low" "write_data_high"
      ; high "write_data_high" ~last:"write_last_bit" ~last_do:f "write_data_low"
      ; loc "write_last_bit" [ edge ~goto:"write_end" (rise ~clk:1 30_000) (take |> reset 1) ]
      ; loc "write_end" [ edge ~goto:"idle" (always |> rises ncs |> at_least 20_000) push; edge ~goto:"first_low" (fall 500) push ]
      ; low "read_cmd_low" "read_cmd_high"
      ; high "read_cmd_high" ~last:"read_last_address_bit" ~last_do:f "read_cmd_low"
      ; loc "read_last_address_bit" [ edge ~goto:"read_wait" (rise ~clk:1 20_000) take ]
      ; loc "read_wait" [ edge ~goto:"read_data_low" (fall 4000) (push |> cnt Cnt_op.load_a) ]
      ; loc "read_data_low" [ edge ~goto:"read_data_high" (rise 1000) (take |> cnt Cnt_op.dec) ]
      ; high "read_data_high" ~last:"read_last_bit" ~last_do:f "read_data_low"
      ; loc "read_last_bit" [ edge ~goto:"read_end" (rise 1000) take ]
      ; loc "read_end" [ edge ~goto:"idle" (always |> rises ncs |> at_least 120) push; edge ~goto:"first_low" (fall 500) push ]
      ; Spec.loc "data_too_late" ~policy:Policy.recover ~inv:(0, 0) []
      ]
  }
;;

(* the recover location is "lost" *)
let recover = 1

(* ---- the sensor, from the data sheet ---- *)

type sensor =
  { regs : int array
  ; mutable now : int
  ; mutable prev : int
  ; mutable n : int (** rising edges of this command *)
  ; mutable sr : int
  ; mutable cmd : int
  ; mutable t_rise : int
  ; mutable t_sdio : int
  ; mutable t_ncs : int
  ; mutable t_write : int (** last bit of the last write *)
  ; mutable t_read : int
  ; mutable drives : (int * int) option (** from when, level *)
  ; mutable broken : string list
  ; mutable done_ : (int * int) list
  }

(** [delay]: SDIO after the falling SCLK, at most 120 ns. NCS and SCLK have pull-ups. *)
let sensor ~delay =
  let far = -1_000_000 in
  let s =
    { regs = Array.create ~len:128 0; now = 0; prev = 0xFF; n = 0; sr = 0; cmd = 0; t_rise = far; t_sdio = far; t_ncs = far; t_write = far; t_read = far; drives = None; broken = []; done_ = [] }
  in
  s.regs.(0) <- 0x12;
  let rule name got limit = if got < limit then s.broken <- Printf.sprintf "%s %d ns" name got :: s.broken in
  let device ~out ~oe =
    s.now <- s.now + cycle;
    let mine = match s.drives with Some (t, v) when s.now >= t -> Some v | _ -> None in
    if Option.is_some mine && has oe sdio then s.broken <- "both drive SDIO" :: s.broken;
    let p = H.pullups ~out ~oe in
    let p = match mine with Some v -> p land lnot (bit sdio) lor (v lsl sdio) | None -> p in
    let rise x = has p x && not (has s.prev x) and fall x = (not (has p x)) && has s.prev x in
    let busy = s.n % 16 <> 0 in
    if Bool.( <> ) (has p sdio) (has s.prev sdio) then s.t_sdio <- s.now;
    if fall ncs then (s.t_ncs <- s.now; s.n <- 0);
    if rise ncs
    then (
      if busy then s.broken <- Printf.sprintf "NCS high after %d clocks" s.n :: s.broken;
      if s.n > 0 then if s.cmd land 0x80 <> 0 then rule "tSCLK-NCS of a write" (s.now - s.t_rise) 20_000 else rule "tSCLK-NCS of a read" (s.now - s.t_rise) 120;
      s.drives <- None);
    if not (has p ncs)
    then (
      if rise sclk
      then (
        rule "SCLK period" (s.now - s.t_rise) 1000;
        if s.n = 0 then rule "tNCS-SCLK" (s.now - s.t_ncs) 120;
        s.t_rise <- s.now;
        let k = s.n % 16 in
        let reading = k >= 8 && s.cmd land 0x80 = 0 in
        if not reading then rule "tsetup" (s.now - s.t_sdio) 120;
        s.sr <- ((s.sr lsl 1) lor Bool.to_int (has p sdio)) land 0xFF;
        s.n <- s.n + 1;
        if k = 7
        then (
          s.cmd <- s.sr;
          if s.cmd land 0x80 = 0 then rule "tSWR" (s.now - s.t_write) 20_000);
        if k = 15
        then
          if reading
          then s.t_read <- s.now
          else (
            rule "tSWW" (s.now - s.t_write) 30_000;
            s.t_write <- s.now;
            s.regs.(s.cmd land 0x7F) <- s.sr);
        if k = 15 then s.done_ <- (s.cmd, s.sr) :: s.done_);
      if fall sclk
      then (
        let k = s.n % 16 in
        if k = 0 then (rule "tSRW or tSRR" (s.now - s.t_read) 500; s.drives <- None);
        if k >= 8 && s.cmd land 0x80 = 0
        then (
          if k = 8 then rule "tSRAD" (s.now - s.t_rise) 4000;
          s.drives <- Some (s.now + delay, (s.regs.(s.cmd) lsr (15 - k)) land 1))));
    s.prev <- p;
    p
  in
  s, device
;;

let run ?(delay = 120) ?(tx = [ 0x00; 0x8D; 0xA5; 0x0D; 0x8D; 0x5A; 0x0D ]) times =
  let s, device = sensor ~delay in
  let r = drive (Fast.load (host times)) ~device ~tx:(List.map tx ~f:(fun b -> b, false)) ~cycles:(40 * ((times.hp * 90) + times.wend + times.srad) / 8) in
  r, s
;;

let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

let%expect_test "Drive: Product_ID, Mouse_Control written twice and read back; the data sheet's model finds no broken limit" =
  List.iter [ "fast", fast; "base", base; "slow", slow ] ~f:(fun (name, t) ->
    List.iter [ 0; 120 ] ~f:(fun delay ->
      let r, s = run ~delay t in
      printf "%s, SDIO after %d ns: host has %s; sensor saw %s; broken: %s\n" name delay (hex r.rx)
        (String.concat ~sep:" " (List.rev_map s.done_ ~f:(fun (c, d) -> Printf.sprintf "%02x:%02x" c d)))
        (if List.is_empty s.broken then "none" else String.concat ~sep:", " (List.rev s.broken))));
  [%expect {|
    fast, SDIO after 0 ns: host has 12 a5 5a; sensor saw 00:12 8d:a5 0d:a5 8d:5a 0d:5a; broken: none
    fast, SDIO after 120 ns: host has 12 a5 5a; sensor saw 00:12 8d:a5 0d:a5 8d:5a 0d:5a; broken: none
    base, SDIO after 0 ns: host has 12 a5 5a; sensor saw 00:12 8d:a5 0d:a5 8d:5a 0d:5a; broken: none
    base, SDIO after 120 ns: host has 12 a5 5a; sensor saw 00:12 8d:a5 0d:a5 8d:5a 0d:5a; broken: none
    slow, SDIO after 0 ns: host has 12 a5 5a; sensor saw 00:12 8d:a5 0d:a5 8d:5a 0d:5a; broken: none
    slow, SDIO after 120 ns: host has 12 a5 5a; sensor saw 00:12 8d:a5 0d:a5 8d:5a 0d:5a; broken: none
    |}]
;;

let%expect_test "the model notices wrong hosts" =
  List.iter
    [ "hp 475 ns", { base with hp = 19 }; "tSRAD 3.5 us", { base with srad = 140 }; "NCS 15 us after a write", { base with wend = 600 } ]
    ~f:(fun (name, t) ->
      let _, s = run t in
      printf "%s: %s\n" name (String.concat ~sep:", " (List.dedup_and_sort s.broken ~compare:String.compare)));
  [%expect {|
    hp 475 ns: SCLK period 950 ns
    tSRAD 3.5 us: tSRAD 3500 ns
    NCS 15 us after a write: tSCLK-NCS of a write 15000 ns
    |}]
;;

let%expect_test "Drive, read by sigrok" =
  in_temp (fun dir ->
    List.iter [ "fast", fast; "slow", slow ] ~f:(fun (name, t) ->
      let r, _ = run t in
      let lines = sigrok ~dir r.levels ~names:[ "ncs"; "sclk"; "sdio" ] ~decoder:"spi:clk=sclk:mosi=sdio:miso=sdio:cs=ncs:cpol=1:cpha=1,adns5020" ~filter:"adns5020" name in
      printf "%s: %s\n" name (String.concat ~sep:" | " lines)));
  [%expect {|
    fast: Product_ID: 18 | Mouse_Control: 0xa5 | Mouse_Control: 165 | Mouse_Control: 0x5a | Mouse_Control: 90
    slow: Product_ID: 18 | Mouse_Control: 0xa5 | Mouse_Control: 165 | Mouse_Control: 0x5a | Mouse_Control: 90
    |}]
;;

(* ---- Check ---- *)

(** One command as a wave, SCLK high before and after. [hp] half a clock, [first] SCLK high before the first bit, [srad], [clocks] all 16 or fewer. A bit
    appears [d] ns after SCLK falls. *)
let command ?(hp = 1000) ?first ?(srad = 5000) ?(clocks = 16) ?(d = 100) ?(tail = 0) (cmd, data) : wave =
  let first = Option.value first ~default:hp in
  let level k = if k < 0 then 1 else ((if k < 8 then cmd lsr (7 - k) else data lsr (15 - k)) land 1) in
  let pins ~c k = (c lsl sclk) lor (level k lsl sdio) in
  [ bit sclk lor bit sdio, first ]
  @ List.concat
      (List.init clocks ~f:(fun k ->
         let high = if k = clocks - 1 then tail else if k = 7 && cmd land 0x80 = 0 then srad else hp in
         [ pins ~c:0 (k - 1), d; pins ~c:0 k, hp - d; pins ~c:1 k, high ]))
;;

let quiet ns : wave = [ bit ncs lor bit sclk lor bit sdio, ns ]
let frame ?(gap = 2000) w = w @ quiet gap
let start = quiet 40_000
let read_id = 0x00, 0x12
let wr v = 0x8D, v
let rd v = 0x0D, v

(** The covered transfer with NCS framed commands: read, write, read back. *)
let transfer ~hp ~first ~srad ~wend ~rend ~gap ?clocks v =
  let c ?clocks tail x = frame ~gap (command ~hp ~first ~srad ~tail ?clocks x) in
  c rend read_id @ c wend (wr v) @ c ?clocks rend (rd v)
;;

let w_base ?srad:(s = 5000) ?clocks v = transfer ~hp:1000 ~first:1000 ~srad:s ~wend:30_000 ~rend:180 ~gap:2000 ?clocks v
let w_fast v = transfer ~hp:500 ~first:120 ~srad:4000 ~wend:20_000 ~rend:120 ~gap:500 v
let w_slow v = transfer ~hp:5000 ~first:5000 ~srad:40_000 ~wend:200_000 ~rend:1200 ~gap:10_000 v
let bytes v = [ 0x00; 0x12; 0x8D; v; 0x0D; v ]

let%expect_test "Check: correct traffic" =
  let m = Fast.load ~host:monitor_host monitor in
  List.iter [ "fast", w_fast; "base", (fun v -> w_base v); "slow", w_slow ] ~f:(fun (name, f) ->
    silent ~recover name m (start @ f 0xA5 @ f 0x02) ~rx:(bytes 0xA5 @ bytes 0x02));
  [%expect {|
    silent: fast (5 phases)
    silent: base (5 phases)
    silent: slow (5 phases)
    |}]
;;

(** Two writes in one frame at 1 MHz; [apart]: last bit to last bit. *)
let two_writes ~apart =
  let c = command ~hp:500 in
  frame (c ~tail:0 (wr 0x11) @ c ~first:(apart - 15_500) ~tail:30_000 (wr 0x22))
;;

let%expect_test "Check: the three faults of plans.txt" =
  let m = Fast.load ~host:monitor_host monitor in
  let base = start @ w_base 0xA5 in
  let fault = faults ~recover m ~base in
  let before_read_back = length (start @ w_base 0xA5) - length (frame (command ~tail:180 (rd 0xA5))) in
  let early = start @ w_base ~srad:2000 0xA5 in
  (* the first read: 1000 ns, 8 clocks of 2000 ns less the last high time, then 2000 ns *)
  fault "1. the data clock 2 us after the last address bit" ~faulty:early ~at:(40_000 + 1000 + 15_000 + 2000) ~want:("UNEXPECTED", "read_wait") ();
  fault "2. NCS high after 7 of the 8 data clocks" ~faulty:(start @ w_base ~clocks:15 0xA5)
    ~at:(before_read_back + 1000 + 15_000 + 5000 + (6 * 2000) + 1000 + 180) ~want:("UNEXPECTED", "read_data_high") ~pins:(fun p -> has p ncs) ();
  let fault = faults ~recover m ~base:(start @ two_writes ~apart:35_000) in
  fault "3. the second write's last bit 20 us after the first's" ~faulty:(start @ two_writes ~apart:20_000) ~at:(40_000 + 500 + 15_500 + 20_000) ~want:("UNEXPECTED", "write_last_bit") ();
  [%expect {|
    traffic without a fault: nothing logged
    fault: 1. the data clock 2 us after the last address bit          caught at 5 of 5 phases: UNEXPECTED in read_wait
    fault: 2. NCS high after 7 of the 8 data clocks                   caught at 5 of 5 phases: UNEXPECTED in read_data_high
    traffic without a fault: nothing logged
    fault: 3. the second write's last bit 20 us after the first's     caught at 5 of 5 phases: UNEXPECTED in write_last_bit
    |}]
;;
