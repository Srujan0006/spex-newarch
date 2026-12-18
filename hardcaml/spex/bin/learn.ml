(* learn.exe check CAPTURE IDLE FILE | learn.exe play CAPTURE PINS FILE: turn a capture
   (host/capture.py) into a spec image. [IDLE]: a wait of that many cycles or more is a gap
   between frames. [PINS]: mask of the pins to drive. The spec is printed; load the image with
   CONFIG2 pre_entry on (spex_host.py set_options(pre_entry=True)). *)
open! Base
open! Stdio
open Spex

let () =
  let fail m = eprintf "%s\n" m; Stdlib.exit 1 in
  let get = function Ok v -> v | Error e -> fail (Error.to_string_hum e) in
  let write (spec : Spec.t) file =
    let b = Loader.to_bytes (Loader.of_spec spec) in
    Out_channel.write_all file ~data:(String.of_char_list (List.map b ~f:Char.of_int_exn));
    List.iter (Learn.describe spec) ~f:print_endline;
    printf "%s: %d bytes, %d locations; host: pre_entry\n" file (List.length b) (List.length spec.locs)
  in
  let capture f = get (Learn.parse_capture (In_channel.read_all f)) in
  match Sys.get_argv () |> Array.to_list |> List.tl_exn with
  | [ "check"; c; idle; file ] ->
    let first, l = capture c in
    write (get (Learn.checker ~idle:(Int.of_string idle) ~first l)) file
  | [ "play"; c; pins; file ] ->
    let first, l = capture c in
    write (get (Learn.player ~drive:(Int.of_string pins) ~first l)) file
  | _ -> eprintf "usage: learn.exe check CAPTURE IDLE FILE | learn.exe play CAPTURE PINS FILE\n"; Stdlib.exit 2
;;
