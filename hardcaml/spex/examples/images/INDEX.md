# Spec images

Built by `scripts/build_images.py` from `src/images.ml`; do not edit by hand. An image holds the
spec only. Load it and set the chip up with `host/spex_setup.py`: `spex_setup.load(chip, name)`.
Tested in simulation only.

| Image | Locations | Clock | Pins (`uio`) | SHA-256 |
|---|---|---|---|---|
| `uart_tx.img` | 3 | 40 MHz | TX 0 | `a6e261f594e2706d22d0c304de070798e3bdb51b12f5383351abf36cccafbced` |
| `timeout.img` | 2 | 40 MHz | in 3 | `4a575011c2d879396b5aa8b654c3e8ab73a466bfb2056ce1fee8831bc8277a2a` |
| `keep.img` | 2 | 40 MHz | in 1, 3 | `94d26cf17cc15d4304a4c718ee4f4b321b20a4c8caa21ef3e89ba0080df25a90` |
| `quadrature.img` | 5 | 40 MHz | A 0, B 1, Z 2 | `d7d3004f4711c323abce56a208b46ad05b5191b74741724e79e278278c7b8a18` |
| `modbus_rx.img` | 10 | 40 MHz | RX 0 | `9db3941d27841e75324a60efea2aea84bf2533abc575e14d0261f77fb4bc11b1` |
| `qspi_read.img` | 20 | 40 MHz | CS 0, SCK 1, IO0-3 4-7 | `ddcf6073cd516b34c1a91b14807e701564262ef277f3b949dae56fa81725c245` |
| `smbus.img` | 12 | 40 MHz | SCL 0, SDA 1 | `56f2059588785c68c6ff83b879b552a0f1732ec955a91ac122a4c85d38cb833f` |
| `dht22.img` | 29 | 40 MHz | DATA 0 | `05548cb40df84bbd0d5076dd7563f4067e5f1765a9a2e557595d0bddc10c4a48` |
| `lpc_monitor.img` | 29 | 40 MHz | LCLK 0, LFRAME 1, LAD0-3 4-7 | `1a8da24a04cc5f5db6d61e84a395a32468faacf096af86df7a1e1fc85a9a66df` |
| `a429_monitor.img` | 33 | 40 MHz | A 0, B 1 | `790c2be8d2110fde35a9a8ccf5d51a259128abd6bb18fd83e7424e532f1bbf4a` |
| `cec_monitor.img` | 17 | 40 MHz | CEC 0 | `6b1107ad391d3fe7e93feb2c7d2d582c402ad0a511a594502f532dd200682747` |
| `eth10_tx.img` | 5 | 40 MHz | TD+ 0, TD- 1 | `fa49702494d1eff32800ad14d9e921d5a52a457b994072a3640a99dbb37e4728` |
| `eth10_rx.img` | 3 | 40 MHz | RD 2 | `675611a09a5544611daf2eb53ad91c5409caae7d40f5248295f9fc7c3aa761be` |
| `eth10_rx_v2.img` | 4 | 40 MHz | RD 2 | `416d011787cc630b7eb291b5298dd736376f546c736fe7cf8a94f0a9913d8adc` |
| `spi_lane.img` | 5 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `998efaec744096a8b9c28a5f19ce8ef083e54a4fbaa9c07f9db49ede67dc2acc` |
| `i2c_eeprom.img` | 11 | 40 MHz | SCL 0, SDA 1 | `7cf3740c6fc1ebe66ca1805169f3b52332991207f378ef92bba0115f67fef3e4` |
| `i2c_sensor.img` | 12 | 40 MHz | SCL 0, SDA 1 | `5b7b7be69265d43e565db5520f6ab1f9f538aa012be0af87370f37113e45e8e3` |
| `spi_flash.img` | 12 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `40f2e25fb4de3c712d09083980a1cf1036c53812c3aca798205b6ef70b12f42b` |
| `onewire_sensor.img` | 16 | 40 MHz | DQ 0 | `5e9437214541acd89b0a580617c76468dda3a4f7e5ea4bf5293165226cb3fb8e` |
| `capture.img` | 1 | 40 MHz | watches 0-7 | `d16afe3b9b7e5e0702e1cd635e8d0b7604cd8df4f1d8368df4934bc9fb7b11cb` |
| `uart_tx_115200.img` | 3 | 40 MHz | TX 0 | `ac8833e7d858f5dce0a89c5d503d5ed0a7fff84785952fa409f9286b59db241c` |
| `uart_rx_115200.img` | 3 | 40 MHz | RX 1 | `9c5d9ba12af9a7ded1959e0b293a2a891a387b9805160a5f289998b498b9c58c` |
| `spi_ctrl_m0.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `a843f27ab5bc9bad2993258432c8b70088053b05bed101f9bdfd07cf2bde873c` |
| `spi_target_m0.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `88cb13f842d1a602cc605454c2502f4e17f8b13038696d7b171d4e3391bf092e` |
| `spi_ctrl_m1.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `f68c7f6974003d9bde3dd0442967b77a9b9c542572525bb12a6fd0885e3d8454` |
| `spi_target_m1.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `eb3004a228f4f6da23f38461a4fb7d52cf07799ab0f4784eb274c86302cff8a4` |
| `spi_ctrl_m2.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `365656a301944cbd2f80aacae8a613499c432b2ef725e452cb9aea9617cb1501` |
| `spi_target_m2.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `ab68abd13cfd2ee1bc75a386292acec11693165195d6bed2750b505322a7959a` |
| `spi_ctrl_m3.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `7e9c6b5fec5572b89b2d9935ec46f80b9fd1c1e277c6bbe6364d6d67e3f4f33d` |
| `spi_target_m3.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `8104628d428b17c94bfd6a851fe77b2f316a3795e3ff2639beba46351d285d22` |
| `i2c_write_100k.img` | 13 | 40 MHz | SCL 0, SDA 1 | `398fa6adbdee40bd9ed7e81f10bcc1ac956e289c7b3a68cfd15215e2233c58b5` |
| `i2c_read_100k.img` | 22 | 40 MHz | SCL 0, SDA 1 | `96640902fffbb902970126990d69f9eb10611cd39c69fff0419a9201794fb8c0` |
| `i2c_write_400k.img` | 13 | 40 MHz | SCL 0, SDA 1 | `c3710520e466ca4d5da0aaf42ddb89c807e6625be4a7ec67f458072031bd63c7` |
| `i2c_read_400k.img` | 22 | 40 MHz | SCL 0, SDA 1 | `1eb8d3ebce4e9474fb43abf23768182a365270e6f6e910c4fd795a0ca2cbbceb` |
| `i2c_target.img` | 17 | 40 MHz | SCL 0, SDA 1 | `d5b51e7c6d255ab5184aa2fffda20cff2c9f8292c361ff86a07c6cbe8c4f1708` |
| `can_tx_500k.img` | 7 | 40 MHz | CAN 0 | `086fbaa4c38aa043c74dcdc74cb8450c6cf53b47dc5ba77bcd2b934a333959b0` |
| `can_rx_500k.img` | 8 | 40 MHz | CAN 0 | `45468d6ae8d76925d9246b1d90fb3eda172a22560250f42ef2eccb8b2fd1581d` |
| `can_uart.img` | 12 | 40 MHz | CAN 0, UART TX 1 | `93b2f71381ab14a8615bfdf613cba55609590e68a0cb3c7cd2c0ad665cf43ba4` |
| `usb_ls_tx.img` | 5 | 40 MHz | D- 0, D+ 1 | `a1715bcdf5ac25e52bab14bd7ff134e48dcdd386722a46ad609e9b4b866a89c9` |
| `usb_ls_rx.img` | 5 | 40 MHz | D- 0, D+ 1 | `0c6d8793eb8b9edf3916e50f45fb999f0c428beebe74e603267ccf6f1f6b393c` |
| `jtag_host.img` | 19 | 40 MHz | TCK 0, TMS 1, TDI 2, TDO 3 | `8b746b438a243aa56c9d67c41e47a12d2d70b40e3da2cbd3abf2bc146d8a4a80` |
| `swd_host.img` | 49 | 40 MHz | SWCLK 0, SWDIO 1 | `85199056ca076d6ba5c1c8c95b8abdaa765547e4c4aeba4d0d74650cbe925075` |
