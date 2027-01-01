(** What the Check specs of the draw do not see: for each limit of plans.txt that a reading of the spec finds unchecked, traffic that breaks it. The output is the
    evidence for the list in results.txt: "silent" means that the limit is not checked. All of it is simulation. *)

open! Base
open! Stdio
open Dkit
module E = Edit

let probe ?recover m ~base name faulty =
  let run w = Fast.pmap phases ~f:(fun phase -> (check ?recover ~after:200 ~phase m w).log) in
  if List.exists (run base) ~f:(fun l -> not (List.is_empty l)) then failwith ("an entry without the fault: " ^ name);
  let logs = run faulty in
  let places = List.filter_map logs ~f:(fun l -> Option.map (List.hd l) ~f:(fun e -> e.loc)) |> List.dedup_and_sort ~compare:String.compare in
  let n = List.count logs ~f:(fun l -> not (List.is_empty l)) in
  printf "%-62s %s\n" name (if n = 0 then "silent" else Printf.sprintf "logged at %d of 5 phases: %s" n (String.concat ~sep:", " places))
;;

let nth l k = List.nth_exn l k

let%expect_test "adns5020" =
  let module D = D_adns5020 in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  let probe = probe ~recover:D.recover m in
  let w v = D.start @ D.w_fast v in
  (* the write is the second command: its last SCLK rise is the 32nd *)
  let sclk = 1 and sdio = 2 in
  let e = E.of_wave (w 0xA5) in
  let last = nth (E.rises e sclk) 31 in
  let change = List.filter (E.rises e sdio) ~f:(fun t -> t < last) |> List.last_exn in
  probe ~base:(w 0xA5) "set-up of 50 ns at the last bit of a write" (E.to_wave (E.move e sdio ~at:change ~by:(last - 50 - change)));
  let e = E.of_wave (w 0xA7) in
  let last = nth (E.rises e sclk) 31 in
  probe ~base:(w 0xA7) "SCLK period of 600 ns at the last bit of a write" (E.to_wave (E.move e sclk ~at:last ~by:(-400)));
  let w v = D.start @ D.w_slow v in
  let e = E.of_wave (w 0xFF) in
  let high = nth (E.rises e sclk) 27 in
  probe ~base:(w 0xFF) "SCLK duty of 95 % in a write at 100 kHz" (E.to_wave (E.move e sclk ~at:(high + 5000) ~by:4500));
  [%expect {|
    set-up of 50 ns at the last bit of a write                     silent
    SCLK period of 600 ns at the last bit of a write               silent
    SCLK duty of 95 % in a write at 100 kHz                        silent
    |}]
;;

let%expect_test "mlx90614" =
  let module D = D_mlx90614 in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  let probe = probe ~recover:(D.index D.monitor "other_device") m ~base:(D.wave ~low:10_000 ~high:10_000 0x3AD2) in
  probe "SCL at 125 kHz" (D.wave ~low:4000 ~high:4000 0x3AD2);
  probe "SCL at 8 kHz" (D.wave ~low:85_000 ~high:40_000 0x3AD2);
  [%expect {|
    SCL at 125 kHz                                                 silent
    SCL at 8 kHz                                                   silent
    |}]
;;

let%expect_test "xfp" =
  let module D = D_xfp in
  let m = Fast.load ~host:D.host_settings D.monitor in
  let w ~low ~high = fst (D.wave ~low ~high ~free:50_000 ()) in
  let base = w ~low:5000 ~high:5000 in
  let probe = probe ~recover:D.recover m ~base in
  probe "SCL at 500 kHz, low 1.3 us and high 0.7 us" (w ~low:1300 ~high:700);
  (* the STOP of the write is the start of the 40 ms wait *)
  let stop = List.fold_until base ~init:0 ~f:(fun t (_, ns) -> if ns > 40_000_000 then Stop t else Continue (t + ns)) ~finish:Fn.id in
  probe "Mod_DeSel high 5 us after the STOP of a write" (E.to_wave (E.cut (E.of_wave base) ~at:(stop + 5000)) @ [ 7, 50_000 ]);
  [%expect {|
    host warning: xfp_monitor: pin 0 is not watched for 11 cycles between stop_high and wrong_length
    host warning: xfp_monitor: pin 0 is not watched for 8 cycles between first_high and number_of_bytes_missing
    host warning: xfp_monitor: pin 0 is not watched for 9 cycles between end_high and checking_is_off
    host warning: xfp_monitor: pin 1 is not watched for 11 cycles between stop_high and wrong_length
    host warning: xfp_monitor: pin 1 is not watched for 7 cycles between data_high and host_answers
    host warning: xfp_monitor: pin 1 is not watched for 7 cycles between memory_high and memory_acked
    host warning: xfp_monitor: pin 1 is not watched for 8 cycles between first_high and number_of_bytes_missing
    host warning: xfp_monitor: pin 1 is not watched for 9 cycles between end_high and checking_is_off
    host warning: xfp_monitor: pin 2 is not watched for 11 cycles between stop_high and wrong_length
    host warning: xfp_monitor: pin 2 is not watched for 8 cycles between first_high and number_of_bytes_missing
    host warning: xfp_monitor: pin 2 is not watched for 9 cycles between end_high and checking_is_off
    SCL at 500 kHz, low 1.3 us and high 0.7 us                     silent
    Mod_DeSel high 5 us after the STOP of a write                  silent
    |}]
;;

let%expect_test "nrf24l01" =
  let module D = D_nrf24l01 in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  let nops gap =
    let nop = D.command ~hp:250 [ 0xFF ] ~back:[ 0x2E ] in
    let b = D.before ~hp:250 () in
    let t0 = length b in
    D.with_ce ~t0 ~t1:(t0 + 20_000) (b @ D.high 6000 @ nop @ D.high gap @ nop @ D.high 20_000)
  in
  probe m ~base:(nops 500) "CSN high for 25 ns between two NOPs in one CE pulse" (nops 25);
  [%expect {|
    host warning: nrf_monitor: pin 0 is not watched for 12 cycles between which and unknown_command
    host warning: nrf_monitor: pin 1 is not watched for 12 cycles between which and unknown_command
    host warning: nrf_monitor: pin 4 is not watched for 12 cycles between which and unknown_command
    CSN high for 25 ns between two NOPs in one CE pulse            silent
    |}]
;;

let%expect_test "rc_encode" =
  let module D = D_rc_encode in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  let frame l = D.start @ List.concat_map l ~f:(fun w -> D.word_wave w) @ [ 0, 3_500_000 ] in
  let w = D.word in
  probe m ~base:(frame [ w; w; w; w ]) "the third of the 4 code words differs" (frame [ w; w; "01f0f110ff00"; w ]);
  [%expect {| the third of the 4 code words differs                          silent |}]
;;

let%expect_test "aud" =
  let module D = D_aud in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  let base = fst (D.wave D.branches) in
  let probe = probe m ~base in
  let e = E.of_wave base in
  let fall k = nth (E.falls e D.ck) k and rise k = nth (E.rises e D.ck) k in
  probe "AUDCK high for 75 of 100 ns in an address" (E.to_wave (E.move e D.ck ~at:(fall 9) ~by:25));
  probe "AUDCK high for 25 of 100 ns in an address" (E.to_wave (E.move e D.ck ~at:(fall 9) ~by:(-25)));
  ignore (rise : int -> int);
  probe "AUDCK cycle of 200 ns while idle" (fst (D.wave ~fault:(D.Long_cycle 2) D.branches));
  (* data and AUDSYNC of cycle 2 from 20 ns on: 0101 instead of 0011 *)
  let t = (2 * 100) + 20 in
  probe "the value 0101 while idle" (E.to_wave (E.invert (E.invert e 1 ~at:t ~till:(t + 100)) 2 ~at:t ~till:(t + 100)));
  probe "a nibble 90 ns after AUDCK" (fst (D.wave ~fault:(D.Late 9) D.branches));
  [%expect {|
    host warning: aud_monitor: location nibbles_0_and_1 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_0_and_1 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_2_and_3 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_2_and_3 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_4_and_5 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_4_and_5 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_6_and_7 edge 1: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    host warning: aud_monitor: location nibbles_6_and_7 edge 2: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    AUDCK high for 75 of 100 ns in an address                      silent
    AUDCK high for 25 of 100 ns in an address                      silent
    AUDCK cycle of 200 ns while idle                               silent
    the value 0101 while idle                                      silent
    a nibble 90 ns after AUDCK                                     silent
    |}]
;;

let%expect_test "flexray" =
  let module D = D_flexray in
  let m = Fast.load ~host:D.monitor_host D.monitor in
  let base = D.wave D.base in
  let probe = probe m ~base in
  (* payload byte 0xA5 starts 50 bits after the first byte start sequence: its second bit is 0, its third 1 *)
  let e = E.of_wave base in
  let edge = (20 + D.tss_bits + 1 + 50 + 2 + 2) * 400 in
  probe "a payload bit 150 ns longer and the next 150 ns shorter" (E.to_wave (E.move e D.rxd ~at:edge ~by:150));
  (* a sender that calculates the header CRC wrong and the frame CRC over what it sends *)
  let sent =
    match D.bytes D.base with
    | h0 :: h1 :: h2 :: h3 :: h4 :: d0 :: d1 :: _ ->
      let all = [ h0; h1; h2; h3 lxor 1; h4; d0; d1 ] in
      all @ List.map ~f:D.value (List.chunks_of ~length:8 (D.bits_of 24 (D.crc ~width:24 ~poly:0x5D6DCB ~init:0xFEDCBA (List.concat_map all ~f:(D.bits_of 8)))))
    | _ -> assert false
  in
  let bits = List.init 20 ~f:(fun _ -> 1) @ List.init D.tss_bits ~f:(fun _ -> 0) @ [ 1 ] @ List.concat_map sent ~f:(fun b -> [ 1; 0 ] @ D.bits_of 8 b) @ [ 0 ] @ List.init 12 ~f:(fun _ -> 1) in
  probe "one wrong bit in the header CRC, the frame CRC right for it" (List.map bits ~f:(fun b -> b, 400));
  [%expect {|
    host warning: flexray_monitor: pin 0 is not watched for 15 cycles between header_start_low and header_bit
    host warning: flexray_monitor: pin 0 is not watched for 15 cycles between rest_start_low and rest_bit
    host warning: flexray_monitor: pin 0 is not watched for 9 cycles between header_start_low and header_bit
    host warning: flexray_monitor: pin 0 is not watched for 9 cycles between rest_start_low and rest_bit
    a payload bit 150 ns longer and the next 150 ns shorter        silent
    one wrong bit in the header CRC, the frame CRC right for it    silent
    |}]
;;
