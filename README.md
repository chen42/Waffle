# Waffle Split Keyboard

Waffle is a split keyboard project with a low-profile design for easy carry, adapted from the [Walarc keyboard](https://halfrigaard.com/blog/walarc/) (preserved on the `walarc` branch).

![Waffle 6-Column Contoured Layout](hardware/layout.svg)

## Key Modifications from Walarc

- **Extra outer column**: Added 1 extra 4-key column (`SW26` to `SW29`) to the outside of each half (26 keys per half, 52 keys total), spaced at 19.05 mm pitch and positioned 1.0 mm lower than the adjacent column.
- **Contoured low-profile case**: Replaced the flat rectangular top and bottom case edges with a contoured silhouette (`hardware/case/waffle_case.scad` and exported STLs) that follows the column stagger of the keys for a smaller footprint and easier portability.
- **Module plan**:
  - **Left side**: Changing the left module bay to a clickable volume knob (turn for volume, click for mute/unmute).
  - **Right side**: Keeping the capacitive trackpad (`MTCH6102`, `hardware/walarc_module_trackpad/`).

## Hardware and KiCad Files

- **PCBs and schematics (KiCad 10)**:
  - Left half: [hardware/walarc_left/](hardware/walarc_left)
  - Right half: [hardware/walarc_right/](hardware/walarc_right)
  - Trackpad module: [hardware/walarc_module_trackpad/](hardware/walarc_module_trackpad)
  - Remaining routing, zone refill, and DRC checklist: [hardware/KICAD_INSTRUCTIONS.md](hardware/KICAD_INSTRUCTIONS.md)
- **Contoured case (OpenSCAD + STL)**: [hardware/case/waffle_case.scad](hardware/case/waffle_case.scad) (`left_top_case.stl`, `left_bottom_case.stl`, `right_top_case.stl`, `right_bottom_case.stl`)
- **Original 5-column Walarc CNC STEP files**: [hardware/order/](hardware/order)
- **Layout diagram**: [hardware/layout.svg](hardware/layout.svg)

## Design Goals

- Low-profile split keyboard for easy carry
- Contoured top and bottom case profiles that hug the key columns rather than using a flat rectangular outline
- Hand-solderable components (no QFN, WLCSP, or LGA pads; inner MCU GPIOs used for the extra column are converted to through-hole pads for soldering from the back)
- Modular inner bays: clickable volume knob (mute/unmute) on the left half and MTCH6102 capacitive trackpad on the right half
- Magnets to hold the two halves together for transport

## Core Components

- **MCU**: Holyiot 20046 (nRF5340 dual-core Cortex-M33 module) with direct switch-to-GPIO wiring (no matrix diodes), onboard 32 MHz and 32.768 kHz crystals, and integrated DC/DC regulators.
  - Flashing and firmware notes: see `firmware/rmk/` and `firmware/zmk/`.
- **Switches**: Kailh Choc PG1350 reversible hotswap sockets (19.05 mm spacing).
- **Right-side trackpad**: MTCH6102 (SSOP package, ~12 uA standby, 4-layer capacitive touch PCB).

## Credits and Inspiration

- Based on [Walarc](https://halfrigaard.com/blog/walarc/) (original upstream state kept on the `walarc` branch)
- Inspired by [LP44_Split](https://github.com/juncho26/LP44_Split) and [delta-omega](https://github.com/unspecworks/delta-omega)
