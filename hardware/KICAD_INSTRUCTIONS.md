# KiCad Instructions for Waffle PCB Modifications

This guide documents the 6-column expansion and Kailh Choc V2 (`PG1353`) migration made to `hardware/waffle_left/` and `hardware/waffle_right/`, and lists the manual steps to complete in KiCad 10 before ordering PCBs.

## Summary of Automated Changes

1. **Kailh Choc V2 (`PG1353`) Footprint Migration**:
   - Added a local KiCad 10 footprint library at `hardware/waffle.pretty/SW_Hotswap_Kailh_Choc_V2_1.00u.kicad_mod` (converted from the official `kiswitch/keyswitch-kicad-library` Choc V2 hotswap footprint) and registered `"waffle"` in both `hardware/waffle_left/fp-lib-table` and `hardware/waffle_right/fp-lib-table`.
   - Replaced all 26 `SW_Push` footprints per half (`SW1` to `SW20`, `SW24` to `SW29`) in both `.kicad_sch` and `.kicad_pcb` from `keyswitches:Kailh_socket_PG1350_optional_reversible` to `waffle:SW_Hotswap_Kailh_Choc_V2_1.00u`.
   - Key mechanical/pad changes:
     - Center stem hole enlarged from `3.429 mm` to **`5.05 mm`** NPTH at `(0, 0)`.
     - Single Choc V2 alignment peg hole **`1.60 mm`** NPTH added at **`(-5.0, +5.15)`** (replacing the two `±5.5, 0` Choc V1 holes).
     - Uses the same Kailh Choc hotswap socket (`CPG135001S30`) on `B.Cu`: Pad `"1"` (`GND`) at `(-3.5, -6.0)` and Pad `"2"` (`SW_R*C*`) at `(+8.5, -3.8)` with `3.05 mm` pin NPTH holes at `(0, -5.9)` and `(+5.0, -3.8)`.
   - Copper cleanup for DRC compliance (`min_hole_clearance = 0.25 mm`):
     - Snapped surviving `B.Cu` endpoints from old Choc V1 pad centers (`(-3.275, -5.95)` / `(+8.275, -3.75)`) to the new Choc V2 pad centers (`(-3.5, -6.0)` / `(+8.5, -3.8)`).
     - Removed all copper segments and vias colliding with the new `5.05 mm` center holes, `1.60 mm` peg holes, or `3.05 mm` socket pin holes, pruned dead-end stubs from the removed reversible `F.Cu`/THT pads, and inserted `0.55 / 0.30 mm` bridge vias where surviving `F.Cu` and `B.Cu` traces met at safe open-space old THT coordinates.
     - Cleared stale Choc V1 `GND` zone fills (`filled_polygon`) so KiCad generates fresh pours around the larger `5.05 mm` and `1.60 mm` holes when you press `B`.
2. **Outer 6th Column (`SW26` to `SW29`)**:
   - Four switches (`SW26` to `SW29`) were added to the outer edge of each half in both the schematic (`.kicad_sch`) and PCB (`.kicad_pcb`):
   - **Horizontal pitch**: 19.05 mm outside the existing outer column (`C0`).
     - Left half: `X = 60.55 mm` (`C0` is at `79.60 mm`).
     - Right half: `X = 189.35262 mm` (`C0` is at `170.30262 mm`).
   - **Vertical stagger**: 1.0 mm lower (`+1.0 mm` in KiCad Y) than `C0`.
     - Both halves: `Y = 66.6875, 85.7375, 104.7875, 123.8375 mm`.
   - **Board outline and GND pour**: `Edge.Cuts` was sculpted into a tight 24-segment key-hugging ergonomic contour on both halves (hugging `Col 5` through `Col 4`, angled outside `SW24`). The power/charger cluster (`SW22`, `U2`, `R5`, `R7`, `R8`, `C3`) sits at the top of `Col 4` (`X = 148 to 163, Y = 44 to 47 mm` left, mirrored right), the battery JST connector (`U1`) sits between `SW19`/`SW20`/`SW24` (left `144.5, 122.5 mm`, right `101.40262, 122.5 mm`), and 6 interior inter-switch M3 mounting holes replace the old edge holes.
   - **Ergonomic thumb keys**: `SW24` is rotated 5 degrees (`-5` on left, `+5` on right) and `SW25` is shifted 0.8 mm outward and rotated 6 degrees (`-6` on left, `+6` on right).
   - **UUID linkage**: Every switch symbol UUID in `.kicad_sch` matches the footprint `(path "/<uuid>")` in `.kicad_pcb`.

## MCU Pin Assignments (`U4`, Holyiot 20046 / nRF5340)

Because all outer castellated pads on `U4` were already assigned, 4 free inner pads per half were wired directly to the new switches and converted to through-hole pads (`0.85 x 1.2 mm`, `0.6 mm` drill) for hand-soldering from the back side. Each selected pad was verified to be clear of existing `F.Cu` and `B.Cu` tracks.

| Switch | Row | Net | Left `U4` Pad (GPIO) | Right `U4` Pad (GPIO) |
| :--- | :---: | :--- | :--- | :--- |
| `SW26` | 0 | `SW_R0C5` | Pad 51 (`P1.01`) | Pad 47 (`P0.22`) |
| `SW27` | 1 | `SW_R1C5` | Pad 52 (`P0.04` / AIN0) | Pad 51 (`P1.01`) |
| `SW28` | 2 | `SW_R2C5` | Pad 54 (`P0.07` / AIN3) | Pad 54 (`P0.07` / AIN3) |
| `SW29` | 3 | `SW_R3C5` | Pad 55 (`P1.02`) | Pad 55 (`P1.02`) |

Pad `"1"` of each new switch is connected to `GND`; pad `"2"` is connected to its `SW_R{r}C5` net.

## Electrical and mechanical checks

The project symbol library models the Holyiot GPIOs as bidirectional and the SRV05-4 protection pins as passive. The module symbol models RESET as a passive connection to account for its internal pull-up and the reset button to ground. Power flags identify the external ground and SWD supply. [Nordic reset circuit](https://docs.nordicsemi.com/r/bundle/ps_nrf5340/page/chapters/reset/doc/reset.html)

Both halves use the four-pad SMD SlickBug target on the back of the board, under the radio module. Align the probe using the pad markings. The power switch sits at Y = 44.2 mm. The case includes an underside pocket for the battery connector on each half.

## Required Manual Steps in KiCad 10

Repeat the steps below for both `hardware/waffle_left/waffle_left.kicad_pro` and `hardware/waffle_right/waffle_right.kicad_pro`:

1. **Initialize the KiCad asset submodule (if not already present)**:
   ```bash
   git submodule update --init --recursive hardware/kicad_assets
   ```
2. **Verify the schematic (ERC)**:
   - Open the `.kicad_sch` file in KiCad 10 Schematic Editor.
   - Confirm `SW26` to `SW29` appear to the left of `SW1` to `SW16` and that the 4 `SW_R{0..3}C5` global labels attach cleanly to the assigned `U4` pins.
   - Run **Inspect -> Electrical Rules Checker (ERC)** and confirm there are no new errors.
3. **Sync schematic to PCB**:
   - Open the `.kicad_pcb` file in KiCad 10 PCB Editor.
   - Run **Tools -> Update PCB from Schematic (F8)** (with *Re-link footprints to schematic symbols based on their reference designators* unchecked) to verify KiCad reports zero unexpected footprint removals or net mismatches.
4. **Review completed Choc V2 routing**:
   - All signal and `GND` nets (all 26 switches per half, `USB_D+`/`USB_D-`, `USB_DETECT`, `RESET`, `VSYS`, `VSWD`, `BATT_SENSE`, `Net-(SW22-Pad2)`, and all `GND` planes/pads) are routed around the `5.05 mm` center and `1.60 mm` peg holes, with `F.Cu`/`B.Cu` `GND` zones refilled and saved.
   - Verified with `kicad-cli pcb drc --schematic-parity --refill-zones --all-track-errors`: `0` DRC errors, `0` unconnected items, `0` schematic parity issues, `0` `hole_to_hole` duplicate vias, `0` `track_dangling` stubs, and `0` `via_dangling` warnings on both `waffle_left.kicad_pcb` and `waffle_right.kicad_pcb`. `C3` sits above `U2` (clear of `SW5`'s `15 x 15 mm` body), and `U1` is mounted on `B.Cu` facing the recessed bottom battery bay (clear of `SW19`/`SW20`/`SW24` switch bodies).
5. **Order Single-Sided Economic PCBA from JLCPCB**:
   - Fabrication and assembly exports are in `hardware/waffle_left/production/` and `hardware/waffle_right/production/`:
     - Gerber + separate PTH/NPTH drill zip: `waffle_left.zip` / `waffle_right.zip`
     - Single-sided Top (`F.Cu`) BOM: `bom_jlcpcb_front.csv` (13 unique LCSC parts, 25 placements per half, using SMD `HRO TYPE-C-31-M-12` / `C165948` for `USB1`)
     - Single-sided Top (`F.Cu`) CPL: `cpl_jlcpcb_front.csv` (25 `Top` placements matching `bom_jlcpcb_front.csv`)
     - IPC-D-356 netlist: `netlist.ipc`
   - Choose **PCB Thickness: `1.0 mm`**, **Economic PCBA -> Top Side only**, and visually check component rotation in JLCPCB's 3D/2D Placement Preview (`USB1`, `U2`, `U3`, `D1`, `D2`, `D3`, `Q1`, `SW21`, `J2`, `J3`) before paying.
   - Hand-solder the back-side Choc hotswap sockets (`C5333465`), `U4` (Holyiot 20046), `SW22` (`C20611678`), and `U1` (`C157932`) after arrival.
6. **Run Design Rules Checker (DRC)**:
   - Run **Inspect -> Design Rules Checker (DRC)**.
   - Check clearance around the 4 converted through-hole pads on `U4` (`0.85 x 1.2 mm`, `0.6 mm` drill) and all newly routed tracks.
7. **Export fabrication files**:
   - Regenerate Gerbers, drill files, BOM, and placement files (`production/*.zip`) using the JLCPCB Fabrication Toolkit or **File -> Fabrication Outputs**.
8. **Update firmware pinouts**:
   - Add the 4 new GPIOs per half (`P1.01`, `P0.04`, `P0.07`, `P1.02` on left; `P0.22`, `P1.01`, `P0.07`, `P1.02` on right) to your RMK or ZMK keymap and matrix/direct-pin definitions.
