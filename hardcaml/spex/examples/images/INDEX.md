# Spec images

Built by `scripts/build_images.py` from `src/images.ml`; do not edit by hand. An image holds the
spec only. An image marked "two contexts" holds two specs that run on alternate clocks, 20 MHz each. Load it and set the chip up with `host/spex_setup.py`: `spex_setup.load(chip, name)`.
Tested in simulation only.

| Image | Locations | Clock | Pins (`uio`) | SHA-256 |
|---|---|---|---|---|
| `uart_tx.img` | 3 | 40 MHz | TX 0 | `69d1aafc66e2974d4a2186ee35b8a397250214d0c755af0d238ab1be0731b6d5` |
| `timeout.img` | 2 | 40 MHz | in 3 | `e829361e9cdc5a74a3a95b9f75e80aeae6706471767021c47cb4cdbb3eaef3b3` |
| `keep.img` | 2 | 40 MHz | in 1, 3 | `8b5fdc5f0be5f0e269b9b6c49357ee794aedfc112e99fe3b559225b0138070fa` |
| `quadrature.img` | 5 | 40 MHz | A 0, B 1, Z 2 | `8a3a05137889ab76cb79dbd44de47da91cd758479796a1d556e41b083e2adc60` |
| `modbus_rx.img` | 10 | 40 MHz | RX 0 | `912a69164b043d62a89c92ee6e49da12acd6a52495525395b328291cc531bf68` |
| `qspi_read.img` | 20 | 40 MHz | CS 0, SCK 1, IO0-3 4-7 | `25fe1964e0f1bec8d846016068639f0573301a35ef26f43eb82499c3cbba0419` |
| `smbus.img` | 12 | 40 MHz | SCL 0, SDA 1 | `a0c196b6166c00607249020c67e983185b22a0e53df84ad93b73ae2f01f593f1` |
| `dht22.img` | 29 | 40 MHz | DATA 0 | `34cd0c75bc708ac9e3de570d4e8aab80ebd4eec7e06253da385b05e52c10be62` |
| `lpc_monitor.img` | 29 | 40 MHz | LCLK 0, LFRAME 1, LAD0-3 4-7 | `829ba148512d97d6bfa61d21a8ff83e270e9d2f4864bedb6e128b4d72b35294b` |
| `a429_monitor.img` | 33 | 40 MHz | A 0, B 1 | `730f78ce50a55e10d005d305fc1a6f64e9a6362e133f2662a3efc747ce7d276a` |
| `cec_monitor.img` | 17 | 40 MHz | CEC 0 | `9c940428f17c7f9b19519f6e6e24a38895aa14747052a90fdd24fdf8c01f95d6` |
| `eth10_tx.img` | 5 | 40 MHz | TD+ 0, TD- 1 | `d5952c09e84fc12fe8d9f37d996cf85b13068ce162aee0d6fe049de0f59fbda3` |
| `eth10_rx.img` | 3 | 40 MHz | RD 2 | `b95179eb8eb4e824ac459fa8bba834e83f2ced014f7d0e8c928f6ef5c4b3a842` |
| `eth10_rx_v2.img` | 4 | 40 MHz | RD 2 | `c35ff52b4b022f390bc0bed0d373cc2b2a098ce260c19f8b4fddf034ee868d6d` |
| `spi_lane.img` | 5 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `9a5e2f2c0bdd94f11c9f4dd6c975ecfc7835081ff43547b0ff37a3b2c9bfca22` |
| `i2c_eeprom.img` | 11 | 40 MHz | SCL 0, SDA 1 | `19d4e6db0f925cf883514097fbe3ff7163ca7df54bfe3f5ec5bf451c27df62e3` |
| `i2c_sensor.img` | 12 | 40 MHz | SCL 0, SDA 1 | `df7eb6d50607232ae75d118281a51b95a7900dae49771355d4b01569dd8c2d79` |
| `spi_flash.img` | 12 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `f96a9983f91c5716e97795f07a82da8b257e229f806eec5a58733aa8c9d3aac1` |
| `onewire_sensor.img` | 16 | 40 MHz | DQ 0 | `099157c093709f0f7a8fda987f35a739a5b3d7e3639413bd93d6e22ae8f88e28` |
| `capture.img` | 1 | 40 MHz | watches 0-7 | `5818dbbad76d4be4eb4a8f37845a78a5abcc5ffa360c61503d2421a698d105db` |
| `uart_tx_115200.img` | 3 | 40 MHz | TX 0 | `233f86f1c300b4adf499b92ad60c8ca69b18b0a32a384064ffb36d6274162f52` |
| `uart_rx_115200.img` | 3 | 40 MHz | RX 1 | `840447410ce7ef90acdf1913847dfe2bd2bf0d9fc3ef2f9a29fdca2f92391a8a` |
| `spi_ctrl_m0.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `aa6c636eb64d718dd511261262804cebf4041270492e931ce76593489e89c407` |
| `spi_target_m0.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `66432191897790dd7378a4941a4dea6ec06aa84298016c37efd64213a3f51a49` |
| `spi_ctrl_m1.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `5a10b2861459e492bfed7399dad6904f6684b4dbeac32c565b5d3ea83be29cfd` |
| `spi_target_m1.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `647948646a2b767b99aa8c299504dce423e256c5be785fa9b823035c82676315` |
| `spi_ctrl_m2.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `10a4929d3e65a596bab4f2b19f1449ef0d7dbab2d48f0b09321f11f2749db329` |
| `spi_target_m2.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `1cd9a70b140509402ec8184689dbc1e93b2455b9f8d681f63bb8438ebadde528` |
| `spi_ctrl_m3.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `b8b0b37f3668396271b544d414d3f51373489e9df2e30585651a3dbd787f6b97` |
| `spi_target_m3.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `08deff77e61bed03341239f99e5ec9354866ec8f1db2cdbe3810c031cc06c2bc` |
| `i2c_write_100k.img` | 13 | 40 MHz | SCL 0, SDA 1 | `e8659452b6b2aa653caec4032afa8908eb494118b4824facd41e0a0104101a64` |
| `i2c_read_100k.img` | 22 | 40 MHz | SCL 0, SDA 1 | `4d1afc2cca2e290d2cf8c5ace59fe15745c08ef555ae0dc6222c67b0141c2291` |
| `i2c_write_400k.img` | 13 | 40 MHz | SCL 0, SDA 1 | `d8c6fa67efebe94bd662beffbb4268d3422b191b1059b72eb94fcdf6af4b8139` |
| `i2c_read_400k.img` | 22 | 40 MHz | SCL 0, SDA 1 | `320323f1913b2432a540618907e97e697b1b06feb93b6ffcce42dc5b74febc93` |
| `i2c_target.img` | 17 | 40 MHz | SCL 0, SDA 1 | `4b858442811cced78438353ea2940607090a9edea0000bf26d48a279df757e04` |
| `can_tx_500k.img` | 7 | 40 MHz | CAN 0 | `25a224e364b432f58d02b13fb050093a2a9d79ab8f420a9784578b8129b1395d` |
| `can_rx_500k.img` | 8 | 40 MHz | CAN 0 | `50917a629d51328a14882b9512340de95b1b0964bd39c8a3d721db5d855638f3` |
| `can_uart.img` | 12 | 40 MHz | CAN 0, UART TX 1 | `563d623dcf95822db8caffeaf76c15d78ce659e26a8efc6f4e5e81ea14cca304` |
| `usb_ls_tx.img` | 5 | 40 MHz | D- 0, D+ 1 | `b60b8142d9e787be194d315a3c89cf48d9741c8878ef2eb703da5937df53f047` |
| `usb_ls_rx.img` | 5 | 40 MHz | D- 0, D+ 1 | `b7384a1689ea7c95009e5ec4d47869951283cfa6437457b667fb5b8fb5345aa3` |
| `jtag_host.img` | 19 | 40 MHz | TCK 0, TMS 1, TDI 2, TDO 3 | `1a38c0bacc385e2bfd4c460cf38360f9233aacedd0f4c43af800815ef093624e` |
| `swd_host.img` | 49 | 40 MHz | SWCLK 0, SWDIO 1 | `53960673b14158e703806933b8da30adab1880f955fc36e54595b02ff354cc40` |
| `i2c_ctrl_check.img` | 19 | 40 MHz | SCL 0, SDA 1; two contexts | `6421d28aac9fea8ae240747b59a02debcb8dec8b10cacac24af22a2cb4fcdb37` |
| `spi_ctrl_check.img` | 6 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3; two contexts | `253d620b748217d0a023702f3e08ac95798d350c870a8150199bb7a141f96de4` |
| `i2c_eeprom_check.img` | 17 | 40 MHz | SCL 0, SDA 1; two contexts | `23fed97e67e15fc65f95da701fd3f648f0c105cac28138ea19b7938136eaa4c5` |
| `i2c_sensor_check.img` | 18 | 40 MHz | SCL 0, SDA 1; two contexts | `159e295a13d48c82cbfadc31270fa54b82333d2928f16f1c55bb9a4c3611f61f` |
