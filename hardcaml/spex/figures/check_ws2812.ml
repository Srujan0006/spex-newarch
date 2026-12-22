(* The data behind docs/img/check-cover.svg: the WS2812 monitor in the Check role with Cover on, in the RTL
   simulation (lockstep with the reference model). The bench driver's pulse widths vary inside the data sheet's
   windows, except one planted fault: a 0 bit held high for 600 ns.

     dune exec figures/check_ws2812.exe > figures/check_ws2812.json

   It fails unless the chip logs exactly that fault, at the cycle the bench made it, and its coverage counters
   equal the widths the bench drove. *)

open! Base
open! Stdio
open Spex
module H = Spex_test.Harness

let failwithf fmt = Printf.ksprintf failwith fmt
let ns n = n * 40 / 1000
let t0h, t1h, tol = ns 400, ns 800, ns 150
let pmin, pmax = ns 650, ns 1850
let reset_min = ns 50_000
let bytes = [ 0xA5; 0x3C; 0x96; 0xF0 ]
let fault_bit = 9
let lead = ns 1_000

let () =
  let bits = List.concat_map bytes ~f:(fun b -> List.init 8 ~f:(fun k -> (b lsr (7 - k)) land 1)) in
  assert (List.nth_exn bits fault_bit = 0);
  let drive =
    List.mapi bits ~f:(fun k b ->
      let high =
        if k = fault_bit then ns 600 else if b = 1 then t1h - 4 + (k * 5 % 8) else t0h - 3 + (k * 3 % 7)
      in
      b, high, 46 + (k * 7 % 12))
  in
  let wave =
    List.init lead ~f:(fun _ -> 0)
    @ List.concat_map drive ~f:(fun (_, high, period) -> List.init period ~f:(fun c -> Bool.to_int (c < high)))
    @ List.init (reset_min + 200) ~f:(fun _ -> 0)
  in
  let spec =
    Protocols.ws2812_monitor ~pin:0 ~t0h ~t1h ~tol ~sample:(ns 600) ~pmin ~pmax ~reset_min
  in
  let t = H.create () in
  H.load t spec;
  H.clear_coverage t;
  H.set t.i.host.cover_en 1;
  H.set t.i.host.recover_loc 0;
  H.start t ~role:Layout.Role.check ();
  let t0 = t.cycle and left = ref wave in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       match !left with
       | x :: rest -> left := rest; 0xFE lor x
       | [] -> 0xFE);
  H.cycles t (List.length wave + 50);
  let log = H.drain_vlog t in
  H.pulse t t.i.host.stop 1;
  H.cycles t 3;
  let loc name = fst (List.findi_exn spec.locs ~f:(fun _ (l : Spec.loc) -> String.equal l.name name)) in
  (* a window reads n - 1 for a width of n cycles *)
  let cover l e =
    let count, mn, mx = H.coverage t ~loc:(loc l) ~e in
    count, mn + 1, mx + 1
  in
  let span l = List.length l, List.reduce_exn l ~f:Int.min, List.reduce_exn l ~f:Int.max in
  let highs v = List.filteri drive ~f:(fun k _ -> k <> fault_bit) |> List.filter_map ~f:(fun (b, h, _) -> Option.some_if (b = v) h) in
  (* the bit after the fault starts from idle, and the last bit ends in the reset: neither is a measured period *)
  let periods = List.filteri drive ~f:(fun k _ -> k <> fault_bit && k < List.length drive - 1) |> List.map ~f:(fun (_, _, p) -> p) in
  let rows =
    [ "0 bit, high", cover "hi" 0, span (highs 0), (t0h - tol, t0h + tol)
    ; "1 bit, high", cover "hi1" 0, span (highs 1), (t1h - tol, t1h + tol)
    ; "bit period", cover "lo" 1, span periods, (pmin, pmax)
    ]
  in
  List.iter rows ~f:(fun (name, (c, a, b), (c', a', b'), _) ->
    if not (c = c' && a = a' && b = b')
    then failwithf "%s: chip %d %d..%d, bench %d %d..%d" name c a b c' a' b');
  let fault_start = lead + List.sum (module Int) (List.take drive fault_bit) ~f:(fun (_, _, p) -> p) in
  let v =
    match log with
    | [ v ] when v.ts - t0 = fault_start + ns 600 + 2 && String.equal (H.kind_name v.kind) "UNEXPECTED" -> v
    | l -> failwithf "expected one UNEXPECTED at %d, got %d entries" (fault_start + ns 600 + 2) (List.length l)
  in
  if H.get t.o.pins_oe <> 0 then failwith "the Check role drove a pin";
  printf "{\"ns_per_cycle\": 25,\n \"lead\": %d,\n" lead;
  printf " \"bits\": [%s],\n"
    (String.concat ~sep:", " (List.map drive ~f:(fun (b, h, p) -> Printf.sprintf "[%d, %d, %d]" b h p)));
  printf " \"fault_bit\": %d,\n" fault_bit;
  printf " \"violation\": {\"kind\": \"%s\", \"cycle\": %d, \"location\": \"%s\"},\n" (H.kind_name v.kind) (v.ts - t0)
    (List.nth_exn spec.locs v.loc).name;
  printf " \"cover\": [\n%s\n ]}\n"
    (String.concat ~sep:",\n"
       (List.map rows ~f:(fun (n, (c, a, b), _, (lo, hi)) ->
          Printf.sprintf "  {\"edge\": \"%s\", \"count\": %d, \"min\": %d, \"max\": %d, \"window\": [%d, %d]}" n c a b lo hi)))
;;
