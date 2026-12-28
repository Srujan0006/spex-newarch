(** Specs that need compute records (version 4; ENGINE.md, Compute records): from [start] on the host has nothing to do.
    One bit is [n] cycles; [n] must be 48 or more, so that a byte is judged before the next one's start bit is sampled. *)

open! Base
open Layout
open Spec

(* ---- 8N1 bytes on one line ---- *)

(** Receive a byte into [rx_sr]: [name] waits for the start bit, the stop bit's middle goes to [next] and resets clock 0. A low stop bit is a TIMEOUT
    (recover to location 0); a start bit that is gone by its middle goes to [idle]. *)
let rx_byte ~pin ~n ~idle ?(more = []) name ~next =
  let half = (n / 2) - 1 in
  [ loc name (edge ~goto:(name ^ "_s") (always |> falls pin) (nop |> reset 0) :: more)
  ; loc (name ^ "_s")
      [ edge ~goto:(name ^ "_b") (always |> pin_lo pin |> at half) (nop |> reset 0 |> cnt Cnt_op.load8); edge ~goto:idle (always |> pin_hi pin |> at half) nop ]
  ; loc (name ^ "_b") ~inv:(0, n - 1) ~policy:Policy.recover
      [ edge ~goto:next (always |> at (n - 1) |> flag Flag.cnt_zero |> pin_hi pin) (nop |> reset 0)
      ; edge ~goto:(name ^ "_b") (always |> at (n - 1) |> not_flag Flag.cnt_zero) (nop |> rx ~pin Rx_op.shift_lsb |> cnt Cnt_op.dec |> reset 0)
      ]
  ]
;;

(** Send the byte in [tx_sr]; the start bit's edge is the caller's ([start_bit]). After a whole stop bit to [next]. *)
let start_bit ~pin a = a |> set pin false |> cnt Cnt_op.load8 |> reset 0

let tx_byte ~pin ~n name ~next =
  [ loc name
      [ edge ~goto:(name ^ "_p") (always |> at (n - 1) |> flag Flag.cnt_zero) (nop |> set pin true |> reset 0)
      ; edge ~goto:name (always |> at (n - 1)) (nop |> send_bit pin |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0)
      ]
  ; loc (name ^ "_p") [ edge ~goto:next (always |> at (n - 1)) (nop |> reset 0) ]
  ]
;;

(* ---- LIN ---- *)

(** Send the byte in [tx_sr] as above, and read every bit back in its middle, as a LIN responder must: another level than its own ends the transmission
    ([idle]). *)
let lin_tx_byte ~pin ~n name ~idle ~next =
  [ loc name
      [ edge ~goto:(name ^ "_p") (always |> at (n - 1) |> flag Flag.cnt_zero) (nop |> set pin true |> reset 0)
      ; edge ~goto:(name ^ "_m") (always |> at (n - 1)) (nop |> send_bit pin |> reset 0)
      ]
  ; loc (name ^ "_m")
      (let same = nop |> tx Tx_op.shift |> cnt Cnt_op.dec in
       [ edge ~goto:name (always |> at (n / 2) |> flag Flag.tx_bit |> pin_hi pin) same
       ; edge ~goto:name (always |> at (n / 2) |> not_flag Flag.tx_bit |> pin_lo pin) same
       ; edge ~goto:idle (always |> after ((n / 2) + 1)) (nop |> release pin)
       ])
  ; loc (name ^ "_p") [ edge ~goto:next (always |> at (n - 1)) (nop |> reset 0) ]
  ]
;;

(* the enhanced checksum's sum: with end-around carry, so 0xFF + 1 = 1. r1 the sum, r2 the bytes still to come *)
let lin_add source = [ Op.add ~flags:true (Reg 1) (R 1) source; Op.adc (Reg 1) (R 1) (Const 0) ]
let count_down = Op.sub ~flags:true (Reg 2) (R 2) (Const 1)

(* a break of 11 bits or more, the delimiter, the sync byte 0x55, then the protected identifier into [rx_sr] at [next] *)
let lin_header ~pin ~n ~next =
  [ loc "idle" ~entry:(nop |> release pin) ~accepting:true [ edge ~goto:"brk" (always |> falls pin) (nop |> reset 0) ]
  ; loc "brk" [ edge ~goto:"sync" (always |> rises pin |> after ((11 * n) - 1)) nop; edge ~goto:"idle" (always |> rises pin) nop ]
  ]
  @ rx_byte ~pin ~n ~idle:"idle" "sync" ~next:"sync_is"
  @ [ compute "sync_is" [ Op.cmp Rx (Const 0x55) ] ~cond:Zero ~goto:"pid" ~otherwise:"idle" ]
  @ rx_byte ~pin ~n ~idle:"idle" "pid" ~next
;;

(** LIN responder, both directions, [len] data bytes, enhanced checksum. A header with the protected identifier [publish]: it answers with the table's bytes
    from that identifier's address on ([publish] = 0x61: bytes 0x61 to 0x64) and their checksum, reading every bit back. One with [subscribe]: it takes the commander's bytes into the
    table from [subscribe] on; location "good" (interrupt) is
    entered if the checksum is right, "bad" if not. *)
let lin_responder ?(lanes = 0) ~pin ~n ~len ~publish ~subscribe () =
  let spaced e = after ~clk:1 (table_start_distance ~lanes () - 1) e in
  (* the identifier is still in rx_sr: it is the table's address *)
  let at_id name ~next = [ loc name [ edge ~goto:(name ^ "_len") (spaced always) (nop |> tbl_addr |> reset 1) ]; compute (name ^ "_len") [ Op.mov (Reg 2) (Const len) ] ~goto:next ] in
  { name = "lin_responder"
  ; locs =
      lin_header ~pin ~n ~next:"pid_is"
      @ [ compute "pid_is" [ Op.mov (Reg 1) Rx; Op.cmp Rx (Const publish) ] ~cond:Zero ~goto:"p_set" ~otherwise:"pid_2"
        ; loc "pid_2" [ edge ~goto:"pid_is2" always nop ]
        ; compute "pid_is2" [ Op.cmp Rx (Const subscribe) ] ~cond:Zero ~goto:"s_set" ~otherwise:"idle"
        ]
      @ at_id "p_set" ~next:"p_space"
      @ [ (* publish: a bit of response space, then the bytes; each is added to the sum in the table, then sent *)
          loc "p_space" [ edge ~goto:"p_add" (always |> after (2 * n)) nop ]
        ; compute "p_add" (lin_add Table) ~goto:"p_go"
        ; loc "p_go" [ edge ~goto:"p" (spaced always) (nop |> start_bit ~pin |> tbl_load |> reset 1) ]
        ]
      @ lin_tx_byte ~pin ~n "p" ~idle:"idle" ~next:"p_more"
      @ [ compute "p_more" [ count_down; Op.xor Tx (R 1) (Const 0xFF) ] ~cond:Zero ~goto:"p_cks" ~otherwise:"p_add"
        ; loc "p_cks" [ edge ~goto:"c" always (start_bit ~pin nop) ]
        ]
      @ lin_tx_byte ~pin ~n "c" ~idle:"idle" ~next:"idle"
      @ at_id "s_set" ~next:"s"
      @ rx_byte ~pin ~n ~idle:"idle" "s" ~next:"s_put"
      @ [ loc "s_put" [ edge ~goto:"s_sum" (spaced always) (nop |> tbl_store |> reset 1) ]
        ; compute "s_sum" (lin_add Rx @ [ count_down ]) ~cond:Zero ~goto:"k" ~otherwise:"s"
        ]
      @ rx_byte ~pin ~n ~idle:"idle" "k" ~next:"k_is"
      @ [ compute "k_is" (lin_add Rx @ [ Op.cmp (R 1) (Const 0xFF) ]) ~cond:Zero ~goto:"good" ~otherwise:"bad"
        ; loc "good" ~irq:true [ edge ~goto:"idle" always nop ]
        ; loc "bad" [ edge ~goto:"idle" always nop ]
        ]
  }
;;

(** Checker for the Check role: every LIN frame's checksum, the length from the identifier's bits 5:4 (2, 2, 4, 8 bytes; LIN 1.3). A wrong one is a
    TIMEOUT logged in location "wrong_checksum"; a frame that stops early ends at the next break. *)
let lin_checker ~pin ~n =
  let more = [ edge ~goto:"idle" (always |> after (4 * n)) nop ] in
  { name = "lin_checker"
  ; locs =
      lin_header ~pin ~n ~next:"len_is"
      @ [ compute "len_is" [ Op.mov (Reg 1) Rx; Op.and_ (Reg 3) Rx (Const 0x30); Op.mov (Reg 2) (Const 8); Op.cmp (R 3) (Const 0x30) ] ~cond:Zero ~goto:"d" ~otherwise:"len_4"
        ; loc "len_4" [ edge ~goto:"len_4is" always nop ]
        ; compute "len_4is" [ Op.mov (Reg 2) (Const 4); Op.cmp (R 3) (Const 0x20) ] ~cond:Zero ~goto:"d" ~otherwise:"len_2"
        ; loc "len_2" [ edge ~goto:"len_2is" always nop ]
        ; compute "len_2is" [ Op.mov (Reg 2) (Const 2) ] ~goto:"d"
        ]
      @ rx_byte ~pin ~n ~idle:"idle" ~more "d" ~next:"sum"
      @ [ compute "sum" (lin_add Rx @ [ count_down ]) ~cond:Zero ~goto:"k" ~otherwise:"d" ]
      @ rx_byte ~pin ~n ~idle:"idle" ~more "k" ~next:"k_is"
      @ [ compute "k_is" (lin_add Rx @ [ Op.cmp (R 1) (Const 0xFF) ]) ~cond:Zero ~goto:"idle" ~otherwise:"wrong_checksum"
        ; loc "wrong_checksum" ~inv:(0, 0) ~policy:Policy.recover []
        ]
  }
;;

(* ---- a UART frame whose length comes first ---- *)

(** Frame: LEN (0 to 32), LEN bytes, and a last byte that makes the sum of all of them 0 (modulo 256). The bytes go into the table from 0 on. Answer:
    0x06, LEN and a byte that makes the answer's sum 0; to a wrong sum, or a LEN over 32, 0x15 alone. A gap of more than [idle_end] cycles
    inside a frame gives it up without an answer. *)
let uart_frame ?(lanes = 0) ~rx:rxp ~tx:txp ~n ~idle_end () =
  let spaced e = after ~clk:1 (table_start_distance ~lanes () - 1) e in
  let more = [ edge ~goto:"idle" (always |> after idle_end) nop ] in
  let rx_byte = rx_byte ~pin:rxp ~n ~idle:"idle" and tx_byte = tx_byte ~pin:txp ~n in
  let send name next = loc name [ edge ~goto:next always (start_bit ~pin:txp nop) ] in
  { name = "uart_frame"
  ; locs =
      rx_byte "idle" ~next:"home"
      @ [ loc "home" [ edge ~goto:"len_is" (spaced always) (nop |> tbl_home |> reset 1) ]
        ; compute "len_is" [ Op.mov (Reg 0) Rx; Op.mov (Reg 1) Rx; Op.cmp Rx (Const 33) ] ~cond:Carry ~goto:"len_0"
            ~otherwise:"no"
        ; loc "len_0" [ edge ~goto:"len_0is" always nop ]
        ; compute "len_0is" [ Op.mov ~flags:true (Reg 2) (R 0) ] ~cond:Zero ~goto:"k" ~otherwise:"d"
        ]
      @ rx_byte ~more "d" ~next:"put"
      @ [ loc "put" [ edge ~goto:"sum" (spaced always) (nop |> tbl_store |> reset 1) ]
        ; compute "sum" [ Op.add (Reg 1) (R 1) Rx; Op.sub ~flags:true (Reg 2) (R 2) (Const 1) ] ~cond:Zero ~goto:"k" ~otherwise:"d"
        ]
      @ rx_byte ~more "k" ~next:"k_is"
      @ [ compute "k_is" [ Op.mov Tx (Const 0x06); Op.add ~flags:true (Reg 1) (R 1) Rx ] ~cond:Zero ~goto:"ack" ~otherwise:"no"
        ; compute "no" [ Op.mov Tx (Const 0x15) ] ~goto:"nak"
        ; send "nak" "n"
        ]
      @ tx_byte "n" ~next:"idle"
      @ [ send "ack" "a" ]
      @ tx_byte "a" ~next:"l_set"
      @ [ compute "l_set" [ Op.mov Tx (R 0) ] ~goto:"l_go"; send "l_go" "l" ]
      @ tx_byte "l" ~next:"s_set"
      @ [ compute "s_set" [ Op.xor (Reg 3) (R 0) (Const 0xFF); Op.sub Tx (R 3) (Const 5) ] ~goto:"s_go"; send "s_go" "s" ]
      @ tx_byte "s" ~next:"idle"
  }
;;

(* ---- I2C ---- *)

(** I2C sensor with 256 registers of 16 bits in a table of 512 bytes, high byte first, register r at 2r, and an SMBus packet error code (CRC-8, x^8 + x^2 + x + 1)
    sent after the two bytes: a "read word" with PEC. The 7-bit address is the host's [match_addr].
    r1 is the CRC in reversed bit order, so it goes out by LSB-first shifts as the bus wants it; every bit on the bus but the acknowledges goes into it at SCL's
    rise, the sensor's own too: it reads them back. r0 counts the bytes of the word. *)
let i2c_sensor_pec ?(lanes = 0) ~scl ~sda () =
  let spaced e = after ~clk:1 (Devices.gap ~stores:false ~lanes ()) e in
  let on_stop = edge ~goto:"idle" (always |> rises sda |> pin_hi scl) (nop |> release sda) in
  let on_start = edge ~goto:"addr" (always |> falls sda |> pin_hi scl) (nop |> release sda |> cnt Cnt_op.load8) in
  let sample = nop |> rx ~pin:sda Rx_op.shift_msb in
  let crc name ~goto =
    [ compute (name ^ "_c") [ Op.xor (Reg 2) (R 1) Rx; Op.shr (Reg 1) (R 1); Op.shr ~flags:true (Reg 2) (R 2) ] ~cond:Carry ~goto:(name ^ "_x") ~otherwise:goto
    ; compute (name ^ "_x") [ Op.xor (Reg 1) (R 1) (Const 0xE0) ] ~goto
    ]
  in
  let receive name last =
    loc name [ on_stop; on_start; edge ~goto:(name ^ "_c") (always |> rises scl) (sample |> cnt Cnt_op.dec); last ] :: crc name ~goto:name
  in
  let byte_end = always |> falls scl |> flag Flag.cnt_zero in
  let ack = nop |> set sda false in
  { name = "i2c_sensor_pec"
  ; locs =
      [ loc "idle" ~entry:(nop |> release sda) ~accepting:true [ { on_start with goto = "clear" } ]
      ; compute "clear" [ Op.mov (Reg 1) (Const 0) ] ~goto:"addr"
      ]
      @ receive "addr" (edge ~goto:"check" byte_end nop)
      @ [ loc "check"
            [ edge ~goto:"idle" (always |> not_flag Flag.addr_match) nop
            ; edge ~goto:"word" (always |> flag Flag.rx_bit0) ack
            ; edge ~goto:"ack_a" always ack
            ]
        ; loc "ack_a" [ edge ~goto:"reg" (always |> falls scl) (nop |> release sda |> cnt Cnt_op.load8) ]
        ]
      @ receive "reg" (edge ~goto:"times_2" byte_end ack)
      @ [ (* the table's address is the register's number times 2: 9 bits *)
          compute "times_2" ~entry:(nop |> reset 1) [ Op.add ~flags:true (Reg 2) Rx Rx; Op.mov (Reg 3) (Const 0); Op.adc (Reg 3) (R 3) (Const 0); Op.mov Pointer (R 3); Op.mov Pointer (R 2) ]
            ~goto:"ack_r"
        ; loc "ack_r" [ edge ~goto:"wait" (always |> falls scl) (nop |> release sda) ]
        ; loc "wait" [ on_stop; on_start ]
        ; compute "word" [ Op.mov (Reg 0) (Const 2) ] ~goto:"load"
        ; loc "load" [ edge ~goto:"first" (spaced (always |> falls scl)) (nop |> tbl_load_rev |> reset 1) ]
        ; loc "first" [ edge ~goto:"send" always (nop |> send_bit sda |> tx Tx_op.shift |> cnt Cnt_op.load7) ]
        ; loc "send"
            [ edge ~goto:"master" byte_end (nop |> release sda)
            ; edge ~goto:"send" (always |> falls scl) (nop |> send_bit sda |> tx Tx_op.shift |> cnt Cnt_op.dec)
            ; edge ~goto:"send_c" (always |> rises scl) sample
            ]
        ]
      @ crc "send" ~goto:"send"
      @ [ loc "master" [ edge ~goto:"idle" (always |> rises scl |> pin_hi sda) nop; edge ~goto:"more" (always |> rises scl |> pin_lo sda) nop ]
        ; compute "more" [ Op.sub ~flags:true (Reg 0) (R 0) (Const 1) ] ~cond:Zero ~goto:"pec" ~otherwise:"load"
        ; loc "pec" [ edge ~goto:"pec_is" (always |> falls scl) nop ]
        ; compute "pec_is" [ Op.mov Tx (R 1) ] ~goto:"first"
        ]
  }
;;

let host ?(lanes = 0) () = { Host.default with tbl = true; pkt_lanes = lanes }

(* ---- one spec tells the other over a wire (F3.7) ---- *)

(** Listens on an I2C bus and drives nothing: sets the wire [wire] after an address byte that matches CSR 0x05, clears it at the STOP. *)
let i2c_address_watch ~scl ~sda ~wire () =
  let on_start = edge ~goto:"addr" (always |> falls sda |> pin_hi scl) (nop |> cnt Cnt_op.load8) in
  { name = "i2c_address_watch"
  ; locs =
      [ loc "idle" ~accepting:true [ on_start ]
      ; loc "addr"
          [ edge ~goto:"whose" (always |> falls scl |> flag Flag.cnt_zero) nop
          ; edge ~goto:"addr" (always |> rises scl) (nop |> rx ~pin:sda Rx_op.shift_msb |> cnt Cnt_op.dec)
          ; edge ~goto:"idle" (always |> rises sda |> pin_hi scl) nop
          ]
      ; loc "whose" [ edge ~goto:"hit" (always |> flag Flag.addr_match) nop; edge ~goto:"idle" always nop ]
      ; compute "hit" [ Op.mov Wires (Const (1 lsl wire)) ] ~goto:"held"
      ; loc "held" [ edge ~goto:"free" (always |> rises sda |> pin_hi scl) nop ]
      ; compute "free" [ Op.mov Wires (Const 0) ] ~goto:"idle"
      ]
  }
;;

(** [Protocols.uart_tx] that sends one byte of the TX FIFO each time the logical pin [on] rises, and none otherwise. *)
let uart_tx_on ~on ~pin ~n () =
  let s = Protocols.uart_tx ~pin ~n () in
  let per_rise (l : loc) =
    match l.name with
    | "idle" -> { l with edges = List.map l.edges ~f:(fun e -> { e with guard = e.guard |> rises on }) }
    | "stop" -> { l with edges = List.filter l.edges ~f:(fun e -> String.equal e.goto "idle") }
    | _ -> l
  in
  { name = "uart_tx_on"; locs = List.map s.locs ~f:per_rise }
;;
