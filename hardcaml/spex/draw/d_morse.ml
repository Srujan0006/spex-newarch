(** morse, pick 10 of the draw (plans.txt): text as on (1) and off on one wire. Source: Recommendation ITU-R M.1677-1, sections 1.1.1, 1.1.2 and 2. A dot of 20 ms
    and a tolerance of 20 % on each length are our choice: the standard gives neither. Accents and the signs of section 1.1.3 are not covered, so Check logs
    them as no characters. Both specs use the chip's data table for the alphabet. All of it is simulation. *)

open! Base
open! Stdio
open Spex
open Spec
open Layout
open Dkit

let key = 0
let letters = [ ".-"; "-..."; "-.-."; "-.."; "."; "..-."; "--."; "...."; ".."; ".---"; "-.-"; ".-.."; "--"; "-."; "---"; ".--."; "--.-"; ".-."; "..."; "-"; "..-"; "...-"; ".--"; "-..-"; "-.--"; "--.." ]
let figures = [ "-----"; ".----"; "..---"; "...--"; "....-"; "....."; "-...."; "--..."; "---.."; "----." ]
let alphabet = List.mapi letters ~f:(fun k s -> Char.of_int_exn (65 + k), s) @ List.mapi figures ~f:(fun k s -> Char.of_int_exn (48 + k), s)

(** Every location counts in ticks of 12.8 us, so a dot of 20 ms is 1562. *)
let tick = 512 * cycle

let loc = loc ~prescale:Prescale.div512
let compute = compute ~prescale:Prescale.div512

(** The compiler wants 31 cycles between setting the table's pointer and reading the byte. *)
let pause ?(loc = fun name edges -> loc name edges) name goto =
  let step k = if k = 0 then name else Printf.sprintf "%s_%d" name k in
  List.init 8 ~f:(fun k -> loc (step k) [ edge ~goto:(if k = 7 then goto else step (k + 1)) always nop ])
;;

(** The table's contents through the host's ports, at address 0xC00: the 64 locations end at 0x800. *)
let with_table bytes (h : Spex_test.Harness.t) =
  let base = 0xC00 in
  Spex_test.Table_env.fill h ~base (Array.to_list bytes);
  Array.iteri bytes ~f:(fun k b -> if Spex_test.Table_env.host_read h (base + k) <> b then failwith "the table is not in the chip");
  Spex_test.Table_env.set_table ~ro:true h ~base ~size:(Array.length bytes)
;;

let table_host = { Host.default with tbl = true; pkt_lanes = 0; rx_inv = true }

(* ---- Drive ---- *)

(** By ASCII code: the elements from bit 7 down, a dash 1, and then a 1 that ends them. A space is only the ending 1, and 0 is no character. *)
let drive_table =
  let t = Array.create ~len:128 0 in
  t.(32) <- 0x80;
  List.iter alphabet ~f:(fun (c, s) -> t.(Char.to_int c) <- String.foldi (s ^ "-") ~init:0 ~f:(fun k a e -> if Char.equal e '-' then a lor (0x80 lsr k) else a));
  t
;;

(** Sends the ASCII text that the host pushes (capital letters, figures, spaces). Register 0: the character as it is read from [tx_sr]; 1: its elements that are
    left; 2: a space came before it. Every time counts from the last change of the key; the work between takes less than 15 us. [dot] in ns. *)
let keyer ~dot =
  let at k = always |> after ((k * dot / tick) - 1) in
  let space name k goto = loc name [ edge ~goto (at k) nop ] in
  let key_on name goto = loc name [ edge ~goto always (nop |> set key true |> reset 0) ] in
  let element name k = loc name [ edge ~goto:"last_element" (at k) (nop |> set key false |> reset 0) ] in
  let error name = Spec.loc name ~policy:Policy.recover ~inv:(0, 0) [] in
  { name = "morse_keyer"
  ; locs =
      pause "begin" "idle"
      @ [ loc "idle" ~accepting:true ~entry:(nop |> set key false) [ edge ~goto:"character" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load_rev |> cnt Cnt_op.load8) ]
      ; loc "character"
          [ edge ~goto:"look_up" (always |> flag Flag.cnt_zero) nop; edge ~goto:"bit_1" (always |> flag Flag.tx_bit) (nop |> tx Tx_op.shift |> cnt Cnt_op.dec)
          ; edge ~goto:"bit_0" always (nop |> tx Tx_op.shift |> cnt Cnt_op.dec) ]
      ; compute "bit_1" Op.[ add (Reg 0) (R 0) (R 0); add (Reg 0) (R 0) (Const 1) ] ~goto:"character"
      ; compute "bit_0" Op.[ add (Reg 0) (R 0) (R 0) ] ~goto:"character"
      ; compute "look_up" Op.[ mov Pointer (Const 0); mov Pointer (R 0); mov (Reg 0) (Const 0) ] ~goto:"read_table" ]
      @ pause "read_table" "elements"
      @ [ compute "elements" Op.[ mov (Reg 1) Table; cmp (R 1) (Const 0) ] ~cond:Zero ~goto:"unknown_character" ~otherwise:"is_space"
      ; compute "is_space" Op.[ cmp (R 1) (Const 0x80) ] ~cond:Zero ~goto:"note_space" ~otherwise:"which_space"
      ; compute "note_space" Op.[ mov (Reg 2) (Const 1) ] ~goto:"idle"
      ; compute "which_space" Op.[ cmp (R 2) (Const 0); mov (Reg 2) (Const 0) ] ~cond:Zero ~goto:"space_3" ~otherwise:"space_7"
      ; space "space_7" 7 "element"
      ; space "space_3" 3 "element"
      ; space "space_1" 1 "element"
      ; compute "element" Op.[ add ~flags:true (Reg 1) (R 1) (R 1) ] ~cond:Carry ~goto:"dash_on" ~otherwise:"dot_on"
      ; key_on "dot_on" "dot"
      ; key_on "dash_on" "dash"
      ; element "dot" 1
      ; element "dash" 3
      ; compute "last_element" Op.[ cmp (R 1) (Const 0x80) ] ~cond:Zero ~goto:"idle" ~otherwise:"space_1"
      ; error "unknown_character"
      ]
  }
;;

(* ---- Check ---- *)

(** By the elements with a 1 before them, a dash 1: the character, 0 for none. *)
let check_table =
  let t = Array.create ~len:256 0 in
  List.iter alphabet ~f:(fun (c, s) -> t.(String.fold s ~init:1 ~f:(fun a e -> (a * 2) + if Char.equal e '-' then 1 else 0)) <- Char.to_int c);
  t
;;

(** The host gets a byte for each character: its elements from bit 7 down, a dot 1 and a dash 0, and then a 1 that ends them; 0x80 after each word. Register 0: the
    elements as [check_table] has them. Each length may be 20 % off, and 3 ticks (38 us) more for our own measuring. Clock 0: since the last change; after the table
    was read, since then. [dot] in ns. *)
let monitor ~dot =
  let low k = (k * dot * 8 / 10 / tick) - 3 and high k = (k * dot * 12 / 10 / tick) + 3 in
  let loc ?inv name edges = loc ?inv ~policy:Policy.recover ~watch:(bit key) name edges in
  let z = nop |> reset 0 in
  let length ?(since = 0) k g = g |> window (low k - since) (high k - since) in
  let past ?(since = 0) k = always |> after (high k - since + 1) in
  let level = nop |> rx ~pin:key Rx_op.shift_msb in
  let add_element name bit = compute name Op.[ add ~flags:true (Reg 0) (R 0) (R 0); add (Reg 0) (R 0) (Const bit) ] ~cond:Carry ~goto:"no_such_character" ~otherwise:"space" in
  (* the space's clock starts again when a dot's space is over *)
  let since = high 1 + 1 in
  { name = "morse_monitor"
  ; locs =
      [ Spec.loc "begin" ~prescale:Prescale.div512 [ edge ~goto:"new_character" (always |> pin_lo key) z ]
      ; (* after a violation: until a long silence *)
        loc "lost" [ edge ~goto:"lost" (always |> changes key) z; edge ~goto:"new_character" (past 7 |> pin_lo key) nop ]
      ; compute "new_character" Op.[ mov (Reg 0) (Const 1) ] ~goto:"idle"
      ; Spec.loc "idle" ~prescale:Prescale.div512 ~accepting:true [ edge ~goto:"dot" (always |> rises key) z ]
      ; loc "dot" [ edge ~goto:"add_dot" (always |> falls key |> length 1) (z |> rx ~pin:key Rx_op.shift_msb); edge ~goto:"dash" (past 1) level ]
      ; loc "dash" ~inv:(0, high 3) [ edge ~goto:"add_dash" (always |> falls key |> length 3) z ]
      ; add_element "add_dot" 0
      ; add_element "add_dash" 1
      ; loc "space" [ edge ~goto:"dot" (always |> rises key |> length 1) z; edge ~goto:"look_up" (past 1) (level |> reset 0) ]
      ; compute "look_up" Op.[ mov Pointer (Const 0); mov Pointer (R 0); mov (Reg 0) (Const 1) ] ~goto:"read_table" ]
      @ pause ~loc "read_table" "is_character"
      @ [ compute "is_character" Op.[ add ~flags:true (Reg 1) Table (Const 0) ] ~cond:Zero ~goto:"no_such_character" ~otherwise:"give"
      ; loc "give" [ edge ~goto:"letter_space" always (rx_push_partial nop) ]
      ; loc "letter_space" [ edge ~goto:"dot" (always |> rises key |> length ~since 3) z; edge ~goto:"word_ends" (past ~since 3) level ]
      ; loc "word_ends" [ edge ~goto:"word_space" always (rx_push_partial nop) ]
      ; loc "word_space" [ edge ~goto:"dot" (always |> rises key |> length ~since 7) z; edge ~goto:"idle" (past ~since 7) nop ]
      ; Spec.loc "no_such_character" ~policy:Policy.recover ~inv:(0, 0) []
      ]
  }
;;

let recover = 1

(* ---- the standard, for the tests ---- *)

(** The text in the key's levels (level, ns): the nearest of 1, 3 and 7 dots for each, which must be right to 1 %. *)
let read_text ~dot levels =
  let code = Buffer.create 64 and text = Buffer.create 64 and worst = ref 0 in
  let flush () =
    if Buffer.length code > 0 then Buffer.add_string text (match List.find alphabet ~f:(fun (_, s) -> String.equal s (Buffer.contents code)) with Some (c, _) -> String.of_char c | None -> "?");
    Buffer.clear code
  in
  let near ns l = let k = List.min_elt l ~compare:(fun a b -> Int.compare (abs (ns - (a * dot))) (abs (ns - (b * dot)))) |> Option.value_exn in worst := Int.max !worst (abs (ns - (k * dot)) * 10_000 / (k * dot)); k in
  let last = List.length levels - 1 in
  List.iteri levels ~f:(fun k (v, ns) ->
    if v = 1
    then Buffer.add_char code (if near ns [ 1; 3 ] = 3 then '-' else '.')
    else if k > 0 && k < last
    then (match near ns [ 1; 3; 7 ] with 1 -> () | 3 -> flush () | _ -> flush (); Buffer.add_char text ' '));
  flush ();
  Buffer.contents text, !worst
;;

let dots s =
  (* the length of a text in dots *)
  String.sum (module Int) s ~f:(fun c -> match List.Assoc.find alphabet c ~equal:Char.equal with None -> 7 | Some s -> 3 + String.sum (module Int) s ~f:(fun e -> if Char.equal e '-' then 4 else 2))
;;

let send ~dot text =
  let l = Fast.load ~host:table_host ~table:true ~setup:(with_table drive_table) (keyer ~dot) in
  let tx = List.map (String.to_list text) ~f:(fun c -> Char.to_int c, false) in
  drive l ~idle:0 ~device:(fun ~out ~oe -> out land oe) ~tx ~cycles:((dots text + 5) * (dot / cycle))
;;

let ms n = n * 1_000_000
let short_dot = 400_000
let everything = [ "ABCDEFGH"; "IJKLMNOP"; "QRSTUVWX"; "YZ 012"; "3456"; "789 E" ]

let show_sent ~dot text (r : driven) =
  let got, worst = read_text ~dot (List.map r.levels ~f:(fun (p, n) -> p land 1, n * cycle)) in
  printf "%S: %s; the worst length is %d.%02d %% off; log entries: %d\n" text (if String.equal got text then "right" else "WRONG: " ^ got) (worst / 100) (worst % 100) (List.length r.log)
;;

let%expect_test "Drive: ET A at 60 words a minute" =
  let r = send ~dot:(ms 20) "ET A" in
  show_sent ~dot:(ms 20) "ET A" r;
  in_temp (fun dir ->
    printf "sigrok: %s\n" (String.concat ~sep:" | " (sigrok ~ns:100_000 ~dir ((0, 400_000) :: r.levels @ [ 0, 8_000_000 ]) ~names:[ "key" ] ~decoder:"morse:data=key:timeunit=0.02" ~filter:"morse=letter:word" "et")));
  [%expect {|
    "ET A": right; the worst length is 0.09 % off; log entries: 0
    sigrok: e | t | et | a | a
    |}]
;;

(* The same spec with a dot of 0.4 ms, to keep this short: 31 ticks, so up to 5 % off. *)
let%expect_test "Drive: every letter and figure, with a dot of 0.4 ms; no such character" =
  let l = Fast.pmap everything ~f:(fun s -> send ~dot:short_dot s) in
  List.iter2_exn everything l ~f:(show_sent ~dot:short_dot);
  in_temp (fun dir ->
    List.iteri l ~f:(fun k r ->
      printf "sigrok: %s\n" (String.concat ~sep:" | " (sigrok ~ns:2000 ~dir ((0, 4000) :: r.levels @ [ 0, 200_000 ]) ~names:[ "key" ] ~decoder:"morse:data=key:timeunit=0.0004" ~filter:"morse=word" (Int.to_string k)))));
  let r = send ~dot:short_dot "E?" in
  printf "\"E?\": %s\n" (String.concat ~sep:", " (List.map r.log ~f:(fun e -> e.kind ^ " in " ^ e.loc)));
  [%expect {|
    "ABCDEFGH": right; the worst length is 4.05 % off; log entries: 0
    "IJKLMNOP": right; the worst length is 4.05 % off; log entries: 0
    "QRSTUVWX": right; the worst length is 4.05 % off; log entries: 0
    "YZ 012": right; the worst length is 4.05 % off; log entries: 0
    "3456": right; the worst length is 4.05 % off; log entries: 0
    "789 E": right; the worst length is 4.05 % off; log entries: 0
    sigrok: abcdefgh
    sigrok: ijklmnop
    sigrok: qrstuvwx
    sigrok: yz | 012
    sigrok: 3456
    sigrok: 789 | e
    "E?": TIMEOUT in unknown_character
    |}]
;;

(* ---- Check ---- *)

type lengths =
  { dit : int
  ; dah : int
  ; inner : int
  ; letter : int
  ; word : int
  }

let exact dot = { dit = dot; dah = 3 * dot; inner = dot; letter = 3 * dot; word = 7 * dot }
let scaled pct dot = { dit = dot * pct / 100; dah = 3 * dot * pct / 100; inner = dot * pct / 100; letter = 3 * dot * pct / 100; word = 7 * dot * pct / 100 }

(** Codes as a wave: letters separated by one space, words by two. *)
let wave t codes : wave =
  let rec go = function
    | [] -> []
    | '.' :: r -> on t.dit r
    | '-' :: r -> on t.dah r
    | ' ' :: ' ' :: r -> (0, t.word) :: go r
    | ' ' :: r -> (0, t.letter) :: go r
    | c :: _ -> raise_s [%message "no element" (c : char)]
  and on ns r = (1, ns) :: (match r with ('.' | '-') :: _ -> (0, t.inner) :: go r | _ -> go r) in
  ((0, 1_000_000) :: go (String.to_list codes)) @ [ 0, 9 * t.dit ]
;;

let code_of text = String.to_list text |> List.map ~f:(fun c -> if Char.equal c ' ' then "" else List.Assoc.find_exn alphabet c ~equal:Char.equal) |> String.concat ~sep:" "
let host_byte s = String.foldi (s ^ ".") ~init:0 ~f:(fun k a e -> if Char.equal e '.' then a lor (0x80 lsr k) else a)
let host_bytes text = List.concat_map (String.split text ~on:' ') ~f:(fun w -> List.map (String.to_list w) ~f:(fun c -> host_byte (List.Assoc.find_exn alphabet c ~equal:Char.equal)) @ [ 0x80 ])
let checker ~dot = Fast.load ~host:table_host ~table:true ~setup:(with_table check_table) (monitor ~dot)
let two_phases = [ 0; 13 ]
let et_a = code_of "ET A"

let%expect_test "Check: every letter and figure, and every other sequence, with a dot of 0.4 ms" =
  let m = checker ~dot:short_dot in
  Fast.pmap everything ~f:(fun s ->
    let r = check ~recover m (wave (exact short_dot) (code_of s)) in
    s, List.length r.log, List.equal Int.equal r.rx (host_bytes s))
  |> List.iter ~f:(fun (s, n, ok) -> printf "%S: %d entries, %s\n" s n (if ok then "the right bytes" else "WRONG BYTES"));
  (* the 62 sequences of up to five elements *)
  let all = List.concat_map [ 1; 2; 3; 4; 5 ] ~f:(fun n -> List.init (1 lsl n) ~f:(fun v -> String.init n ~f:(fun k -> if (v lsr (n - 1 - k)) land 1 = 1 then '-' else '.'))) @ [ "......"; "........"; "---------" ] in
  let logged =
    Fast.pmap all ~f:(fun s ->
      let r = check ~recover m (wave (exact short_dot) s) in
      let known = List.exists alphabet ~f:(fun (_, c) -> String.equal c s) in
      match r.log with [] -> s, known, known | e :: _ -> s, known, (not known) && String.equal e.loc "no_such_character")
  in
  let wrong = List.filter logged ~f:(fun (_, _, ok) -> not ok) in
  printf "%d sequences, %d of them characters; judged wrongly: %d%s\n" (List.length all) (List.count logged ~f:(fun (_, k, _) -> k)) (List.length wrong) (String.concat (List.map wrong ~f:(fun (s, _, _) -> " " ^ s)));
  [%expect {|
    "ABCDEFGH": 0 entries, the right bytes
    "IJKLMNOP": 0 entries, the right bytes
    "QRSTUVWX": 0 entries, the right bytes
    "YZ 012": 0 entries, the right bytes
    "3456": 0 entries, the right bytes
    "789 E": 0 entries, the right bytes
    65 sequences, 36 of them characters; judged wrongly: 0
    |}]
;;

let%expect_test "Check: correct traffic at the fast end, a dot of 20 ms" =
  silent ~recover ~phases:two_phases "ET A, every length 20 % short" (checker ~dot:(ms 20)) (wave (scaled 80 (ms 20)) et_a) ~rx:(host_bytes "ET A");
  [%expect {| silent: ET A, every length 20 % short (2 phases) |}]
;;

let%expect_test "Check: correct traffic at the slow end, a dot of 20 ms" =
  silent ~recover ~phases:two_phases "ET A, every length 20 % long" (checker ~dot:(ms 20)) (wave (scaled 120 (ms 20)) et_a) ~rx:(host_bytes "ET A");
  [%expect {| silent: ET A, every length 20 % long (2 phases) |}]
;;

let t20 = exact (ms 20)
let first_ms = 1_000_000

let%expect_test "Check: the faults 1 and 3 of plans.txt" =
  let fault = faults ~recover ~phases:two_phases (checker ~dot:(ms 20)) ~base:(wave t20 et_a) in
  (* E and the space after it, then the T *)
  let w = wave t20 et_a in
  let change k ns = List.mapi w ~f:(fun j (p, n) -> p, if j = k then ns else n) in
  fault "1. a dash of 40 ms (weaker)" ~faulty:(change 3 (ms 40)) ~at:(first_ms + ms (20 + 60 + 40)) ~want:("UNEXPECTED", "dash") ();
  fault "3. a word space of 100 ms (weaker)" ~faulty:(change 4 (ms 100)) ~at:(first_ms + ms (20 + 60 + 60 + 100)) ~want:("UNEXPECTED", "word_space") ();
  [%expect {|
    traffic without a fault: nothing logged
    fault: 1. a dash of 40 ms (weaker)                                caught at 2 of 2 phases: UNEXPECTED in dash
    fault: 3. a word space of 100 ms (weaker)                         caught at 2 of 2 phases: UNEXPECTED in word_space
    |}]
;;

let%expect_test "Check: the fault 2 of plans.txt" =
  let fault = faults ~recover ~phases:two_phases (checker ~dot:(ms 20)) ~base:(wave t20 "..---") in
  (* known when the last space is longer than one within a character: 24 ms *)
  fault "2. an element left out: ..--" ~faulty:(wave t20 "..--") ~at:(first_ms + ms (20 + 20 + 20 + 20 + 60 + 20 + 60 + 24)) ~within:100_000 ~want:("TIMEOUT", "no_such_character") ();
  [%expect {|
    traffic without a fault: nothing logged
    fault: 2. an element left out: ..--                               caught at 2 of 2 phases: TIMEOUT in no_such_character
    |}]
;;
