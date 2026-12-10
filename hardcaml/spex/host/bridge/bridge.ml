(* SPI bridge for the host library's test (musts plan 4.4, 2026-12-09): the Hardcaml
   simulation of the chip's host port (test/spi_host.ml, the engine and host_spi RTL) behind
   a line protocol on stdin / stdout, so host/test_host.py drives the RTL with the same SPI
   frames the library sends to a board.

   Commands (one per line; one reply line each):
     F <hex>          one CS_n-low frame; reply: the MISO bytes, hex
     T <n>            n engine clock cycles; reply: ok
     IMAGE <name>     a spec image file (Loader, format 2), hex; names: uart_tx (pin 0, 16
                      cycles per bit), timeout (location 0 waits for a pin 3 change in
                      clock 50..60: TIMEOUT at 61), keep (pins 1 and 3 fall together; edge
                      0 takes pin 3 back to location 0, edge 1 "falls 1" goes to location 1:
                      only with keep_chg)
     DEV fall <cycle> <mask>   from that many cycles on, the pins in mask read 0 (else 1)
     SAMPLE <pin> <n> n cycles; reply: the pin's level at each, as 0 / 1 characters *)
open! Base
open! Stdio
open Spex
module S = Spex_test.Spi_host

let image name =
  let open Spec in
  let spec =
    match name with
    | "uart_tx" -> Protocols.uart_tx ~pin:0 ~n:16 ()
    | "timeout" ->
      { name = "timeout"
      ; locs = [ loc "a" [ edge ~goto:"b" (always |> window 50 60 |> changes 3) nop ]; loc "b" [] ]
      }
    | "keep" ->
      { name = "keep"
      ; locs =
          [ loc "l" [ edge ~goto:"l" (always |> changes 3) nop; edge ~goto:"hit" (always |> falls 1) nop ]
          ; loc "hit" ~accepting:true []
          ]
      }
    | s -> failwith ("unknown image " ^ s)
  in
  Loader.to_bytes (Loader.of_spec spec)
;;

let hex l = String.concat (List.map l ~f:(Printf.sprintf "%02x"))

let of_hex s =
  List.init (String.length s / 2) ~f:(fun k -> Int.of_string ("0x" ^ String.sub s ~pos:(2 * k) ~len:2))
;;

let () =
  let t = S.create () in
  let fall = ref None in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       match !fall with
       | Some (c, m) when t.cycle >= c -> 0xFF land lnot m
       | _ -> 0xFF);
  let rec loop () =
    match In_channel.input_line In_channel.stdin with
    | None -> ()
    | Some line ->
      (match String.split (String.strip line) ~on:' ' with
       | [ "F"; h ] -> print_endline (hex (S.frame t (of_hex h)))
       | [ "T"; n ] ->
         S.ticks t (Int.of_string n);
         print_endline "ok"
       | [ "IMAGE"; name ] -> print_endline (hex (image name))
       | [ "DEV"; "fall"; c; m ] ->
         fall := Some (t.cycle + Int.of_string c, Int.of_string m);
         print_endline "ok"
       | [ "SAMPLE"; p; n ] ->
         let p = Int.of_string p in
         let b = Buffer.create 64 in
         for _ = 1 to Int.of_string n do
           S.tick t;
           Buffer.add_char b (if (S.get t.o.pins_out lsr p) land 1 = 1 then '1' else '0')
         done;
         print_endline (Buffer.contents b)
       | _ -> print_endline ("error: " ^ line));
      Out_channel.flush stdout;
      loop ()
  in
  loop ()
;;
