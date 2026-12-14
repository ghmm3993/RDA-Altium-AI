# RDA multi-sensor board — requirements draft

Status: draft for engineering review. This is not yet a fabrication-ready specification.

## Confirmed project direction
- Product family: RDA magnetometer scanner.
- Sensor IC/module family: RM3100CB.
- Sensor count in the latest discussed concept: 6.
- Main controller direction: ESP32-S3.
- Sensor communication: SPI.
- Sensor logic/supply target: 3.3 V.
- No dedicated DRDY wire planned; firmware should use the RM3100 status register polling approach.
- Windows design environment: Altium Designer 25.

## Important unresolved items — do not guess
1. Exact ESP32-S3 module/board part number and footprint.
2. Exact RM3100CB package/footprint and source/manufacturer.
3. Board dimensions, shape, thickness, copper weight, and layer count.
4. Six sensor coordinates, orientation, and mechanical keep-out zones.
5. SPI topology, chip-select GPIO assignments, and connector pinout.
6. Battery chemistry, capacity, charging method, protection, and power architecture.
7. Whether the 3.3 V rail is generated on this PCB or supplied externally.
8. USB, programming, reset, boot, debug, and battery-monitoring requirements.
9. External connectors, cable type, and enclosure mounting.
10. Required operating temperature and environmental protection.
11. Manufacturing constraints and preferred PCB supplier capabilities.

## Engineering cautions
- Do not place a 10 kΩ resistor in series with a sensor power rail without a verified circuit rationale. The earlier note mentioning “10k → ferrite bead → 100 nF” is ambiguous and must be clarified; it may have meant 10 Ω or a different filter arrangement.
- Each sensor supply filter must be checked against the RM3100 datasheet, expected current, ferrite impedance, and regulator stability.
- Keep switching regulators, ESP32 antenna, and high-current paths away from magnetometer sensing elements where practical. Mechanical and magnetic compatibility must be reviewed.
- Do not finalize sensor spacing or board outline until the mechanical tube/enclosure dimensions are confirmed.
- Verify every pin against the exact vendor datasheets before schematic capture.

## Design workflow gates
1. Approve this requirements draft.
2. Freeze exact component orderable part numbers and footprints.
3. Produce schematic and run electrical-rule checks.
4. Review power integrity, SPI topology, grounding, and magnetic-noise sources.
5. Create PCB placement and routing.
6. Run DRC and review clearances, return paths, and manufacturability.
7. Generate manufacturing outputs only after explicit owner approval.
