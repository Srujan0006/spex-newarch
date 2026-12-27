(* Trace mode (V1; ENGINE.md, Trace), against an oracle written here from the rules' definition: the list
   of pin levels per cycle, of which the entries are the first level, every change under the mask, and
   a marker after 2^24 - 1 quiet cycles. In lockstep with the model (harness).
   Planted bugs: mutation/mutate.py, "V1: ...". *)
open! Base
open! Stdio
open Spex
open Layout
module H = Harness

let quiet_spec = { Spec.name = "trace_only"; locs = [ Spec.loc "run" ~policy:Policy.continue [] ] }
let gap_max = (1 lsl 24) - 1

type run =
  { t : H.t
  ; mutable wave : (int * int) list (* newest first: cycle, levels as the core sees them, while running *)
  }

(** Drive the pads from [pads cycle]; the oracle's levels are the pads two cycles later. *)
let create ?(mask = 0xFF) ?(wrap = false) ?(trace = true) ?(spec = quiet_spec) pads =
  let t = H.create ~internal:true () in
  H.load t spec;
  H.set t.i.host.trace_en (Bool.to_int trace);
  H.set t.i.host.trace_wrap (Bool.to_int wrap);
  H.set t.i.host.trace_mask mask;
  let base = t.cycle + 10 in
  let hist = ref [ pads (-10); pads (-10) ] in
  let r = { t; wave = [] } in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       let c = t.cycle - base in
       (match !hist with
        | _ :: seen :: _ -> if H.getb t.o.status.running then r.wave <- (c, seen) :: r.wave
        | _ -> ());
       let p = pads c in
       hist := p :: List.take !hist 1;
       p);
  H.cycles t 10;
  r
;;

(* [status] is a cycle old when the device is called, so the running flag is taken after the cycle *)
let stop r = H.pulse r.t r.t.i.host.stop 1

let read r =
  let s = r.t.H.o.status in
  let ptr = H.get s.trace_ptr and full = H.getb s.trace_full in
  let n = if full then 256 else ptr in
  let first = if full then ptr else 0 in
  H.cycle r.t;
  List.init n ~f:(fun k ->
    H.set r.t.i.host.cov_addr ((first + k) land 255);
    H.cycle r.t;
    H.cycle r.t;
    let w = H.get s.cov_rdata in
    w lsr 8, w land 0xFF)
;;

(** The entries by definition, from the levels in each running cycle. *)
let oracle ~mask wave =
  match wave with
  | [] -> []
  | (c0, p0) :: rest ->
    let _, _, out =
      List.fold rest ~init:(c0, p0, [ 0, p0 ]) ~f:(fun (last, q, out) (c, p) ->
        if (p lxor q) land mask <> 0 || c - last = gap_max then c, p, (c - last, p) :: out else last, p, out)
    in
    List.rev out
;;

let show l = String.concat ~sep:" " (List.map l ~f:(fun (d, p) -> Printf.sprintf "{%d,%02x}" d p))

let status r =
  let s = r.t.H.o.status in
  Printf.sprintf "ptr %d full %b wrapped %b, lost %d, cov_overrun %b" (H.get s.trace_ptr) (H.getb s.trace_full)
    (H.getb s.trace_wrapped) ((H.get s.drops lsr 32) land 255) (H.getb s.cov_overrun)
;;

let same = List.equal (fun (a, b) (c, d) -> a = c && b = d)

let%expect_test "a change in every cycle: 256 entries, none lost until full, then counted" =
  List.iter [ false, 255; false, 256; false, 300; true, 300; true, 600 ] ~f:(fun (wrap, cycles) ->
    (* a walk that changes at least one pin every cycle *)
    let r = create ~wrap (fun c -> (c * 37) land 0xFF) in
    H.start r.t ();
    H.cycles r.t (cycles - 1);
    stop r;
    let st = status r in
    let want = oracle ~mask:0xFF (List.rev r.wave) in
    let got = read r in
    let keep = if wrap then List.drop want (max 0 (List.length want - 256)) else List.take want 256 in
    printf "wrap %b, %d running cycles: %d entries due; %s; as due %b\n" wrap (List.length r.wave) (List.length want) st
      (same got keep));
  [%expect {|
    wrap false, 255 running cycles: 255 entries due; ptr 255 full false wrapped false, lost 0, cov_overrun false; as due true
    wrap false, 256 running cycles: 256 entries due; ptr 0 full true wrapped false, lost 0, cov_overrun false; as due true
    wrap false, 300 running cycles: 300 entries due; ptr 0 full true wrapped false, lost 44, cov_overrun true; as due true
    wrap true, 300 running cycles: 300 entries due; ptr 44 full true wrapped true, lost 0, cov_overrun false; as due true
    wrap true, 600 running cycles: 600 entries due; ptr 88 full true wrapped true, lost 0, cov_overrun false; as due true
    |}]
;;

let%expect_test "the marker limit: a change one cycle before it, on it, one after" =
  List.iter [ -1; 0; 1 ] ~f:(fun d ->
    (* 20 cycles after the first entry the gap is set to the limit less 30 *)
    let fall = ref Int.max_value in
    let r = create (fun c -> if c >= !fall then 0 else 1) in
    H.start r.t ();
    H.cycles r.t 5;
    H.preload_trace_gap r.t (gap_max - 30);
    (* gap = limit 30 cycles from now; the pads lead the core's view by two cycles *)
    let now = fst (List.hd_exn r.wave) + 1 in
    fall := now + 30 - 2 + d;
    H.cycles r.t 60;
    stop r;
    printf "change %+d: %s\n" d (show (read r)));
  [%expect {|
    change -1: {0,01} {16777214,00}
    change +0: {0,01} {16777215,00}
    change +1: {0,01} {16777215,01} {1,00}
    |}]
;;

let%expect_test "a marker after the store is full is not a lost change" =
  let r = create (fun c -> if c < 260 then (c * 37) land 0xFF else 0) in
  H.start r.t ();
  H.cycles r.t 300;
  let lost () = (H.get r.t.o.status.drops lsr 32) land 255 in
  let before = lost () in
  H.preload_trace_gap r.t (gap_max - 5);
  H.cycles r.t 20;
  printf "gap restarted at the marker: %b; lost before and after it: %d %d\n" (r.t.model.tr_gap < 20) before (lost ());
  stop r;
  [%expect {| gap restarted at the marker: true; lost before and after it: 6 6 |}]
;;

let%expect_test "changes in the cycles of start and stop; a restart; the mask" =
  let at = [ 12; 15; 16; 40; 41 ] in
  let pads c = List.count at ~f:(fun a -> c >= a) land 1 lor if c >= 30 then 0x10 else 0 in
  let go label ?mask f =
    let r = create ?mask pads in
    f r;
    let want = oracle ~mask:(Option.value mask ~default:0xFF) (List.rev r.wave) in
    let got = read r in
    printf "%-34s %s%s\n" label (show got) (if same got want then "" else "  EXPECTED " ^ show want)
  in
  for d = 0 to 5 do
    go (Printf.sprintf "start %d" d) (fun r ->
      H.cycles r.t (10 + d);
      H.start r.t ();
      H.cycles r.t 6;
      stop r)
  done;
  for d = 0 to 4 do
    go (Printf.sprintf "stop %d" d) (fun r ->
      H.start r.t ();
      H.cycles r.t (38 + d);
      stop r)
  done;
  for d = 0 to 2 do
    go (Printf.sprintf "restart %d" d) (fun r ->
      H.start r.t ();
      H.cycles r.t (13 + d);
      r.wave <- [];
      H.start r.t ();
      r.wave <- [];
      H.cycles r.t 30;
      stop r)
  done;
  go "only pin 4" ~mask:0x10 (fun r ->
    H.start r.t ();
    H.cycles r.t 50;
    stop r);
  [%expect {|
    start 0                            {0,00} {3,01} {3,00}
    start 1                            {0,00} {2,01} {3,00} {1,01}
    start 2                            {0,00} {1,01} {3,00} {1,01}
    start 3                            {0,01} {3,00} {1,01}
    start 4                            {0,01} {2,00} {1,01}
    start 5                            {0,01} {1,00} {1,01}
    stop 0                             {0,00} {13,01} {3,00} {1,01} {14,11}
    stop 1                             {0,00} {13,01} {3,00} {1,01} {14,11}
    stop 2                             {0,00} {13,01} {3,00} {1,01} {14,11}
    stop 3                             {0,00} {13,01} {3,00} {1,01} {14,11} {10,10}
    stop 4                             {0,00} {13,01} {3,00} {1,01} {14,11} {10,10} {1,11}
    restart 0                          {0,01} {2,00} {1,01} {14,11} {10,10} {1,11}
    restart 1                          {0,01} {1,00} {1,01} {14,11} {10,10} {1,11}
    restart 2                          {0,00} {1,01} {14,11} {10,10} {1,11}
    only pin 4                         {0,00} {31,11}
    |}]
;;

let%expect_test "coverage and trace: refusals, no coverage in a traced run, restart from one to the other" =
  let spec = { Spec.name = "ticker"; locs = [ Spec.loc "a" ~policy:Policy.continue [ Spec.edge ~goto:"a" Spec.(always |> after 3) Spec.(nop |> reset 0) ] ] } in
  let r = create ~spec (fun c -> c / 7) in
  let h = r.t.i.host and s = r.t.o.status in
  let err label =
    printf "%-46s running %b, host_err %b cause %d\n" label (H.getb s.running) (H.getb s.host_err) (H.get s.host_err_cause);
    H.pulse r.t h.err_clear 1
  in
  H.clear_coverage r.t;
  H.set h.cover_en 1;
  H.start r.t ();
  err "start with trace_en and cover_en";
  H.set h.cover_en 0;
  H.start r.t ();
  H.set h.cover_en 1;
  H.cycles r.t 60;
  List.iter (H.drain_vlog r.t) ~f:(fun v -> printf "log: %s\n" (H.kind_name v.kind));
  err "traced run, cover_en set during it";
  stop r;
  H.pulse r.t h.cov_re 1;
  H.cycle r.t;
  err "coverage read in the first Idle cycle";
  H.pulse r.t h.cov_re 1;
  H.cycle r.t;
  err "coverage read later";
  printf "entries %s\n" (show (read r));
  (* a change in the stop's own cycle: its entry is written in the first Idle cycle *)
  List.iter [ "read", h.cov_re; "write", h.cov_we ] ~f:(fun (what, strobe) ->
    let r2 = create (fun c -> (c * 37) land 0xFF) in
    let h2 = r2.t.i.host in
    let strobe = if String.equal what "read" then h2.cov_re else (ignore strobe; h2.cov_we) in
    H.start r2.t ();
    H.cycles r2.t 9;
    stop r2;
    H.set h2.cov_wdata 0x12345678;
    H.pulse r2.t strobe 1;
    let e = H.getb r2.t.o.status.host_err and c = H.get r2.t.o.status.host_err_cause in
    let got = read r2 in
    printf "%s in the cycle of the last entry's write: host_err %b cause %d, trace intact %b\n" what e c
      (same got (oracle ~mask:0xFF (List.rev r2.wave))));
  printf "coverage written during the traced run: %b\n" (r.t.model.s1 |> Option.is_some || r.t.model.s2 |> Option.is_some);
  H.clear_coverage r.t;
  (* covered, then restarted into trace at each of eight phases *)
  let bad = ref 0 in
  for d = 0 to 7 do
    H.set h.trace_en 0;
    H.set h.cover_en 1;
    H.start r.t ();
    H.cycles r.t (40 + d);
    H.set h.cover_en 0;
    H.set h.trace_en 1;
    r.wave <- [];
    H.start r.t ();
    r.wave <- [];
    H.cycles r.t 40;
    stop r;
    let want = oracle ~mask:0xFF (List.rev r.wave) in
    if not (same (read r) want) then Int.incr bad
  done;
  printf "covered run restarted into a traced one: %d of 8 traces wrong\n" !bad;
  [%expect {|
    start with trace_en and cover_en               running false, host_err true cause 4
    traced run, cover_en set during it             running true, host_err false cause 0
    coverage read in the first Idle cycle          running false, host_err false cause 0
    coverage read later                            running false, host_err false cause 0
    entries {0,24} {2,25} {7,26} {7,27} {7,28} {7,29} {7,2a} {7,2b} {7,2c} {7,2d}
    read in the cycle of the last entry's write: host_err true cause 2, trace intact true
    write in the cycle of the last entry's write: host_err true cause 2, trace intact true
    coverage written during the traced run: false
    covered run restarted into a traced one: 0 of 8 traces wrong
    |}]
;;

let%expect_test "trace changes nothing the engine does" =
  (* the same random spec, pins and host traffic with trace off and on: every output but the trace's
     own, coverage and its drop counter, cov_overrun and host_err *)
  let differ = ref 0 and entries = ref 0 in
  for seed = 1 to 60 do
    let go trace =
      let rs = Random.State.make [| seed |] in
      let t = H.create () in
      let spec = Test_lockstep.random_spec rs in
      H.load ~lane_check:false t spec;
      let pins = ref 0 in
      t.device <- (fun ~out ~oe -> if Random.State.int rs 3 = 0 then pins := !pins lxor (1 lsl Random.State.int rs 8); out land oe lor (!pins land lnot oe));
      H.set t.i.host.trace_en (Bool.to_int trace);
      H.start t ~role:(seed % 3) ();
      let h = ref 0 in
      for c = 1 to 1500 do
        H.set t.i.host.tx_push (Bool.to_int (c % 9 = 0));
        H.set t.i.host.tx_data (c land 255);
        H.set t.i.host.rx_pop (Bool.to_int (c % 7 = 0));
        H.cycle t;
        let o = H.rtl_outputs t in
        let o =
          { o with
            cov_rdata = 0; cov_overrun = false; drops = o.drops land 0xFFFF_FFFF; host_err = false; host_err_cause = 0
          ; trace_ptr = 0; trace_full = false; trace_wrapped = false
          ; rx_data = (if o.rx_empty then 0 else o.rx_data); vlog_data = (if o.vlog_empty then 0 else o.vlog_data)
          }
        in
        h := Stdlib.Hashtbl.hash (!h, Sexp.to_string (Model.sexp_of_outputs o))
      done;
      if trace then entries := !entries + t.model.tr_n;
      !h
    in
    if go false <> go true then Int.incr differ
  done;
  printf "60 random specs x 1500 cycles: %d differ, %d entries written\n" !differ !entries;
  [%expect {| 60 random specs x 1500 cycles: 0 differ, 10236 entries written |}]
;;

let%expect_test "over SPI: the options, the pointer and the full and wrapped flags" =
  let module S = Spi_host in
  let go wrap changes =
    let t = S.create () in
    let csr a = List.hd_exn (S.read t ~space:S.Space.csr ~addr:a 1) in
    let from = ref Int.max_value in
    t.device <- (fun ~out:_ ~oe:_ -> Int.max 0 (Int.min changes (t.cycle - !from)) land 1);
    S.load t quiet_spec;
    S.write t ~space:S.Space.csr ~addr:0x2D [ (if wrap then 0x60 else 0x20) ];
    S.write t ~space:S.Space.csr ~addr:0x2E [ 0x01 ];
    S.start t ();
    from := t.cycle + 20;
    S.ticks t (changes + 40);
    S.stop t;
    printf "%d changes, wrap %b: mask %02x, trace_ptr %d, 0x3C %02x, lost %d\n" changes wrap (csr 0x2E) (csr 0x2F) (csr 0x3C) (csr 0x24)
  in
  go false 9;
  go false 255;
  go false 300;
  go true 255;
  go true 300;
  [%expect {|
    9 changes, wrap false: mask 01, trace_ptr 10, 0x3C 00, lost 0
    255 changes, wrap false: mask 01, trace_ptr 0, 0x3C 80, lost 0
    300 changes, wrap false: mask 01, trace_ptr 0, 0x3C 80, lost 45
    255 changes, wrap true: mask 01, trace_ptr 0, 0x3C 80, lost 0
    300 changes, wrap true: mask 01, trace_ptr 45, 0x3C c0, lost 0
    |}]
;;

(* The same seeds as version 3's, without what the 256-bit record cannot hold (a stress mode per edge, a level under a released pin). With version 3's
   entry time (SPEX_PAD=1, scripts/padded.py) every seed must write as many entries as it did on version 3 (measured there, commit 95719c3). *)
let v3_entries =
  [ 256; 256; 239; 23; 256; 256; 256; 256; 9; 256; 256; 256; 256; 256; 6; 256; 4; 6; 256; 256; 256; 256; 256; 256; 4; 199; 256; 256; 5; 5; 34; 256; 5; 256; 256
  ; 256; 256; 256; 256; 256; 4; 256; 256; 4; 4; 256; 256; 4; 256; 256; 121; 256; 256; 67; 4; 256; 4; 4; 13; 256 ]
;;

let entries_per_seed spec_of =
  List.map (List.range 1 61) ~f:(fun seed ->
    let rs = Random.State.make [| seed |] in
    let t = H.create () in
    H.load ~lane_check:false t (spec_of (Test_lockstep.random_spec rs));
    let pins = ref 0 in
    t.device <- (fun ~out ~oe -> if Random.State.int rs 3 = 0 then pins := !pins lxor (1 lsl Random.State.int rs 8); out land oe lor (!pins land lnot oe));
    H.set t.i.host.trace_en 1;
    H.start t ~role:(seed % 3) ();
    for c = 1 to 1500 do
      H.set t.i.host.tx_push (Bool.to_int (c % 9 = 0));
      H.set t.i.host.tx_data (c land 255);
      H.set t.i.host.rx_pop (Bool.to_int (c % 7 = 0));
      H.cycle t
    done;
    t.model.tr_n)
;;

let%expect_test "padded: version 3's random specs write as many entries per seed as on version 3" =
  let plain (s : Spec.t) =
    let act (a : Spec.action) = { a with out_val = a.out_val land a.out_oe land a.drive_mask; out_oe = a.out_oe land a.drive_mask } in
    { s with
      locs = List.map s.locs ~f:(fun l -> { l with entry = act l.entry; edges = List.map l.edges ~f:(fun e -> { e with stress = 0; action = act e.action }) })
    }
  in
  let l = entries_per_seed plain in
  if Layout.padded && not (List.equal Int.equal l v3_entries) then failwith "not version 3's entries";
  printf "%d entries, version 3 %d; seeds with the same number %d of 60\n" (List.sum (module Int) l ~f:Fn.id) (List.sum (module Int) v3_entries ~f:Fn.id)
    (List.count (List.zip_exn l v3_entries) ~f:(fun (a, b) -> a = b));
  [%expect {| 10236 entries, version 3 10496; seeds with the same number 49 of 60 |}]
;;
