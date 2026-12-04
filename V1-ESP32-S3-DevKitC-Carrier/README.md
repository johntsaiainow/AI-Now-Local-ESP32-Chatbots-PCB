# AI-Now V1 — ESP32-S3-DevKitC-1 carrier

New KiCad project. Not the `xiaozhi_s3_dualmic` board, and not a fabrication release.

Open `AI-Now-V1.kicad_pro` in KiCad 10.

## What is placed

- `J1`: socket for Espressif DevKit header J1 (3V3 side), 1×22.
- `J2`: socket for Espressif DevKit header J3, 1×22. Reference is `J2` because KiCad assigned the next connector number; the value is `DevKit_J3`.
- `J3` microphone header, `J4` OLED header, `J5` speaker header.
- `U1` MAX98357A breakout symbol.
- `SW1` volume up, `SW2` volume down, `SW3` wake/BOOT.

Candidate nets already labeled on the DevKit sockets, from the V1 spec and the Espressif v1.1 header table (chiptron/Espressif, not yet checked on a physical board):

| Net | DevKit pin | GPIO |
|-----|------------|------|
| MIC_WS | J1-4 | GPIO4 |
| MIC_BCLK | J1-5 | GPIO5 |
| MIC_DIN | J1-6 | GPIO6 |
| AMP_DIN | J1-7 | GPIO7 |
| AMP_BCLK | J1-8 | GPIO15 |
| AMP_LRCLK | J1-9 | GPIO16 |
| I2C_SCL | J3-6 | GPIO42 |
| I2C_SDA | J3-7 | GPIO41 |
| BTN_VOL_UP_N | J3-8 | GPIO40 |
| BTN_VOL_DOWN_N | J3-9 | GPIO39 |
| BTN_WAKE_N | J3-14 | GPIO0 |

GPIO0 is a boot strap. Do not treat wake-on-GPIO0 as released.

## Not done

- Peripheral pins are not wired to those labels yet.
- No PCB placement, routing, Gerbers, or measured power budget.
- Header row spacing 22.86 mm is from the Espressif footprint reference and still needs a physical check.
