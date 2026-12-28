(** Host loader (ENGINE.md, Image validation and Packet mode): a spec becomes an image
    file (header, the spec region: [records] records of 32 bytes, CRC-32), the image is checked
    against the chip's read-only CSRs and against its own CRC before anything is written,
    then it goes to the chip as SPI frames (stop, SPEC_LOCS and the main counts, one frame per 64 bytes of the region,
    [crc_expect], [verify]); the load succeeds only when the chip reports [image_valid]
    after the sweep (which covers the spec region only), and [start] follows it. The
    store above the spec region is the packet area: the loader leaves it alone.

    Image file, format version 5 (version 4 of the chip, ENGINE.md F1.11; 4 was version 3, 3 version 2, the frozen chip has 2), all little-endian:
    - bytes 0..3 "SPEX"; 4 format version; 5 the chip's locations; 6 caps required {lanes 7:4, edges per location 3:0}; 7 record bits / 16;
      8..11 CRC-32 of the spec region;
    - 12 records in the spec region (1..128); 13 for how many contexts it was compiled, 1 or 2 (0 = not marked, refused);
    - 14 the data table's spacing (Data table, rule 24): bits 1:0 0 no table operation, else 1 + the most packet lanes the spec is safe for; bit 4 the
      distance rule, 0 one context, 1 two; bit 5 the spec (A's, with two) changes a pin that no edge of it confirms, so in the Check role it does
      not check that pin ([Spec.unconfirmed]); bit 6 the same for B's; bit 7 0;
    - 15 main_a, 16 base_b, 17 main_b (both 0 with one context); 18 stress mode, bits 1:0 A's, 3:2 B's; 19 zero;
    - 20..83 for each record of the region that is a main record, 4 bits, record 0 in byte 20 bits 3:0: may the host name this location as start (bits 1:0) and
      as recover location (bits 3:2); 1 + the most packet lanes with which its first table operation is late enough, 0 not at all (rule 24c);
    - bytes 84.. the spec region: 32 bytes per record, in address order, byte 0 = bits 7:0 (the order the chip's sweep feeds its CRC).

    The chip side goes through [transport], which sends one CS_n-low frame and returns
    the MISO bytes, so the same code drives the simulated host (test/spi_host.ml) and,
    later, a cocotb harness or a board. *)

open! Base

let magic = [ 0x53; 0x50; 0x45; 0x58 ] (* "SPEX" *)
let entry_at = 20
let header_len = entry_at + 64

(** Bytes of a record; a location has one or two. *)
let record_bytes = 32

let max_records = 2 * Layout.num_locs

type image =
  { header : int list (** [header_len] bytes *)
  ; store : int list (** [records * record_bytes] bytes *)
  }

let crc32 = Spec.crc32
let le32 v = List.init 4 ~f:(fun k -> (v lsr (8 * k)) land 0xFF)
let of_le l = List.foldi l ~init:0 ~f:(fun k a b -> a lor (b lsl (8 * k)))

(** Lanes the spec commands or reads: 1 + the highest lane index in a lane command or
    a lane flag, 0 if none. *)
let lanes_needed (t : Spec.t) =
  let of_cmd c = if c = Layout.Lane_cmd.none || c = Layout.Lane_cmd.reset then -1 else (c - 1) / 4 in
  let of_flag f = if f >= 8 && f < 16 (* 16 up: a byte compare, V3 *) then (f - 8) / 4 else -1 in
  let of_action (a : Spec.action) = of_cmd a.lane_cmd in
  List.fold t.locs ~init:(-1) ~f:(fun m (l : Spec.loc) ->
    List.fold l.edges ~init:(max m (of_action l.entry)) ~f:(fun m (e : Spec.edge) ->
      max m (max (of_action e.action) (of_flag e.guard.flag))))
  + 1
;;

(** The locations keep their order: put those with overflow first ([Spec.overflow_first]) for the smallest region. *)
let of_spec ?rx_lanes ?host ?(contexts = 1) ?(start_b = 0) (t : Spec.t) =
  let words = Spec.store_image ?rx_lanes ?host ~contexts ~start_b t in
  let region = Spec.region ~start_b t in
  let stress =
    if start_b = 0 then Spec.stress_mode t else (let a, b = Spec.parts t ~start_b in Spec.stress_mode a lor (Spec.stress_mode b lsl 2))
  in
  let store =
    Array.to_list words
    |> List.concat_map ~f:(fun w ->
      List.init 16 ~f:(fun k -> Hardcaml.Bits.to_int (Hardcaml.Bits.select w ((8 * k) + 7) (8 * k))))
  in
  let blind =
    let of_part locs v = if List.is_empty (Spec.unconfirmed { t with locs }) then 0 else v in
    if contexts = 2 then (let a, b = List.split_n t.locs start_b in of_part a 0x20 lor of_part b 0x40) else of_part t.locs 0x20
  in
  let a, b = if start_b = 0 then t, { t with locs = [] } else Spec.parts t ~start_b in
  (* each spec has its own start location 0 *)
  let level =
    match List.filter_map [ a; b ] ~f:(fun p -> match Spec.table_level ~contexts p with 0 -> None | l -> Some l) with [] -> 0 | l -> List.fold l ~init:3 ~f:min
  in
  let entries =
    let e = Array.create ~len:64 0 in
    let put base p =
      List.iteri (Spec.table_entry ~contexts p) ~f:(fun k (s, r) ->
        let n = base + k in
        e.(n / 2) <- e.(n / 2) lor ((s lor (r lsl 2)) lsl (4 * (n land 1))))
    in
    put 0 a;
    put region.base_b b;
    Array.to_list e
  in
  let header =
    magic
    @ [ Host_spi.format_version
      ; Layout.num_locs
      ; (lanes_needed t lsl 4) lor Layout.num_edges
      ; Layout.record_bits / 16
      ]
    @ le32 (crc32 store)
    @ [ region.records; contexts; level lor (if contexts = 2 then 0x10 else 0) lor blind
      ; region.main_a; region.base_b; region.main_b; stress; 0 ]
    @ entries
  in
  { header; store }
;;

let to_bytes i = i.header @ i.store

let records (i : image) = List.nth_exn i.header 12

(** Header byte 14: the most lanes that may run in packet mode with this spec (2 if it has no table operation). *)
let max_packet_lanes (i : image) = match List.nth_exn i.header 14 land 3 with 0 -> 2 | n -> n - 1

(** Header byte 13: compiled for one context or for two. *)
let contexts (i : image) = List.nth_exn i.header 13

(** Main counts and B's first record. *)
let main_a (i : image) = List.nth_exn i.header 15
let base_b (i : image) = List.nth_exn i.header 16
let main_b (i : image) = List.nth_exn i.header 17

(** The stress modes of A and B. *)
let stress (i : image) = let s = List.nth_exn i.header 18 in s land 3, (s lsr 2) land 3

let uses_table (i : image) = List.nth_exn i.header 14 land 3 <> 0

(** Rule 24's check, made before a start and before a lane goes into packet mode: [packet_lanes] = how many would then be on. *)
let check_spacing (i : image) ~packet_lanes =
  if packet_lanes > max_packet_lanes i
  then
    Error
      (Printf.sprintf "the spec's table operations are safe with at most %d packet lanes, %d would be on" (max_packet_lanes i) packet_lanes)
  else Ok ()
;;

(** Rule 24c, made before a start: may context [b]'s run begin, or go on after a violation, in this location of its spec. *)
let check_entry (i : image) ~packet_lanes ?(b = false) ~start ~recover () =
  let bits loc = let n = (if b then base_b i else 0) + loc in (List.nth_exn i.header (entry_at + (n / 2)) lsr (4 * (n land 1))) land 15 in
  let refuse what loc = Error (Printf.sprintf "location %d as %s location: a table operation can follow too soon with %d packet lanes" loc what packet_lanes) in
  if bits start land 3 <= packet_lanes
  then refuse "start" start
  else if bits recover lsr 2 <= packet_lanes
  then refuse "recover" recover
  else Ok ()
;;

let of_bytes b =
  if List.length b < header_len
  then Error "image shorter than its header"
  else if not (List.equal Int.equal (List.take b 4) magic)
  then Error "not a SPEX image (magic)"
  else if List.nth_exn b 4 <> Host_spi.format_version
  then Error (Printf.sprintf "format version %d, this loader reads %d" (List.nth_exn b 4) Host_spi.format_version)
  else (
    let i = { header = List.take b header_len; store = List.drop b header_len } in
    if List.length i.store <> records i * record_bytes
    then
      Error
        (Printf.sprintf "image is %d bytes, expected %d" (List.length b)
           (header_len + (records i * record_bytes)))
    else Ok i)
;;

(** What the chip reports in its read-only CSRs 0x14..0x17. *)
type chip =
  { format_version : int
  ; lanes : int
  ; edges : int
  ; record16 : int
  ; locations : int
  }

let read_csr transport addr n = List.drop (transport ([ 0x80 lor Host_spi.Space.csr; 0; addr ] @ List.init n ~f:(fun _ -> 0))) 3

let read_chip transport =
  match read_csr transport 0x14 4 with
  | [ v; caps; r; l ] -> { format_version = v; lanes = caps lsr 4; edges = caps land 0xF; record16 = r; locations = l }
  | _ -> assert false
;;

(** The record after the last one a context can read: its main records, and the overflow record of each that has its [ovf] bit set. The chip does
    not check this (F1.4). *)
let region_end (i : image) ~base ~main =
  let store = Array.of_list i.store in
  let at = (Layout.Compact.ovf_bit / 8, Layout.Compact.ovf_bit % 8) in
  List.fold (List.range 0 main) ~init:(base + main) ~f:(fun e l ->
    let byte = ((base + l) * record_bytes) + fst at in
    if byte < Array.length store && (store.(byte) lsr snd at) land 1 = 1 then max e (base + main + l + 1) else e)
;;

(** F2.13: what is wrong with a compute record. [main]: how many locations its context has. *)
let compute_fault record ~main =
  let b = Array.of_list record in
  let f at n = List.fold (List.range 0 n) ~init:0 ~f:(fun v k -> v lor (((b.((at + k) / 8) lsr ((at + k) % 8)) land 1) lsl k)) in
  let op k = f (Layout.Compute.op_lsb k) Layout.Compute.op_bits in
  let of_op k =
    let o = op k in
    let g at n = (o lsr at) land ((1 lsl n) - 1) in
    let code = g 0 3 and constant = g 13 1 = 1 in
    let reads_b = code <> Layout.Compute.Op.shr && not constant in
    let clock = (code <> Layout.Compute.Op.move && g 7 3 = Layout.Compute.src_clk) || (reads_b && g 10 3 = Layout.Compute.src_clk) in
    if g 3 1 = 1 && code <> Layout.Compute.Op.sub && code <> Layout.Compute.Op.shr
    then Some "carry on an operation that has none"
    else if (constant && code = Layout.Compute.Op.shr) || ((not constant) && g 14 8 <> 0 && not (clock && g 14 8 = 1))
    then Some "a constant without a use"
    else None
  in
  let last = List.find (List.range 0 Layout.Compute.operations) ~f:(fun k -> op k lsr 23 = 1) |> Option.value ~default:(Layout.Compute.operations - 1) in
  let used, rest = List.partition_tf (List.range 0 Layout.Compute.operations) ~f:(fun k -> k <= last) in
  if f 240 16 <> 0
  then Some "reserved bits are set"
  else if f 224 4 > 6
  then Some "an unknown condition"
  else if f 41 8 <> 0 || f 23 2 <> 3 || f 25 16 <> 0 || f Layout.Compact.ovf_bit 1 <> 0
  then Some "a watch mask, an invariant or an overflow record"
  else if 63 - f 228 6 >= main || 63 - f 234 6 >= main
  then Some "a target outside the spec"
  else if List.exists rest ~f:(fun k -> op k <> 0)
  then Some "operations after the last one"
  else List.find_map used ~f:(fun k -> Option.map (of_op k) ~f:(Printf.sprintf "operation %d: %s" k))
;;

let compute_faults (i : image) =
  let store = Array.of_list i.store in
  let part who base main =
    List.find_map (List.range 0 main) ~f:(fun l ->
      let record = List.init record_bytes ~f:(fun k -> store.(((base + l) * record_bytes) + k)) in
      if (List.nth_exn record 6 lsr 1) land 3 = Layout.Policy.compute
      then Option.map (compute_fault record ~main) ~f:(Printf.sprintf "%scompute record %d: %s" who l)
      else None)
  in
  if List.nth_exn i.header 13 = 2
  then Option.first_some (part "A: " 0 (main_a i)) (part "B: " (base_b i) (main_b i))
  else part "" 0 (main_a i)
;;

(** Every check that needs no write: the file's own CRC, the magic, and the header
    against the chip. *)
let check (i : image) (c : chip) =
  let h = Array.of_list i.header in
  let crc = of_le (List.sub i.header ~pos:8 ~len:4) in
  let need_lanes = h.(6) lsr 4
  and edges = h.(6) land 0xF in
  if List.length i.header <> header_len || List.length i.store <> h.(12) * record_bytes
  then Error "image has the wrong size"
  else if not (List.equal Int.equal (List.take i.header 4) magic)
  then Error "not a SPEX image (magic)"
  else if crc32 i.store <> crc
  then Error (Printf.sprintf "image CRC %08x does not match its header %08x" (crc32 i.store) crc)
  else if h.(4) <> c.format_version
  then Error (Printf.sprintf "format version %d, chip has %d" h.(4) c.format_version)
  else if h.(5) <> c.locations
  then Error (Printf.sprintf "%d locations, chip has %d" h.(5) c.locations)
  else if h.(12) < 1 || h.(12) > 2 * c.locations
  then Error (Printf.sprintf "%d records outside 1..%d" h.(12) (2 * c.locations))
  else if edges <> c.edges || h.(7) <> c.record16
  then Error "record layout differs from the chip's"
  else if need_lanes > c.lanes
  then Error (Printf.sprintf "needs %d lanes, chip has %d" need_lanes c.lanes)
  else if h.(14) land lnot 0x73 <> 0 || (h.(14) land 0x40 <> 0 && h.(13) <> 2)
  then Error (Printf.sprintf "header byte 14 is 0x%02x: a rule this loader does not know" h.(14))
  else if h.(13) <> 1 && h.(13) <> 2
  then Error (Printf.sprintf "header byte 13 is %d: the image does not say for how many contexts it was compiled" h.(13))
  else if not (Bool.equal (h.(14) land 0x10 <> 0) (h.(13) = 2))
          || h.(15) < 1 || h.(15) > c.locations
          || (if h.(13) = 2 then h.(17) < 1 || h.(17) > c.locations else h.(16) <> 0 || h.(17) <> 0 || h.(18) > 3)
          || h.(18) > 15 || h.(19) <> 0
  then Error (Printf.sprintf "header bytes 13 to 19 do not agree: %d contexts, table rule 0x%02x, main records %d, context B %d from %d, stress 0x%02x, %d" h.(13) h.(14) h.(15) h.(17) h.(16) h.(18) h.(19))
  else (
    (* nothing between and nothing after: a wrong count or base then never fits (the header has no CRC of its own) *)
    let misfit records place = if Layout.padded then records > place else records <> place in
    let end_a = region_end i ~base:0 ~main:h.(15) in
    if h.(13) = 2 && misfit end_a h.(16)
    then Error (Printf.sprintf "context A's records end at record %d, context B starts at %d" end_a h.(16))
    else (
      let last = if h.(13) = 2 then region_end i ~base:h.(16) ~main:h.(17) else end_a in
      if misfit last h.(12) then Error (Printf.sprintf "the records end at record %d, the region has %d" last h.(12))
      else (match compute_faults i with Some e -> Error e | None -> Ok ())))
;;

(** The write frames, in order: stop, SPEC_LOCS (CSR 0x1E), the main counts and B's base (0x40 to 0x42; all taken while Idle, each clears
    image_valid), the spec region (one frame per 64 bytes: header {space 1, address} and the bytes), [crc_expect], [verify]. *)
let frames (i : image) =
  let rec chunks l = if List.is_empty l then [] else List.take l 64 :: chunks (List.drop l 64) in
  ([ [ Host_spi.Space.csr; 0; 0; 0x02 ]; [ Host_spi.Space.csr; 0; 0x1E; records i ]
   ; [ Host_spi.Space.csr; 0; 0x40; main_a i ] @ (if contexts i = 2 then [ base_b i; main_b i ] else []) ]
   @ List.mapi (chunks i.store) ~f:(fun k bytes ->
     [ Host_spi.Space.records; (k lsl 6) lsr 8; (k lsl 6) land 0xFF ] @ bytes))
  @ [ [ Host_spi.Space.csr; 0; 0x18 ] @ List.take (List.drop i.header 8) 4
    ; [ Host_spi.Space.csr; 0; 0; 0x10 ]
    ]
;;

(** Rule 24a: the image and the chip's mode ([dual], CSR 0x50 bit 7) agree. Made at every load and start, so the mode is set first. *)
let check_mode (i : image) ~dual =
  match contexts i, dual with
  | 1, false | 2, true -> Ok ()
  | n, _ -> Error (Printf.sprintf "the image was compiled for %d context%s, the chip is set to %d" n (if n = 1 then "" else "s") (if dual then 2 else 1))
;;

let read_dual transport = List.hd_exn (read_csr transport 0x50 1) land 0x80 <> 0

(** CSRs 0x50 to 0x54 (Two contexts, rule 19), chip stopped first. [cov_wait] is on with two contexts unless told otherwise (rule 21).
    Needed before [load] of an image for two contexts, and with [dual = false] before one for one context. *)
let set_contexts ?cov_wait ?(halt_both = false) ?(role_b = Layout.Role.drive) ?(own = 0) ?(owners = 0) transport ~dual =
  let cov_wait = Option.value cov_wait ~default:dual in
  let v = Bool.to_int dual lsl 7 lor (Bool.to_int halt_both lsl 6) lor (Bool.to_int cov_wait lsl 5) lor role_b in
  ignore (transport [ Host_spi.Space.csr; 0; 0; 0x02 ] : int list);
  ignore (transport [ Host_spi.Space.csr; 0; 0x50; v; own; owners ] : int list);
  if List.equal Int.equal (read_csr transport 0x50 3) [ v; own; owners ] then Ok () else Error "two contexts: the settings were not taken"
;;

(* ---- more pins, and the wires (ENGINE.md, More pins, F3) ---- *)

(** CSRs 0x43 to 0x47. [out_sel]: 4 bits for each of uo[4] to uo[7], see [output]. *)
type pins =
  { alt_a : int
  ; alt_b : int
  ; out_sel : int
  ; wire_own : int
  }

let no_pins = { alt_a = 0; alt_b = 0; out_sel = 0; wire_own = 0 }

(** The part of [out_sel] that shows logical pin [pin] (0 to 3) of context A, or B with [b], on uo[[uo]] (4 to 7). *)
let output ?(b = false) ~uo pin =
  if uo < 4 || uo > 7 || pin < 0 || pin > 3 then invalid_arg "output: uo[4] to uo[7] show a logical pin 0 to 3";
  (8 lor (if b then 4 else 0) lor pin) lsl (4 * (uo - 4))
;;

(** (uo pin, context, logical pin) of each output that is on. *)
let outputs p =
  List.filter_map (List.range 0 4) ~f:(fun k ->
    let c = (p.out_sel lsr (4 * k)) land 15 in
    if c land 8 = 0 then None else Some (4 + k, (c lsr 2) land 1, c land 3))
;;

(** What the chip would do and nobody can want: a setting that names B with one context; an open-drain pin that its context does not read back, or
    shows on an output, which is never released; a lane that samples on the falling edge (Manchester by its own clock) from another input. [lanes]: the bytes
    0 to 4 of each lane's configuration. *)
let pins_fault p ~dual ~own ~owners ~open_drain ~lanes =
  let who c = if dual then (if c = 1 then "B: " else "A: ") else "" in
  let alt c = if c = 1 then p.alt_b else p.alt_a in
  let mine c = if not dual then (if c = 0 then 0xFF else 0) else if c = 1 then own else lnot own land 0xFF in
  let first l = List.find_map l ~f:(fun f -> f ()) in
  let one_context () =
    if dual
    then None
    else if p.alt_b <> 0
    then Some "alt_b is set and there is one context"
    else if p.wire_own <> 0
    then Some "wire_own gives a wire to B and there is one context"
    else List.find_map (outputs p) ~f:(fun (u, c, _) -> if c = 1 then Some (Printf.sprintf "uo[%d] shows a pin of B and there is one context" u) else None)
  in
  let drain c () =
    let m = open_drain land mine c land alt c in
    if m <> 0 then Some (Printf.sprintf "%spins 0x%02x are open drain and read another input: the spec would not see its own bus" (who c) m) else None
  in
  let shown () =
    List.find_map (outputs p) ~f:(fun (u, c, pin) ->
      if (open_drain land mine c) lsr pin land 1 = 1 then Some (Printf.sprintf "%suo[%d] shows pin %d, which is open drain: an output is never released" (who c) u pin) else None)
  in
  let falling () =
    List.find_mapi lanes ~f:(fun l b ->
      let c = if dual then (owners lsr (2 + l)) land 1 else 0 in
      let mode = List.nth_exn b 3 and data = (List.nth_exn b 4 lsr 3) land 7 in
      if mode land 1 = 1 && mode land 2 = 0 && (mode lsr 3) land 3 = Layout.Code.manchester && (alt c lsr data) land 1 = 1
      then Some (Printf.sprintf "%slane %d receives Manchester by its own clock, which samples uio on the falling edge too: its data pin %d reads another input" (who c) l data)
      else None)
  in
  first [ one_context; drain 0; drain 1; shown; falling ]
;;

let read_pins transport =
  match read_csr transport 0x43 5 with
  | [ alt_a; alt_b; lo; hi; wire_own ] -> { alt_a; alt_b; out_sel = lo lor (hi lsl 8); wire_own }
  | _ -> assert false
;;

(** [pins_fault] with everything else as the chip has it now. The lanes' registers cannot be read back, so [lanes] says what was written: bytes 0 to 4
    of each lane at least; without it they count as off. *)
let check_pins ?(lanes = []) transport p =
  match read_csr transport 0x50 3 with
  | [ two; own; owners ] ->
    (match pins_fault p ~dual:(two land 0x80 <> 0) ~own ~owners ~open_drain:(List.hd_exn (read_csr transport 4 1)) ~lanes with
     | Some e -> Error e
     | None -> Ok ())
  | _ -> assert false
;;

(** Set them, chip stopped first; after [set_contexts], the open-drain mask and the lanes, though [start_checked] looks again. *)
let set_pins ?lanes transport p =
  match check_pins ?lanes transport p with
  | Error _ as e -> e
  | Ok () ->
    ignore (transport [ Host_spi.Space.csr; 0; 0; 0x02 ] : int list);
    ignore (transport [ Host_spi.Space.csr; 0; 0x43; p.alt_a; p.alt_b; p.out_sel land 0xFF; p.out_sel lsr 8; p.wire_own ] : int list);
    if Poly.equal (read_pins transport) p then Ok () else Error "more pins: the settings were not taken"
;;

(** Bits of a 32-byte record. *)
let record_field (i : image) r at n =
  let bit k = (List.nth_exn i.store ((r * record_bytes) + (k / 8)) lsr (k % 8)) land 1 in
  List.fold (List.range 0 n) ~init:0 ~f:(fun v k -> v lor (bit (at + k) lsl k))
;;

let is_compute i r = record_field i r Layout.Compact.(hdr_bits - 7) 2 = Layout.Policy.compute

(** The records of a context: first, main records, the one after its last. *)
let part_of (i : image) c =
  let base, main = if c = 1 then base_b i, main_b i else 0, main_a i in
  base, main, region_end i ~base ~main
;;

(** The pins that a context's spec releases somewhere, from the image ([Spec.releases]). *)
let releases_of (i : image) c =
  let base, main, stop = part_of i c in
  let codes r at = List.fold (List.range 0 8) ~init:0 ~f:(fun m p -> if record_field i r (at + (2 * p)) 2 = 3 then m lor (1 lsl p) else m) in
  List.fold (List.range base stop) ~init:0 ~f:(fun m r ->
    let main_record = r < base + main in
    let edges = if main_record && is_compute i r then [] else [ 0; 1 ] in
    m
    lor (if main_record then codes r 0 else 0)
    lor List.fold edges ~init:0 ~f:(fun m k -> m lor codes r Layout.Compact.(edge_lsb k + 62)))
;;

(** Whether a context's spec writes the wires. *)
let writes_wires (i : image) c =
  let base, main, _ = part_of i c in
  List.exists (List.range base (base + main)) ~f:(fun r ->
    is_compute i r
    && (let ops = List.map (List.range 0 Layout.Compute.operations) ~f:(fun k -> record_field i r (Layout.Compute.op_lsb k) Layout.Compute.op_bits) in
        let last = List.findi ops ~f:(fun _ o -> o lsr 23 = 1) |> Option.value_map ~default:(Layout.Compute.operations - 1) ~f:fst in
        List.exists (List.take ops (last + 1)) ~f:(fun o -> o land 7 <> Layout.Compute.Op.cmp && (o lsr 4) land 7 = Layout.Compute.dst_wires)))
;;

(** F3.2 and F3.5: what to tell the user at a start. *)
let pins_warnings (i : image) p ~trace =
  let cs = if contexts i = 2 then [ 0; 1 ] else [ 0 ] in
  let who c = if contexts i = 2 then (if c = 1 then "B: " else "A: ") else "" in
  List.concat_map (outputs p) ~f:(fun (u, c, pin) ->
    if List.mem cs c ~equal:Int.equal && (releases_of i c lsr pin) land 1 = 1
    then [ Printf.sprintf "%sthe spec releases pin %d, and uo[%d] shows it: a released pin is 1 there" (who c) pin u ]
    else [])
  @ List.concat_map cs ~f:(fun c ->
    let alt = if c = 1 then p.alt_b else p.alt_a in
    if trace && (alt <> 0 || writes_wires i c)
    then [ Printf.sprintf "%sthe trace records uio only: it does not show the ui inputs, the outputs uo and the wires that this spec uses" (who c) ]
    else [])
;;

(** Check, write, verify. [Ok ()] only when the chip reports [image_valid] after the
    sweep; [polls] bounds the wait for [verify_busy] to clear. *)
let load ?(polls = 1000) transport (i : image) =
  match Result.bind (check i (read_chip transport)) ~f:(fun () -> check_mode i ~dual:(read_dual transport)) with
  | Error _ as e -> e
  | Ok () ->
    List.iter (frames i) ~f:(fun f -> ignore (transport f : int list));
    if contexts i = 2
    then (
      (* B's stress mode, bits 3:2; A's goes with START_LOC *)
      let two = List.hd_exn (read_csr transport 0x50 1) in
      ignore (transport [ Host_spi.Space.csr; 0; 0x50; two land 0xF3 lor (snd (stress i) lsl 2) ] : int list));
    let rec wait k =
      let s = List.hd_exn (read_csr transport 0x13 1) in
      if s land 0x40 = 0 then Some s else if k = 0 then None else wait (k - 1)
    in
    (match wait polls with
     | None -> Error "verify did not finish"
     | Some s when s land 0x80 = 0 -> Error "image_valid is 0 after verify: the store does not match the image"
     | Some _ -> Ok ())
;;

(** CONFIG {role, cover_en, rx_to_tx}, START_LOC with the stress mode in bits 7:6, RECOVER_LOC, then the start pulse. *)
let start ?(stress = 0) ?(loc = 0) ?(recover = 0) ?(role = Layout.Role.drive) ?(cover = false) ?(bridge = false) transport =
  ignore
    (transport
       [ Host_spi.Space.csr; 0; 1; role lor (if cover then 4 else 0) lor (if bridge then 8 else 0); loc lor (stress lsl 6); recover ]
     : int list);
  ignore (transport [ Host_spi.Space.csr; 0; 0; 0x01 ] : int list)
;;

(** Rule 9a: what to tell the user when a spec starts in the Check role though it changes pins that it does not read back. *)
let blind_warnings (i : image) ~role ~role_b =
  let one bit who r =
    if r = Layout.Role.check && List.nth_exn i.header 14 land bit <> 0
    then [ Printf.sprintf "%sin the Check role this spec does not check every pin it changes: it goes on by its own timers there (compile it to see where)" who ]
    else []
  in
  if contexts i = 2 then one 0x20 "A: " role @ one 0x40 "B: " role_b else one 0x20 "" role
;;

(** [start] behind the checks of rules 24, 24a and 24c and of F3; B starts and recovers at the image's own first location. *)
let start_checked ?(warn = fun s -> Stdio.eprintf "warning: %s\n%!" s) ?loc ?recover ?(role = Layout.Role.drive) ?cover ?bridge ?lanes ~packet_lanes transport (i : image) =
  let open Result.Let_syntax in
  let%bind () = check_spacing i ~packet_lanes in
  let%bind () = check_mode i ~dual:(read_dual transport) in
  let%bind () = check_entry i ~packet_lanes ~start:(Option.value loc ~default:0) ~recover:(Option.value recover ~default:0) () in
  let%bind () = if contexts i = 2 then check_entry i ~packet_lanes ~b:true ~start:0 ~recover:0 () else Ok () in
  let pins = read_pins transport in
  let%bind () = check_pins ?lanes transport pins in
  Ok ()
  |> Result.map ~f:(fun () ->
    List.iter (pins_warnings i pins ~trace:(List.hd_exn (read_csr transport 0x2D 1) land 0x20 <> 0)) ~f:warn;
    if contexts i = 2 then ignore (transport [ Host_spi.Space.csr; 0; 0x53; 0; 0 ] : int list);
    List.iter (blind_warnings i ~role ~role_b:(List.hd_exn (read_csr transport 0x50 1) land 3)) ~f:warn;
    start ~stress:(fst (stress i)) ?loc ?recover ~role ?cover ?bridge transport)
;;

(** Packet regions (ENGINE.md, Packet mode): [(lane, start, len)] byte regions of the
    store. Each must lie above the spec region and inside the store, be non-empty, and
    not overlap another. Checked before anything is written; then each lane's bytes
    24..27 (pkt_start, pkt_len, pkt_en) are written (lane space, lane l at 32 l). The
    lanes must not be Armed or Run (a lane-CSR write then is dropped, host_err). *)
let packet_regions ~records regions =
  let spec_end = records * record_bytes
  and top = max_records * record_bytes in
  let bad =
    List.find_map regions ~f:(fun (l, start, len) ->
      if l < 0 || l > 1
      then Some (Printf.sprintf "lane %d: no such lane" l)
      else if len < 1
      then Some (Printf.sprintf "lane %d: empty region" l)
      else if start < spec_end
      then Some (Printf.sprintf "lane %d: region starts at %d, inside the spec region (ends at %d)" l start spec_end)
      else if start + len > top
      then Some (Printf.sprintf "lane %d: region ends at %d, past the store (%d)" l (start + len) top)
      else None)
  in
  let overlap () =
    List.find_map regions ~f:(fun (l, s, n) ->
      List.find_map regions ~f:(fun (l', s', n') ->
        if l < l' && s < s' + n' && s' < s + n
        then Some (Printf.sprintf "lanes %d and %d: regions overlap" l l')
        else if l = l' && (s <> s' || n <> n')
        then Some (Printf.sprintf "lane %d: two regions" l)
        else None))
  in
  match bad with
  | Some e -> Error e
  | None -> (match overlap () with Some e -> Error e | None -> Ok ())
;;

(** Two packet lanes: from 20 clocks per byte on the host waits at most 25 clocks for the store, 29 with two contexts; from 18 down it can wait for ever
    (ENGINE.md, F1.10; formal/port). *)
let min_byte_clocks = 20

(** [byte_clocks]: (lane, the fewest chip clocks one of its bytes takes). Asked for when both lanes are in packet mode: the chip cannot tell the speed of an outside clock. *)
let packet_speed ~byte_clocks regions =
  match List.dedup_and_sort (List.map regions ~f:(fun (l, _, _) -> l)) ~compare:Int.compare with
  | [ _; _ ] as lanes ->
    List.find_map lanes ~f:(fun l ->
      match List.Assoc.find byte_clocks l ~equal:Int.equal with
      | None -> Some (Printf.sprintf "two packet lanes: the clocks per byte of lane %d are not given" l)
      | Some c when c < min_byte_clocks ->
        Some (Printf.sprintf "two packet lanes, and a byte on lane %d takes %d clocks: below %d the host can be kept out of the store for ever" l c min_byte_clocks)
      | Some _ -> None)
    |> (function Some e -> Error e | None -> Ok ())
  | _ -> Ok ()
;;

let set_packet_regions ?(byte_clocks = []) transport ~records regions =
  match Result.bind (packet_regions ~records regions) ~f:(fun () -> packet_speed ~byte_clocks regions) with
  | Error _ as e -> e
  | Ok () ->
    List.iter regions ~f:(fun (l, start, len) ->
      ignore
        (transport
           [ Host_spi.Space.lanes; 0; (32 * l) + 24; start land 0xFF; start lsr 8; len land 0xFF
           ; (len lsr 8) lor 0x80 ]
         : int list));
    Ok ()
;;

(** The data table (ENGINE.md, Data table, rules 2 and 3): [size] bytes from [base], beside the packet regions [regions]. *)
let table_region ~records ~regions ~base ~size =
  let spec_end = records * record_bytes
  and top = max_records * record_bytes in
  if size < 16 || size > 2048 || not (Int.is_pow2 size)
  then Error (Printf.sprintf "table: %d bytes, not a power of two from 16 to 2048" size)
  else if base < 0 || base % size <> 0
  then Error (Printf.sprintf "table: base %d is not a multiple of its size %d" base size)
  else if base < spec_end
  then Error (Printf.sprintf "table: starts at %d, inside the spec region (ends at %d)" base spec_end)
  else if base + size > top
  then Error (Printf.sprintf "table: ends at %d, past the store (%d)" (base + size) top)
  else (
    match List.find regions ~f:(fun (_, s, n) -> base < s + n && s < base + size) with
    | Some (l, _, _) -> Error (Printf.sprintf "table: overlaps lane %d's packet region" l)
    | None -> Ok ())
;;

(** Check, write the bytes, read them back and compare (the image CRC does not cover them), then set the table's registers. Only while Idle. *)
let load_table ?(regions = []) ?(ro = false) transport ~records ~base ~size bytes =
  match table_region ~records ~regions ~base ~size with
  | Error _ as e -> e
  | Ok () when List.length bytes > size -> Error (Printf.sprintf "table: %d bytes given for a table of %d" (List.length bytes) size)
  | Ok () ->
    let n = List.length bytes in
    let at rw = [ rw lor Host_spi.Space.pkt; base lsr 8; base land 0xFF ] in
    if n > 0 then ignore (transport (at 0 @ bytes) : int list);
    let back = if n = 0 then [] else List.drop (transport (at 0x80 @ List.init (n + 1) ~f:(fun _ -> 0))) 4 in
    if not (List.equal Int.equal back bytes)
    then Error "table: read back differs from what was written"
    else (
      ignore (transport [ Host_spi.Space.csr; 0; 0x48; base lsr 4; 0x80 lor (if ro then 0x40 else 0) lor Int.floor_log2 size ] : int list);
      Ok ())
;;

(** The table off, as after reset. *)
let table_off transport = ignore (transport [ Host_spi.Space.csr; 0; 0x49; 0 ] : int list)
