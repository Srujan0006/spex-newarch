# Spec images

Built by `scripts/build_images.py` from `src/images.ml`; do not edit by hand. An image holds the
spec only. An image marked "two contexts" holds two specs that run on alternate clocks, 20 MHz each. Load it and set the chip up with `host/spex_setup.py`: `spex_setup.load(chip, name)`.
Tested in simulation only.

| Image | Locations | Clock | Pins (`uio`) | SHA-256 |
|---|---|---|---|---|
| `uart_tx.img` | 3 | 40 MHz | TX 0 | `3681123ae9298a21bea5f129e9c333327d1969df30415a7871f79a25135be495` |
| `timeout.img` | 2 | 40 MHz | in 3 | `e829361e9cdc5a74a3a95b9f75e80aeae6706471767021c47cb4cdbb3eaef3b3` |
| `keep.img` | 2 | 40 MHz | in 1, 3 | `8b5fdc5f0be5f0e269b9b6c49357ee794aedfc112e99fe3b559225b0138070fa` |
| `quadrature.img` | 5 | 40 MHz | A 0, B 1, Z 2 | `8a3a05137889ab76cb79dbd44de47da91cd758479796a1d556e41b083e2adc60` |
| `modbus_rx.img` | 10 | 40 MHz | RX 0 | `912a69164b043d62a89c92ee6e49da12acd6a52495525395b328291cc531bf68` |
| `qspi_read.img` | 20 | 40 MHz | CS 0, SCK 1, IO0-3 4-7 | `2aa5570353b4013f3b50d3cc1d22be7a903de4641338934aab0334f539cf4e5b` |
| `smbus.img` | 12 | 40 MHz | SCL 0, SDA 1 | `a0c196b6166c00607249020c67e983185b22a0e53df84ad93b73ae2f01f593f1` |
| `dht22.img` | 29 | 40 MHz | DATA 0 | `a05e4db6430907993428a67244ce48e78a3dd2ea4d1d7218d7ecac1f6d702bcf` |
| `lpc_monitor.img` | 29 | 40 MHz | LCLK 0, LFRAME 1, LAD0-3 4-7 | `829ba148512d97d6bfa61d21a8ff83e270e9d2f4864bedb6e128b4d72b35294b` |
| `a429_monitor.img` | 33 | 40 MHz | A 0, B 1 | `730f78ce50a55e10d005d305fc1a6f64e9a6362e133f2662a3efc747ce7d276a` |
| `cec_monitor.img` | 17 | 40 MHz | CEC 0 | `9c940428f17c7f9b19519f6e6e24a38895aa14747052a90fdd24fdf8c01f95d6` |
| `eth10_tx.img` | 5 | 40 MHz | TD+ 0, TD- 1 | `2427f90492d93b0cef8b8f230431b80e1eb8b9c8056a6f4d624922d8272ba59b` |
| `eth10_rx.img` | 3 | 40 MHz | RD 2 | `b95179eb8eb4e824ac459fa8bba834e83f2ced014f7d0e8c928f6ef5c4b3a842` |
| `eth10_rx_v2.img` | 4 | 40 MHz | RD 2 | `c35ff52b4b022f390bc0bed0d373cc2b2a098ce260c19f8b4fddf034ee868d6d` |
| `spi_lane.img` | 5 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `31f58dd2dd2431b14bed7db222837986d13197a386e09f2a04c2af364c1c24e4` |
| `i2c_eeprom.img` | 11 | 40 MHz | SCL 0, SDA 1 | `643ea85161339093c37a9335e0119a21a6a356cc23c0a4d5c87f1d70f3d06533` |
| `i2c_sensor.img` | 12 | 40 MHz | SCL 0, SDA 1 | `26057661e6a8a4d6af434c5b3298e01a69d2eb0ca1ee4e8f3c3900652d9bf57a` |
| `spi_flash.img` | 12 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `07e027e00445a5f6f35b705800df04eca5a5997a513867611db40ae491ef677e` |
| `onewire_sensor.img` | 16 | 40 MHz | DQ 0 | `ad9399c8f20790a57d0c60684838f3dcaba27378d46993fece1bed06cd82de63` |
| `margin_uart.img` | 7 | 40 MHz | TX 0, RX 1 | `da33217e8fb9416fede8cfde87a4f00aac6042c90e992139f64e97d94a2df485` |
| `margin_i2c.img` | 16 | 40 MHz | SCL 0, SDA 1 | `aa5fdc9fd38921408b38661950c1574ac5a1c019fa85e9d0cd0ba212ad795ef0` |
| `margin_onewire.img` | 7 | 40 MHz | DQ 0 | `319165bbd6bda6ff0765b81eda4dcd41477bb2c5040f50734874b1d0cee688ce` |
| `capture.img` | 1 | 40 MHz | watches 0-7 | `5818dbbad76d4be4eb4a8f37845a78a5abcc5ffa360c61503d2421a698d105db` |
| `uart_tx_115200.img` | 3 | 40 MHz | TX 0 | `6ab756ebb3f8891c8284ea7cb2dd1c46cdfc4e18753d73a555c9fbca9c4d9aeb` |
| `uart_rx_115200.img` | 3 | 40 MHz | RX 1 | `840447410ce7ef90acdf1913847dfe2bd2bf0d9fc3ef2f9a29fdca2f92391a8a` |
| `spi_ctrl_m0.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `327c9d4061f768723bb643061098d571ed27f02842551d28a87c489155693b2f` |
| `spi_target_m0.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `6a6a57623407ec15c053c7ffa51ea076fb97350125992d7111651b8e33aa1186` |
| `spi_ctrl_m1.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `796ddc6aaa5a044dd099de42ce02a0e79d6f017879b51ed3793c763bff3fe966` |
| `spi_target_m1.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `f931f98000f93549aa616c56c9d663f932e90236145a56c9667674af3f1c17f4` |
| `spi_ctrl_m2.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `9a07001480ffe7f1b103760ad65a74e2e3b764b087597b547728edbc4863943a` |
| `spi_target_m2.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `cca1d8a1932f774582b2deada0dd4dbdfdf7dff811fc6fd1e36445bd1b52c008` |
| `spi_ctrl_m3.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `b5e386fcc6dc9e88a68ee955b6a45549fdaee0553f64217aacbf96d6c7e0fbb6` |
| `spi_target_m3.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `f0777968857c3e55def05b65187bdca3eaa5dac5782eedb7a3396493f5e81295` |
| `i2c_write_100k.img` | 13 | 40 MHz | SCL 0, SDA 1 | `6cb34ba54e5f3d3f305c1988d0f2c1db043a751795a7d289d4060610275631ca` |
| `i2c_read_100k.img` | 22 | 40 MHz | SCL 0, SDA 1 | `16c0b5240efdac0a64e64b7b3653934b8113695a5a56b9897d0a486ed900569b` |
| `i2c_write_400k.img` | 13 | 40 MHz | SCL 0, SDA 1 | `0a738327462c78b28a4e06e433af82a46253426eae74946608c6c224533ea6e6` |
| `i2c_read_400k.img` | 22 | 40 MHz | SCL 0, SDA 1 | `8ee5a544cb43b1470bd211a69cf4bc44ae52061ccce87083ccfb034be22a46ee` |
| `i2c_target.img` | 17 | 40 MHz | SCL 0, SDA 1 | `c2b8928b8ad2ed54fdf7c1a7ce9e5038b7212ea329dd45206dd60de2e8afb848` |
| `can_tx_500k.img` | 7 | 40 MHz | CAN 0 | `8d733e012e83ab32da100ef06f26c29b3852f85633682c2247967e264110dcf3` |
| `can_rx_500k.img` | 8 | 40 MHz | CAN 0 | `75d48db272d6d4d4cd07f4bb10add0c58e20ebde006e1f93ffd365d79cfe710c` |
| `can_uart.img` | 12 | 40 MHz | CAN 0, UART TX 1 | `04932db2ad85b4c4e0adc6a2c74d0643993038e8612b146588f9b209ffa82458` |
| `usb_ls_tx.img` | 5 | 40 MHz | D- 0, D+ 1 | `99f02323fbaa40c7dfb39d06ae6e759ed60aa316dfb504aedd97185d8feaa41c` |
| `usb_ls_rx.img` | 5 | 40 MHz | D- 0, D+ 1 | `b7384a1689ea7c95009e5ec4d47869951283cfa6437457b667fb5b8fb5345aa3` |
| `jtag_host.img` | 19 | 40 MHz | TCK 0, TMS 1, TDI 2, TDO 3 | `1513b949ee77b1c45859142b7540a0d883f1411cd78e7e385eb38dc10e54b3dd` |
| `swd_host.img` | 49 | 40 MHz | SWCLK 0, SWDIO 1 | `8736cb62ef6c0063faf75af2f0e096d5d9a4a2ae6fd60944bf7fc8b5712c1804` |
| `i2c_ctrl_check.img` | 21 | 40 MHz | SCL 0, SDA 1; two contexts | `1878ded58cf5932ee852338fcea473148f2c1c55257bd80f86fc82075baf64ac` |
| `spi_ctrl_check.img` | 6 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3; two contexts | `88e2d6b28a18d21d1541db531cf7f8c1490c255dbf2750c4fb59ebef57ac74c2` |
| `i2c_eeprom_check.img` | 19 | 40 MHz | SCL 0, SDA 1; two contexts | `f1f182e492f2e874172bccff9efe35782c0f8a994486c351fe3e2efea7966ef6` |
| `i2c_sensor_check.img` | 20 | 40 MHz | SCL 0, SDA 1; two contexts | `8b5cd94fdadb0a3d2f91b47972ca29cc2d27fa12c33eed3c61ffe4e361672466` |
