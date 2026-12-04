# V1 GPIO comparison

Date: 2026-12-04. Firmware tree: `/home/john/workplace/ESP32-Local-AI-Chatbot`.

## Result

There is **no ESP32-S3-DevKitC-1 board target** in that firmware. The V1 candidate nets stay as drawn. They are not firmware-confirmed.

## V1 candidate nets

| Net | GPIO | DevKit header |
|-----|------|----------------|
| MIC_WS | 4 | J1-4 |
| MIC_BCLK | 5 | J1-5 |
| MIC_DIN | 6 | J1-6 |
| AMP_DIN | 7 | J1-7 |
| AMP_BCLK | 15 | J1-8 |
| AMP_LRCLK | 16 | J1-9 |
| I2C_SCL | 42 | J3-6 |
| I2C_SDA | 41 | J3-7 |
| BTN_VOL_UP_N | 40 | J3-8 |
| BTN_VOL_DOWN_N | 39 | J3-9 |
| BTN_WAKE_N | 21 | J3-18 |

GPIO0 is a boot strap. The CrowPanel board file explicitly says not to use GPIO0 as a button.

## Firmware pins that exist today

These are other products. Do not copy them onto the V1 carrier.

| Board file | Clocks | Data | Notes |
|------------|--------|------|-------|
| `src/boards/crowpanel7_audio.h` | BCLK GPIO42, WS GPIO18 | DOUT GPIO17, DIN GPIO38 | Shared mic/speaker clocks |
| `src/boards/box_audio.h` | SCLK 14 or 17, LRCK 13 or 45 | DIN 12 or 16, DOUT 45 or 15 | Two BOX variants, plus MCLK |
| M5 boards | owned by M5Unified | not a DevKit header map | Do not install a second I2S driver |

## Clock decision, 2026-12-04

The firmware I2S driver uses one controller, so mic and speaker clocks cannot be separate nets. The carrier now ties amplifier BCLK/LRCLK to `MIC_BCLK` (GPIO5) and `MIC_WS` (GPIO4). DIN stays GPIO6. DOUT stays GPIO7.

A pin header, not a build env, is at `ESP32-Local-AI-Chatbot/src/boards/devkitc1_pins.h`. It is not selected by PlatformIO. OLED init is not written, so this is not a flashable target yet.

## Do not do yet

- Do not retarget V1 to CrowPanel or BOX pins.
- Do not treat the current schematic as firmware-signed-off.
- Next firmware step is a new `devkitc1` board file, reviewed against this table, before the nets are frozen.
