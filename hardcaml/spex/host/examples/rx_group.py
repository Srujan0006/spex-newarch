# R8 pin groups: an RX shift of the group's base pin takes 2, 4 or 8 pins at once (quad
# SPI, SD 4-bit, HD44780 nibbles). Image: the quad SPI target.
import board, spex_host as sh
s = board.chip()
s.load(sh.Image.from_file("qspi_target.img"))
s.set_rx_group(4, 0)  # IO0..IO3
s.start(loc=0, role=sh.DRIVE)
while True:
    if s.status() & sh.ST_RX_AVAIL:
        print(s.read_rx().hex())
