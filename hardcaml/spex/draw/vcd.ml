(** Writes pin levels as a VCD file for sigrok, one line per change, with true times: cycle [c] is at [c * ps_per_cycle] picoseconds. *)

open! Base
open! Stdio

let write ?(tail = 200_000) ~ps_per_cycle ~names path (levels : int array) =
  Out_channel.with_file path ~f:(fun oc ->
    let n = List.length names in
    let id p = Char.of_int_exn (33 + p) in
    Out_channel.fprintf oc "$timescale 1 ps $end\n$scope module draw $end\n";
    List.iteri names ~f:(fun p s -> Out_channel.fprintf oc "$var wire 1 %c %s $end\n" (id p) s);
    Out_channel.fprintf oc "$upscope $end\n$enddefinitions $end\n";
    let prev = ref None in
    Array.iteri levels ~f:(fun c v ->
      if not (Option.equal Int.equal !prev (Some v))
      then (
        Out_channel.fprintf oc "#%d\n" (c * ps_per_cycle);
        for p = 0 to n - 1 do
          let bit x = (x lsr p) land 1 in
          if Option.for_all !prev ~f:(fun o -> bit o <> bit v) then Out_channel.fprintf oc "%d%c\n" (bit v) (id p)
        done;
        prev := Some v));
    (* the last levels stay for [tail] cycles, so that a decoder sees the line go quiet *)
    Out_channel.fprintf oc "#%d\n" ((Array.length levels + tail) * ps_per_cycle))
;;

let of_wave wave = Array.concat (List.map wave ~f:(fun (v, n) -> Array.create ~len:n v))
