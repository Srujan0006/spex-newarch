(* SPI bridge for the host library's test (musts plan 4.4, 2026-12-09): the Hardcaml
   simulation of the chip's host port (test/spi_host.ml, the engine and host_spi RTL) behind
   a line protocol on stdin / stdout, so host/test_host.py drives the RTL with the same SPI
   frames the library sends to a board.

   Commands (one per line; one reply line each):
     F <hex>          one CS_n-low frame; reply: the MISO bytes, hex
     T <n>            n engine clock cycles; reply: ok
     IMAGE <name>     a spec image file (Loader, format 2), hex; names: src/images.ml, e.g. uart_tx (pin 0, 16
                      cycles per bit), timeout (location 0 waits for a pin 3 change in
                      clock 50..60: TIMEOUT at 61), keep (pins 1 and 3 fall together; edge
                      0 takes pin 3 back to location 0, edge 1 "falls 1" goes to location 1:
                      only with keep_chg)
     DEV fall <cycle> <mask>   from that many cycles on, the pins in mask read 0 (else 1)
     DEV high         every pin reads 1 again (undoes DEV fall)
     SAMPLE <pin> <n> n cycles; reply: the pin's level at each, as 0 / 1 characters
     EV <first> <cycle> <pins> ...   from now on the pins read [first], then [pins] from each
                      cycle (counted from this command) on; replaces DEV
     REC              start recording the pads the chip drives (output AND enable), one value per cycle
     GET              reply: the recording so far, hex; stops it *)
open! Base
open! Stdio
open Spex
module S = Spex_test.Spi_host

let image name =
  match Images.find name with
  | Some i -> Images.bytes i
  | None -> failwith ("unknown image " ^ name)
;;

let hex l = String.concat (List.map l ~f:(Printf.sprintf "%02x"))

let of_hex s =
  List.init (String.length s / 2) ~f:(fun k -> Int.of_string ("0x" ^ String.sub s ~pos:(2 * k) ~len:2))
;;

let () =
  let t = S.create () in
  let fall = ref None in
  let record = Buffer.create 4096 in
  let level = ref 0xFF in
  let events = ref [] in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       match !fall with
       | Some (c, m) when t.cycle >= c -> 0xFF land lnot m
       | _ ->
         (match !events with
          | (c, v) :: rest when t.cycle >= c ->
            level := v;
            events := rest
          | _ -> ());
         !level);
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
       | [ "DEV"; "high" ] ->
         fall := None;
         print_endline "ok"
       | [ "SAMPLE"; p; n ] ->
         let p = Int.of_string p in
         let b = Buffer.create 64 in
         for _ = 1 to Int.of_string n do
           S.tick t;
           Buffer.add_char b (if (S.get t.o.pins_out lsr p) land 1 = 1 then '1' else '0')
         done;
         print_endline (Buffer.contents b)
       | "EV" :: first :: l ->
         fall := None;
         level := Int.of_string first;
         events := List.chunks_of l ~length:2 |> List.map ~f:(fun p -> t.cycle + Int.of_string (List.hd_exn p), Int.of_string (List.last_exn p));
         print_endline "ok"
       | [ "REC" ] ->
         Buffer.clear record;
         t.trace <- Some (fun _ -> Buffer.add_string record (Printf.sprintf "%02x" (S.get t.o.pins_out land S.get t.o.pins_oe)));
         print_endline "ok"
       | [ "GET" ] ->
         t.trace <- None;
         print_endline (Buffer.contents record)
       | _ -> print_endline ("error: " ^ line));
      Out_channel.flush stdout;
      loop ()
  in
  loop ()
;;
