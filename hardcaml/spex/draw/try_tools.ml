(* The tools of the draw tried on a protocol that is not in the pool: a UART frame from an existing test, written with Vcd and read by sigrok (tools.sh). *)
open! Base

let byte b = (0 :: List.init 8 ~f:(fun i -> (b lsr i) land 1)) @ [ 1 ]

let () =
  let dir = (Sys.get_argv ()).(1) in
  let bits = (1 :: List.concat_map [ 0x48; 0x69; 0x55 ] ~f:byte) @ [ 1 ] in
  Spex_draw.Vcd.write ~ps_per_cycle:25_000 ~names:[ "p0" ] (dir ^ "/try.vcd") (Spex_draw.Vcd.of_wave (List.map bits ~f:(fun b -> b, 347)))
;;
