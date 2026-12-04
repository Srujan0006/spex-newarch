(* IEEE 802.3 10BASE-T, written from the standard and the RFCs, not from the lane or the
   spec (CLAUDE.md, independence): this module is the test oracle for Protocols.eth10_tx.

   - FCS [Memory: 802.3 clause 3.2.9]: CRC-32, generator 0x04C11DB7, over destination
     address to the end of the data in transmission order, register preset to all ones,
     remainder complemented. Computed here in the reflected form (each octet LSB first,
     as 802.3 transmits it): poly 0xEDB88320, the FCS octets are the result's bytes, low
     byte first.
   - Frame [Memory: clause 3]: preamble 7 x 0x55, SFD 0xD5, destination (6), source (6),
     type (2), data padded to 46 octets, FCS (4); 64 to 1518 octets without the preamble.
   - Manchester [Memory: clause 7.3.1.1]: each bit cell carries the complement of the bit
     in its first half and the bit in its second; on TD a 1 is positive (TD+ above TD-)
     in the second half. 10 Mb/s: a cell is 100 ns.
   - Link test pulse [Memory: clause 14.2.1.1]: one positive pulse of about 100 ns every
     16 +- 8 ms of idle.
   - TP_IDL [Memory: clause 14.3.1.2.1]: after the last bit the line stays positive for at
     least 250 ns, then idles at zero.
   - ARP [Source: RFC 826]; IPv4 header and checksum [Source: RFC 791]; ICMP echo
     [Source: RFC 792]. *)

open! Base

(* ---- frames ---- *)

let crc32 bytes =
  List.fold bytes ~init:0xFFFF_FFFF ~f:(fun c byte ->
    let c = ref (c lxor byte) in
    for _ = 1 to 8 do
      c := if !c land 1 = 1 then (!c lsr 1) lxor 0xEDB8_8320 else !c lsr 1
    done;
    !c)
  lxor 0xFFFF_FFFF
;;

let le32 v = List.init 4 ~f:(fun i -> (v lsr (8 * i)) land 0xFF)
let be16 v = [ (v lsr 8) land 0xFF; v land 0xFF ]
let fcs frame = le32 (crc32 frame)
let preamble = List.init 7 ~f:(fun _ -> 0x55) @ [ 0xD5 ]
let broadcast = List.init 6 ~f:(fun _ -> 0xFF)

(** Destination to data, data padded to 46 octets; no FCS. *)
let frame ~dst ~src ~ethertype payload =
  let pad = max 0 (46 - List.length payload) in
  dst @ src @ be16 ethertype @ payload @ List.init pad ~f:(fun _ -> 0)
;;

let ethertype_arp = 0x0806
let ethertype_ipv4 = 0x0800

(* RFC 826: hardware Ethernet (1), protocol IPv4, lengths 6 and 4, opcode 1 request, 2 reply *)
let arp ~op ~sha ~spa ~tha ~tpa = be16 1 @ be16 0x0800 @ [ 6; 4 ] @ be16 op @ sha @ spa @ tha @ tpa

let arp_request ~sha ~spa ~tpa =
  frame ~dst:broadcast ~src:sha ~ethertype:ethertype_arp (arp ~op:1 ~sha ~spa ~tha:(List.init 6 ~f:(fun _ -> 0)) ~tpa)
;;

let arp_reply ~sha ~spa ~tha ~tpa =
  frame ~dst:tha ~src:sha ~ethertype:ethertype_arp (arp ~op:2 ~sha ~spa ~tha ~tpa)
;;

(* RFC 791 / 792: the internet checksum, one's complement of the one's complement sum *)
let inet_checksum bytes =
  let bytes = if List.length bytes % 2 = 1 then bytes @ [ 0 ] else bytes in
  let rec sum acc = function
    | a :: b :: rest -> sum (acc + ((a lsl 8) lor b)) rest
    | _ -> acc
  in
  let s = ref (sum 0 bytes) in
  while !s > 0xFFFF do
    s := (!s land 0xFFFF) + (!s lsr 16)
  done;
  lnot !s land 0xFFFF
;;

let ipv4 ~src ~dst ~proto ~id payload =
  let total = 20 + List.length payload in
  let hdr cks =
    [ 0x45; 0 ] @ be16 total @ be16 id @ [ 0x40; 0 ] @ [ 64; proto ] @ be16 cks @ src @ dst
  in
  hdr (inet_checksum (hdr 0)) @ payload
;;

let icmp_echo ~reply ~id ~seq data =
  let msg cks = [ (if reply then 0 else 8); 0 ] @ be16 cks @ be16 id @ be16 seq @ data in
  msg (inet_checksum (msg 0))
;;

let ping ~reply ~src_mac ~dst_mac ~src_ip ~dst_ip ~id ~seq data =
  frame ~dst:dst_mac ~src:src_mac ~ethertype:ethertype_ipv4
    (ipv4 ~src:src_ip ~dst:dst_ip ~proto:1 ~id (icmp_echo ~reply ~id ~seq data))
;;

(** A one-line reading of a frame (destination to data): what a receiver's stack sees. *)
let describe f =
  let a = Array.of_list f in
  let n = Array.length a in
  let sub p l = Array.to_list (Array.sub a ~pos:p ~len:l) in
  let mac p = String.concat ~sep:":" (List.map (sub p 6) ~f:(Printf.sprintf "%02x")) in
  let ip p = String.concat ~sep:"." (List.map (sub p 4) ~f:Int.to_string) in
  let u16 p = (a.(p) lsl 8) lor a.(p + 1) in
  if n < 14
  then "runt"
  else (
    let head = Printf.sprintf "%s > %s" (mac 6) (mac 0) in
    match u16 12 with
    | 0x0806 when n >= 42 ->
      let op = u16 20 in
      Printf.sprintf "%s ARP %s %s (%s) asks/tells %s (%s)" head
        (match op with 1 -> "request" | 2 -> "reply" | _ -> "op?")
        (ip 28) (mac 22) (ip 38) (mac 32)
    | 0x0800 when n >= 34 ->
      let ihl = 4 * (a.(14) land 0xF) in
      let hdr_ok = inet_checksum (sub 14 ihl) = 0 in
      let total = u16 16 in
      let p = 14 + ihl in
      if a.(23) = 1 && n >= p + 8
      then (
        let icmp = sub p (total - ihl) in
        Printf.sprintf "%s IPv4 %s > %s (hdr cks %s) ICMP echo %s id %d seq %d, %d data bytes (cks %s)"
          head (ip 26) (ip 30) (if hdr_ok then "ok" else "BAD")
          (match a.(p) with 8 -> "request" | 0 -> "reply" | _ -> "type?")
          (u16 (p + 4)) (u16 (p + 6)) (total - ihl - 8)
          (if inet_checksum icmp = 0 then "ok" else "BAD"))
      else Printf.sprintf "%s IPv4 proto %d" head a.(23)
    | t -> Printf.sprintf "%s type %04x, %d bytes" head t (n - 14))
;;

(* ---- the line ---- *)

(** Differential level of TD+ / TD-: 1 positive, -1 negative, 0 zero (both low, or both
    high: TD+ = TD- is no differential voltage either). *)
let level (p, n) =
  match p, n with
  | 1, 0 -> 1
  | 0, 1 -> -1
  | _ -> 0
;;

type event =
  | Pulse of { at : int; width : int; level : int } (** a lone pulse (cycles) *)
  | Frame of
      { at : int
      ; pre : int (** cycles of positive level before the first cell *)
      ; preamble_bits : int (** alternating bits before the SFD's final 11 *)
      ; bytes : int list (** after the SFD: frame and FCS *)
      ; extra_bits : int (** bits after the last whole octet *)
      ; fcs_ok : bool
      ; idl : int (** cycles of positive level after the last bit *)
      ; tail_ok : bool (** after the last cell: one positive run, then idle *)
      }

(** Decode the line, one sample per cycle, [half] cycles per Manchester half. *)
let decode ?(half = 2) samples =
  let lv = Array.of_list (List.map samples ~f:level) in
  let n = Array.length lv in
  let events = ref [] in
  let i = ref 0 in
  while !i < n do
    if lv.(!i) = 0
    then Int.incr i
    else (
      (* an activity segment: until the line is back at 0 for more than 2 cells *)
      let s = !i in
      let j = ref s in
      let quiet = ref 0 in
      while !j < n && !quiet <= 8 * half do
        if lv.(!j) = 0 then Int.incr quiet else quiet := 0;
        Int.incr j
      done;
      let e = !j - !quiet in
      let seg = Array.sub lv ~pos:s ~len:(e - s) in
      let len = Array.length seg in
      if Array.for_all seg ~f:(fun x -> x = seg.(0)) && len <= 4 * half
      then events := Pulse { at = s; width = len; level = seg.(0) } :: !events
      else (
        (* leading positive level, then cells from the first negative sample *)
        let pre = ref 0 in
        while !pre < len && seg.(!pre) = 1 do
          Int.incr pre
        done;
        let cell = 2 * half in
        let bits = ref [] in
        let k = ref !pre in
        let valid = ref true in
        while !valid && !k + cell <= len do
          let h1 = Array.sub seg ~pos:!k ~len:half and h2 = Array.sub seg ~pos:(!k + half) ~len:half in
          let const h = Array.for_all h ~f:(fun x -> x = h.(0)) in
          if const h1 && const h2 && h1.(0) = - h2.(0) && abs h1.(0) = 1
          then (
            bits := (if h2.(0) = 1 then 1 else 0) :: !bits;
            k := !k + cell)
          else valid := false
        done;
        let bits = List.rev !bits in
        (* the tail: from the last positive transition at or before the end of the cells *)
        let last = !k in
        let r = ref last in
        while !r > !pre && seg.(!r - 1) = 1 do
          Int.decr r
        done;
        let t = ref last in
        while !t < len && seg.(!t) = 1 do
          Int.incr t
        done;
        let tail_ok = !t = len in
        let idl = !t - !r in
        (* preamble and SFD: the bits before the first 1 1 (the SFD's last two bits); 62 for
           a full preamble and SFD; the frame starts after the 1 1 *)
        let rec sfd idx = function
          | 1 :: 1 :: rest -> Some (idx, rest)
          | _ :: rest -> sfd (idx + 1) rest
          | [] -> None
        in
        let preamble_bits, body =
          match sfd 0 bits with
          | Some (c, rest) -> c, rest
          | None -> 0, []
        in
        let nb = List.length body / 8 in
        let bytes =
          List.init nb ~f:(fun b ->
            List.foldi (List.sub body ~pos:(8 * b) ~len:8) ~init:0 ~f:(fun i a x -> a lor (x lsl i)))
        in
        let fcs_ok =
          nb >= 4
          &&
          let fr = List.take bytes (nb - 4) and fc = List.drop bytes (nb - 4) in
          List.equal Int.equal (fcs fr) fc
        in
        events
        := Frame
             { at = s
             ; pre = !pre
             ; preamble_bits
             ; bytes
             ; extra_bits = List.length body - (8 * nb)
             ; fcs_ok
             ; idl
             ; tail_ok
             }
           :: !events);
      i := e)
  done;
  List.rev !events
;;

(* ---- a transmitter's line and a host's deframing, for the receive tests ---- *)

(** The Manchester line for [bytes] (preamble to FCS), one level per half bit, 1 positive:
    each bit is its complement then itself, octets LSB first [Memory: clause 7.3.1.1]. *)
let manchester_halves bytes =
  List.concat_map bytes ~f:(fun byte ->
    List.concat_map (List.init 8 ~f:(fun i -> (byte lsr i) land 1)) ~f:(fun b -> [ 1 - b; b ]))
;;

type deframed =
  { lead_bits : int (** received bits before the SFD's final 1 1 *)
  ; octets : int list (** after the SFD, whole octets: frame and FCS *)
  ; tail_bits : int (** bits after the last whole octet *)
  ; ok : bool (** FCS good and at least 64 octets *)
  }

(** What a host does with the bytes a receiver stored (bits in order, LSB first): find
    the SFD (the first 1 1), realign the rest into octets, check the FCS. *)
let deframe stored =
  let bits = List.concat_map stored ~f:(fun b -> List.init 8 ~f:(fun i -> (b lsr i) land 1)) in
  let rec sfd idx = function
    | 1 :: 1 :: rest -> Some (idx, rest)
    | _ :: rest -> sfd (idx + 1) rest
    | [] -> None
  in
  match sfd 0 bits with
  | None -> { lead_bits = List.length bits; octets = []; tail_bits = 0; ok = false }
  | Some (lead, rest) ->
    let n = List.length rest / 8 in
    let octets =
      List.init n ~f:(fun k ->
        List.foldi (List.sub rest ~pos:(8 * k) ~len:8) ~init:0 ~f:(fun i a x -> a lor (x lsl i)))
    in
    let ok =
      n >= 64
      && List.equal Int.equal (fcs (List.take octets (n - 4))) (List.drop octets (n - 4))
    in
    { lead_bits = lead; octets; tail_bits = List.length rest - (8 * n); ok }
;;
