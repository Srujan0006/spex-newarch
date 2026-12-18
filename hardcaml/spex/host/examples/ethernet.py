# 10BASE-T (simulated only so far): send one ARP request from the packet store. Needs a 40 MHz clock and a
# line driver with a transformer on uio[0] (TD+) and uio[1] (TD-). For receive, load "eth10_rx.img" into
# eth.Receiver and poll ready() / read().
import board, spex_host as sh, spex_eth as eth
me, ip, peer = bytes([2, 0, 0, 0, 0, 10]), bytes([192, 168, 1, 10]), bytes([192, 168, 1, 11])
tx = eth.Transmitter(board.chip(), sh.Image.from_file("eth10_tx.img"))
tx.send(b"\xff" * 6 + me + b"\x08\x06\x00\x01\x08\x00\x06\x04\x00\x01" + me + ip + bytes(6) + peer)
