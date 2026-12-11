# R8 pin groups: an RX shift of the group's base pin takes 2, 4 or 8 pins at once (quad
# SPI, SD 4-bit, HD44780 nibbles). Image "qspi_read" (bin/image.exe qspi_read qspi_read.img):
# the QSPI 1-4-4 read controller v2, CS 0, SCK 1, IO0..IO3 on uio[4..7]. A read: the command
# 0xEB (marked), the 3 address bytes and the mode byte nibble-swapped (the mode byte marked),
# two dummy bytes (the last marked), then one TX byte per data byte wanted.
import board, spex_host as sh
s = board.chip()
s.load(sh.Image.from_file("qspi_read.img"))
s.set_rx_group(4, 4)  # IO0..IO3 on uio[4..7]
s.set_counter_loads(a=2)  # 2 nibbles per byte
s.start(loc=0, role=sh.DRIVE)
sw = lambda x: ((x & 15) << 4) | (x >> 4)  # the quad phases go low nibble first
addr = 0x000456
s.push_frame([0xEB])  # the command, on IO0
s.push_frame([sw(addr >> 16), sw((addr >> 8) & 0xFF), sw(addr & 0xFF), sw(0xA0)])  # address, mode
s.push_frame([0, 0])  # 4 dummy clocks
s.push_tx(bytes(8))  # 8 data bytes
while True:
    if s.status() & sh.ST_RX_AVAIL:
        print(s.read_rx().hex())
