#!/usr/bin/env bash
# Read-only CAD preflight. Requires KiCad 10 CLI and Python 3.
set -euo pipefail
cd "$(dirname "$0")/.."
out=$(mktemp -d); trap 'rm -rf "$out"' EXIT
kicad-cli sch erc --exit-code-violations -o "$out/erc" AI-Now-V1.kicad_sch
kicad-cli pcb drc --schematic-parity --exit-code-violations -o "$out/drc" AI-Now-V1.kicad_pcb
kicad-cli sch export netlist --format kicadxml -o "$out/n.xml" AI-Now-V1.kicad_sch
kicad-cli sch export bom --exclude-dnp -o "$out/bom.csv" AI-Now-V1.kicad_sch
python3 - "$out" <<'PY'
import csv, pathlib, sys, xml.etree.ElementTree as ET
out = pathlib.Path(sys.argv[1]); root = ET.parse(out/'n.xml')
nets = {n.get('name').lstrip('/'): {(p.get('ref'), p.get('pin')) for p in n.findall('node')} for n in root.findall('.//nets/net')}
for name, expected in {'MIC_BCLK': {('J1','5'), ('J3','4'), ('U1','6')}, 'MIC_WS': {('J1','4'), ('J3','3'), ('U1','7')}, 'BTN_WAKE_N': {('J2','18'), ('SW3','1')}}.items():
    if nets.get(name) != expected: sys.exit(f'{name}: unexpected endpoints {nets.get(name)}')
with open(out/'bom.csv', newline='') as current, open('docs/Candidate-BOM.csv', newline='') as saved:
    if list(csv.reader(current)) != list(csv.reader(saved)): sys.exit('Candidate BOM is stale')
print('PASS: ERC, DRC/parity, shared clock and wake endpoints, candidate BOM. Not a fabrication release.')
PY
