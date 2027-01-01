(** SpaceWire, character level, measured on the chip of version 4 (not a pick of the draw). Round 3 wrote its two specs for an older chip: 2.1 Mbit/s sending and 5.7
    checking. Here they run as they are, and a second pair is written for today's times: entering a location takes 3 cycles, 5 before its third edge. The second pair
    keeps the parity in the location instead of in a flag, so that a byte needs no location between its last bit and the next character. The oracle is the one of
    round 3, from ECSS-E-ST-50-12C. A conforming link must start at 10 Mbit/s. All of it is simulation. *)

open! Base
open! Stdio
open Spex
open Spec
open Layout
open Dkit
module P = Protocols.Spacewire
module T = Spex_test.Test_hr3_spacewire

let d = P.d
and s = P.s

let par name odd = name ^ if odd then "_odd" else "_even"

(** As [Protocols.Spacewire.tx], [t] cycles a bit, 8 or more. *)
let tx ~t =
  let last = always |> at (t - 1) in
  let put v ~phase a = P.put v ~phase a in
  let bits ~phase ~one ~zero action = [ edge ~goto:one (last |> flag Flag.tx_bit) (action |> put true ~phase |> reset 0); edge ~goto:zero last (action |> put false ~phase |> reset 0) ] in
  let fixed name v ~phase goto = loc name [ edge ~goto last (nop |> put v ~phase |> reset 0) ] in
  let after_character odd =
    [ loc (par "p" odd)
        [ edge ~goto:(par "k" odd) (always |> window 0 (t - 5) |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load); edge ~goto:"n_esc_flag" last (nop |> put odd ~phase:true |> reset 0) ]
    ; loc (par "k" odd) [ edge ~goto:"c_flag" (last |> last_byte) (nop |> put odd ~phase:true |> reset 0); edge ~goto:"d_flag" last (nop |> put (not odd) ~phase:true |> reset 0) ]
    ]
  in
  let data k odd =
    let next o = if k = 7 then par "p" o else par (Printf.sprintf "d%d" (k + 1)) o in
    loc (if k = 0 then "d0" else par (Printf.sprintf "d%d" k) odd) (bits ~phase:(k % 2 = 0) ~one:(next (not odd)) ~zero:(next odd) (nop |> tx Tx_op.shift))
  in
  { name = "spacewire_tx_v4"
  ; locs =
      [ loc "reset" ~entry:(nop |> set d false |> set s false |> reset 0) [ edge ~goto:"n_esc_flag" (always |> at 63) (nop |> put false ~phase:true |> reset 0) ] ]
      @ after_character false @ after_character true
      @ [ fixed "c_flag" true ~phase:false "c0"
        ; loc "c0" (bits ~phase:true ~one:"c1_1" ~zero:"c1_0" (nop |> tx Tx_op.shift))
        ; loc "c1_0" (bits ~phase:false ~one:"p_odd" ~zero:"p_even" nop)
        ; loc "c1_1" (bits ~phase:false ~one:"p_even" ~zero:"p_odd" nop)
        ; fixed "d_flag" false ~phase:false "d0"
        ; data 0 false
        ]
      @ List.concat (List.init 7 ~f:(fun k -> [ data (k + 1) false; data (k + 1) true ]))
      @ [ fixed "n_esc_flag" true ~phase:false "n_esc0"; fixed "n_esc0" true ~phase:true "n_esc1"; fixed "n_esc1" true ~phase:false "n_p"; fixed "n_p" false ~phase:true "n_fct_flag"
        ; fixed "n_fct_flag" true ~phase:false "n_fct0"; fixed "n_fct0" false ~phase:true "n_fct1"; fixed "n_fct1" false ~phase:false "p_even" ]
  }
;;

(** As [Protocols.Spacewire.monitor], but a byte goes to the host with the first bit of the next character. *)
let monitor =
  let disconnect = 34 in
  let both = bit d lor bit s in
  let e ?(action = nop) v ~phase goto =
    let g = always |> changes d |> changes s in
    let g = if v then pin_hi d g else pin_lo d g in
    edge ~goto (if Bool.( <> ) v phase then pin_hi s g else pin_lo s g) (action |> reset 0)
  in
  let l ?(quiet_ok = false) ?irq name edges = loc name ?irq ~watch:both ~policy:Policy.recover ?inv:(if quiet_ok then None else Some (0, disconnect)) edges in
  let p ?quiet_ok ?irq ?action name odd = l ?quiet_ok ?irq name [ e ?action true ~phase:true (par "f" (not odd)); e ?action false ~phase:true (par "f" odd) ] in
  let data ?irq name k odd =
    let next o = if k = 7 then par "push" o else par (Printf.sprintf "d%d" (k + 1)) o in
    let action = nop |> rx ~pin:d Rx_op.shift_lsb and phase = k % 2 = 0 in
    l ?irq name [ e true ~phase ~action (next (not odd)); e false ~phase ~action (next odd) ]
  in
  let push = nop |> rx Rx_op.push in
  { name = "spacewire_monitor_v4"
  ; locs =
      [ loc "resync" [ edge ~goto:"resync" (always |> changes d |> changes s) (nop |> reset 0); edge ~goto:"p_first" (always |> pin_lo d |> pin_lo s |> after disconnect) nop ]
      ; p ~quiet_ok:true "p_first" false; p "p_even" false; p "p_odd" true; p ~irq:true "p_eop" true; p ~irq:true "p_eep" true
      ; p ~action:push "push_even" false; p ~action:push "push_odd" true
      ; l "f_even" [ e true ~phase:false "c0" ]
      ; l "f_odd" [ e false ~phase:false "d0" ]
      ; l "c0" [ e true ~phase:true "c1_1"; e false ~phase:true "c1_0" ]
      ; l "c1_0" [ e false ~phase:false "p_even"; e true ~phase:false "p_eop" ]
      ; l "c1_1" [ e false ~phase:false "p_eep"; e true ~phase:false "x_p" ]
      ; l "x_p" [ e true ~phase:true "x_f_odd"; e false ~phase:true "x_f_even" ]
      ; l "x_f_even" [ e true ~phase:false "x_c0" ]
      ; l "x_f_odd" [ e false ~phase:false "d0_bc" ]
      ; l "x_c0" [ e false ~phase:true "x_c1" ]
      ; l "x_c1" [ e false ~phase:false "p_even" ]
      ; data ~irq:true "d0_bc" 0 false
      ; data "d0" 0 false
      ]
      @ List.concat (List.init 7 ~f:(fun k -> List.map [ false; true ] ~f:(fun o -> data (par (Printf.sprintf "d%d" (k + 1)) o) (k + 1) o)))
  }
;;

(* ---- Drive ---- *)

(** Empty if the standard's receiver gets [chars] and every bit lasts [t] cycles. *)
let send ~t ~chars spec =
  let l = Fast.load spec in
  let r = drive l ~idle:0 ~device:(fun ~out ~oe -> out land oe) ~tx:(List.map chars ~f:T.to_tx) ~cycles:((List.length chars * 10 * t) + (40 * t) + 100) in
  let trace = List.concat_map r.levels ~f:(fun (p, n) -> List.init n ~f:(fun _ : Spex_test.Hr3.sample -> { pins = p; oe = 3 })) |> Array.of_list in
  let got, err = T.decode trace ~t in
  match err with
  | Some e -> e
  | None -> if List.equal T.equal_ch (List.take got (List.length chars)) chars then "" else "wrong characters"
;;

let%expect_test "Drive: how fast" =
  let line name l = printf "%s: %s\n" name (String.concat ~sep:", " (List.map l ~f:(fun (t, e) -> Printf.sprintf "%d cycles a bit (%.2f Mbit/s) %s" t (40. /. Float.of_int t) (if String.is_empty e then "right" else "WRONG: " ^ e)))) in
  line "round 3's spec" (Fast.pmap [ 20; 19 ] ~f:(fun t -> t, send ~t ~chars:T.some_chars (P.tx ~t ())));
  line "rewritten" (Fast.pmap [ 20; 12; 9; 8; 7 ] ~f:(fun t -> t, try send ~t ~chars:T.some_chars (tx ~t) with e -> String.prefix (Exn.to_string e) 300));
  [%expect {|
    round 3's spec: 20 cycles a bit (2.00 Mbit/s) right, 19 cycles a bit (2.11 Mbit/s) right
    rewritten: 20 cycles a bit (2.00 Mbit/s) right, 12 cycles a bit (3.33 Mbit/s) right, 9 cycles a bit (4.44 Mbit/s) right, 8 cycles a bit (5.00 Mbit/s) right, 7 cycles a bit (5.71 Mbit/s) WRONG: wrong characters
    |}]
;;

(* ---- Check ---- *)

(** At each bit time in ns, the phases of 25 at which the monitor gets every byte of a long run and logs nothing. *)
let good_phases m ~ns =
  let chars = T.null @ T.some_chars @ T.null in
  let wave = (0, 2000) :: List.map (T.strobe (T.bits chars)) ~f:(fun (a, b) -> a lor (b lsl 1), ns) in
  let want = T.data_of T.some_chars in
  List.init 25 ~f:(fun phase ->
    (* the line stops at the end, which is a disconnect: [after] is shorter than that *)
    let r = check ~after:10 ~phase m wave in
    List.is_empty r.log && List.equal Int.equal r.rx want)
  |> List.count ~f:Fn.id
;;

let%expect_test "Check: how fast, at every phase of the 25 ns sampling" =
  List.iter [ "round 3's spec", P.monitor (); "rewritten", monitor ] ~f:(fun (name, spec) ->
    let m = Fast.load spec in
    Fast.pmap [ 200; 150; 135; 130; 125; 120; 115; 110; 105; 102; 101; 100; 99; 98 ] ~f:(fun ns -> ns, good_phases m ~ns)
    |> List.map ~f:(fun (ns, k) -> Printf.sprintf "%d ns %d/25" ns k)
    |> String.concat ~sep:", "
    |> printf "%s: %s\n" name);
  [%expect {|
    round 3's spec: 200 ns 25/25, 150 ns 25/25, 135 ns 25/25, 130 ns 25/25, 125 ns 25/25, 120 ns 0/25, 115 ns 0/25, 110 ns 0/25, 105 ns 0/25, 102 ns 0/25, 101 ns 0/25, 100 ns 0/25, 99 ns 0/25, 98 ns 0/25
    rewritten: 200 ns 25/25, 150 ns 25/25, 135 ns 25/25, 130 ns 25/25, 125 ns 25/25, 120 ns 25/25, 115 ns 25/25, 110 ns 25/25, 105 ns 25/25, 102 ns 25/25, 101 ns 25/25, 100 ns 25/25, 99 ns 0/25, 98 ns 0/25
    |}]
;;

(* the faults of round 3 on the rewritten monitor, at 5 and at 9.5 Mbit/s *)
let%expect_test "Check: planted faults, rewritten monitor" =
  let m = Fast.load monitor in
  List.iter [ 200; 105 ] ~f:(fun ns ->
    let b = T.bits T.good in
    let wave ds = (0, 2000) :: List.map ds ~f:(fun (a, b) -> a lor (b lsl 1), ns) in
    let flip ks = wave (T.strobe (List.mapi b ~f:(fun i x -> if List.mem ks i ~equal:( = ) then 1 - x else x))) in
    let of_chars c = wave (T.strobe (T.bits c)) in
    let fault name ?after w =
      let r = List.map phases ~f:(fun phase -> check ?after:(Some (Option.value after ~default:10)) ~phase m w) in
      let caught = List.count r ~f:(fun r -> not (List.is_empty r.log)) in
      printf "%d ns, %-50s %s%s\n" ns name (if caught = 5 then "logged" else if caught = 0 then "NOT LOGGED" else Printf.sprintf "logged at %d of 5 phases" caught)
        (match (List.hd_exn r).log with e :: _ -> Printf.sprintf ": %s in %s" e.kind e.loc | [] -> "")
    in
    fault "no fault" (flip []);
    fault "one data bit wrong" (flip [ 12 ]);
    fault "a parity bit wrong" (flip [ 8 ]);
    fault "a Null's second parity bit wrong" (flip [ 4 ]);
    fault "ESC ESC" (of_chars (T.null @ [ T.Esc; Esc; Fct ]));
    fault "ESC EOP" (of_chars (T.null @ [ T.Esc; Eop ] @ T.null));
    fault "ESC EEP" (of_chars (T.null @ [ T.Esc; Eep ] @ T.null));
    fault "link stops after a character" ~after:100 (flip []);
    fault "two data bits of one character wrong" (flip [ 12; 14 ]));
  [%expect {|
    200 ns, no fault                                           NOT LOGGED
    200 ns, one data bit wrong                                 logged: UNEXPECTED in f_even
    200 ns, a parity bit wrong                                 logged: UNEXPECTED in f_even
    200 ns, a Null's second parity bit wrong                   logged: UNEXPECTED in x_f_odd
    200 ns, ESC ESC                                            logged: UNEXPECTED in x_c0
    200 ns, ESC EOP                                            logged: UNEXPECTED in x_c1
    200 ns, ESC EEP                                            logged: UNEXPECTED in x_c0
    200 ns, link stops after a character                       logged: TIMEOUT in p_even
    200 ns, two data bits of one character wrong               NOT LOGGED
    105 ns, no fault                                           NOT LOGGED
    105 ns, one data bit wrong                                 logged: UNEXPECTED in f_even
    105 ns, a parity bit wrong                                 logged: UNEXPECTED in f_even
    105 ns, a Null's second parity bit wrong                   logged: UNEXPECTED in x_f_odd
    105 ns, ESC ESC                                            logged: UNEXPECTED in x_c0
    105 ns, ESC EOP                                            logged: UNEXPECTED in x_c1
    105 ns, ESC EEP                                            logged: UNEXPECTED in x_c0
    105 ns, link stops after a character                       logged: TIMEOUT in p_even
    105 ns, two data bits of one character wrong               NOT LOGGED
    |}]
;;
