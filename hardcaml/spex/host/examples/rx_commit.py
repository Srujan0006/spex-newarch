# R5 frame commit: the host sees a received frame's bytes only once the spec commits the
# frame; a violation drops the uncommitted bytes. Image: a receiver whose last edge pushes
# with commit (e.g. Modbus RTU or SMBus from protocols.ml, written with Loader).
import board, spex_host as sh
s = board.chip()
s.load(sh.Image.from_file("modbus_rx.img"))
s.start(loc=0, recover=0, role=sh.DRIVE, rx_commit=True)
while True:
    if s.status() & sh.ST_RX_AVAIL:
        print("frame:", s.read_rx().hex())  # whole, committed frames only
    for e in s.read_log():
        print("dropped a frame:", e)
