(* Write the generated Verilog.
   <dir>/spex_core.v     engine core, SRAM ports external (synthesis, chip top)
   <dir>/spex_sim_top.v  core + behavioural single-port RAMs (Verilog simulation)
   <dir>/spex_chip.v     host SPI port + core, SRAM ports external (the Tiny Tapeout top)
   <dir>/spex_lane.v     one bit lane on its own (area probe)
   <dir>/spex_host_spi.v the host SPI port on its own (formal/spi_props.sv) *)

open! Base
open! Hardcaml
open Spex
module Core_circuit = Circuit.With_interface (Engine.I) (Engine.O)
module Top_circuit = Circuit.With_interface (Engine.Top.I) (Engine.Top.O)
module Chip_circuit = Circuit.With_interface (Chip.I) (Chip.O)
module Lane_circuit = Circuit.With_interface (Lane.I) (Lane.O)
module Spi_circuit = Circuit.With_interface (Host_spi.I) (Host_spi.O)

(* Hardcaml writes a multi-way mux as an [always @*] case block with non-blocking [<=], which
   Verilator's lint flags (COMBDLY, 75 in the chip, TT gds Verilator.Lint). In a combinational
   block [=] gives the same logic: rewrite [<=] to [=] inside [always @*] blocks only; the
   clocked [always @(posedge ...)] blocks keep [<=]. *)
let blocking_comb file =
  let lines = Stdio.In_channel.read_lines file in
  let in_comb = ref false in
  let fix l =
    if String.equal (String.strip l) "always @* begin" then (in_comb := true; l)
    else if !in_comb && String.equal l "    end" then (in_comb := false; l)
    else if !in_comb then String.substr_replace_all l ~pattern:" <= " ~with_:" = "
    else l
  in
  Stdio.Out_channel.write_lines file (List.map lines ~f:fix)
;;

let () =
  if Layout.padded then failwith "SPEX_PAD is set: that is version 3's entry time, for scripts/padded.sh only";
  let argv = Sys.get_argv () in
  let dir = if Array.length argv > 1 then argv.(1) else "out" in
  ignore (Stdlib.Sys.command ("mkdir -p " ^ dir) : int);
  let scope () = Scope.create ~flatten_design:true () in
  Rtl.output
    ~output_mode:(To_file (dir ^ "/spex_core.v"))
    Verilog
    (Core_circuit.create_exn ~name:"spex_core" (Engine.create (scope ())));
  Rtl.output
    ~output_mode:(To_file (dir ^ "/spex_sim_top.v"))
    Verilog
    (Top_circuit.create_exn ~name:"spex_sim_top" (Engine.Top.create (scope ())));
  Rtl.output
    ~output_mode:(To_file (dir ^ "/spex_chip.v"))
    Verilog
    (Chip_circuit.create_exn ~name:"spex_chip" (Chip.create (scope ())));
  Rtl.output
    ~output_mode:(To_file (dir ^ "/spex_lane.v"))
    Verilog
    (Lane_circuit.create_exn ~name:"spex_lane" (Lane.create (scope ())));
  Rtl.output
    ~output_mode:(To_file (dir ^ "/spex_host_spi.v"))
    Verilog
    (Spi_circuit.create_exn ~name:"spex_host_spi" (Host_spi.create (scope ())));
  List.iter [ "spex_core.v"; "spex_sim_top.v"; "spex_chip.v"; "spex_lane.v"; "spex_host_spi.v" ] ~f:(fun f ->
    blocking_comb (dir ^ "/" ^ f));
  Stdio.printf "wrote %s/spex_core.v, %s/spex_sim_top.v, %s/spex_chip.v, %s/spex_lane.v and %s/spex_host_spi.v\n" dir dir dir dir dir
;;
