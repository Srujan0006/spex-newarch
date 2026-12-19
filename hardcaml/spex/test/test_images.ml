(* The named images (src/images.ml, bin/image.exe) the host examples load: each compiles
   with its host configuration (Spec.check_rules: no error, no warning), its Loader image
   reads back with a good CRC and the location count, and every image file an example in
   host/examples names is in the table. Planted bugs: mutation/mutate.py "images: ...". *)
open! Base
open! Stdio
open Spex

let%expect_test "named images: compile with their host settings, read back, cover the examples" =
  List.iter (Images.all ()) ~f:(fun i ->
    ignore (Spec.compile ~warn:ignore ~host:i.host i.spec : _ array);
    let errs, warns = Spec.check_rules ~host:i.host i.spec in
    let b = Images.bytes i in
    let back = Loader.of_bytes b in
    let crc_ok img = Loader.crc32 img.Loader.store = Loader.of_le (List.sub img.Loader.header ~pos:8 ~len:4) in
    let ok = match back with Ok img -> Loader.spec_locs img = List.length i.spec.locs && crc_ok img | Error _ -> false in
    printf "%-13s %2d locations, %5d bytes, read back %s, errors %d, warnings %d; host: %s\n" i.name (List.length i.spec.locs) (List.length b)
      (if ok then "ok" else "BAD") (List.length errs) (List.length warns)
      (match Images.host_settings i with [] -> "-" | l -> String.concat ~sep:", " l));
  (* the examples' image files: "xxx.img" in host/examples/*.py (a bare ".img", as in bringup.py's
     name + ".img", names no file and is skipped; bringup.py loads every image of the table) *)
  let dir = "../host/examples" in
  let named =
    Stdlib.Sys.readdir dir |> Array.to_list |> List.filter ~f:(String.is_suffix ~suffix:".py") |> List.sort ~compare:String.compare
    |> List.concat_map ~f:(fun f ->
      let s = In_channel.read_all (dir ^ "/" ^ f) in
      String.split s ~on:'"' |> List.filter ~f:(fun n -> String.is_suffix n ~suffix:".img" && String.length n > 4) |> List.map ~f:(fun n -> f, String.chop_suffix_exn n ~suffix:".img"))
  in
  List.iter named ~f:(fun (f, n) -> printf "%s loads %s.img: %s\n" f n (if Option.is_some (Images.find n) then "in the table" else "MISSING"));
  [%expect {|
    uart_tx        3 locations,   208 bytes, read back ok, errors 0, warnings 0; host: -
    timeout        2 locations,   144 bytes, read back ok, errors 0, warnings 0; host: -
    keep           2 locations,   144 bytes, read back ok, errors 0, warnings 0; host: -
    quadrature     5 locations,   336 bytes, read back ok, errors 0, warnings 0; host: cnt_updown, cnt_b 128
    modbus_rx     10 locations,   656 bytes, read back ok, errors 0, warnings 0; host: rx_commit, crc_mode 2
    qspi_read     20 locations,  1296 bytes, read back ok, errors 0, warnings 0; host: cnt_a 2, rx_group 4 pins from 4
    smbus         12 locations,   784 bytes, read back ok, errors 0, warnings 0; host: rx_commit, crc_mode 1
    dht22         29 locations,  1872 bytes, read back ok, errors 0, warnings 0; host: rx_commit, crc_mode 3
    lpc_monitor   29 locations,  1872 bytes, read back ok, errors 0, warnings 0; host: rx_commit, cnt_a 2, rx_group 4 pins from 4
    a429_monitor  33 locations,  2128 bytes, read back ok, errors 0, warnings 0; host: rx_commit
    cec_monitor   17 locations,  1104 bytes, read back ok, errors 0, warnings 0; host: rx_commit
    eth10_tx       5 locations,   336 bytes, read back ok, errors 0, warnings 0; host: -
    eth10_rx       3 locations,   208 bytes, read back ok, errors 0, warnings 0; host: -
    capture        1 locations,    80 bytes, read back ok, errors 0, warnings 0; host: -
    counter.py loads quadrature.img: in the table
    crc.py loads modbus_rx.img: in the table
    ethernet.py loads eth10_rx.img: in the table
    ethernet.py loads eth10_tx.img: in the table
    keep_chg.py loads keep.img: in the table
    learn_bus.py loads capture.img: in the table
    rx_commit.py loads modbus_rx.img: in the table
    rx_group.py loads qspi_read.img: in the table
    |}]
;;
