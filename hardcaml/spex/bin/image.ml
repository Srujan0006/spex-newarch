(* image.exe list | image.exe NAME FILE | image.exe all DIR (every image, and one
   "name <tab> locations <tab> pins" line each, for scripts/build_images.py): write a named spec image (src/images.ml) for the
   host library (host/spex_host.py Image.from_file). *)
open! Base
open! Stdio
open Spex

let () =
  match Sys.get_argv () |> Array.to_list |> List.tl_exn with
  | [ "list" ] ->
    List.iter (Images.all ()) ~f:(fun i ->
      printf "%-13s %2d locations; host: %s\n  %s\n" i.name (List.length i.spec.locs)
        (match Images.host_settings i with [] -> "reset values" | l -> String.concat ~sep:", " l) i.note)
  | [ "all"; dir ] ->
    List.iter (Images.all ()) ~f:(fun i ->
      Out_channel.write_all (dir ^ "/" ^ i.name ^ ".img") ~data:(String.of_char_list (List.map (Images.bytes i) ~f:Char.of_int_exn));
      printf "%s\t%d\t%s\n" i.name (List.length i.spec.locs) i.pins)
  | [ name; file ] ->
    (match Images.find name with
     | None -> eprintf "unknown image %s (image.exe list)\n" name; Stdlib.exit 2
     | Some i ->
       List.iter (snd (Spec.check_rules ~host:i.host i.spec)) ~f:(eprintf "warning: %s\n");
       let b = Images.bytes i in
       Out_channel.write_all file ~data:(String.of_char_list (List.map b ~f:Char.of_int_exn));
       printf "%s: %d bytes, %d locations; host: %s\n" file (List.length b) (List.length i.spec.locs)
         (match Images.host_settings i with [] -> "reset values" | l -> String.concat ~sep:", " l))
  | _ -> eprintf "usage: image.exe list | image.exe NAME FILE | image.exe all DIR\n"; Stdlib.exit 2
;;
