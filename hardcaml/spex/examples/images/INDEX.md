# Spec images

Built by `scripts/build_images.py` from `src/images.ml`; do not edit by hand. An image holds the
spec only. Load it and set the chip up with `host/spex_setup.py`: `spex_setup.load(chip, name)`.
Tested in simulation only.

| Image | Locations | Clock | Pins (`uio`) | SHA-256 |
|---|---|---|---|---|
| `uart_tx.img` | 3 | 40 MHz | TX 0 | `233c013e53e6c064b76fbc4fba17ee81b4e9662e10945ed9d4142a613b2d240e` |
| `timeout.img` | 2 | 40 MHz | in 3 | `af0cc843ece23a41585f4b19fd9216cf8152fc8e73c0c6a83fcdf0883d005680` |
| `keep.img` | 2 | 40 MHz | in 1, 3 | `3b112def39735b0d51d53cd1857074b09b788a686453203f21f96dfd3749fbac` |
| `quadrature.img` | 5 | 40 MHz | A 0, B 1, Z 2 | `5e383056830cbb6e3624fafc22fa50e17cc2d8b6e5184c5f3284610129fa0284` |
| `modbus_rx.img` | 10 | 40 MHz | RX 0 | `97dec0b96c71ecb592e9aae586957e0e9a0d38358a78a3a243f1176cacd53702` |
| `qspi_read.img` | 20 | 40 MHz | CS 0, SCK 1, IO0-3 4-7 | `eaab9f8d2383cca1ec29c0db059ced6ebd9b92ca0dd5741652e64bca1f4f6772` |
| `smbus.img` | 12 | 40 MHz | SCL 0, SDA 1 | `6eb5f4941bacc1626fe2f7f653a7c60c8f61018d4b7776b75c67504777568a2b` |
| `dht22.img` | 29 | 40 MHz | DATA 0 | `35ea2d771800e687edb1a22d3738bde9b96e4b6de9f1a96dd140200355c1b728` |
| `lpc_monitor.img` | 29 | 40 MHz | LCLK 0, LFRAME 1, LAD0-3 4-7 | `e46b3ff88a916ba1bf7b4ca669f01174a34d942a1720c3696019052aef845cbb` |
| `a429_monitor.img` | 33 | 40 MHz | A 0, B 1 | `56ecc49d025aa4cc9d9918a09afe83f8a713d2b04bdd32dd0ed2085a16b3dad0` |
| `cec_monitor.img` | 17 | 40 MHz | CEC 0 | `a8711868018829a894ad7dfaa172f13e994d88120ec70a725fa303962f9d1578` |
| `eth10_tx.img` | 5 | 40 MHz | TD+ 0, TD- 1 | `3613e6b72ab83ae3ed85c8ca2a49579fdb4f7dbc5a9c8537716b12748b014132` |
| `eth10_rx.img` | 3 | 40 MHz | RD 2 | `714b7bca418e0f4b10295eb83336f83f649f3bd4f5f7f3185077c40c97f77ef9` |
| `eth10_rx_v2.img` | 4 | 40 MHz | RD 2 | `676759f01c8c2bbbce0dec64e528473886e149aa6ff50ed417d9a95547faa956` |
| `spi_lane.img` | 5 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `f69cfe57492bfd954f8f998e5aab21ec62b15ba96ccef0072acd485dbd88f7ff` |
| `capture.img` | 1 | 40 MHz | watches 0-7 | `42950d959a5bfe9ccf0acc69821e834330b8743d9485dc2af09ddb17751127e2` |
| `uart_tx_115200.img` | 3 | 40 MHz | TX 0 | `49aef7986b5c2076ec046aca1caaa6c5641c7a7287e86f39e840f5211fe83646` |
| `uart_rx_115200.img` | 3 | 40 MHz | RX 1 | `ec17e2d288ed1809db4bbdc3882167605ac472d4e0dd44a2ae1bde4893511a83` |
| `spi_ctrl_m0.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `c603d1054cdd8d192e804ac60f2230078edb7fa439fca1313c9281a3cc370501` |
| `spi_target_m0.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `5d37e4577854e4458e200a5f2c7e40c32e6701efb2d367b93d61e7fcebcf084d` |
| `spi_ctrl_m1.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `78541e4f58937c7e5afc51f8be31799f690ce3bb0a883cd8de32b4e91d2af757` |
| `spi_target_m1.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `7e52293a692e53dcfb8f3ea82ead8765d0b604ccea562b8590f57cace9dec4f4` |
| `spi_ctrl_m2.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `20da6e96576ed62c2432db8ae953639813343092c42fc0ea7bb3ec0262eb175e` |
| `spi_target_m2.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `a14c4780a3f1ddc552af0491ac6d78c972904a5b4fe3183edbb73db679db7e26` |
| `spi_ctrl_m3.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `bf02487fea2b33101e809318a717308f6bf26e21115130970bc9d3ad219ee703` |
| `spi_target_m3.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `0dd2024a62698cff811f77426a937ffad1de20052060d9beed7cdade94f5cee9` |
| `i2c_write_100k.img` | 13 | 40 MHz | SCL 0, SDA 1 | `5ec7241557872fe06b8d75cd6f7915f9f2f7b17c2329c83d7ebca4d4110d5b62` |
| `i2c_read_100k.img` | 22 | 40 MHz | SCL 0, SDA 1 | `9fd49abf85b88548cc1d4c699d444830843f1a4ef0296afe3b7b7cda6f4d03cb` |
| `i2c_write_400k.img` | 13 | 40 MHz | SCL 0, SDA 1 | `250c251d7c98c6e32a07848080ee89ad41f3836f47c798753714d0c29f9f9a09` |
| `i2c_read_400k.img` | 22 | 40 MHz | SCL 0, SDA 1 | `b56823049904c4b0ff27e8cc665660722409667629047640375943bd64abbd66` |
| `i2c_target.img` | 17 | 40 MHz | SCL 0, SDA 1 | `1ba93262313244c4b8e74e25556326ce3c91a44a429e981c80910f2f6954c41c` |
| `can_tx_500k.img` | 7 | 40 MHz | CAN 0 | `e73dc0042042e6dd5da62599230010e37ab6f37c4cc817dcb83e999e88c594c2` |
| `can_rx_500k.img` | 8 | 40 MHz | CAN 0 | `4ee38cc6f104191d40e45dea057df36aad627f9f01f3959ab68563d876f2ea71` |
| `can_uart.img` | 12 | 40 MHz | CAN 0, UART TX 1 | `bc5c1b6c358c59da27c36c3abce43810c3494b3e0dc918951d7758f85d061935` |
| `usb_ls_tx.img` | 5 | 40 MHz | D- 0, D+ 1 | `10b74b97d8a358efef23642d244d554ccbf1f16b7b9bcb1ee4dc8ed54ae0f268` |
| `usb_ls_rx.img` | 5 | 40 MHz | D- 0, D+ 1 | `0e54f00fb024eee17c70560b240ae598269fcbe8bbdc414053f45a2f8b635ae4` |
| `jtag_host.img` | 19 | 40 MHz | TCK 0, TMS 1, TDI 2, TDO 3 | `e9f0bfee25ce8e37baaaa267c56d3586b049758a7c9d2dd2fe13ff9ba251c781` |
| `swd_host.img` | 49 | 40 MHz | SWCLK 0, SWDIO 1 | `cdaa1aa8d3d9453966a4d1af1a9562ce3f045198bcf71a5b6e0092b546c34cd0` |
