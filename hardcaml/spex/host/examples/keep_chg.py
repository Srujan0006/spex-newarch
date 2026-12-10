# M1 kept pin changes: an unwatched pin change no edge used stays visible until an edge
# uses it or the location is left. Image "keep" (bin/image.exe keep keep.img): pins 1 and 3
# fall together; edge 0 takes pin 3's change back to location 0, edge 1 ("falls 1") then
# fires on the kept fall of pin 1 and goes to location 1. Without keep_chg it never does.
import board, spex_host as sh
s = board.chip()
s.load(sh.Image.from_file("keep.img"))
s.set_keep_chg(True)
s.start(loc=0, role=sh.DRIVE)
input("pull uio[1] and uio[3] low together, then press enter")
print("location", s.cur_loc(), "(1: the kept fall was used)")
