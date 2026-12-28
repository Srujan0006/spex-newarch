(* Two contexts (version 3; ENGINE.md, Two contexts) in the engine harness: load a pair with its owners, start it, and the parts of the model's state that
   belong to one context, for comparing a context with its own solo model. *)
open! Base
open! Hardcaml
open Spex
module H = Harness

(** The settings a pair asks for. [cov_wait] on, as the host library does. *)
let settings ?(cov_wait = true) ?(halt_both = false) ?(dual = true) (t : H.t) (p : Pair.t) =
  let h = t.i.host in
  H.set h.dual (Bool.to_int dual);
  H.set h.halt_both (Bool.to_int halt_both);
  H.set h.cov_wait (Bool.to_int cov_wait);
  H.set h.role_b p.role_b;
  H.set h.own p.own;
  H.set h.owners p.owners;
  H.set h.start_loc_b 0;
  H.set h.recover_loc_b 0;
  Option.iter p.address ~f:(H.set h.match_addr);
  H.set h.alt_a p.pins.alt_a;
  H.set h.alt_b p.pins.alt_b;
  H.set h.out_sel p.pins.out_sel;
  H.set h.wire_own p.pins.wire_own;
  H.cycles t 2
;;

let join ?own ?owners ?wire_own a b =
  match Pair.join ?own ?owners ?wire_own a b with
  | Ok p -> p
  | Error e -> failwith (String.concat ~sep:"\n" ("the joint compiler refuses the pair:" :: e))
;;

let load ?cov_wait ?halt_both (t : H.t) (p : Pair.t) =
  Table_env.load ~check:false ~start_b:p.start_b t p.spec p.host;
  settings ?cov_wait ?halt_both t p
;;

let start (t : H.t) (p : Pair.t) = H.start t ~role:p.role_a ()

(** Coverage counters of A's and B's edges and the updates lost, after a stop. *)
let coverage (t : H.t) (p : Pair.t) =
  H.pulse t t.i.host.stop 1;
  H.cycles t 6;
  let sum = [| 0; 0 |] and hit = [| 0; 0 |] and all = [| 0; 0 |] and full = ref false in
  List.iteri p.spec.locs ~f:(fun loc l ->
    let c = if loc >= p.start_b then 1 else 0 in
    List.iteri l.edges ~f:(fun e _ ->
      let n, _, _ = H.coverage t ~loc ~e in
      if n = 255 then full := true;
      all.(c) <- all.(c) + 1;
      if n > 0 then hit.(c) <- hit.(c) + 1;
      sum.(c) <- sum.(c) + n));
  let lost = H.get t.o.status.drops lsr 32 in
  sum, hit, all, lost, !full
;;

(* ---- one context's part of the model ---- *)

(** Everything rule 2a gives a context of its own, without the fetched words (their fields are in it). *)
let own_state (m : Model.t) k =
  let h = if m.turn = k then Model.hold m else Option.value_exn m.parked in
  { h with h_beats = [||] }, m.bank_out.(k), m.bank_oe.(k), m.halted.(k)
;;

(** The names of the fields in which two contexts' states differ, for a failing test's message. *)
let differ (a : Model.held) (b : Model.held) =
  let c n f = if Poly.equal (f a) (f b) then [] else [ n ] in
  let n g (h : Model.held) = Stdlib.Hashtbl.hash_param 1000 1000 (g h) in
  List.concat
    [ c "pins_prev" (n (fun h -> h.h_pins_prev)); c "more_prev" (n (fun h -> h.h_more_prev)); c "phase" (n (fun h -> h.h_phase)); c "cur_loc" (n (fun h -> h.h_cur_loc)); c "role" (n (fun h -> h.h_role))
    ; c "hdr" (n (fun h -> h.h_hdr)); c "edges" (n (fun h -> h.h_edges)); c "changed" (n (fun h -> h.h_changed)); c "multi" (n (fun h -> h.h_multi))
    ; c "kept" (n (fun h -> h.h_kept)); c "ages2" (n (fun h -> h.h_ages2)); c "ages" (n (fun h -> h.h_ages)); c "tages" (n (fun h -> h.h_tages))
    ; c "clocks" (n (fun h -> h.h_clocks)); c "tx_sr" (n (fun h -> h.h_tx_sr)); c "tx_last" (n (fun h -> h.h_tx_last)); c "rx_sr" (n (fun h -> h.h_rx_sr))
    ; c "prev_rx" (n (fun h -> h.h_prev_rx)); c "rx_n" (n (fun h -> h.h_rx_n)); c "rx_msb" (n (fun h -> h.h_rx_msb)); c "cnt" (n (fun h -> h.h_cnt))
    ; c "to_logged" (n (fun h -> h.h_to_logged)); c "pre" (n (fun h -> h.h_pre)); c "recover" (n (fun h -> h.h_recover_lat)); c "par" (n (fun h -> h.h_par))
    ; c "ent_rst" (n (fun h -> h.h_ent_rst)) ]
  |> String.concat ~sep:" "
;;
