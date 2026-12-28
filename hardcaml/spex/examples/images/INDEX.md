# Spec images

Built by `scripts/build_images.py` from `src/images.ml`; do not edit by hand. An image holds the
spec only. An image marked "two contexts" holds two specs that run on alternate clocks, 20 MHz each. Load it and set the chip up with `host/spex_setup.py`: `spex_setup.load(chip, name)`.
Tested in simulation only.

| Image | Locations | Clock | Pins (`uio`) | SHA-256 |
|---|---|---|---|---|
| `uart_tx.img` | 3 | 40 MHz | TX 0 | `162dd0e3197c7b091650291db65c513b166dbddc50b6ca43acd0544bec2b62e0` |
| `timeout.img` | 2 | 40 MHz | in 3 | `8ce0daadc404cd574deb832bcf182feac2963de59173d0c27ad895faa80f898f` |
| `keep.img` | 2 | 40 MHz | in 1, 3 | `de3a21be57a0f6d90a250e57a5c763c5e00fe4d72c2fbcfbb826b0a444ab9664` |
| `quadrature.img` | 5 | 40 MHz | A 0, B 1, Z 2 | `f61fff481586aa6d150e17a1019b90292ba3219d480d51baa0839f861245bce9` |
| `modbus_rx.img` | 10 | 40 MHz | RX 0 | `c37c5cef33205a0610f4d5c1ff95c4544969e560576daa518aba075e53b32d93` |
| `qspi_read.img` | 20 | 40 MHz | CS 0, SCK 1, IO0-3 4-7 | `5c8b138cc6a8cdafc053728a65ac161ef6df944312a08f78f295d30038a5aa6e` |
| `smbus.img` | 12 | 40 MHz | SCL 0, SDA 1 | `6c628231e4abdb62abe9cd5eb203bac1cb19837578d7700c34602b6a93eb09fd` |
| `dht22.img` | 29 | 40 MHz | DATA 0 | `76515b01f544cf1bb3d6e843b298088347bbaa7f482b628e6f5b0c2fa511da7f` |
| `lpc_monitor.img` | 29 | 40 MHz | LCLK 0, LFRAME 1, LAD0-3 4-7 | `01903f56e564a7e60ef9f323b49aa67c1258174aeb79e470b3f763a258c82599` |
| `a429_monitor.img` | 33 | 40 MHz | A 0, B 1 | `dd0d06c62c60126cef16d711a7d874dde461fa0afd3ae2afeaa79211d5f7c2d4` |
| `cec_monitor.img` | 17 | 40 MHz | CEC 0 | `51f0c43cd53793b9cbe2dc3b99d6cb171741e8738c70a95032e58bb03267f277` |
| `eth10_tx.img` | 5 | 40 MHz | TD+ 0, TD- 1 | `6a4e62025e84edee4a3727e67a8f35c07db057958ea7882dfb98eca5a8347828` |
| `eth10_rx.img` | 3 | 40 MHz | RD 2 | `af6e83a222433c067f402b894954b083ff1aab332dd154516632a26f7c8a302d` |
| `eth10_rx_v2.img` | 4 | 40 MHz | RD 2 | `b32a25967c4e7fd625762ffa994148da898f20c438e98babfc2770a9c622281b` |
| `spi_lane.img` | 5 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `76f6a0b5f82f1e83861111e4342c5047260c7cde5ae89459eba7737eb2b20bec` |
| `i2c_eeprom.img` | 11 | 40 MHz | SCL 0, SDA 1 | `5efd574feff11b5b2edc2981b1f0b68cf93c1354f10383c2de3798ad014cdcd9` |
| `i2c_sensor.img` | 12 | 40 MHz | SCL 0, SDA 1 | `52ea34c2c547edc845dae414702ed8f0f57e58f0fad781dc06e179e4221e7100` |
| `spi_flash.img` | 12 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `a59f88a69f2eb7fbf8e1e4b0a9b94d3a17cdf03280f7bdca09c780b508568468` |
| `onewire_sensor.img` | 16 | 40 MHz | DQ 0 | `930a6fc2a2a9b52da041018bb9df7b8fc51d9dbc97dcfd3c3bd789598e5c57fe` |
| `margin_uart.img` | 7 | 40 MHz | TX 0, RX 1 | `2fe847c8c10fb747566cf4dde4d7c2273491b4bd148bbd76c16be90871377b9e` |
| `margin_i2c.img` | 16 | 40 MHz | SCL 0, SDA 1 | `19f46fed4eee88dc80c8bbfd37ecb6a82d9f9346f8cb596d9ee8ca741dbb63c4` |
| `margin_onewire.img` | 7 | 40 MHz | DQ 0 | `d625a753eaa4d0377a0230d97a075bfa0393e091f2b7ce9a9d7c68dd630922c3` |
| `capture.img` | 1 | 40 MHz | watches 0-7 | `afc24bfc08dca7b5aee27edb32e75911179da85b51cb6eb4481d7dc53e35b0c8` |
| `uart_tx_115200.img` | 3 | 40 MHz | TX 0 | `8de22d69e157930d98d7ca0bdc0a08e887822eea6eb24802401e3c8388bbdd43` |
| `uart_rx_115200.img` | 3 | 40 MHz | RX 1 | `8537906fd456e0c1958babb36c9496828abd816d84b9aa7114b8787bd654040f` |
| `spi_ctrl_m0.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `d8b74f38c4e20db9c167f45c10b2770472a17bfa2331b7bf550e3e4c8a266f53` |
| `spi_target_m0.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `555f90026aa5ab13b8af72f22e21f31ed0f98f0514af94077dc50a5c6ac17c12` |
| `spi_ctrl_m1.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `e354dda55413aa1e842af2fcd1a8e95ce2fdbf4b3e9daeff2dc54888de20dddf` |
| `spi_target_m1.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `09752db519c806d657fcab2ea26bd271db6b28de51551fa545caa89cdd4918ae` |
| `spi_ctrl_m2.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `231a73e6369000f06434d393602cc5f5de66d917ac0b4e569a3c713b69ceaf9f` |
| `spi_target_m2.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `d9a1e22eb3c7ff3d9e52d07dce165a73971a664d8d05a2700add2411b1281918` |
| `spi_ctrl_m3.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `0788b2ce5b6e0681088b74eedef077249fbbd9bbbd7141021076ce533f2b2da8` |
| `spi_target_m3.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `7176d081b4a52a2cf8dc3d81ddb3cf12ee6e8a8fd4949505012d312615cfad5e` |
| `i2c_write_100k.img` | 13 | 40 MHz | SCL 0, SDA 1 | `0dace549f1b32bd08d29af80ad553268966a714475dd901b0f7150ec8660c24a` |
| `i2c_read_100k.img` | 22 | 40 MHz | SCL 0, SDA 1 | `726540d769ec8ad59337dcd0d5f9a33d9d6f544ff57a49ab38c5fe23d19782c1` |
| `i2c_write_400k.img` | 13 | 40 MHz | SCL 0, SDA 1 | `8b5a64aa32f6e6d5732c59f31c8414b1c249e214cd04847cda90c60b66634f66` |
| `i2c_read_400k.img` | 22 | 40 MHz | SCL 0, SDA 1 | `807e417c0a004a9a90b6d69c75f2667ec326b793f698aa6e41c0530b6c5fd8d7` |
| `i2c_target.img` | 17 | 40 MHz | SCL 0, SDA 1 | `730b72814b7f137c7282a40e59473b7271c7bbdec80f57b0522ea9e192035655` |
| `can_tx_500k.img` | 7 | 40 MHz | CAN 0 | `8ab12d17d13a527d70726174d6eac9808ff5a7c5a50d13b6641b7e10d29d601a` |
| `can_rx_500k.img` | 8 | 40 MHz | CAN 0 | `8c191d79f9ae1ea02917ae173a2953055a010226011c628174f9320265829e15` |
| `can_uart.img` | 12 | 40 MHz | CAN 0, UART TX 1 | `b217ca292b8eb1ee608b7a1d42200d71bc03b62b153e3d78153e0be3d3e041bc` |
| `usb_ls_tx.img` | 5 | 40 MHz | D- 0, D+ 1 | `ca5124e8960f77c3d948ae56360a5aeafdd71bdfb097a6f2610a0653c45bc936` |
| `usb_ls_rx.img` | 5 | 40 MHz | D- 0, D+ 1 | `95c1a416087a124999d7610dad8542618b1ce12698221f3ea4f4674474b058f8` |
| `jtag_host.img` | 19 | 40 MHz | TCK 0, TMS 1, TDI 2, TDO 3 | `682353a9daf52d15bb1c91bd0a7d89664dd999f420351c2a26a29730ad5aaba0` |
| `swd_host.img` | 49 | 40 MHz | SWCLK 0, SWDIO 1 | `a7504f189bd2377d93c0abbc7db516df90fc4cd5e2ecc1b7a58f3a3e10e5d91d` |
| `i2c_ctrl_check.img` | 21 | 40 MHz | SCL 0, SDA 1; two contexts | `a70f532daebfcdd5ff71f591e123e2fa949ade08bb243dedf8aa1a16c7e32d04` |
| `spi_ctrl_check.img` | 6 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3; two contexts | `2bb2feb6b3426bb2679cbe1f940b1512f553ace4183ad1e3cecc51e19a1f4cb7` |
| `i2c_eeprom_check.img` | 19 | 40 MHz | SCL 0, SDA 1; two contexts | `dbd1a2fe01a6e739d45e39736eaac24e41043132b460bc8cc8b35267a8679210` |
| `i2c_sensor_check.img` | 20 | 40 MHz | SCL 0, SDA 1; two contexts | `565a4a95135766bb739aeb74ba7ccae5ddfc147277373bf6af14b69403e57bc1` |
