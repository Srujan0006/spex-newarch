(** The SPEX location record: one 512-bit word per location.

    This file is the single source of truth for the encoding. The RTL ([Engine]),
    the spec compiler ([Spec]) and the reference model ([Model]) all pack and unpack
    records through these two interfaces, so field order and widths can only change
    here. [pack] puts the first field at the least significant bit.

    record[63:0]            header
    record[64+112k+111 : 64+112k]  edge k, k = 0..3 *)

open! Base
open! Hardcaml

let num_edges = 4
let num_locs = 64
let header_bits = 64
let edge_bits = 112
let record_bits = header_bits + (num_edges * edge_bits)
let beat_bits = 128
let beats = record_bits / beat_bits
let clock_bits = 16

(** Header: what happens on entry, the invariant, and what to do on a violation. *)
module Header = struct
  type 'a t =
    { drive_mask : 'a [@bits 8] (** pins whose value/OE the entry action sets *)
    ; out_val : 'a [@bits 8]
    ; out_oe : 'a [@bits 8]
    ; clk_reset : 'a [@bits 3] (** clocks reset on entry *)
    ; tx_op : 'a [@bits 2]
    ; cnt_op : 'a [@bits 2]
    ; inv_en : 'a [@bits 1] (** invariant: clock [inv_clk] <= [inv_hi] *)
    ; inv_clk : 'a [@bits 2]
    ; inv_hi : 'a [@bits 16]
    ; watch : 'a [@bits 8] (** a change on these pins that no edge takes is UNEXPECTED *)
    ; policy : 'a [@bits 2] (** on violation: 0 halt, 1 log and continue, 2 recover *)
    ; accepting : 'a [@bits 1]
    ; irq_on_entry : 'a [@bits 1]
    ; prescale : 'a [@bits 2] (** clocks count every 1, 8, 64, 512 cycles *)
    }
  [@@deriving hardcaml]
end

(** Edge: guard, actions, target. *)
module Edge = struct
  type 'a t =
    { (* guard *)
      pin_mask : 'a [@bits 8]
    ; pin_val : 'a [@bits 8]
    ; chg_mask : 'a [@bits 8] (** 0 = no change needed, else any of these pins changed *)
    ; clk : 'a [@bits 2] (** clock the window applies to (3 reads clock 2) *)
    ; lo : 'a [@bits 16]
    ; hi : 'a [@bits 16]
    ; flag : 'a [@bits 4] (** data flag, see [Flag] *)
    ; flag_inv : 'a [@bits 1]
    ; (* pin actions *)
      drive_mask : 'a [@bits 8]
    ; out_val : 'a [@bits 8]
    ; out_oe : 'a [@bits 8]
    ; tx_pin_en : 'a [@bits 1] (** drive pin [tx_pin] with tx_sr[0] *)
    ; tx_pin : 'a [@bits 3] (** with [tx_pin_en = 0]: the lane command, see [Lane_cmd] *)
    ; (* timer and data actions *)
      clk_reset : 'a [@bits 3]
    ; tx_op : 'a [@bits 2]
    ; rx_op : 'a [@bits 2]
    ; cnt_op : 'a [@bits 2]
    ; rx_pin : 'a [@bits 3]
    ; stress : 'a [@bits 2] (** Stress role: 0 asap, 1 at lo, 2 at hi, 3 random *)
    ; target : 'a [@bits 6]
    ; valid : 'a [@bits 1]
    }
  [@@deriving hardcaml]
end

let () =
  assert (Header.fold Header.port_widths ~init:0 ~f:( + ) = header_bits);
  assert (Edge.fold Edge.port_widths ~init:0 ~f:( + ) = edge_bits)
;;

(** The 256-bit record (ENGINE.md, F1.1): header 56 bits, two edges of 100. Edges 2 and 3 are in the overflow record, at the same
    positions; [edge_lsb] counts from the start of the main record as if the overflow record followed it. *)
module Compact = struct
  let hdr_bits = 56
  let edge_bits = 100
  let ovf_bit = 55
  let edge_lsb k = (256 * (k / 2)) + hdr_bits + (edge_bits * (k % 2))

  module Dec (C : Comb.S) = struct
    open C

    let fields r widths =
      let p = ref 0 in
      List.map widths ~f:(fun w ->
        let f = select r (!p + w - 1) !p in
        p := !p + w;
        f)

    let pins c =
      let code p = select c ((2 * p) + 1) (2 * p) in
      let per f = concat_lsb (List.init 8 ~f:(fun p -> f (code p))) in
      per (fun c -> c <>:. 0), per (fun c -> c ==:. 2), per (fun c -> c ==:. 1 |: (c ==:. 2))

    let window ~lo ~hi ~scale =
      let wide x = mux2 scale (concat_msb [ x; gnd ]) (concat_msb [ gnd; x ]) in
      wide lo, mux2 (hi ==: ones 15) (ones 16) (wide hi)

    let header r : t Header.t =
      match fields r [ 16; 3; 2; 2; 2; 16; 8; 2; 1; 1; 2; 1 ] with
      | [ pa; clk_reset; tx_op; cnt_op; inv_clk; inv_hi; watch; policy; accepting; irq_on_entry; prescale; _ ] ->
        let drive_mask, out_val, out_oe = pins pa in
        { drive_mask; out_val; out_oe; clk_reset; tx_op; cnt_op; inv_en = inv_clk <>:. 3; inv_clk; inv_hi; watch; policy
        ; accepting; irq_on_entry; prescale }
      | _ -> assert false

    let edge r : t Edge.t =
      match fields r [ 8; 15; 15; 1; 8; 8; 2; 4; 1; 16; 1; 3; 3; 2; 2; 2; 3; 6 ] with
      | [ chg_mask; lo; hi; scale; pin_mask; pin_val; clk; flag; flag_inv; pa; tx_pin_en; tx_pin; clk_reset; tx_op; rx_op; cnt_op
        ; rx_pin; nt ] ->
        let drive_mask, out_val, out_oe = pins pa in
        let lo, hi = window ~lo ~hi ~scale in
        { pin_mask; pin_val; chg_mask; clk; lo; hi; flag; flag_inv; drive_mask; out_val; out_oe; tx_pin_en; tx_pin; clk_reset
        ; tx_op; rx_op; cnt_op; rx_pin; stress = zero 2; target = ~:nt; valid = nt <>:. 0 }
      | _ -> assert false
  end

  let pin_code ~mask ~v ~oe =
    List.fold (List.init 8 ~f:Fn.id) ~init:0 ~f:(fun a p ->
      let b x = (x lsr p) land 1 in
      a lor ((if b mask = 0 then 0 else if b oe = 0 then 3 else 1 + b v) lsl (2 * p)))

  let pack l = Bits.concat_lsb (List.map l ~f:(fun (w, v) -> Bits.of_int ~width:w v))

  let enc_header ~ovf (h : int Header.t) =
    pack
      [ 16, pin_code ~mask:h.drive_mask ~v:h.out_val ~oe:h.out_oe; 3, h.clk_reset; 2, h.tx_op; 2, h.cnt_op
      ; 2, (if h.inv_en = 0 then 3 else min 2 h.inv_clk); 16, h.inv_hi; 8, h.watch; 2, h.policy; 1, h.accepting; 1, h.irq_on_entry
      ; 2, h.prescale; 1, Bool.to_int ovf ]

  let enc_edge (e : int Edge.t) =
    let inf = e.hi = 0xFFFF in
    let scale = e.lo > 32767 || ((not inf) && e.hi > 32766) in
    let lo = if scale then e.lo / 2 else e.lo in
    let hi = if inf then 32767 else if scale then min 32766 ((e.hi + 1) / 2) else e.hi in
    pack
      [ 8, e.chg_mask; 15, lo; 15, hi; 1, Bool.to_int scale; 8, e.pin_mask; 8, e.pin_val; 2, e.clk; 4, e.flag; 1, e.flag_inv
      ; 16, pin_code ~mask:e.drive_mask ~v:e.out_val ~oe:e.out_oe; 1, e.tx_pin_en; 3, e.tx_pin; 3, e.clk_reset; 2, e.tx_op
      ; 2, e.rx_op; 2, e.cnt_op; 3, e.rx_pin; 6, 63 - e.target ]
end

(** The compute record (ENGINE.md, F2.1): the header in its usual place with policy 3, up to 7 operations, a branch. *)
module Compute = struct
  let operations = 7
  let op_bits = 24
  let op_lsb k = if k < 3 then Compact.hdr_bits + (op_bits * k) else 128 + (op_bits * (k - 3))
  let branch_lsb = 224

  module Op = struct
    let add = 0
    let sub = 1
    let cmp = 2
    let adc = 3
    let and_ = 4
    let xor = 5
    let move = 6
    let shr = 7
  end

  (* sources and destinations: 0 to 3 are r0 to r3 *)
  let src_rx = 4
  let src_table = 5
  let src_cnt = 6
  let src_clk = 7
  let dst_tx = 4
  let dst_cnt = 5
  let dst_ptr = 6
  let dst_wires = 7

  let enc_op ~code ~with_carry ~dest ~a ~b ~use_const ~const ~set_flags ~last =
    Compact.pack
      [ 3, code; 1, Bool.to_int with_carry; 3, dest; 3, a; 3, b; 1, Bool.to_int use_const; 8, const; 1, Bool.to_int set_flags; 1, Bool.to_int last ]

  (** [header]: 56 bits; [ops]: one to 7 of 24 bits; targets are kept inverted, as in an edge. *)
  let record ~header ~ops ~cond ~if_true ~if_false =
    let slot k = Option.value (List.nth ops k) ~default:(Bits.zero op_bits) in
    Bits.concat_lsb
      ([ header ] @ List.init operations ~f:slot
       @ [ Compact.pack [ 4, cond; 6, 63 - if_true; 6, 63 - if_false; 16, 0 ] ])
end

(** F2.7: the ages of a pin change stop here. *)
let age_max = 15

module Tx_op = struct
  let none = 0
  let load = 1 (* pop TX FIFO into tx_sr (0xFF if empty) *)
  let load_rev = 2 (* same, bit-reversed: MSB-first protocols *)
  let shift = 3 (* tx_sr <= {1, tx_sr[7:1]} *)
end

module Rx_op = struct
  let none = 0
  let shift_lsb = 1 (* rx_sr <= {pin, rx_sr[7:1]} *)
  let shift_msb = 2 (* rx_sr <= {rx_sr[6:0], pin} *)
  let push = 3 (* push rx_sr into the RX FIFO *)
end

(** Data table operations (version 3; ENGINE.md, Data table). An edge's record has no field of its own for them: with [tbl_en] they are read
    from [rx_pin] on an edge that has no use for it. [none] to [load] are [rx_pin] bits 1:0 with no RX op and no send_bit; [store] is a push with bit 2. *)
module Tbl_op = struct
  let none = 0
  let home = 1
  let addr = 2
  let load = 3 (* with [tx_op] load or load_rev *)
  let store = 4
end

module Cnt_op = struct
  let none = 0
  let dec = 1
  let load7 = 2
  let load8 = 3

  (* R6 (2026-12-08): op 2 loads CSR cnt_a (reset 7), op 3 CSR cnt_b (reset 8); with
     CONFIG cnt_updown op 2 increments *)
  let load_a = 2
  let load_b = 3
  let inc = 2
end

module Flag = struct
  let true_ = 0
  let cnt_zero = 1
  let tx_bit = 2 (* tx_sr[0] *)
  let rx_bit0 = 3 (* rx_sr[0] *)
  let tx_empty = 4
  let rx_full = 5
  let rx_parity = 6 (* ^rx_sr: 1 = an odd number of ones (was lfsr[0] until 2026-12-05) *)
  let addr_match = 7 (* rx_sr[7:1] = match_addr[6:0] (I2C target) *)
  (* lane l (0, 1): 8 + 4l done, 9 + 4l crc_ok, 10 + 4l sync_hit, 11 + 4l error *)
  let lane_done l = 8 + (4 * l)
  let lane_crc_ok l = 9 + (4 * l)
  let lane_sync_hit l = 10 + (4 * l)
  let lane_error l = 11 + (4 * l)

  (** R7 (2026-12-08): flag 14 reads the byte CRC unit's check while CSR crc_cfg's mode is
      not 0 (lane 1's sync_hit otherwise) *)
  let crc_good = 14

  (** V3 (2026-12-22): with [match8] (CSR 0x2D bit 7) flags 7, 15 and 13 compare all 8 bits of rx_sr,
      under match_mask, with match_addr, with match_b and with the inverse of the last pushed byte.
      Bit 4 of the two borrowed codes is for the compiler only: the record keeps bits 3:0. *)
  let match_a = 7
  let match_b = 16 + 15
  let match_inv = 16 + 13
  let code f = f land 15
end

(** Lane commands, in the edge's [tx_pin] field when [tx_pin_en = 0]. *)
module Lane_cmd = struct
  let none = 0
  let go l = 1 + (4 * l)
  let end_ l = 2 + (4 * l)
  let crc l = 3 + (4 * l)
  let reset = 4
end

module Prescale = struct
  let div1 = 0
  let div8 = 1
  let div64 = 2
  let div512 = 3
end

(** Pin source select, 3 bits per pin (host CSR). *)
module Pin_src = struct
  let engine = 0
  let lane0 = 1
  let not_lane0 = 2
  let lane0_and_engine = 3
  let not_lane0_and_engine = 4
  let lane1 = 5
  let not_lane1 = 6
  let lane1_and_engine = 7

  (* V2: codes with the fourth bit (CSR 0x3E, one bit per pin) set *)
  let lane0_clock = 8
  let lane1_clock = 9

  (** (pin_src, pin_src_hi) from (pin, 4-bit code) pairs; the other pins follow the engine. *)
  let pack l =
    List.fold l ~init:(0, 0) ~f:(fun (lo, hi) (p, code) ->
      lo lor ((code land 7) lsl (3 * p)), hi lor ((code lsr 3) lsl p))
  ;;
end

(** Lane configuration: host CSRs, fixed for a protocol (ENGINE.md, Bit lanes). *)
module Lane_cfg = struct
  type 'a t =
    { dir : 'a (** 0 TX, 1 RX *)
    ; div_int : 'a [@bits 16]
    ; div_frac : 'a [@bits 8]
    ; clk_pin_en : 'a
    ; clk_pin : 'a [@bits 3]
    ; clk_edge : 'a (** 0 rising, 1 falling *)
    ; code : 'a [@bits 2] (** 0 NRZ, 1 NRZI, 2 Manchester *)
    ; stuff : 'a [@bits 2] (** 0 off, 1 equal bits (CAN), 2 ones (USB) *)
    ; stuff_len : 'a [@bits 3]
    ; poly : 'a [@bits 32] (** left-aligned *)
    ; init : 'a [@bits 32] (** left-aligned *)
    ; crc_width : 'a [@bits 6]
    ; crc_inv : 'a
    ; sync : 'a [@bits 16]
    ; sync_mask : 'a [@bits 16]
    ; data_pin : 'a [@bits 3]
    ; lsb_first : 'a
    ; readback : 'a
    ; frame_bits : 'a [@bits 16]
    ; skip : 'a [@bits 6] (** RX: leading data bits not put into bytes (still destuffed, CRC) *)
    ; len_en : 'a (** RX: the frame length follows a 4-bit length field *)
    ; len_pos : 'a [@bits 6] (** RX: data-bit index where the length field ends *)
    ; len_max : 'a [@bits 4] (** RX: the field is clipped to this many bytes *)
    ; crc_resid : 'a
      (** RX: CRC residual mode: [len_pos] is the CRC start, [sync] / [sync_mask] the residual,
          [crc_ok] set at each byte boundary (ENGINE.md, CRC residual) *)
    ; ck_en : 'a (** TX: make a clock (V2; ENGINE.md, Lane clock output) *)
    ; cpol : 'a (** TX: the clock's idle level *)
    ; cpha : 'a (** TX: 0 data sampled at a bit's first clock edge, 1 at the second *)
    ; samp_lane : 'a (** RX: sample points from the other lane's clock *)
    ; samp_dly : 'a [@bits 3] (** RX: sample 1 + samp_dly cycles after the strobe *)
    ; align : 'a
      (** RX: wait for [sync], then start the bytes and the CRC; with [crc_resid] the residual is
          CRC-32's (V4; ENGINE.md, Ethernet align mode) *)
    }
  [@@deriving hardcaml]
end

(** What a CRC-32 register holds after a frame and its own FCS (V4). *)
let crc32_residual = 0xC704DD7B

module Code = struct
  let nrz = 0
  let nrzi = 1
  let manchester = 2
end

module Policy = struct
  let halt = 0
  let continue = 1
  let recover = 2
  let compute = 3 (* no violation: the location is a compute record (ENGINE.md, Compute records) *)
end

module Role = struct
  let drive = 0
  let check = 1
  let stress = 2
end

module Stress = struct
  let asap = 0
  let at_lo = 1
  let at_hi = 2
  let random = 3
end

(** Violation kind bits. *)
(** Cycles from an edge to the next location's entry action. 3 is the chip (ENGINE.md, 256-bit records, F1.5).
    SPEX_PAD=1 makes it 5, version 3's, for scripts/padded.sh alone: the whole record is then there at the first EVAL and the specs
    must give version 3's outputs. It is never set when Verilog is generated for the chip ([Chip] refuses). *)
let entry = if Option.is_some (Stdlib.Sys.getenv_opt "SPEX_PAD") then 5 else 3

let padded = entry <> 3

module Kind = struct
  let unexpected = 1
  let timeout = 2
  let ambiguous = 0 (* the free code: an empty cycle never logs *)
end
