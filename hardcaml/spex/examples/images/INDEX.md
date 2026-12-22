# Spec images

Built by `scripts/build_images.py` from `src/images.ml`; do not edit by hand. An image holds the
spec only. Load it and set the chip up with `host/spex_setup.py`: `spex_setup.load(chip, name)`.
Tested in simulation only.

| Image | Locations | Clock | Pins (`uio`) | SHA-256 |
|---|---|---|---|---|
| `uart_tx.img` | 3 | 40 MHz | TX 0 | `34cac89d548ce0f8665ebf6af0c171661cb1d7b141b0575ae8a48dca7d57df09` |
| `timeout.img` | 2 | 40 MHz | in 3 | `5b787be564631705fab7379872ccbb634bfa2546cc9060e2d4ad043a3e971427` |
| `keep.img` | 2 | 40 MHz | in 1, 3 | `fc1f42f4d59ea27ded838e2afa5aecf58ae696bee1019f61fb7903920d90cade` |
| `quadrature.img` | 5 | 40 MHz | A 0, B 1, Z 2 | `842cde5253fc2fe80f1e009ddf33e6dc853fc8631c73ab340c46ffe5fb481f66` |
| `modbus_rx.img` | 10 | 40 MHz | RX 0 | `7d6124cceb943de8e8595866eda70d6c0a2202f478ae60809ef70967b5386b4d` |
| `qspi_read.img` | 20 | 40 MHz | CS 0, SCK 1, IO0-3 4-7 | `1ab72c433776b30763f73a8fad2a31381c5651a1136b9c6e2f0104ca0ef0fdba` |
| `smbus.img` | 12 | 40 MHz | SCL 0, SDA 1 | `239d9679a9ab10b20c5946faa593abb12f32da76007f435e6ee9a84dcdacf304` |
| `dht22.img` | 29 | 40 MHz | DATA 0 | `47d4d6d1be6c7d0375c838920f82ea8dac83c4d2625bfd06c3abb35b59d3aa3d` |
| `lpc_monitor.img` | 29 | 40 MHz | LCLK 0, LFRAME 1, LAD0-3 4-7 | `e0439b52799be8b32ce507279bf7628abbe84c8dc71c6ad926eb4859224f07c5` |
| `a429_monitor.img` | 33 | 40 MHz | A 0, B 1 | `2a2af59d65f4ec1986d2b99592cc39d3ddc2542c7cbf034665cc15320e802fe0` |
| `cec_monitor.img` | 17 | 40 MHz | CEC 0 | `e7098a0d22cdd10780ad759c8d304897267232297b39ac8cfaa4ae2e74df8491` |
| `eth10_tx.img` | 5 | 40 MHz | TD+ 0, TD- 1 | `8403b5830cf008c85e05ffadec650c80eda1013b6232cb6a5a702882dacff021` |
| `eth10_rx.img` | 3 | 40 MHz | RD 2 | `6ce75b3a958029ff0708626b49c0504335927942808ebbb261d74ca1b0d48434` |
| `spi_lane.img` | 5 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `0fb8b248818a5d3164ef5f9f0568b93eb9f724b40af921119ad57d7cec313d6a` |
| `capture.img` | 1 | 40 MHz | watches 0-7 | `6a56c3bc336e05f9199c1cf03de214b32089c2b8c2f305edbb2eb5177d4900f7` |
| `uart_tx_115200.img` | 3 | 40 MHz | TX 0 | `7f20dfa075c22b8bd60964bc575d8761dbbfe540c74b88a607b23b8018e8f5ea` |
| `uart_rx_115200.img` | 3 | 40 MHz | RX 1 | `15e037e447316e3549f203839f4d2d38aec699670d4492039e6ef4a1c2e9215e` |
| `spi_ctrl_m0.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `31d7a06893736e6dd076d85e438976d38928a6435e0183596ef965e3766b2b16` |
| `spi_target_m0.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `57429aae89f9e4a3392b671724c3c5718730d7dcee77c524c86c3eda32e93b2c` |
| `spi_ctrl_m1.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `e9e67e4fd342d6debf23a8d07c9aab2734e960fb13b9676cadb89aad69ba842e` |
| `spi_target_m1.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `a6d6e5e45381515e8793c33c3c88b5680c7d8a91285ae1eea685d08c2e967e24` |
| `spi_ctrl_m2.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `98d39c7e3cf38c3538652638f3626c187b279809c8a5e225c0ec59bb4fc30e13` |
| `spi_target_m2.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `3bbd792240d2a5a7368a6d1c55cdb257cf73e0be3470ed7e7e00b4882756768c` |
| `spi_ctrl_m3.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `0dc00c23f875ef3b7bb9cc6f02642928faa5976d1f322b9e5d2e06c9a5aa5e9b` |
| `spi_target_m3.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `e278353b49bb38ea801d3b32f8083a592014bb417c1dca9619e8e511f220e82f` |
| `i2c_write_100k.img` | 13 | 40 MHz | SCL 0, SDA 1 | `e435ee1d84ef7a6523ffe45f969ca0904a3f6c2daddfb12fcf3e6f8e11b5e828` |
| `i2c_read_100k.img` | 22 | 40 MHz | SCL 0, SDA 1 | `9eab80315052a3f1089b040c3b6ac3aa3ef4292bdabc55184f6e6195edc6c1aa` |
| `i2c_write_400k.img` | 13 | 40 MHz | SCL 0, SDA 1 | `85270f8a657ee2ba7d54571cd658000a7f5a5ba2702fcd68868dfd24459c8f94` |
| `i2c_read_400k.img` | 22 | 40 MHz | SCL 0, SDA 1 | `532b82e789c623cb1fae713706c314c6cc88a0aff16cfa1c63ca39672ac170f8` |
| `i2c_target.img` | 17 | 40 MHz | SCL 0, SDA 1 | `763f0c8f8d8b4a5ae6304a4ef1b91736dafa59702ea2356c8aeece6300b85dc4` |
| `can_tx_500k.img` | 7 | 40 MHz | CAN 0 | `b6faa57bf102a848a870a2260d8158cac80195ac6d4ec04d32fc6b51f76e0221` |
| `can_rx_500k.img` | 8 | 40 MHz | CAN 0 | `819e7d085162ac069c8113d9b9347d9acde25078458250b9022170c386f08a94` |
| `can_uart.img` | 12 | 40 MHz | CAN 0, UART TX 1 | `02d220886d36fb455d93ee2da30bd3f10574a962f263c899c42680269f1934c6` |
| `usb_ls_tx.img` | 5 | 40 MHz | D- 0, D+ 1 | `dfc5bfe6bd7f08f5290e2cbc4e2c7ec170dba3bf5781f17201db5e3b4e1f2f77` |
| `usb_ls_rx.img` | 5 | 40 MHz | D- 0, D+ 1 | `3a6d79c213b63c57428a92d0d0300d23610c08eae92f5c842364f906dfbd7b00` |
| `jtag_host.img` | 19 | 40 MHz | TCK 0, TMS 1, TDI 2, TDO 3 | `738bd5ca5330b05c2f4eafc7ad3f3bd9f70aa60321a03a23547c68d84d38c3be` |
| `swd_host.img` | 49 | 40 MHz | SWCLK 0, SWDIO 1 | `5bd84b6fcab29eb611be9c022629af18ec6e1ea5babe823ba5612abf5456473a` |
