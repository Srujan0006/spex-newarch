(* The data table's rules one by one (ENGINE.md, Data table; version 3), RTL and model in lockstep, against expected bytes worked out here from the
   rules' text. The random runs are in test_lockstep.ml, the devices in test_table_devices.ml.
   A "remote control" spec does one operation per cycle, as pins 0 to 2 say; pin 3 is the bit shifted in and pin 4 the bit shifted out.
   Planted bugs: mutation/mutate.py, "table: ..." and "table rules: ..."; two show only in proofs (a halt that leaves the read waiting, P37; a store that commits
   the frame's bits, P16). *)

open! Base
open! Stdio
open Spex
open Layout
open Spec
module H = Harness
module E = Table_env

let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

(* pins 2:0: 1 shift a bit in and out, 2 tbl_addr, 3 tbl_load_rev, 4 tbl_store *)
let remote =
  let when_ k g = List.fold [ 0; 1; 2 ] ~init:g ~f:(fun g p -> if (k lsr p) land 1 = 1 then pin_hi p g else pin_lo p g) in
  let self k a = edge ~goto:"l" (always |> when_ k) a in
  { name = "remote"
  ; locs =
      [ loc "l"
          [ self 1 (nop |> rx ~pin:3 Rx_op.shift_msb |> tx Tx_op.shift |> send_bit 4)
          ; self 2 (nop |> tbl_addr)
          ; self 3 (nop |> tbl_load_rev)
          ; self 4 (nop |> tbl_store)
          ]
      ]
  }
;;

type op =
  | Byte of int (* 8 cycles: shift this byte in, and the byte loaded last out *)
  | Addr
  | Load
  | Store
  | Wait of int

(** Do the operations back to back; returns the bytes shifted out, one per [Byte]. An operation is done by the engine 2 cycles after the pins show it. *)
let run (t : H.t) ops =
  let codes =
    List.concat_map ops ~f:(function
      | Byte v -> List.init 8 ~f:(fun k -> 1 lor (((v lsr (7 - k)) land 1) lsl 3))
      | Addr -> [ 2 ]
      | Load -> [ 3 ]
      | Store -> [ 4 ]
      | Wait n -> List.init n ~f:(fun _ -> 0))
  in
  let out_bits = ref [] in
  let pads = ref 0xE0 in
  t.device <- (fun ~out ~oe:_ -> !pads lor (out land 0x10));
  let show code =
    pads := 0xE0 lor code;
    H.cycle t;
    out_bits := ((H.get t.o.pins_out lsr 4) land 1) :: !out_bits
  in
  List.iter codes ~f:show;
  for _ = 1 to 4 do show 0 done;
  let bits = Array.of_list (List.rev !out_bits) in
  (* a bit is on the pad after the cycle in which its edge fired: 2 cycles after its code, and one for the register *)
  let _, bytes =
    List.fold ops ~init:(0, []) ~f:(fun (at, acc) o ->
      match o with
      | Byte _ -> at + 8, List.init 8 ~f:(fun k -> bits.(at + k + 2)) :: acc
      | Addr | Load | Store -> at + 1, acc
      | Wait n -> at + n, acc)
  in
  List.rev_map bytes ~f:(List.fold ~init:0 ~f:(fun a b -> (a * 2) + b))
;;

let remote_host = { Host.default with tbl = true; pkt_lanes = 0 }

let fresh ?ro ?(base = 0x800) ?(size = 256) ?(started = true) content =
  let t = H.create () in
  E.load ~check:false t remote remote_host;
  E.fill t ~base content;
  E.set_table ?ro t ~base ~size;
  t.device <- (fun ~out:_ ~oe:_ -> 0xE0);
  if started then (H.start t (); H.cycles t 12);
  t
;;

let late (t : H.t) = H.getb t.o.status.tbl_late
let drops (t : H.t) = H.get t.o.status.tbl_drops
let stop (t : H.t) = H.pulse t t.i.host.stop 1; H.cycles t 6
let content k = (k * 5) + 1 land 0xFF |> fun v -> v land 0xFF

let%expect_test "home at start, load, addr, store, then the next byte" =
  let t = fresh (List.init 256 ~f:content) in
  let got = run t [ Wait 1; Load; Byte 0x42; Addr; Wait 6; Load; Byte 0x10; Load; Byte 0; Addr; Wait 1; Store; Wait 7; Load; Byte 0x00; Addr; Wait 6; Load; Byte 0; Load; Byte 0 ] in
  (* the byte in rx_sr at the store is the one shifted in before the Addr: 00, stored at 0 *)
  printf "%s\nwant %s; late %b drops %d\n" (hex got) (hex [ content 0; content 0x42; content 0x43; content 1; 0x00; content 1 ]) (late t) (drops t);
  [%expect {|
    01 4b 50 06 00 06
    want 01 4b 50 06 00 06; late false drops 0
    |}]
;;

let%expect_test "every size code: where the pointer lands, wraps, and what a store may touch" =
  List.iter (List.range 0 16) ~f:(fun code ->
    let size = 1 lsl max 4 (min 11 code) in
    let base = if size = 2048 then 2048 else 4096 - (2 * size) in
    let t = H.create () in
    E.load ~check:false t remote remote_host;
    (* the last two bytes, the first two, and the neighbours on both sides *)
    let cells = [ base - 1; base; base + 1; base + size - 2; base + size - 1; base + size ] |> List.filter ~f:(fun a -> a < 4096) in
    List.iteri cells ~f:(fun k a -> E.host_write t a (0x31 + k));
    E.set_table t ~base ~size;
    H.set t.i.host.tbl_size code;
    t.device <- (fun ~out:_ ~oe:_ -> 0xE0);
    H.start t ();
    H.cycles t 12;
    (* the address of the last byte but one, plus a multiple of the size where 11 bits allow it, as two bytes *)
    let a = (size - 2 + size) land 0x7FF in
    let got = run t [ Byte (a lsr 8); Addr; Wait 1; Byte (a land 0xFF); Addr; Wait 6; Load; Byte 0; Load; Byte 0; Load; Byte 0; Load; Byte (a lsr 8); Addr; Wait 1; Byte (a land 0xFF)
      ; Addr; Wait 1; Byte 0xA1; Store; Byte 0xA2; Store; Byte 0xA3; Store; Byte 0xA4; Store; Wait 8 ] in
    stop t;
    let reads = List.sub got ~pos:2 ~len:4 in
    let after = List.map cells ~f:(E.host_read t) in
    let want_after = if size = 2048 then [ 0x31; 0xA3; 0xA4; 0xA1; 0xA2 ] else [ 0x31; 0xA3; 0xA4; 0xA1; 0xA2; 0x36 ] in
    let ok = List.equal Int.equal reads [ 0x34; 0x35; 0x32; 0x33 ] && List.equal Int.equal after want_after && (not (late t)) && drops t = 0 in
    printf "code %2d: %4d bytes %s%s\n" code size (if ok then "ok" else "WRONG") (if ok then "" else Printf.sprintf ": read %s, after %s" (hex reads) (hex after)));
  [%expect {|
    code  0:   16 bytes ok
    code  1:   16 bytes ok
    code  2:   16 bytes ok
    code  3:   16 bytes ok
    code  4:   16 bytes ok
    code  5:   32 bytes ok
    code  6:   64 bytes ok
    code  7:  128 bytes ok
    code  8:  256 bytes ok
    code  9:  512 bytes ok
    code 10: 1024 bytes ok
    code 11: 2048 bytes ok
    code 12: 2048 bytes ok
    code 13: 2048 bytes ok
    code 14: 2048 bytes ok
    code 15: 2048 bytes ok
    |}]
;;

let%expect_test "a load too early gives 0xFF and tbl_late, never another byte" =
  let try_ name mk =
    printf "%s:" name;
    List.iter (List.range 1 7) ~f:(fun gap ->
      let t = fresh (List.init 256 ~f:content) in
      let got = run t (mk gap @ [ Byte 0 ]) in
      printf " %d %02x%s" gap (List.last_exn got) (if late t then " late" else ""));
    printf "\n"
  in
  printf "byte 0 %02x, 1 %02x, 0x20 %02x, 0x21 %02x\n" (content 0) (content 1) (content 0x20) (content 0x21);
  let to_ gap = if gap = 1 then [] else [ Wait (gap - 1) ] in
  try_ "after tbl_addr 0x20" (fun g -> [ Byte 0x20; Addr ] @ to_ g @ [ Load ]);
  try_ "after a load of byte 0" (fun g -> [ Wait 4; Load ] @ to_ g @ [ Load ]);
  try_ "after two tbl_addr, the first a cycle before" (fun g -> [ Byte 0x20; Addr; Addr ] @ to_ g @ [ Load ]);
  try_ "after a store of 0x20 at byte 0" (fun g -> [ Byte 0x20; Store ] @ to_ g @ [ Load ]);
  try_ "that store, then tbl_addr 0x20" (fun g -> [ Byte 0x20; Store; Addr ] @ to_ g @ [ Load ]);
  [%expect {|
    byte 0 01, 1 06, 0x20 a1, 0x21 a6
    after tbl_addr 0x20: 1 ff late 2 ff late 3 a1 4 a1 5 a1 6 a1
    after a load of byte 0: 1 ff late 2 ff late 3 06 4 06 5 06 6 06
    after two tbl_addr, the first a cycle before: 1 ff late 2 ff late 3 a1 4 a1 5 a1 6 a1
    after a store of 0x20 at byte 0: 1 ff late 2 ff late 3 ff late 4 06 5 06 6 06
    that store, then tbl_addr 0x20: 1 ff late 2 ff late 3 a1 4 a1 5 a1 6 a1
    |}]
;;

let%expect_test "a store reads back as the new byte, at once and later" =
  let t = fresh ~size:16 (List.init 16 ~f:content) in
  (* store C7 at 7, back to 7: the pointer after the store is 8, so set it again *)
  let got = run t [ Byte 7; Addr; Wait 1; Byte 0xC7; Store; Wait 1; Byte 7; Addr; Wait 2; Load; Byte 7; Addr; Wait 2; Load; Byte 0 ] in
  printf "%s (twice c7 at places 4 and 5); late %b drops %d\n" (hex got) (late t) (drops t);
  (* stores in cycles one after another, no lane: each finds the one before granted in that cycle *)
  let t = fresh ~size:16 (List.init 16 ~f:content) in
  ignore (run t [ Byte 0x5A; Store; Store; Store; Store; Wait 5 ] : int list);
  stop t;
  printf "four stores in a row: %s; late %b drops %d\n" (hex (List.init 5 ~f:(fun k -> E.host_read t (0x800 + k)))) (late t) (drops t);
  [%expect {|
    00 ff ff c7 c7 (twice c7 at places 4 and 5); late false drops 0
    four stores in a row: 5a 5a 5a 5a 15; late false drops 0
    |}]
;;

let%expect_test "read only: nothing written, the pointer moves, no error" =
  let t = fresh ~ro:true ~size:16 (List.init 16 ~f:content) in
  let got = run t [ Byte 0x5A; Store; Wait 6; Load; Byte 0 ] in
  stop t;
  printf "next byte %02x, want %02x; byte 0 %02x, want %02x; late %b drops %d\n" (List.last_exn got) (content 1) (E.host_read t 0x800) (content 0) (late t) (drops t);
  [%expect {| next byte 06, want 06; byte 0 01, want 01; late false drops 0 |}]
;;

let%expect_test "a store below the spec region's end: refused, counted, the pointer moves; the first byte above it is taken" =
  (* SPEC_LOCS 1: the region is bytes 0 to 63. A wrong base (the loader would refuse it): a 128-byte table at 0 *)
  let t = H.create () in
  E.load ~check:false t remote remote_host;
  E.set_table t ~base:0 ~size:128;
  E.fill t ~base:64 (List.init 64 ~f:(fun k -> 0x80 lor k));
  t.device <- (fun ~out:_ ~oe:_ -> 0xE0);
  let before = List.init 64 ~f:(E.host_read t) in
  H.start t ();
  H.cycles t 12;
  ignore (run t [ Byte 62; Addr; Wait 1; Byte 0xEE; Store; Wait 6 ] : int list);
  printf "store at 62: late %b drops %d\n" (late t) (drops t);
  ignore (run t [ Store; Wait 6; Store; Wait 6 ] : int list);
  printf "stores at 63 and 64: drops %d\n" (drops t);
  let got = run t [ Load; Byte 0 ] in
  printf "next byte (65): %02x\n" (List.last_exn got);
  ignore (run t (List.concat (List.init 14 ~f:(fun _ -> [ Byte 0; Addr; Wait 1; Store; Wait 4 ]))) : int list);
  printf "14 more at 0: drops %d (stops at 15)\n" (drops t);
  stop t;
  printf "spec region unchanged: %b; byte 64 %02x\n" (List.equal Int.equal before (List.init 64 ~f:(E.host_read t))) (E.host_read t 64);
  H.start t ();
  H.cycles t 2;
  printf "after start: late %b drops %d\n" (late t) (drops t);
  [%expect {|
    store at 62: late true drops 1
    stores at 63 and 64: drops 2
    next byte (65): 81
    14 more at 0: drops 15 (stops at 15)
    spec region unchanged: true; byte 64 ee
    after start: late false drops 0
    |}]
;;

let%expect_test "stop and a halt: a waiting store is written, a read is cancelled; a halted engine leaves the port to the host" =
  (* the stop strobe k cycles after the store's code is on the pins *)
  List.iter (List.range 0 6) ~f:(fun k ->
    let t = fresh ~size:16 (List.init 16 ~f:content) in
    ignore (run t [ Byte 0x77 ] : int list);
    let pads = ref 4 in
    t.device <- (fun ~out:_ ~oe:_ -> 0xE0 lor !pads);
    H.cycle t;
    pads := 0;
    H.cycles t k;
    H.pulse t t.i.host.stop 1;
    let ok_right_after = t.model.table.want in
    H.cycles t 5;
    printf "stop %d after: byte 0 %02x; read still wanted %b, byte held %b\n" k (E.host_read t 0x800) ok_right_after (Option.is_some t.model.table.coming));
  [%expect {|
    stop 0 after: byte 0 01; read still wanted false, byte held false
    stop 1 after: byte 0 77; read still wanted false, byte held false
    stop 2 after: byte 0 77; read still wanted false, byte held false
    stop 3 after: byte 0 77; read still wanted false, byte held false
    stop 4 after: byte 0 77; read still wanted false, byte held false
    stop 5 after: byte 0 77; read still wanted false, byte held false
    |}]
;;

let%expect_test "start: the pointer is 0 again, and the first load needs its time" =
  let t = fresh (List.init 256 ~f:content) in
  ignore (run t [ Byte 9; Addr; Wait 5 ] : int list);
  stop t;
  (* pins ask for a load all the time: the first is in the first EVAL, 6 cycles after start (example 10: ready in 7) *)
  t.device <- (fun ~out:_ ~oe:_ -> 0xE3);
  H.start t ();
  let c0 = t.cycle in
  while Model.(equal_table_event t.model.table.event Nothing) do H.cycle t done;
  printf "first load %d cycles after start: %s\n" (t.cycle - c0) (if late t then "late" else "in time");
  stop t;
  let t = fresh (List.init 256 ~f:content) in
  ignore (run t [ Byte 9; Addr; Wait 5 ] : int list);
  stop t;
  t.device <- (fun ~out:_ ~oe:_ -> 0xE0);
  H.start t ();
  H.cycles t 6;
  let got = run t [ Load; Byte 0 ] in
  printf "a later one: %02x, want byte 0 = %02x; late %b\n" (List.last_exn got) (content 0) (late t);
  [%expect {|
    first load 6 cycles after start: late
    a later one: 01, want byte 0 = 01; late false
    |}]
;;

(* ---- the compiler's distance (rules 23, 24) ---- *)

let errors ?(lanes = 0) s =
  List.iter (Spec.table_spacing ~lanes s) ~f:(fun e -> printf "  %s\n" e);
  if List.is_empty (Spec.table_spacing ~lanes s) then printf "  accepted\n"
;;

(* wait for a fall of pin 0, set the address, then load at clock 1 >= w, both in location l. The first operation after a start has a window on clock 2 *)
let pin_age_self w =
  { name = "pin_age"
  ; locs =
      [ loc "go" [ edge ~goto:"l" (always |> after ~clk:2 16) nop ]
      ; loc "l"
          [ edge ~goto:"l" (always |> falls 0 |> after ~clk:2 11) (nop |> tbl_addr |> reset 1 |> reset 2)
          ; edge ~goto:"end" (always |> after ~clk:1 w |> pin_lo 0) (nop |> tbl_load_rev)
          ]
      ; loc "end" [ edge ~goto:"end" (always |> pin_hi 7) nop ]
      ]
  }
;;

let%expect_test "rule 24, clock windows: a clock reset on a pin change starts at the change's age" =
  (* with the clock taken to start at 0 a window of 6 would be 7 cycles after tbl_addr: accepted. It is not *)
  List.iter [ 6; 10; 11 ] ~f:(fun w ->
    printf "window %d:\n" w;
    errors (pin_age_self w));
  (* and it really is too early: the pin falls c cycles after start, over the whole way into location l *)
  List.iter [ 6; 11 ] ~f:(fun w ->
    let loads = ref [] in
    List.iter (List.range 14 40) ~f:(fun c ->
      let t = H.create () in
      let s = pin_age_self w in
      E.load ~check:false t s remote_host;
      E.fill t ~base:0x800 (List.init 16 ~f:content);
      E.set_table t ~base:0x800 ~size:16;
      let n = ref 0 in
      t.device <- (fun ~out:_ ~oe:_ -> if !n >= c then 0x7E else 0x7F);
      H.start t ();
      let addr = ref 0 in
      for k = 1 to 70 do
        n := k;
        H.cycle t;
        match t.model.table.event with
        | Addr -> addr := k
        | Load | Load_early -> loads := (k - !addr, late t) :: !loads
        | _ -> ()
      done);
    printf "window %d: distances seen %s\n" w
      (String.concat ~sep:", "
         (List.map (List.dedup_and_sort !loads ~compare:Poly.compare) ~f:(fun (d, l) -> Printf.sprintf "%d%s" d (if l then " (0xFF, late)" else "")))));
  [%expect {|
    window 6:
      pin_age: location l edge 1 can fire 7 cycles after a start at location l: a table operation needs 8 (0 packet lanes)
      pin_age: location l edge 1 can fire 2 cycles after location l edge 0: a table operation needs 7 (0 packet lanes)
    window 10:
      pin_age: location l edge 1 can fire 6 cycles after location l edge 0: a table operation needs 7 (0 packet lanes)
    window 11:
      accepted
    window 6: distances seen 2 (0xFF, late), 3, 4, 5, 6, 7, 23
    window 11: distances seen 7, 8, 9, 10, 11, 12, 23
    |}]
;;

let%expect_test "rule 24: start is a table operation" =
  let s w = { name = "first"; locs = [ loc "a" [ edge ~goto:"b" (always |> after w) (nop |> tbl_load) ]; loc "b" [ edge ~goto:"b" (always |> pin_hi 7) nop ] ] } in
  List.iter [ 0, 0; 6, 0; 7, 0; 12, 1; 13, 1; 29, 2; 30, 2 ] ~f:(fun (w, lanes) -> printf "window %d, %d packet lanes:\n" w lanes; errors ~lanes (s w));
  List.iter [ 0; 7 ] ~f:(fun w ->
    let t = H.create () in
    E.load ~check:false t (s w) remote_host;
    E.fill t ~base:0x800 (List.init 16 ~f:content);
    E.set_table t ~base:0x800 ~size:16;
    H.start t ();
    H.cycles t 20;
    printf "window %d, run: late %b\n" w (late t));
  [%expect {|
    window 0, 0 packet lanes:
      first: location a edge 0 can fire 6 cycles after a start at location a: a table operation needs 8 (0 packet lanes)
    window 6, 0 packet lanes:
      first: location a edge 0 can fire 7 cycles after a start at location a: a table operation needs 8 (0 packet lanes)
    window 7, 0 packet lanes:
      accepted
    window 12, 1 packet lanes:
      first: location a edge 0 can fire 13 cycles after a start at location a: a table operation needs 14 (1 packet lanes)
    window 13, 1 packet lanes:
      accepted
    window 29, 2 packet lanes:
      first: location a edge 0 can fire 30 cycles after a start at location a: a table operation needs 31 (2 packet lanes)
    window 30, 2 packet lanes:
      accepted
    window 0, run: late true
    window 7, run: late false
    |}]
;;

let%expect_test "rule 24: recovery can go to every location (one packet lane: 13 cycles, and the way through b takes 12)" =
  (* a: addr, then b with the recover policy; the load in c is only reached by recovery *)
  let s w =
    { name = "rec"
    ; locs =
        [ loc "a" [ edge ~goto:"b" (always |> after 24) (nop |> tbl_addr |> reset 1 |> reset 0) ]
        ; loc "b" ~inv:(0, 60) ~policy:Policy.recover [ edge ~goto:"b" (always |> pin_hi 7) nop ]
        ; loc "c" [ edge ~goto:"a" (always |> after ~clk:1 w) (nop |> tbl_load |> reset 0) ]
        ]
    }
  in
  let halt = { (s 0) with locs = List.map (s 0).locs ~f:(fun l -> { l with policy = Policy.halt }) } in
  let only_rec l = List.iter (Spec.table_spacing ~lanes:1 l) ~f:(fun e -> if String.is_substring e ~substring:"after location a" then printf "  %s\n" e) in
  printf "policy recover, no window:\n";
  only_rec (s 0);
  printf "policy halt, no window (c is not reached from a):\n";
  only_rec halt;
  printf "policy recover, window 13:\n";
  errors ~lanes:1 (s 13);
  [%expect {|
    policy recover, no window:
      rec: location c edge 0 can fire 12 cycles after location a edge 0: a table operation needs 13 (1 packet lanes)
    policy halt, no window (c is not reached from a):
    policy recover, window 13:
      accepted
    |}]
;;

let%expect_test "rule 24: levels in header byte 14, and the first legal distance is legal in the RTL" =
  let loop w = { name = "loop"; locs = [ loc "a" [ edge ~goto:"a" (always |> after w) (nop |> tbl_load |> reset 0) ] ] } in
  let stores w = { name = "stores"; locs = [ loc "a" [ edge ~goto:"a" (always |> after w) (nop |> tbl_store |> reset 0) ] ] } in
  let row n f = printf "%s: %s\n" n (String.concat ~sep:" " (List.map [ 5; 6; 7; 8; 12; 13; 14; 23; 24; 25; 29; 30; 31 ] ~f:(fun w -> Printf.sprintf "%d:%d" w (Spec.table_level (f w))))) in
  (* the loop's window must also cover the start *)
  row "loads" loop;
  row "stores" stores;
  (* two lanes: the start's distance, 31, is the longest, so the level never shows the 25 between two operations. The error list does *)
  List.iter [ "loads", loop; "stores", stores ] ~f:(fun (n, f) ->
    List.iter [ 23; 24 ] ~f:(fun w ->
      let pairs = List.filter (Spec.table_spacing ~lanes:2 (f w)) ~f:(fun e -> not (String.is_substring e ~substring:"a start")) in
      printf "%s, window %d, two lanes, between operations: %s\n" n w (match pairs with [] -> "far enough" | l -> String.concat ~sep:"; " l)));
  printf "no table operation: %d\n" (Spec.table_level (Protocols.uart_tx ~pin:0 ~n:16 ()));
  List.iter [ "loads", loop 7; "stores", stores 7 ] ~f:(fun (n, s) ->
    let t = H.create () in
    E.load t s remote_host;
    E.set_table t ~base:0x800 ~size:16;
    H.start t ();
    H.cycles t 500;
    printf "%s every 8 cycles for 500: late %b, drops %d\n" n (late t) (drops t));
  [%expect {|
    loads: 5:-1 6:-1 7:1 8:1 12:1 13:2 14:2 23:2 24:2 25:2 29:2 30:3 31:3
    stores: 5:-1 6:-1 7:1 8:1 12:1 13:2 14:2 23:2 24:2 25:2 29:2 30:3 31:3
    loads, window 23, two lanes, between operations: loop: location a edge 0 can fire 24 cycles after location a edge 0: a table operation needs 25 (2 packet lanes)
    loads, window 24, two lanes, between operations: far enough
    stores, window 23, two lanes, between operations: stores: location a edge 0 can fire 24 cycles after location a edge 0: a table operation needs 25 (2 packet lanes)
    stores, window 24, two lanes, between operations: far enough
    no table operation: 0
    loads every 8 cycles for 500: late false, drops 0
    stores every 8 cycles for 500: late false, drops 0
    |}]
;;

let%expect_test "what the compiler refuses" =
  let one ?(host = remote_host) what a =
    let s = { name = what; locs = [ loc "a" [ edge ~goto:"a" (always |> after 30) (a |> reset 0) ] ] } in
    match Spec.compile ~warn:ignore ~host s with
    | (_ : _ array) -> printf "%s: accepted\n" what
    | exception e -> printf "%s: %s\n" what (String.concat ~sep:" " (String.split_lines (Exn.to_string e) |> List.map ~f:String.strip))
  in
  let try_ what f = match f () with (_ : action) -> printf "%s: built\n" what | exception e -> printf "%s: %s\n" what (Exn.to_string e) in
  one "a load" (nop |> tbl_load);
  one "a load with crc_init" (nop |> crc_init |> tbl_load);
  one "table off" ~host:Host.default (nop |> tbl_load);
  one "TX shift with home" (nop |> tbl_home |> tx Tx_op.shift);
  one "send_bit with addr" (nop |> tbl_addr |> send_bit 2);
  one "code 3 alone" { (nop |> tbl_load) with tx_op = Tx_op.none };
  one "a store with the commit bit" (let a = nop |> tbl_store in { a with rx_pin = a.rx_pin lor 2 });
  one "tx_width, table on" (nop |> tx_width 2 |> tx Tx_op.shift);
  one "tx_width, table off" ~host:Host.default (nop |> tx_width 2 |> tx Tx_op.shift);
  try_ "two operations" (fun () -> nop |> tbl_home |> tbl_addr);
  try_ "a store after an RX shift" (fun () -> nop |> rx ~pin:1 Rx_op.shift_msb |> tbl_store);
  (match loc "x" ~entry:(nop |> tbl_load) [] |> fun l -> Spec.compile ~warn:ignore ~host:remote_host { name = "entry"; locs = [ l ] } with
   | (_ : _ array) -> printf "entry: accepted\n"
   | exception e -> printf "entry: %s\n" (Exn.to_string e));
  [%expect {|
    a load: accepted
    a load with crc_init: accepted
    table off: ("spec check" (errs ("table off: location a edge 0: a table operation with the table off")))
    TX shift with home: ("spec check" (errs ("TX shift with home: location a edge 0: a TX shift on an edge with a table operation (it would shift by the operation's code)")))
    send_bit with addr: ("spec check" (errs ("send_bit with addr: location a edge 0: a table operation shares its edge with an RX op, a send_bit, a tx_width, a partial or a commit")))
    code 3 alone: ("spec check" (errs ("code 3 alone: location a edge 0: a table load without a TX load")))
    a store with the commit bit: ("spec check" (errs ("a store with the commit bit: location a edge 0: a table operation shares its edge with an RX op, a send_bit, a tx_width, a partial or a commit" "a store with the commit bit: a commit push with rx_commit off: it is a plain push, and a violation drops nothing")))
    tx_width, table on: ("spec check" (errs ("tx_width, table on: location a edge 0: with the table on this tx_width without a send_bit (or push with rx_pin bit 2) is a table operation")))
    tx_width, table off: accepted
    two operations: "a table operation needs an edge with no RX op, send_bit or tx_width"
    a store after an RX shift: "tbl_store needs an edge with no RX op, tx_width, crc_init or table operation"
    entry: ("entry actions cannot send a bit, touch rx, use the table or command a lane"
      (l.name x))
    |}]
;;
