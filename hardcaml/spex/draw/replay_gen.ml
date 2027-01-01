(* Writes the engine's Verilog and the C++ program that replays the runs of fast.ml on it (replay.sh). usage: replay_gen.exe DIR *)
open! Base
open! Stdio
open Hardcaml
open Spex
module C = Circuit.With_interface (Engine.Top.I) (Engine.Top.O)

let fprintf = Out_channel.fprintf

let () =
  let dir = (Sys.get_argv ()).(1) in
  Rtl.output ~output_mode:(To_file (dir ^ "/engine_top.v")) Verilog (C.create_exn ~name:"engine_top" (Engine.Top.create (Scope.create ~flatten_design:true ())));
  Out_channel.with_file (dir ^ "/ports.h") ~f:(fun oc ->
    fprintf oc "static void set(Vengine_top* t, int k, unsigned long long v) { switch (k) {\n";
    Array.iteri Spex_draw.Fast.input_ports ~f:(fun k (n, _) -> if not (List.mem [ "clock"; "clear" ] n ~equal:String.equal) then fprintf oc "case %d: t->%s = v; break;\n" k n);
    fprintf oc "} }\nstatic const int OUTS = %d;\nstatic const char* out_name[] = {%s};\n" (List.length Spex_draw.Fast.watched)
      (String.concat ~sep:", " (List.map Spex_draw.Fast.watched ~f:(fun (n, _) -> "\"" ^ n ^ "\"")));
    fprintf oc "static unsigned long long get(Vengine_top* t, int k) { switch (k) {\n";
    List.iteri Spex_draw.Fast.watched ~f:(fun k (n, _) ->
      let v = match n with "st_rx_data" -> "t->st_rx_empty ? 0 : t->st_rx_data" | "st_vlog_data" -> "t->st_vlog_empty ? 0 : t->st_vlog_data" | n -> "t->" ^ n in
      fprintf oc "case %d: return %s;\n" k v);
    fprintf oc "} return 0; }\n")
;;
