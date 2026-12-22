(* The byte compares (V3; ENGINE.md, Byte compares), in lockstep with the model (harness). The expected
   values are worked out here from the rules, bit by bit, or written by hand; not from the model.
   Planted bugs: mutation/mutate.py, "V3: ...". *)
open! Base
open! Stdio
open Spex
open Layout
open Spec
module H = Harness

(* rx_pin 0 shifts pins 0-7 at once, rx_pin 1 pins 0-3 *)
let host = { Host.default with match8 = true; rx_map = [ 0, 8, 0; 1, 4, 0 ] }
let shift8 a = a |> rx ~pin:0 Rx_op.shift_lsb
let start t spec h =
  H.load t spec;
  H.apply_host t h;
  H.set t.H.i.host.rx_wm 31

(** The level a location drives on pin [p] if flag [f] is true. *)
let show_flag name f p goto =
  loc name [ edge ~goto (always |> flag f) (nop |> set p true); edge ~goto always (nop |> set p false) ]

let%expect_test "every byte against A and B under every one-bit mask, 0x00 and 0xFF" =
  let spec =
    { name = "compare"
    ; locs =
        [ loc "in" [ edge ~goto:"a" always (nop |> shift8) ]
        ; show_flag "a" Flag.match_a 0 "b"
        ; show_flag "b" Flag.match_b 1 "out"
        ; loc "out" [ edge ~goto:"in" always nop ]
        ]
    }
  in
  let run ~match_a ~match_b ~mask =
    let t = H.create () in
    start t spec { host with match_a; match_b; match_mask = mask };
    let byte = ref 0 in
    t.device <- (fun ~out:_ ~oe:_ -> !byte);
    H.start t ();
    let same x v = List.for_all (List.range 0 8) ~f:(fun k -> (mask lsr k) land 1 = 0 || (x lsr k) land 1 = (v lsr k) land 1) in
    let bad = ref 0 and trues = ref 0 and seen = ref 0 in
    let last = ref (-1) in
    while !seen < 256 do
      H.cycle t;
      let l = H.get t.o.status.cur_loc in
      if l = 3 && !last <> 3
      then (
        let got = H.get t.o.pins_out land 3 in
        let want = Bool.to_int (same !byte match_a) lor (Bool.to_int (same !byte match_b) lsl 1) in
        if got <> want then Int.incr bad;
        trues := !trues + (want land 1);
        Int.incr seen;
        byte := (!byte + 1) land 0xFF);
      last := l
    done;
    !trues, !bad
  in
  List.iter ((0xFF :: 0 :: List.init 8 ~f:(fun k -> 1 lsl k)) @ [ 0x0F; 0xDF ]) ~f:(fun mask ->
    let a, bad = run ~match_a:0xA1 ~match_b:0x0A ~mask in
    printf "mask %02x: A true for %d of 256 bytes, wrong %d\n" mask a bad);
  [%expect {|
    mask ff: A true for 1 of 256 bytes, wrong 0
    mask 00: A true for 256 of 256 bytes, wrong 0
    mask 01: A true for 128 of 256 bytes, wrong 0
    mask 02: A true for 128 of 256 bytes, wrong 0
    mask 04: A true for 128 of 256 bytes, wrong 0
    mask 08: A true for 128 of 256 bytes, wrong 0
    mask 10: A true for 128 of 256 bytes, wrong 0
    mask 20: A true for 128 of 256 bytes, wrong 0
    mask 40: A true for 128 of 256 bytes, wrong 0
    mask 80: A true for 128 of 256 bytes, wrong 0
    mask 0f: A true for 16 of 256 bytes, wrong 0
    mask df: A true for 2 of 256 bytes, wrong 0
    |}]
;;

type op =
  | Byte of int (* shift in 8 bits *)
  | Nibble of int (* shift in 4 bits *)
  | Push
  | Partial
  | Fill of int (* push this byte until the RX FIFO is full *)
  | Inv of int (* is flag 13 true? the answer worked out by hand *)
  | Push_if_inv (* a push guarded by flag 13; else the run stops there *)

(** Each operation is one location (two for [Fill]); returns the answers, the bytes in the FIFO and the final location. *)
let run_ops ?(restart = false) ops =
  let n = List.length ops in
  let nm k = if k = n then "end" else Printf.sprintf "o%d" k in
  let data = Hashtbl.create (module String) in
  let locs =
    List.concat_mapi ops ~f:(fun k op ->
      let go = nm (k + 1) in
      let one g a = [ loc (nm k) [ edge ~goto:go g a ] ] in
      match op with
      | Byte b -> Hashtbl.set data ~key:(nm k) ~data:b; one always (nop |> shift8)
      | Nibble b -> Hashtbl.set data ~key:(nm k) ~data:b; one always (nop |> rx ~pin:1 Rx_op.shift_lsb)
      | Push -> one always (nop |> rx Rx_op.push)
      | Partial -> one always (rx_push_partial nop)
      | Push_if_inv -> one (always |> flag Flag.match_inv) (nop |> rx Rx_op.push)
      | Fill b ->
        Hashtbl.set data ~key:(nm k) ~data:b;
        [ loc (nm k) [ edge ~goto:(nm k ^ "f") always (nop |> shift8) ]
        ; loc (nm k ^ "f") [ edge ~goto:go (always |> flag Flag.rx_full) nop; edge ~goto:(nm k ^ "f") always (nop |> rx Rx_op.push) ]
        ]
      | Inv _ -> [ show_flag (nm k) Flag.match_inv 0 go ])
    @ [ loc "end" [] ]
  in
  let spec = { name = "ops"; locs } in
  let names = Array.of_list (List.map locs ~f:(fun (l : loc) -> l.name)) in
  let t = H.create () in
  start t spec host;
  t.device <- (fun ~out:_ ~oe:_ -> Option.value (Hashtbl.find data names.(H.get t.o.status.cur_loc)) ~default:0x5A);
  let once () =
    H.start t ();
    let ans = ref [] and last = ref "" in
    for _ = 1 to 1200 do
      (* the answer is on pin 0 once the location is left *)
      H.cycle t;
      let l = names.(H.get t.o.status.cur_loc) in
      if not (String.equal l !last)
      then (
        (match List.findi ops ~f:(fun k op -> String.equal (nm k) !last && match op with Inv _ -> true | _ -> false) with
         | Some (_, Inv w) -> ans := (H.get t.o.pins_out land 1, w) :: !ans
         | _ -> ());
        last := l)
    done;
    List.rev !ans, !last
  in
  let first = once () in
  let ans, last = if restart then (H.pulse t t.i.host.stop 1; H.cycles t 3; once ()) else first in
  let fifo = H.drain_rx t in
  printf "C %s; %s; ends in %s; FIFO %d bytes, last %02x\n"
    (String.concat ~sep:" " (List.map ans ~f:(fun (g, _) -> Int.to_string g)))
    (if List.for_all ans ~f:(fun (g, w) -> g = w) then "as worked out" else "WRONG")
    last (List.length fifo) (Option.value (List.last fifo) ~default:0)
;;

let%expect_test "prev_rx: what sets it and what leaves it" =
  let t s = printf "%s: " s in
  t "full push";
  run_ops [ Byte 0x04; Push; Inv 0; Byte 0xFB; Inv 1; Push; Inv 0; Byte 0x04; Inv 1; Byte 0xFB; Inv 0 ];
  t "one bit off";
  run_ops (Byte 0x04 :: Push :: List.concat_map (List.range 0 8) ~f:(fun k -> [ Byte (0xFB lxor (1 lsl k)); Inv 0 ]));
  (* four bits 0x6, pushed as 0x06: not the register, which holds them on top *)
  t "partial push";
  run_ops [ Byte 0x00; Push; Nibble 0x6; Partial; Byte 0xF9; Inv 1; Byte 0x9F; Inv 0 ];
  t "partial push with no bits";
  run_ops [ Byte 0x04; Push; Partial; Byte 0xFB; Inv 1; Byte 0xFF; Inv 0 ];
  (* after a partial push the register (0x60) and the pushed byte (0x06) differ: only there would an empty push show *)
  t "empty after a partial push";
  run_ops [ Byte 0x00; Push; Nibble 0x6; Partial; Partial; Byte 0xF9; Inv 1; Byte 0x9F; Inv 0 ];
  t "lost to a full FIFO";
  run_ops [ Fill 0x11; Byte 0x04; Push; Byte 0xFB; Inv 1; Byte 0xEE; Inv 0 ];
  t "before the first push";
  run_ops [ Byte 0xFF; Inv 1; Byte 0x00; Inv 0 ];
  t "restarted";
  run_ops ~restart:true [ Byte 0xFF; Inv 1; Byte 0xFB; Inv 0; Byte 0x04; Push ];
  t "a push guarded by C sees the byte before";
  run_ops [ Byte 0x04; Push; Byte 0xFB; Push_if_inv; Byte 0x04; Push_if_inv ];
  t "and stops at a wrong one";
  run_ops [ Byte 0x04; Push; Byte 0xFA; Push_if_inv ];
  [%expect {|
    full push: C 0 1 0 1 0; as worked out; ends in end; FIFO 2 bytes, last fb
    one bit off: C 0 0 0 0 0 0 0 0; as worked out; ends in end; FIFO 1 bytes, last 04
    partial push: C 1 0; as worked out; ends in end; FIFO 2 bytes, last 06
    partial push with no bits: C 1 0; as worked out; ends in end; FIFO 1 bytes, last 04
    empty after a partial push: C 1 0; as worked out; ends in end; FIFO 2 bytes, last 06
    lost to a full FIFO: C 1 0; as worked out; ends in end; FIFO 32 bytes, last 11
    before the first push: C 1 0; as worked out; ends in end; FIFO 0 bytes, last 00
    restarted: C 1 0; as worked out; ends in end; FIFO 2 bytes, last 04
    a push guarded by C sees the byte before: C ; as worked out; ends in end; FIFO 3 bytes, last 04
    and stops at a wrong one: C ; as worked out; ends in o3; FIFO 1 bytes, last 04
    |}]
;;

let%expect_test "an edge that shifts does not see its own bit" =
  (* 0x00 is in the register; the pins hold 0xA1 = A. "in" shifts it in; its guard asks for A *)
  let spec =
    { name = "own_bit"
    ; locs =
        [ loc "in" [ edge ~goto:"early" (always |> flag Flag.match_a) (nop |> shift8); edge ~goto:"in2" always (nop |> shift8) ]
        ; loc "in2" [ edge ~goto:"ok" (always |> flag Flag.match_a) nop; edge ~goto:"late" always nop ]
        ; loc "early" []; loc "ok" []; loc "late" []
        ]
    }
  in
  let t = H.create () in
  start t spec { host with match_a = 0xA1 };
  t.device <- (fun ~out:_ ~oe:_ -> 0xA1);
  H.start t ();
  H.cycles t 60;
  printf "ends in %s\n" (List.nth_exn spec.locs (H.get t.o.status.cur_loc)).name;
  [%expect {| ends in ok |}]
;;

let%expect_test "match8 off: A is the 7-bit address, bit 7 of the value and the other registers unused" =
  let spec = { name = "old"; locs = [ loc "in" [ edge ~goto:"a" always (nop |> shift8) ]; show_flag "a" Flag.addr_match 0 "end"; loc "end" [] ] } in
  let run byte a =
    let t = H.create () in
    start t spec { host with match8 = false; match_b = 0xA1; match_mask = 0x00 };
    H.set t.i.host.match_addr a;
    t.device <- (fun ~out:_ ~oe:_ -> byte);
    H.start t ();
    H.cycles t 60;
    printf "%02x against %02x: %d\n" byte a (H.get t.o.pins_out land 1)
  in
  run 0xA0 0x50;
  run 0xA1 0x50;
  run 0xA1 0xD0;
  run 0xA1 0xA1;
  run 0xA3 0x50;
  [%expect {|
    a0 against 50: 1
    a1 against 50: 1
    a1 against d0: 1
    a1 against a1: 0
    a3 against 50: 0
    |}]
;;

(* CSR 0x3C holds two things with separate clears. The good engine never sets a tripwire, so the flops are set here;
   the model has none, so these cycles run on the RTL alone. *)
let%expect_test "0x3C: a start clears the trace flags and no tripwire, err_clear the tripwires and no trace flag" =
  let t = H.create ~internal:true () in
  H.load t { name = "idle"; locs = [ loc "a" [] ] };
  H.cycles t 4;
  let force name v =
    match Hardcaml.Cyclesim.lookup_reg_by_name t.sim name with
    | Some r -> Hardcaml.Cyclesim.Reg.of_int r v
    | None -> failwith ("no register " ^ name)
  in
  let step r =
    force "trip_r" 0b1010;
    force "tr_full" 1;
    r := Hardcaml.Bits.vdd;
    Hardcaml.Cyclesim.cycle t.sim;
    r := Hardcaml.Bits.gnd;
    Hardcaml.Cyclesim.cycle t.sim;
    printf "tripwires %d%d%d%d, trace full %d\n" ((H.get t.o.status.trip lsr 3) land 1) ((H.get t.o.status.trip lsr 2) land 1)
      ((H.get t.o.status.trip lsr 1) land 1) (H.get t.o.status.trip land 1) (H.get t.o.status.trace_full)
  in
  step (ref Hardcaml.Bits.gnd);
  H.set t.i.host.trace_en 1;
  step t.i.host.start;
  step t.i.host.err_clear;
  [%expect {|
    tripwires 1010, trace full 1
    tripwires 1010, trace full 0
    tripwires 0000, trace full 1
    |}]
;;

(* Through the SPI port alone: the registers, then the three flags at work in one program. *)
let%expect_test "the match registers over SPI" =
  let module S = Spi_host in
  let t = S.create () in
  let csr a = List.hd_exn (S.read t ~space:S.Space.csr ~addr:a 1) in
  let wr a v = S.write t ~space:S.Space.csr ~addr:a [ v ] in
  let show s = printf "%s: match_addr %02x, match_b %02x, mask %02x, CONFIG2 %02x, trace mask %02x, pin_src_hi %02x\n" s (csr 5) (csr 0x3D) (csr 0x3F) (csr 0x2D) (csr 0x2E) (csr 0x3E) in
  show "reset";
  S.load t
    { name = "flags"
    ; locs =
        [ loc "in" [ edge ~goto:"a" always (nop |> shift8) ]
        ; show_flag "a" Flag.match_a 0 "b"
        ; show_flag "b" Flag.match_b 1 "c"
        ; show_flag "c" Flag.match_inv 2 "end"
        ; loc "end" []
        ]
    };
  wr 0x30 0x18;
  let run byte =
    t.device <- (fun ~out:_ ~oe:_ -> byte);
    S.start t ();
    S.ticks t 80;
    let p = S.get t.o.pins_out land 7 in
    S.stop t;
    printf "  %02x: A %d B %d C %d\n" byte (p land 1) ((p lsr 1) land 1) (p lsr 2)
  in
  wr 5 0xA1;
  wr 0x3D 0x2C;
  wr 0x3F 0xF7;
  wr 0x2D 0x80;
  show "set";
  (* mask 0xF7: bit 3 is not compared; nothing has been pushed, so C wants 0xFF *)
  List.iter [ 0xA1; 0xA9; 0x21; 0x2C; 0x24; 0xAC; 0xFF; 0xF7; 0x7F ] ~f:run;
  [%expect {|
    reset: match_addr 00, match_b 00, mask ff, CONFIG2 00, trace mask ff, pin_src_hi 00
    set: match_addr a1, match_b 2c, mask f7, CONFIG2 80, trace mask ff, pin_src_hi 00
      a1: A 1 B 0 C 0
      a9: A 1 B 0 C 0
      21: A 0 B 0 C 0
      2c: A 0 B 1 C 0
      24: A 0 B 1 C 0
      ac: A 0 B 0 C 0
      ff: A 0 B 0 C 1
      f7: A 0 B 0 C 1
      7f: A 0 B 0 C 0
    |}]
;;
