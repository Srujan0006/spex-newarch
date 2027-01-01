(** mlx90614, pick 7 of the draw (plans.txt): a host reads the object temperature (RAM 0x07) of a Melexis MLX90614 at address 0x5A, an SMBus read word with its
    check byte (PEC), on two open-drain wires. Source: the data sheet's sections 4.1.4.3.7 (with an example: 0x3AD2, PEC 0x30) and 4.1.4.3.12. The sensor below
    is written from that, not from the specs. All of it is simulation. *)

open! Base
open! Stdio
open Spex
open Spec
open Layout
open Dkit

let scl = 0
let sda = 1
let us n = n * 1000 / cycle

(* ---- Drive ---- *)

(** The host pushes address and write (0xB4), the command, marked, and address and read (0xB5, [match_a]). All six bytes on the wires are shifted in, so that the
    check byte covers them, and they reach the host only if it is right. Register 0 counts the bytes read. *)
let reader_host = { Host.default with rx_commit = true; crc_mode = 1; match8 = true; match_a = 0xB5; match_b = 0xB5; match_mask = 0xFF }

(** SCL is low for 1 us more than [low] cycles, and high for [high]. SDA changes 1 us after SCL falls (the sensor wants at most 1.5 us). *)
let reader ~low ~high =
  let at n = always |> after (n - 1) in
  let z = nop |> reset 0 in
  let fall = z |> set scl false in
  let hold = at (us 1) and rest = at low and top = at high in
  let byte a = a |> tx Tx_op.load_rev |> cnt Cnt_op.load8 in
  let sample = z |> rx ~pin:sda Rx_op.shift_msb in
  (* SCL goes up when every device lets it *)
  let rise name goto act = loc name [ edge ~goto (always |> pin_hi scl) act ] in
  let up name goto = loc name [ edge ~goto rest (z |> set scl true) ] in
  { name = "mlx_reader"
  ; locs =
      [ loc "idle" ~accepting:true ~entry:(nop |> set scl true |> set sda true) [ edge ~goto:"start" (always |> not_flag Flag.tx_empty |> pin_hi scl |> pin_hi sda) (byte z |> set sda false) ]
      ; loc "start" [ edge ~goto:"bit_hold" (at (us 5)) fall ]
      ; loc "bit_hold" [ edge ~goto:"bit_low" hold (z |> send_bit sda |> tx Tx_op.shift |> cnt Cnt_op.dec) ]
      ; up "bit_low" "bit_rise"
      ; rise "bit_rise" "bit_high" sample
      ; loc "bit_high" [ edge ~goto:"ack_hold" (top |> flag Flag.cnt_zero) (fall |> rx Rx_op.push); edge ~goto:"bit_hold" top fall ]
      ; loc "ack_hold" [ edge ~goto:"ack_low" hold (z |> set sda true) ]
      ; up "ack_low" "ack_rise"
      ; rise "ack_rise" "ack_high" z
      ; loc "ack_high" [ edge ~goto:"acked" (top |> pin_lo sda) fall; edge ~goto:"not_acknowledged" top nop ]
      ; loc "acked"
          [ edge ~goto:"next_address" (always |> last_byte) nop; edge ~goto:"read_first" (always |> flag Flag.match_a) nop
          ; edge ~goto:"bit_hold" (always |> not_flag Flag.tx_empty) (byte nop) ]
      ; loc "next_address" [ edge ~goto:"restart_hold" (always |> not_flag Flag.tx_empty) (byte nop) ]
      ; loc "restart_hold" [ edge ~goto:"restart_low" hold z ]
      ; up "restart_low" "restart_rise"
      ; rise "restart_rise" "restart_high" z
      ; loc "restart_high" [ edge ~goto:"start" (at (us 5)) (z |> set sda false) ]
      ; loc "read_first" [ edge ~goto:"read_low" hold (z |> set sda true |> cnt Cnt_op.load8) ]
      ; loc "read_hold" [ edge ~goto:"read_low" hold z ]
      ; up "read_low" "read_rise"
      ; rise "read_rise" "read_high" (sample |> cnt Cnt_op.dec)
      ; loc "read_high" [ edge ~goto:"give_ack" (top |> flag Flag.cnt_zero) (fall |> rx Rx_op.push); edge ~goto:"read_hold" top fall ]
      ; loc "give_ack" [ edge ~goto:"give_ack_low" hold (z |> set sda false) ]
      ; up "give_ack_low" "give_ack_rise"
      ; rise "give_ack_rise" "give_ack_high" z
      ; loc "give_ack_high" [ edge ~goto:"three" top fall ]
      ; compute "three" Op.[ add (Reg 0) (R 0) (Const 1); cmp (R 0) (Const 3) ] ~cond:Zero ~goto:"stop_hold" ~otherwise:"read_first"
      ; loc "stop_hold" [ edge ~goto:"stop_low" hold (z |> set sda false) ]
      ; up "stop_low" "stop_rise"
      ; rise "stop_rise" "stop_high" z
      ; loc "stop_high" [ edge ~goto:"pec" top (z |> set sda true) ]
      ; loc "pec" [ edge ~goto:"again" (always |> flag Flag.crc_good) (rx_push_commit ~partial:true nop); edge ~goto:"wrong_pec" always nop ]
      ; loc "wrong_pec" ~policy:Policy.recover ~inv:(0, 0) []
      ; loc "not_acknowledged" ~policy:Policy.recover ~inv:(0, 0) []
      ; (* after an error: drop what the host still has here, and send a STOP *)
        loc "give_up" ~entry:(nop |> set scl false)
          [ edge ~goto:"give_up" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load); edge ~goto:"give_up_low" always (z |> set sda false) ]
      ; up "give_up_low" "give_up_rise"
      ; rise "give_up_rise" "give_up_high" z
      ; loc "give_up_high" [ edge ~goto:"again" top (z |> set sda true) ]
      ; compute "again" Op.[ mov (Reg 0) (Const 0) ] ~goto:"bus_free"
      ; loc "bus_free" [ edge ~goto:"idle" (at (us 10)) nop ]
      ]
  }
;;

let index (s : Spec.t) name = fst (List.findi_exn s.locs ~f:(fun _ l -> String.equal l.name name))

(* ---- Check ---- *)

(** A read word of the sensor at 0x5A, byte by byte; the host gets the six bytes of a transfer when its PEC is right, and none of any other. A transfer to
    another address is left alone. SCL low is timed in steps of 1.6 us. Register 0 counts the bytes read. Not checked: that SCL is at most 100 kHz. *)
let monitor_host = { Host.default with rx_commit = true; crc_mode = 1; match8 = true; match_a = 0xB4; match_b = 0xB5; match_mask = 0xFF }

let monitor =
  let z = nop |> reset 0 in
  let loc = loc ~policy:Policy.recover in
  let error name = Spec.loc name ~policy:Policy.recover ~inv:(0, 0) [] in
  let rises_ = always |> rises scl and falls_ = always |> falls scl in
  let low name edges = loc name ~prescale:Prescale.div64 ~inv:(0, (27_000_000 / 1600) + 1) edges in
  let high name edges = loc name ~inv:(0, most 45_000) edges in
  let cut = edge ~goto:"start_or_stop_in_a_byte" (always |> changes sda) nop in
  let shift = z |> rx ~pin:sda Rx_op.shift_msb |> cnt Cnt_op.dec in
  let byte name = [ low (name ^ "_low") [ edge ~goto:(name ^ "_high") rises_ shift ]; high (name ^ "_high") [ edge ~goto:(name ^ "_ack") (falls_ |> flag Flag.cnt_zero) (z |> rx Rx_op.push); edge ~goto:(name ^ "_low") falls_ z; cut ] ] in
  let first = z |> cnt Cnt_op.load8 in
  (* the sensor must pull SDA low *)
  let ack name goto = [ low (name ^ "_ack") [ edge ~goto:(name ^ "_ack_high") (rises_ |> pin_lo sda) z; edge ~goto:"not_acknowledged" rises_ nop ]; high (name ^ "_ack_high") [ edge ~goto falls_ first; cut ] ] in
  { name = "mlx_monitor"
  ; locs =
      [ loc "idle" ~accepting:true [ edge ~goto:"start" (always |> falls sda |> pin_hi scl) (z |> crc_init) ]
      ; high "start" [ edge ~goto:"address_low" falls_ first ]
      ]
      @ byte "address"
      @ [ loc "address_ack" [ edge ~goto:"write_ack" (always |> flag Flag.match_a) nop; edge ~goto:"other_device" always nop ] ]
      @ ack "write" "command_low"
      @ byte "command"
      @ ack "command" "before_restart_low"
      @ [ low "before_restart_low" [ edge ~goto:"restart" (rises_ |> pin_hi sda) z; edge ~goto:"no_repeated_start" rises_ nop ]
        ; high "restart" [ edge ~goto:"restart_hold" (always |> falls sda) nop; edge ~goto:"no_repeated_start" falls_ nop ]
        ; high "restart_hold" [ edge ~goto:"again_low" falls_ first ]
        ]
      @ byte "again"
      @ [ loc "again_ack" [ edge ~goto:"read_ack" (always |> flag Flag.match_b) nop; edge ~goto:"wrong_read_address" always nop ] ]
      @ ack "read" "data_low"
      @ byte "data"
      @ [ compute "data_ack" Op.[ add (Reg 0) (R 0) (Const 1); cmp (R 0) (Const 3) ] ~cond:Zero ~goto:"last_ack" ~otherwise:"host_ack" ]
      @ ack "host" "data_low"
      @ [ (* the host may answer the PEC with either level *)
          low "last_ack" [ edge ~goto:"last_ack_high" rises_ z ]
        ; high "last_ack_high" [ edge ~goto:"stop_low" falls_ z; cut ]
        ; low "stop_low" [ edge ~goto:"stop" rises_ z ]
        ; high "stop" [ edge ~goto:"pec" (always |> rises sda) nop ]
        ; loc "pec" [ edge ~goto:"clear" (always |> flag Flag.crc_good) (rx_push_commit ~partial:true nop); edge ~goto:"wrong_pec" always nop ]
        ; error "wrong_pec"; error "no_repeated_start"; error "wrong_read_address"; error "not_acknowledged"; error "start_or_stop_in_a_byte"
        ; (* until the next STOP *)
          Spec.loc "other_device" [ edge ~goto:"clear" (always |> rises sda |> pin_hi scl) nop ]
        ; compute "clear" [ Op.mov (Reg 0) (Const 0) ] ~goto:"idle"
        ]
  }
;;

(* ---- the sensor, from the data sheet ---- *)

(** x^8 + x^2 + x + 1, over every byte of the transfer. *)
let pec bytes = List.fold bytes ~init:0 ~f:(fun c b -> Fn.apply_n_times ~n:8 (fun c -> if c land 0x80 <> 0 then ((c lsl 1) lxor 0x107) land 0xFF else c lsl 1) (c lxor b))

type sensor =
  { mutable now : int
  ; mutable p : int
  ; mutable t_scl : int
  ; mutable t_rise : int
  ; mutable n : int (** clocks in this byte, 9 with the acknowledge *)
  ; mutable sr : int
  ; mutable got : int list (** the last one first *)
  ; mutable mode : [ `Off | `Listen | `Send of int list ]
  ; mutable pull : (int * bool) list (** SDA: from this time pulled low or not *)
  ; mutable low : bool
  ; mutable release_scl : int
  ; mutable broken : string list
  ; mutable seen : string list
  }

(** [value]: RAM 0x07. [stretch]: SCL is held low this long after the command's acknowledge, by another device on the bus. [flip]: a bit of the PEC. *)
let sensor ?(value = 0x3AD2) ?(stretch = 0) ?(flip = 0) ?(absent = false) () =
  let s = { now = 0; p = 3; t_scl = 0; t_rise = -100_000; n = 0; sr = 0; got = []; mode = `Off; pull = []; low = false; release_scl = 0; broken = []; seen = [] } in
  let say fmt = Printf.ksprintf (fun x -> s.broken <- x :: s.broken) fmt and saw x = s.seen <- x :: s.seen in
  let later ns v = s.pull <- s.pull @ [ s.now + ns, v ] in
  let device ~out ~oe =
    s.now <- s.now + cycle;
    (match s.pull with (t, v) :: rest when s.now >= t -> s.low <- v; s.pull <- rest | _ -> ());
    let host = (out land oe) lor (lnot oe land 0xFF) in
    let p = host land (if s.low then lnot (bit sda) else -1) land if s.now < s.release_scl then lnot (bit scl) else -1 in
    let was = s.p in
    s.p <- p land 3;
    let hi x = has p x and h0 x = has was x in
    if hi scl && h0 scl && Bool.( <> ) (hi sda) (h0 sda)
    then
      if h0 sda
      then (saw "S"; if List.is_empty s.got then s.t_scl <- s.now; s.mode <- (if absent then `Off else `Listen); s.n <- 0; s.got <- (match s.got with [ _; _ ] as l -> l | _ -> []))
      else (saw "P"; s.mode <- `Off; s.got <- []);
    if hi scl && not (h0 scl)
    then (
      if s.now - s.t_scl > 27_000_000 then say "SCL low for %d ns" (s.now - s.t_scl);
      if s.now - s.t_rise < 10_000 then say "SCL period %d ns" (s.now - s.t_rise);
      s.t_scl <- s.now; s.t_rise <- s.now;
      s.n <- s.n + 1;
      if s.n <= 8 then s.sr <- ((s.sr lsl 1) lor Bool.to_int (hi sda)) land 0xFF
      else (match s.mode with `Send _ when hi sda && List.length s.got > 3 -> s.mode <- `Off | _ -> ()));
    if (not (hi scl)) && h0 scl
    then (
      if s.now - s.t_scl > 45_000 then say "SCL high for %d ns" (s.now - s.t_scl);
      s.t_scl <- s.now;
      let data b k = (b lsr (7 - k)) land 1 = 0 in
      let ninth = s.n = 9 in
      if ninth then s.n <- 0;
      (match s.mode with
       | `Off -> ()
       | `Listen when s.n = 8 ->
         s.got <- s.sr :: s.got;
         saw (Printf.sprintf "%02x" s.sr);
         (match List.rev s.got with
          | [ 0xB4 ] | [ 0xB4; 7 ] -> later 2000 true
          | [ 0xB4; 7; 0xB5 ] ->
            later 2000 true;
            let d = [ value land 0xFF; value lsr 8 ] in
            s.mode <- `Send (d @ [ pec ([ 0xB4; 7; 0xB5 ] @ d) lxor flip ])
          | l -> say "bytes %s" (String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))); s.mode <- `Off)
       | `Listen -> if ninth then (later 1000 false; if List.length s.got = 2 then s.release_scl <- s.now + stretch)
       | `Send [] -> if s.n = 0 || s.n = 8 then later 1000 false
       | `Send (b :: rest) ->
         if s.n = 8 && List.length s.got >= 3 && not (List.is_empty s.got)
         then (
           (* the first 8 of a read: the address's own acknowledge goes on; after that, the host's *)
           later 1000 false;
           s.got <- 0 :: s.got;
           s.mode <- `Send rest)
         else if s.n < 8 then later 1000 (data b s.n)));
    p
  in
  s, device
;;

let transfer_bytes = [ 0xB4, false; 0x07, true; 0xB5, false ]
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let or_none = function [] -> "none" | l -> String.concat ~sep:" " (List.rev l)

let run ?value ?stretch ?flip ?absent ?(times = 1) ~low ~high () =
  let s, device = sensor ?value ?stretch ?flip ?absent () in
  let spec = reader ~low ~high in
  let l = Fast.load ~host:reader_host ~setup:(fun h -> Spex_test.Harness.set h.i.host.open_drain 3) spec in
  let tx = List.concat (List.init times ~f:(fun _ -> transfer_bytes)) in
  drive ~recover:(index spec "give_up") l ~device ~tx ~cycles:((times * 62 * (low + high + us 1 + 40)) + us (Option.value stretch ~default:0 / 1000) + us 200), s
;;

let fast = us 5, us 4 + 10
let middle = us 9, us 10
let slow = us 59, us 40

let%expect_test "Drive: a read word" =
  List.iter
    [ "100 kHz, twice", (fun () -> let low, high = fast in run ~times:2 ~low ~high ()); "50 kHz", (fun () -> let low, high = middle in run ~low ~high ())
    ; "10 kHz, SCL held low for 26 ms", (fun () -> let low, high = slow in run ~value:0x1234 ~stretch:26_000_000 ~low ~high ())
    ; "wrong PEC", (fun () -> let low, high = middle in run ~flip:1 ~low ~high ()); "no sensor", (fun () -> let low, high = middle in run ~absent:true ~low ~high ()) ]
    ~f:(fun (name, f) ->
      let r, s = f () in
      printf "%s: sensor saw %s; host got %s; log: %s; broken: %s\n" name (or_none s.seen) (hex r.rx) (or_none (List.rev_map r.log ~f:(fun e -> e.loc))) (or_none s.broken));
  [%expect {|
    100 kHz, twice: sensor saw S b4 07 S b5 P S b4 07 S b5 P; host got b4 07 b5 d2 3a 30 b4 07 b5 d2 3a 30; log: none; broken: none
    50 kHz: sensor saw S b4 07 S b5 P; host got b4 07 b5 d2 3a 30; log: none; broken: none
    10 kHz, SCL held low for 26 ms: sensor saw S b4 07 S b5 P; host got b4 07 b5 34 12 d5; log: none; broken: none
    wrong PEC: sensor saw S b4 07 S b5 P P; host got ; log: wrong_pec; broken: none
    no sensor: sensor saw S P; host got ; log: not_acknowledged; broken: none
    |}]
;;

let%expect_test "the model notices wrong hosts" =
  List.iter [ "SCL 111 kHz", us 4, us 4; "SCL high 50 us", us 20, us 50 ] ~f:(fun (name, low, high) ->
    let _, s = run ~low ~high () in
    printf "%s: %s\n" name (or_none (List.dedup_and_sort s.broken ~compare:String.compare)));
  [%expect {|
    SCL 111 kHz: SCL period 9100 ns
    SCL high 50 us: SCL high for 50100 ns
    |}]
;;

let%expect_test "Drive, read by sigrok" =
  in_temp (fun dir ->
    List.iter [ "fast", fast; "middle", middle; "slow", slow ] ~f:(fun (name, (low, high)) ->
      let r, _ = run ~low ~high () in
      let d f = sigrok ~ns:500 ~dir ((3, 400) :: r.levels) ~names:[ "scl"; "sda" ] ~decoder:f in
      printf "%s: %s; its mlx90614 decoder: %s\n" name
        (String.concat ~sep:" | " (d "i2c:scl=scl:sda=sda" ~filter:"i2c=addr-data" (name ^ "1")))
        (match d "i2c:scl=scl:sda=sda,mlx90614" ~filter:"mlx90614" (name ^ "2") with [] -> "nothing" | l -> String.concat ~sep:" | " l)));
  [%expect {|
    fast: Start | Write | Address write: 5A | ACK | Data write: 07 | ACK | Start repeat | Read | Address read: 5A | ACK | Data read: D2 | ACK | Data read: 3A | ACK | Data read: 30 | ACK | Stop; its mlx90614 decoder: nothing
    middle: Start | Write | Address write: 5A | ACK | Data write: 07 | ACK | Start repeat | Read | Address read: 5A | ACK | Data read: D2 | ACK | Data read: 3A | ACK | Data read: 30 | ACK | Stop; its mlx90614 decoder: nothing
    slow: Start | Write | Address write: 5A | ACK | Data write: 07 | ACK | Start repeat | Read | Address read: 5A | ACK | Data read: D2 | ACK | Data read: 3A | ACK | Data read: 30 | ACK | Stop; its mlx90614 decoder: nothing
    |}]
;;

(* ---- Check ---- *)

(** A read word as a wave, SDA changing 1 us after SCL falls. [extra]: more SCL low time before the repeated START. *)
let wave ?(restart = true) ?(extra = 0) ?(flip = 0) ?(last_nack = false) ~low ~high value : wave =
  let clock v = [ bit sda * v, low - 1000; (bit sda * v) lor 1, high ] in
  (* the 1 us after the fall still has the level before it *)
  let level = ref 1 in
  let c ?(more = 0) v =
    let w = ((bit sda * !level, 1000 + more) :: clock v) in
    level := v;
    w
  in
  let byte b ~ack = List.concat (List.init 8 ~f:(fun k -> c ((b lsr (7 - k)) land 1))) @ c (Bool.to_int (not ack)) in
  (* SCL is high before and after SDA falls, together at most 45 us *)
  let part = Int.min high 20_000 in
  let start = level := 0; [ 1, part ] in
  let d = [ value land 0xFF; value lsr 8 ] in
  let check = pec ([ 0xB4; 7; 0xB5 ] @ d) lxor flip in
  let head = ((3, 20_000) :: start) @ byte 0xB4 ~ack:true @ byte 0x07 ~ack:true in
  let again = if restart then (level := 0; [ 2, extra + low; 3, part; 1, part ]) else [] in
  let address = byte 0xB5 ~ack:true in
  let first = byte (List.nth_exn d 0) ~ack:true in
  let second = byte (List.nth_exn d 1) ~ack:true in
  let p = byte check ~ack:(not last_nack) in
  let stop = c 0 in
  head @ again @ address @ first @ second @ p @ stop @ [ 3, 50_000 ]
;;

let bytes value = let d = [ value land 0xFF; value lsr 8 ] in let b = [ 0xB4; 7; 0xB5 ] @ d in b @ [ pec b ]

let%expect_test "Check: correct traffic" =
  printf "the data sheet's example, 0x3AD2: PEC %02x\n" (pec [ 0xB4; 7; 0xB5; 0xD2; 0x3A ]);
  let m = Fast.load ~host:monitor_host monitor in
  let recover = index monitor "other_device" in
  silent ~recover "100 kHz, two values" m (wave ~low:5500 ~high:4500 0x3AD2 @ wave ~last_nack:true ~low:5500 ~high:4500 0x1234) ~rx:(bytes 0x3AD2 @ bytes 0x1234);
  silent ~recover "base, 50 kHz" m (wave ~low:10_000 ~high:10_000 0x3AD2) ~rx:(bytes 0x3AD2);
  silent ~recover "10 kHz, SCL high 40 us, once low for 26 ms" m (wave ~extra:(26_000_000 - 60_000) ~low:60_000 ~high:40_000 0x3AD2) ~rx:(bytes 0x3AD2);
  [%expect {|
    the data sheet's example, 0x3AD2: PEC 30
    silent: 100 kHz, two values (5 phases)
    silent: base, 50 kHz (5 phases)
    silent: 10 kHz, SCL high 40 us, once low for 26 ms (5 phases)
    |}]
;;

let%expect_test "Check: the three faults of plans.txt" =
  let m = Fast.load ~host:monitor_host monitor in
  let low = 10_000 and high = 10_000 in
  let fault = faults ~recover:(index monitor "other_device") m ~base:(wave ~low ~high 0x3AD2) in
  (* START at 20 us, SCL falls 10 us later, and two bytes of 9 clocks of 20 us *)
  let restart = 20_000 + high + (18 * (low + high)) in
  fault "1. SCL low for 30 ms before the repeated START" ~faulty:(wave ~extra:(30_000_000 - low) ~low ~high 0x3AD2) ~at:(restart + 27_000_000) ~within:4000 ~want:("TIMEOUT", "before_restart_low") ();
  (* the address's first bit is 1: the missing START shows when SCL falls after it *)
  fault "2. no repeated START" ~faulty:(wave ~restart:false ~low ~high 0x3AD2) ~at:(restart + low + high) ~within:400 ~want:("TIMEOUT", "no_repeated_start") ();
  let w = wave ~flip:1 ~low ~high 0x3AD2 in
  fault "3. PEC 0x31 instead of 0x30" ~faulty:w ~at:(length w - 50_000) ~within:400 ~want:("TIMEOUT", "wrong_pec") ();
  [%expect {|
    traffic without a fault: nothing logged
    fault: 1. SCL low for 30 ms before the repeated START             caught at 5 of 5 phases: TIMEOUT in before_restart_low
    fault: 2. no repeated START                                       caught at 5 of 5 phases: TIMEOUT in no_repeated_start
    fault: 3. PEC 0x31 instead of 0x30                                caught at 5 of 5 phases: TIMEOUT in wrong_pec
    |}]
;;
