(* tck.exe TCK_REACH: export every named image's spec and every v2 rework (src/tchecker.ml)
   and ask tck-reach (TChecker 0.8) which locations and edges are reachable. An unreachable
   one is dead on the engine (the export over-approximates). Prints one line per spec. *)
open! Base
open! Stdio
open Spex

let specs () =
  let u = 40 in
  List.map (Images.all ()) ~f:(fun (i : Images.t) -> i.spec)
  @ [ Protocols.rc5_tx_v2 ~prescale:Layout.Prescale.div64 ~pin:0 ~u:556 ()
    ; Protocols.rc5_monitor_v2 ~prescale:Layout.Prescale.div64 ~pin:0 ~u:556 ~tol:111 ()
    ; Protocols.sirc_tx_v2 ~prescale:Layout.Prescale.div64 ~bits:12 ~pin:0 ~u:375 ()
    ; Protocols.sirc_monitor_v2 ~prescale:Layout.Prescale.div64 ~bits:20 ~pin:0 ~u:375 ~tol:75 ()
    ; Protocols.hd44780_writer_v2 ~rs:0 ~rw:1 ~e:2 ~d4:4 ~tas:2 ~pweh:12 ~tlo:30
    ; Protocols.hd44780_monitor_v2 ~rs:0 ~rw:1 ~e:2 ~d4:4 ~tas:2 ~pweh:10 ~tcyc:20 ~exec:1480 ~gap:150
    ; Protocols.sd_host_v2 ~clk:1 ~cmd:2 ~dat0:4 ~hp:12 ~ncr:64 ~nac:100
    ; Protocols.lpc_host_v2 ~lclk:0 ~lframe:1 ~lad0:4 ~hp:12 ~waits:8
    ; Protocols.dht22_monitor_v2 ~d:0 ~u
    ; Protocols.em4100_monitor_v2 ~d:0 ~h:10240 ~tol:400
      (* held-out round 2 (2026-12-11), with the parameters of their tests *)
    ; Protocols.ssi_master ~clk:0 ~data:1 ~bits:13 ~h:20 ~tp:(25 * u) ()
    ; Protocols.ssi_monitor ~clk:0 ~data:1 ~bits:13 ~hmin:(u / 4) ~hmax:(5 * u) ~tm_min:(15 * u) ~tm_max:(30 * u) ~dly:u ()
    ; Protocols.ppm_tx ~pin:0 ~u:8 ~q:31 ~sync_us:4000 ()
    ; Protocols.ppm_monitor ~pin:0 ~lmin:290 ~lmax:310 ~cmin:950 ~cmax:2100 ~smin:2300 ()
    ; Protocols.knx_tx ~tx:0 ~rx:1 ~n:833 ~p:280 ~m:140 ~idle_bits:50 ()
    ; Protocols.knx_monitor ~rx:1 ~n:833 ~pmin:200 ~pmax:360 ~tol:48 ()
    ; Protocols.midi_tx ~pin:0 ~n:256 ()
    ; Protocols.midi_monitor ~pin:0 ~n:256 ()
    ]
;;

(* planted bugs: copies of the v2 specs with one timing fault each, which the check must
   report as dead *)
let planted () =
  let u = 40 in
  let edit (s : Spec.t) loc k f =
    { Spec.name = s.name ^ "_planted"
    ; locs = List.map s.locs ~f:(fun (l : Spec.loc) -> if String.equal l.name loc then { l with edges = List.mapi l.edges ~f:(fun j e -> if j = k then f e else e) } else l)
    }
  in
  let win lo hi (e : Spec.edge) = { e with guard = { e.guard with lo; hi } } in
  [ (* SMBus: the SCL fall that ends a bit high taken only after tHIGH max (50 us): never *)
    edit (Protocols.smbus_monitor_v2 ~scl:0 ~sda:1 ~u) "hi" 1 (win (60 * u) Spec.max_clock)
  ; (* DHT22: a 1 bit's fall window [60, 80] us moved past the location's 80 us invariant *)
    edit (Protocols.dht22_monitor_v2 ~d:0 ~u) "bh10" 0 (win ((81 * u) - 1) ((90 * u) - 1))
  ; (* CEC: the start bit's rise window [3.5, 3.9] ms moved past the 3.9 ms invariant *)
    edit (Protocols.cec_monitor_v2 ~d:0 ~u) "stl" 0 (win ((4000 * u / 64) - 1) ((4100 * u / 64) - 1))
  ]
;;

let reachable exe file lab =
  let cmd = Printf.sprintf "%s -a reach -l %s %s 2>&1" exe lab file in
  let ic = Unix.open_process_in cmd in
  let out = In_channel.input_all ic in
  ignore (Unix.close_process_in ic);
  match List.find (String.split_lines out) ~f:(String.is_prefix ~prefix:"REACHABLE") with
  | Some l -> Ok (String.is_suffix (String.strip l) ~suffix:"true")
  | None -> Error out
;;

let () =
  let exe = (Sys.get_argv ()).(1) in
  let dir = Stdlib.Filename.get_temp_dir_name () in
  List.iter (specs () @ planted ()) ~f:(fun (s : Spec.t) ->
    let file = Stdlib.Filename.concat dir (s.name ^ ".tck") in
    Out_channel.write_all file ~data:(Tchecker.export s);
    let dead = ref [] and errs = ref 0 in
    let labs = Tchecker.targets s in
    List.iter labs ~f:(fun ls ->
      let r = List.map ls ~f:(reachable exe file) in
      if List.exists r ~f:(function Ok true -> true | _ -> false) then ()
      else
        match List.find_map r ~f:(function Error e -> Some e | Ok _ -> None) with
        | Some e -> Int.incr errs; if !errs = 1 then eprintf "%s: %s\n" s.name e
        | None -> dead := Tchecker.describe s (List.hd_exn ls) :: !dead);
    printf "%-22s %3d targets, dead: %s%s\n%!" s.name (List.length labs)
      (match List.rev !dead with [] -> "none" | l -> String.concat ~sep:"; " l)
      (if !errs > 0 then Printf.sprintf " (%d tck errors)" !errs else ""))
;;
