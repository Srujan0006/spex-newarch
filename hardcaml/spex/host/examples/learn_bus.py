# Record an unknown bus on uio[0..7] (the host must read the log as fast as the pins change) and write
# capture.txt; bin/learn.exe on a PC turns it into a checker and a player for the same bus.
import time
import board, capture, spex_host as sh
s = board.chip()
first = 0xFF  # the idle levels of the eight pins
end = time.time() + 2
capture.write("capture.txt", first, capture.record(s, sh.Image.from_file("capture.img"), lambda: time.time() > end))
