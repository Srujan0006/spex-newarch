(** Host loader (ENGINE.md, Image validation and Packet mode): a spec becomes an image
    file (header, the spec region: [spec_locs] locations, CRC-32), the image is checked
    against the chip's read-only CSRs and against its own CRC before anything is written,
    then it goes to the chip as SPI frames (stop, SPEC_LOCS, one frame per spec location,
    [crc_expect], [verify]); the load succeeds only when the chip reports [image_valid]
    after the sweep (which covers the spec region only), and [start] follows it. The
    store above the spec region is the packet area: the loader leaves it alone.

    Image file, format version 4 (version 3 of the chip: byte 14; 3 since the end of version 2's group 1; the frozen chip has 2) (all little-endian):
    - bytes 0..3 "SPEX"; 4 format version; 5 the chip's locations; 6 caps required
      {lanes 7:4, edges per location 3:0}; 7 record bits / 16; 8..11 CRC-32 of the spec
      region; 12 spec_locs (1..locations); 13 for how many contexts it was
      compiled, 1 or 2 (ENGINE.md, Two contexts, rule 24a; 0 = not marked, refused); 15 the first location of context B, 0 with one context; 14 the data table's spacing (ENGINE.md, Data table, rule 24): bits 1:0 0 no table
      operation, else 1 + the most packet lanes the spec is safe for; bit 4 the distance rule, 0 one context, 1 two; bit 5 the spec (A's, with two) changes a pin
      that no edge of it confirms, so in the Check role it does not check that pin ([Spec.unconfirmed]); bit 6 the same for B's; bit 7 0;
    - bytes 16.. the spec region: [spec_locs * beats] words of 16 bytes, in address order,
      byte 0 = bits 7:0 (the order the chip's sweep feeds its CRC), zero records after
      the spec's own locations.

    The chip side goes through [transport], which sends one CS_n-low frame and returns
    the MISO bytes, so the same code drives the simulated host (test/spi_host.ml) and,
    later, a cocotb harness or a board. *)

open! Base

let magic = [ 0x53; 0x50; 0x45; 0x58 ] (* "SPEX" *)
let header_len = 16
let loc_bytes = Layout.beats * 16

type image =
  { header : int list (** [header_len] bytes *)
  ; store : int list (** [spec_locs * loc_bytes] bytes *)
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

(** [spec_locs] defaults to the spec's own location count (at least 1); a spec with more
    locations than [spec_locs] is refused by the compiler. *)
let of_spec ?rx_lanes ?spec_locs ?host ?(contexts = 1) ?(start_b = 0) (t : Spec.t) =
  let spec_locs = Option.value spec_locs ~default:(max 1 (List.length t.locs)) in
  let words = Spec.store_image ?rx_lanes ?host ~contexts ~spec_locs t in
  let store =
    Array.to_list words
    |> List.concat_map ~f:(fun w ->
      List.init 16 ~f:(fun k -> Hardcaml.Bits.to_int (Hardcaml.Bits.select w ((8 * k) + 7) (8 * k))))
  in
  let blind =
    let of_part locs v = if List.is_empty (Spec.unconfirmed { t with locs }) then 0 else v in
    if contexts = 2 then (let a, b = List.split_n t.locs start_b in of_part a 0x20 lor of_part b 0x40) else of_part t.locs 0x20
  in
  let header =
    magic
    @ [ Host_spi.format_version
      ; Layout.num_locs
      ; (lanes_needed t lsl 4) lor Layout.num_edges
      ; Layout.record_bits / 16
      ]
    @ le32 (crc32 store)
    @ [ spec_locs; contexts; Spec.table_level ~contexts t lor (if contexts = 2 then 0x10 else 0) lor blind; start_b ]
  in
  { header; store }
;;

let to_bytes i = i.header @ i.store

let spec_locs (i : image) = List.nth_exn i.header 12

(** Header byte 14: the most lanes that may run in packet mode with this spec (2 if it has no table operation). *)
let max_packet_lanes (i : image) = match List.nth_exn i.header 14 land 3 with 0 -> 2 | n -> n - 1

(** Header byte 13: compiled for one context or for two. *)
let contexts (i : image) = List.nth_exn i.header 13

(** The first location of context B. *)
let start_b (i : image) = List.nth_exn i.header 15

let uses_table (i : image) = List.nth_exn i.header 14 land 3 <> 0

(** Rule 24's check, made before a start and before a lane goes into packet mode: [packet_lanes] = how many would then be on. *)
let check_spacing (i : image) ~packet_lanes =
  if packet_lanes > max_packet_lanes i
  then
    Error
      (Printf.sprintf "the spec's table operations are safe with at most %d packet lanes, %d would be on" (max_packet_lanes i) packet_lanes)
  else Ok ()
;;

let of_bytes b =
  if List.length b < header_len
  then Error "image shorter than its header"
  else (
    let i = { header = List.take b header_len; store = List.drop b header_len } in
    if List.length i.store <> spec_locs i * loc_bytes
    then
      Error
        (Printf.sprintf "image is %d bytes, expected %d" (List.length b)
           (header_len + (spec_locs i * loc_bytes)))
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

(** Two contexts: an edge that leads from one context's locations into the other's, as (location, edge, target). Both contexts could
    then be at one location, where the chip can record a coverage time that is too large (BUGS 62): the loader refuses the image. *)
let crossing (i : image) =
  let start_b = List.nth_exn i.header 15 in
  let store = Array.of_list i.store in
  let field loc lsb width =
    let v = ref 0 in
    for k = width - 1 downto 0 do
      let b = lsb + k in
      v := (2 * !v) + ((store.((loc * loc_bytes) + (b / 8)) lsr (b % 8)) land 1)
    done;
    !v
  in
  let open Layout in
  List.concat_map (List.range 0 (Array.length store / loc_bytes)) ~f:(fun loc ->
    List.filter_map (List.range 0 num_edges) ~f:(fun k ->
      (* the edge's last seven bits: target 6, valid 1 *)
      let at = header_bits + (edge_bits * (k + 1)) - 7 in
      let target = field loc at 6 in
      if field loc (at + 6) 1 = 1 && not (Bool.equal (loc < start_b) (target < start_b)) then Some (loc, k, target) else None))
;;

(** Every check that needs no write: the file's own CRC, the magic, and the header
    against the chip. *)
let check (i : image) (c : chip) =
  let h = Array.of_list i.header in
  let crc = of_le (List.sub i.header ~pos:8 ~len:4) in
  let need_lanes = h.(6) lsr 4
  and edges = h.(6) land 0xF in
  if List.length i.header <> header_len || List.length i.store <> h.(12) * loc_bytes
  then Error "image has the wrong size"
  else if not (List.equal Int.equal (List.take i.header 4) magic)
  then Error "not a SPEX image (magic)"
  else if crc32 i.store <> crc
  then Error (Printf.sprintf "image CRC %08x does not match its header %08x" (crc32 i.store) crc)
  else if h.(4) <> c.format_version
  then Error (Printf.sprintf "format version %d, chip has %d" h.(4) c.format_version)
  else if h.(5) <> c.locations
  then Error (Printf.sprintf "%d locations, chip has %d" h.(5) c.locations)
  else if h.(12) < 1 || h.(12) > c.locations
  then Error (Printf.sprintf "spec_locs %d outside 1..%d" h.(12) c.locations)
  else if edges <> c.edges || h.(7) <> c.record16
  then Error "record layout differs from the chip's"
  else if need_lanes > c.lanes
  then Error (Printf.sprintf "needs %d lanes, chip has %d" need_lanes c.lanes)
  else if h.(14) land lnot 0x73 <> 0 || (h.(14) land 0x40 <> 0 && h.(13) <> 2)
  then Error (Printf.sprintf "header byte 14 is 0x%02x: a rule this loader does not know" h.(14))
  else if h.(13) <> 1 && h.(13) <> 2
  then Error (Printf.sprintf "header byte 13 is %d: the image does not say for how many contexts it was compiled" h.(13))
  else if not (Bool.equal (h.(14) land 0x10 <> 0) (h.(13) = 2)) || (if h.(13) = 2 then h.(15) < 1 || h.(15) >= h.(12) else h.(15) <> 0)
  then Error (Printf.sprintf "header bytes 13 to 15 do not agree: %d contexts, table rule 0x%02x, context B from %d" h.(13) h.(14) h.(15))
  else (
    match if h.(13) = 2 then crossing i else [] with
    | (l, k, t) :: _ ->
      Error (Printf.sprintf "contexts A and B overlap: edge %d of location %d leads to %d, and B begins at %d" k l t h.(15))
    | [] -> Ok ())
;;

(** The write frames, in order: stop, SPEC_LOCS (CSR 0x1E; taken while Idle, clears
    image_valid), the spec region (one frame per location: header {space 1, address
    loc << 6} and 64 bytes), [crc_expect], [verify]. *)
let frames (i : image) =
  let rec chunks l = if List.is_empty l then [] else List.take l 64 :: chunks (List.drop l 64) in
  ([ [ Host_spi.Space.csr; 0; 0; 0x02 ]; [ Host_spi.Space.csr; 0; 0x1E; spec_locs i ] ]
   @ List.mapi (chunks i.store) ~f:(fun loc bytes ->
     [ Host_spi.Space.records; (loc lsl 6) lsr 8; (loc lsl 6) land 0xFF ] @ bytes))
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

(** Check, write, verify. [Ok ()] only when the chip reports [image_valid] after the
    sweep; [polls] bounds the wait for [verify_busy] to clear. *)
let load ?(polls = 1000) transport (i : image) =
  match Result.bind (check i (read_chip transport)) ~f:(fun () -> check_mode i ~dual:(read_dual transport)) with
  | Error _ as e -> e
  | Ok () ->
    List.iter (frames i) ~f:(fun f -> ignore (transport f : int list));
    let rec wait k =
      let s = List.hd_exn (read_csr transport 0x13 1) in
      if s land 0x40 = 0 then Some s else if k = 0 then None else wait (k - 1)
    in
    (match wait polls with
     | None -> Error "verify did not finish"
     | Some s when s land 0x80 = 0 -> Error "image_valid is 0 after verify: the store does not match the image"
     | Some _ -> Ok ())
;;

(** CONFIG {role, cover_en, rx_to_tx}, START_LOC, RECOVER_LOC, then the start pulse. *)
let start ?(loc = 0) ?(recover = 0) ?(role = Layout.Role.drive) ?(cover = false) ?(bridge = false) transport =
  ignore
    (transport
       [ Host_spi.Space.csr; 0; 1; role lor (if cover then 4 else 0) lor (if bridge then 8 else 0); loc; recover ]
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

(** [start] behind rule 24's and rule 24a's checks; B starts and recovers at the image's own first location. *)
let start_checked ?(warn = fun s -> Stdio.eprintf "warning: %s\n%!" s) ?loc ?recover ?(role = Layout.Role.drive) ?cover ?bridge ~packet_lanes transport (i : image) =
  let of_a what l =
    match l with
    | Some l when contexts i = 2 && l >= start_b i ->
      Error (Printf.sprintf "contexts A and B overlap: A's %s location is %d, and B begins at %d" what l (start_b i))
    | _ -> Ok ()
  in
  Result.bind (check_spacing i ~packet_lanes) ~f:(fun () -> check_mode i ~dual:(read_dual transport))
  |> Result.bind ~f:(fun () -> of_a "start" loc)
  |> Result.bind ~f:(fun () -> of_a "recovery" recover)
  |> Result.map ~f:(fun () ->
    if contexts i = 2 then ignore (transport [ Host_spi.Space.csr; 0; 0x53; start_b i; start_b i ] : int list);
    List.iter (blind_warnings i ~role ~role_b:(List.hd_exn (read_csr transport 0x50 1) land 3)) ~f:warn;
    start ?loc ?recover ~role ?cover ?bridge transport)
;;

(** Packet regions (ENGINE.md, Packet mode): [(lane, start, len)] byte regions of the
    store. Each must lie above the spec region and inside the store, be non-empty, and
    not overlap another. Checked before anything is written; then each lane's bytes
    24..27 (pkt_start, pkt_len, pkt_en) are written (lane space, lane l at 32 l). The
    lanes must not be Armed or Run (a lane-CSR write then is dropped, host_err). *)
let packet_regions ~spec_locs regions =
  let spec_end = spec_locs * loc_bytes
  and top = Layout.num_locs * loc_bytes in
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

let set_packet_regions transport ~spec_locs regions =
  match packet_regions ~spec_locs regions with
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
let table_region ~spec_locs ~regions ~base ~size =
  let spec_end = spec_locs * loc_bytes
  and top = Layout.num_locs * loc_bytes in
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
let load_table ?(regions = []) ?(ro = false) transport ~spec_locs ~base ~size bytes =
  match table_region ~spec_locs ~regions ~base ~size with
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
