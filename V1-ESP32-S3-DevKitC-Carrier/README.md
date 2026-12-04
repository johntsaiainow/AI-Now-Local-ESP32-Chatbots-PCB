# AI-Now V1 — ESP32-S3-DevKitC-1 carrier

**Fabrication hold — module footprints, mechanical fit and power remain unverified.** Shared clocks use only GPIO5 and GPIO4; GPIO15 and GPIO16 are disconnected.

New KiCad project. Not the `xiaozhi_s3_dualmic` board, and not a fabrication release.

Open `AI-Now-V1.kicad_pro` in KiCad 10.

## Snapshots

![Schematic](images/schematic.png)

![PCB top](images/pcb-top.png)

![PCB 3D](images/pcb-3d.png)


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
| NC | J1-8 | GPIO15 |
| NC | J1-9 | GPIO16 |
| I2C_SCL | J3-6 | GPIO42 |
| I2C_SDA | J3-7 | GPIO41 |
| BTN_VOL_UP_N | J3-8 | GPIO40 |
| BTN_VOL_DOWN_N | J3-9 | GPIO39 |
| BTN_WAKE_N | J3-18 | GPIO21 |

GPIO0 is left unconnected. Wake is GPIO21, not a boot strap.

## Wired in this pass

Global power labels and local signal labels join the DevKit sockets to the peripherals. Unused DevKit pins have no-connect flags. ERC errors are cleared; three warnings remain (`EN` and `+5V` are single-pin, and the amplifier symbol is off the 1.27 mm grid). This is still a candidate netlist, not a checked module pinout.

- `J3` mic header: 1 `+3V3`, 2 `GND`, 3 `MIC_WS`, 4 `MIC_BCLK`, 5 `MIC_DIN`, 6 `GND` (L/R held low). Confirm against the actual mic breakout before ordering.
- `J4` OLED: 1 `+3V3`, 2 `GND`, 3 `I2C_SDA`, 4 `I2C_SCL`. `R1`/`R2` are 4.7 kΩ pull-ups. Remove them if the display module already has pull-ups.
- `U1` MAX98357A: DIN is GPIO7. BCLK and LRCLK are shared with the microphone (`MIC_BCLK` GPIO5, `MIC_WS` GPIO4) because the firmware I2S driver has one clock pair. `SD_MODE` is strapped to `+3V3`, `GAIN` is open, `OUTP`/`OUTN` go to `J5`. `SPK-` is not grounded.
- `C1`/`C2` are 100 nF on `+3V3`.
- Buttons are active-low to `GND`. Wake is GPIO21, not GPIO0.

## PCB placement

Board outline is 90 × 85 mm. `J1` and `J2` are 1×22 sockets, pin 1 at the same end, row spacing **22.86 mm**. That number is the Espressif footprint reference, not a measurement of a board in hand.

`U1` is placed as a 1×9 2.54 mm header, not a MAX98357A module. The selected module is [Adafruit PID 3006](https://www.adafruit.com/product/3006). The approved design connects the speaker directly to the module terminal and removes carrier J5. Neither change has been implemented in CAD yet. Match the purchased revision against the [vendor board files](https://github.com/adafruit/Adafruit-MAX98357-I2S-Amp-Breakout/tree/c7cf21b) before replacing the temporary footprint. Signal nets between the placed parts were autorouted. KiCad DRC after the GND refill is the check recorded in the commit message.


## Not done

- Antenna keepout is a provisional box past pin 22, between the sockets. It is not a measured Espressif keepout.
- Test points `TP1`–`TP4` are on both the schematic and the PCB. `+5V` is the DevKit USB rail, not a carrier supply.
- DRC is clean for the placed nets, but this is not a fabrication release.
- `U1` footprint is a placeholder header.
- GPIO comparison is in `docs/GPIO-Mapping.md`. Firmware has no DevKitC-1 target, so the candidate nets were not changed.
- Physical DevKit check still required.
- Power budget is not measured.
- No Gerbers.
