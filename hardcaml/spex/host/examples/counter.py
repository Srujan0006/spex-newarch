# R6 counter: cnt_op 2 / 3 load CNT_A / CNT_B; with cnt_updown the counter counts up and
# down (quadrature position). Image: the quadrature decoder spec.
import board, spex_host as sh
s = board.chip()
s.load(sh.Image.from_file("quadrature.img"))
s.set_counter_loads(a=0, b=128)  # start the position at 128
s.start(loc=0, role=sh.DRIVE, cnt_updown=True)
while True:
    print("position", s.counter() - 128)
