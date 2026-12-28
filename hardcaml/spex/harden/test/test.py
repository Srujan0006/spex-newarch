# SPDX-License-Identifier: Apache-2.0
"""SPEX chip test: replays vectors_chip.txt through the chip's pins and compares every output on every cycle.

The vectors were recorded from the Hardcaml simulation of the chip (hardcaml/spex/test/vectors/vectors.ml: SPI
loads of real specs, protocol runs against software devices, host traffic). The same replay runs on the RTL
(`make`) and on the gate-level netlist (`make GATES=yes`, the Tiny Tapeout gl_test). It is the cocotb form of
hardcaml/spex/out/tb_chip.v, cycle for cycle.

Line format (hex): flag cs_n sck mosi uio_in ui_in[7:3] | miso irq viol entry dbg uio_out uio_oe. flag = 1 starts a new run:
zeroed SRAMs, one reset cycle with the host idle, then the line's cycle. Inputs change with the falling clock edge;
the outputs are compared at the next falling edge.

MAX_CYCLES (environment) stops early, for a quick run.
"""
import os

import cocotb
from cocotb.triggers import Timer

HERE = os.path.dirname(os.path.abspath(__file__))
VECTORS = os.path.join(HERE, "vectors_chip.txt")
HALF_NS = 5


async def tick(dut):
    """Low half (inputs stable), rising edge, high half, then clk falls; returns 1 ns after the falling edge.
    Outputs read now are the ones the rising edge produced, and inputs written now change 1 ns after the falling
    edge, so the wrapper's falling-edge flop (pins_hn) has taken the previous cycle's pins, as the Hardcaml harness
    gives it (as tb_chip.v)."""
    await Timer(HALF_NS - 1, unit="ns")
    dut.clk.value = 1
    await Timer(HALF_NS, unit="ns")
    dut.clk.value = 0
    await Timer(1, unit="ns")


def drive(dut, cs_n, sck, mosi, uio, ui):
    dut.ui_in.value = (ui << 3) | (mosi << 2) | (sck << 1) | cs_n
    dut.uio_in.value = uio


@cocotb.test()
async def test_chip_vectors(dut):
    limit = int(os.environ.get("MAX_CYCLES", "0"))
    dut.ena.value = 1
    dut.rst_n.value = 1
    dut.clk.value = 0
    drive(dut, 1, 0, 0, 0, 0)
    await Timer(1, unit="ns")

    cycles = errors = runs = 0
    with open(VECTORS) as f:
        for line in f:
            if line.startswith("#") or not line.strip():
                continue
            v = [int(x, 16) for x in line.split()]
            assert len(v) == 13, f"bad vector line: {line!r}"
            flag, cs_n, sck, mosi, uio, ui, e_miso, e_irq, e_viol, e_entry, e_dbg, e_out, e_oe = v
            if flag:
                runs += 1
                dut.clear_mem.value = 1
                await Timer(1, unit="ps")
                dut.clear_mem.value = 0
                drive(dut, 1, 0, 0, 0, 0)
                dut.rst_n.value = 0
                await tick(dut)
                dut.rst_n.value = 1
                # M2: the reset synchronizer releases the chip two cycles after rst_n rises
                await tick(dut)
                await tick(dut)
            drive(dut, cs_n, sck, mosi, uio, ui)
            await tick(dut)
            cycles += 1
            exp_uo = (e_dbg << 4) | (e_entry << 3) | (e_viol << 2) | (e_irq << 1) | e_miso
            got = (dut.uo_out.value, dut.uio_out.value, dut.uio_oe.value)
            ok = all(g.is_resolvable for g in got) and (int(got[0]), int(got[1]), int(got[2])) == (exp_uo, e_out, e_oe)
            if not ok:
                errors += 1
                if errors <= 10:
                    dut._log.error(f"cycle {cycles}: uo_out {got[0]} uio_out {got[1]} uio_oe {got[2]}, "
                                   f"expected {exp_uo:02x} {e_out:02x} {e_oe:02x}")
            if limit and cycles >= limit:
                break

    dut._log.info(f"{runs} runs, {cycles} cycles, {errors} mismatches")
    assert cycles > 0, "no vectors read"
    assert errors == 0, f"FAIL: {errors} mismatches in {cycles} cycles"
