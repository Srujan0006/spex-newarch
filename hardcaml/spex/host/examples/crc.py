# R7 byte CRC unit: checks CRC-16/Modbus (or CRC-8, an 8-bit sum) of the received bytes on
# chip; the spec reads the result as flag 14. Image: Modbus RTU receiver.
import board, spex_host as sh
s = board.chip()
s.load(sh.Image.from_file("modbus_rx.img"))
s.set_crc(sh.CRC16_MODBUS, sh.CRC_SRC_RX)
s.start(loc=0, role=sh.DRIVE, rx_commit=True)
while True:
    if s.status() & sh.ST_RX_AVAIL:
        print("frame", s.read_rx().hex(), "crc register %04x" % s.crc())
