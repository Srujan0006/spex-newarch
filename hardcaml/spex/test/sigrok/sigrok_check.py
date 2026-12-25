# SPDX-License-Identifier: Apache-2.0
"""Decode the protocol tests' pin waveforms with sigrok and compare (path-to-10 C1/C2, 2026-12-14).

usage (from hardcaml/spex): python3 test/sigrok/sigrok_check.py [DIR]

Builds and runs test/sigrok/sigrok_dump.exe (one VCD per scenario, from the protocol tests' own
run functions), decodes each VCD with sigrok-cli's protocol decoder for that protocol (an
implementation independent of SPEX, its specs and its test oracles), and compares the decoded
fields with the values the test sends. The expected values are written here from the scenarios'
inputs, not from SPEX output. A control run (one UART bit inverted) must FAIL. Prints a
markdown table and exits 1 if any scenario disagrees or the control passes.
"""
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
SPEX = os.path.dirname(os.path.dirname(HERE))


def h10301(facility, card):
    """HID H10301 26-bit: even parity over the first 12 data bits, 8-bit facility, 16-bit card,
    odd parity over the last 12 (the published format)."""
    data = [(facility >> (7 - k)) & 1 for k in range(8)] + [(card >> (15 - k)) & 1 for k in range(16)]
    return [sum(data[:12]) % 2] + data + [1 - sum(data[12:]) % 2]


def hexes(xs):
    return ["%02X" % x for x in xs]


def _ee(a, n):
    return " ".join("%02X" % ((7 * k + 3) & 0xFF) for k in range(a, a + n))


def _flash(a, n):
    """The flash test's content: from 0x100 on byte a = 29 a xor (a >> 8); below, FF (the ID and status bytes are not read here)."""
    return " ".join("%02x" % ((29 * k ^ k >> 8) & 0xFF if k >= 0x100 else 0xFF) for k in (x % 2048 for x in range(a, a + n)))


# BEh, then the scratchpad: 85 degrees, alarm bytes, configuration, reserved; 1C is its CRC-8 (Maxim's polynomial)
_PAD = [0xBE, 0x50, 0x05, 0x4B, 0x46, 0x7F, 0xFF, 0x0C, 0x10, 0x1C]

# name: (downsample = ns per sample, decoder spec, annotation filter, parse, expected, note)
SCENARIOS = {
    "uart": (25, "uart:rx=p0:baudrate=2500000", "uart=rx-data", None,
             hexes([0x48, 0x69, 0x00, 0xFF, 0x55]), "8N1, 16 cycles per bit"),
    "uart_115200": (25, "uart:rx=p0:baudrate=115273", "uart=rx-data", None,
                    hexes(b"SPEX"), "8N1, 347 cycles per bit (115.27 kbaud)"),
    "i2c": (25, "i2c:scl=p0:sda=p1", "i2c=address-write:data-write", None,
            ["Address write: 50", "Data write: 00", "Data write: 12", "Data write: 34"], "400 kHz write"),
    "i2c_stretch": (25, "i2c:scl=p0:sda=p1", "i2c=address-write:data-write", None,
                    ["Address write: 50", "Data write: BE", "Data write: EF"], "target stretches SCL 300 cycles"),
    "can": (25, "can:can_rx=p0:nominal_bitrate=2000000", "can=id:dlc:data:warnings", None,
            ["Identifier: 291 (0x123)", "Data length code: 3", "Data byte 0: 0xde", "Data byte 1: 0xad",
             "Data byte 2: 0xbe"], "2 Mbit/s, stuffing and CRC-15 by the lane (any CRC error is a warning)"),
    "midi": (25, "uart:rx=p0:baudrate=156250", "uart=rx-data", None,
             hexes([0x90, 0x3C, 0x64, 0x40, 0x64, 0x43, 0xF8, 0x64, 0xC0, 0x05, 0x06, 0xB0, 0x07, 0x7F, 0xF0,
                    0x7E, 0x01, 0xF7]), "MIDI byte stream (UART decoder; 256 cycles per bit)"),
    "nec": (8789, "ir_nec:ir=p0", "ir_nec=addr:addr-inv:cmd:cmd-inv:warnings", None,
            ["Address: 0x04", "Address#: 0xFB", "Command: 0x08", "Command#: 0xF7"],
            "test time scale: T = 64 cycles shown as 562.5 us"),
    "rc5": (11112, "ir_rc5:ir=p0", "ir_rc5=address:command", "rc5",
            ["0/12", "0/12", "31/63"], "test time scale: half bit = 80 cycles shown as 889 us"),
    "dmx": (250, "dmx512:dmx=p0", "dmx512=break:mab", None, ["Break", "MAB"],
            "break 92 us and MAB 12 us only: sigrok 0.7's dmx512 decoder (libsigrokdecode 0.5.3) "
            "mis-samples slot bits on any input; slots are checked by test_dmx.ml's oracle"),
    "i2s": (25, "i2s:sck=p0:ws=p1:sd=p2", None, "i2s",
            ["L 1234", "R ABCD", "L 8000", "R 7FFF", "L 0001", "R FFFE"], "16-bit stereo frames"),
    "wiegand": (1000, "wiegand:d0=p0:d1=p1:bitwidth_ms=1", "wiegand=bits", "bits",
                ["".join(map(str, h10301(18, 13398)))], "26-bit H10301, facility 18, card 13398; test time scale: 1 cycle shown as 1 us"),
    "ws2812": (25, "rgb_led_ws281x:din=p0", "rgb_led_ws281x=rgb", None, ["#00ff80", "#5a01c3"],
               "wire bytes FF 00 80 / 01 5A C3 (G, R, B), shown as #RRGGBB"),
    "onewire": (100, "onewire_link:owr=p0", "onewire_link=reset:presence:bit", "onewire",
                ["Reset", "Presence: true", "byte 33"], "test time scale: 10 cycles per us"),
    # version 3: devices that answer from the data table with the host port idle. Expected: what test_table_devices.ml asks for,
    # from the bytes it put into the table (EEPROM byte k = 7k + 3; flash: see _flash)
    "table_eeprom": (25, "i2c:scl=p0:sda=p1,eeprom24xx:chip=st_m24c02", "eeprom24xx=ops:warnings", None,
                     ["Warning: No reply from slave!"] * 2
                     + ["Random access read (addr=23, 1 byte): " + _ee(0x23, 1), "Page write (addr=10, 8 bytes): DE AD BE EF 00 FF 5A A5",
                        "Sequential random read (addr=10, 9 bytes): DE AD BE EF 00 FF 5A A5 " + _ee(0x18, 1),
                        "Sequential random read (addr=FE, 4 bytes): " + _ee(0xFE, 2) + " " + _ee(0, 2)],
                     "24C02 class, 400 kHz; the two warnings are the wrong address. The decoder prints no line for the read without an address"),
    "table_sensor": (25, "i2c:scl=p0:sda=p1", "i2c=data-read:data-write:nack", None,
                     ["NACK", "Data write: 00", "NACK", "Data write: 00", "Data read: 19", "Data read: 80", "NACK",
                      "Data write: 03", "Data read: 50", "Data read: 00", "NACK", "Data write: 02", "Data read: 4B", "Data read: 00", "NACK",
                      "Data write: 03", "Data write: 55", "Data write: 00", "Data write: 03", "Data read: 55", "Data read: 00", "NACK"],
                     "register sensor, 400 kHz, repeated START"),
    "table_flash": (25, "spi:cs=p0:clk=p1:mosi=p2:miso=p3,spiflash", "spiflash=read:fast/read:warnings", None,
                    ["Read data (addr 0x000123, 6 bytes): " + _flash(0x123, 6), "Read data (addr 0x0057fe, 4 bytes): " + _flash(0x57FE, 4),
                     "Fast read data (addr 0x000345, 5 bytes): " + _flash(0x345, 5)],
                    "SPI flash at 2 MHz, fast read at 2.86 MHz; ID and status in the next row"),
    "table_flash_bytes": (25, "spi:cs=p0:clk=p1:mosi=p2:miso=p3", "spi=miso-transfer", "ends",
                          ["FF EF 40 15", "FF 02 02", "FF EF 40 15"], "the ID (9Fh) and status (05h) frames"),
    "table_onewire": (100, "onewire_link:owr=p0,onewire_network", "onewire_network", None,
                      ["Reset/presence: true", "ROM command: 0xcc 'Skip ROM'"] + ["Data: 0x%02x" % b for b in _PAD]
                      + ["Reset/presence: true", "ROM command: 0xcc 'Skip ROM'", "Data: 0x44",
                         "Reset/presence: true", "ROM command: 0x55 'Match ROM'",
                         "Reset/presence: true", "ROM command: 0xcc 'Skip ROM'"] + ["Data: 0x%02x" % b for b in _PAD[:3]]
                      + ["Reset/presence: true", "ROM command: 0xcc 'Skip ROM'"] + ["Data: 0x%02x" % b for b in _PAD],
                      "DS18B20 class, test time scale: 10 cycles per us"),
}


def decode(vcd, ds, pd, ann):
    cmd = ["sigrok-cli", "-i", vcd, "-I", "vcd:downsample=%d" % ds, "-P", pd]
    if ann:
        cmd += ["-A", ann]
    r = subprocess.run(cmd, capture_output=True, text=True, timeout=1800)
    return [re.sub(r"^[a-z0-9_]+-\d+: ", "", l) for l in r.stdout.splitlines() if l.strip()]


def parse(kind, lines):
    if kind == "rc5":  # pairs of address / command numbers
        a = [re.match(r"(Address|Command): (\d+)", l) for l in lines]
        nums = [m.group(2) for m in a if m]
        return ["%s/%s" % (nums[i], nums[i + 1]) for i in range(0, len(nums) - 1, 2)]
    if kind == "i2s":
        out = []
        for l in lines:
            m = re.match(r"(Left|Right) channel: ([0-9a-f]+)", l)
            if m:
                out.append("%s %04X" % (m.group(1)[0], int(m.group(2), 16)))
        return out
    if kind == "ends":  # frames of up to 4 bytes
        return [l for l in lines if len(l.split()) <= 4]
    if kind == "bits":
        return ["".join(l for l in lines if l in ("0", "1"))]
    if kind == "onewire":  # reset, presence, then the bits after it as LSB-first bytes
        head = [l for l in lines if not l.startswith("Bit:")][:2]
        bits = [int(l.split()[-1]) for l in lines if l.startswith("Bit:")]
        byts = [sum(b << k for k, b in enumerate(bits[i:i + 8])) for i in range(0, len(bits) - 7, 8)]
        return head + ["byte %02X" % b for b in byts[:1]]
    return [l for l in lines if l not in ("Write", "Read")]


def main():
    d = sys.argv[1] if len(sys.argv) > 1 else "/tmp/spex_sigrok"
    os.makedirs(d, exist_ok=True)
    os.chdir(SPEX)
    subprocess.run(["dune", "build", "test/sigrok/sigrok_dump.exe"], check=True)
    subprocess.run(["./_build/default/test/sigrok/sigrok_dump.exe", d], check=True, stdout=subprocess.DEVNULL,
                   stderr=subprocess.DEVNULL)
    ok = True
    print("| Scenario | sigrok decoder | Result | Decoded | Note |\n|---|---|---|---|---|")
    for name, (ds, pd, ann, kind, want, note) in SCENARIOS.items():
        got = parse(kind, decode(os.path.join(d, name.replace("_bytes", "") + ".vcd"), ds, pd, ann))
        good = got == want
        ok &= good
        print("| %s | %s | %s | %s | %s |" % (name, pd.split(":")[0], "PASS" if good else "FAIL",
                                              " ".join(got)[:90], note if good else "want: " + " ".join(want)))
    ds, pd, ann, kind, want, _ = SCENARIOS["uart"]
    got = parse(kind, decode(os.path.join(d, "uart_control.vcd"), ds, pd, ann))
    control_fails = got != want
    ok &= control_fails
    print("| uart_control | uart | %s | %s | one bit of the first byte inverted: must disagree |" % (
        "PASS (disagrees, as it must)" if control_fails else "FAIL (control matched)", " ".join(got)))
    print("\nsigrok check: %s" % ("all scenarios agree, control fails" if ok else "FAILED"))
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
