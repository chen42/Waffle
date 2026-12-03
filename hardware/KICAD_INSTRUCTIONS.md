# KiCad Instructions for the 6-Column PCB Modification

This guide documents the outer-column addition made to `hardware/walarc_left/` and `hardware/walarc_right/`, and lists the manual steps to complete in KiCad 10 before ordering PCBs.

## Summary of Automated Changes

Four Kailh Choc PG1350 switches (`SW26` to `SW29`) were added to the outer edge of each half in both the schematic (`.kicad_sch`) and PCB (`.kicad_pcb`):

- **Horizontal pitch**: 19.05 mm outside the existing outer column (`C0`).
  - Left half: `X = 60.55 mm` (`C0` is at `79.60 mm`).
  - Right half: `X = 189.35262 mm` (`C0` is at `170.30262 mm`).
- **Vertical stagger**: 1.0 mm lower (`+1.0 mm` in KiCad Y) than `C0`.
  - Both halves: `Y = 66.6875, 85.7375, 104.7875, 123.8375 mm`.
- **Board outline and GND pour**: `Edge.Cuts` and the top-level copper zone polygon were extended outward by 19.05 mm on each half (total PCB width increased from 114.75 mm to 133.80 mm).
- **UUID linkage**: Each new switch symbol UUID in `.kicad_sch` matches the footprint `(path "/<uuid>")` in `.kicad_pcb`.

## MCU Pin Assignments (`U4`, Holyiot 20046 / nRF5340)

Because all outer castellated pads on `U4` were already assigned, 4 free inner pads per half were wired directly to the new switches and converted to through-hole pads (`0.85 x 1.2 mm`, `0.6 mm` drill) for hand-soldering from the back side. Each selected pad was verified to be clear of existing `F.Cu` and `B.Cu` tracks.

| Switch | Row | Net | Left `U4` Pad (GPIO) | Right `U4` Pad (GPIO) |
| :--- | :---: | :--- | :--- | :--- |
| `SW26` | 0 | `SW_R0C5` | Pad 51 (`P1.01`) | Pad 47 (`P0.22`) |
| `SW27` | 1 | `SW_R1C5` | Pad 52 (`P0.04` / AIN0) | Pad 51 (`P1.01`) |
| `SW28` | 2 | `SW_R2C5` | Pad 54 (`P0.07` / AIN3) | Pad 54 (`P0.07` / AIN3) |
| `SW29` | 3 | `SW_R3C5` | Pad 55 (`P1.02`) | Pad 55 (`P1.02`) |

Pad `"1"` of each new switch is connected to `GND`; pad `"2"` is connected to its `SW_R{r}C5` net.

## Required Manual Steps in KiCad 10

Repeat the steps below for both `hardware/walarc_left/walarc_left.kicad_pro` and `hardware/walarc_right/walarc_right.kicad_pro`:

1. **Initialize the KiCad asset submodule (if not already present)**:
   ```bash
   git submodule update --init hardware/kicad_assets
   ```
2. **Verify the schematic (ERC)**:
   - Open the `.kicad_sch` file in KiCad 10 Schematic Editor.
   - Confirm `SW26` to `SW29` appear to the left of `SW1` to `SW16` and that the 4 `SW_R{0..3}C5` global labels attach cleanly to the assigned `U4` pins.
   - Run **Inspect -> Electrical Rules Checker (ERC)** and confirm there are no new errors.
3. **Sync schematic to PCB**:
   - Open the `.kicad_pcb` file in KiCad 10 PCB Editor.
   - Run **Tools -> Update PCB from Schematic (F8)** (with *Re-link footprints to schematic symbols based on their reference designators* unchecked) to verify KiCad reports zero unexpected footprint removals or net mismatches.
4. **Route the 4 new switch traces**:
   - Route `SW_R0C5`, `SW_R1C5`, `SW_R2C5`, and `SW_R3C5` from pad `"2"` of `SW26` to `SW29` to the corresponding through-hole inner pads on `U4`.
   - Pad `"1"` of each new switch connects to the `GND` copper pour once zones are refilled (add stitching vias if needed).
   - If you also want the PCB outline itself to match the contoured case shape in `hardware/case/`, trim the unused top-outer and bottom-middle `Edge.Cuts` corners after routing and verify clearance to all tracks and mounting holes.
5. **Refill copper zones**:
   - Press `B` (**Edit -> Fill All Zones**) so the `GND` pour extends into the new 19.05 mm outer strip.
6. **Run Design Rules Checker (DRC)**:
   - Run **Inspect -> Design Rules Checker (DRC)**.
   - Check clearance around the 4 converted through-hole pads on `U4` (`0.85 x 1.2 mm`, `0.6 mm` drill) and all newly routed tracks.
7. **Export fabrication files**:
   - Regenerate Gerbers, drill files, BOM, and placement files (`production/*.zip`) using the JLCPCB Fabrication Toolkit or **File -> Fabrication Outputs**.
8. **Update firmware pinouts**:
   - Add the 4 new GPIOs per half (`P1.01`, `P0.04`, `P0.07`, `P1.02` on left; `P0.22`, `P1.01`, `P0.07`, `P1.02` on right) to your RMK or ZMK keymap and matrix/direct-pin definitions.
