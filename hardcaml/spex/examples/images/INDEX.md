# Spec images

Built by `scripts/build_images.py` from `src/images.ml`; do not edit by hand. An image holds the
spec only. An image marked "two contexts" holds two specs that run on alternate clocks, 20 MHz each. Load it and set the chip up with `host/spex_setup.py`: `spex_setup.load(chip, name)`.
Tested in simulation only.

| Image | Locations | Clock | Pins (`uio`) | SHA-256 |
|---|---|---|---|---|
| `uart_tx.img` | 3 | 40 MHz | TX 0 | `b58fdfb7b8dd5cbdf2207757809af60308bcb08b7c1df12f02739d3f333a8ede` |
| `timeout.img` | 2 | 40 MHz | in 3 | `0d6ec29e508e9c62831e5419997f7c2c7381555d9cf15c82d59d62dff25c779b` |
| `keep.img` | 2 | 40 MHz | in 1, 3 | `df9f3d1b74e3695b4c1d87a93e7a856c42a598a361103b8ab14f038d2811f5a7` |
| `quadrature.img` | 5 | 40 MHz | A 0, B 1, Z 2 | `56c2857f1d31060a15fad97ef5ee40f88da79589abd0fdaaec0ee7c7a42f6a18` |
| `modbus_rx.img` | 10 | 40 MHz | RX 0 | `c4c1b8787dd45b0ce339bd076abc2b87c49a0620442e7535e7c3a945cd3eb579` |
| `qspi_read.img` | 20 | 40 MHz | CS 0, SCK 1, IO0-3 4-7 | `2f2242298b50b3914fa6353ee5ab46ecbacd2e0a42e0702d5c48a59351ec02fe` |
| `smbus.img` | 12 | 40 MHz | SCL 0, SDA 1 | `089dc4ba5b8621fbf4fc4c4e27c559cd437b386f43a331c39c9b7b44fe242eaa` |
| `dht22.img` | 29 | 40 MHz | DATA 0 | `bca3236d4e3e048d245fd232b6b4c0c8c516960a7dcbf895d3025f0cec61bc26` |
| `lpc_monitor.img` | 29 | 40 MHz | LCLK 0, LFRAME 1, LAD0-3 4-7 | `76fa25796febf58bf850624364151ea6c90f167dda597ea588033281990477d2` |
| `a429_monitor.img` | 33 | 40 MHz | A 0, B 1 | `cecb81001c1982fb0c90af3a5786ae5429bb1dfa731e615ad517c074d7498b88` |
| `cec_monitor.img` | 17 | 40 MHz | CEC 0 | `bd7832a4e397ef5d320b1a6284d975aa614115b6be39f2a6dda415192dca6fb6` |
| `eth10_tx.img` | 5 | 40 MHz | TD+ 0, TD- 1 | `ad3d636f75e69afd7ae1532bbd3495bdf50e9e9f2105aabe155cc7d16f0f2063` |
| `eth10_rx.img` | 3 | 40 MHz | RD 2 | `c01c31ae66db17fa5ddcf8ef02b1006b5d0bca4a970f980c234b838deb741af7` |
| `eth10_rx_v2.img` | 4 | 40 MHz | RD 2 | `7715e5dc5fa2cfc5289e94f4959929ce8d1745ba52eff3dc8988b14ffc50901a` |
| `spi_lane.img` | 5 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `e7cf72a8ce91b416b899469c3d46c0dda06b2312cafa4977d53ff739ecf298a7` |
| `i2c_eeprom.img` | 11 | 40 MHz | SCL 0, SDA 1 | `35bfcb5fab8711d00b4ccb3d54a3ef41201230e3458854b0d120788f416d760c` |
| `i2c_sensor.img` | 12 | 40 MHz | SCL 0, SDA 1 | `2cf6afa90aae7f0f6431d948c8d366d2828655d0e123b4ae1a6f8018459e0b9a` |
| `spi_flash.img` | 12 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `5de927804368adcef46255baf249a69161593027aba1ce12aff228687505a192` |
| `onewire_sensor.img` | 16 | 40 MHz | DQ 0 | `9d5b0a3c96471e7a9e2b525880ff5953678595db82aba1e87ba642a520345c35` |
| `margin_uart.img` | 7 | 40 MHz | TX 0, RX 1 | `1096e7cf9647f965b835ce95457679efb5b372c51c55c229e5887cb144d1167f` |
| `margin_i2c.img` | 16 | 40 MHz | SCL 0, SDA 1 | `84699f72f2d4583bac3556aa10203b6054669b8591303f5671e56197eb778e29` |
| `margin_onewire.img` | 7 | 40 MHz | DQ 0 | `c3ae95e88b532f9c6ea40e21c62599ea3e3e92e84b0cae3974685e1746d0b427` |
| `capture.img` | 1 | 40 MHz | watches 0-7 | `2f098a2f640e2d7a51d0b23fcb3610120f2dcf3b5637f42dd201c50c0bfed3c1` |
| `uart_tx_115200.img` | 3 | 40 MHz | TX 0 | `7601b13ef0f3d0578891d0e6d1e77155f7ac78cf883ed5921918c709c1f2a568` |
| `uart_rx_115200.img` | 3 | 40 MHz | RX 1 | `57a09dc315cb55db8b5fcf7be6a0a4359690646264a0ac7a495fc210e6efe5ab` |
| `spi_ctrl_m0.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `e1fbd6ebef80f479c47282b7d08284c57cbd6af746b2400212938d2f160cc311` |
| `spi_target_m0.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `4f0bcb9496f671b52424deddcc5052b4ad6f3f4ed4ce9563242dc95bb706eea8` |
| `spi_ctrl_m1.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `e676124184bf6cec65a057e4d09aa66aebe5ff6d8581d17f085ec26d5c240f5d` |
| `spi_target_m1.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `fa95bdc0879cf9a42a5542e802c2064665321431cad8535a3c80d753693c864b` |
| `spi_ctrl_m2.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `06d3267a4a1285ec42f7ff5681b44dd84bbe6e3d09987b20356fc564c36cbf04` |
| `spi_target_m2.img` | 4 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `ffc1667fe2f3c4c4c3797c3704bc356ecfe9d40c068e4808e2e4de05079b0c0b` |
| `spi_ctrl_m3.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `25be2f45652a458c4500c5e3661797f54180ac7bf0ba4d866ca0adaf1ae1d57b` |
| `spi_target_m3.img` | 3 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3 | `4749a08a2c15b21f6787793bcfd0af55e9b1ec3635a7c37c3509b1668fb06d97` |
| `i2c_write_100k.img` | 13 | 40 MHz | SCL 0, SDA 1 | `f2bfc97f9d872b810e1d33f3a93c7babee6810b87a00ea8dcfd150cd8a7fef52` |
| `i2c_read_100k.img` | 22 | 40 MHz | SCL 0, SDA 1 | `cc2b6010cd38213f52cb5b6d2276bb6392f688714b9d1b68945d59e4cdc636c6` |
| `i2c_write_400k.img` | 13 | 40 MHz | SCL 0, SDA 1 | `ad78289496ad04a49753ee453c671c40ea18fa7d4d698ac882c97ce5ec4edd79` |
| `i2c_read_400k.img` | 22 | 40 MHz | SCL 0, SDA 1 | `2c7ac07f6e0af45299b3041df83dd523151cf4eadc927772f1fb02f1949b538a` |
| `i2c_target.img` | 17 | 40 MHz | SCL 0, SDA 1 | `ff5908fb983d53d452979abdd26fb51e1d8c197bd146847357bcf99211972614` |
| `can_tx_500k.img` | 7 | 40 MHz | CAN 0 | `f266bcb324f6058082771a201ae387403ec3d6506159043c83acccc751ad6449` |
| `can_rx_500k.img` | 8 | 40 MHz | CAN 0 | `7d17a68041e1557ef961523710c167f6bce4ee51cd5a0c8dbbb125df2611017f` |
| `can_uart.img` | 12 | 40 MHz | CAN 0, UART TX 1 | `2b0ff07e3f28787626ec05caa71b3727d6b5ff5619a460ce9c201bf816512d09` |
| `usb_ls_tx.img` | 5 | 40 MHz | D- 0, D+ 1 | `150c2efa6eb1aa7aa7f079f4981f2498c2e80fc9ee111e82dccb1ab824a34b56` |
| `usb_ls_rx.img` | 5 | 40 MHz | D- 0, D+ 1 | `cf8291028416f5b9ecd8413cc949d418482dfa6844cae8f6f390db771337e9a4` |
| `jtag_host.img` | 19 | 40 MHz | TCK 0, TMS 1, TDI 2, TDO 3 | `9531847e4d8cf1f9974294a6b33e2b71fcce468dbab3ed144775e151dccc1538` |
| `swd_host.img` | 49 | 40 MHz | SWCLK 0, SWDIO 1 | `c69524e83e0a691934f72a8e6c54cecb27d746b9f9bb01ccaa4672f1bb0b038e` |
| `i2c_ctrl_check.img` | 21 | 40 MHz | SCL 0, SDA 1; two contexts | `2a34c4c29d7f3e047feb078f88724d0068a46c1b8e40fb70a9f86b6a0bf7c882` |
| `spi_ctrl_check.img` | 6 | 40 MHz | CS 0, SCK 1, MOSI 2, MISO 3; two contexts | `ebed6a14f8ff2d06050446b031dceafa36bdae4596408a5b0485de05d7e016bd` |
| `i2c_eeprom_check.img` | 19 | 40 MHz | SCL 0, SDA 1; two contexts | `cbf6aa9cdf83d5f3aaed291eb257658637ffdf16da1221d9a9638701cd5d8296` |
| `i2c_sensor_check.img` | 20 | 40 MHz | SCL 0, SDA 1; two contexts | `7f27616474efc16c1c3e0589f10c3940697b6a515d67c404c425c21677959f32` |
