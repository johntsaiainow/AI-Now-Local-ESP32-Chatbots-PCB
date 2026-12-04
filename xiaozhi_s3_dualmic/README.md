# XiaoZhi S3 Dual-Mic

2-layer ESP32-S3-WROOM-1 board: dual I2S mic headers, MAX98357A, ST7789 header, HRO USB Type-C, TP4056, and AP2112K-3.3.

Independent of the V1–V5 plan in the repository root. KiCad 10.0.8. DRC errors: 0. Unconnected items: 0. This is a fabrication-file package, not a board that has been built and electrically tested.

## Snapshots

![Schematic](images/schematic.png)

![PCB top](images/pcb-top.png)

![PCB 3D](images/pcb-3d.png)

## Fabrication

| Item | Value |
|------|--------|
| Outline | 80.0 × 58.15 mm, 3 mm corner radius |
| Layers | 2 |
| Thickness | 1.6 mm |
| Min track / space used | 0.15 mm at the USB receptacle; elsewhere 0.20 mm |
| Min drill | 0.30 mm via, 0.60 mm USB shell |
| Finish | HASL or ENIG; mask both sides |
| Package | [`xiaozhi_s3_dualmic-fab.zip`](xiaozhi_s3_dualmic-fab.zip) |

The zip and `fab/` contain Gerbers (F/B copper, mask, silk, paste, Edge.Cuts), Excellon PTH/NPTH drills, drill maps, centroid CSV, and schematic BOM.

The bottom edge is aligned to the USB-C mating face so a cable can enter. Do not grow that edge without moving `J1`.

## Known limits

- `+5V`, `USB_D-`, and `LCD_RES` neck to 0.15 mm beside the USB pads. A fab that requires 0.20 mm minimum will reject those segments.
- Schematic footprint field for `SW1`/`SW2` still says `SW_SPST_PTS645`, which is not in KiCad 10. The placed PCB footprint is `Panasonic_EVQPUK_EVQPUB`. Order switches from the PCB footprint, not that schematic string.
- No assembled-board test has been run.
