#!/usr/bin/env python3
"""Non-vacuity check for the formal properties: each property must FAIL on at least
one RTL mutant. Applies a mutant from mutation/mutate.py to src/engine.ml or src/lane.ml,
generates Verilog into formal/mut/, and runs formal/prove.sh (core) or
formal/prove_lanes.sh (bit lane, L1-L3) on it.

usage: python3 formal/vacuity.py      (from the repo root, with opam env loaded)
"""
import subprocess, pathlib, sys, re, os
sys.path.insert(0, "mutation")
from mutate import MUTANTS as CORE_MUTANTS, TWO_MUTANTS, LANE_MUTANTS as LANE_BASE, TWO_LANE_MUTANTS, SPI_MUTANTS as SPI_BASE, SPI_MUTANTS_G2, SPI_MUTANTS_B4, TWO_SPI_MUTANTS, F3_SPI_MUTANTS, V4_MUTANTS, F2_MUTANTS, F3_MUTANTS
MUTANTS = CORE_MUTANTS + TWO_MUTANTS + V4_MUTANTS + F2_MUTANTS + F3_MUTANTS
LANE_MUTANTS = LANE_BASE + TWO_LANE_MUTANTS
SPI_MUTANTS = SPI_BASE + SPI_MUTANTS_G2 + SPI_MUTANTS_B4 + TWO_SPI_MUTANTS + F3_SPI_MUTANTS

SRC = pathlib.Path("src/engine.ml")
LANE = pathlib.Path("src/lane.ml")
SPI = pathlib.Path("src/host_spi.ml")
# mutant name -> property it should break
TARGETS = {
    "F3.5: an output shows the other context's pin": "P57 (an output changes only in the turns of the context its code names)",
    "F3.5: with one context a code that names B shows B's flops": "P57 (an output changes only in the turns of the context its code names)",
    "F3.7: every context writes every wire": "P58 (a wire changes only in its owner's turn, and is 0 after Idle)",
    "F3.2: the trace sees the logical pins' changes": "P30 (trace entries: delta, levels, address, count, elapsed time)",
    "F3.7: the wires keep their value in Idle": "P58 (a wire changes only in its owner's turn, and is 0 after Idle)",
    "F3.7: a write clears the wires that are not its own": "P58 (a wire changes only in its owner's turn, and is 0 after Idle)",
    "F3.6: an output that is off gives the pin too": "EQ5 (with the new settings 0 the chip is stage 2's)",
    "F3.2: ui goes through one flop": "EQ6 (the same stream on ui gives the same outputs)",
    "F3.3: the past sample is always uio's": "EQ6 (the same stream on ui gives the same outputs)",
    "F3.8: a lane reads its pins from uio only": "EQ6 (the same stream on ui gives the same outputs)",
    "F3.8: a lane sees ui one clock late": "EQ6 (the same stream on ui gives the same outputs)",
    "F2.1: an operation is skipped": "P54 (a compute record takes n + 3 turns)",
    "F2.1: `last` is ignored": "P54 (a compute record takes n + 3 turns)",
    "F2.1: a record without `last` does not end": "P54 (a compute record takes n + 3 turns)",
    "F2.3: the branch goes the other way": "P54 (a compute record takes n + 3 turns)",
    "F2.3: a record costs one cycle more": "P54 (a compute record takes n + 3 turns)",
    "F2.4: a write of r0 to r3 takes the next clock too, the other context's turn": "P55 (one context's operation never changes the other's state)",
    "F2.9: the pointer is written without its ownership": "P55 (one context's operation never changes the other's state)",
    "F2.6: a change in an operation's cycle is lost": "P56 (no pin change is lost, its age is right)",
    "F2.6: a second change in a record is not a double change": "P56 (no pin change is lost, its age is right)",
    "F2.7: the age stops at 7": "P56 (no pin change is lost, its age is right)",
    "F2.7: a change stops ageing during the operations": "P56 (no pin change is lost, its age is right)",
    "F2.9: a pointer write before the last operation asks for no read": "P37 (the data table: operations, pointer, the byte a load takes)",
    "F2.9: a byte read too early does not set tbl_late": "P38 (the data table: lost stores and early loads are flagged)",
    "F2.11: a compute record is not counted": "P25 (coverage accounting: merge, drop, cov_overrun, drop counter)",
    "F1.8: the context bit with one context too": "P52 (a log entry's time and context)",
    "F1.8: no context in the log": "P52 (a log entry's time and context)",
    "timestamp: the register for the borrow steps one clock early": "P53 (the timestamp's two registers agree)",
    "store port: the engine's read does not hold the port": "P13 (in a FETCH read cycle the port does the engine's read)",
    "port contract: a written lane byte stays in its register": "P51 (what may wait at the store port)",
    "port contract: the table's read is asked for again after its grant": "P51 (what may wait at the store port)",
    "port contract: a written table byte stays in its register": "P51 (what may wait at the store port)",
    "port contract: a start reads the table though it is off": "P51 (what may wait at the store port)",
    "V6 rule 1: a change in a late cycle is dropped": "P3 (first change and its time are kept)",
    "V6 rule 2: UNEXPECTED is judged in the late cycles": "P3 (first change and its time are kept)",
    "V6 rule 3: a fast edge hides a waiting watched change": "P50 (late cycles: no watched change is hidden)",
    "V6 rule 4: a self-loop that waits on a change fires late": "P50 (late cycles: no watched change is hidden)",
    "F1.5: edges 2 and 3 count while they are read": "P50 (late cycles: no watched change is hidden)",
    "V6 rule 5: edge 1's target decides when edge 0 fires": "P50 (late cycles: no watched change is hidden)",
    "F1.5: edges 2 and 3 count one cycle early": "P24 (the evaluated record is the store's)",
    "V6 rule 5: the last read is made when an edge leaves": "P36 (the engine's read cycles)",
    "V6 rule 5: the last read is dropped at a self-loop too": "P36 (the engine's read cycles)",
    "V6 rule 1: a change in a late cycle does not age": "P18 (a reset by the winning edge gives its tick age)",
    "V6 rule 2: AMBIGUOUS is judged in the late cycles": "P3 (first change and its time are kept)",
    "V6 rule 3: a fast edge fires beside a double change": "P7 (ambiguous input never selects an edge)",
    "F1.7: edges 2 and 3 count at the main record": "P25 (coverage accounting: merge, drop, cov_overrun, drop counter)",
    "F1.7: edge 1 counts as edge 0": "P25 (coverage accounting: merge, drop, cov_overrun, drop counter)",
    "two: the turns do not alternate (rule 1)": "P43 (two contexts: a pin changes only in its owner's turn)",
    "two: A's pin registers take B's turn too (rule 6)": "P43 (two contexts: a pin changes only in its owner's turn)",
    "two: A takes B's role (rule 12)": "P44a (two contexts: A in Check drives no pin)",
    "two: B takes A's role (rule 12)": "P44b (two contexts: B in Check drives no pin)",
    "two: a stop reaches one context (rule 14)": "P45 (two contexts: a stop stops both)",
    "two: Idle looks at one context (rule 11)": "P45 (two contexts: a stop stops both)",
    "two: a waiting update is overwritten (rule 21)": "P46 (the coverage waiting register: every update once, at its own address)",
    "two: a stop drops the waiting update (rule 21)": "P46 (the coverage waiting register: every update once, at its own address)",
    "two: cov_wait does nothing (rule 21)": "P47 (cov_wait: nothing lost)",
    "two: updates wait with cov_wait 0 (rule 21)": "P48 (cov_wait 0: as before)",
    "two: a lost update is not counted (rule 22)": "P49 (a lost update is counted)",
    "two: a lost update does not set cov_overrun (rule 22)": "P49 (a lost update is counted)",
    "table: a store commits the frame's bits as a push (rule 11)": "P16 (flag 6: parity of rx_sr, or of every bit since the last clear)",
    "table: tbl_en ignored (rule 1, 8)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: a store with tbl_en = 0 (rule 1, 8)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: the pointer is not cut to the size (rule 2)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: size codes below 4 act as they are (rule 2)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: size 2,048 acts as 1,024 (rule 2)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: base one bit low (rule 2)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: a store into the spec region is taken (rule 4)": "P38 (the data table: a store is taken, written once, or counted)",
    "table: the first byte above the spec region refused (rule 4)": "P38 (the data table: a store is taken, written once, or counted)",
    "table: a refused store is silent (rule 4)": "P38 (the data table: a store is taken, written once, or counted)",
    "table: tbl_drops wraps past 15 (rule 4)": "P38 (the data table: a store is taken, written once, or counted)",
    "table: a lost store does not set tbl_late (rule 4, 18)": "P38 (the data table: a store is taken, written once, or counted)",
    "table: start keeps the pointer (rule 6)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: start keeps the byte read ahead (rule 6)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: start asks for no byte (rule 6)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: start keeps tbl_late (rule 6)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: a stop does not cancel the read (rule 6)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: a halt does not cancel the read (rule 6)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: a stop drops the waiting store (rule 6)": "P38 (the data table: a store is taken, written once, or counted)",
    "table: a send_bit edge's rx_pin taken for an operation (rule 7)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: home and addr swapped (rule 7)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: code 3 without a TX load moves the pointer (rule 7)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: addr does not shift the old low bits up (rule 7)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: a read-only table takes stores (rule 12)": "P38 (the data table: a store is taken, written once, or counted)",
    "table: a store into a read-only table counts as lost (rule 12)": "P38 (the data table: a store is taken, written once, or counted)",
    "table: a load does not take the table's byte (rule 14)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: an operation does not ask for the next byte (rule 15)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: the byte on its way arrives after an operation (rule 16)": "P39 (the data table: a load gives the byte stored last)",
    "table: an operation keeps the old byte (rule 16)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: an early load gives the old byte, not 0xFF (rule 16)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: an early load is silent (rule 16)": "P37 (the data table: operations, pointer, the byte a load takes)",
    "table: the read goes before the waiting write (rule 17)": "P39 (the data table: a load gives the byte stored last)",
    "table: a store overwrites the waiting one (rule 18)": "P38 (the data table: a store is taken, written once, or counted)",
    "table: a store lost although the waiting one is written in that cycle (rule 18)": "P38 (the data table: a store is taken, written once, or counted)",
    "table: a store at the pointer after it (rule 19)": "P39 (the data table: a load gives the byte stored last)",
    "table: a waiting store is never written (rule 19)": "P38 (the data table: a store is taken, written once, or counted)",
    "table: the host wins over the table's read (rule 20)": "P38 (the data table: a store is taken, written once, or counted)",
    "table: the table wins over lane 1 (rule 20, 21)": "P38 (the data table: a store is taken, written once, or counted)",
    "table: the table rests in the first EVAL cycle (rule 22)": "P40_00_0 (the data table: longest wait of its read)",
    "two: the table rests in the first EVAL cycle, with two contexts only (rule 25)": "P41_00_0 (two contexts: longest wait of the table's read)",
    "the timestamp skips a count when it is odd": "P6 (the timestamp counts every cycle)",
    'V3: A leaves out bit 0': 'P33 (V3: the byte compares and prev_rx)',
    'V3: A compared one bit off, as the old compare': 'P33 (V3: the byte compares and prev_rx)',
    'V3: the old compare looks at bit 0': 'P33 (V3: the byte compares and prev_rx)',
    'V3: the mask inverted': 'P33 (V3: the byte compares and prev_rx)',
    'V3: B ignores the mask': 'P33 (V3: the byte compares and prev_rx)',
    'V3: C compares with the byte, not its inverse': 'P33 (V3: the byte compares and prev_rx)',
    "V3: B replaces lane 1's error with match8 off": 'P33 (V3: the byte compares and prev_rx)',
    "V3: C replaces lane 1's crc_ok with match8 off": 'P33 (V3: the byte compares and prev_rx)',
    'V3: B and C swapped': 'P33 (V3: the byte compares and prev_rx)',
    'V3: a start keeps prev_rx': 'P33 (V3: the byte compares and prev_rx)',
    'V3: a push with no bits sets prev_rx': 'P33 (V3: the byte compares and prev_rx)',
    'V3: prev_rx takes a partial byte unaligned': 'P33 (V3: the byte compares and prev_rx)',
    'V3: a byte lost to a full FIFO does not set prev_rx': 'P33 (V3: the byte compares and prev_rx)',
    "V2: the two clock codes swapped": "L4 (a lane drives only the pins selected for it)",
    "V2: reserved pin sources read as lane 1's clock": "L4 (a lane drives only the pins selected for it)",
    "V2: sample one cycle late": "P32 (V2: a sample pulse comes D cycles after each strobe that was not dropped, and at no other time)",
    "V2: samp_dly 7 reads as 6": "P32 (V2: a sample pulse comes D cycles after each strobe that was not dropped, and at no other time)",
    "V2: only lane 0's strobes used": "P32 (V2: a sample pulse comes D cycles after each strobe that was not dropped, and at no other time)",
    "V2: a stop keeps the strobes": "P32 (V2: a sample pulse comes D cycles after each strobe that was not dropped, and at no other time)",
    "V2: a lane reset keeps the strobes": "P32 (V2: a sample pulse comes D cycles after each strobe that was not dropped, and at no other time)",
    "V2: GO to the receiver keeps old strobes": "P32 (V2: a sample pulse comes D cycles after each strobe that was not dropped, and at no other time)",
    "V2: GO to the sender drops strobes": "P32 (V2: a sample pulse comes D cycles after each strobe that was not dropped, and at no other time)",
    "B4: rx_inv inverts after the group shift (missing pins read 1)": "P26 (an RX shift takes the group of the edge's map entry)",
    "B4: running parity not restarted by crc_init": "P16 (flag 6: rx_sr's parity, or the running parity with par_run)",
    "B4: running parity not restarted by a start": "P16 (flag 6: rx_sr's parity, or the running parity with par_run)",
    "B4: running parity of the shifted-in group's first pin only": "P16 (flag 6: rx_sr's parity, or the running parity with par_run)",
    "B4: pre_entry ignored": "P28 (pre_entry restarts the entry's clocks and tick ages at the new rate)",
    "B4: pre_entry leaves the tick ages": "P28 (pre_entry restarts the entry's clocks and tick ages at the new rate)",
    "B4: engine TX underrun not flagged": "P29 (tx_underrun: set by a load without a byte, cleared by err_clear only)",
    "B4: err_clear does not clear tx_underrun": "P29 (tx_underrun: set by a load without a byte, cleared by err_clear only)",
    "B4: trip 0, the Check role drives": "P27 (no tripwire ever sets)",
    "B4: trip 3, the RX FIFO takes a byte when full": "P27 (no tripwire ever sets)",
    "V3 entry: the entry runs one beat early": "P24 (the evaluated record is the store's)",
    "V3 entry: the last beat's word is not taken": "P24 (the evaluated record is the store's)",
    "V3 entry: beats 2 and 3 are read swapped": "P24 (the evaluated record is the store's)",
    "edge priority: edge 1 beats edge 0": "P1 (lowest true edge wins)",
    "pin changes during entry are lost": "P3 (first change and its time are kept)",
    "Check role drives the pins": "P2 (Check role never drives)",
    "TIMEOUT logged every cycle, not once per visit": "P4 (one TIMEOUT per visit)",
    "AMBIGUOUS: suppression dropped": "P7 (ambiguous input never selects an edge)",
    "store write while running reaches the SRAM": "P8 (no host SRAM write while running)",
    "coverage read while running returns SRAM data": "P8 (no host SRAM write while running)",
    "recover jumps to the live recover_loc": "P9 (recover uses the latched recover_loc)",
    "image_valid set by a crc_expect write": "P11 (image_valid only from a matching sweep)",
    "the image check sweep skips the last word": "P11 (image_valid only from a matching sweep)",
    "start allowed while the image is invalid": "P10 (never leaves IDLE while the image is invalid)",
    "AMBIGUOUS only when no edge fires": "P7 (ambiguous input never selects an edge)",
    "AMBIGUOUS: chg_mask left out of the relevant mask": "P7 (ambiguous input never selects an edge)",
    "pin source select read from the next pin's field": "L4 (a lane drives only the pins selected for it)",
    "pin source 'lane 1 AND engine' reads lane 0": "L4 (a lane drives only the pins selected for it)",
    "rx_to_tx ignored: lane bytes stay in the RX FIFO": "P12 (with rx_to_tx, lane bytes never reach the RX FIFO)",
    "FIFO empty from used's low bits (full reads as empty)": "P5 (TX FIFO never full and empty at once)",
    "lane write lets bytes into the spec region": "P14 (a lane write lands at its accepted, in-region address)",
    "RX region check ignores pkt_len": "P14 (a lane write lands at its accepted, in-region address)",
    "lane byte written one address on": "P14 (a lane write lands at its accepted, in-region address)",
    "lane 0 has the store port during FETCH": "P35 (the store port: never a read and a write, one mask bit)",
    "the engine also reads in the last FETCH cycle": "P36 (the engine's read cycles)",
    "byte write: read enable high in the write cycle": "P35 (the store port: never a read and a write, one mask bit)",
    "byte write: the whole word is written": "P35 (the store port: never a read and a write, one mask bit)",
    "byte write: the mask bit of the next byte": "P14 (a lane write lands at its accepted, in-region address)",
    "byte write: lane 1's byte from lane 0's register": "P14 (a lane write lands at its accepted, in-region address)",
    "byte write: the port rests a cycle after a grant": "P34b0 (longest wait at the store port, one context)",
    "byte write: lane 1 wins over lane 0": "P34b0 (longest wait at the store port, one context)",
    "byte write: the host wins over lane 1": "P34b1 (longest wait at the store port, one context)",
    "lane byte dropped although its register is written in that cycle": "P15 (each accepted lane byte is written once)",
    "dropped lane byte not counted": "P15 (each accepted lane byte is written once)",
    "spec_locs write keeps a waiting lane byte": "P8 (nothing written inside the spec region while running)",
    "lane write register overwritten while full": "P15 (each accepted lane byte is written once)",
    "flag 6: parity of rx_sr[6:0] only": "P16 (flag 6 is the parity of rx_sr)",
    "R1: tick ages count every cycle (the old cycle age)": "P17_3 (clock 0 minus a tick age is clock 0 when the change was seen)",
    "R1: a new change's tick age starts at 1 whatever the tick": "P17_3 (clock 0 minus a tick age is clock 0 when the change was seen)",
    "R1b: a reset by a change-waiting edge gives 0": "P18 (a reset by the winning edge gives its tick age)",
    "R8: TX width ignored (one pin)": "P22 (an action changes only drive_mask and send-group pins, group pins take tx_sr)",
    "R8: TX width read with an RX op too": "P22 (an action changes only drive_mask and send-group pins, group pins take tx_sr)",
    "R8: RX group base ignored (every pin grouped)": "P19 (rx_n counts the bits shifted in since the last push, by RX group width)",
    "R8: rx_n counts one per group shift": "P19 (rx_n counts the bits shifted in since the last push, by RX group width)",
    "G2: the map's base ignored": "P26 (an RX shift takes the group of the edge's map entry)",
    "G2: the map's width ignored": "P26 (an RX shift takes the group of the edge's map entry)",
    "G2: the R8 group no longer applies": "P26 (an RX shift takes the group of the edge's map entry)",
    "M1: kept never cleared by a use": "P23 (kept changes: empty unless EVAL with keep_chg, no watched pins, never silently dropped)",
    "M1: kept one cycle only (not until used)": "P23 (kept changes: empty unless EVAL with keep_chg, no watched pins, never dropped)",
    "M1: watched changes kept": "P23 (kept changes: empty unless EVAL with keep_chg, no watched pins, never silently dropped)",
    "M1: keep_chg ignored (always on)": "P23 (kept changes: empty unless EVAL with keep_chg, no watched pins, never silently dropped)",
    "R5: violation rewind ignored": "P21 (RX commit: rc <= used, host empty, rc follows used when off or after a rewind)",
    "R5: host empty from the fill level": "P21 (RX commit: rc <= used, host empty, rc follows used when off or after a rewind)",
    "R5: rewind keeps the engine's waiting byte": "P21 (RX commit: rc <= used, host empty, rc follows used when off or after a rewind)",
    "R5: rewind also with rx_commit off": "P21 (RX commit: rc <= used, host empty, rc follows used when off or after a rewind)",
    "R3: an empty-FIFO load keeps the old mark": "P20 (tx_last: the mark of the last engine load)",
    "R3: a bit-reversed load does not take the mark": "P20 (tx_last: the mark of the last engine load)",
    "R2: a partial push with nothing shifted pushes rx_sr": "P19 (partial push: rx_n, alignment, nothing when empty)",
    "R2: alignment ignores the direction (always left)": "P19 (partial push: rx_n, alignment, nothing when empty)",
    "R2: a push does not clear rx_n": "P19 (partial push: rx_n, alignment, nothing when empty)",
    "R2: rx_n does not saturate at 8 (LSB-first shifts)": "P19 (partial push: rx_n, alignment, nothing when empty)",
    "R2: the partial push stages rx_sr, not the aligned byte": "P19 (partial push: rx_n, alignment, nothing when empty)",
    "R1b: the reset takes edge 0's age, not the winner's": "P18 (a reset by the winning edge gives its tick age)",
    "V1: gap restarts at 0 (adjacent changes give delta 0)": "P30 (trace entries: delta, levels, address, count, elapsed time)",
    "V1: no baseline entry": "P30 (trace entries: delta, levels, address, count, elapsed time)",
    "V1: baseline entry with the old gap": "P30 (trace entries: delta, levels, address, count, elapsed time)",
    "V1: marker one cycle early": "P30 (trace entries: delta, levels, address, count, elapsed time)",
    "V1: no marker": "P30 (trace entries: delta, levels, address, count, elapsed time)",
    "V1: mask ignored": "P30 (trace entries: delta, levels, address, count, elapsed time)",
    "V1: entry holds the levels one cycle late": "P30 (trace entries: delta, levels, address, count, elapsed time)",
    "V1: writes on after full without wrap": "P30 (trace entries: delta, levels, address, count, elapsed time)",
    "V1: wrap ignored": "P30 (trace entries: delta, levels, address, count, elapsed time)",
    "V1: a start keeps the entry count": "P30 (trace entries: delta, levels, address, count, elapsed time)",
    "V1: wrapped set by entry 256": "P30 (trace entries: delta, levels, address, count, elapsed time)",
    "V1: lost changes not counted": "P30 (trace entries: delta, levels, address, count, elapsed time)",
    "V1: a marker after full counts as lost": "P30 (trace entries: delta, levels, address, count, elapsed time)",
    "V1: lost changes do not set cov_overrun": "P30 (trace entries: delta, levels, address, count, elapsed time)",
    "V1: coverage updates during a traced run": "P25 (coverage accounting: merge, drop, cov_overrun, drop counter)",
    "V1: the engine sees no pin change while trace is on": "P31 (trace mode reaches no output but its own)",
    "coverage: a collision never drops": "P25 (coverage accounting: merge, drop, cov_overrun, drop counter)",
    "coverage: a drop is not counted": "P25 (coverage accounting: merge, drop, cov_overrun, drop counter)",
    "coverage: a drop does not set cov_overrun": "P25 (coverage accounting: merge, drop, cov_overrun, drop counter)",
    "coverage: the same edge again is not merged": "P25 (coverage accounting: merge, drop, cov_overrun, drop counter)",
    "coverage: a start does not clear cov_overrun": "P25 (coverage accounting: merge, drop, cov_overrun, drop counter)",
    "coverage count wraps instead of saturating": "P25 (coverage accounting: merge, drop, cov_overrun, drop counter)",
}
# host SPI mutants (src/host_spi.ml) -> property group of formal/spi_props.sv (prove_spi.sh, F-06).
# Not listed (read data, which spi_props.sv does not cover): "M1: CONFIG2 reads 0", "drop counter
# bank aliases the CSRs at 0x00". "TX FIFO byte pushed without its data" leaves tx_data with no
# driver, which bin/gen.exe refuses (the mutation run's tests catch it).
SPI_TARGETS = {
    "two: dual changes while running (rule 19)": "S8 (the registers of two contexts)",
    "two: own changes while running (rule 19)": "S8 (the registers of two contexts)",
    "table CSR: writes decode address bits 5:0 only (rule 5)": "S7 (the table registers; no other address reaches a register)",
    "table CSR: the base changes while running (rule 5)": "S7 (the table registers; no other address reaches a register)",
    "table CSR: tbl_ctl changes while running (rule 5)": "S7 (the table registers; no other address reaches a register)",
    "table CSR: a write to the base is not reported (rule 5)": "S7 (the table registers; no other address reaches a register)",
    "table CSR: tbl_en and tbl_ro swapped": "S7 (the table registers; no other address reaches a register)",
    "V4: align read from the sample delay": "S3 (lane configuration bytes land in their register unless the lane is active)",
    'V3: match8 reads trace_wrap': 'S1 (CTRL pulses, TX pushes and CSR registers follow the decoded writes)',
    'V3: match_b written at 0x3F': 'S1 (CTRL pulses, TX pushes and CSR registers follow the decoded writes)',
    'V3: match_mask resets to 0': 'S1 (CTRL pulses, TX pushes and CSR registers follow the decoded writes)',
    'V3: match_addr bit 7 lost': 'S1 (CTRL pulses, TX pushes and CSR registers follow the decoded writes)',
    "V2: cpol and cpha swapped in byte 28": "S3 (lane configuration bytes land in their register unless the lane is active)",
    "V2: samp_dly one bit low": "S3 (lane configuration bytes land in their register unless the lane is active)",
    "V2: pin_src_hi written at 0x3F": "S1 (CTRL pulses, TX pushes and CSR registers follow the decoded writes)",
    "V1: trace_en and trace_wrap swapped": "S1 (CTRL pulses, TX pushes and CSR registers follow the decoded writes)",
    "V1: trace mask resets to 0": "S1 (CTRL pulses, TX pushes and CSR registers follow the decoded writes)",
    "G2: RX map resets to 0": "S1 (CTRL pulses, TX pushes and CSR registers follow the decoded writes)",
    "G2: RX map write to the wrong entry": "S1 (CTRL pulses, TX pushes and CSR registers follow the decoded writes)",
    "B4: par_run and pre_entry bits swapped": "S1 (CTRL pulses, TX pushes and CSR registers follow the decoded writes)",
    "M1: CONFIG2 write ignored": "S1 (CTRL pulses, TX pushes and CSR registers follow the decoded writes)",
    "counter load8 loads 7": "S1 (CTRL pulses, TX pushes and CSR registers follow the decoded writes)",
    "R3: the TX mark from address bit 0 (odd addresses)": "S1 (CTRL pulses, TX pushes and CSR registers follow the decoded writes)",
    "SPI samples MOSI on the falling edge": "S1 (CTRL pulses, TX pushes and CSR registers follow the decoded writes)",
    "CS_n high does not reset the bit counter": "S1 (CTRL pulses, TX pushes and CSR registers follow the decoded writes)",
    "CTRL written from the packet space too": "S6 (a start is at least 63 cycles after a packet request)",
    "CTRL start and stop bits swapped": "S1 (CTRL pulses, TX pushes and CSR registers follow the decoded writes)",
    "drop counters cleared by CTRL bit 4": "S1 (CTRL pulses, TX pushes and CSR registers follow the decoded writes)",
    "SPI address does not auto-increment": "S2 (store beats and coverage words)",
    "record byte written at the next address": "S2 (store beats and coverage words)",
    "record write pulse on byte 15 only": "S2 (store beats and coverage words)",
    "coverage write goes to the incremented address": "S2 (store beats and coverage words)",
    "lane CSR write lands while the lane is active": "S3 (lane writes reported, refused while the lane is active)",
    "RX FIFO popped when its byte is loaded, not when sent": "S4 (FIFO pops)",
    "violation log popped after byte 4": "S4 (FIFO pops)",
    "vlog byte 5 does not wrap the address": "S4 (FIFO pops)",
    "F3.1: alt_a can be written while running": "S9 (F3: the pins' and wires' registers change only by their own writes while Idle)",
    "F3.1: wire_own can be written while running": "S9 (F3: the pins' and wires' registers change only by their own writes while Idle)",
    "STATUS not sent during the command byte": "S5 (MISO during the header)",
}
# bit-lane mutants (src/lane.ml) -> property
LANE_TARGETS = {
    "two: crc_ok lasts one clock (rule 19a)": "L10 (a flag stays for 2 clocks)",
    "two: done lasts one clock (rule 19a)": "L10 (a flag stays for 2 clocks)",
    "V4: a hunting lane stores bytes": "L9 (V4: align mode: hunting, the half-bit correction, END and GO)",
    "V4: a hunting lane goes Done": "L9 (V4: align mode: hunting, the half-bit correction, END and GO)",
    "V4: the pattern compared a bit late": "L5 (RX skip and length field match the reference)",
    "V4: the pattern's mask ignored": "L5 (RX skip and length field match the reference)",
    "V4: hunting never ends": "L9 (V4: align mode: hunting, the half-bit correction, END and GO)",
    "V4: hunting never ends in residual mode": "L6 (CRC residual: crc_ok after each byte)",
    "V4: GO does not start hunting": "L9 (V4: align mode: hunting, the half-bit correction, END and GO)",
    "V4: the half-bit correction also inside a frame": "L9 (V4: align mode: hunting, the half-bit correction, END and GO)",
    "V4: the matching bit can arm the correction": "L9 (V4: align mode: hunting, the half-bit correction, END and GO)",
    "V4: only half of the CRC-32 residual compared": "L6 (CRC residual: crc_ok after each byte)",
    "V4: the residual still compared with the pattern": "L6 (CRC residual: crc_ok after each byte)",
    "V4: END pushes the idle bits": "L9 (V4: align mode: hunting, the half-bit correction, END and GO)",
    "V4: GO lets the old frame's byte into the next": "L9 (V4: align mode: hunting, the half-bit correction, END and GO)",
    "V2: the clock stays active after the last bit (cpha 0)": "L8 (V2: a lane's clock output: halves, pulses, idle level, MOSI)",
    "V2: a clock pulse without a bit": "L8 (V2: a lane's clock output: halves, pulses, idle level, MOSI)",
    "V2: cpha ignored at the sampling edge": "L8 (V2: a lane's clock output: halves, pulses, idle level, MOSI)",
    "V2: cpol ignored": "L8 (V2: a lane's clock output: halves, pulses, idle level, MOSI)",
    "V2: END leaves the clock active": "L8 (V2: a lane's clock output: halves, pulses, idle level, MOSI)",
    "V2: GO leaves the clock active": "L8 (V2: a lane's clock output: halves, pulses, idle level, MOSI)",
    "V2: a lane reset leaves the clock active": "L8 (V2: a lane's clock output: halves, pulses, idle level, MOSI)",
    "V2: a readback error leaves the clock active": "L8 (V2: a lane's clock output: halves, pulses, idle level, MOSI)",
    "V2: a pin edge wins over the strobe": "L5 (RX skip and length field match the reference)",
    "stuff bit not complemented": "L1 (no stuff_len + 1 equal bits on the line)",
    "lane: RX MSB-first shift takes the wrong end": "L2 (TX -> RX loopback returns the bytes)",
    "NRZI decode inverted": "L2 (TX -> RX loopback returns the bytes)",
    "CRC inversion ignored": "L3 (the CRC field is the CRC of the data sent)",
    "CRC feedback ignores the bit": "L3 (the CRC field is the CRC of the data sent)",
    "skip one bit short (18 for CAN)": "L5 (RX skip and length field match the reference)",
    "skip one bit long (20 for CAN)": "L5 (RX skip and length field match the reference)",
    "length field read one bit late": "L5 (RX skip and length field match the reference)",
    "len_max ignored": "L5 (RX skip and length field match the reference)",
    "data pin register one cycle late (fed from pins_s)": "L5 (RX skip and length field match the reference)",
    "cq fed from cs's input (no clock edge ever seen)": "L5 (RX skip and length field match the reference)",
    "residual mode: CRC start (len_pos) ignored": "L6 (CRC residual: crc_ok after each byte)",
    "residual compared in the push cycle (byte's last bit not in)": "L6 (CRC residual: crc_ok after each byte)",
    "residual crc_ok sticky (only ever set)": "L6 (CRC residual: crc_ok after each byte)",
    "residual compares the CRC's low half": "L6 (CRC residual: crc_ok after each byte)",
    "sync_hit not suppressed in residual mode": "L6 (CRC residual: crc_ok after each byte)",
    "residual mode: len_en not ignored": "L5 (RX skip and length field match the reference)",
    "RX stuff bit taken as a data bit": "L5 (RX skip and length field match the reference)",
    "tracker: advance without its threshold (phase runs away)": "L7 (Manchester RX phase stays inside the bit)",
    "byte push dropped by GO in its own cycle": "L5 (RX skip and length field match the reference)",
    "staged byte push dropped by a lane reset (stop) in the next cycle": "L5 (RX skip and length field match the reference)",
    "byte pushed in its own cycle (stage bypassed)": "L5 (RX skip and length field match the reference)",
}

# lane mutants searched for in one simple configuration (prove_lanes.sh, NARROW)
NARROW2 = ("V4: only half of the CRC-32 residual compared", "V4: the residual still compared with the pattern")  # in align mode
NARROW = ("lane: RX MSB-first shift takes the wrong end", "residual crc_ok sticky (only ever set)")


def in_shard(k):
    """SHARD=i/n (GitHub Actions matrix): run only the selected mutants whose running
    index k is i mod n; unset runs all."""
    s = os.environ.get("SHARD")
    if not s:
        return True
    i, n = map(int, s.split("/"))
    return k % n == i


def main():
    # out/spex_core.v is read below (the Verilog-level mutant): it must be current
    if subprocess.run([sys.executable, "scripts/fresh.py", "out/spex_core.v"]).returncode != 0:
        return 2
    mtimes = {f: f.stat().st_mtime_ns for f in (SRC, LANE, SPI)}
    original = SRC.read_text()
    lane_original = LANE.read_text()
    spi_original = SPI.read_text()
    out = pathlib.Path("formal/mut"); out.mkdir(exist_ok=True)
    rows = []
    try:
        only = os.environ.get("ONLY")
        k = 0
        for name, old, new in MUTANTS:
            if name not in TARGETS or (only and only not in name): continue
            k += 1
            if not in_shard(k - 1): continue
            if original.count(old) != 1:
                rows.append((name, TARGETS[name], "PATTERN NOT FOUND ONCE")); continue
            SRC.write_text(original.replace(old, new))
            g = subprocess.run(f"dune exec bin/gen.exe -- {out}", shell=True, capture_output=True, text=True)
            if g.returncode != 0:
                rows.append((name, TARGETS[name], "BUILD FAILED")); continue
            group = re.match(r"(P4[01]_\d\d_\d|P17_\d|P34[a-j]\d?|[PL]\d+[a-j]?)", TARGETS[name]).group(1)
            group = "CHECK_ROLE" if group == "P2" else group
            # P5's counterexample needs 32 pushes to fill the TX FIFO: frame 176, about 1400 s
            # since the packet RTL (2026-12-02), past the default 900 s PDR limit
            # since X1 (2026-12-12) PDR no longer finds it in 2400 s (10800 s locally); a BMC search does, frame 33 in 2 s
            # P27's FIFO-range mutant needs 33 pushes too: frame 43 (2026-12-18)
            # and the V3 mutant that needs a full RX FIFO (2026-12-22)
            lim = "BMC=100 " if group in ("P5", "P27") or "full FIFO" in name else ""
            p = subprocess.run(f"{lim}PROPS={group} formal/prove.sh {out.resolve()}/spex_core.v", shell=True, capture_output=True, text=True)
            res = p.stdout.strip().replace("\n", "; ")
            rows.append((name, TARGETS[name], res))
        SRC.write_text(original)
        lane_original = LANE.read_text()
        for name, old, new in LANE_MUTANTS:
            if name not in LANE_TARGETS or (only and only not in name): continue
            k += 1
            if not in_shard(k - 1): continue
            if lane_original.count(old) != 1:
                rows.append((name, LANE_TARGETS[name], "PATTERN NOT FOUND ONCE")); continue
            LANE.write_text(lane_original.replace(old, new))
            g = subprocess.run(f"dune exec bin/gen.exe -- {out}", shell=True, capture_output=True, text=True)
            LANE.write_text(lane_original)
            if g.returncode != 0:
                rows.append((name, LANE_TARGETS[name], "BUILD FAILED")); continue
            group = re.match(r"(L\d+)", LANE_TARGETS[name]).group(1)
            # L2, L3: a BMC counterexample to the property itself (lemmas left out)
            bmc = "" if group in ("L1", "L10") else "BMC=40 "
            # these two need a whole byte or two to pass: no answer in 900 s with every configuration free (2026-12-20)
            if name in NARROW: bmc = "NARROW=1 BMC=50 "
            if name in NARROW2: bmc = "NARROW=2 BMC=50 "
            p = subprocess.run(f"PROPS={group} {bmc}formal/prove_lanes.sh {out.resolve()}/spex_lane.v", shell=True, capture_output=True, text=True)
            rows.append((name, LANE_TARGETS[name], p.stdout.strip().replace("\n", "; ")))
        for name, old, new in SPI_MUTANTS:
            if name not in SPI_TARGETS or (only and only not in name): continue
            k += 1
            if not in_shard(k - 1): continue
            if spi_original.count(old) != 1:
                rows.append((name, SPI_TARGETS[name], "PATTERN NOT FOUND ONCE")); continue
            SPI.write_text(spi_original.replace(old, new))
            g = subprocess.run(f"dune exec bin/gen.exe -- {out}", shell=True, capture_output=True, text=True)
            SPI.write_text(spi_original)
            if g.returncode != 0:
                rows.append((name, SPI_TARGETS[name], "BUILD FAILED")); continue
            group = re.match(r"(S\d+)", SPI_TARGETS[name]).group(1)
            p = subprocess.run(f"PROPS={group} formal/prove_spi.sh {out.resolve()}/spex_host_spi.v", shell=True, capture_output=True, text=True)
            rows.append((name, SPI_TARGETS[name], p.stdout.strip().replace("\n", "; ")))
    finally:
        SRC.write_text(original)
        LANE.write_text(lane_original)
        SPI.write_text(spi_original)
        for f, t in mtimes.items():
            os.utime(f, ns=(t, t))
    # Verilog-level mutant for P6: the timestamp skips a count when it is odd
    # (the net name of the increment changes with the RTL, so find it: the non-clear
    # branch of ts_reg's always block)
    v = pathlib.Path("out/spex_core.v").read_text()
    m = None if (only or not in_shard(k)) else re.search(r"else\n\s+ts_reg <= (_\d+);", v)
    if m:
        n = m.group(1)
        (out / "ts_skip.v").write_text(v[:m.start()] + f"else\n            ts_reg <= {n} + {{31'b0, {n}[0]}};" + v[m.end():])
        p = subprocess.run(f"PROPS=P6 formal/prove.sh {out.resolve()}/ts_skip.v", shell=True, capture_output=True, text=True)
        rows.append(("Verilog: timestamp skips odd values", "P6 (timestamp counts)", p.stdout.strip().replace("\n", "; ")))
    print("| Mutant | Expected to break | prove.sh result |\n|---|---|---|")
    for r in rows: print("| %s | %s | %s |" % r)
    # 2026-12-09: exit 1 if a mutant did not break its property, unless
    # formal/vacuity_allow.txt names it (one name per line, # reason)
    # UNDRIVEN: the bug removed a net that the property reads, so it fails on a free input and shows nothing (BUGS 63, 75)
    caught = lambda r: "UNDRIVEN" not in r and any(k in r for k in ("asserted", "counterexample", "Assert failed"))
    allow_f = pathlib.Path("formal/vacuity_allow.txt")
    allow = set()
    if allow_f.exists():
        allow = {l.split("#")[0].strip() for l in allow_f.read_text().splitlines()} - {""}
    missed = [r[0] for r in rows if not caught(r[2])]
    print(f"\n{len(rows) - len(missed)}/{len(rows)} mutants break their property")
    bad = [n for n in missed if n not in allow]
    for n in bad:
        print(f"ERROR: not broken and not in formal/vacuity_allow.txt: {n}")
    return 1 if bad else 0

if __name__ == "__main__":
    sys.exit(main())
