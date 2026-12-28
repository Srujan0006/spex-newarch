(* Version 3: every CSR access checks all 16 address bits (ENGINE.md, Data table, rule 5). The host port alone (Host_spi), its status inputs driven
   with a pattern, SCK at clk / 8. Every address from 0x0000 to 0xFFFF is read and written; formal S7 proves the write side.
   Planted bugs: mutation/mutate.py, "table CSR: ...". *)

open! Base
open! Stdio
open Spex
module B = Hardcaml.Bits
module Sim = Hardcaml.Cyclesim.With_interface (Host_spi.I) (Host_spi.O)

let names = Host_spi.O.to_list Host_spi.O.port_names

let create_full ?(running = false) ?(status = fun (_ : B.t ref Engine.Status.t) -> ()) () =
  let sim = Sim.create (Host_spi.create (Hardcaml.Scope.create ~flatten_design:true ())) in
  Hardcaml.Cyclesim.reset sim;
  let i = Hardcaml.Cyclesim.inputs sim and o = Host_spi.O.to_list (Hardcaml.Cyclesim.outputs sim) |> Array.of_list in
  let names = Array.of_list names in
  (* every status input 1: a register that answers outside its address shows *)
  Engine.Status.iter i.st ~f:(fun r -> r := B.ones (B.width !r));
  i.st.running := B.of_bool running;
  i.st.busy := B.of_bool running;
  i.st.lane_active := B.of_int ~width:2 0;
  status i.st;
  i.cs_n := B.vdd;
  let changed = Hashtbl.create (module String) in
  let last = Array.map o ~f:(fun r -> !r) in
  let miso_at = Option.value_exn (Array.findi names ~f:(fun _ n -> String.equal n "miso")) |> fst in
  let cycle () =
    Hardcaml.Cyclesim.cycle sim;
    Array.iteri o ~f:(fun k r ->
      if k <> miso_at && not (B.equal !r last.(k)) then (Hashtbl.set changed ~key:names.(k) ~data:(); last.(k) <- !r))
  in
  let cyc n = for _ = 1 to n do cycle () done in
  cyc 6;
  let byte v =
    let r = ref 0 in
    for k = 7 downto 0 do
      i.mosi := B.of_int ~width:1 ((v lsr k) land 1);
      cyc 4;
      i.sck := B.vdd;
      r := (2 * !r) + B.to_int !(o.(miso_at));
      cyc 4;
      i.sck := B.gnd
    done;
    !r
  in
  let frame f = i.cs_n := B.gnd; cyc 6; f byte; cyc 6; i.cs_n := B.vdd; cyc 6 in
  let take () =
    let l = Hashtbl.keys changed |> List.sort ~compare:String.compare in
    Hashtbl.clear changed;
    l
  in
  let out n = B.to_int !(o.(fst (Option.value_exn (Array.findi names ~f:(fun _ m -> String.equal m n))))) in
  frame, take, out
;;

let create ?running () =
  let frame, take, _ = create_full ?running () in
  frame, take
;;

let open_ byte rw a = List.iter [ rw; a lsr 8; a land 0xFF ] ~f:(fun v -> ignore (byte v : int))

(* one eighth of the addresses each, so that the eight tests can run at once *)
let part k =
  let frame, take = create () in
  let from = max (k * 0x2000) 0x58 and upto = ((k + 1) * 0x2000) - 1 in
  let nonzero = ref 0 in
  frame (fun byte -> open_ byte 0x80 from; for _ = from to upto do if byte 0 <> 0 then Int.incr nonzero done);
  ignore (take () : string list);
  frame (fun byte -> open_ byte 0 from; for _ = from to upto do ignore (byte 0xFF : int) done);
  (* the coverage address follows the frame address; its strobe does not move *)
  printf "0x%04X to 0x%04X: %d addresses read not 0; outputs moved by writes of FF: %s\n" from upto !nonzero (String.concat ~sep:" " (take ()))
;;

let%expect_test "0" = part 0; [%expect {| 0x0058 to 0x1FFF: 0 addresses read not 0; outputs moved by writes of FF: host_cov_addr |}]
let%expect_test "1" = part 1; [%expect {| 0x2000 to 0x3FFF: 0 addresses read not 0; outputs moved by writes of FF: host_cov_addr |}]
let%expect_test "2" = part 2; [%expect {| 0x4000 to 0x5FFF: 0 addresses read not 0; outputs moved by writes of FF: host_cov_addr |}]
let%expect_test "3" = part 3; [%expect {| 0x6000 to 0x7FFF: 0 addresses read not 0; outputs moved by writes of FF: host_cov_addr |}]
let%expect_test "4" = part 4; [%expect {| 0x8000 to 0x9FFF: 0 addresses read not 0; outputs moved by writes of FF: host_cov_addr |}]
let%expect_test "5" = part 5; [%expect {| 0xA000 to 0xBFFF: 0 addresses read not 0; outputs moved by writes of FF: host_cov_addr |}]
let%expect_test "6" = part 6; [%expect {| 0xC000 to 0xDFFF: 0 addresses read not 0; outputs moved by writes of FF: host_cov_addr |}]
let%expect_test "7" = part 7; [%expect {| 0xE000 to 0xFFFF: 0 addresses read not 0; outputs moved by writes of FF: host_cov_addr |}]

let%expect_test "0x00 to 0x57: what each address reads with every status input 1, and what a write moves" =
  for a = 0 to 0x57 do
    let frame, take = create () in
    let v = ref 0 and w = ref 0 in
    frame (fun byte -> open_ byte 0x80 a; v := byte 0);
    ignore (take () : string list);
    (* 5A and not FF: some registers hold FF after reset *)
    frame (fun byte -> open_ byte 0 a; ignore (byte 0x5A : int));
    let moved = take () in
    frame (fun byte -> open_ byte 0x80 a; w := byte 0);
    printf "%02X: %02X, then %02X; %s\n" a !v !w (String.concat ~sep:" " (List.filter moved ~f:(fun n -> not (List.mem [ "host_rec_wdata"; "host_tx_data"; "host_pkt_wdata" ] n ~equal:String.equal))))
  done;
  [%expect {|
    00: 73, then 73; host_err_clear host_stop host_verify
    01: 00, then 5A; dbg_sel host_role host_rx_commit host_rx_to_tx
    02: 00, then 5A; host_start_loc host_stress_mode
    03: 00, then 1A; host_cov_addr host_recover_loc
    04: 00, then 5A; host_open_drain
    05: 00, then 5A; host_match_addr
    06: FF, then FF;
    07: 3F, then 3F; host_cov_addr
    08: FF, then FF;
    09: 00, then 00;
    0A: 00, then 00;
    0B: 00, then 00; host_cov_addr
    0C: FF, then FF;
    0D: FF, then FF;
    0E: 07, then 5A; host_cnt_a
    0F: 08, then 5A; host_cnt_b host_cov_addr
    10: 00, then 5A; host_pin_src
    11: 00, then 5A; host_pin_src
    12: 00, then 5A; host_pin_src
    13: F0, then F0; host_cov_addr
    14: 05, then 05;
    15: 24, then 24;
    16: 20, then 20;
    17: 40, then 40; host_cov_addr
    18: 00, then 5A; host_crc_expect host_crc_expect_we
    19: 00, then 5A; host_crc_expect host_crc_expect_we
    1A: 00, then 5A; host_crc_expect host_crc_expect_we
    1B: 00, then 5A; host_cov_addr host_crc_expect host_crc_expect_we
    1C: 00, then 1A; host_rx_wm
    1D: 00, then 1A; host_tx_wm
    1E: FF, then FF; host_main_locs host_spec_locs host_spec_locs_we
    1F: 00, then 02; host_cov_addr host_crc_cfg
    20: FF, then FF;
    21: FF, then FF;
    22: FF, then FF;
    23: FF, then FF; host_cov_addr
    24: FF, then FF;
    25: FF, then FF;
    26: 0F, then 0F;
    27: FF, then FF; host_cov_addr
    28: 0F, then 0F;
    29: FF, then FF;
    2A: FF, then FF;
    2B: FF, then FF; host_cov_addr
    2C: 00, then 1A; host_rx_group
    2D: 00, then 58; host_par_run host_pre_entry host_trace_wrap
    2E: FF, then 5A; host_trace_mask
    2F: FF, then FF; host_cov_addr
    30: 00, then 1A; host_rx_map
    31: 01, then 1A; host_rx_map
    32: 02, then 1A; host_rx_map
    33: 03, then 1A; host_cov_addr host_rx_map
    34: 04, then 1A; host_rx_map
    35: 05, then 1A; host_rx_map
    36: 06, then 1A; host_rx_map
    37: 07, then 1A; host_cov_addr host_rx_map
    38: FF, then FF;
    39: FF, then FF;
    3A: FF, then FF;
    3B: FF, then FF; host_cov_addr
    3C: CF, then CF;
    3D: 00, then 5A; host_match_b
    3E: 00, then 5A; host_pin_src_hi
    3F: FF, then 5A; host_cov_addr host_match_mask
    40: 7F, then 7F; host_main_locs host_main_locs_we host_spec_locs
    41: 7F, then 7F; host_base_b_we host_main_locs host_spec_locs
    42: 7F, then 7F; host_main_b_we host_main_locs host_spec_locs
    43: 00, then 5A; host_alt_a host_cov_addr host_two_we
    44: 00, then 5A; host_alt_b host_two_we
    45: 00, then 5A; host_out_sel host_two_we
    46: 00, then 5A; host_out_sel host_two_we
    47: 00, then 02; host_cov_addr host_two_we host_wire_own
    48: 00, then 5A; host_tbl_base host_tbl_we
    49: 00, then 4A; host_tbl_ro host_tbl_size host_tbl_we
    4A: 8F, then 8F;
    4B: 00, then 00; host_cov_addr
    4C: 00, then 00;
    4D: 00, then 00;
    4E: 00, then 00;
    4F: 00, then 00; host_cov_addr
    50: 00, then 4A; host_halt_both host_role_b host_stress_mode_b host_two_we
    51: 00, then 5A; host_own host_two_we
    52: 00, then 1A; host_owners host_two_we
    53: 00, then 1A; host_cov_addr host_start_loc_b
    54: 00, then 1A; host_recover_loc_b
    55: F0, then F0;
    56: 3F, then 3F;
    57: C7, then C7; host_cov_addr
    |}]
;;

let%expect_test "the registers of the table and of F3 while the engine runs: the write is reported and changes nothing" =
  let frame, take = create ~running:true () in
  let rd a = let v = ref 0 in frame (fun byte -> open_ byte 0x80 a; v := byte 0); !v in
  List.iter [ 0x48; 0x49; 0x43; 0x44; 0x45; 0x46; 0x47 ] ~f:(fun a ->
    ignore (take () : string list);
    frame (fun byte -> open_ byte 0 a; ignore (byte 0x5A : int));
    let moved = take () in
    printf "%02X: reads %02X; moved %s\n" a (rd a) (String.concat ~sep:" " (List.filter moved ~f:(fun n -> List.exists [ "host_tbl"; "host_alt"; "host_out"; "host_wire"; "host_two" ] ~f:(fun prefix -> String.is_prefix n ~prefix)))));
  [%expect {|
    48: reads 00; moved host_tbl_we
    49: reads 00; moved host_tbl_we
    43: reads 00; moved host_two_we
    44: reads 00; moved host_two_we
    45: reads 00; moved host_two_we
    46: reads 00; moved host_two_we
    47: reads 00; moved host_two_we
    |}]
;;

(* The tests above drive every status input with ones, so they cannot see two fields swapped. Here every field has its own value (F1.3). *)
let%expect_test "F1.3: the counts and the stress modes, each with its own value" =
  let frame, _, out =
    create_full () ~status:(fun st ->
      st.main_locs := B.of_int ~width:7 0x11;
      st.base_b := B.of_int ~width:7 0x22;
      st.main_b := B.of_int ~width:7 0x43)
  in
  let rd a = let v = ref 0 in frame (fun byte -> open_ byte 0x80 a; v := byte 0); !v in
  let wr a v = frame (fun byte -> open_ byte 0 a; ignore (byte v : int)) in
  printf "0x40 reads %02X (main_a 11), 0x41 %02X (base_b 22), 0x42 %02X (main_b 43)\n" (rd 0x40) (rd 0x41) (rd 0x42);
  (* 128 and more is out of range: the engine must be given 0, which acts as 64, and not the low bits *)
  List.iter [ 0x05; 0x7F; 0x80; 0x85; 0xFF ] ~f:(fun v -> wr 0x40 v; printf "0x40 written %02X: the engine is given %02X\n" v (out "host_main_locs"));
  (* A's mode is bits 7:6 of 0x02, B's bits 3:2 of 0x50; the role of B, bits 1:0, holds another value *)
  List.iter [ 1, 2, 0; 2, 1, 3; 3, 0, 1; 0, 3, 2 ] ~f:(fun (ma, mb, role) ->
    wr 0x02 ((ma lsl 6) lor 0x15);
    wr 0x50 (0x80 lor (mb lsl 2) lor role);
    printf "stress modes %d and %d, role of B %d: the engine is given %d, %d and %d; 0x02 reads %02X, 0x50 reads %02X\n" ma mb role (out "host_stress_mode")
      (out "host_stress_mode_b") (out "host_role_b") (rd 0x02) (rd 0x50));
  [%expect {|
    0x40 reads 11 (main_a 11), 0x41 22 (base_b 22), 0x42 43 (main_b 43)
    0x40 written 05: the engine is given 05
    0x40 written 7F: the engine is given 7F
    0x40 written 80: the engine is given 00
    0x40 written 85: the engine is given 00
    0x40 written FF: the engine is given 00
    stress modes 1 and 2, role of B 0: the engine is given 1, 2 and 0; 0x02 reads 55, 0x50 reads 88
    stress modes 2 and 1, role of B 3: the engine is given 2, 1 and 3; 0x02 reads 95, 0x50 reads 87
    stress modes 3 and 0, role of B 1: the engine is given 3, 0 and 1; 0x02 reads D5, 0x50 reads 81
    stress modes 0 and 3, role of B 2: the engine is given 0, 3 and 2; 0x02 reads 15, 0x50 reads 8E
    |}]
;;
