(** Bit lane (ENGINE.md, Bit lanes): serialises or deserialises one bit stream with its
    own bit timing (fractional divider with edge resync, or a clock pin), line code
    (NRZ, NRZI, Manchester), bit stuffing and CRC. Configuration comes from host CSRs
    ([Layout.Lane_cfg]); the engine sends commands and reads four flags. *)

open! Base
open! Hardcaml
open Signal
open Layout

module I = struct
  type 'a t =
    { clock : 'a
    ; clear : 'a
    ; cfg : 'a Lane_cfg.t [@rtlprefix "cfg_"]
    ; go : 'a
    ; end_ : 'a
    ; crc_cmd : 'a
    ; reset : 'a
    ; sync1 : 'a [@bits 8] (** the pin synchroniser's first flop (engine) *)
    ; hsync : 'a [@bits 8]
      (** the half-cycle sample's rising-edge flop (engine), aligned with [sync1] *)
    ; tx_head : 'a [@bits 8]
    ; tx_empty : 'a
    ; pkt_tx : 'a
        (** TX in packet mode (ENGINE.md, Packet mode): GO arms the lane, and it starts
            in the first cycle with [pkt_ready] *)
    ; pkt_ready : 'a (** the head register is full, or no read can be made *)
    ; samp : 'a (** V2: the other lane's clock strobe, delayed by [samp_dly] (engine) *)
    }
  [@@deriving hardcaml]
end

module O = struct
  type 'a t =
    { out : 'a
    ; pop : 'a
    ; push : 'a
    ; push_data : 'a [@bits 8]
    ; done_ : 'a
    ; crc_ok : 'a
    ; sync_hit : 'a
    ; error : 'a
    ; err_kind : 'a [@bits 3] (** {lost arbitration, bit error, stuff error} *)
    ; active : 'a (** Armed or Run: the host may not write this lane's CSRs *)
    ; under : 'a (** a TX byte was due and none was there: ones went out (sticky in the core) *)
    ; lost : 'a (** reset (or stop) dropped a partial RX byte this cycle *)
    ; ck : 'a (** V2: the clock output *)
    ; strobe : 'a (** V2: this cycle is a clocked bit's sample point *)
    }
  [@@deriving hardcaml]
end

let m_idle = 0
let m_armed = 1
let m_run = 2
let m_done = 3

let create (_ : Scope.t) (i : _ I.t) : _ O.t =
  let c = i.cfg in
  let spec = Reg_spec.create ~clock:i.clock ~reset:i.clear () in
  let spec1 = Reg_spec.override spec ~reset_to:vdd in
  let open Always in
  let rv w = Variable.reg spec ~width:w in
  let mode = rv 2 in
  let ph = rv 16 in
  let acc = rv 8 in
  let extra = rv 1 in
  let cnt = rv 16 in
  let bitpos = rv 3 in
  let byte = rv 8 in
  let crc = rv 32 in
  let crc_left = rv 6 in
  let crc_bad = rv 1 in
  let run = rv 3 in
  let last = Variable.reg spec1 ~width:1 in
  let sr = rv 16 in
  let out = Variable.reg spec1 ~width:1 in
  let cur = rv 1 in
  let prev = Variable.reg spec1 ~width:1 in
  let crc_ok = rv 1 in
  let sync_hit = rv 1 in
  let error = rv 1 in
  let kind = rv 3 in
  (* RX length field: flag set by the field's last bit, then the length, a cycle later *)
  let len_cap = rv 1 in
  let len_known = rv 1 in
  let lim = rv 8 in
  (* CRC residual: a byte was pushed last cycle; compare the CRC now (registered inputs) *)
  let resid_chk = rv 1 in
  ignore (resid_chk.value -- "g_resid_chk" : Signal.t);
  (* Manchester RX phase tracker (WO-3.3): the grid's half-cycle offset, and the level
     after this bit's mid-bit transition *)
  let hoff = rv 1 in
  let mbit_v = rv 1 in
  let mbit = rv 1 in
  (* V4 (ENGINE.md, Ethernet align mode): waiting for the start pattern; the grid is half a bit off *)
  let hunt = rv 1 in
  let slip = rv 1 in
  ignore (hunt.value -- "g_hunt" : Signal.t);
  ignore (slip.value -- "g_slip" : Signal.t);
  ignore (hoff.value -- "g_hoff" : Signal.t);
  ignore (ph.value -- "g_ph" : Signal.t);
  ignore (extra.value -- "g_extra" : Signal.t);
  (* named for the helper lemmas in formal/lane_props.sv *)
  ignore (cnt.value -- "g_cnt" : Signal.t);
  ignore (crc.value -- "g_crc" : Signal.t);
  ignore (run.value -- "g_run" : Signal.t);
  ignore (last.value -- "g_last" : Signal.t);
  ignore (bitpos.value -- "g_bitpos" : Signal.t);
  ignore (byte.value -- "g_byte" : Signal.t);
  ignore (crc_left.value -- "g_left" : Signal.t);
  ignore (crc_bad.value -- "g_crc_bad" : Signal.t);
  ignore (prev.value -- "g_prev" : Signal.t);
  ignore (mode.value -- "g_mode" : Signal.t);
  ignore (len_cap.value -- "g_len_cap" : Signal.t);
  ignore (len_known.value -- "g_len_known" : Signal.t);
  ignore (lim.value -- "g_lim" : Signal.t);
  ignore (sr.value -- "g_sr" : Signal.t);
  let is_rx = c.dir in
  (* V2 (ENGINE.md, Lane clock output): an RX lane sampled by the other lane's strobes; [ext]:
     no divider, the bits come with a pin's edges or with the strobes *)
  let by_lane = is_rx &: c.samp_lane in
  let ext = c.clk_pin_en |: by_lane in
  let act = rv 1 in
  let ck_slot = rv 1 in
  ignore (ck_slot.value -- "g_ck_slot" : Signal.t);
  let in_run = mode.value ==:. m_run in
  let in_armed = mode.value ==:. m_armed in
  let in_done = mode.value ==:. m_done in
  let pin sel v = mux sel (bits_lsb v) in
  (* lane-private pin registers (review T1): select the data and clock pins from the
     synchroniser's first flop and register them here, so the 8:1 mux and the fanout of
     the shared pin bus sit before a flop instead of on the bit-timing path. d and cs
     equal pins_s[data_pin] / pins_s[clk_pin], dq and cq equal the same bits of pins_q,
     whenever data_pin and clk_pin did not change in the last 2 cycles; the CSR rule
     (ENGINE.md: CSRs change only while Idle and not in the cycle before GO) makes that
     hold from the cycle after GO, and an Idle lane reads no pin *)
  let d = reg spec (pin c.data_pin i.sync1) in
  let dq = reg spec d in
  let dedge = d ^: dq in
  (* the data pin half a cycle before d's sample (pins_h): a change already in it came
     in the first half of the cycle (early) *)
  let h = reg spec (pin c.data_pin i.hsync) in
  let early = h ==: d in
  let cs = reg spec (pin c.clk_pin i.sync1) in
  let cq = reg spec cs in
  let cedge = mux2 by_lane i.samp (mux2 c.clk_edge (cq &: ~:cs) (cs &: ~:cq)) in
  (* ---- bit timing ---- *)
  let edge_rx = is_rx &: dedge &: ~:ext in
  let manch = c.code ==:. Code.manchester in
  (* values derived from the configuration, registered: the host changes the CSRs only
     while the lane is Idle (ENGINE.md), so the adders stay off the bit-timing path *)
  let mid = reg spec (srl c.div_int 1) in
  let samp_pt = reg spec (mux2 (is_rx &: manch) (srl c.div_int 1 +: srl c.div_int 2) (srl c.div_int 1)) in
  let last0 = reg spec (uresize c.div_int 17 -:. 1) in
  let last1 = reg spec (uresize c.div_int 17) in
  (* Manchester RX phase tracker: a change's grid phase in quarter cycles is q = 4 ph + c with
     c = 2 hoff - (early ? 3 : 1), one of -3 (hoff 0, early), -1 (hoff 0 late, hoff 1 early),
     +1 (hoff 1 late), so q is {ph - 1, 01}, {ph - 1, 11} or {ph, 01} (19 bits, signed: ph = 0
     gives a negative q). The change is the mid-bit transition when m - div < q < m + div
     (m = 4 mid), against the two registered bounds. err = q - m is odd: err >= 2 (retard)
     is q > m + 1, and err <= -2 (advance) is ph <= mid (c = -3) or ph < mid *)
  let win_lo, win_hi =
    let m4 = concat_msb [ zero 2; select c.div_int 15 1; zero 2 ] in  (* (div_int / 2) * 4, 19 bits *)
    let dv = uresize c.div_int 19 in
    reg spec (m4 -: dv), reg spec (m4 +: dv)
  in
  let c_m3 = ~:(hoff.value) &: early in
  let c_p1 = hoff.value &: ~:early in
  let ph_m1 = ph.value -:. 1 in
  let q =
    concat_msb
      [ mux2 c_p1 (uresize ph.value 17) (uresize ph_m1 17 |: repeat (ph.value ==:. 0) 17)
      ; ~:c_m3 &: ~:c_p1
      ; vdd
      ]
  in
  let in_win = (q >+ win_lo) &: (q <+ win_hi) in
  let retard = q >+ concat_msb [ gnd; mid; gnd; vdd ] in
  let advance = mux2 c_m3 (ph.value <=: mid) (ph.value <: mid) in
  (* NRZ/NRZI: an edge is a bit start; Armed: the first edge is a bit start; Manchester
     in Run or Done: a change in the window is the mid-bit transition *)
  let resync = edge_rx &: (in_armed |: ~:manch) in
  (* V4: with [slip] the change is the middle of a bit, whatever the phase; e = mid, which is never
     a bit start, a sample point or a last cycle (div_int >= 4) *)
  let slip_edge = edge_rx &: manch &: in_run &: slip.value in
  let at_mid = edge_rx &: manch &: (in_run |: in_done) &: in_win &: ~:(slip.value) in
  (* the grid moves half a cycle: e = ph - 1 (retard from hoff 0), ph + 1 (advance from
     hoff 1), otherwise e = ph with hoff flipped. A correction never reaches the bit's
     last cycle or its start (ENGINE.md), only the sample point after a retard *)
  let dec = at_mid &: retard &: ~:(hoff.value) in
  let inc = at_mid &: advance &: hoff.value in
  let corr = at_mid &: (retard |: advance) in
  (* a packet TX lane leaves Armed in the cycle its head is ready; that cycle is its
     first bit start (ph = 0 since GO), as an armed RX lane's first edge *)
  let pkt_go = in_armed &: i.pkt_tx &: i.pkt_ready in
  let timing_on = in_run |: in_done |: (in_armed &: edge_rx) |: pkt_go in
  let e = mux2 slip_edge mid (mux2 resync (zero 16) (mux2 dec ph_m1 (mux2 inc (ph.value +:. 1) ph.value))) in
  let lm = mux2 extra.value last1 last0 in
  let last_cycle =
    ~:ext
    &: ~:slip_edge
    &: mux2 resync (lm ==:. 0) (~:dec &: ~:inc &: (uresize ph.value 17 ==: lm))
  in
  let start =
    mux2 ext cedge (~:slip_edge &: mux2 resync vdd (~:dec &: ~:inc &: (ph.value ==:. 0)))
  in
  let sample =
    mux2 ext cedge
      (~:slip_edge &: mux2 resync (samp_pt ==:. 0)
         (mux2 dec (ph_m1 ==: samp_pt) (~:inc &: (ph.value ==: samp_pt))))
  in
  (* ---- stuffing and CRC helpers ---- *)
  let stuff_on = c.stuff <>:. 0 in
  let stuff_due = stuff_on &: (run.value ==: c.stuff_len) in
  let stuff_bit = mux2 (c.stuff ==:. 1) ~:(last.value) gnd in
  let run_next slot =
    mux2
      (c.stuff ==:. 2)
      (mux2 slot (run.value +:. 1) (zero 3))
      (mux2 (run.value <>:. 0 &: (slot ==: last.value)) (run.value +:. 1) (of_int ~width:3 1))
  in
  let crc_next b =
    let fb = b ^: crc.value.:(31) in
    sll crc.value 1 ^: mux2 fb c.poly (zero 32)
  in
  let crc_bit = crc.value.:(31) ^: c.crc_inv in
  (* the frame's data length: frame_bits, or (RX, len_en) the length the field gave
     once it is known and shorter *)
  let limit = mux2 len_known.value (uresize lim.value 16) c.frame_bits in
  let data_avail = (cnt.value <: limit) -- "g_data_left" in
  let crc_avail = crc_left.value <>:. 0 in
  (* ---- TX: the slot at a bit start ---- *)
  let tx_step = (in_run |: pkt_go) &: ~:is_rx &: start in
  let need_load = ~:stuff_due &: data_avail &: (bitpos.value ==:. 0) in
  let loaded = mux2 i.tx_empty (ones 8) i.tx_head in
  let byte_cur = mux2 need_load loaded byte.value in
  let dbit = mux bitpos.value (bits_lsb (mux2 c.lsb_first byte_cur (reverse byte_cur))) in
  let has_slot = stuff_due |: data_avail |: crc_avail in
  let slot = mux2 stuff_due stuff_bit (mux2 data_avail dbit crc_bit) in
  let line_first =
    mux
      c.code
      [ slot; mux2 slot out.value ~:(out.value); ~:slot; slot ]
  in
  let pop = tx_step &: need_load &: ~:(i.tx_empty) in
  let under = tx_step &: need_load &: i.tx_empty in
  (* ---- TX readback ---- *)
  let rb_check =
    in_run &: ~:is_rx &: c.readback &: ~:(c.clk_pin_en) &: (c.code <>:. Code.manchester)
    &: sample &: (d <>: out.value)
  in
  (* ---- RX: the bit at a sample point ---- *)
  let rx_step = in_run &: is_rx &: sample in
  (* Manchester: the level after this bit's mid-bit transition, if one came (this cycle's
     counts), else the sample *)
  let mbit_use = manch &: ~:ext &: mbit_v.value &: ~:at_mid in
  let rbit = mux2 (c.code ==:. Code.nrzi) (d ==: prev.value) (mux2 mbit_use mbit.value d) in
  let rx_stuff_bad = stuff_due &: (rbit <>: stuff_bit) in
  let rx_data = ~:stuff_due in
  let sr_next = concat_msb [ select sr.value 14 0; rbit ] in
  let byte_rx = mux2 c.lsb_first (concat_msb [ rbit; select byte.value 7 1 ]) (concat_msb [ select byte.value 6 0; rbit ]) in
  (* V4: a hunting lane only looks at its bits; the one after the pattern is data bit 0 *)
  let sync_match = (sr_next ^: c.sync) &: c.sync_mask ==:. 0 in
  let no_mid = manch &: ~:ext &: ~:(mbit_v.value) &: ~:at_mid in
  let rx_take = rx_step &: rx_data &: ~:(hunt.value) &: data_avail in
  (* data bits before [skip] go into the CRC and [sr] but not into a byte *)
  let past_skip = (select cnt.value 15 6 <>:. 0) |: (select cnt.value 5 0 >=: c.skip) in
  let rx_byte = rx_take &: past_skip in
  (* CRC residual mode: data bits below len_pos stay out of the CRC *)
  let crc_in =
    ~:(c.crc_resid) |: (select cnt.value 15 6 <>:. 0) |: (select cnt.value 5 0 >=: c.len_pos)
  in
  (* a byte completes (pushed next cycle); read by formal/lane_props.sv *)
  let push = (rx_byte &: (bitpos.value ==:. 7)) -- "g_rx_push" in
  let rx_crc = rx_step &: rx_data &: ~:(hunt.value) &: ~:data_avail &: crc_avail in
  let crc_bad_next = crc_bad.value |: (rbit <>: crc_bit) in
  (* the same comparisons, formed from the registers for each outcome and then selected *)
  let cnt_done = mux2 rx_take (cnt.value +:. 1 ==: limit) (cnt.value ==: limit) in
  let left_done = mux2 rx_crc (crc_left.value ==:. 1) (crc_left.value ==:. 0) in
  let stuff_after = stuff_on &: mux2 rbit (run_next vdd ==: c.stuff_len) (run_next gnd ==: c.stuff_len) in
  let rx_finish = rx_step &: ~:(hunt.value) &: ~:rx_stuff_bad &: cnt_done &: left_done &: ~:stuff_after in
  (* END pushes the partial byte (bitpos after this cycle's step) *)
  (* the cycle a TX slot is sent (out takes it next cycle); read by formal/lane_props.sv *)
  let tx_bit = (tx_step &: has_slot) -- "g_tx_bit" in
  (* V2: the clock output. The slot decides at a bit start, the sampling edge is at mid-bit *)
  let has_clock = ~:is_rx &: c.ck_en &: ~:(c.clk_pin_en) in
  let ck_mid = has_clock &: in_run &: ck_slot.value &: sample &: ~:start in
  let bitpos_after =
    mux2 (rx_byte |: (tx_bit &: ~:stuff_due &: data_avail)) (bitpos.value +:. 1) bitpos.value
  in
  let end_push = i.end_ &: is_rx &: ~:(c.align) &: (bitpos_after <>:. 0) &: ~:push in
  (* WO-1.2 round 2: END's partial byte is pushed one cycle later, from a stage (the lane
     is Idle then, so it meets no push of its own), so the engine's lane command does not
     reach the RX FIFO slots in the cycle it is decided; always delivered. The byte needs
     no stage: nothing writes [byte] while the lane is Idle, so it still holds END's byte *)
  let end_push_r = reg spec end_push in
  (* WO-1.2 round 3: a completed byte is pushed one cycle later too, so the sample's bit
     no longer reaches the RX FIFO, bridge and packet unit in its own cycle; always
     delivered. [byte] holds the byte in that cycle (it was written with [byte_rx]), so
     both stages read it *)
  (* V4: a GO drops the byte that completes in its own cycle: it is not the next frame's *)
  let push_r = reg spec (push &: ~:(i.go &: c.align)) in
  ignore (push_r -- "g_push_r" : Signal.t);
  let lost =
    i.reset &: ~:(i.end_) &: is_rx &: (in_run |: in_done) &: (bitpos_after <>:. 0) &: ~:push
  in
  compile
    [ (* bit timing *)
      when_
        (timing_on &: ~:ext)
        [ if_
            last_cycle
            [ ph <--. 0
            ; (let s = uresize acc.value 9 +: uresize c.div_frac 9 in
               proc [ acc <-- select s 7 0; extra <-- s.:(8) ])
            ]
            [ ph <-- e +:. 1 ]
        ]
    ; when_ (in_armed &: edge_rx) [ mode <--. m_run ]
    ; (* Manchester RX phase tracker *)
      when_ (in_armed &: edge_rx &: manch) [ hoff <-- early ]
    ; when_ corr [ hoff <-- ~:(hoff.value) ]
    ; when_ slip_edge [ hoff <-- early; slip <--. 0 ]
    ; if_ rx_step [ mbit_v <--. 0 ] [ when_ (at_mid |: slip_edge) [ mbit_v <--. 1; mbit <-- d ] ]
    ; when_ pkt_go [ mode <--. m_run ]
    ; (* TX *)
      when_
        tx_step
        [ if_
            has_slot
            [ run <-- run_next slot
            ; last <-- slot
            ; cur <-- slot
            ; out <-- line_first
            ; if_
                stuff_due
                []
                [ if_
                    data_avail
                    [ crc <-- crc_next slot
                    ; cnt <-- cnt.value +:. 1
                    ; bitpos <-- bitpos.value +:. 1
                    ; byte <-- byte_cur
                    ]
                    [ crc <-- sll crc.value 1; crc_left <-- crc_left.value -:. 1 ]
                ]
            ]
            [ mode <--. m_done; out <--. 1 ]
        ]
    ; when_
        (in_run &: ~:is_rx &: (c.code ==:. Code.manchester) &: sample &: ~:start)
        [ out <-- cur.value ]
    ; when_
        rb_check
        [ error <--. 1
        ; kind <-- mux2 out.value (of_int ~width:3 4) (of_int ~width:3 2)
        ; mode <--. m_idle
        ; out <--. 1
        ]
    ; (* RX *)
      when_
        rx_step
        [ when_ (c.code ==:. Code.nrzi) [ prev <-- d ]
        ; if_
            rx_stuff_bad
            [ error <--. 1; kind <-- of_int ~width:3 1; mode <--. m_idle ]
            [ run <-- run_next rbit
            ; last <-- rbit
            ; when_
                rx_data
                [ sr <-- sr_next
                ; when_
                    ((~:(c.crc_resid) |: hunt.value) &: sync_match)
                    [ sync_hit <--. 1; hunt <--. 0 ]
                ; slip <-- (hunt.value &: ~:sync_match &: no_mid)
                ; when_
                    rx_take
                    [ when_ crc_in [ crc <-- crc_next rbit ]
                    ; cnt <-- cnt.value +:. 1
                    ; when_ rx_byte [ byte <-- byte_rx; bitpos <-- bitpos.value +:. 1 ]
                    ; when_
                        (c.len_en &: ~:(c.crc_resid) &: (select cnt.value 15 6 ==:. 0) &: (select cnt.value 5 0 ==: c.len_pos))
                        [ len_cap <--. 1 ]
                    ]
                ; when_
                    rx_crc
                    [ crc_bad <-- crc_bad_next
                    ; crc <-- sll crc.value 1
                    ; crc_left <-- crc_left.value -:. 1
                    ; when_ (crc_left.value ==:. 1) [ crc_ok <-- ~:crc_bad_next ]
                    ]
                ]
            ; when_ rx_finish [ mode <--. m_done ]
            ]
        ]
    ; (* the length field is in sr[3:0] (first bit in bit 3): L = skip + 8 min(field,
         len_max), used when shorter than frame_bits *)
      when_
        len_cap.value
        [ len_cap <--. 0
        ; (let f = select sr.value 3 0 in
           let n = mux2 (f >: c.len_max) c.len_max f in
           let l = uresize c.skip 8 +: concat_msb [ zero 1; n; zero 3 ] in
           when_ (uresize l 16 <: c.frame_bits) [ lim <-- l; len_known <--. 1 ])
        ]
    ; (* CRC residual: the result for the byte pushed last cycle (after the counted CRC
         check, which crc_width 0 leaves idle; before the commands, so GO wins) *)
      resid_chk <-- (push &: c.crc_resid &: ~:(i.go) &: ~:(i.reset))
    ; when_
        resid_chk.value
        [ crc_ok
          <-- mux2
                c.align
                (crc.value ==: of_int ~width:32 crc32_residual)
                ((select crc.value 31 16 ^: c.sync) &: c.sync_mask ==:. 0)
        ]
    ; when_ ck_mid [ act <-- ~:(c.cpha) ]
    ; when_ (tx_step &: has_clock) [ act <-- (has_slot &: c.cpha); ck_slot <-- has_slot ]
    ; when_ (rb_check |: i.end_ |: i.go |: i.reset) [ act <--. 0; ck_slot <--. 0 ]
    ; (* commands, after this cycle's step *)
      when_ i.end_ [ mode <--. m_idle; out <--. 1 ]
    ; when_
        i.crc_cmd
        [ crc_left <-- c.crc_width
        ; when_
            (in_done |: (tx_step &: ~:has_slot) |: rx_finish)
            [ mode <--. m_run ]
        ]
    ; when_
        i.go
        [ mode
          <-- mux2
                (is_rx &: ~:ext |: i.pkt_tx)
                (of_int ~width:2 m_armed)
                (of_int ~width:2 m_run)
        ; ph <--. 0
        ; hoff <--. 0
        ; mbit_v <--. 0
        ; hunt <-- (is_rx &: c.align)
        ; slip <--. 0
        ; acc <--. 0
        ; extra <--. 0
        ; cnt <--. 0
        ; bitpos <--. 0
        ; crc <-- c.init
        ; crc_left <--. 0
        ; crc_bad <--. 0
        ; run <--. 0
        ; last <--. 1
        ; prev <--. 1
        ; sr <--. 0
        ; out <--. 1
        ; len_cap <--. 0
        ; len_known <--. 0
        ; crc_ok <--. 0
        ; sync_hit <--. 0
        ; error <--. 0
        ; kind <--. 0
        ]
    ; when_
        i.reset
        [ mode <--. m_idle
        ; out <--. 1
        ; crc <--. 0
        ; crc_ok <--. 0
        ; sync_hit <--. 0
        ; error <--. 0
        ; kind <--. 0
        ]
    ];
  { out = out.value
  ; pop
  ; under
  ; lost
  ; push = push_r |: end_push_r
  ; push_data = byte.value
  ; done_ = in_done
  ; crc_ok = crc_ok.value
  ; sync_hit = sync_hit.value
  ; error = error.value
  ; err_kind = kind.value
  ; active = in_armed |: in_run
  ; ck = c.cpol ^: act.value
  ; strobe = ck_mid
  }
;;
