# V1 power budget and bench gates (not measured)

U1 and peripherals share the DevKit 3.3 V rail. Do not assume the regulator's headline current is available at the sockets. Identify the exact DevKit PCB revision, regulator, thermal limits, USB source/cable and speaker impedance first.

## Reference regulator and physical identification

Espressif's [DevKitC-1 V1.1 schematic, 2022-11-30](https://dl.espressif.com/dl/schematics/SCH_ESP32-S3-DevKitC-1_V1.1_20221130.pdf) identifies **U2 = SGM2212-3.3XKC3G/TR** (reference PDF SHA-256 `f116b5d9f1fdce126e9a63d8450388eb11295d8322d831502fbc9729442b72e4`). N16R8 identifies the module memory configuration, not the regulator or carrier revision. Photograph the actual board revision and U2 top marking before applying this reference. Regulator package thermal data and board-specific derating have not been verified.

At an assumed 5.0 V regulator input, the amplifier load estimates below alone add about **0.41 W (8 Ω)** or **0.82 W (4 Ω)** of regulator dissipation, before radio or other loads. Use measured voltage at regulator input rather than nominal USB voltage for the final calculation. This is a thermal screening figure, not a junction-temperature prediction.

## Screening calculation

For a resistive load and an ideal full-swing differential sine, Pout = 3.3²/(2R). Assuming 85% amplifier efficiency for illustration, Iamp = Pout/(0.85 × 3.3). These are continuous-tone scenarios, not a measured output rating, transient bound or guaranteed efficiency.

| Load | Ideal sine power | Estimated amplifier rail current alone |
|---|---:|---:|
| 8 Ω | 0.68 W | 243 mA |
| 4 Ω | 1.36 W | 485 mA |

Budget total = amplifier + DevKit (including radio and PSRAM) + mic + OLED + pull-ups. Both 4.7 kΩ I²C lines low add ~1.4 mA. Record worst-case peripheral currents from the selected modules. For a linear regulator estimate heat as (Vin − 3.3) × total rail current: even 500 mA at 5 V input implies ~0.85 W. Compare with the actual board's thermally derated limit and source rating. Budget remains OPEN. Start with 8 Ω at low volume; do not authorize 4 Ω from this calculation.

## Staged bench record

1. Unpowered: verify socket orientation, module pin 1, speaker polarity and terminal access. Inspect solder and check rails for persistent low resistance. Disconnect speaker and optional modules. Use one supply path only; TP4 is a probe point, not an input.
2. Characterize DevKit alone, then on carrier. Monitor USB input current and scope TP1 (+3V3) relative to TP2 (GND) with a short probe ground. Confirm TP4 (+5V) and TP3 (EN); stop on unexpected current, droop or heat.
3. With power off between changes, add mic, OLED, then amplifier. Record idle and Wi-Fi TX current and rail minima at each stage. First audio: rated 8 Ω load across X1 only. Neither speaker terminal is ground; use a differential probe for output measurements.
4. Ramp to intended maximum volume while streaming over Wi-Fi. Log minimum 3V3 at DevKit and amplifier, peak and average current (identify measurement point), regulator case temperature, ambient and test duration; watch for resets, clipping and thermal shutdown. A USB meter alone cannot resolve 3.3 V rail transients.
5. Pass only when voltage stays within every fitted device's operating range and current/temperature stay within verified derated limits with documented margin at worst intended load and ambient. If not, limit output or redesign amplifier supply and retest; never parallel regulator outputs. Do not infer bench results from DRC.

| Configuration / volume / load | Rail min | Current peak / avg / point | Ambient / regulator temp / duration | Reset or clipping | Result |
|---|---|---|---|---|---|
| Not yet tested | — | — | — | — | OPEN |
