(* SPI bridge for the host library's test (musts plan 4.4, 2026-12-09): the Hardcaml
   simulation of the chip's host port (test/spi_host.ml, the engine and host_spi RTL) behind
   a line protocol on stdin / stdout, so host/test_host.py drives the RTL with the same SPI
   frames the library sends to a board.

   Commands (one per line; one reply line each):
     F <hex>          one CS_n-low frame; reply: the MISO bytes, hex
     T <n>            n engine clock cycles; reply: ok
     IMAGE <name>     a spec image file (Loader, format 4), hex; names: src/images.ml, e.g. uart_tx (pin 0, 16
                      cycles per bit), timeout (location 0 waits for a pin 3 change in
                      clock 50..60: TIMEOUT at 61), keep (pins 1 and 3 fall together; edge
                      0 takes pin 3 back to location 0, edge 1 "falls 1" goes to location 1:
                      only with keep_chg)
     DEV fall <cycle> <mask>   from that many cycles on, the pins in mask read 0 (else 1)
     DEV high         every pin reads 1 again (undoes DEV fall)
     SAMPLE <pin> <n> n cycles; reply: the pin's level at each, as 0 / 1 characters
     EV <first> <cycle> <pins> ...   from now on the pins read [first], then [pins] from each
                      cycle (counted from this command) on; replaces DEV
     OD <first> <cycle> <pins> ...   as EV, on an open-drain bus: a pin the chip pulls low reads 0
     REC              start recording the pads the chip drives (output AND enable), one value per cycle
     GET              reply: the recording so far, hex; stops it

   Simulation-only devices for examples/ (the models of test/, not copies of them). Pins the
   chip drives read back, released pins read 1:
     DEV pullup              nothing else on the pins
     DEV loop <out> <in>     pin [in] follows pin [out]
     DEV i2c_write <addr>    a target that ACKs its address and every byte (test_spi_i2c.ml)
     DEV i2c_read <addr> <hex>   a target that answers a read with these bytes (test_i2c_read.ml)
     DEV can <n>             a CAN node on pin 0, n cycles a bit (test/can_node.ml)
     DEV cansend <id> <hex>  that node sends a frame
     DEV usbpkt <pid> <hex>  one low-speed packet on D- 0 / D+ 1 at 40 MHz (test_usb.ml)
     DEV jtag / DEV swd      a TAP (test_jtag.ml) / an SWD target (test_swd.ml)
     DEV margin <bus> <model> <x> <y> <seed>   a device with a planted breaking point (test/margin_devices.ml)
     NOW                     reply: the engine clock cycle
     DEVLOG                  reply: what the device saw, entries separated by | *)
open! Base
open! Stdio
open Spex
module S = Spex_test.Spi_host
module H = Spex_test.Harness
module C = Spex_test.Can_node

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
  let ext = ref None in
  let devlog = ref (fun () -> []) in
  let can = ref None in
  t.device
  <- (fun ~out ~oe ->
       match !ext, !fall with
       | Some device, _ -> device ~out ~oe
       | None, Some (c, m) when t.cycle >= c -> 0xFF land lnot m
       | None, _ ->
         (match !events with
          | (c, v) :: rest when t.cycle >= c ->
            level := v;
            events := rest
          | _ -> ());
         !level);
  let attach ?(log = fun () -> []) device =
    ext := Some device;
    devlog := log;
    print_endline "ok"
  in
  let dev = function
    | [ "pullup" ] -> attach (fun ~out ~oe -> H.pullups ~out ~oe)
    | [ "loop"; o; i ] ->
      let o = Int.of_string o and i = Int.of_string i in
      attach (fun ~out ~oe -> (H.pullups ~out ~oe land lnot (1 lsl i)) lor (H.pin_level ~out ~oe o lsl i))
    | [ "spi"; cpol; cpha; d; h ] ->
      (* an SPI target written from the bus definition (test_clock.ml): CS 0, SCK 1, MOSI 2, MISO 3 *)
      let module K = Spex_test.Test_clock in
      let answer = Array.of_list (K.to_bits (of_hex h)) in
      let v, device =
        K.device ~d:(Int.of_string d) ~now:(fun () -> t.cycle) ~cpol:(Int.of_string cpol) ~cpha:(Int.of_string cpha)
          ~answer:(fun k -> if k < Array.length answer then answer.(k) else 1)
          ()
      in
      attach ~log:(fun () -> [ hex (K.to_bytes (List.rev v.got)); Int.to_string (List.length v.edges) ]) device
    | [ "i2c_write"; a ] ->
      let device, log, _ = Spex_test.Test_spi_i2c.i2c_target ~addr:(Int.of_string a) ~stretch:0 in
      attach ~log device
    | [ "i2c_read"; a; h ] ->
      let device, log = Spex_test.Test_i2c_read.read_target ~addr:(Int.of_string a) (of_hex h) in
      attach ~log device
    | [ "can"; n ] ->
      let node = C.create ~n:(Int.of_string n) () in
      can := Some node;
      let log () =
        List.rev_map node.received ~f:(fun f -> Printf.sprintf "received %x %s" f.id (hex f.data))
        @ (match node.acked with Some a -> [ Printf.sprintf "acked %b" a ] | None -> [])
        @ List.rev_map node.sent ~f:(fun f -> Printf.sprintf "sent %x %s" f.id (hex f.data))
      in
      attach ~log (fun ~out ~oe ->
        let bus = H.pin_level ~out ~oe 0 land node.drive in
        C.step node ~bus;
        0xFE lor bus)
    | [ "cansend"; id; h ] ->
      (match !can with
       | Some node -> C.send node { id = Int.of_string id; data = of_hex h }; print_endline "ok"
       | None -> print_endline "error: no CAN node")
    | [ "usbpkt"; pid; h ] ->
      let w = Array.of_list (Spex_test.Test_usb.wire ~period:(40.0 /. 1.5) ~pid:(Int.of_string pid) (of_hex h)) in
      let t0 = t.cycle + 200 in
      attach (fun ~out:_ ~oe:_ ->
        let k = t.cycle - t0 in
        (* (D-, D+): J = (1, 0), K = (0, 1), SE0 = (0, 0) *)
        match if k >= 0 && k < Array.length w then w.(k) else Spex_test.Test_usb.J with
        | J -> 0xFD
        | K -> 0xFE
        | SE0 -> 0xFC
        | SE1 -> 0xFF)
    | [ "margin"; bus; model; x; y; seed ] ->
      let module D = Spex_test.Margin_devices in
      attach (D.device bus (D.verdict ~model ~x:(Int.of_string x) ~y:(Int.of_string y) ~seed:(Int.of_string seed)))
    | [ "jtag" ] ->
      let d = Spex_test.Test_jtag.create_tap () in
      let log () = List.rev_map d.updates_ir ~f:(Printf.sprintf "IR %x") @ [ Printf.sprintf "DR updates %d" d.updates_dr ] in
      attach ~log (Spex_test.Test_jtag.tap_device d)
    | [ "swd" ] ->
      let d = Spex_test.Test_swd.create_target () in
      attach ~log:(fun () -> List.rev d.log) (Spex_test.Test_swd.target_device d)
    | [ "high" ] ->
      ext := None;
      fall := None;
      print_endline "ok"
    | [ "fall"; c; m ] ->
      ext := None;
      fall := Some (t.cycle + Int.of_string c, Int.of_string m);
      print_endline "ok"
    | l -> print_endline ("error: DEV " ^ String.concat ~sep:" " l)
  in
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
       | "DEV" :: l -> dev l
       | [ "NOW" ] -> print_endline (Int.to_string t.cycle)
       | [ "DEVLOG" ] -> print_endline (String.concat ~sep:"|" (!devlog ()))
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
         ext := None;
         level := Int.of_string first;
         events := List.chunks_of l ~length:2 |> List.map ~f:(fun p -> t.cycle + Int.of_string (List.hd_exn p), Int.of_string (List.last_exn p));
         print_endline "ok"
       | "OD" :: first :: l ->
         let level = ref (Int.of_string first)
         and rest = ref (List.chunks_of l ~length:2 |> List.map ~f:(fun p -> t.cycle + Int.of_string (List.hd_exn p), Int.of_string (List.last_exn p))) in
         attach (fun ~out ~oe ->
           (match !rest with
            | (c, v) :: r when t.cycle >= c -> level := v; rest := r
            | _ -> ());
           !level land H.pullups ~out ~oe)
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
