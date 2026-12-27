# SPDX-License-Identifier: Apache-2.0
"""What the host sets for each named image in examples/images/ before `start`.

An image holds the spec only; the open-drain mask, pin source, bit lane settings, counters and the
rest are host registers. SETUP has one entry per image; only what differs from the reset value is
listed. The values are the ones the protocol tests use (test/test_images.ml prints them from the
test settings, and host/test_host.py compares that with this table).

    import spex_host as sh, spex_setup
    s = sh.Spex(transport)
    spex_setup.load(s, "uart_tx_115200", sh.Image.from_file("examples/images/uart_tx_115200.img"))
    s.push_tx(b"hello")

Runs on CPython and MicroPython. Tested in RTL simulation only.
"""
import spex_eth as eth
import spex_spi as spi
import spex_host as sh

CAN_DLC_MAX = 8
USB_SYNC = 0x80
USB_DATA0, USB_DATA1 = 0xC3, 0x4B
USB_CRC16_INIT = {USB_DATA0: 0xEB6B0000, USB_DATA1: 0xEB7A0000}  # Protocols.usb_crc16_init

# lane configuration, as Layout.Lane_cfg names it; a field left out is 0
LANE_FIELDS = ("dir", "div_int", "div_frac", "clk_pin_en", "clk_pin", "clk_edge", "code", "stuff",
               "stuff_len", "poly", "init", "crc_width", "crc_inv", "sync", "sync_mask", "data_pin",
               "lsb_first", "readback", "frame_bits", "skip", "len_en", "len_pos", "len_max", "crc_resid",
               "ck_en", "cpol", "cpha", "samp_lane", "samp_dly", "align")


def can_lane(dir, div_int, **more):
    """CAN 2.0A: NRZ, stuffing after 5 equal bits, CRC-15; frame_bits = 19 + 8 DLC."""
    cfg = dict(dir=dir, div_int=div_int, stuff=1, stuff_len=5, poly=0x4599 << 17, crc_width=15,
               readback=1 - dir, frame_bits=19 + 8 * CAN_DLC_MAX)
    cfg.update(more)
    return cfg


def usb_lane(**more):
    """USB low speed at 40 MHz: 26 + 171/256 cycles a bit, NRZI, stuffing after 6 ones, LSB first."""
    cfg = dict(div_int=26, div_frac=171, code=1, stuff=2, stuff_len=6, poly=0x80050000,
               init=USB_CRC16_INIT[USB_DATA0], crc_width=16, crc_inv=1, lsb_first=1, frame_bits=16)
    cfg.update(more)
    return cfg


USB_TX_LANE = usb_lane()
USB_RX_LANE = usb_lane(dir=1, init=0xFFFF0000, crc_width=0, crc_inv=0, crc_resid=1, skip=8,
                       len_pos=16, sync=0x800D, sync_mask=0xFFFF, frame_bits=96)
ETH_LANE = dict(div_int=4, code=2, lsb_first=1)
ETH_REGION = (eth.REGION, eth.ROOM)

_I2C = dict(open_drain=0b11)
_MONITOR = dict(role=sh.CHECK, rx_commit=True, rx_wm=31)

# recover: the location a violation returns to (0 = idle); match_addr: the I2C target's address
SETUP = {
    # the host library's examples
    "uart_tx": {},
    "timeout": {},
    # the margin finder (host/spex_margin.py sets these itself)
    "margin_uart": {},
    "margin_i2c": dict(open_drain=0b11),
    "margin_onewire": dict(open_drain=1),
    "keep": dict(keep_chg=True),
    "capture": dict(role=sh.CHECK),
    # monitors and controllers with on-chip checks
    "quadrature": dict(role=sh.CHECK, cnt_updown=True, cnt_b=128, rx_wm=31),
    "modbus_rx": dict(_MONITOR, crc_mode=sh.CRC16_MODBUS),
    "smbus": dict(_MONITOR, crc_mode=sh.CRC8),
    "lpc_monitor": dict(_MONITOR, cnt_a=2, rx_group=(4, 4)),
    "a429_monitor": dict(_MONITOR),
    "cec_monitor": dict(_MONITOR),
    "qspi_read": dict(cnt_a=2, rx_group=(4, 4), rx_wm=31),
    "dht22": dict(rx_commit=True, crc_mode=sh.SUM8, rx_wm=31),
    "eth10_tx": dict(pin_src=3 | 4 << 3, lanes={0: dict(ETH_LANE, crc_inv=1, crc_width=32, poly=eth.POLY,
                                                        init=eth.crc_init())}, regions={0: ETH_REGION}),
    "eth10_rx": dict(lanes={0: dict(ETH_LANE, dir=1, data_pin=2, frame_bits=0xFFFF)}, regions={0: ETH_REGION}),
    "eth10_rx_v2": dict(cnt_updown=True, rx_wm=31, lanes={0: eth.ALIGN_LANE, 1: eth.ALIGN_LANE}, regions=eth.REGIONS),
    # mode 0 at 10 MHz; spex_spi.Controller sets another mode, clock, sample delay and length
    "spi_lane": dict(pin_src=spi.PIN_SRC, pin_src_hi=spi.PIN_SRC_HI, lanes=spi.lanes(), regions=spi.REGIONS),
    # UART
    "uart_tx_115200": {},
    "uart_rx_115200": {},
    # SPI
    "spi_ctrl_m0": {}, "spi_ctrl_m1": {}, "spi_ctrl_m2": {}, "spi_ctrl_m3": {},
    "spi_target_m0": {}, "spi_target_m1": {}, "spi_target_m2": {}, "spi_target_m3": {},
    # I2C
    "i2c_write_100k": dict(_I2C, recover=12), "i2c_write_400k": dict(_I2C, recover=12),
    "i2c_read_100k": dict(_I2C, recover=21), "i2c_read_400k": dict(_I2C, recover=21),
    "i2c_target": dict(_I2C, match_addr=0x50),
    # CAN, 2.0A; can_tx on lane 0, can_rx and the bridge on lane 1
    "can_tx_500k": dict(open_drain=1, pin_src=3, lanes={0: can_lane(0, 80)}),
    "can_rx_500k": dict(open_drain=1, lanes={1: can_lane(1, 80)}),
    "can_uart": dict(open_drain=1, rx_to_tx=True,
                     lanes={1: can_lane(1, 20, skip=19, len_en=1, len_pos=18, len_max=8)}),
    # USB low speed: D- = lane AND engine, D+ = NOT lane AND engine
    "usb_ls_tx": dict(pin_src=3 | 4 << 3, lanes={0: USB_TX_LANE}),
    "usb_ls_rx": dict(role=sh.CHECK, lanes={0: USB_RX_LANE}),
    # devices that answer from the data table (version 3): load(..., table=bytes); [table] is where it lies and its size
    "i2c_eeprom": dict(_I2C, match_addr=0x50, table=(0x800, 256)),
    "i2c_sensor": dict(_I2C, match_addr=0x48, table=(0x800, 16)),
    "spi_flash": dict(match8=(0x03, 0x0B), table=(0x800, 2048)),
    "onewire_sensor": dict(open_drain=1, match8=(0xCC, 0xBE), table=(0x800, 16)),
    # two contexts (version 3; src/images.ml, pairs): [two] is what set_contexts gets, recover_b B's recover location
    "i2c_ctrl_check": dict(_I2C, recover=12, two=dict(role_b=sh.CHECK)),
    "spi_ctrl_check": dict(two=dict(role_b=sh.CHECK)),
    "i2c_eeprom_check": dict(_I2C, match_addr=0x50, table=(0xC00, 256), two=dict(role_b=sh.CHECK)),
    "i2c_sensor_check": dict(_I2C, match_addr=0x48, table=(0xC00, 16), two=dict(role_b=sh.CHECK)),
    # debug ports
    "jtag_host": {},
    "swd_host": {},
}


def _set_lane(s, n, cfg):
    s.set_lane(n, **cfg)


def apply(s, name, match_addr=None, table=None):
    """Writes every host setting of image [name], including the ones at their reset value, so that
    nothing from an earlier image stays. The engine must be stopped (load does that). [table]: the bytes for the
    data table of an image that has one, from its first byte on."""
    cfg = SETUP[name]
    if ("table" in cfg) != (table is not None):
        raise sh.SpexError("%s: %s" % (name, "needs table=bytes" if "table" in cfg else "has no data table"))
    s.err_clear()
    s.set_open_drain(cfg.get("open_drain", 0))
    s.set_pin_src(cfg.get("pin_src", 0), cfg.get("pin_src_hi", 0))
    s.set_match_addr(cfg.get("match_addr", 0) if match_addr is None else match_addr)
    s.set_counter_loads(a=cfg.get("cnt_a", 7), b=cfg.get("cnt_b", 8))
    s.set_crc(cfg.get("crc_mode", sh.CRC_OFF))
    s.set_rx_group(*cfg.get("rx_group", (1, 0)))
    for pin in range(8):
        s.set_rx_map(pin, 1, pin)
    s.set_keep_chg(cfg.get("keep_chg", False))
    s.set_options(rx_inv=False, par_run=False, pre_entry=False)
    if "match8" in cfg:
        s.set_match(True, *cfg["match8"])
    else:
        s.set_match(False)
    s.set_watermarks(rx=cfg.get("rx_wm", 0))
    s.write_csr(sh.TX_WM, 0)
    for n in (0, 1):  # both off first: a region of the image before must not be judged with a new lane's clock
        s.set_packet_region(n, 0, 0, enable=False)
    for n in (0, 1):
        _set_lane(s, n, cfg.get("lanes", {}).get(n, {}))
        start, length = cfg.get("regions", {}).get(n, (0, 0))
        s.set_packet_region(n, start, length, enable=length > 0)
    s.table_off()
    if table is not None:
        s.load_table(cfg["table"][0], table, cfg["table"][1])


def start(s, name, cover=False):
    cfg = SETUP[name]
    s.start(loc=0, recover=cfg.get("recover", 0), role=cfg.get("role", sh.DRIVE), cover=cover,
            rx_to_tx=cfg.get("rx_to_tx", False), rx_commit=cfg.get("rx_commit", False),
            cnt_updown=cfg.get("cnt_updown", False))


def load(s, name, img, match_addr=None, run=True, table=None):
    """Load [img] (spex_host.Image of examples/images/<name>.img), set the chip up and start it."""
    if name not in SETUP:
        raise sh.SpexError("no setup for image %r" % name)
    two = SETUP[name].get("two")
    s.set_contexts(two is not None, **(two or {}))
    s.load(img)
    apply(s, name, match_addr, table)
    if run:
        start(s, name)


# ---- per-frame values ----
def can_bits(ident, data):
    """CAN 2.0A, SOF to the last data bit, unstuffed: what the lane sends and receives."""
    def msb(v, n):
        return [(v >> (n - 1 - k)) & 1 for k in range(n)]
    bits = [0] + msb(ident, 11) + [0, 0, 0] + msb(len(data), 4)
    for b in data:
        bits += msb(b, 8)
    return bits


def can_frame_bits(s, name, dlc):
    """Set the lane of a CAN image for frames with [dlc] data bytes. A receiver arms its lane as soon as it
    starts, so for can_rx_500k call this between load(..., run=False) and start()."""
    if not 0 <= dlc <= CAN_DLC_MAX:
        raise sh.SpexError("CAN DLC must be 0..8")
    for n, cfg in SETUP[name]["lanes"].items():
        _set_lane(s, n, dict(cfg, frame_bits=19 + 8 * dlc))


def can_tx_bytes(ident, data):
    """The TX FIFO bytes of one frame for can_tx_500k (call can_frame_bits first)."""
    bits = can_bits(ident, data)
    bits += [0] * (-len(bits) % 8)
    return bytes(sum(b << (7 - k) for k, b in enumerate(bits[i:i + 8])) for i in range(0, len(bits), 8))


def usb_packet(s, pid, data):
    """Set the lane for one DATA0 or DATA1 packet and return its TX FIFO bytes (SYNC, PID, data).
    The FIFO holds 8 bytes: push the rest while the packet goes out."""
    if pid not in USB_CRC16_INIT:
        raise sh.SpexError("usb_ls_tx sends DATA0 (0xC3) and DATA1 (0x4B) packets")
    _set_lane(s, 0, dict(USB_TX_LANE, init=USB_CRC16_INIT[pid], frame_bits=8 * (2 + len(data))))
    return bytes([USB_SYNC, pid]) + bytes(data)


# ---- the table as text, for the comparison with the tests ----
def describe(name):
    cfg = SETUP[name]
    out = []
    if cfg.get("role", sh.DRIVE) != sh.DRIVE:
        out.append("role=check")
    for k in ("recover", "open_drain", "pin_src", "pin_src_hi", "match_addr", "rx_wm", "rx_to_tx", "rx_commit",
              "cnt_updown", "cnt_a", "cnt_b", "crc_mode", "keep_chg"):
        if cfg.get(k):
            out.append("%s=%d" % (k, cfg[k]))
    if "rx_group" in cfg:
        out.append("rx_group=%d,%d" % cfg["rx_group"])
    if "match8" in cfg:
        out.append("match8=0x%02x,0x%02x" % cfg["match8"])
    if "two" in cfg:
        out.append("two=%d,0x%02x,0x%02x" % (cfg["two"].get("role_b", 0), cfg["two"].get("own", 0), cfg["two"].get("owners", 0)))
    if "table" in cfg:
        out.append("table=%d+%d" % cfg["table"])
    for n, lane in sorted(cfg.get("lanes", {}).items()):
        out.append("lane%d{%s}" % (n, ",".join("%s=%d" % (f, lane[f]) for f in LANE_FIELDS if lane.get(f))))
    for n, (a, length) in sorted(cfg.get("regions", {}).items()):
        out.append("region%d=%d+%d" % (n, a, length))
    return "%s: %s" % (name, " ".join(out) if out else "reset values")
