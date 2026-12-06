# KiCad Instructions for the 6-Column PCB Modification

This guide documents the outer-column addition made to `hardware/waffle_left/` and `hardware/waffle_right/`, and lists the manual steps to complete in KiCad 10 before ordering PCBs.

## Summary of Automated Changes

Four Kailh Choc PG1350 switches (`SW26` to `SW29`) were added to the outer edge of each half in both the schematic (`.kicad_sch`) and PCB (`.kicad_pcb`):

- **Horizontal pitch**: 19.05 mm outside the existing outer column (`C0`).
  - Left half: `X = 60.55 mm` (`C0` is at `79.60 mm`).
  - Right half: `X = 189.35262 mm` (`C0` is at `170.30262 mm`).
- **Vertical stagger**: 1.0 mm lower (`+1.0 mm` in KiCad Y) than `C0`.
  - Both halves: `Y = 66.6875, 85.7375, 104.7875, 123.8375 mm`.
- **Board outline and GND pour**: `Edge.Cuts` was sculpted into a tight 24-segment key-hugging ergonomic contour on both halves (hugging `Col 5` through `Col 4`, angled outside `SW24`). To achieve this compact contour, the power/charger cluster (`SW22`, `U2`, `R5`, `R7`, `R8`, `C3`) was relocated to the top of `Col 4` (`X = 148–163, Y = 46–50 mm` left, mirrored right), the battery JST connector (`U1`) was tucked into the open space between `SW19`/`SW20`/`SW24` (`146.5, 122.5 mm`), and the outer edge M3 holes were replaced by 6 interior inter-switch M3 holes. Out-of-bounds copper segments and vias from the relocated power/battery parts were removed cleanly for re-routing in KiCad.
- **Ergonomic thumb keys**: `SW24` is rotated 5 degrees (`-5` on left, `+5` on right) and `SW25` is shifted 0.8 mm outward and rotated 6 degrees (`-6` on left, `+6` on right) to preserve ~2.13 mm keycap spacing (~1.63 mm for 18 x 17 mm caps). Local pad-jumper segments on `SW24` and `SW25` were transformed to match.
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

Repeat the steps below for both `hardware/waffle_left/waffle_left.kicad_pro` and `hardware/waffle_right/waffle_right.kicad_pro`:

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
4. **Route the 4 new switch traces and re-route relocated power/battery parts**:
   - Route `SW_R0C5`, `SW_R1C5`, `SW_R2C5`, and `SW_R3C5` from pad `"2"` of `SW26` to `SW29` to the corresponding through-hole inner pads on `U4`.
   - Re-route the relocated power/charger/battery nets (`VBATT`, `BATT_CHRG`, `BATT_SENSE`, `VBUS_SYS`, `VSYS`, `RESET`, `Net-(SW22-Pad2)`, `Net-(U2-PROG)`, plus any trimmed `USB_D+`/`USB_D-`/`SW_R3C0` segments shown in the ratsnest) to the new positions of `SW22`/`U2`/`R5`/`R7`/`R8`/`C3` (top of `Col 4`) and `U1` (between `SW19`/`SW20`/`SW24`).
   - Verify the feeding traces into the rotated `SW24` (`SW_R4C3`) and `SW25` (`SW_R4C4`) thumb keys and reconnect any short segment endpoints if DRC flags a disconnect.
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
