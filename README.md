# Waffle Split Keyboard

Waffle is a split keyboard project with a low-profile design for easy carry, adapted from the [Walarc keyboard](https://halfrigaard.com/blog/walarc/) (preserved on the `walarc` branch).

![Waffle 6-Column Contoured Layout](hardware/layout.svg)

![Waffle Side View with 10 mm Tenting](hardware/side_view.svg)

## PCB Views

![Waffle PCB Front View](hardware/pcb_front.png)

![Waffle PCB Back View](hardware/pcb_back.png)

## Key Modifications from Walarc

- **Extra outer column**: Added 1 extra 4-key column (`SW26` to `SW29`) to the outside of each half (26 keys per half, 52 keys total), spaced at 19.05 mm pitch and positioned 1.0 mm lower than the adjacent column.
- **Kailh Choc v2 (`PG1353`) migration**: Converted all 52 switch footprints to single-sided `waffle:SW_Hotswap_Kailh_Choc_V2_1.00u` (`5.05 mm` center hole, `1.60 mm` alignment peg hole at `(-5.0, +5.15)`, standard `CPG135001S30` hotswap sockets) and updated the top switch plate thickness to `1.3 mm` (`13.85 mm` cutouts) for Choc v2 switches and low-profile MX-stem keycaps.
- **Ergonomic thumb keys**: Rotated `SW24` by 5 degrees and `SW25` by 6 degrees outward, with `SW25` shifted 0.8 mm outward to preserve keycap spacing, and matched the contoured case bottom edge to the thumb key angles.
- **Contoured low-profile tented case**: Replaced the flat rectangular top and bottom case edges with a sculpted silhouette (`hardware/case/waffle_case.scad` and exported STLs) that follows the column stagger of the keys, angled outside `SW24`, with built-in 10 mm inner-edge tenting, 4 under-PCB circular magnets (K&J Magnetics `D31-N52`, `3/16" × 1/16"`), and a recessed `35 × 52 mm` LiPo battery bay inside the tenting wedge (fits Typeractive 750 mAh `403450`, SparkFun `PRT-13854`, `603040`, and Adafruit `1578`).
- **Module plan**:
  - **Both sides (upper bay, `J2`)**: Keeping the low-power LCD module (`hardware/waffle_module_lcd/`) from the original Walarc design on both left and right halves.
  - **Left side (lower bay, at `SW20` level)**: Clickable volume knob (turn for volume, click for mute/unmute).
  - **Right side (lower bay, `J3`)**: Keeping the capacitive trackpad (`MTCH6102`, `hardware/waffle_module_trackpad/`).

## Hardware and KiCad Files

- **PCBs and schematics (KiCad 10)**:
  - Left half: [hardware/waffle_left/](hardware/waffle_left)
  - Right half: [hardware/waffle_right/](hardware/waffle_right)
  - LCD module: [hardware/waffle_module_lcd/](hardware/waffle_module_lcd)
  - Trackpad module: [hardware/waffle_module_trackpad/](hardware/waffle_module_trackpad)
  - Remaining routing, zone refill, and DRC checklist: [hardware/KICAD_INSTRUCTIONS.md](hardware/KICAD_INSTRUCTIONS.md)
- **Bill of Materials**: [hardware/BOM.md](hardware/BOM.md)
- **Contoured case (OpenSCAD + STL)**: [hardware/case/waffle_case.scad](hardware/case/waffle_case.scad) (`left_top_case.stl`, `left_bottom_case.stl`, `right_top_case.stl`, `right_bottom_case.stl`)
- **Original 5-column Walarc CNC STEP files**: [hardware/order/](hardware/order)
- **Layout and PCB diagrams**: [hardware/layout.svg](hardware/layout.svg), [hardware/side_view.svg](hardware/side_view.svg), [hardware/pcb_front.png](hardware/pcb_front.png), and [hardware/pcb_back.png](hardware/pcb_back.png)

## Design Goals

- Low-profile split keyboard for easy carry
- Contoured top and bottom case profiles that hug the key columns rather than using a flat rectangular outline
- Hand-solderable components (no QFN, WLCSP, or LGA pads; inner MCU GPIOs used for the extra column are converted to through-hole pads for soldering from the back)
- Modular inner bays: low-power LCD (`waffle_module_lcd`) in the upper bay on both halves, clickable volume knob (mute/unmute) at `SW20` level on the left half, and MTCH6102 capacitive trackpad on the right half
- Magnets to hold the two halves together for transport

## Core Components

- **MCU**: Holyiot 20046 (nRF5340 dual-core Cortex-M33 module) with direct switch-to-GPIO wiring (no matrix diodes), onboard 32 MHz and 32.768 kHz crystals, and integrated DC/DC regulators.
  - Flashing and firmware notes: see `firmware/rmk/` and `firmware/zmk/`.
- **Switches**: Kailh Choc v2 (`PG1353`) single-sided hotswap sockets (`CPG135001S30`, 19.05 mm MX spacing, low-profile MX-stem keycaps).
- **Right-side trackpad**: MTCH6102 (SSOP package, ~12 uA standby, 4-layer capacitive touch PCB).

## Credits and Inspiration

- Based on [Walarc](https://halfrigaard.com/blog/walarc/) (original upstream state kept on the `walarc` branch)
- Inspired by [LP44_Split](https://github.com/juncho26/LP44_Split) and [delta-omega](https://github.com/unspecworks/delta-omega)
