(* The named images (src/images.ml, bin/image.exe) the host examples load: each compiles
   with its host configuration (Spec.check_rules: no error, no warning), its Loader image
   reads back with a good CRC and the location count, and every image file an example in
   host/examples names is in the table. Planted bugs: mutation/mutate.py "images: ...". *)
open! Base
open! Stdio
open Spex

let%expect_test "named images: compile with their host settings, read back, cover the examples" =
  List.iter (Images.every ()) ~f:(fun i ->
    ignore (Spec.compile ~warn:ignore ~rx_lanes:i.rx_lanes ~host:i.host ~contexts:(if Option.is_some i.pair then 2 else 1) i.spec : _ array);
    let errs, warns = Spec.check_rules ~host:i.host i.spec in
    let b = Images.bytes i in
    let back = Loader.of_bytes b in
    let crc_ok img = Loader.crc32 img.Loader.store = Loader.of_le (List.sub img.Loader.header ~pos:8 ~len:4) in
    let ok = match back with Ok img -> Loader.records img = (Spec.region ~start_b:(match i.pair with Some p -> p.start_b | None -> 0) i.spec).records && crc_ok img | Error _ -> false in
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
    uart_tx        3 locations,   116 bytes, read back ok, errors 0, warnings 0; host: -
    timeout        2 locations,    84 bytes, read back ok, errors 0, warnings 0; host: -
    keep           2 locations,    84 bytes, read back ok, errors 0, warnings 0; host: -
    quadrature     5 locations,   244 bytes, read back ok, errors 0, warnings 0; host: cnt_updown, cnt_b 128
    modbus_rx     10 locations,   404 bytes, read back ok, errors 0, warnings 0; host: rx_commit, crc_mode 2
    qspi_read     20 locations,   660 bytes, read back ok, errors 0, warnings 0; host: cnt_a 2, rx_group 4 pins from 4
    smbus         12 locations,   500 bytes, read back ok, errors 0, warnings 0; host: rx_commit, crc_mode 1
    dht22         29 locations,   948 bytes, read back ok, errors 0, warnings 0; host: rx_commit, crc_mode 3
    lpc_monitor   29 locations,  1268 bytes, read back ok, errors 0, warnings 0; host: rx_commit, cnt_a 2, rx_group 4 pins from 4
    a429_monitor  33 locations,  1108 bytes, read back ok, errors 0, warnings 0; host: rx_commit
    cec_monitor   17 locations,   564 bytes, read back ok, errors 0, warnings 0; host: rx_commit
    eth10_tx       5 locations,   180 bytes, read back ok, errors 0, warnings 0; host: -
    eth10_rx       3 locations,   116 bytes, read back ok, errors 0, warnings 0; host: -
    eth10_rx_v2    4 locations,   244 bytes, read back ok, errors 0, warnings 0; host: cnt_updown
    spi_lane       5 locations,   180 bytes, read back ok, errors 0, warnings 0; host: -
    i2c_eeprom    11 locations,   532 bytes, read back ok, errors 0, warnings 0; host: table, at most 2 packet lanes
    i2c_sensor    12 locations,   564 bytes, read back ok, errors 0, warnings 0; host: table, at most 2 packet lanes
    spi_flash     12 locations,   756 bytes, read back ok, errors 0, warnings 0; host: table, at most 0 packet lanes, match8 a 0x03 b 0x0b mask 0xff
    onewire_sensor 16 locations,   596 bytes, read back ok, errors 0, warnings 0; host: table, at most 2 packet lanes, match8 a 0xcc b 0xbe mask 0xff
    margin_uart    7 locations,   244 bytes, read back ok, errors 0, warnings 0; host: -
    margin_i2c    16 locations,   532 bytes, read back ok, errors 0, warnings 0; host: -
    margin_onewire  7 locations,   244 bytes, read back ok, errors 0, warnings 0; host: -
    capture        1 locations,    52 bytes, read back ok, errors 0, warnings 0; host: -
    uart_tx_115200  3 locations,   116 bytes, read back ok, errors 0, warnings 0; host: -
    uart_rx_115200  3 locations,   116 bytes, read back ok, errors 0, warnings 0; host: -
    spi_ctrl_m0    4 locations,   212 bytes, read back ok, errors 0, warnings 0; host: -
    spi_target_m0  4 locations,   244 bytes, read back ok, errors 0, warnings 0; host: -
    spi_ctrl_m1    3 locations,   180 bytes, read back ok, errors 0, warnings 0; host: -
    spi_target_m1  3 locations,   180 bytes, read back ok, errors 0, warnings 0; host: -
    spi_ctrl_m2    4 locations,   212 bytes, read back ok, errors 0, warnings 0; host: -
    spi_target_m2  4 locations,   244 bytes, read back ok, errors 0, warnings 0; host: -
    spi_ctrl_m3    3 locations,   180 bytes, read back ok, errors 0, warnings 0; host: -
    spi_target_m3  3 locations,   180 bytes, read back ok, errors 0, warnings 0; host: -
    i2c_write_100k 13 locations,   436 bytes, read back ok, errors 0, warnings 0; host: -
    i2c_read_100k 22 locations,   724 bytes, read back ok, errors 0, warnings 0; host: -
    i2c_write_400k 13 locations,   436 bytes, read back ok, errors 0, warnings 0; host: -
    i2c_read_400k 22 locations,   724 bytes, read back ok, errors 0, warnings 0; host: -
    i2c_target    17 locations,   788 bytes, read back ok, errors 0, warnings 0; host: -
    can_tx_500k    7 locations,   244 bytes, read back ok, errors 0, warnings 0; host: -
    can_rx_500k    8 locations,   276 bytes, read back ok, errors 0, warnings 0; host: -
    can_uart      12 locations,   404 bytes, read back ok, errors 0, warnings 0; host: -
    usb_ls_tx      5 locations,   180 bytes, read back ok, errors 0, warnings 0; host: -
    usb_ls_rx      5 locations,   180 bytes, read back ok, errors 0, warnings 0; host: -
    jtag_host     19 locations,   852 bytes, read back ok, errors 0, warnings 0; host: -
    swd_host      49 locations,  2164 bytes, read back ok, errors 0, warnings 0; host: -
    i2c_ctrl_check 21 locations,   756 bytes, read back ok, errors 0, warnings 0; host: two contexts, role of B 1, own 0x00, owners 0x00, B from 13
    spi_ctrl_check  6 locations,   340 bytes, read back ok, errors 0, warnings 0; host: two contexts, role of B 1, own 0x00, owners 0x00, B from 4
    i2c_eeprom_check 19 locations,   852 bytes, read back ok, errors 0, warnings 0; host: two contexts, role of B 1, own 0x00, owners 0x00, B from 11, table, at most 0 packet lanes
    i2c_sensor_check 20 locations,   884 bytes, read back ok, errors 0, warnings 0; host: two contexts, role of B 1, own 0x00, owners 0x00, B from 12, table, at most 0 packet lanes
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

(* What the host sets for each image beyond the reset values, built from the settings the
   protocol tests run with. host/test_host.py reads this expected output and compares it
   with host/spex_setup.py (line for line), so the table cannot drift from the tests. *)
let lane (c : int Layout.Lane_cfg.t) =
  Layout.Lane_cfg.map2 Layout.Lane_cfg.port_names c ~f:(fun n v -> n, v)
  |> Layout.Lane_cfg.to_list
  |> List.filter_map ~f:(fun (n, v) -> Option.some_if (v <> 0) (Printf.sprintf "%s=%d" n v))
  |> String.concat ~sep:","
;;

let test_settings name =
  let open Layout in
  let recover spec loc = Printf.sprintf "recover=%d" (Spec.index_of spec loc) in
  let lane0 c = Printf.sprintf "lane0{%s}" (lane c) in
  let lane1 c = Printf.sprintf "lane1{%s}" (lane c) in
  let can_500k dir = Test_can.can_cfg ~n:80 ~dir ~frame_bits:(19 + 64) () in
  let usb_pins = Pin_src.lane0_and_engine lor (Pin_src.not_lane0_and_engine lsl 3) in
  let div_int, div_frac, _ = Protocols.usb_ls_timing ~clk_hz:40_000_000 in
  match name with
  (* test_spi_i2c.ml, test_i2c_read.ml: both lines open drain, recover at "nack" *)
  | "i2c_write_100k" | "i2c_write_400k" ->
    [ recover (Protocols.i2c_controller_write ~scl:0 ~sda:1 ~q:25) "nack"; "open_drain=3" ]
  | "i2c_read_100k" | "i2c_read_400k" ->
    [ recover (Protocols.i2c_controller_read ~scl:0 ~sda:1 ~q:25) "nack"; "open_drain=3" ]
  (* test_i2c_target.ml *)
  | "i2c_target" -> [ "open_drain=3"; "match_addr=80" ]
  (* test_can.ml, test_bridge.ml *)
  | "can_tx_500k" -> [ "open_drain=1"; Printf.sprintf "pin_src=%d" Pin_src.lane0_and_engine; lane0 (can_500k 0) ]
  | "can_rx_500k" -> [ "open_drain=1"; lane1 (can_500k 1) ]
  | "can_uart" -> [ "open_drain=1"; "rx_to_tx=1"; lane1 Test_bridge.std_cfg ]
  (* test_usb.ml, the 40 MHz runs; its sender tests DATA0 / DATA1, receive in the Check role *)
  | "usb_ls_tx" ->
    [ Printf.sprintf "pin_src=%d" usb_pins; lane0 { (Test_usb.lane_cfg ~pid:Test_usb.data0 ~n:0) with div_int; div_frac } ]
  | "usb_ls_rx" -> [ "role=check"; lane0 { Test_usb.rx_cfg with div_int; div_frac } ]
  (* test_clock.ml, mode 0 at divider 4, D = 3; a transfer of one byte until the host sets the length *)
  | "spi_lane" ->
    let tx, rx = Protocols.spi_lane_cfgs ~cpol:0 ~cpha:0 ~div:4 ~d:3 ~mosi:2 ~miso:3 ~bits:8 () in
    let lo, hi = Pin_src.pack [ 1, Pin_src.lane0_clock; 2, Pin_src.lane0 ] in
    [ Printf.sprintf "pin_src=%d pin_src_hi=%d" lo hi; lane0 tx; lane1 rx; "region0=320+1888"; "region1=2208+1888" ]
  (* test_align.ml *)
  | "eth10_rx_v2" ->
    [ "cnt_updown=1 rx_wm=31"; lane0 Test_align.cfg; lane1 Test_align.cfg ]
    @ List.map Protocols.eth10_rx_v2_regions ~f:(fun (l, s, n) -> Printf.sprintf "region%d=%d+%d" l s n)
  | _ -> []
;;

let%expect_test "settings of the main protocol images, from the protocol tests" =
  List.iter
    [ "i2c_write_100k"; "i2c_write_400k"; "i2c_read_100k"; "i2c_read_400k"; "i2c_target"; "can_tx_500k"; "can_rx_500k"
    ; "can_uart"; "usb_ls_tx"; "usb_ls_rx"; "spi_lane"
    ; "eth10_rx_v2" ]
    ~f:(fun n -> printf "%s: %s\n" n (String.concat ~sep:" " (test_settings n)));
  printf "usb crc init DATA0 %d, DATA1 %d; sync %d\n" (Protocols.usb_crc16_init ~pid:Test_usb.data0)
    (Protocols.usb_crc16_init ~pid:Test_usb.data1) Protocols.usb_sync;
  let bits = Test_can.frame_bits { id = 0x123; data = [ 0xDE; 0xAD; 0xBE; 0xEF ] } in
  printf "CAN id 123 data deadbeef: %d bits, FIFO %s\n" (List.length bits)
    (String.concat ~sep:" " (List.map (Test_can.pack bits) ~f:(Printf.sprintf "%02x")));
  [%expect {|
    i2c_write_100k: recover=12 open_drain=3
    i2c_write_400k: recover=12 open_drain=3
    i2c_read_100k: recover=21 open_drain=3
    i2c_read_400k: recover=21 open_drain=3
    i2c_target: open_drain=3 match_addr=80
    can_tx_500k: open_drain=1 pin_src=3 lane0{div_int=80,stuff=1,stuff_len=5,poly=2335309824,crc_width=15,readback=1,frame_bits=83}
    can_rx_500k: open_drain=1 lane1{dir=1,div_int=80,stuff=1,stuff_len=5,poly=2335309824,crc_width=15,frame_bits=83}
    can_uart: open_drain=1 rx_to_tx=1 lane1{dir=1,div_int=20,stuff=1,stuff_len=5,poly=2335309824,crc_width=15,frame_bits=83,skip=19,len_en=1,len_pos=18,len_max=8}
    usb_ls_tx: pin_src=35 lane0{div_int=26,div_frac=171,code=1,stuff=2,stuff_len=6,poly=2147811328,init=3949658112,crc_width=16,crc_inv=1,lsb_first=1,frame_bits=16}
    usb_ls_rx: role=check lane0{dir=1,div_int=26,div_frac=171,code=1,stuff=2,stuff_len=6,poly=2147811328,init=4294901760,sync=32781,sync_mask=65535,lsb_first=1,frame_bits=96,skip=8,len_pos=16,crc_resid=1}
    spi_lane: pin_src=64 pin_src_hi=2 lane0{div_int=4,data_pin=2,frame_bits=8,ck_en=1} lane1{dir=1,div_int=4,data_pin=3,frame_bits=8,samp_lane=1,samp_dly=2} region0=320+1888 region1=2208+1888
    eth10_rx_v2: cnt_updown=1 rx_wm=31 lane0{dir=1,div_int=4,code=2,poly=79764919,init=4294967295,sync=43691,sync_mask=65535,data_pin=2,lsb_first=1,frame_bits=65535,crc_resid=1,align=1} lane1{dir=1,div_int=4,code=2,poly=79764919,init=4294967295,sync=43691,sync_mask=65535,data_pin=2,lsb_first=1,frame_bits=65535,crc_resid=1,align=1} region0=1024+1536 region1=2560+1536
    usb crc init DATA0 3949658112, DATA1 3950641152; sync 128
    CAN id 123 data deadbeef: 51 bits, FIFO 12 30 9b d5 b7 dd e0
    |}]
;;
