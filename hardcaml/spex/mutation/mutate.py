#!/usr/bin/env python3
"""Mutation test for the SPEX RTL.

Each mutant changes one line of the RTL (src/engine.ml, or src/host_spi.ml for the host
port; the reference model is left alone), rebuilds and runs the whole test suite. A mutant is KILLED when the test
that mutation/expected.json names fails (a lockstep mismatch or a changed expect output). A SURVIVED mutant is a hole
in the tests, or a change with no visible effect (an equivalent mutant).

usage: python3 mutation/mutate.py        (from the repo root, with opam env loaded)
"""
import json, subprocess, sys, pathlib, os, re

SRC = pathlib.Path("src/engine.ml")
SPI = pathlib.Path("src/host_spi.ml")
LANE = pathlib.Path("src/lane.ml")
LEARN = pathlib.Path("src/learn.ml")
SPEC = pathlib.Path("src/spec.ml")
PROTO = pathlib.Path("src/protocols.ml")
TOOLS = pathlib.Path("src/images.ml")
TCK = pathlib.Path("src/tchecker.ml")
CHIP = pathlib.Path("src/chip.ml")
LOADER = pathlib.Path("src/loader.ml")
PAIR = pathlib.Path("src/pair.ml")
CHECKERS = pathlib.Path("src/checkers.ml")
LAYOUT = pathlib.Path("src/layout.ml")
ALU = pathlib.Path("src/alu.ml")
COMPUTE_SPECS = pathlib.Path("src/compute_specs.ml")

MUTANTS = [
    # version 3, the data table (2026-12-25; ENGINE.md, Data table; test_table.ml, test_table_devices.ml, test_lockstep.ml)
    ("table: tbl_en ignored (rule 1, 8)", "let tb_plain = h.tbl_en &: any_fire",
     "let tb_plain = any_fire"),
    ("table: a store with tbl_en = 0 (rule 1, 8)", "let tb_push = h.tbl_en &: we.rx_pin.:(2)",
     "let tb_push = we.rx_pin.:(2)"),
    ("table: the pointer is not cut to the size (rule 2)", "(tb_ptr.value &: mask)",
     "(tb_ptr.value &: (mask |: ones 11))"),
    ("table: size codes below 4 act as they are (rule 2)", "if k < 4 then vdd else h.tbl_size",
     "if k < 3 then vdd else h.tbl_size"),
    ("table: size 2,048 acts as 1,024 (rule 2)", "h.tbl_size >=:. k + 1 in",
     "h.tbl_size >=:. k + 2 in"),
    ("table: base one bit low (rule 2)", "concat_msb [ h.tbl_base; zero 4 ] |:",
     "concat_msb [ gnd; h.tbl_base; zero 3 ] |:"),
    ("table: a store into the spec region is taken (rule 4)", "let tb_room = uresize tb_addr_now 13 >=: spec_end in",
     "let tb_room = vdd in"),
    ("table: the first byte above the spec region refused (rule 4)", "let tb_room = uresize tb_addr_now 13 >=: spec_end in",
     "let tb_room = uresize tb_addr_now 13 >: spec_end in"),
    ("table: a refused store is silent (rule 4)", "let tb_lost = (tb_st &: ~:tb_acc)",
     "let tb_lost = (tb_st &: tb_room &: ~:tb_acc)"),
    ("table: tbl_drops wraps past 15 (rule 4)", "(tb_lost &: (tb_drops.value <>:. 15))",
     "tb_lost"),
    ("table: a lost store does not set tbl_late (rule 4, 18)", "~:(tb_ok.value) |: tb_lost) [ tb_late",
     "~:(tb_ok.value)) [ tb_late"),
    ('table: a settings write while running not reported (rule 5)', 'h.main_b_we |: h.tbl_we |: h.two_we) &: ~:in_idle',
     'h.main_b_we |: h.two_we) &: ~:in_idle'),
    ("table: start keeps the pointer (rule 6)", "[ tb_ptr <--. 0; tb_ok <--. 0; tb_infl <--. 0; tb_rv <-- h.tbl_en;",
     "[ tb_ok <--. 0; tb_infl <--. 0; tb_rv <-- h.tbl_en;"),
    ("table: start keeps the byte read ahead (rule 6)", "[ tb_ptr <--. 0; tb_ok <--. 0; tb_infl <--. 0; tb_rv <-- h.tbl_en;",
     "[ tb_ptr <--. 0; tb_infl <--. 0; tb_rv <-- h.tbl_en;"),
    ("table: start asks for no byte (rule 6)", "tb_rv <-- h.tbl_en; tb_moved", "tb_moved"),
    ("table: start keeps tbl_late (rule 6)", "tb_moved <--. 0; tb_late <--. 0; tb_drops <--. 0 ]", "tb_moved <--. 0; tb_drops <--. 0 ]"),
    ("table: a stop does not cancel the read (rule 6)",
     "when_ (own_tbl &: (stop_me |: halt_now)) [ tb_rv <--. 0; tb_infl <--. 0 ]",
     "when_ (own_tbl &: halt_now) [ tb_rv <--. 0; tb_infl <--. 0 ]"),
    ("table: a halt does not cancel the read (rule 6)",
     "when_ (own_tbl &: (stop_me |: halt_now)) [ tb_rv <--. 0; tb_infl <--. 0 ]",
     "when_ (own_tbl &: (stop_me |: (halt_now &: gnd))) [ tb_rv <--. 0; tb_infl <--. 0 ]"),
    ("table: a stop drops the waiting store (rule 6)",
     "when_ (own_tbl &: (stop_me |: halt_now)) [ tb_rv <--. 0; tb_infl <--. 0 ]",
     "when_ (own_tbl &: (stop_me |: halt_now)) [ tb_rv <--. 0; tb_infl <--. 0; tb_wv <--. 0 ]"),
    ("table: a send_bit edge's rx_pin taken for an operation (rule 7)", "&: ~:(we.tx_pin_en) in\n  let tb_code",
     "in\n  let tb_code"),
    ("table: home and addr swapped (rule 7)", "tb_code Tbl_op.home -- \"f_tb_home\"",
     "tb_code Tbl_op.addr -- \"f_tb_home\""),
    ("table: code 3 without a TX load moves the pointer (rule 7)", "(tb_code Tbl_op.load &: ((we.tx_op ==:. Tx_op.load) |: (we.tx_op ==:. Tx_op.load_rev)))",
     "(tb_code Tbl_op.load)"),
    ("table: addr does not shift the old low bits up (rule 7)", "concat_msb [ select tb_ptr.value 2 0; rx_sr.value ]",
     "concat_msb [ zero 3; rx_sr.value ]"),
    ("table: a store is pushed to the host too (rule 11)", "(a_rx_op ==:. Rx_op.push) &: ~:tb_store in",
     "(a_rx_op ==:. Rx_op.push) in"),
    ("table: a store commits the frame's bits as a push (rule 11)", "we.rx_pin.:(1) &: ~:tb_push)",
     "we.rx_pin.:(1))"),
    ("table: a read-only table takes stores (rule 12)",
     "tb_store &: own_tbl &: ~:(h.tbl_ro) in",
     "tb_store &: own_tbl in"),
    ("table: a store into a read-only table counts as lost (rule 12)", "let tb_lost = (tb_st &: ~:tb_acc)",
     "let tb_lost = (tb_store &: ~:tb_acc)"),
    ("table: a load does not take the table's byte (rule 14)",
     "mux2 tb_load (tb_q.value |: repeat ~:(tb_ok.value &: own_tbl) 8)",
     "mux2 (tb_load &: ~:tb_load) (tb_q.value |: repeat ~:(tb_ok.value &: own_tbl) 8)"),
    ("table: a load takes a byte of the TX FIFO too (rule 14)",
     "let fifo_load = act_en &: is_load &: ~:tb_load &: own_tx in",
     "let fifo_load = act_en &: is_load &: own_tx in"),
    ("table: an operation does not ask for the next byte (rule 15)", "; tb_infl <--. 0\n          ; tb_rv <--. 1\n",
     "; tb_infl <--. 0\n"),
    ("table: the byte on its way arrives after an operation (rule 16)", "; tb_infl <--. 0\n          ; tb_rv <--. 1\n",
     "; tb_rv <--. 1\n"),
    ("table: an operation keeps the old byte (rule 16)", "ptr_inc)\n          ; tb_ok <--. 0\n",
     "ptr_inc)\n"),
    ("table: an early load gives the old byte, not 0xFF (rule 16)", "mux2 tb_load (tb_q.value |: repeat ~:(tb_ok.value &: own_tbl) 8)", "mux2 tb_load (tb_q.value |: repeat ~:own_tbl 8)"),
    ("table: an early load is silent (rule 16)", "when_ ((tb_load &: own_tbl |: cmp_tbl) &: ~:(tb_ok.value) |: tb_lost)", "when_ (cmp_tbl &: ~:(tb_ok.value) |: tb_lost)"),
    ("table: the read goes before the waiting write (rule 17)", "let g_tw = (gt &: tb_wv.value) -- \"f_tb_wr\" in\n  let g_tr = (gt &: ~:(tb_wv.value) &: tb_rv.value) -- \"f_tb_rd\" in",
     "let g_tw = (gt &: ~:(tb_rv.value) &: tb_wv.value) -- \"f_tb_wr\" in\n  let g_tr = (gt &: tb_rv.value) -- \"f_tb_rd\" in"),
    ("table: a store overwrites the waiting one (rule 18)", "(~:(tb_wv.value) |: g_tw)) -- \"f_tb_acc\"",
     "vdd) -- \"f_tb_acc\""),
    ("table: a store lost although the waiting one is written in that cycle (rule 18)", "(~:(tb_wv.value) |: g_tw)) -- \"f_tb_acc\"",
     "~:(tb_wv.value)) -- \"f_tb_acc\""),
    ("table: a store at the pointer after it (rule 19)", "tb_wa <-- tb_addr_now;",
     "tb_wa <-- tb_addr_now +:. 1;"),
    ("table: a waiting store is never written (rule 19)", "|: g_tw |: (gh &: host_we.value) in",
     "|: (gh &: host_we.value) in"),
    ("table: the host wins over the table's read (rule 20)", "let g_tr = (gt &: ~:(tb_wv.value) &: tb_rv.value) -- \"f_tb_rd\" in\n  let gh = gt &: ~:(tb_wv.value) &: ~:(tb_rv.value) &: host_v.value in",
     "let g_tr = (gt &: ~:(tb_wv.value) &: ~:(host_v.value) &: tb_rv.value) -- \"f_tb_rd\" in\n  let gh = gt &: ~:(tb_wv.value) &: host_v.value in"),
    ("table: the table wins over lane 1 (rule 20, 21)", "let gt = free &: ~:(req u0) &: ~:(req u1) in",
     "let gt = free &: ~:(req u0) in"),
    ("table: the table rests in the first EVAL cycle (rule 22)", "let gt = free &: ~:(req u0) &: ~:(req u1) in",
     "let gt = free &: ~:(req u0) &: ~:(req u1) &: reg spec free in"),
    ("two: the table rests in the first EVAL cycle, with two contexts only (rule 25)", "let gt = free &: ~:(req u0) &: ~:(req u1) in",
     "let gt = free &: ~:(req u0) &: ~:(req u1) &: (reg spec free |: ~:(h.dual)) in"),
    # V3 (2026-12-22): byte compares (test_match.ml, test_spec_rules.ml, test_nec.ml, test_sdi12.ml, test_lockstep.ml)
    ('V3: A leaves out bit 0', '(mux2 h.match8 h.match_mask (of_int ~width:8 0xFE))', '(mux2 h.match8 (h.match_mask &: of_int ~width:8 0xFE) (of_int ~width:8 0xFE))'),
    ('V3: A compared one bit off, as the old compare', '(mux2 h.match8 h.match_addr (concat_msb [ select h.match_addr 6 0; gnd ]))', '(concat_msb [ select h.match_addr 6 0; gnd ])'),
    ('V3: the old compare looks at bit 0', '(mux2 h.match8 h.match_mask (of_int ~width:8 0xFE))', '(mux2 h.match8 h.match_mask (ones 8))'),
    ('V3: the mask inverted', '(rx_sr.value ^: value) &: mask ==:. 0', '(rx_sr.value ^: value) &: ~:mask ==:. 0'),
    ('V3: B ignores the mask', 'rx_is h.match_b h.match_mask', 'rx_is h.match_b (ones 8)'),
    ('V3: C compares with the byte, not its inverse', 'rx_is ~:(prev_rx.value) h.match_mask', 'rx_is prev_rx.value h.match_mask'),
    ("V3: B replaces lane 1's error with match8 off", 'mux2 h.match8 match_b f', 'mux2 (h.match8 |: vdd) match_b f'),
    ("V3: C replaces lane 1's crc_ok with match8 off", 'mux2 h.match8 match_inv f', 'mux2 (h.match8 |: vdd) match_inv f'),
    ('V3: B and C swapped', '      then mux2 h.match8 match_inv f -- "f_flag13"\n      else if k = 7\n      then mux2 h.match8 match_b f', '      then mux2 h.match8 match_b f -- "f_flag13"\n      else if k = 7\n      then mux2 h.match8 match_inv f'),
    ('V3: a start keeps prev_rx', '[ if_ start_ok [ prev_rx <--. 0 ]', '[ if_ gnd [ prev_rx <--. 0 ]'),
    ('V3: a push with no bits sets prev_rx', '[ when_ push_byte [ prev_rx <-- eng_byte ] ]', '[ when_ push_now [ prev_rx <-- eng_byte ] ]'),
    ('V3: prev_rx takes a partial byte unaligned', '[ prev_rx <-- eng_byte ]', '[ prev_rx <-- rx_sr.value ]'),
    ('V3: a byte lost to a full FIFO does not set prev_rx', '[ when_ push_byte [ prev_rx', '[ when_ (push_byte &: ~:rx_full) [ prev_rx'),
    ('V3: a start clears the tripwires', 'if_ h.err_clear [ trip <--. 0 ]', 'if_ (h.err_clear |: start_ok) [ trip <--. 0 ]'),
    ("V3: err_clear clears the trace flags",
     "        start_chip\n        [ tr_on <-- h.trace_en;",
     "        (start_chip |: h.err_clear)\n        [ tr_on <-- h.trace_en;"),
    # V2 (2026-12-22): lane clock output (test_clock.ml, test_lane.ml, test_lockstep.ml)
    ('V2: the two clock codes swapped', '(mux (select code 2 0) [ ck0; ck1; e ])', '(mux (select code 2 0) [ ck1; ck0; e ])'),
    ("V2: reserved pin sources read as lane 1's clock", '(mux (select code 2 0) [ ck0; ck1; e ])', '(mux (select code 2 0) [ ck0; ck1 ])'),
    ('V2: sample one cycle late', 'select strobes.value 6 0; strobe_now ]', 'select strobes.value 6 0; reg spec strobe_now ]'),
    ('V2: samp_dly 7 reads as 6', '(bits_lsb strobes.value)\n', '(bits_lsb (select strobes.value 6 0))\n'),
    ("V2: only lane 0's strobes used", 'strobe_now <== reduce ~f:( |: ) (List.mapi', 'strobe_now <== List.hd_exn (List.mapi'),
    ("V2: a stop keeps the strobes",
     "  <== (lane_reset 0\n       |: lane_reset 1\n",
     "  <== (cmd_is Lane_cmd.reset\n"),
    ("V2: a lane reset keeps the strobes",
     "  <== (lane_reset 0\n       |: lane_reset 1\n",
     "  <== (h.stop\n"),
    ("V2: GO to the receiver keeps old strobes",
     "lane_go l &: c.Lane_cfg.dir &: c.Lane_cfg.samp_lane)",
     "lane_go l &: c.Lane_cfg.dir &: c.Lane_cfg.samp_lane &: gnd)"),
    ("V2: GO to the sender drops strobes",
     "lane_go l &: c.Lane_cfg.dir &: c.Lane_cfg.samp_lane)",
     "lane_go l &: (c.Lane_cfg.dir |: vdd) &: (c.Lane_cfg.samp_lane |: c.Lane_cfg.ck_en))"),
    ("edge priority: edge 1 beats edge 0",
     "mux2 f0 (of_int ~width:2 0) (mux2 f1 (of_int ~width:2 1)",
     "mux2 f1 (of_int ~width:2 1) (mux2 f0 (of_int ~width:2 0)"),
    ("window lower bound exclusive", "(c17 >=: lo_adj |:", "(c17 >: lo_adj |:"),
    ("window upper bound exclusive", "(c17 <=: hi_adj)", "(c17 <: hi_adj)"),
    ('pin changes during entry are lost', '[ changed <-- changed_all\n',
     '[ changed <-- chg_now\n'),
    ("Check role drives the pins", "(act_en &: drive)\n        [ pout", "(act_en &: (drive |: vdd))\n        [ pout"),
    ("TIMEOUT logged every cycle, not once per visit",
     "&: (ic >: hdr.inv_hi) &: ~:(to_logged.value)", "&: (ic >: hdr.inv_hi)"),
    ("self-loop refetches the record", "~:self_loop\n", "~:(self_loop &: gnd)\n"),
    ('TX shift fills with 0', '      [ concat_msb [ vdd; select tx_sr.value 7 1 ]\n      ; concat_msb [ ones 2;',
     '      [ concat_msb [ gnd; select tx_sr.value 7 1 ]\n      ; concat_msb [ ones 2;'),
    ('RX MSB-first shift takes the wrong end', '[ concat_msb [ select rx_sr.value 6 0; a_rg.:(0) ]',
     '[ concat_msb [ a_rg.:(0); select rx_sr.value 6 0 ]'),
    ("coverage count wraps instead of saturating", "mux2 sum.:(8) (ones 8) (select sum 7 0)", "select sum 7 0"),
    ("open-drain pin drives high",
     "pins_oe = pins_en &: ~:(h.open_drain &: pin_val)",
     "pins_oe = pins_en"),
    ("Stress at_hi fires at lo", "; v_eq e.hi hi_adj\n", "; v_eq e.lo lo_adj\n"),
    ("clocks wrap instead of saturating", "when_ (tick &: (c.value <>:. 0xFFFF)) [ c <-- c.value +:. 1 ]",
     "when_ tick [ c <-- c.value +:. 1 ]"),
    ("one-flop synchroniser", "let pins_c = reg spec sync1 in", "let pins_c = sync1 in"),
    ("change age starts at 0", "(chg_now.:(p) &: ~:(changed.value.:(p)))\n                     [ a <--. 1 ]",
     "(chg_now.:(p) &: ~:(changed.value.:(p)))\n                     [ a <--. 0 ]"),
    ("second-change age starts at 0", "&: ~:(multi.value.:(p)))\n                     [ a <--. 1 ]",
     "&: ~:(multi.value.:(p)))\n                     [ a <--. 0 ]"),
    ('FIFO full one entry early', 'let small_fifo spec ~depth ~push ~pop ~d =\n  let ab = Int.ceil_log2 depth in\n  let used = wire (ab + 1) in\n  let full = used ==:. depth in',
     'let small_fifo spec ~depth ~push ~pop ~d =\n  let ab = Int.ceil_log2 depth in\n  let used = wire (ab + 1) in\n  let full = used ==:. depth - 1 in'),
    ("FIFO empty from used's low bits (full reads as empty)", "let empty = used ==:. 0 in",
     "let empty = select used (ab - 1) 0 ==:. 0 in"),
    ("recover jumps to the start location", "cur_loc <-- recover_lat.value", "cur_loc <-- h.start_loc"),
    ("irq_ack ignored", "when_ h.irq_ack [ irq_flag <--. 0 ]", "when_ gnd [ irq_flag <--. 0 ]"),
    ("UNEXPECTED ignores the watch mask", "(changed_all &: hdr.watch <>:. 0)", "(changed_all <>:. 0)"),
    ('data flag inversion ignored', '    mux e.flag flags_e ^: e.flag_inv\n',
     '    mux e.flag flags_e\n'),
    ("ignore age in windows (entry-time changes judged at the EVAL clock)",
     "let a17 = uresize age_next (clock_bits + 1) in", "let a17 = zero (clock_bits + 1) in"),
    ("no floor at 0 for a clock reset after the change", "|: (e.lo ==:. 0)) &: (c17 <=: hi_adj)",
     "|: gnd) &: (c17 <=: hi_adj)"),
    # AMBIGUOUS (test_ambiguous.ml, formal P7)
    ('AMBIGUOUS: suppression dropped', '(e.chg_mask &: multi_eff ==:. 0) &: may_fire &: late_ok e)',
     '(e.chg_mask &: multi_eff ==:. 0) &: (may_fire |: vdd) &: late_ok e)'),
    # WO-1.1 log write stage (test_drops.ml "violation log write stage")
    ("staged log entry dropped by stop", "  vlog_push <== reg spec viol_now;",
     "  vlog_push <== (reg spec viol_now &: ~:(h.stop));"),
    ("staged log data taken a cycle late", "  vlog_d <== reg spec (concat_msb",
     "  vlog_d <== reg spec @@ reg spec (concat_msb"),
    # coverage collisions (2026-12-17; test_drops.ml "coverage collisions")
    ("coverage: a collision never drops",
     "let drop_now = wt_want &: ~:wt_put in",
     "let drop_now = gnd &: wt_want &: ~:wt_put in"),
    ("coverage: a drop is not counted", "[ vlog_drop; drop_now |: tr_lost ]", "[ vlog_drop; tr_lost ]"),
    ("coverage: a drop does not set cov_overrun", "; when_ (drop_now |: tr_lost) [ cov_ovr <--. 1 ]", "; when_ tr_lost [ cov_ovr <--. 1 ]"),
    ("coverage: the same edge again is not merged", "let merge_now = cov_fire &: s1_v.value &:", "let merge_now = gnd &: cov_fire &: s1_v.value &:"),
    ("coverage: a start does not clear cov_overrun",
     "vlog_ovf <--. 0; cov_ovr <--. 0 ]",
     "vlog_ovf <--. 0 ]"),
    # WO-1.2 engine RX push stage (test_drops.ml "engine RX push stage")
    ("staged engine RX push dropped by stop",
     "reg spec (push_byte &: own_rx) -- \"f_eng_push\"",
     "(reg spec (push_byte &: own_rx) &: ~:(h.stop)) -- \"f_eng_push\""),
    ('staged RX byte from the cycle before the action', '[ lane_push 1; eng_push, eng_d ]',
     '[ lane_push 1; eng_push, reg spec eng_d ]'),
    ("AMBIGUOUS only when no edge fires", "  let viol_now = timeout_now |: unexp_now |: amb_now in",
     "  let viol_now = timeout_now |: unexp_now |: (amb_now &: ~:any_fire) in"),
    ("AMBIGUOUS: chg_mask left out of the relevant mask",
     "(fun e v -> mux2 v e.chg_mask (zero 8))",
     "(fun e v -> mux2 v (e.chg_mask &: zero 8) (zero 8))"),
    # host access rules (test_host_access.ml, formal P8 / P9)
    ("store write while running reaches the SRAM", "let store_we = h.rec_we &: in_idle &: ~:(sweeping.value) in",
     "let store_we = h.rec_we &: ~:(sweeping.value) in"),
    ("recover jumps to the live recover_loc", "cur_loc <-- recover_lat.value", "cur_loc <-- h.recover_loc"),
    ("coverage read while running returns SRAM data",
     "; cov_rdata = mux2 (in_idle &: ~:(sweeping.value)) i.ram.cov_rdata (zero 32)",
     "; cov_rdata = mux2 ~:(sweeping.value) i.ram.cov_rdata (zero 32)"),
    ("host_err cause: last cause wins", "[ when_ (err_now &: ~:(host_err.value)) [ host_err <--. 1; host_err_cause <-- err_cause ] ]",
     "[ when_ err_now [ host_err <--. 1; host_err_cause <-- err_cause ] ]"),
    ("stop leaves the lanes running",
     "own_lane l &: cmd_is Lane_cmd.reset |: stop_now |:",
     "own_lane l &: cmd_is Lane_cmd.reset |:"),
    # image validation (test_image.ml, formal P10 / P11)
    ("image_valid set by a crc_expect write", "when_ (store_we |: h.crc_expect_we |: spec_we) [ image_valid <--. 0 ]",
     "when_ (store_we |: spec_we) [ image_valid <--. 0 ]; when_ h.crc_expect_we [ image_valid <--. 1 ]"),
    ("the image check sweep skips the last word", "let sw_last = sw_cnt.value ==: spec_end in", "let sw_last = sw_cnt.value ==: (spec_end -:. 16) in"),
    ("start allowed while the image is invalid",
     "let start_go = h.start &: image_valid.value &: locs_ok",
     "let start_go = h.start &: locs_ok"),
    ('send_bit drives the inverted bit', '(log_shift sll tx_sr.value we.tx_pin &: tmask)',
     '(log_shift sll ~:(tx_sr.value) we.tx_pin &: tmask)'),
    ("timestamp counter is only 24 bits", 'reg_fb spec ~width:32 ~f:(fun t -> t +:. 1) -- "ts_reg"',
     'reg_fb spec ~width:32 ~f:(fun t -> uresize (select t 23 0 +:. 1) 32) -- "ts_reg"'),
    ("the timestamp skips a count when it is odd", 'reg_fb spec ~width:32 ~f:(fun t -> t +:. 1) -- "ts_reg"',
     'reg_fb spec ~width:32 ~f:(fun t -> t +: uresize (lsb t) 32 +:. 1) -- "ts_reg"'),
    ("logged timestamp borrow register is only 21 bits", '(x -:. 1) x) -- "ts_hi_m1_n")',
     '(uresize (select x 20 0 -:. 1) 29) x) -- "ts_hi_m1_n")'),
]

# bit lanes in the engine (test_lockstep.ml lane push collisions, test_can.ml)
MUTANTS += [
    # F-05, test/test_reset_interrupt.ml: a register the reset misses
    ("reset: image_valid not cleared by reset",
     "  let image_valid = rv 1 in", "  let image_valid = Variable.reg (Reg_spec.create ~clock:i.clock ()) ~width:1 in"),
    ("reset: a coverage update in flight is written after the reset",
     "  let s2_v = rv 1 in", "  let s2_v = Variable.reg (Reg_spec.create ~clock:i.clock ()) ~width:1 in"),
]
MUTANTS += [
    # data flag 6 = parity of rx_sr (2026-12-05; test_uart_parity.ml, formal P16)
    ("flag 6: parity of rx_sr[6:0] only", "mux2 h.par_run par_now (xor_all rx_sr.value) in",
     "mux2 h.par_run par_now (xor_all (select rx_sr.value 6 0)) in"),
    ("flag 6: back to lfsr[0]", "    ; flag6\n", "    ; lfsr.value.:(0) |: (flag6 &: gnd)\n"),
    # tick ages and resets from a change (R1, R1b, 2026-12-06; test_change_age.ml, formal P17 / P18)
    ("R1: tick ages count every cycle (the old cycle age)", "(mux2 (changed.value.:(p) &: (a.value <>:. age_max) &: tick) (a.value +:. 1) a.value))", "(mux2 (changed.value.:(p) &: (a.value <>:. age_max)) (a.value +:. 1) a.value))"),
    ("R1: a new change's tick age starts at 1 whatever the tick", "        (chg_now.:(p) &: ~:(changed.value.:(p)))\n        (uresize tick age_bits)", "        (chg_now.:(p) &: ~:(changed.value.:(p)))\n        (of_int ~width:age_bits 1)"),
    ("R1b: a reset by a change-waiting edge gives 0", "    mux2 entry_now (zero age_bits) (mux winner (List.map adj ~f:(fun (a, _, _) -> a)))", "    mux2 (entry_now |: vdd) (zero age_bits) (mux winner (List.map adj ~f:(fun (a, _, _) -> a)))"),
    # partial push (R2, 2026-12-06; test_partial_push.ml, formal P19)
    ("R2: a partial push with nothing shifted pushes rx_sr",
     "reg spec (push_byte &: own_rx) --",
     "reg spec (push_now &: (~:partial |: vdd) &: own_rx) --"),
    ("R2: alignment ignores the direction (always left)",
     "mux2 rx_msb.value (sll rx_sr.value k) (srl rx_sr.value k)", "mux2 (rx_msb.value |: ~:(rx_msb.value)) (sll rx_sr.value k) (srl rx_sr.value k)"),
    ("R2: a push does not clear rx_n", "; c2 Rx_op.push, [ rx_n <--. 0 ]", "; c2 Rx_op.push, []"),
    ('R2: rx_n does not saturate at 8 (LSB-first shifts)', '    mux2 (sum >:. 8) (of_int ~width:4 8) (select sum 3 0)',
     '    mux2 (sum >:. 15) (of_int ~width:4 8) (select sum 3 0)'),
    ("R2: the partial push stages rx_sr, not the aligned byte",
     "let eng_d = reg spec eng_byte in", "let eng_d = reg spec (mux2 (partial &: gnd) aligned rx_sr.value) in"),
    # frame-end mark (R3, 2026-12-06; test_tx_mark.ml, test_spi_host.ml, formal P20)
    ("R3: a bit-reversed load does not take the mark",
     "(act_en &: ((a_tx_op ==:. Tx_op.load) |: (a_tx_op ==:. Tx_op.load_rev)))\n        [ tx_last",
     "(act_en &: (a_tx_op ==:. Tx_op.load))\n        [ tx_last"),
    ("R3: an empty-FIFO load keeps the old mark",
     "[ tx_last <-- (~:tb_load &: ~:my_empty &: tx_q9.:(8)) ]",
     "[ tx_last <-- (~:tb_load &: tx_q9.:(8)) ]"),
    ("R3: the mark is not stored (FIFO bit 8 from tx_data)", "(concat_msb [ h.tx_mark; h.tx_data ])", "(concat_msb [ h.tx_data.:(0); h.tx_data ])"),
    ("R3: flag 0 inverted reads never (the old meaning)", "(~:((e.flag ==:. 0) &: e.flag_inv &: tx_last.value))", "(~:((e.flag ==:. 0) &: e.flag_inv &: tx_last.value &: gnd))"),
    ("R3: always (flag 0) reads the mark", "(~:((e.flag ==:. 0) &: e.flag_inv &: tx_last.value))", "(~:((e.flag ==:. 0) &: tx_last.value))"),
    ("R1b: the reset takes edge 0's age, not the winner's",
     "(mux winner (List.map adj ~f:(fun (a, _, _) -> a)))",
     "(mux (zero 2 |: (winner &: zero 2)) (List.map adj ~f:(fun (a, _, _) -> a)))"),
    ("RX FIFO: lane 0 data replaced when the engine waits",
     "rx_push_d <== mux2 l0_push l0_data (mux2 acc1 (dat b1) (dat b2));",
     "rx_push_d <== mux2 (l0_push &: ~:(req b2)) l0_data (mux2 acc1 (dat b1) (dat b2));"),
    ("wait buffer forgets a push that lost", "[ when_ (~:(bv.value) &: n) [ bv <--. 1; bd <-- nd ] ]", "[ ]"),
    ("pin source 'lane 0 AND engine' ignores the engine", "[ e; l0; ~:l0; l0 &: e;", "[ e; l0; ~:l0; l0;"),
    ("prescaler /8 counts every cycle", "; select pre.value 2 0 ==:. 7", "; vdd"),
    ("send_bit edges also command the lanes",
     "lane_cmd <== mux2 (any_fire &: ~:(we.tx_pin_en)) we.tx_pin (zero 3);",
     "lane_cmd <== mux2 any_fire we.tx_pin (zero 3);"),
    ('lane flags read as 0', '    @ List.mapi lane_flags ~f:(fun k f ->\n', '    @ List.mapi lane_flags ~f:(fun k f ->\n      let f = f &: gnd in\n'),
    # section 3 and 4 of review-fixes.md (test_tx_collision.ml, test_drops.ml)
    ("tx_collision never set", "[ when_ tx_collision_now [ tx_collision <--. 1 ] ]",
     "[ when_ (tx_collision_now &: gnd) [ tx_collision <--. 1 ] ]"),
    ("drop counter wraps instead of saturating", "when_ (ev &: (c.value <>:. 255))", "when_ ev"),
    ("engine push into a full RX FIFO not counted", "; buf_drop_of 1 |: (acc2 &: rx_full)", "; buf_drop_of 1"),
    ("RX watermark compared with >", "rx_used >=: uresize", "rx_used >: uresize"),
    ("TX watermark ignores its enable", "(h.tx_wm_en &: (tx_used", "(vdd &: (tx_used"),
    # lane formal property L4 (formal/spex_props.sv); the second also test_can.ml (CAN TX on lane 1)
    ("pin source select read from the next pin's field", "select h.pin_src ((3 * p) + 2) (3 * p) ] in",
     "select h.pin_src ((3 * ((p + 1) % 8)) + 2) (3 * ((p + 1) % 8)) ] in"),
    ("pin source 'lane 1 AND engine' reads lane 0", "~:l1; l1 &: e ]", "~:l1; l0 &: e ]"),
    # CAN -> UART bridge route (test_bridge.ml; formal P12)
    ("rx_to_tx ignored: lane bytes stay in the RX FIFO", "let to_tx = h.rx_to_tx &: (l0_push |: acc1) in",
     "let to_tx = gnd &: (l0_push |: acc1) in"),
    # packet mode (test_packet.ml, test_spi_host.ml; formal P13-P15)
    ("lane 0 has the store port during FETCH", "let g0 = free &: req u0 in", "let g0 = req u0 in"),
    ("lane write lets bytes into the spec region", "&: (addr >=: spec_end) in", "in"),
    ("RX region check ignores pkt_len", "let room = (p.value <: pk.len) &:", "let room ="),
    # whole bytes never meet a full register (ENGINE.md, One-cycle byte writes, rule 9), END's partial byte does
    ("lane write register overwritten while full", "let accept = push &: (~:(u.wv.value) |: written) &: u.room in",
     "let accept = push &: u.room in"),
    ("lane byte written one address on", "; u.wa <-- select u.addr 11 0", "; u.wa <-- select (u.addr +:. 1) 11 0"),
    # version 3, one-cycle byte writes (test_store_port.ml, test_packet.ml, lockstep; formal P14, P34, P35)
    ('the engine also reads in the last FETCH cycle', 'else ovf)) |: (late &:',
     'else vdd)) |: (late &:'),
    ("byte write: read enable high in the write cycle", "let pkt_re = (g0 |: g1 |: g_tr |: gh) &: ~:wgrant in", "let pkt_re = g0 |: g1 |: g_tr |: gh in"),
    ("byte write: the mask bit of the next byte", "(select h.rec_waddr 3 0) (select pkt_a 3 0))\n", "(select h.rec_waddr 3 0) (select pkt_a 3 0 +:. 1))\n"),
    ("byte write: the whole word is written", "rec_bm = binary_to_onehot (mux2 store_we (select h.rec_waddr 3 0) (select pkt_a 3 0))",
     "rec_bm = mux2 store_we (binary_to_onehot (select h.rec_waddr 3 0)) (ones 16)"),
    # exclusive or, so that lane 1's register stays in use, else its nets vanish and P14 refuses to run (NO SUCH NET; seen on GitHub 2026-12-27)
    ("byte write: lane 1's byte from lane 0's register", "(mux2 g1 u1.wd.value (mux2 tb_wv", "(mux2 g1 (u0.wd.value ^: u1.wd.value) (mux2 tb_wv"),
    ("byte write: the port rests a cycle after a grant", "let free = ~:engine_port in",
     "let rest = wire 1 in\n  rest <== reg spec ((u0.rx_req |: u1.rx_req |: host_v.value) &: ~:engine_port &: ~:rest);\n  let free = ~:engine_port &: ~:rest in"),
    ("byte write: lane 1 wins over lane 0",
     "let g0 = free &: req u0 in\n  let g1 = free &: ~:(req u0) &: req u1 in", "let g1 = free &: req u1 in\n  let g0 = free &: ~:(req u1) &: req u0 in"),
    ("byte write: the host wins over lane 1",
     "let g1 = free &: ~:(req u0) &: req u1 in\n",
     "let g1 = free &: ~:(req u0) &: ~:(host_v.value) &: req u1 in\n"),
    ("lane byte dropped although its register is written in that cycle", "let accept = push &: (~:(u.wv.value) |: written) &:", "let accept = push &: ~:(u.wv.value) &:"),
    ("dropped lane byte not counted", "|: lane_lost 1 |: List.nth_exn pkt_drop 1", "|: lane_lost 1"),
    ("TX lane starts before its head is full", "List.nth_exn pkt_ready l <== (hv.value |: ~:room);",
     "List.nth_exn pkt_ready l <== vdd;"),
    ("spec_locs write keeps a waiting host request", "      ; when_ spec_we [ host_v <--. 0 ]\n", ""),
    # a lane byte waiting at a spec_locs write: test_port_corners.ml; formal P8 too
    ("spec_locs write keeps a waiting lane byte", "      ; when_ spec_we [ u.wv <--. 0 ]\n", ""),
    ("shared byte index taken from the host's address", "; rd_idx <-- select pkt_a 3 0", "; rd_idx <-- select host_a.value 3 0"),
    # R5 RX frame commit (test_rx_commit.ml; lockstep for the wait-buffer cases)
    ("R5: commit ignored (nothing ever committed)", "rc <== reg spec (mux2 (~:mode |: (commit &: ~:rewind)) used_next rc_pop)",
     "rc <== reg spec (mux2 (~:mode |: (commit &: gnd)) used_next rc_pop)"),
    ("R5: violation rewind ignored",
     "rx_rewind <== (vlog_push &: h.rx_commit &: reg spec own_rx);",
     "rx_rewind <== (vlog_push &: gnd);"),
    ("R5: rewind also with rx_commit off",
     "rx_rewind <== (vlog_push &: h.rx_commit &: reg spec own_rx);",
     "rx_rewind <== (vlog_push &: reg spec own_rx);"),
    ("R5: host empty from the fill level", "let hempty = rc ==:. 0 in", "let hempty = used ==:. 0 in"),
    ("R5: watermark counts uncommitted bytes", "mux rp mem, hempty, full, push &: full, rc, bad\n", "mux rp mem, hempty, full, push &: full, used, bad\n"),
    ("R5: waiting engine byte loses its commit", "[ bc <-- (~:acc2 &: sc) ]", "[ bc <--. 0 ]"),
    ("R5: commit without a byte ignored", "(~:bv2 &: sc &: (~:sv |: acc2))", "(~:bv2 &: sc &: sv &: acc2)"),
    ("R5: rewind keeps the engine's waiting byte", "(if k = 1 then if_ rx_rewind [ bv <--. 0 ] [ upd ] else upd)", "(if k = 1 then upd else upd)"),
    # R6 general counter (test_counter.ml)
    ("R6: op 2 loads 7, not cnt_a", "mux2 h.cnt_updown (cnt.value +:. 1) h.cnt_a; h.cnt_b ]",
     "mux2 h.cnt_updown (cnt.value +:. 1) (of_int ~width:8 7); h.cnt_b ]"),
    ("R6: up/down op 2 decrements", "mux2 h.cnt_updown (cnt.value +:. 1) h.cnt_a; h.cnt_b ]",
     "mux2 h.cnt_updown (cnt.value -:. 1) h.cnt_a; h.cnt_b ]"),
    ("R6: op 3 loads cnt_a", "mux2 h.cnt_updown (cnt.value +:. 1) h.cnt_a; h.cnt_b ]",
     "mux2 h.cnt_updown (cnt.value +:. 1) h.cnt_a; h.cnt_a ]"),
    # R7 byte CRC unit (test_crc_unit.ml)
    ("R7: CRC-8 polynomial 0x05", "(sll c 1 ^: of_int ~width:8 0x07)", "(sll c 1 ^: of_int ~width:8 0x05)"),
    ("R7: Modbus initial value 0", "let crc_init = mux2 (crc_mode ==:. 2) (ones 16) (zero 16) in",
     "let crc_init = mux2 (crc_mode ==:. 2) (zero 16) (zero 16) in"),
    ("R7: Modbus not reflected (shifts left)", "mux2 c.:(0) (srl c 1 ^: of_int ~width:16 0xA001) (srl c 1))",
     "mux2 c.:(15) (sll c 1 ^: of_int ~width:16 0x8005) (sll c 1))"),
    ("R7: sum check compares after the byte", "(select c0 7 0 ==: crc_b)", "(select crc_new 7 0 ==: crc_b)"),
    ("R7: fresh start ignored", "let c0 = mux2 crc_fresh.value crc_init crc_reg.value in", "let c0 = crc_reg.value in"),
    ("R7: init edge ignored",
     "let crc_fresh_set = crc_commit |: crc_rewind |: crc_init_edge in",
     "let crc_fresh_set = crc_commit |: crc_rewind |: (crc_init_edge &: gnd) in"),
    ("R7: source select swapped",
     "let crc_v = mux2 h.crc_cfg.:(2) tx_ld crc_push in\n  let crc_b = mux2 h.crc_cfg.:(2) tx_ld_d eng_d in",
     "let crc_v = mux2 h.crc_cfg.:(2) crc_push tx_ld in\n  let crc_b = mux2 h.crc_cfg.:(2) eng_d tx_ld_d in"),
    ("R7: flag 14 ignores the CRC unit",
     "then mux2 (select h.crc_cfg 1 0 <>:. 0) (crc_good.value",
     "then mux2 gnd (crc_good.value"),
    # version 3: the entry without fetch-ahead (test_speed_table.ml, test_lockstep.ml; P24)
    ('V3 entry: the entry runs one beat early', '(beat.value ==:. Layout.entry - 1)',
     '(beat.value ==:. Layout.entry - 2)'),
    ("V3 entry: the last beat's word is not taken", "when_ (~:in_compute &: (beat.value ==:. k + 1)) [ b <-- rec_rd ]", "when_ (~:in_compute &: (beat.value ==:. k + 1) &: (beat.value <>:. beats)) [ b <-- rec_rd ]"),
    ('V3 entry: beats 2 and 3 are read swapped', '(concat_msb [ mux2 beat.value.:(1) rec_ovf rec_main; beat.value.:(0) ])',
     '(concat_msb [ mux2 beat.value.:(1) rec_ovf rec_main; beat.value.:(0) ^: beat.value.:(1) ])'),
    # packet mode and the image check sweep (test_lockstep.ml, the packet runs, 2026-12-15)
    ("host packet request taken during the sweep", "let take = h.pkt_req &: ~:pkt_refused &: ~:(sweeping.value) in", "let take = h.pkt_req &: ~:pkt_refused in"),
    # M1 kept changes (test_keep_chg.ml; P23)
    ("M1: kept never cleared by a use", "(changed_all &: ~:(hdr.watch) &: ~:kept_used)", "(changed_all &: ~:(hdr.watch) &: ~:(kept_used &: zero 8))"),
    ("M1: kept one cycle only (not until used)", "(changed_all &: ~:(hdr.watch) &: ~:kept_used)", "((changed.value |: chg_now) &: ~:(hdr.watch) &: ~:kept_used)"),
    ("M1: kept not cleared by leaving the location", "changed.value |: chg_now |: (kept &: repeat in_eval 8)", "changed.value |: chg_now |: (kept &: repeat (in_eval |: vdd) 8)"),
    ("M1: watched changes kept", "(changed_all &: ~:(hdr.watch) &: ~:kept_used)", "(changed_all &: ~:(hdr.watch &: zero 8) &: ~:kept_used)"),
    ("M1: kept ignored by the guards", "changed.value |: chg_now |: (kept &: repeat in_eval 8)", "changed.value |: chg_now |: (kept &: zero 8)"),
    ("M1: keep_chg ignored (always on)", "           (in_eval &: h.keep_chg)\n", "           (in_eval &: (h.keep_chg |: vdd))\n"),
    # R8 multi-pin shift and drive (test_groups.ml, test_crc_unit.ml's 8-pin capture)
    ("R8: TX width ignored (one pin)", "(log_shift sll (wmask a_tw) we.tx_pin)", "(log_shift sll (wmask (a_tw &: zero 2)) we.tx_pin)"),
    ("R8: TX shift by one whatever the width", "mux2 entry_now (concat_msb [ vdd; select tx_sr.value 7 1 ]) a_tsh",
     "mux2 (entry_now |: vdd) (concat_msb [ vdd; select tx_sr.value 7 1 ]) a_tsh"),
    ("R8: TX width read with an RX op too", "let a_tw = mux2 (we.rx_op ==:. Rx_op.none) (select we.rx_pin 1 0) (zero 2) in",
     "let a_tw = mux2 (we.rx_op ==:. Rx_op.none |: vdd) (select we.rx_pin 1 0) (zero 2) in"),
    ("R8: RX group base ignored (every pin grouped)", "(mux2 (m_base ==: g_base) (select h.rx_group 4 3) (zero 2)) in",
     "(mux2 (m_base ==: g_base |: vdd) (select h.rx_group 4 3) (zero 2)) in"),
    ("R8: LSB-first group bits reversed", "      ; concat_msb [ select a_rg 3 0; select rx_sr.value 7 4 ]\n",
     "      ; concat_msb [ a_rg.:(0); a_rg.:(1); a_rg.:(2); a_rg.:(3); select rx_sr.value 7 4 ]\n"),
    ("R8: rx_n counts one per group shift", "    mux2 (sum >:. 8) (of_int ~width:4 8) (select sum 3 0)",
     "    ignore (sum : Signal.t);\n    mux2 (rx_n.value ==:. 8) (of_int ~width:4 8) (rx_n.value +:. 1)"),
]

# bit lane (test_lane.ml lockstep and loopback, test_can.ml)
# G2 RX group per edge (test_rx_map.ml)
MUTANTS += [
    ("G2: the map's base ignored", "let a_rg = log_shift srl (pins_s ^: repeat h.rx_inv 8) m_base &: wmask a_rw in", "let a_rg = log_shift srl (pins_s ^: repeat h.rx_inv 8) we.rx_pin &: wmask a_rw in"),
    ("G2: the map's width ignored", "let a_rw = mux2 (m_w <>:. 0) m_w (mux2", "let a_rw = mux2 (m_w <>:. 0) (zero 2) (mux2"),
    ("G2: the R8 group no longer applies", "(mux2 (m_base ==: g_base) (select h.rx_group 4 3) (zero 2))", "(mux2 (m_base ==: g_base) (zero 2) (zero 2))"),
]
SPI_MUTANTS_G2 = [
    ("G2: RX map resets to 0", "Variable.reg (Reg_spec.override spec ~reset_to:(of_int ~width:5 r)) ~width:5", "Variable.reg (Reg_spec.override spec ~reset_to:(of_int ~width:5 (r * 0))) ~width:5"),
    ("G2: RX map write to the wrong entry", "when_ (select a 2 0 ==:. k) [ r <-- select byte 4 0 ]", "when_ (select a 2 0 ==:. (7 - k)) [ r <-- select byte 4 0 ]"),
    ("G2: 0x38-0x3F read the map", "      (mux2\n         a.:(3)\n", "      (mux2\n         gnd\n"),
]

MUTANTS += [  # V1, trace mode (test_trace.ml, test_lockstep.ml, test_learn.ml)
    ("V1: gap restarts at 0 (adjacent changes give delta 0)", "mux2 tr_due (one 24) (tr_gap.value +:. 1)", "mux2 tr_due (zero 24) (tr_gap.value +:. 1)"),
    ("V1: no baseline entry", "tr_live &: (tr_first.value |: tr_change |:", "tr_live &: (tr_change |:"),
    ("V1: baseline entry with the old gap", "tw_gap <-- mux2 tr_first.value (zero 24) tr_gap.value", "tw_gap <-- tr_gap.value"),
    ("V1: marker one cycle early", "(tr_gap.value ==: ones 24)", "(tr_gap.value ==: ones 24 -:. 1)"),
    ("V1: no marker", "|: (tr_gap.value ==: ones 24)) in", ") in"),
    ("V1: mask ignored",
     "(chg_clk &: h.trace_mask <>:. 0)",
     "(chg_clk <>:. 0)"),
    ("V1: entry holds the levels one cycle late", "concat_msb [ tw_gap.value; pins_q ]", "concat_msb [ tw_gap.value; pins_s ]"),
    ("V1: writes on after full without wrap", "tr_due &: (~:(tr_full.value) |: h.trace_wrap)", "tr_due"),
    ("V1: wrap ignored", "tr_due &: (~:(tr_full.value) |: h.trace_wrap)", "tr_due &: ~:(tr_full.value)"),
    ("V1: lost changes not counted", "vlog_drop; drop_now |: tr_lost ]", "vlog_drop; drop_now ]"),
    ("V1: a marker after full counts as lost", "let tr_lost = tr_change &:", "let tr_lost = tr_due &:"),
    ("V1: lost changes do not set cov_overrun", "when_ (drop_now |: tr_lost) [ cov_ovr", "when_ drop_now [ cov_ovr"),
    ("V1: a start keeps the entry count", "tr_first <--. 1; tr_ptr <--. 0; tr_full", "tr_first <--. 1; tr_full"),
    ("V1: wrapped set by entry 256", "when_ tr_full.value [ tr_wrapped", "when_ (tr_full.value |: (tr_ptr.value ==: ones 8)) [ tr_wrapped"),
    ("V1: coverage updates during a traced run", "(any_fire |: cmp_fire) &: h.cover_en &: ~:(tr_on.value) in", "(any_fire |: cmp_fire) &: h.cover_en in"),
    ("V1: start allowed with trace and coverage",
     "let start_go = h.start &: image_valid.value &: locs_ok &: ~:(h.trace_en &: h.cover_en) in",
     "let start_go = h.start &: image_valid.value &: locs_ok in"),
    ("V1: the engine sees no pin change while trace is on", "let changed_all = changed.value |: chg_now |:", "let changed_all = changed.value |: (chg_now &: ~:(repeat h.trace_en 8)) |:"),
    ("V1: access during the last entry's write not refused", "            |: ((h.cov_we |: h.cov_re) &: tw_v.value)\n", ""),
    ("V1: a host write redirects the last entry", "mux2 tw_v.value tw_addr.value (", "mux2 (tw_v.value &: ~:(h.cov_we)) tw_addr.value ("),
]
LANE_MUTANTS = [
    # V4 (2026-12-22): Ethernet align mode (test_align.ml, test_lockstep.ml)
    ("V4: a hunting lane stores bytes", "rx_data &: ~:(hunt.value) &: data_avail in", "rx_data &: data_avail in"),
    ("V4: a hunting lane takes CRC bits", "rx_data &: ~:(hunt.value) &: ~:data_avail", "rx_data &: ~:data_avail"),
    ("V4: a hunting lane goes Done", "let rx_finish = rx_step &: ~:(hunt.value) &:", "let rx_finish = rx_step &:"),
    ("V4: the pattern compared a bit late", "let sync_match = (sr_next ^: c.sync)", "let sync_match = (sr.value ^: c.sync)"),
    ("V4: the pattern's mask ignored", "let sync_match = (sr_next ^: c.sync) &: c.sync_mask ==:. 0 in", "let sync_match = (sr_next ^: c.sync) ==:. 0 in"),
    ("V4: hunting never ends", "[ sync_hit <--. 1; hunt <--. 0 ]", "[ sync_hit <--. 1 ]"),
    ("V4: hunting never ends in residual mode", "((~:(c.crc_resid) |: hunt.value) &: sync_match)", "(~:(c.crc_resid) &: sync_match)"),
    ("V4: GO does not start hunting", "; hunt <-- (is_rx &: c.align)", "; hunt <--. 0"),
    ("V4: no half-bit correction", "slip <-- (hunt.value &: ~:sync_match &: no_mid)", "slip <-- (hunt.value &: ~:sync_match &: no_mid &: gnd)"),
    ("V4: the half-bit correction also inside a frame", "slip <-- (hunt.value &: ~:sync_match &: no_mid)", "slip <-- (c.align &: ~:sync_match &: no_mid)"),
    ("V4: the matching bit can arm the correction", "slip <-- (hunt.value &: ~:sync_match &: no_mid)", "slip <-- (hunt.value &: no_mid)"),
    ("V4: a change in the sample cycle not seen", "~:(mbit_v.value) &: ~:at_mid in", "~:(mbit_v.value) in"),
    ("V4: GO keeps the correction armed", "        ; slip <--. 0\n", ""),
    ("V4: the corrected change taken as a bit start", "mux2 slip_edge mid (mux2 resync", "mux2 slip_edge (zero 16) (mux2 resync"),
    ("V4: the corrected change gives no bit", "[ when_ (at_mid |: slip_edge) [", "[ when_ at_mid ["),
    ("V4: the half cycle wrong after a correction", "when_ slip_edge [ hoff <-- early;", "when_ slip_edge [ hoff <-- ~:early;"),
    ("V4: only half of the CRC-32 residual compared", "(crc.value ==: of_int ~width:32 crc32_residual)", "(select crc.value 31 16 ==: of_int ~width:16 (crc32_residual lsr 16))"),
    ("V4: the residual still compared with the pattern", "          <-- mux2\n                c.align\n", "          <-- mux2\n                gnd\n"),
    ("V4: END pushes the idle bits", "is_rx &: ~:(c.align) &: (bitpos_after", "is_rx &: (bitpos_after"),
    ("V4: GO lets the old frame's byte into the next", "reg spec (push &: ~:(i.go &: c.align)) in", "reg spec push in"),
    # V2 (2026-12-22): lane clock output (test_clock.ml, test_lane.ml, test_lockstep.ml)
    ('V2: the clock stays active after the last bit (cpha 0)', 'when_ (tx_step &: has_clock) [ act <-- (has_slot &: c.cpha); ck_slot', 'when_ (tx_step &: has_clock) [ when_ (has_slot |: c.cpha) [ act <-- (has_slot &: c.cpha) ]; ck_slot'),
    ('V2: a clock pulse without a bit', 'when_ (tx_step &: has_clock) [ act <-- (has_slot &: c.cpha); ck_slot <-- has_slot ]', 'when_ (tx_step &: has_clock) [ act <-- (has_slot &: c.cpha); ck_slot <--. 1 ]'),
    ('V2: cpha ignored at the sampling edge', 'when_ ck_mid [ act <-- ~:(c.cpha) ]', 'when_ ck_mid [ act <--. 1 ]'),
    ('V2: cpol ignored', 'ck = c.cpol ^: act.value', 'ck = act.value'),
    ('V2: END leaves the clock active', 'when_ (rb_check |: i.end_ |: i.go |: i.reset) [ act', 'when_ (rb_check |: i.go |: i.reset) [ act'),
    ('V2: GO leaves the clock active', 'when_ (rb_check |: i.end_ |: i.go |: i.reset) [ act', 'when_ (rb_check |: i.end_ |: i.reset) [ act'),
    ('V2: a lane reset leaves the clock active', 'when_ (rb_check |: i.end_ |: i.go |: i.reset) [ act', 'when_ (rb_check |: i.end_ |: i.go) [ act'),
    ('V2: a readback error leaves the clock active', 'when_ (rb_check |: i.end_ |: i.go |: i.reset) [ act', 'when_ (i.end_ |: i.go |: i.reset) [ act'),
    ('V2: ck_en ignored', 'let has_clock = ~:is_rx &: c.ck_en &:', 'let has_clock = ~:is_rx &:'),
    ('V2: clock made with clk_pin_en set', 'let has_clock = ~:is_rx &: c.ck_en &: ~:(c.clk_pin_en) in', 'let has_clock = ~:is_rx &: c.ck_en in'),
    ('V2: samp_lane reaches a sending lane', 'let by_lane = is_rx &: c.samp_lane in', 'let by_lane = c.samp_lane in'),
    ('V2: a pin edge wins over the strobe', 'mux2 by_lane i.samp (mux2 c.clk_edge', 'mux2 (by_lane &: ~:(c.clk_pin_en)) i.samp (mux2 c.clk_edge'),
    ('V2: the receiver waits for a data edge first', '(is_rx &: ~:ext |: i.pkt_tx)', '(is_rx &: ~:(c.clk_pin_en) |: i.pkt_tx)'),
    # WO-1.2 round 2 END push stage (test_drops.ml "lane END push stage")
    ("END's staged push dropped by a lane reset (stop)", "  let end_push_r = reg spec end_push in",
     "  let end_push_r = reg spec end_push &: ~:(i.reset) in"),
    ("staged push takes the shift input, not the held byte", "  ; push_data = byte.value",
     "  ; push_data = byte_rx"),
    # WO-1.2 round 3 byte push stage (test_drops.ml "lane byte push stage")
    ("staged byte push dropped by a lane reset (stop) in the next cycle", "  let push_r = reg spec (push &: ~:(i.go &: c.align)) in",
     "  let push_r = reg spec (push &: ~:(i.go &: c.align)) &: ~:(i.reset) in"),
    ("byte push dropped by GO in its own cycle", "  let push_r = reg spec (push &: ~:(i.go &: c.align)) in",
     "  let push_r = reg spec (push &: ~:(i.go)) in"),
    ("byte pushed in its own cycle (stage bypassed)", "  ; push = push_r |: end_push_r",
     "  ; push = push |: (push_r &: gnd) |: end_push_r"),
    ("stuff bit one bit early", "let stuff_due = stuff_on &: (run.value ==: c.stuff_len) in",
     "let stuff_due = stuff_on &: (run.value ==: c.stuff_len -:. 1) in"),
    ("stuff bit not complemented", "mux2 (c.stuff ==:. 1) ~:(last.value) gnd", "mux2 (c.stuff ==:. 1) last.value gnd"),
    ("RX stuff bit taken as a data bit", "let rx_data = ~:stuff_due in", "let rx_data = vdd in"),
    ("CRC feedback ignores the bit", "let fb = b ^: crc.value.:(31) in", "let fb = (b &: gnd) ^: crc.value.:(31) in"),
    ("CRC inversion ignored", "let crc_bit = crc.value.:(31) ^: c.crc_inv in", "let crc_bit = crc.value.:(31) in"),
    ("readback never compares", "&: sample &: (d <>: out.value)", "&: sample &: gnd &: (d <>: out.value)"),
    ("lost arbitration and bit error swapped", "mux2 out.value (of_int ~width:3 4) (of_int ~width:3 2)",
     "mux2 out.value (of_int ~width:3 2) (of_int ~width:3 4)"),
    ("RX never resynchronises", "let resync = edge_rx &: (in_armed |: ~:manch) in", "let resync = edge_rx &: in_armed in"),
    ("fractional carry dropped", "[ acc <-- select s 7 0; extra <-- s.:(8) ]", "[ acc <-- select s 7 0 ]"),
    ("lane: RX MSB-first shift takes the wrong end", "(concat_msb [ select byte.value 6 0; rbit ])",
     "(concat_msb [ rbit; select byte.value 6 0 ])"),
    ("END drops the partial byte", "&: (bitpos_after <>:. 0) &: ~:push in", "&: (bitpos_after <>:. 0) &: ~:push &: gnd in"),
    ("NRZI decode inverted", "(d ==: prev.value)", "(d <>: prev.value)"),
    ("a partial RX byte lost at stop is not counted", "i.reset &: ~:(i.end_) &: is_rx", "i.reset &: gnd &: is_rx"),
    ("RX Done before a trailing stuff bit", "&: left_done &: ~:stuff_after in", "&: left_done &: ~:(stuff_after &: gnd) in"),
    # CAN -> UART bridge: header skip and DLC length field (test_bridge.ml)
    ("skip one bit short (18 for CAN)", "(select cnt.value 5 0 >=: c.skip)", "(select cnt.value 5 0 >=: c.skip -:. 1)"),
    ("skip one bit long (20 for CAN)", "(select cnt.value 5 0 >=: c.skip)", "(select cnt.value 5 0 >: c.skip)"),
    ("skipped bits left out of the CRC", "[ when_ crc_in [ crc <-- crc_next rbit ]",
     "[ when_ (crc_in &: past_skip) [ crc <-- crc_next rbit ]"),
    ("length field read one bit late", "(select cnt.value 5 0 ==: c.len_pos))", "(select cnt.value 5 0 ==: c.len_pos +:. 1))"),
    ("len_max ignored", "let n = mux2 (f >: c.len_max) c.len_max f in", "let n = f in"),
    # lane-private pin registers (review T1)
    ("data pin register one cycle late (fed from pins_s)", "let d = reg spec (pin c.data_pin i.sync1) in",
     "let d = reg spec (reg spec (pin c.data_pin i.sync1)) in"),
    ("dq fed from d's input (no data edge ever seen)", "let dq = reg spec d in", "let dq = d in"),
    ("cq fed from cs's input (no clock edge ever seen)", "let cq = reg spec cs in", "let cq = cs in"),
    # CRC residual mode (review F1)
    ("residual mode: CRC start (len_pos) ignored",
     "    ~:(c.crc_resid) |: (select cnt.value 15 6 <>:. 0) |: (select cnt.value 5 0 >=: c.len_pos)", "    vdd"),
    ("residual compared in the push cycle (byte's last bit not in)",
     "        resid_chk.value\n        [ crc_ok\n", "        (push &: c.crc_resid)\n        [ crc_ok\n"),
    ("residual crc_ok sticky (only ever set)",
     "                ((select crc.value 31 16 ^: c.sync) &: c.sync_mask ==:. 0)\n",
     "                (crc_ok.value |: ((select crc.value 31 16 ^: c.sync) &: c.sync_mask ==:. 0))\n"),
    ("residual compares the CRC's low half", "(select crc.value 31 16 ^: c.sync)", "(select crc.value 15 0 ^: c.sync)"),
    ("sync_hit not suppressed in residual mode", "((~:(c.crc_resid) |: hunt.value) &: sync_match)",
     "(sync_match)"),
    ("residual mode: len_en not ignored", "(c.len_en &: ~:(c.crc_resid) &: (select", "(c.len_en &: (select"),
    # Manchester RX phase tracker (WO-3.3; test_lane.ml jittered loopback, formal L7)
    ("tracker: advance without its threshold (phase runs away)", "  let inc = at_mid &: advance &: hoff.value in",
     "  let inc = at_mid &: hoff.value in"),
    ("tracker: half-cycle sample ignored (every change late)", "  let early = h ==: d in", "  let early = h ==: d &: gnd in"),
    ("tracker: the mid edge's level not used for the bit",
     "  let mbit_use = manch &: ~:ext &: mbit_v.value &: ~:at_mid in", "  let mbit_use = gnd in"),
    ("tracker: grid offset not flipped by a correction", "    ; when_ corr [ hoff <-- ~:(hoff.value) ]",
     "    ; when_ corr [ hoff <-- hoff.value ]"),
    ("tracker: window lower bound one cycle early", "let in_win = (q >+ win_lo) &: (q <+ win_hi) in",
     "let in_win = (q >+ (win_lo -:. 4)) &: (q <+ win_hi) in"),
    ("tracker: retard threshold two quarters late", "let retard = q >+ concat_msb [ gnd; mid; gnd; vdd ] in",
     "let retard = q >+ concat_msb [ gnd; mid; vdd; vdd ] in"),
    ("tracker: sample point not moved by a retard", "(mux2 dec (ph_m1 ==: samp_pt) (",
     "(mux2 dec (ph.value ==: samp_pt) ("),
]

# RTL batch 4, 2026-12-18 (test_batch4.ml, test_lockstep.ml)
MUTANTS += [
    ("B4: digest without the violation kind", "[ taken_q; viol_q; viol_kind_q;", "[ taken_q; viol_q; zero 2;"),
    ("B4: digest polynomial wrong", "of_int ~width:32 0x0040_0007", "of_int ~width:32 0x0040_0003"),
    ("B4: a start does not clear the digest", "(start_ok |: dig_clr)  (* dig_clr drops an event of the start's own cycle *)\n          [ digest <--. 0 ]",
     "(start_ok |: dig_clr)  (* dig_clr drops an event of the start's own cycle *)\n          []"),
    ("B4: digest misses violations without an edge", "[ when_ (taken_q |: viol_q) [ digest", "[ when_ taken_q [ digest"),
    ("B4: rx_inv inverts after the group shift (missing pins read 1)", "log_shift srl (pins_s ^: repeat h.rx_inv 8) m_base &: wmask a_rw in",
     "(log_shift srl pins_s m_base ^: repeat h.rx_inv 8) &: wmask a_rw in"),
    ("B4: running parity not restarted by crc_init", "&: ((we.rx_op ==:. Rx_op.none) &: we.rx_pin.:(2) |: (", "&: ((we.rx_op ==:. Rx_op.none) &: gnd |: ("),
    ("B4: running parity not restarted by a start", "          (start_ok |: par_clr)\n", "          par_clr\n"),
    ("B4: running parity of the shifted-in group's first pin only", "par_g <-- mux2 rx_shift_now a_rg (zero 8)", "par_g <-- mux2 rx_shift_now (uresize (lsb a_rg) 8) (zero 8)"),
    ("B4: pre_entry ignored", "      @@ elif (pre_fix &: ent_rst.value.:(k))", "      @@ elif (pre_fix &: ent_rst.value.:(k) &: ~:(ent_rst.value.:(k)))"),
    ("B4: pre_entry restarts clocks the entry did not reset", "      @@ elif (pre_fix &: ent_rst.value.:(k))", "      @@ elif pre_fix"),
    ("B4: pre_entry leaves the tick ages", "mux2 (pre_fix &: (chg_now.:(p)", "mux2 (gnd &: (chg_now.:(p)"),
    ("B4: pre_entry drops the first tick", "[ c <-- uresize (pre_fix &: tick) clock_bits ]", "[ c <--. 0 ]"),
    ("B4: engine TX underrun not flagged", "fifo_load &: tx_empty |: reduce", "gnd |: reduce"),
    ("B4: lane TX underrun not flagged", "(List.map lanes ~f:(fun o -> o.Lane.O.under))", "(List.map lanes ~f:(fun _ -> gnd))"),
    ("B4: err_clear does not clear tx_underrun", "if_ h.err_clear [ tx_underrun <--. 0 ]", "if_ h.err_clear []"),
    ("B4: trip 3, the RX FIFO takes a byte when full", "  let do_push = push &: ~:full in\n  let do_pop = pop &: ~:hempty in", "  let do_push = push in\n  let do_pop = pop &: ~:hempty in"),
    # what each tripwire watches, broken (formal P27; the lockstep tests see the flag too)
    ("B4: trip 0, the Check role drives", "let drive = role.value ==:. Role.drive |: is_stress in", "let drive = vdd in"),
]
SPI_MUTANTS_B4 = [
    # V3 (2026-12-22): byte compares (test_match.ml, test_spec_rules.ml, test_nec.ml, test_sdi12.ml, test_lockstep.ml)
    ('V3: match8 reads trace_wrap', 'match8 = config2.value.:(7)', 'match8 = config2.value.:(6)'),
    ('V3: match_b written at 0x3F', '(select a 5 0 ==:. 0x3D)) [ match_b', '(select a 5 0 ==:. 0x3F)) [ match_b'),
    ('V3: match_mask resets to 0', 'let match_mask = Variable.reg (Reg_spec.override spec ~reset_to:(ones 8))', 'let match_mask = Variable.reg (Reg_spec.override spec ~reset_to:(zero 8))'),
    ('V3: match_mask not readable', 'pin_src_hi.value; match_mask.value ]', 'pin_src_hi.value; zero 8 ]'),
    ('V3: match_b not readable', 'st.trip ]; match_b.value;', 'st.trip ]; zero 8;'),
    ('V3: match_addr bit 7 lost', 'match_addr = match_addr.value\n', 'match_addr = uresize (select match_addr.value 6 0) 8\n'),
    # V2 (2026-12-22): lane clock output (test_clock.ml, test_lane.ml, test_lockstep.ml)
    ('V2: cpol and cpha swapped in byte 28', 'cpol = (b 28).:(1)\n  ; cpha = (b 28).:(2)', 'cpol = (b 28).:(2)\n  ; cpha = (b 28).:(1)'),
    ('V2: samp_dly one bit low', 'samp_dly = select (b 28) 6 4', 'samp_dly = select (b 28) 5 3'),
    ('V2: pin_src_hi written at 0x3F', '(select a 5 0 ==:. 0x3E)) [ pin_src_hi', '(select a 5 0 ==:. 0x3F)) [ pin_src_hi'),
    ('V2: pin_src_hi not readable', 'match_b.value; pin_src_hi.value;', 'match_b.value; zero 8;'),
    ("V1: trace_en and trace_wrap swapped", "trace_en = config2.value.:(5)\n    ; trace_wrap = config2.value.:(6)", "trace_en = config2.value.:(6)\n    ; trace_wrap = config2.value.:(5)"),
    ("V1: trace mask resets to 0", "let trace_mask = Variable.reg (Reg_spec.override spec ~reset_to:(ones 8))", "let trace_mask = Variable.reg (Reg_spec.override spec ~reset_to:(zero 8))"),
    ("V1: full and wrapped swapped", "concat_msb [ st.trace_full; st.trace_wrapped;", "concat_msb [ st.trace_wrapped; st.trace_full;"),
    ("B4: digest bytes big-endian", "List.init 4 ~f:(fun k -> select st.digest ((8 * k) + 7) (8 * k))", "List.init 4 ~f:(fun k -> select st.digest (31 - (8 * k)) (24 - (8 * k)))"),
    ("B4: tripwires read 0", "zero 2; st.trip ]", "zero 6 ]"),
    ("B4: tx_underrun not in 0x13", "st.tx_collision; st.tx_underrun; zero 4 ]", "st.tx_collision; gnd; zero 4 ]"),
    ("B4: par_run and pre_entry bits swapped", "par_run = config2.value.:(3)\n    ; pre_entry = config2.value.:(4)", "par_run = config2.value.:(4)\n    ; pre_entry = config2.value.:(3)"),
]

# host SPI port (test/test_spi_host.ml drives it through its pins only)
SPI_MUTANTS = [
    # version 3, the data table's registers and the 16-bit address decode (test_csr_decode.ml, test_table.ml)
    ("table CSR: writes decode address bits 5:0 only (rule 5)", "let wr_low = wr_csr &: a_low in",
     "let wr_low = wr_csr in"),
    ("table CSR: reads decode address bits 5:0 only (rule 5)", "mux2 a_low csr_rd\n",
     "mux2 vdd csr_rd\n"),
    ("table CSR: the base changes while running (rule 5)",
     "a_is 0x48 &: ~:(st.busy)",
     "a_is 0x48"),
    ("table CSR: tbl_ctl changes while running (rule 5)",
     "a_is 0x49 &: ~:(st.busy)",
     "a_is 0x49"),
    ("table CSR: a write to the base is not reported (rule 5)", "(a_is 0x48 |: a_is 0x49)) [ tbl_we_p",
     "(a_is 0x49)) [ tbl_we_p"),
    ("table CSR: tbl_en and tbl_ro swapped", "    ; tbl_en = tbl_ctl.value.:(5)\n    ; tbl_ro = tbl_ctl.value.:(4)",
     "    ; tbl_en = tbl_ctl.value.:(4)\n    ; tbl_ro = tbl_ctl.value.:(5)"),
    ("table CSR: tbl_late missing from 0x4A", "concat_msb [ st.tbl_late; zero 3;",
     "concat_msb [ gnd; zero 3;"),
    # V4 (2026-12-22): the align bit (formal S3, host/test_host.py)
    ("V4: align read from the sample delay", "align = (b 28).:(7)", "align = (b 28).:(6)"),
    ("V4: align always 0", "align = (b 28).:(7)", "align = gnd"),
    ("reset: SPI CONFIG register not cleared by reset",
     "  let config = rv 8 in", "  let config = Variable.reg (Reg_spec.create ~clock:i.clock ()) ~width:8 in"),
    ("M1: CONFIG2 write ignored", "[ config2 <-- (byte &: of_int ~width:8 0xFD) ]", "[ config2 <-- config2.value ]"),
    ("V3 entry: CONFIG2 bit 1 can be written", "[ config2 <-- (byte &: of_int ~width:8 0xFD) ]", "[ config2 <-- byte ]"),
    ("V3 entry: CONFIG2 bit 2 lost instead of bit 1", "(byte &: of_int ~width:8 0xFD)", "(byte &: of_int ~width:8 0xFB)"),
    ("M1: CONFIG2 reads 0", "            ; config2.value\n", "            ; zero 8\n"),
    # R6: cnt_b is a host CSR (reset 8) since 2026-12-08
    ("counter load8 loads 7", "Reg_spec.override spec ~reset_to:(of_int ~width:8 8)) ~width:8 in",
     "Reg_spec.override spec ~reset_to:(of_int ~width:8 7)) ~width:8 in"),
    ("R3: the TX mark from address bit 0 (odd addresses)", "tx_mark <-- a.:(15)", "tx_mark <-- a.:(0)"),
    ("SPI samples MOSI on the falling edge", "let rise = active &: sck &: ~:sck_q in",
     "let rise = active &: ~:sck &: sck_q in"),
    ("SPI address does not auto-increment", "; when_ in_data [ addr <-- next_addr ]", "; when_ gnd [ addr <-- next_addr ]"),
    ("record byte written at the next address", "rec_we_p <--. 1; rec_waddr <-- select a 11 0 ]", "rec_we_p <--. 1; rec_waddr <-- select (a +:. 1) 11 0 ]"),
    ("record write pulse on byte 15 only", "[ rec_w <-- byte; rec_we_p <--. 1;", "[ rec_w <-- byte; rec_we_p <-- (select a 3 0 ==:. 15);"),
    ("STATUS not sent during the command byte", "out_sr <-- status_byte st ]", "out_sr <--. 0 ]"),
    ("RX FIFO popped when its byte is loaded, not when sent",
     "when_ (rd_data &: sp Space.rx) [ rx_pop_p <--. 1 ]",
     "when_ (fall &: (bitn.value ==:. 0) &: in_data &: is_read &: sp Space.rx) [ rx_pop_p <--. 1 ]"),
    # byte 5 is timestamp[31:24]: test_spi_host.ml preloads the timestamp so the two log entries straddle 2^24
    ("violation log popped after byte 4", "(select a 2 0 ==:. 5)) [ vlog_pop_p", "(select a 2 0 ==:. 4)) [ vlog_pop_p"),
    ("coverage write goes to the incremented address", "cov_addr = mux2 cov_we_p.value cov_waddr.value (select a 9 2)",
     "cov_addr = select a 9 2"),
    ("CS_n high does not reset the bit counter", "[ bitn <--. 0; byte_idx <--. 0;", "[ byte_idx <--. 0;"),
    ("CTRL written from the packet space too", "(wr_low &: ~:(a.:(5)) &: ~:(a.:(4)))\n        [ switch", "(wr_data &: (sp Space.csr |: sp Space.pkt) &: a_low &: ~:(a.:(5)) &: ~:(a.:(4)))\n        [ switch"),
    ("CTRL start and stop bits swapped", "[ start_p <-- byte.:(0)\n                ; stop_p <-- byte.:(1)",
     "[ start_p <-- byte.:(1)\n                ; stop_p <-- byte.:(0)"),
    ("vlog byte 5 does not wrap the address", "(concat_msb [ select a 15 3; zero 3 ])", "(a +:. 1)"),
    ('TX FIFO byte pushed without its data', '[ tx_push_p <--. 1; tx_data <-- byte; tx_mark <-- a.:(15) ]',
     '[ tx_push_p <--. 1; tx_mark <-- a.:(15) ]'),
    ("drop counters cleared by CTRL bit 4", "drop_clear_p <-- byte.:(5)", "drop_clear_p <-- byte.:(4)"),
    ("drop counter bank aliases the CSRs at 0x00", "      a.:(5)\n      (mux\n         (select a 3 0)", "      gnd\n      (mux\n         (select a 3 0)"),
    # F-06 (formal/spi_props.sv S3): the Host access rule for lane CSRs
    ("lane CSR write lands while the lane is active",
     "((a.:(5) ==:. l) &: (select a 4 0 ==:. k) &: ~:(st.lane_active.:(l)))",
     "((a.:(5) ==:. l) &: (select a 4 0 ==:. k))"),
]

# compiler: TX FIFO collision check (test_tx_collision.ml)
# phase 5 reworked specs (test_modbus.ml, ...)
PROTO_MUTANTS = [
    # V4 (2026-12-22): eth10_rx_v2 (test_align.ml)
    ("V4: a bad frame reported as good", "(always |> after 8 |> flag (Flag.lane_crc_ok l))", "(always |> after 8 |> flag (Flag.lane_sync_hit l))"),
    ("V4: a bad frame not counted", "(nop |> lane (Lane_cmd.go l) |> cnt Cnt_op.inc |> reset 0)", "(nop |> lane (Lane_cmd.go l) |> reset 0)"),
    ("V4: the lane not armed again after a bad frame", "(nop |> lane (Lane_cmd.go l) |> cnt Cnt_op.inc |> reset 0)", "(nop |> cnt Cnt_op.inc |> reset 0)"),
    ("V4: no notice for a good frame", "(nop |> lane (Lane_cmd.end_ l) |> rx Rx_op.push)", "(nop |> lane (Lane_cmd.end_ l))"),
    ("V4: a frame used again without the host's byte", "(always |> after 8 |> not_flag Flag.tx_empty)", "(always |> after 8)"),
    ("V4: the lane armed in the middle of a frame", "(always |> after 8 |> not_flag Flag.tx_empty)", "(always |> not_flag Flag.tx_empty)"),
    ("V4: the same lane for every frame", '~goto:(Printf.sprintf "wait%d" (1 - l))', '~goto:(Printf.sprintf "wait%d" l)'),
    # V3 (2026-12-22): byte compares (test_match.ml, test_spec_rules.ml, test_nec.ml, test_sdi12.ml, test_lockstep.ml)
    ('V3: nec_rx_v2 does not check the address inverse', '| Some `All -> k = 1 || k = 3', '| Some `All -> k = 3'),
    ('V3: nec_rx_v2 never commits', '(if Option.is_some inverse then rx_push_commit ~partial:true nop else nop)', 'nop'),
    ('V3: nec_rx_v2 takes any byte for the inverse', '(always |> flag Flag.match_inv) (nop |> rx Rx_op.push', 'always (nop |> rx Rx_op.push'),
    ('V3: sdi12_monitor_v2 ends at any character', 'edge ~goto:"done" (always |> flag Flag.match_b) nop; next_start', 'edge ~goto:"done" always nop; next_start'),
    ("V3: sdi12_monitor_v2 gives no response window after '!'", 'edge ~goto:"rwait" (always |> flag Flag.match_a) nop; ', ''),
    ('V3: sdi12_recorder_v2 ends at CR', 'match_b = 0xFF lxor 0x0A', 'match_b = 0xFF lxor (0x0D lor 0x80)'),
    # V2 (2026-12-22): lane clock output (test_clock.ml, test_lane.ml, test_lockstep.ml)
    ('V2: spi_lane raises CS when the sender is done', '[ edge ~goto:"idle" (always |> flag (Flag.lane_done r)) (nop |> set cs true', '[ edge ~goto:"idle" always (nop |> set cs true'),
    ("V2: spi_lane never drives SCK", "(nop |> set cs true |> set sck true |> set mosi true)", "(nop |> set cs true |> (fun a -> ignore (sck : int); a) |> set mosi true)"),
    # rework of the ten workaround specs onto R5-R8 (2026-12-11); the test file in brackets
    ("rework: smbus PEC not checked [smbus]", '[ edge ~goto:"done" (always |> flag Flag.crc_good) (rx_push_commit ~partial:true nop); edge ~goto:"pec_bad" always nop ]',
     '[ edge ~goto:"done" always (rx_push_commit ~partial:true nop); edge ~goto:"pec_bad" always nop ]'),
    ("rework: smbus a byte's first bit not shifted [smbus]", 'high "hi0" [ edge ~goto:"lo" (always |> falls scl) shift;', 'high "hi0" [ edge ~goto:"lo" (always |> falls scl) (nop |> cnt Cnt_op.dec |> reset 0);'),
    ("rework: smbus STOP inside a byte not a violation [smbus]", '(nop |> reset 0); cut ]', '(nop |> reset 0) ]'),
    ("rework: smbus host CRC mode sum [smbus]", 'let smbus_v2_host = { Spec.Host.default with rx_commit = true; crc_mode = 1 }', 'let smbus_v2_host = { Spec.Host.default with rx_commit = true; crc_mode = 3 }'),
    ("rework: dht22 checksum sense inverted [dht22]", '[ loc "sum" ~policy:Policy.recover [ edge ~goto:"done" (always |> flag Flag.crc_good)', '[ loc "sum" ~policy:Policy.recover [ edge ~goto:"done" (always |> not_flag Flag.crc_good)'),
    ("rework: dht22 reading not committed [dht22]", '(rx_push_commit ~partial:true nop); edge ~goto:"sum_bad"', '(rx_push_partial nop); edge ~goto:"sum_bad"'),
    ("rework: arinc word not committed [a429]", "let good = if v2 then rx_push_commit nop else", "let good = if v2 then nop |> rx Rx_op.push else"),
    ("rework: arinc bad parity committed [a429]", 'edge ~goto:"par_bad" always (nop |> rx Rx_op.push) ]', 'edge ~goto:"par_bad" always good ]'),
    ("rework: em4100 frame not committed [em4100]", "(always |> flag Flag.cnt_zero |> pin_hi d) (if v2 then rx_push_commit ~partial:true nop else", "(always |> flag Flag.cnt_zero |> pin_hi d) (if v2 then rx_push_partial nop else"),
    ("rework: em4100 bad stop committed [em4100]", 'edge ~goto:"stop_bad" (always |> flag Flag.cnt_zero) (rx_push_partial nop)', 'edge ~goto:"stop_bad" (always |> flag Flag.cnt_zero) (rx_push_commit ~partial:true nop)'),
    ("rework: cec frame not committed [cec]", "(always |> at (tk 2750) |> pin_hi d) (if v2 then rx_push_commit ~partial:true nop else", "(always |> at (tk 2750) |> pin_hi d) (if v2 then rx_push_partial nop else"),
    ("rework: cec a block's end commits [cec]", '[ fall_to Fn.id "a" (rx_push_partial nop) ]', '[ fall_to Fn.id "a" (rx_push_commit ~partial:true nop) ]'),
    ("rework: rc5 frame not committed [rc5]", "(tk (fin + (2 * tol)))) (if v2 then rx_push_commit ~partial:true nop else", "(tk (fin + (2 * tol)))) (if v2 then rx_push_partial nop else"),
    ("rework: rc5 tx first bit decremented again [rc5]", 'l "first0" (if v2 then choose 0 else', 'l "first0" (if v2 then choose ~extra:dec 0 else'),
    ("rework: rc5 tx cnt_a 7 [rc5]", "let rc5_tx_v2_host = { Spec.Host.default with cnt_a = 6 }", "let rc5_tx_v2_host = { Spec.Host.default with cnt_a = 7 }"),
    ("rework: sirc tx last byte counted as 8 [sirc]", "let cnt_load = if v2 && k + 1 = nb - 1 then Cnt_op.load_b", "let cnt_load = if false then Cnt_op.load_b"),
    ("rework: sirc monitor last byte counted as 8 [sirc]", "`Four when v2 -> Cnt_op.load_a", "`Four when false -> Cnt_op.load_a"),
    ("rework: sirc frame not committed [sirc]", "|> flag Flag.cnt_zero) (if v2 then rx_push_commit ~partial:true nop else rx_push_partial nop) ]", "|> flag Flag.cnt_zero) (rx_push_partial nop) ]"),
    ("rework: hd44780 writer one pin per nibble [hd44780]", 'send 0 "eh" ~extra:(fun a -> a |> tx_width 4 |> reset 0)', 'send 0 "eh" ~extra:(fun a -> a |> reset 0)'),
    ("rework: hd44780 monitor shifts D7 only [hd44780]", 'then [ w "s7" hold_watch [ shift 0 "nx" ] ]', 'then [ w "s7" hold_watch [ shift 3 "nx" ] ]'),
    ("rework: sd block 8 shifts per byte [sd]", "(nop |> tx Tx_op.load |> cnt (if v2 then Cnt_op.load_a else Cnt_op.load8))", "(nop |> tx Tx_op.load |> cnt Cnt_op.load8)"),
    ("rework: sd host rx_group base DAT1 [sd]", "let sd_v2_host ~dat0 = { Spec.Host.default with rx_group = Some (4, dat0); cnt_a = 2 }", "let sd_v2_host ~dat0 = { Spec.Host.default with rx_group = Some (2, dat0); cnt_a = 2 }"),
    ("rework: lpc host one pin per nibble [lpc]", "send_bit (lad 0) |> tx_width 4 |>", "send_bit (lad 0) |>"),
    ("rework: lpc monitor CYCTYPE from LAD1 [lpc]", "let typ_shift = nop |> rx ~pin:(lad (if v2 then 0 else 1))", "let typ_shift = nop |> rx ~pin:(lad 1)"),
    ("rework: lpc monitor never commits [lpc]", "let fin = if v2 then rx_push_commit ~partial:true nop else nop in", "let fin = nop in"),
    ("phase5: modbus v2 CRC not checked", "(always |> at t35 |> pin_hi rxd |> flag Flag.crc_good) (rx_push_commit ~partial:true nop)", "(always |> at t35 |> pin_hi rxd) (rx_push_commit ~partial:true nop)"),
    ("phase5: modbus v2 good frame not committed", "(always |> at t35 |> pin_hi rxd |> flag Flag.crc_good) (rx_push_commit ~partial:true nop)", "(always |> at t35 |> pin_hi rxd |> flag Flag.crc_good) nop"),
    ("phase5: quad v2 A steps counted the wrong way", "(count (1 - a <> b))", "(count (1 - a = b))"),
    ("phase5: quad v2 index does not reload", "edge ~goto:n (always |> rises qz) (nop |> cnt Cnt_op.load_b)", "edge ~goto:n (always |> rises qz) nop"),
    ("phase5: qspi v2 TX group 2 pins wide", "(nop |> send_bit (io 0) |> tx_width 4 |> tx Tx_op.shift", "(nop |> send_bit (io 0) |> tx_width 2 |> tx Tx_op.shift"),
    ("phase5: qspi v2 capture on IO1", "then [ loc \"q_lo\" [ wait \"q0\" sck_hi ]; loc \"q0\" [ shift 0 \"q_hi\" () ] ]", "then [ loc \"q_lo\" [ wait \"q0\" sck_hi ]; loc \"q0\" [ shift 1 \"q_hi\" () ] ]"),
    ("phase5: modbus v2 bad CRC not a violation", "[ loc \"crc_bad\" ~inv:(0, 0) ~policy:Policy.continue", "[ loc \"crc_bad\" ~policy:Policy.continue"),
]

SPEC_MUTANTS = [
    # version 3, the data table's compiler rules (test_table.ml)
    ("table rules: two operations' distance one short, no lanes (rule 23)", "| 0, false -> 7",
     "| 0, false -> 6"),
    ("table rules: a store's distance one short, no lanes (rule 23)", '| 0, true -> 12',
     '| 0, true -> 11'),
    ('table rules: the distance one short, one lane (rule 23)', '| 1, false -> 17',
     '| 1, false -> 16'),
    ("table rules: a store's distance one short, one lane (rule 23)", '| 1, true -> 22',
     '| 1, true -> 21'),
    ("table rules: two lanes' distance one short (rule 23)", '| _, false -> 31',
     '| _, false -> 30'),
    ('table rules: a start with two contexts and two lanes counted as a store (F1.10)', '  then 26\n',
     '  then 20\n'),
    ("table rules: the change's age not counted (rule 24)", "let age = if e.guard.changed <> 0 then change_age ~chain:chain.(k) locs.(k) else 0 in",
     "let age = ignore chain; ignore change_age; 0 in"),
    ("table rules: the change's age, edges 2 and 3 counted as edges 0 and 1 (rule 24)", "let max_change_age = 5",
     "let max_change_age = 3"),
    ('table rules: a start is no operation (rule 24)', '~need:(table_start_distance ~contexts ~stores ~lanes ())',
     '~need:(if stores then 0 else 0)'),
    ("table rules: the recover jump goes to its own location only (rule 24)", "List.iter recovers ~f:(fun r -> enter r t off)",
     "(ignore (recovers : int list); enter k t off)"),
    ("table rules: the recover jump forgotten (rule 24)", "      if locs.(k).policy = Policy.recover then List.iter",
     "      if false then List.iter"),
    ('table rules: a change of location costs one more (rule 24)', 'let first = t + first_check 0 in',
     'let first = t + first_check 0 + 1 in'),
    ("table rules: a table operation with the table off accepted (rule 8)", "if a.tbl <> Tbl_op.none && not h.tbl then",
     "if false then"),
    ("table rules: a TX shift on a table edge accepted (rule 9)", "if a.tbl <> Tbl_op.store && a.tx_op = Tx_op.shift",
     "if false"),
    ("table rules: an entry action may use the table (rule 13)", "|| l.entry.lane_cmd <> 0 || l.entry.tbl <> 0",
     "|| l.entry.lane_cmd <> 0"),
    ("table rules: byte 14 one lane too many", "with Some lanes -> lanes + 1 | None -> 0",
     "with Some lanes -> min 3 (lanes + 2) | None -> 0"),
    ("rule 24c: a start is counted at every location", "~starts:[ 0 ] ~recovers:[ 0 ] ~lanes t", "~starts:(List.mapi t.locs ~f:(fun k _ -> k)) ~recovers:[ 0 ] ~lanes t"),
    ("rule 24c: every start location gets location 0's answer", "~ops:false ~starts:[ k ]", "~ops:false ~starts:[ k * 0 ]"),
    ("rule 24c: a recovery is judged as a start", "start, min start after_op", "start, max start (min start after_op)"),
    # V3 (2026-12-22): byte compares (test_match.ml, test_spec_rules.ml, test_nec.ml, test_sdi12.ml, test_lockstep.ml)
    ('V3 rules: a compare with match8 off accepted', '&& not h.match8\n', '&& false\n'),
    ("V3 rules: lane 1's error accepted with match8 on", 'if (f = Flag.lane_error 1 || f = Flag.lane_crc_ok 1) && h.match8', 'if f = Flag.lane_crc_ok 1 && h.match8'),
    ("V3 rules: lane 1's crc_ok accepted with match8 on", 'if (f = Flag.lane_error 1 || f = Flag.lane_crc_ok 1) && h.match8', 'if f = Flag.lane_error 1 && h.match8'),
    ('V3 rules: mask 0 accepted', 'if h.match8 && h.match_mask = 0', 'if false && h.match_mask = 0'),
    ('V3 rules: a value over 8 bits accepted', 'if v < 0 || v > 0xFF then', 'if v < 0 then'),
    # compiler rules (test_spec_rules.ml)
    ("rules: TX group bound off by one", "p + width (a.rx_pin land 3) > 8 ->", "p + width (a.rx_pin land 3) > 9 ->"),
    ("rules: rx after tx_width accepted", "  if a.rx_op = Rx_op.none && a.rx_pin <> 0\n  then raise_s", "  if false\n  then raise_s"),
    ("rules: rx_group width not checked", "        if not (List.mem [ 1; 2; 4; 8 ] w ~equal:Int.equal)", "        if false"),
    ("rules: commit without rx_commit accepted", "     if commits && not h.rx_commit", "     if false"),
    ("rules: crc_good with CRC off accepted", "     if h.crc_mode = 0\n        && (not lane1)", "     if false\n        && (not lane1)"),
    ("rules: keep_chg TX-flag hazard not warned", "         if e.guard.changed <> 0 && e.guard.flag = Flag.tx_empty", "         if false && e.guard.changed <> 0"),
    ('rules: lane 1 fast clock warned for lane 0 instead', '| 2, _ -> 10. | _, 0 -> 0. | _ -> 7. in',
     '| 2, _ -> 10. | _, 1 -> 0. | _ -> 7. in'),
    ('rules: lane 1 fast clock bound as in version 3 (F1.10)', '| _, 0 -> 0. | _ -> 7. in',
     '| _, 0 -> 0. | _ -> 3. in'),
    ('rules: lane 1 fast clock warned without an END', 'if Float.(c < least) && uses (fun a -> a.lane_cmd = Lane_cmd.end_ l)',
     'if Float.(c < least)'),
    ("rules: compile ignores errors", "   if not (List.is_empty errs) then raise_s", "   if false then raise_s"),
    ("compiler ignores END", "        else if c = Lane_cmd.end_ l\n        then a land lnot (bit l)",
     "        else if c = Lane_cmd.end_ l\n        then a"),
    ("compiler ignores the lane done flag", "then a land lnot (bit l) else a)", "then a else a)"),
    ("compiler: recover jumps nowhere", "if l.policy = Policy.recover\n", "if false\n"),
    ("compiler checks an edge's load after its own END", "let a_edge = done_known e.guard a in\n      if a_edge <> 0",
     "let a_edge = done_known e.guard a in\n      if command e a_edge <> 0"),
]

# the named images (test_images.ml) and the TChecker export (test_tchecker.ml)
# the loader (test_loader.ml)
LOADER_MUTANTS = [
    ("table loader: a misaligned base accepted (rule 3)", "  else if base < 0 || base % size <> 0",
     "  else if base < 0"),
    ("table loader: a table in the spec region accepted (rule 3)", "  else if base < spec_end\n",
     "  else if false\n"),
    ("table loader: a table past the store accepted (rule 3)", "  else if base + size > top\n  then Error (Printf.sprintf \"table:",
     "  else if false\n  then Error (Printf.sprintf \"table:"),
    ("table loader: an overlap with a packet region accepted (rule 3)", "base < s + n && s < base + size",
     "base < s + n && s < base + size && false"),
    ("table loader: the bytes are not read back", "if not (List.equal Int.equal back bytes)",
     "if false && not (List.equal Int.equal back bytes)"),
    ("table loader: byte 14 with an unknown rule accepted", "h.(14) land lnot 0x73 <> 0",
     "false"),
    ("table loader: a start with too many packet lanes accepted (rule 24)", "if packet_lanes > max_packet_lanes i\n",
     "if false\n"),
]

TOOLS_MUTANTS = [
    ("images: smbus image without its host settings", "      ~host:Protocols.smbus_v2_host (Protocols.smbus_monitor_v2", "      ~host:Spec.Host.default (Protocols.smbus_monitor_v2"),
    ("images: qspi_read image renamed", 'IO0-3 4-7" "qspi_read"', 'IO0-3 4-7" "qspi_rd"'),
]
# test_learn.ml
LEARN_MUTANTS = [
    ("learn: windows not widened", "((e.dmin * (100 - tol) / 100) - 2)", "((e.dmin * (100 + tol) / 100) - 2)"),
    ("learn: no upper bound", "if open_ e then Spec.max_clock else (hi_of e / n) + 1", "if true then Spec.max_clock else (hi_of e / n) + 1"),
    ("learn: changes nobody saw are not watched", "Spec.loc lname ~watch:used", "Spec.loc lname ~watch:0"),
    ("learn: player one cycle late per change", "after ((d / m) - 1)", "after (d / m)"),
    ("learn: the capture stops at the first change", "~policy:Layout.Policy.continue []", "~policy:Layout.Policy.halt []"),
]
PROTO_MUTANTS += [  # test_usb.ml
    ("usb: 40 MHz lane divider loses its fraction", "q / 256, q % 256,", "q / 256, 0,"),
]
PROTO_MUTANTS += [  # figures/check_ws2812.ml, test_ws2812.ml
    ("WS2812 monitor: the high pulse of a 0 may be 50 ns too long", "[ edge ~goto:\"lo\" (always |> fall_in t0h) shift",
     "[ edge ~goto:\"lo\" (always |> falls pin |> window (t0h - tol - 1) (t0h + tol + 1)) shift"),
]
PROTO_MUTANTS += [  # test_lane_plus_engine.ml
    ("lane plus engine: the lane edge before the spec's own edges", "x with edges = x.edges @ [ again x.name ] }", "x with edges = again x.name :: x.edges }"),
    ("lane plus engine: the lane armed while the line is low",
     "(always |> flag (Flag.lane_done l) |> pin_hi pin) (nop", "(always |> flag (Flag.lane_done l)) (nop"),
    ("lane plus engine: the start bit not skipped", "  ; frame_bits = 10\n  ; skip = 1\n", "  ; frame_bits = 10\n  ; skip = 0\n"),
]
PROTO_MUTANTS += [  # test_spi_i2c.ml, spi_controller_mode
    ("spi modes: CPHA 1 samples MISO on the leading edge",
     '(nop |> lead |> next_bit |> reset 0)\n      ; edge ~goto:"xfer" (always |> half |> sck_active) (nop |> trail |> sample |> reset 0)',
     '(nop |> lead |> sample |> reset 0)\n      ; edge ~goto:"xfer" (always |> half |> sck_active) (nop |> trail |> next_bit |> reset 0)'),
    ("spi modes: CPHA 0 samples MISO on the trailing edge",
     '(nop |> trail |> next_bit |> reset 0)\n      ; edge ~goto:"xfer" (always |> half |> sck_idle) (nop |> lead |> sample |> reset 0)',
     '(nop |> trail |> sample |> reset 0)\n      ; edge ~goto:"xfer" (always |> half |> sck_idle) (nop |> lead |> next_bit |> reset 0)'),
    ("spi modes: CPOL inverted", "  let idle_level = cpol = 1 in\n", "  let cpol = 1 - cpol in\n  let idle_level = cpol = 1 in\n"),
    ("spi modes: push after 7 bits", "let next_byte a = a |> tx Tx_op.load_rev |> cnt Cnt_op.load8 in", "let next_byte a = a |> tx Tx_op.load_rev |> cnt Cnt_op.load7 in"),
    ("spi modes: CPHA 1 exits on SCK active (ninth pulse)",
     "(always |> half |> sck_idle |> flag Flag.cnt_zero)", "(always |> half |> sck_active |> flag Flag.cnt_zero)"),
]
TCK_MUTANTS = [
    ("tchecker: invariant not widened to the whole tick", 'Printf.sprintf "invariant:c%d<=%d" c ((hi + 1) * n)', 'Printf.sprintf "invariant:c%d<=%d" c (hi * n)'),
    ("tchecker: entry resets dropped", "      let rs = e.action.reset @ locs.(j).entry.reset in", "      let rs = e.action.reset in"),
    ("tchecker: entry into an expired invariant not modelled", "      | Some (c, hi) when not (List.mem rs c ~equal:Int.equal) ->", "      | Some (c, hi) when false ->"),
]

# the chip top (chip.ml): the debug mux and the status pins (audit 2026-12-13, #5: chip.ml had no mutants)
CHIP_MUTANTS = [
    ("chip: dbg view 0 shows cur_loc[4:1]", "[ select s.cur_loc 3 0", "[ select s.cur_loc 4 1"),
    ("chip: dbg view 1 fields swapped", "concat_msb [ select s.cur_loc 5 4; s.taken_edge ]",
     "concat_msb [ s.taken_edge; select s.cur_loc 5 4 ]"),
    ("chip: dbg view 2 halted_viol reads running", "s.running; s.halted_viol ]", "s.running; s.running ]"),
    ("chip: dbg view 3 viol_kind reversed", "concat_msb [ s.viol_kind; s.rx_overflow", "concat_msb [ reverse s.viol_kind; s.rx_overflow"),
    ("chip: VIOL pin shows IRQ", "  ; viol = s.viol\n", "  ; viol = s.irq\n"),
    ("chip: ENTRY pin shows taken", "  ; entry = s.in_entry\n", "  ; entry = s.taken\n"),
]


# version 3, two contexts (2026-12-26; ENGINE.md, Two contexts; test_two.ml, test_two_random.ml, test_lockstep.ml, test_csr_decode.ml)
TWO_MUTANTS = [
    ("two: crc_good of the other's byte CRC is seen (rule 8)",
     "(crc_good.value &: own_crc) f",
     "crc_good.value f"),
    ("two: A's pin registers take B's turn too (rule 6)",
     "a <== reg spec ~enable:~:slot next;",
     "a <== reg spec next;"),
    ("two: A takes B's role (rule 12)",
     "role <-- mux2 slot h.role_b h.role",
     "role <-- h.role_b"),
    ("two: a lost update is not counted (rule 22)",
     "rx_drops @ [ vlog_drop; drop_now |: tr_lost ] in",
     "rx_drops @ [ vlog_drop; (drop_now &: gnd) |: tr_lost ] in"),
    ("two: a lost update does not set cov_overrun (rule 22)",
     "when_ (drop_now |: tr_lost) [ cov_ovr <--. 1 ]",
     "when_ ((drop_now &: gnd) |: tr_lost) [ cov_ovr <--. 1 ]"),
    ("two: the turns do not alternate (rule 1)",
     "reg_fb spec ~width:1 ~f:(fun x -> dual &: ~:x)",
     "reg_fb spec ~width:1 ~f:(fun x -> dual &: x)"),
    ("two: both contexts compare with one previous pin sample (rule 2a)",
     "through alt (mux2 dual (reg spec pins_q) pins_q) (mux2",
     "through alt pins_q (mux2"),
    ("two: one register for the changed pins of both (rule 2a)",
     "let changed = rvc 8 in",
     "let changed = rv 8 in"),
    ("two: the ages are shared (rule 2a)", "let ages = List.init 8 ~f:(fun _ -> rvc age_bits) in", "let ages = List.init 8 ~f:(fun _ -> rv age_bits) in"),
    ("two: the second ages are shared (rule 2a)", "let ages2 = List.init 8 ~f:(fun _ -> rvc age_bits) in", "let ages2 = List.init 8 ~f:(fun _ -> rv age_bits) in"),
    ("two: the clocks are shared (rule 2a)",
     "let clocks = List.init 3 ~f:(fun _ -> rvc clock_bits) in",
     "let clocks = List.init 3 ~f:(fun _ -> rv clock_bits) in"),
    ("two: the prescaler is shared (rule 2a)",
     "let pre = rvc 9 in",
     "let pre = rv 9 in"),
    ("two: tx_sr is shared (rule 2a)",
     "let tx_sr = rvc 8 in",
     "let tx_sr = rv 8 in"),
    ("two: rx_sr is shared (rule 2a)",
     "let rx_sr = rvc 8 in",
     "let rx_sr = rv 8 in"),
    ("two: rx_n is shared (rule 2a)",
     "let rx_n = rvc 4 in",
     "let rx_n = rv 4 in"),
    ("two: cnt is shared (rule 2a)",
     "let cnt = rvc 8 in",
     "let cnt = rv 8 in"),
    ("two: the parity is shared (rule 2a)",
     "let par_r = rvc 1 in",
     "let par_r = rv 1 in"),
    ("two: tx_last is shared (rule 2a)",
     "let tx_last = rvc 1 in",
     "let tx_last = rv 1 in"),
    ("two: the recover location is shared (rule 2a)",
     "let recover_lat = rvc 6 in",
     "let recover_lat = rv 6 in"),
    ("two: both contexts draw the same Stress bits (rule 2c)",
     "mux2 slot (select lfsr.value 15 12 ^: select lfsr.value 7 4) (select lfsr.value 3 0)",
     "select lfsr.value 3 0"),
    ("two: a pin shows A's registers whoever owns it (rule 6)",
     "let m = h.own &: repeat dual 8 in (m &: b)",
     "let m = h.own &: repeat gnd 8 in (m &: b)"),
    ("two: an action on the other's pin is not reported (rule 9)",
     "&: ~:my_pins <>:. 0), 0",
     "&: ~:my_pins &: gnd <>:. 0), 0"),
    ("two: a pin action in Check counts as a use (rule 9)",
     "act_en &: drive &: ((a_mask_all",
     "act_en &: ((a_mask_all"),
    ("two: a load takes from the other's TX FIFO (rule 8)",
     "is_load &: ~:tb_load &: own_tx in",
     "is_load &: ~:tb_load in"),
    ("two: a push into the other's RX FIFO is taken (rule 8)",
     "reg spec (push_byte &: own_rx) -- \"f_eng_push\"",
     "reg spec push_byte -- \"f_eng_push\""),
    ("two: rx_full of the other's FIFO is seen (rule 8)",
     "; rx_full &: own_rx",
     "; rx_full"),
    ("two: a command reaches the other's lane (rule 7)",
     "let lane_go l = own_lane l &: cmd_is",
     "let lane_go l = cmd_is"),
    ("two: the other's lane flags are seen (rule 7)",
     "~f:(fun f -> f &: own_lane l)",
     "~f:Fn.id"),
    ("two: the table answers whoever asks (rule 8)",
     "let tb_op = tb_any &: own_tbl in",
     "let tb_op = tb_any in"),
    ("two: the byte CRC takes both contexts' pushes (rule 8)",
     "reg spec (push_byte &: own_crc) in",
     "reg spec push_byte in"),
    ("two: own_err keeps the last use, not the first (rule 9)",
     "when_ (first_use.valid &: ~:(own_err.value))",
     "when_ first_use.valid"),
    ("two: own_err names the wrong context (rule 9)",
     "value = concat_msb [ slot; of_int ~width:3 k ] })",
     "value = concat_msb [ ~:slot; of_int ~width:3 k ] })"),
    ("two: a halt leaves the context's lanes running (rule 15a)",
     "(halted_last &: (h.halt_both |: ~:(own_lane l)))",
     "(halted_last &: h.halt_both)"),
    ("two: a halt resets the other context's lanes too (rule 15a)",
     "(halted_last &: (h.halt_both |: ~:(own_lane l)))",
     "halted_last"),
    ("two: a halt in one stops both (rule 15)",
     "(halted_last &: h.halt_both)) -- \"f_stop_me\"",
     "halted_last) -- \"f_stop_me\""),
    ("two: halt_both does nothing (rule 15)",
     "(halted_last &: h.halt_both)) -- \"f_stop_me\"",
     "(halted_last &: gnd)) -- \"f_stop_me\""),
    ("two: a violation of A drops B's bytes (rule 15a)",
     "rx_rewind <== (vlog_push &: h.rx_commit &: reg spec own_rx);",
     "rx_rewind <== (vlog_push &: h.rx_commit);"),
    ("two: a stop reaches one context (rule 14)",
     "let stop_now = h.stop |: (dual &: reg spec h.stop) in",
     "let stop_now = h.stop in"),
    ('two: a start with B outside the store is taken (rule 13)', '(inside h.start_loc_b main_b\n            &: inside',
     '(vdd\n            &: inside'),
    ("two: a start with B's recover location outside is taken (rule 13)", '            &: inside h.recover_loc_b main_b\n',
     ''),
    ("two: B starts at A's location (rule 12)",
     "cur_loc <-- mux2 slot h.start_loc_b h.start_loc",
     "cur_loc <-- h.start_loc"),
    ("two: B takes A's role (rule 12)",
     "role <-- mux2 slot h.role_b h.role",
     "role <-- h.role"),
    ("two: a log time counts an age as one clock a turn (rule 16)",
     "let age = mux2 dual (concat_msb [ age; gnd ]) (concat_msb [ gnd; age ]) in",
     "let age = concat_msb [ gnd; age ] in"),
    ("two: a waiting update is overwritten (rule 21)",
     "h.cov_wait &: (~:(wt_v.value) |: wt_pop) in",
     "h.cov_wait in"),
    ("two: cov_wait does nothing (rule 21)",
     "let wt_put = wt_want &: h.cov_wait &:",
     "let wt_put = wt_want &: gnd &:"),
    ("two: updates wait with cov_wait 0 (rule 21)",
     "let wt_put = wt_want &: h.cov_wait &:",
     "let wt_put = wt_want &:"),
    ("two: the waiting update is written with the new one's time (rule 21)", "s1_raw <-- mux2 wt_pop (select wt_d.value 17 5) (clip 13 c_w)", "s1_raw <-- clip 13 c_w"),
    ("two: a stop drops the waiting update (rule 21)",
     "; wt_v <-- (wt_put |: (wt_v.value &: ~:wt_pop))",
     "; wt_v <-- (~:(h.stop) &: (wt_put |: (wt_v.value &: ~:wt_pop)))"),
    ("two: the host's settings write while running not reported (rule 19)",
     "|: h.tbl_we |: h.two_we) &: ~:in_idle",
     "|: h.tbl_we) &: ~:in_idle"),
    ("two: Idle looks at one context (rule 11)",
     "phase.value ==:. phase_idle &: (~:dual |: (phase.other ==:. phase_idle)) in",
     "phase.value ==:. phase_idle in"),
    ("two: A's status shows B's every other clock (rule 18)",
     "let of_a (v : Variable.t) = mux2 slot v.other v.value in",
     "let of_a (v : Variable.t) = v.value in"),
]
TWO_LANE_MUTANTS = [
    ("two: crc_ok lasts one clock (rule 19a)",
     "  ; crc_ok = crc_ok.value\n",
     "  ; crc_ok = crc_ok.value &: ~:(reg spec crc_ok.value)\n"),
    ("two: done lasts one clock (rule 19a)",
     "  ; done_ = in_done\n",
     "  ; done_ = in_done &: ~:(reg spec in_done)\n"),
]
TWO_SPI_MUTANTS = [
    ("two: dual changes while running (rule 19)",
     "a_is 0x50 &: ~:(st.busy)",
     "a_is 0x50"),
    ("two: own changes while running (rule 19)",
     "a_is 0x51 &: ~:(st.busy)",
     "a_is 0x51"),
    ("two: own reads back as owners (rule 19)",
     "                     ; own.value\n",
     "                     ; uresize owners.value 8\n"),
    ("two: B's recover location written to its start location (rule 19)",
     "a_is 0x54) [ recover_loc_b <--",
     "a_is 0x54) [ start_loc_b <--"),
    ("two: own_err's context bit reads 0 (rule 19)",
     "[ st.own_err; st.own_err_what.:(3); zero 3;",
     "[ st.own_err; gnd; zero 3;"),
]
TWO_SPEC_MUTANTS = [
    ("two: the compiler takes one context's distances (rule 24)",
     "  | 0, false when contexts = 2 -> 6\n",
     "  | 0, false when contexts = 2 -> 5\n"),
    ('two: the distance after a store one turn short (rule 24)', '| _, true when contexts = 2 -> 20',
     '| _, true when contexts = 2 -> 19'),
    ("two: no warning for two edges in two turns (rule 21)",
     "if closed || (pins && gap >= 2)",
     "if true || closed || (pins && gap >= 2)"),
    ("two: the warning ignores the edge's window (rule 21)",
     "if closed || (pins && gap >= 2)",
     "if (closed && gap > 99) || (pins && gap >= 2)"),
    ("check: a test of any level confirms (rule 9a)",
     "Some v -> (e.guard.value lsr p) land 1 = v)",
     "Some _ -> true)"),
    ("check: one way that confirms is enough (rule 9a)",
     "          List.for_all l.edges ~f:(fun e ->\n            if confirms",
     "          List.exists l.edges ~f:(fun e ->\n            if confirms"),
    ("check: a pin never read again gives no warning (rule 9a)",
     "    ok && !met\n",
     "    ok\n"),
    ("check: entry actions are not looked at (rule 9a)",
     "(List.filter (changes l.entry) ~f:(fun (p, v) -> not (confirmed ~entered:false p v l.name))",
     "(List.filter (changes l.entry) ~f:(fun (p, v) -> false && not (confirmed ~entered:false p v l.name))"),
    ("check: a send_bit is not a change (rule 9a)",
     "if sent land bit p <> 0 then Some (p, None)",
     "if sent land bit p <> 0 then None"),
]
TWO_LOADER_MUTANTS = [
    ("two: an image with no mark is accepted (rule 24a)",
     "  else if h.(13) <> 1 && h.(13) <> 2\n",
     "  else if h.(13) > 2\n"),
    ("two: a mismatch with dual is loaded (rule 24a)",
     "  | 1, false | 2, true -> Ok ()",
     "  | 1, _ | 2, true -> Ok ()"),
    ("two: cov_wait stays off with dual (rule 21)",
     "let cov_wait = Option.value cov_wait ~default:dual in",
     "let cov_wait = Option.value cov_wait ~default:false in"),
    ("two: B's records past the region are accepted (F1.11)", 'if misfit last h.(12) then',
     'if false && misfit last h.(12) then'),
    ("check: the image does not say that a spec is blind (rule 9a)",
     "then 0 else v in",
     "then 0 else v land 0 in"),
    ("check: the image's mark is A's for both (rule 9a)",
     "of_part b 0x40)",
     "of_part b 0x20)"),
    ("check: a start warns whatever the role (rule 9a)",
     "if r = Layout.Role.check && List.nth_exn",
     "if r >= 0 && List.nth_exn"),
]
PAIR_MUTANTS = [
    ("two: a settings conflict is not refused (rule 10)",
     "| Some w when not (String.equal v w) ->",
     "| Some w when not (String.equal v w) && String.is_empty k ->"),
    ("two: a foreign pin is not refused (rule 5)",
     "(if foreign <> 0 then",
     "(if foreign > 255 then"),
    ("two: pins count in the Check role too (rule 5)",
     "if s.role = Role.check then 0 else pins s land lnot mine",
     "pins s land lnot mine"),
    ("two: a part used without owning it is not refused (rule 9)",
     "if owner k = ctx then None else",
     "if owner k = ctx || true then None else"),
    ("two: a spec in Check may use the other's TX FIFO (rule 8)",
     "Flag.tx_empty) tx",
     "Flag.tx_empty && not check) tx"),
    ("two: the RX FIFO is not given to a B that pushes in Check",
     "parts { s with role = Role.drive } in",
     "parts s in"),
    ("check: the joint compiler does not warn for Check (rule 9a)",
     "if s.role = Role.check then List.map (Spec.unconfirmed s.spec) ~f:snd else []",
     "if s.role = Role.stress then List.map (Spec.unconfirmed s.spec) ~f:snd else []"),
    ("check: the joint compiler warns in Drive too (rule 9a)",
     "if s.role = Role.check then List.map (Spec.unconfirmed s.spec) ~f:snd else []",
     "List.map (Spec.unconfirmed s.spec) ~f:snd"),
    ("two: the merged settings are always A's (rule 10)",
     "if uses ub k && not (uses ua k) then vb else va in",
     "if uses ub k && not (uses ua k) && false then vb else va in"),
    ("two: the joint compiler gives no warning (rule 21)",
     "~f:(fun w -> who ^ \": \" ^ w) @ !warnings;",
     "~f:(fun w -> who ^ \": \" ^ w) |> List.filter ~f:(fun _ -> false) |> List.append !warnings;"),
]

# the listening checkers (src/checkers.ml), caught by test/test_two_faults.ml
CHECKER_MUTANTS = [
    ("check: I2C does not watch the lines",
     "~watch:(bit scl lor bit sda) ~inv:(0, tmax) in",
     "~watch:0 ~inv:(0, tmax) in"),
    ("check: I2C watches SCL alone",
     "~watch:(bit scl lor bit sda) ~inv:(0, tmax) in",
     "~watch:(bit scl) ~inv:(0, tmax) in"),
    ("check: I2C watches SDA alone",
     "~watch:(bit scl lor bit sda) ~inv:(0, tmax) in",
     "~watch:(bit sda) ~inv:(0, tmax) in"),
    ("check: I2C has no limit for an SCL that stands still",
     "~watch:(bit scl lor bit sda) ~inv:(0, tmax) in",
     "~watch:(bit scl lor bit sda) ~inv:(0, max tmax 65535) in"),
    ("check: I2C goes on after a violation",
     "loc ~policy:Policy.recover ~watch:(bit scl",
     "loc ~policy:Policy.continue ~watch:(bit scl"),
    ("check: I2C does not check tLOW",
     "and lo = at_least tlow in",
     "and lo = at_least (min tlow 0) in"),
    ("check: I2C checks tLOW 3 turns too long",
     "and lo = at_least tlow in",
     "and lo = at_least (tlow + 3) in"),
    ("check: I2C checks tHIGH 3 turns too long",
     "let hi = at_least thigh",
     "let hi = at_least (thigh + 3)"),
    ("check: I2C does not check SDA's delay",
     "at_most (Option.value valid ~default:max_clock)) nop in",
     "at_most (max max_clock (Option.value valid ~default:0))) nop in"),
    ("check: I2C takes a STOP inside a byte",
     """loc "hi" [ edge ~goto:"ack_lo" """,
     """loc "hi" [ edge ~goto:"idle" (always |> rises sda |> pin_hi scl) nop; edge ~goto:"ack_lo" """),
    ("check: I2C takes a START inside a byte",
     """loc "hi" [ edge ~goto:"ack_lo" """,
     """loc "hi" [ edge ~goto:"start" (always |> falls sda |> pin_hi scl) zero; edge ~goto:"ack_lo" """),
    ("check: SPI does not watch SCK",
     "~watch:(bit sck lor bit mosi lor bit miso)",
     "~watch:(bit mosi lor bit miso)"),
    ("check: SPI does not watch MOSI",
     "~watch:(bit sck lor bit mosi lor bit miso)",
     "~watch:(bit sck lor bit miso)"),
    ("check: SPI does not watch MISO",
     "~watch:(bit sck lor bit mosi lor bit miso)",
     "~watch:(bit sck lor bit mosi)"),
    ("check: SPI has no limit for an SCK that stands still",
     "lor bit miso) ~inv:(0, tmax)",
     "lor bit miso) ~inv:(0, max tmax 65535)"),
    ("check: SPI does not check the half period",
     "|> pin_lo cs |> at_least half) zero",
     "|> pin_lo cs |> at_least (min half 0)) zero"),
    ("check: SPI checks the half period 3 turns too long",
     "|> pin_lo cs |> at_least half) zero",
     "|> pin_lo cs |> at_least (half + 3)) zero"),
    ("check: SPI does not check MISO's delay",
     "(low |> changes miso |> at_most (Option.value valid ~default:max_clock)) nop",
     "(low |> changes miso |> at_most (max max_clock (Option.value valid ~default:0))) nop"),
    ("check: UART takes an edge anywhere in a bit",
     "|> window ((n / 2) - 1 - tol) ((n / 2) - 1 + tol)) nop in",
     "|> window (min tol 0) max_clock) nop in"),
    ("check: UART takes any stop bit",
     "|> flag Flag.cnt_zero |> pin_hi pin)",
     "|> flag Flag.cnt_zero)"),
]


# version 4, F1 (256-bit records; ENGINE.md, F1.1 to F1.11 and the V6 rules): at least two per rule
V4_MUTANTS = [
    ("F1.1: B's records are read from A's base", "+: mux2 slot base_b.value (zero 7) in", "+: zero 7 in"),
    ("F1.1: the overflow record comes from A's main count for B too", "rec_main +: mux2 slot main_b.value main_locs.value in", "rec_main +: main_locs.value in"),
    ("F1.3: a main count above 64 is taken as it is", "((h.main_locs ==:. 0) |: (h.main_locs >:. 64))\n", "(h.main_locs ==:. 0)\n"),
    ("F1.3: B's main count 0 is taken as it is", "main_b <-- mux2 ((h.main_locs ==:. 0) |: (h.main_locs >:. 64))", "main_b <-- mux2 (h.main_locs >:. 64)"),
    ("F1.3: more than 128 records are taken as they are", "((h.spec_locs ==:. 0) |: (h.spec_locs >:. 128))", "(h.spec_locs ==:. 0)"),
    ("F1.3: B's base is taken while running", "when_ (h.base_b_we &: in_idle)", "when_ h.base_b_we"),
    ("F1.3: a main count write leaves image_valid", "h.spec_locs_we &: in_idle |: main_we in", "h.spec_locs_we &: in_idle |: (main_we &: gnd) in"),
    ("F1.3: a refused base write is not reported", "h.main_locs_we |: h.base_b_we |: h.main_b_we |: h.tbl_we", "h.main_locs_we |: h.main_b_we |: h.tbl_we"),
    ("F1.4: a start location above the main records is taken", "    inside h.start_loc main_locs\n    &: inside", "    vdd\n    &: inside"),
    ("F1.4: a recover location above the main records is taken", "    &: inside h.recover_loc main_locs\n", ""),
    ("F1.4: main records past the region are taken", "    &: (uresize main_locs.value 8 <=: spec_locs.value)\n", ""),
    ("F1.4: B's base inside A's main records is taken", "            &: (base_b.value >=: main_locs.value)\n", ""),
    ("F1.4: B's main records past the region are taken", "uresize base_b.value 8 +: uresize main_b.value 8 <=: spec_locs.value", "uresize base_b.value 8 <=: spec_locs.value"),
    ("F1.5: edges 2 and 3 count one cycle early", "in_eval &: ovf &: (beat.value <:. 5)", "in_eval &: ovf &: (beat.value <:. 4)"),
    ("F1.5: edges 2 and 3 count while they are read", "then e.valid &: ovf &: ~:late else", "then e.valid &: ovf else"),
    ("F1.5: edges 2 and 3 count without ovf", "then e.valid &: ovf &: ~:late else", "then e.valid &: ~:late else"),
    ("V6 rule 1: a change in a late cycle is dropped", "                [ beat <-- beat.value +:. 1; proc latch ]\n", "                [ beat <-- beat.value +:. 1; proc latch; changed <-- changed.value ]\n"),
    ("V6 rule 1: a change in a late cycle does not age", "mux2 (loading &: changed_all.:(p)) a (zero age_bits)", "mux2 (in_fetch &: changed_all.:(p)) a (zero age_bits)"),
    ("V6 rule 2: UNEXPECTED is judged in the late cycles", "let unexp_now = in_eval &: ~:late &:", "let unexp_now = in_eval &:"),
    ("V6 rule 2: TIMEOUT is judged in the late cycles", "in_eval &: ~:late &: ~:any_fire &: hdr.inv_en", "in_eval &: ~:any_fire &: hdr.inv_en"),
    ("V6 rule 2: AMBIGUOUS is judged in the late cycles", "let amb_now = in_eval &: ~:late &:", "let amb_now = in_eval &:"),
    ("V6 rule 3: a fast edge hides a waiting watched change", "((changed.value &: hdr.watch &: ~:(e.chg_mask) ==:. 0)", "(vdd"),
    ("V6 rule 3: a fast edge is held by a change it uses", "((changed.value &: hdr.watch &: ~:(e.chg_mask) ==:. 0)", "((changed.value &: hdr.watch ==:. 0)"),
    ("V6 rule 3: a fast edge fires beside a double change", "mux2 late (amb_pins ==:. 0) (", "mux2 late vdd ("),
    ("V6 rule 4: a self-loop that waits on a change fires late", "((e.chg_mask ==:. 0) |: (e.target <>: cur_loc.value))", "vdd"),
    ("V6 rule 4: every self-loop waits for the whole record", "((e.chg_mask ==:. 0) |: (e.target <>: cur_loc.value))", "(e.target <>: cur_loc.value)"),
    ("V6 rule 5: the last read is made when an edge leaves", "(late &: (beat.value ==:. 3) &: ~:late_leaves)", "(late &: (beat.value ==:. 3) &: ~:(late_leaves &: gnd))"),
    ("V6 rule 5: the last read is dropped at a self-loop too", "(mux2 f0 l0 (f1 &: l1))", "((f0 |: f1) |: (l0 &: l1 &: gnd))"),
    ("V6 rule 5: edge 1's target decides when edge 0 fires", "(mux2 f0 l0 (f1 &: l1))", "(((f0 |: f1) &: l1) |: (l0 &: gnd))"),
    ("F1.7: edges 2 and 3 count at the main record", "mux2 (winner.:(1) &: ~:in_compute) rec_ovf rec_main; mux2 in_compute cmp_no winner.:(0) ]", "rec_main; mux2 in_compute cmp_no winner.:(0) ]"),
    ("F1.7: edge 1 counts as edge 0", "mux2 (winner.:(1) &: ~:in_compute) rec_ovf rec_main; mux2 in_compute cmp_no winner.:(0) ]", "mux2 (winner.:(1) &: ~:in_compute) rec_ovf rec_main; mux2 in_compute cmp_no gnd ]"),
    ("F1.8: no context in the log", "concat_msb [ mux2 dual slot log_ts.:(31);", "concat_msb [ log_ts.:(31);"),
    ("F1.8: the context bit with one context too", "concat_msb [ mux2 dual slot log_ts.:(31);", "concat_msb [ slot |: (~:dual &: halted_viol.value);"),
    # P52 and P53 see these; the first needs a time of 2^31 cycles, which no simulation reaches
    ("timestamp: the register for the borrow steps one clock early", "mux2 (select timestamp 4 0 ==:. 31) (x -:. 1) x", "mux2 (select timestamp 4 0 ==:. 30) (x -:. 1) x"),
    ("V6 stress: B runs with A's mode", "stress = mux2 slot h.stress_mode_b h.stress_mode;", "stress = h.stress_mode;"),
    ("V6 stress: A runs with B's mode", "stress = mux2 slot h.stress_mode_b h.stress_mode;", "stress = h.stress_mode_b;"),
    ("V6: the overflow record's window from the main record's place", "(Compact.edge_lsb k + off)", "(Compact.edge_lsb (k land 1) + off)"),
    # what may wait at the store port (P51); the limits P34, P40 and P41 build on it
    ("store port: the engine's read does not hold the port", "let engine_port = fetch_rd |: sweeping.value |: store_we in", "let engine_port = sweeping.value |: store_we in"),
    ("port contract: a written lane byte stays in its register", "      ; when_ written [ u.wv <--. 0 ]\n", ""),
    ("port contract: the table's read is asked for again after its grant", "      ; when_ g_tr [ tb_rv <--. 0 ]\n", ""),
    ("port contract: a written table byte stays in its register", "      ; when_ g_tw [ tb_wv <--. 0 ]\n", ""),
    ("port contract: a start reads the table though it is off", "tb_rv <-- h.tbl_en; tb_moved", "tb_rv <--. 1; tb_moved"),
]

# the shared decoder: only a test with its own decoder can see these (test_record.ml)
V4_LAYOUT_MUTANTS = [
    ("F1.1 decoder: drive 0 and drive 1 swapped", "per (fun c -> c ==:. 2), per", "per (fun c -> c ==:. 1), per"),
    ("F1.1 decoder: a released pin is driven", "per (fun c -> c ==:. 1 |: (c ==:. 2))", "per (fun c -> c <>:. 0)"),
    ("F1.1 decoder: the scale bit ignored", "mux2 scale (concat_msb [ x; gnd ]) (concat_msb [ gnd; x ])", "mux2 (scale &: gnd) (concat_msb [ x; gnd ]) (concat_msb [ gnd; x ])"),
    ("F1.1 decoder: no upper bound reads 32,767", "mux2 (hi ==: ones 15) (ones 16) (wide hi)", "wide hi"),
    ("F1.1 decoder: an invariant on clock 2 is none", "inv_en = inv_clk <>:. 3;", "inv_en = inv_clk <:. 2;"),
    ("F1.1 decoder: location 0 is no target", "valid = nt <>:. 0 }", "valid = (nt <>:. 0) &: (nt <>:. 63) }"),
    ("F1.1 encoder: a scaled lo is rounded up", "let lo = if scale then e.lo / 2 else e.lo in", "let lo = if scale then (e.lo + 1) / 2 else e.lo in"),
    ("F1.1 encoder: a scaled hi is rounded down", "min 32766 ((e.hi + 1) / 2)", "min 32766 (e.hi / 2)"),
]
V4_SPI_MUTANTS = [
    ("F1.3: B's base and main count swapped in the read back", "[ st.main_locs; st.base_b; st.main_b ]", "[ st.main_locs; st.main_b; st.base_b ]"),
    ("F1.3: a main count of 128 and more keeps its low bits", "mux2 spec_locs_r.value.:(7) (zero 7) (select spec_locs_r.value 6 0)", "select spec_locs_r.value 6 0"),
    ("F1.3: A's stress mode reads back 0", "concat_msb [ stress_mode.value; start_loc.value ]", "concat_msb [ zero 2; start_loc.value ]"),
    ("F1.3: B's stress mode from the wrong bits", "stress_mode_b = select two.value 3 2", "stress_mode_b = select two.value 1 0"),
]
V4_SPEC_MUTANTS = [
    ("F1.1: an upper limit the record cannot hold is accepted", "e.guard.hi = max_clock - 1 || e.guard.hi = max_clock - 2", "e.guard.hi = max_clock - 1"),
    ("F1.9: locations with overflow stay where they are", "  | first :: rest when not Layout.padded ->", "  | first :: rest when Layout.padded ->"),
    ("F1.9: edges 2 and 3 taken to count with edges 0 and 1", "if k >= 2 then 6 else Layout.entry + 1", "if k >= 9 then 6 else Layout.entry + 1"),
    ("F1.9: a held edge's window is not looked at", "else if held && known && e.hi < full", "else if false && held && known && e.hi < full"),
    ("F1.9: a held edge whose clock is unknown is accepted", "else if held && not known", "else if false && held && not known"),
    ("F1.10: a start counts as a load though the spec stores", "let stores = List.exists t.locs ~f:(fun l -> List.exists l.edges ~f:(fun e -> e.action.tbl = Tbl_op.store)) in", "let stores = false && List.exists t.locs ~f:(fun l -> List.exists l.edges ~f:(fun e -> e.action.tbl = Tbl_op.store)) in"),
    ("F1.10: a start always counts as a store", "let stores = List.exists t.locs ~f:(fun l -> List.exists l.edges ~f:(fun e -> e.action.tbl = Tbl_op.store)) in", "let stores = true || List.exists t.locs ~f:(fun l -> List.exists l.edges ~f:(fun e -> e.action.tbl = Tbl_op.store)) in"),
    ("F1.10: a fast lane beside table operations is accepted", "let table_lane_bit = 4.", "let table_lane_bit = 2."),
]
V4_LOADER_MUTANTS = [
    ("F1.10: two packet lanes, the limit one clock lower", "let min_byte_clocks = 20", "let min_byte_clocks = 19"),
    ("F1.10: two packet lanes, a missing speed is accepted", "| None -> Some (Printf.sprintf \"two packet lanes: the clocks", "| None when l >= 0 -> None\n      | None -> Some (Printf.sprintf \"two packet lanes: the clocks"),
    ("F1.11: B may start inside A's overflow records", "if h.(13) = 2 && misfit end_a h.(16)", "if false && misfit end_a h.(16)"),
    ("F1.11: a count too high is accepted", "else records <> place in", "else records > place in"),
    ("F1.11: the older format is accepted", "else if List.nth_exn b 4 <> Host_spi.format_version", "else if List.nth_exn b 4 > Host_spi.format_version"),
    ("F1.11: B's stress mode is not written", "two land 0xF3 lor (snd (stress i) lsl 2)", "two land 0xF3"),
    ("F1.11: A's stress mode is not written", "loc lor (stress lsl 6); recover", "loc lor (stress * 0); recover"),
]
V4_PAIR_MUTANTS = [
    ("F1.9: a pair past 128 records is accepted", "if n a + n b > 2 * num_locs then", "if n a + n b > 4 * num_locs then"),
    ("F1.9: the pair is laid out in the specs' own order", "{ s with spec = Spec.overflow_first s.spec }", "{ s with spec = Fn.id s.spec }"),
]

# version 4, stage 2: compute records (2026-12-27; ENGINE.md, F2; test_compute.ml, test_compute_demos.ml, test_lockstep.ml, P54 to P56)
F2_MUTANTS = [
    ("F2.1: an operation is skipped", "let cmp_run = in_compute &: ~:start_ok in", "let cmp_run = in_compute &: ~:start_ok &: ~:(beat.value ==:. 5) in"),
    ("F2.1: `last` is ignored", "let op_last = op.:(23) |: (beat.value ==:. C.operations - 1) in", "let op_last = (op.:(23) &: gnd) |: (beat.value ==:. C.operations - 1) in"),
    ("F2.1: a record without `last` does not end", "let op_last = op.:(23) |: (beat.value ==:. C.operations - 1) in", "let op_last = op.:(23) in"),
    ("F2.1: source A and source B from the same field", "let op_a = source ~high (select op 9 7) in", "let op_a = source ~high (select op 12 10) in"),
    ("F2.1: a compare writes its difference", "let writes k = cmp_run &: ~:(is_op C.Op.cmp) &:", "let writes k = cmp_run &:"),
    ("F2.3: the branch uses the flags from before the last operation", "[ vdd; z'; ~:z'; c'; ~:c'; n'; ~:n'; gnd ]", "[ vdd; flag_z.value; ~:(flag_z.value); flag_c.value; ~:(flag_c.value); flag_n.value; ~:(flag_n.value); gnd ]"),
    ("F2.3: carry and no carry swapped in the branch", "[ vdd; z'; ~:z'; c'; ~:c'; n'; ~:n'; gnd ]", "[ vdd; z'; ~:z'; ~:c'; c'; n'; ~:n'; gnd ]"),
    ("F2.3: the branch goes the other way", "cur_loc <-- ~:(mux2 holds (select", "cur_loc <-- ~:(mux2 (~:holds) (select"),
    ("F2.3: a record costs one cycle more", "when_ (hdr.policy ==:. Policy.compute) [ phase <--. phase_compute; beat <--. 0 ] ]", "when_ (hdr.policy ==:. Policy.compute) [ phase <--. phase_compute; beat <--. 7 ] ]"),
    ("F2.3: condition 7 is always true", "n'; ~:n'; gnd ] in", "n'; ~:n'; vdd ] in"),
    ("F2.4: a write of r0 to r3 takes the next clock too, the other context's turn", "when_ (writes k) [ r <-- result ]", "when_ (writes k |: reg spec (writes k)) [ r <-- result ]"),
    ("F2.4: operations read the other context's registers", "(List.map regs ~f:(fun r -> r.value)\n", "(List.map regs ~f:(fun r -> mux2 dual r.other r.value)\n"),
    ("F2.4: a start keeps r3", "proc (List.map (regs @ [", "proc (List.map (List.take regs 3 @ ["),
    ("F2.4: a start keeps the flags", "(regs @ [ flag_z; flag_c; flag_n ])", "regs"),
    ("F2.4: a recovery clears r0 to r3", "          , [ cur_loc <-- recover_lat.value\n", "          , [ proc (List.map regs ~f:(fun r -> r <--. 0)); cur_loc <-- recover_lat.value\n"),
    ("F2.5: the entry action is skipped in a compute record", "let act_en = entry_now |: any_fire in", "let act_en = (entry_now &: ~:(hdr.policy ==:. Policy.compute)) |: any_fire in"),
    ("F2.5: the entry action comes again with the last operation", "        (act_en &: drive)\n        [ pout <-- p2; poe <-- o2 ]", "        ((act_en |: (in_compute &: (beat.value ==:. 0))) &: drive)\n        [ pout <-- p2; poe <-- o2 ]"),
    ("F2.6: a change in an operation's cycle is lost", "c2 phase_compute, (proc latch :: compute_step)", "c2 phase_compute, compute_step"),
    ("F2.6: a second change in a record is not a double change", "multi <-- (multi.value |: (changed.value &: chg_now))", "multi <-- (multi.value |: (changed.value &: chg_now &: repeat ~:in_compute 8))"),
    ("F2.7: the age stops at 7", "[ when_ (changed.value.:(p) &: (a.value <>:. age_max)) [ a <-- a.value +:. 1 ] ]))", "[ when_ (changed.value.:(p) &: (a.value <>:. 7)) [ a <-- a.value +:. 1 ] ]))"),
    ("F2.7: a change stops ageing during the operations", "[ when_ (changed.value.:(p) &: (a.value <>:. age_max)) [ a <-- a.value +:. 1 ] ]))", "[ when_ (changed.value.:(p) &: ~:in_compute &: (a.value <>:. age_max)) [ a <-- a.value +:. 1 ] ]))"),
    ("F2.9: the read is asked for after the first pointer write", "let cmp_ask = (cmp_fire &: own_tbl &: (cmp_ptr |: tb_moved.value))", "let cmp_ask = (own_tbl &: (cmp_ptr |: (cmp_fire &: tb_moved.value)))"),
    ("F2.9: a pointer write before the last operation asks for no read", "(cmp_ptr |: tb_moved.value)) -- \"f_cmp_ask\"", "(cmp_ptr |: (tb_moved.value &: cmp_ptr))) -- \"f_cmp_ask\""),
    ("F2.9: a byte read too early does not set tbl_late", "(tb_load &: own_tbl |: cmp_tbl) &: ~:(tb_ok.value)", "(tb_load &: own_tbl |: (cmp_tbl &: gnd)) &: ~:(tb_ok.value)"),
    ("F2.9: a byte read too early is the old one", "         ; tb_q.value |: repeat ~:(tb_ok.value &: own_tbl) 8\n", "         ; tb_q.value |: repeat ~:own_tbl 8\n"),
    ("F2.9: the table is read without its ownership", "         ; tb_q.value |: repeat ~:(tb_ok.value &: own_tbl) 8\n", "         ; tb_q.value |: repeat ~:(tb_ok.value) 8\n"),
    ("F2.9: the pointer is written without its ownership", "let cmp_ptr = (cmp_ptr_any &: own_tbl)", "let cmp_ptr = (cmp_ptr_any &: (own_tbl |: vdd))"),
    ("F2.9: own_err is not set", "~:tb_shift |: cmp_ptr_any |: cmp_tbl_any) &: ~:own_tbl", "~:tb_shift) &: ~:own_tbl"),
    ("F2.9: a pointer write keeps the old byte", "select tb_ptr.value 2 0; result ]; tb_ok <--. 0;", "select tb_ptr.value 2 0; result ];"),
    ("F2.10: the high byte is the low one", "mux2 high (select clk0 15 8) (select clk0 7 0)", "mux2 (high &: gnd) (select clk0 15 8) (select clk0 7 0)"),
    ("F2.10: bit 14 of a constant reads the clock's high byte", "let high = ~:op_const &: op.:(14) in", "let high = op.:(14) in"),
    ("F2.11: the false branch counts as true", "mux2 in_compute cmp_no winner.:(0) ]", "mux2 in_compute gnd winner.:(0) ]"),
    ("F2.11: a compute record is not counted", "let cov_fire = (any_fire |: cmp_fire) &:", "let cov_fire = (any_fire |: (cmp_fire &: gnd)) &:"),
    ("F2.11: the digest does not see a compute branch", "let taken_q = reg spec (any_fire |: cmp_fire) in", "let taken_q = reg spec any_fire in"),
    ("F2.14: an operation writes though a start takes effect", "let cmp_run = in_compute &: ~:start_ok in", "let cmp_run = in_compute in"),
    ("F2.14: a start keeps the pointer's mark", "tb_rv <-- h.tbl_en; tb_moved <--. 0; tb_late", "tb_rv <-- h.tbl_en; tb_late"),
    ("F2.14: a branch is counted though a start takes effect", "cmp_fire <== (cmp_run &: op_last);", "cmp_fire <== (in_compute &: op_last);"),
    ("F2.14: a stop holds back the operation in its cycle", "let cmp_run = in_compute &: ~:start_ok in", "let cmp_run = in_compute &: ~:start_ok &: ~:stop_me in"),
]

F2_ALU_MUTANTS = [
    ("F2.2: the carry is not kept", "(sum.:(8) ^: minus)) i.c\n", "(sum.:(8) ^: minus)) gnd\n"),
    ("F2.2: flags change without `set flags`", "z_next = mux2 i.set_flags (result ==:. 0) i.z", "z_next = (result ==:. 0)"),
    ("F2.2: the borrow is inverted", "(sum.:(8) ^: minus)) i.c\n", "sum.:(8)) i.c\n"),
    ("F2.2: a subtract with borrow adds it", "(i.c ^: minus) minus in", "i.c minus in"),
    ("F2.2: a compare takes the carry", "(is_op Compute.Op.sub &: i.with_carry)", "(minus &: i.with_carry |: (is_op Compute.Op.cmp &: i.c))"),
    ("F2.2: an add takes the carry", "mux2 (is_op Compute.Op.adc |:", "mux2 (is_op Compute.Op.adc |: is_op Compute.Op.add |:"),
    ("F2.2: a shift brings in 0", "concat_msb [ i.with_carry &: i.c; select i.a 7 1 ]", "concat_msb [ gnd; select i.a 7 1 ]"),
    ("F2.2: a shift always brings in the carry", "concat_msb [ i.with_carry &: i.c; select i.a 7 1 ]", "concat_msb [ i.c; select i.a 7 1 ]"),
    ("F2.2: a shift loses the bit that goes out", "(~:(i.code.:(2)) |: shr)", "(~:(i.code.:(2)))"),
    ("F2.2: and, xor and move change the carry", "(i.set_flags &: (~:(i.code.:(2)) |: shr))", "i.set_flags"),
    ("F2.2: the flag N is bit 6", "mux2 i.set_flags result.:(7) i.n", "mux2 i.set_flags result.:(6) i.n"),
    ("F2.2: and is or", "i.a &: i.b;", "i.a |: i.b;"),
]
F2_SPEC_MUTANTS = [
    ("F2.6: the lost sight of a pin gives no warning", "if m.watch land bit p <> 0 && sees l land bit p = 0", "if false && m.watch land bit p <> 0 && sees l land bit p = 0"),
    ("F2.7: a change 16 cycles old is accepted", "            if age > age_max\n", "            if age > age_max + 1\n"),
    ("F2.7: the 2 cycles before edges 2 and 3 are not counted", "let late = if List.length l.edges > 2 then 2 else 0 in\n      let too_old", "let late = 0 in\n      let too_old"),
    ("F2.7: a loop of compute records alone is accepted", "| Error m -> if Option.is_some l.compute then", "| Error m -> if false && Option.is_some l.compute then"),
    ("F2.8: a window that is over before it counts is accepted", "e.guard.changed = 0 && e.guard.hi < v", "e.guard.changed = 0 && e.guard.hi < v - 1"),
    ("F2.8: an invariant that is over before its check is accepted", "clk c' = c && hi < v &&", "clk c' = c && hi < v - 1 &&"),
    ("F2.8: a compute record adds n + 2 cycles", "~f:(fun c -> List.length c.ops + 3)\n", "~f:(fun c -> List.length c.ops + 2)\n"),
    ("F2.9: a table byte after a pointer write is accepted", "Some (p, _) -> p < k | None", "Some (p, _) -> p < k - 6 | None"),
    ("F2.9: an operation that reads the table too early is accepted", "if Op.reads_table op then too_early o (t + o)", "if Op.reads_table op then too_early o (t + o + 1)"),
    ("F2.9: a pointer write too early is accepted", "if moves_pointer locs.(k) then too_early last (t + last)", "if moves_pointer locs.(k) then too_early last (t + last + 1)"),
    ("F2.9: a table operation with the table off is accepted", "       if (not h.tbl) && List.exists c.ops", "       if false && (not h.tbl) && List.exists c.ops"),
    ("F2.10: the clock macro in a location with a prescaler is accepted", "bad (high && l.prescale <> 0)", "bad (false && high && l.prescale <> 0)"),
    ("F2.13: a carry on an add is accepted", "bad (o.with_carry && o.code <> Compute.Op.sub", "bad (false && o.with_carry && o.code <> Compute.Op.sub"),
]
F2_LOADER_MUTANTS = [
    ("rule 24c: the recover location is not looked at", "else if bits recover lsr 2 <= packet_lanes", "else if false && bits recover lsr 2 <= packet_lanes"),
    ("rule 24c: B's locations are looked up as A's", "(if b then base_b i else 0) + loc in", "(if b then 0 else 0) + loc in"),
    ("F2.13: reserved bits are accepted", "if f 240 16 <> 0\n", "if false && f 240 16 <> 0\n"),
    ("F2.13: condition 7 is accepted", "else if f 224 4 > 6\n", "else if f 224 4 > 7\n"),
    ("F2.13: a watch mask or an invariant is accepted", "else if f 41 8 <> 0 || f 23 2 <> 3 || f 25 16 <> 0 ||", "else if"),
    ("F2.13: the false way's target is not checked", "63 - f 228 6 >= main || 63 - f 234 6 >= main", "63 - f 228 6 >= main"),
    ("F2.13: operations after the last one are accepted", "else if List.exists rest ~f:(fun k -> op k <> 0)", "else if List.exists rest ~f:(fun k -> op k < 0)"),
    ("F2.13: a carry on another operation is accepted", "if g 3 1 = 1 && code <> Layout.Compute.Op.sub", "if false && g 3 1 = 1 && code <> Layout.Compute.Op.sub"),
    ("F2.13: a constant without a use is accepted", "else if (constant && code = Layout.Compute.Op.shr) ||", "else if false && (constant && code = Layout.Compute.Op.shr) ||"),
    ("F2.13: only the last operation is checked", "else List.find_map used ~f:", "else List.find_map (List.drop used last) ~f:"),
]
# version 4, F3: other inputs, outputs and wires (test_more_pins.ml, test_more_pins_demos.ml, test_loader.ml, test_two.ml)
F3_MUTANTS = [
    ("F3.2: a context reads through the other one's alt", "mux2 slot h.alt_b h.alt_a -- \"f_alt\"", "mux2 slot h.alt_a h.alt_b -- \"f_alt\""),
    ("F3.2: ui goes through one flop", "let ui_s = reg spec ui_1 in", "let ui_s = ui_1 in"),
    ("F3.2: two ui inputs are exchanged", "let ui_1 = reg spec i.ui_in in", "let ui_1 = reg spec (concat_msb [ select i.ui_in 4 2; i.ui_in.:(0); i.ui_in.:(1) ]) in"),
    ("F3.2: the wires are read in the other order", "let more = concat_msb [ wires.value; ui_s ] in", "let more = concat_msb [ wires.value.:(0); wires.value.:(1); wires.value.:(2); ui_s ] in"),
    ("F3.3: the past sample is always uio's", "through alt (mux2 dual (reg spec pins_q) pins_q) (mux2", "through (alt &: zero 8) (mux2 dual (reg spec pins_q) pins_q) (mux2"),
    ("F3.3: with two contexts the past sample is one clock old", "(mux2 dual (past more_q) more_q)", "more_q"),
    ("F3.2: the trace sees the logical pins' changes", "~:(tr_first.value) &: (chg_clk &: h.trace_mask", "~:(tr_first.value) &: (((chg_clk &: zero 8) |: chg_now) &: h.trace_mask"),
    ("F3.4: the log shows uio", "viol_kind_now; pins_s ]", "viol_kind_now; pins_c ]"),
    ("F3.8: a lane reads its pins from uio only", "sync1 = through (mux2 (dual &: h.owners.:(2 + l)) h.alt_b h.alt_a) sync1 (concat_msb [ wires.value; ui_1 ])", "sync1"),
    ("F3.8: a lane sees ui one clock late", "sync1 (concat_msb [ wires.value; ui_1 ])", "sync1 (concat_msb [ wires.value; ui_s ])"),
    ("F3.5: an output shows the pin before its source", "sourced (mux p (List.init 4 ~f:src_code)) e))", "e))"),
    ("F3.5: a released pin shows its stored value", "c.:(3) &: (~:oe |: sourced", "c.:(3) &: ((oe &: gnd) |: sourced"),
    ("F3.5: with one context a code that names B shows B's flops", "mux2 b (dual &: of_pin poe_b) (of_pin poe_a)", "mux2 b (of_pin poe_b |: ~:dual) (of_pin poe_a)"),
    ("F3.5: an output shows the other context's pin", "let e = mux2 b (of_pin pout_b) (of_pin pout_a)", "let e = mux2 b (of_pin pout_a) (of_pin pout_b)"),
    ("F3.6: a shown pin still needs uio", "|: concat_lsb (List.init 8 ~f:shown)", "|: (concat_lsb (List.init 8 ~f:shown) &: zero 8)"),
    ("F3.6: an output gives the pin to both contexts", "c.:(3) &: (c.:(2) ==: slot) &: (select c 1 0 ==:. p)", "c.:(3) &: (select c 1 0 ==:. p)"),
    ("F3.6: an output that is off gives the pin too", "c.:(3) &: (c.:(2) ==: slot) &:", "(c.:(2) ==: slot) &:"),
    ("F3.7: every context writes every wire", "let wire_mine = ~:(repeat dual 3 &: (h.wire_own ^: repeat slot 3)) in", "let wire_mine = ones 3 in"),
    ("F3.7: with one context wire_own still counts", "let wire_mine = ~:(repeat dual 3 &: ", "let wire_mine = ~:("),
    ("F3.7: the wires keep their value in Idle", "[ wires <--. 0 ]", "[]"),
    ("F3.7: the wires' past samples are kept in Idle", "mux2 chip_idle (zero 3) (select w 7 5)", "select w 7 5"),
    ("F3.7: a write clears the wires that are not its own", "(wires.value &: ~:wire_mine |: (select result 2 0 &: wire_mine))", "(select result 2 0 &: wire_mine)"),
]
F3_SPI_MUTANTS = [
    ("F3.1: alt_a can be written while running", "when_ (wr_csr &: a_is (0x43 + k) &: ~:(st.busy)) [ r <-- byte ]", "when_ (wr_csr &: a_is (0x43 + k)) [ r <-- byte ]"),
    ("F3.1: wire_own can be written while running", "when_ (wr_csr &: a_is 0x47 &: ~:(st.busy))", "when_ (wr_csr &: a_is 0x47)"),
    ("F3.1: alt_b reads as alt_a", "[ alt_b.value; out_lo.value;", "[ alt_a.value; out_lo.value;"),
]
F3_LOADER_MUTANTS = [
    ("F3.9: a setting for B with one context is accepted", "    if dual\n    then None\n    else if p.alt_b <> 0", "    if true\n    then None\n    else if p.alt_b <> 0"),
    ("F3.9: an open-drain pin may read another input", "let m = open_drain land mine c land alt c in", "let m = 0 * open_drain land mine c land alt c in"),
    ("F3.9: an output may show an open-drain pin", "if (open_drain land mine c) lsr pin land 1 = 1", "if (0 * open_drain land mine c) lsr pin land 1 = 1"),
    ("F3.9: the falling-edge sampler may read ui", "&& (alt c lsr data) land 1 = 1", "&& (alt c lsr data) land 1 = 2"),
    ("F3.9: the lane's settings are judged by A's alt", "let c = if dual then (owners lsr (2 + l)) land 1 else 0 in", "let c = ignore owners; 0 in"),
    ("F3.9: start does not look at the pins again", "let%bind () = check_pins ?lanes transport pins in", "let%bind () = if false then check_pins ?lanes transport pins else Ok () in"),
    ("F3.9: a released pin on an output gives no warning", "if List.mem cs c ~equal:Int.equal && (releases_of i c lsr pin) land 1 = 1", "if List.mem cs c ~equal:Int.equal && (releases_of i c lsr pin) land 1 = 2"),
    ("F3.9: the trace beside other inputs gives no warning", "if trace && (alt <> 0 || writes_wires i c)", "if (not trace) && false && (alt <> 0 || writes_wires i c)"),
]
F3_PAIR_MUTANTS = [
    ("F3.9: a wire set by both is accepted", "| `Exactly v when v land lnot mine <> 0 ->", "| `Exactly v when v land lnot mine > 9 ->"),
    ("F3.9: unknown bits for another's wire give no warning", "| `At_most v when v land lnot mine <> 0 ->", "| `At_most v when v land lnot mine > 9 ->"),
    ("F3.9: one output for two pins is accepted", "(match List.find_a_dup outputs ~compare:Int.compare with", "(match List.find_a_dup (List.take outputs 1) ~compare:Int.compare with"),
    ("F3.9: one logical pin with two sources is accepted", "if (driven a land driven b) lsr p land 1 = 1 && not", "if (driven a land driven b) lsr p land 1 = 2 && not"),
    ("F3.9: an output that also drives uio gives no warning", "if m = 0 then [] else [ Printf.sprintf \"%s owns uio", "if m >= 0 then [] else [ Printf.sprintf \"%s owns uio"),
]
F3_DEMO_MUTANTS = [
    ("demo F3 2: the wire stays up after the I2C stop", "compute \"free\" [ Op.mov Wires (Const 0) ]", "compute \"free\" [ Op.mov Wires (Const (1 lsl wire)) ]"),
    ("demo F3 2: every address sets the wire", "loc \"whose\" [ edge ~goto:\"hit\" (always |> flag Flag.addr_match) nop;", "loc \"whose\" [ edge ~goto:\"hit\" always nop;"),
    ("demo F3 2: the sender does not wait for the wire", "e.guard |> rises on }", "(ignore (on : int); e.guard) }"),
]
# the four demos (src/compute_specs.ml), each judged from outside (test_compute_demos.ml)
F2_DEMO_MUTANTS = [
    ("demo LIN: the sum drops its carry", "Op.adc (Reg 1) (R 1) (Const 0) ]", "Op.add (Reg 1) (R 1) (Const 0) ]"),
    ("demo LIN: the checksum is sent as it is", "Op.xor Tx (R 1) (Const 0xFF) ] ~cond:Zero ~goto:\"p_cks\"", "Op.xor Tx (R 1) (Const 0) ] ~cond:Zero ~goto:\"p_cks\""),
    ("demo LIN: the sum takes the byte received, not the table's", "(lin_add Table)", "(lin_add Rx)"),
    ("demo LIN: the classic checksum, without the identifier", "[ Op.mov (Reg 1) Rx; Op.cmp Rx (Const publish) ]", "[ Op.mov (Reg 1) (Const 0); Op.cmp Rx (Const publish) ]"),
    ("demo LIN: any sync byte is taken", "~cond:Zero ~goto:\"pid\" ~otherwise:\"idle\" ]", "~goto:\"pid\" ~otherwise:\"idle\" ]"),
    ("demo LIN: a break of 9 bits is taken", "after ((11 * n) - 1)", "after ((8 * n) - 1)"),
    ("demo LIN: a wrong checksum is good", "~cond:Zero ~goto:\"good\" ~otherwise:\"bad\"", "~goto:\"good\" ~otherwise:\"bad\""),
    ("demo LIN: a bit that reads back wrong is not seen", "flag Flag.tx_bit |> pin_hi pin) same", "flag Flag.tx_bit) same"),
    ("demo checker: 2 bytes for every length below 8", "Op.mov (Reg 2) (Const 4);", "Op.mov (Reg 2) (Const 2);"),
    ("demo checker: a wrong checksum is not reported", "~goto:\"idle\" ~otherwise:\"wrong_checksum\"", "~goto:\"idle\" ~otherwise:\"idle\""),
    ("demo checker: a frame that stops early is waited for", "let more = [ edge ~goto:\"idle\" (always |> after (4 * n)) nop ] in", "let more = [] in"),
    ("demo UART: a length of 33 is taken", "Op.cmp Rx (Const 33)", "Op.cmp Rx (Const 34)"),
    ("demo UART: a length of 0 waits for data", "[ Op.mov ~flags:true (Reg 2) (R 0) ] ~cond:Zero ~goto:\"k\"", "[ Op.mov ~flags:true (Reg 2) (R 0) ] ~cond:Zero ~goto:\"d\""),
    ("demo UART: the length is not in the sum", "Op.mov (Reg 0) Rx; Op.mov (Reg 1) Rx;", "Op.mov (Reg 0) Rx; Op.mov (Reg 1) (Const 0);"),
    ("demo UART: the answer's sum is one too high", "Op.sub Tx (R 3) (Const 5)", "Op.sub Tx (R 3) (Const 4)"),
    ("demo I2C: the CRC's polynomial is wrong", "(Const 0xE0)", "(Const 0xC0)"),
    ("demo I2C: the address is not doubled", "Op.add ~flags:true (Reg 2) Rx Rx;", "Op.mov ~flags:true (Reg 2) Rx;"),
    ("demo I2C: the pointer's high byte is always 0", "Op.adc (Reg 3) (R 3) (Const 0);", "Op.and_ (Reg 3) (R 3) (Const 0);"),
    ("demo I2C: the CRC keeps the frame before", "[ Op.mov (Reg 1) (Const 0) ] ~goto:\"addr\"", "[ Op.mov (Reg 2) (Const 0) ] ~goto:\"addr\""),
    ("demo I2C: the PEC comes after one byte", "[ Op.mov (Reg 0) (Const 2) ]", "[ Op.mov (Reg 0) (Const 1) ]"),
]


def in_shard(k):
    """SHARD=i/n (GitHub Actions matrix): run only the selected mutants whose running
    index k is i mod n; unset runs all."""
    s = os.environ.get("SHARD")
    if not s:
        return True
    i, n = map(int, s.split("/"))
    return k % n == i


def run(cmd):
    return subprocess.run(cmd, shell=True, capture_output=True, text=True)


# seconds for one run of the whole suite. It was 900 and a timeout counted as KILLED: on 2026-12-15 57 of
# the 237 mutants took over 890 s in CI, so their kill was not proved (found 2026-12-17)
TEST_TIMEOUT = int(os.environ.get("TEST_TIMEOUT", "2400"))


# only the tests in test/: `dune test` also compares the write-up's figure data (figures/), which almost any
# RTL bug changes, so it counted as a kill with no test failing (found 2026-12-23, BUGS N51)
TESTS = f"timeout {TEST_TIMEOUT} dune build @test/runtest 2>&1"


def main():
    originals = {f: f.read_text() for f in (SRC, SPI, LANE, SPEC, PROTO, TOOLS, TCK, LEARN, CHIP, LOADER, PAIR, CHECKERS, LAYOUT, ALU, COMPUTE_SPECS)}
    mutants = (
        [(SRC, m) for m in MUTANTS] + [(LANE, m) for m in LANE_MUTANTS] + [(SPI, m) for m in SPI_MUTANTS + SPI_MUTANTS_G2 + SPI_MUTANTS_B4]
        + [(SPEC, m) for m in SPEC_MUTANTS] + [(PROTO, m) for m in PROTO_MUTANTS]
        + [(TOOLS, m) for m in TOOLS_MUTANTS] + [(TCK, m) for m in TCK_MUTANTS]
        + [(LEARN, m) for m in LEARN_MUTANTS]
        + [(CHIP, m) for m in CHIP_MUTANTS]
        + [(LOADER, m) for m in LOADER_MUTANTS]
        + [(SRC, m) for m in TWO_MUTANTS] + [(LANE, m) for m in TWO_LANE_MUTANTS] + [(SPI, m) for m in TWO_SPI_MUTANTS] + [(SPEC, m) for m in TWO_SPEC_MUTANTS]
        + [(LOADER, m) for m in TWO_LOADER_MUTANTS] + [(PAIR, m) for m in PAIR_MUTANTS]
        + [(CHECKERS, m) for m in CHECKER_MUTANTS]
        + [(SRC, m) for m in V4_MUTANTS] + [(LAYOUT, m) for m in V4_LAYOUT_MUTANTS] + [(SPI, m) for m in V4_SPI_MUTANTS]
        + [(SPEC, m) for m in V4_SPEC_MUTANTS] + [(LOADER, m) for m in V4_LOADER_MUTANTS] + [(PAIR, m) for m in V4_PAIR_MUTANTS]
        + [(SRC, m) for m in F2_MUTANTS] + [(ALU, m) for m in F2_ALU_MUTANTS] + [(SPEC, m) for m in F2_SPEC_MUTANTS]
        + [(LOADER, m) for m in F2_LOADER_MUTANTS] + [(COMPUTE_SPECS, m) for m in F2_DEMO_MUTANTS]
        + [(SRC, m) for m in F3_MUTANTS] + [(SPI, m) for m in F3_SPI_MUTANTS] + [(LOADER, m) for m in F3_LOADER_MUTANTS] + [(PAIR, m) for m in F3_PAIR_MUTANTS]
        + [(COMPUTE_SPECS, m) for m in F3_DEMO_MUTANTS]
    )
    allow_f = pathlib.Path("mutation/allow_skip.txt")
    allow = {l.split("#")[0].strip() for l in allow_f.read_text().splitlines()} - {""} if allow_f.exists() else set()
    # a pattern that no longer matches tests nothing. Said first (2026-12-22), in a second, not after hours: V1 left
    # five behind. PATTERNS=1 checks only this
    names = [name for _, (name, _, _) in mutants]
    twice = sorted({n for n in names if names.count(n) > 1})
    for n in twice:  # results are kept by name: one would hide the other (2026-12-28)
        print(f"ERROR: two planted bugs have this name: {n}")
    stale = [name for src, (name, old, _) in mutants if originals[src].count(old) != 1 and name not in allow]
    for n in stale:
        print(f"ERROR: the pattern is not found exactly once: {n}")
    if stale or twice or os.environ.get("PATTERNS"):
        print(f"{len(mutants)} mutants, {len(stale)} stale patterns")
        return 1 if stale or twice else 0
    # restored files get their old mtimes back, so out/ stays fresh (scripts/fresh.py)
    mtimes = {f: f.stat().st_mtime_ns for f in originals}
    pre = run("dune build 2>&1")
    if pre.returncode != 0:  # e.g. another dune holds the lock: every mutant would read as 'does not compile'
        print("unmutated tree does not build; nothing run:\n" + pre.stdout[-2000:])
        return 1
    # the unmutated suite must pass, or every mutant reads as KILLED: in CI run 50277566960 (bf7c891)
    # test_images.ml already failed, so that run proved no kill (found 2026-12-19)
    pre = run(TESTS)
    if pre.returncode != 0:
        why = f"did not finish in {TEST_TIMEOUT} s" if pre.returncode == 124 else "fail"
        print(f"ERROR: the tests {why} on the unmutated tree; no mutant run:\n" + pre.stdout[-3000:])
        return 1
    print("the unmutated tests pass", flush=True)
    # KILLED only if the test that mutation/expected.json names fails, by name (2026-12-28; until then any failing test file counted)
    expected = json.loads(pathlib.Path("mutation/expected.json").read_text())
    killed = 0
    rows = []
    k = 0
    try:
        for src, (name, old, new) in mutants:
            # ONLY: substrings separated by "|", any one selects the mutant
            if os.environ.get("ONLY") and not any(o in name for o in os.environ["ONLY"].split("|")):
                continue
            k += 1
            if not in_shard(k - 1):
                continue
            for f, text in originals.items():
                f.write_text(text)
            original = originals[src]
            if original.count(old) != 1:
                rows.append((name, "SKIPPED (pattern not found once)"))
                print(f"SKIPPED   {name}", flush=True)
                continue
            src.write_text(original.replace(old, new))
            b = run("dune build 2>&1")
            if b.returncode != 0:
                rows.append((name, "NO BUILD"))
                print(f"NO BUILD  {name}: does not compile\n{b.stdout[:600]}", flush=True)
                continue
            r = run(TESTS)
            by = ""
            if r.returncode == 124:  # the suite did not finish: no test is known to fail
                rows.append((name, "TIMEOUT"))
            elif r.returncode != 0:
                # every test file that failed; a failure that names none (a crash, no memory) proves no kill
                files = sorted(set(re.findall(r'File "(test/[^"]+\.ml)"', r.stdout)))
                want = expected.get(name, "")
                hit = "test/" + want.split("::")[0] in files
                killed += hit
                rows.append((name, "KILLED" if hit else "NO TEST"))
                by = f"  [{', '.join(files)}]" if files else ": failed, but no test is named\n" + r.stdout[-600:]
                if files and not hit:
                    by += f": but not the expected {want or '(none written down)'}"
            elif expected.get(name, "").startswith("property "):
                rows.append((name, "PROPERTY"))  # no test catches it; formal/vacuity.py must
                by = "  [" + expected[name] + "]"
            else:
                rows.append((name, "SURVIVED"))
            print(f"{rows[-1][1]:9} {name}{by}", flush=True)
    finally:
        for f, text in originals.items():
            f.write_text(text)
            os.utime(f, ns=(mtimes[f], mtimes[f]))
        run("dune build 2>&1")
    tried = sum(1 for _, r in rows if r in ("KILLED", "SURVIVED", "TIMEOUT", "NO TEST"))
    print(f"\n{killed}/{tried} mutants killed")
    # Phase 1.1 (2026-12-09): a skipped mutant is a silent hole, so it fails the run unless
    # mutation/allow_skip.txt names it (one mutant name per line, # comments) with a reason
    bad = [n for n, r in rows if r.startswith("SKIPPED") and n not in allow]
    for n in bad:
        print(f"ERROR: skipped and not in mutation/allow_skip.txt: {n}")
    # never excused by allow_skip.txt: a mutant that does not compile tests nothing (2026-12-23, BUGS N49)
    broken = [n for n, r in rows if r == "NO BUILD"]
    for n in broken:
        print(f"ERROR: does not compile: {n}")
    late = [n for n, r in rows if r == "TIMEOUT"]
    for n in late:
        print(f"ERROR: the tests did not finish in {TEST_TIMEOUT} s: {n}")
    unnamed = [n for n, r in rows if r == "NO TEST"]
    for n in unnamed:
        print(f"ERROR: the run failed, but not by the expected test: {n}")
    # a survivor fails the run too (until 2026-12-20 it was only listed, and CI stayed green)
    alive = [n for n, r in rows if r == "SURVIVED"]
    for n in alive:
        print(f"ERROR: no test fails on this mutant: {n}")
    status = 1 if bad or broken or late or unnamed or alive else 0
    if os.environ.get("ONLY") or os.environ.get("SHARD"):
        return status  # a partial run does not replace results.md
    with open("mutation/results.md", "w") as f:
        f.write("| Mutant | Result |\n|---|---|\n")
        for name, r in rows:
            f.write(f"| {name} | {r} |\n")
        f.write(f"\n{killed}/{tried} killed\n")
    return status


if __name__ == "__main__":
    sys.exit(main())
