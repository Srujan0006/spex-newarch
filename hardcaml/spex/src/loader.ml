(** Host loader (ENGINE.md, Image validation and Packet mode): a spec becomes an image
    file (header, the spec region: [spec_locs] locations, CRC-32), the image is checked
    against the chip's read-only CSRs and against its own CRC before anything is written,
    then it goes to the chip as SPI frames (stop, SPEC_LOCS, one frame per spec location,
    [crc_expect], [verify]); the load succeeds only when the chip reports [image_valid]
    after the sweep (which covers the spec region only), and [start] follows it. The
    store above the spec region is the packet area: the loader leaves it alone.

    Image file, format version 3 (since the end of version 2's group 1; the frozen chip has 2) (all little-endian):
    - bytes 0..3 "SPEX"; 4 format version; 5 the chip's locations; 6 caps required
      {lanes 7:4, edges per location 3:0}; 7 record bits / 16; 8..11 CRC-32 of the spec
      region; 12 spec_locs (1..locations); 13 bit 0: tested with
      fetch-ahead ([Fetch_ahead.tested]; 0 in images written before 2026-12-17); 14..15 zero;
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

let crc32 = Fetch_ahead.crc32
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
let of_spec ?rx_lanes ?spec_locs (t : Spec.t) =
  let spec_locs = Option.value spec_locs ~default:(max 1 (List.length t.locs)) in
  let words = Spec.store_image ?rx_lanes ~spec_locs t in
  let store =
    Array.to_list words
    |> List.concat_map ~f:(fun w ->
      List.init 16 ~f:(fun k -> Hardcaml.Bits.to_int (Hardcaml.Bits.select w ((8 * k) + 7) (8 * k))))
  in
  let header =
    magic
    @ [ Host_spi.format_version
      ; Layout.num_locs
      ; (lanes_needed t lsl 4) lor Layout.num_edges
      ; Layout.record_bits / 16
      ]
    @ le32 (crc32 store)
    @ [ spec_locs; Bool.to_int (Spec.fetch_ahead_tested t); 0; 0 ]
  in
  { header; store }
;;

let to_bytes i = i.header @ i.store

let spec_locs (i : image) = List.nth_exn i.header 12
let fetch_ahead_tested (i : image) = List.nth_exn i.header 13 land 1 = 1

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
  else Ok ()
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

let config2 = 0x2D
let fetch_ahead_bit = 2

let write_config2 transport v = ignore (transport [ Host_spi.Space.csr; 0; config2; v ] : int list)
let read_config2 transport = List.hd_exn (read_csr transport config2 1)

(** Turn fetch-ahead on or off for the loaded image [i]. Turning it on is refused, with
    nothing written, if the chip's store was verified against another image or [i] was not
    tested with it ([untested:true] skips that last check, for testing a new spec), and fails
    on a chip without fetch-ahead (the bit reads back 0). *)
let set_fetch_ahead ?(untested = false) transport (i : image) on =
  let c = read_config2 transport in
  if not on
  then (
    write_config2 transport (c land lnot fetch_ahead_bit);
    Ok ())
  else if not (List.equal Int.equal (read_csr transport 0x18 4) (List.sub i.header ~pos:8 ~len:4))
  then Error "fetch-ahead: this image is not the one loaded"
  else if not (fetch_ahead_tested i || untested)
  then Error "fetch-ahead: this image was not tested with it"
  else (
    write_config2 transport (c lor fetch_ahead_bit);
    if read_config2 transport land fetch_ahead_bit = 0 then Error "this chip has no fetch-ahead" else Ok ())
;;

(** Check, write, verify. Fetch-ahead left on by an earlier spec is turned off first. [Ok ()] only when the chip reports [image_valid] after the
    sweep; [polls] bounds the wait for [verify_busy] to clear. *)
let load ?(polls = 1000) transport (i : image) =
  match check i (read_chip transport) with
  | Error _ as e -> e
  | Ok () ->
    let c = read_config2 transport in
    if c land fetch_ahead_bit <> 0 then write_config2 transport (c land lnot fetch_ahead_bit);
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
