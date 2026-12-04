# XiaoZhi S3 Dual-Mic

KiCad 10 design snapshot for a 2-layer ESP32-S3-WROOM-1 board: dual I2S mic headers, MAX98357A speaker amp, ST7789 header, USB Type-C, TP4056, and AP2112K-3.3.

This directory is independent of the V1–V5 family plan in the repository root. It is an engineering snapshot, **not a fabrication release**.

## Snapshots

Schematic:

![Schematic](images/schematic.png)

PCB, front copper, soldermask, silkscreen, and outline:

![PCB top](images/pcb-top.png)

3D front view:

![PCB 3D](images/pcb-3d.png)

## Files

| File | Role |
|------|------|
| `xiaozhi_s3_dualmic.kicad_pro` | KiCad project |
| `xiaozhi_s3_dualmic.kicad_sch` | Schematic |
| `xiaozhi_s3_dualmic.kicad_pcb` | PCB |

Open the `.kicad_pro` in KiCad 10.

## Status

Last local DRC after routing and a solid GND pour: 0 errors, 0 unconnected items.

Still not fabrication-ready:

- USB Type-C and `SW2` sit on or past the board edge. Move them inboard before ordering boards.
- `+5V`, `USB_D-`, and `LCD_RES` have 0.15 mm neck-downs at the USB receptacle. The Power net class target is 0.4 mm.
- `SW1` / `SW2` still use a local 4-pad tact footprint, not `Button_Switch_SMD:SW_SPST_PTS645Sx43SMTR92`.
- No Gerbers, BOM, or assembly drawing are published here.
