# Waffle Bill of Materials (BOM)

Complete electrical and mechanical BOM for one full Waffle split keyboard (left half + right half + 2× LCD modules + 1× right trackpad module).

## 1. Main Keyboard PCBs (`hardware/waffle_left/` + `hardware/waffle_right/`)

Configured for **JLCPCB Single-Sided Economic PCBA (Front / `F.Cu` Top Side only)**. Upload `production/waffle_{left,right}.zip` + `production/bom_jlcpcb_front.csv` + `production/cpl_jlcpcb_front.csv` for each half, then hand-solder the back-side Choc hotswap sockets, MCU module, power slide switch, and battery connector after arrival.

### 1A. JLCPCB Single-Sided Economic PCBA (`F.Cu` Top Side, 25 placements/half)

| Component | Value / Part | Footprint | LCSC | Per Half | Total (L+R) | References |
| :--- | :--- | :--- | :--- | :---: | :---: | :--- |
| LiPo Charger IC | `TP4054` | SOT-23-5 | `C32574` | 1 | 2 | `U2` |
| 3.3V LDO Regulator | `RT9080-33GJ5` | TSOT-23-5 | `C841192` | 1 | 2 | `U3` |
| P-MOSFET (Power Path) | `AO3401A` | SOT-23 | `C15127` | 1 | 2 | `Q1` |
| USB ESD Protection | `SRV05-4` | SOT-23-6 | `C2836319` | 1 | 2 | `D1` |
| Schottky Diode | `B5819W SL` | SOD-123 | `C8598` | 2 | 4 | `D2`, `D3` |
| Resettable Fuse | `BSMD0805-075-16V` | 0805 | `C976303` | 1 | 2 | `F1` |
| USB-C Receptacle | `HRO TYPE-C-31-M-12` | SMD USB-C (16-pin + 4 shell anchors) | `C165948` | 1 | 2 | `USB1` |
| Module Socket Header | 1.27 mm 2x05 SMD Female | `HDR-SMD_10P-P1.27` | `C54973807` | 2 | 4 | `J2`, `J3` |
| Reset Button | `TS24CA` (side-actuated) | SMD 2-pin | `C393942` | 1 | 2 | `SW21` |
| Capacitor 10 uF | `10uF` | 0603 | `C19702` | 4 | 8 | `C1` to `C4` |
| Resistor 5.1 kΩ | `5.1kΩ` | 0603 | `C23186` | 5 | 10 | `R1`, `R2`, `R5`, `R10`, `R12` |
| Resistor 100 kΩ | `100kΩ` | 0603 | `C25803` | 2 | 4 | `R3`, `R4` |
| Resistor 1 MΩ | `1MΩ` | 0603 | `C22935` | 3 | 6 | `R7`, `R8`, `R9` |

### 1B. Hand-Solder After PCBA Arrival (Excluded from `bom_jlcpcb_front.csv` to Keep Single-Sided Economic Tier)

| Component | Value / Part | Side / Mount | LCSC / Source | Per Half | Total (L+R) | References |
| :--- | :--- | :--- | :--- | :---: | :---: | :--- |
| Hotswap Sockets | Kailh Choc (`CPG135001S30`, Choc v1/v2) | `B.Cu` SMD | `C5333465` *(LCSC / Typeractive / Taobao)* | 26 | 52 | `SW1` to `SW20`, `SW24` to `SW29` |
| MCU Module | Holyiot 20046 (nRF5340) | `F.Cu` Castellated + 4 THT inner pads | *(AliExpress / Taobao: Holyiot Official)* | 1 | 2 | `U4` |
| Power Slide Switch | `MK-12D13G4-B` | `F.Cu` THT | `C20611678` | 1 | 2 | `SW22` |
| Battery Connector | `S2B-PH-K-S-GW` (JST-PH 2.0 mm) | `B.Cu` THT *(mounted on bottom facing battery bay)* | `C157932` | 1 | 2 | `U1` |

*(No-populate board features: `J1` SWD SlickBug target pads, `J4` 1x04 header footprint, `N1` housing pad.)*

## 2. LCD Modules (`hardware/waffle_module_lcd/`, 2× for Left + Right)

| Component | Value / Part | Footprint | LCSC | Per Module | Total (×2) | References |
| :--- | :--- | :--- | :--- | :---: | :---: | :--- |
| FPC Connector | `HC-FPC-05-09-10RLTAG` (10-pin 0.5 mm) | SMD FPC | `C5213750` | 1 | 2 | `FPC1` |
| Module Pin Header | `FTSH-105-01-L-DV` (1.27 mm 2x05 Male) | SMD Header | `C5199898` | 1 | 2 | `H1` |
| Capacitor 100 nF | `100nF` | 0603 | `C14663` | 1 | 2 | `C1` |
| Capacitor 1 uF | `1uF` | 0603 | `C15849` | 2 | 4 | `C2`, `C3` |
| Display Panel | 10-pin Sharp Memory LCD (`LS011B7DH03` or compatible 10-pin 0.5 mm FPC) | Off-board | *(Mouser / DigiKey / AliExpress)* | 1 | 2 | *(plugs into `FPC1`)* |

## 3. Trackpad Module (`hardware/waffle_module_trackpad/`, 1× for Right)

| Component | Value / Part | Footprint | LCSC | Total (×1) | References |
| :--- | :--- | :--- | :--- | :---: | :--- |
| Capacitive Touch IC | `MTCH6102-I/SS` | SSOP-28 | `C641630` | 1 | `U1` |
| Module Pin Header | `FTSH-105-01-L-DV` (1.27 mm 2x05 Male) | SMD Header | `C5199898` | 1 | `H2` |
| Capacitor 100 nF | `100nF` | 0603 | `C14663` | 1 | `C1` |
| Capacitor 10 uF | `10uF` | 0603 | `C19702` | 1 | `C2` |

## 4. Batteries (2× Required, Fits `35 × 52 mm` Recessed Wedge Bay)

All options below are 3.7V 1S protected LiPo packs with **JST-PH 2.0 mm** connectors. Always verify polarity before plugging into `U1` (**Pin 1 = `+` red**, **Pin 2 = `-` black / `GND`**):

| Option | Size (`L × W × H`) | Capacity | Vendor & Part Number / Link |
| :--- | :--- | :---: | :--- |
| **Typeractive 750 mAh (`403450`)** *(recommended if ordering Choc switches/caps from Typeractive)* | `50 × 34 × 4.0 mm` | 750 mAh | https://typeractive.xyz/products/lithium-battery-750mah |
| **SparkFun `PRT-13854`** | `43 × 34 × 6.2 mm` | 850 mAh | DigiKey `1568-13854-ND` (https://www.digikey.com/en/products/result?keywords=1568-13854-ND) |
| **Adafruit `1578`** | `36 × 29 × 4.8 mm` | 500 mAh | DigiKey `1528-1841-ND` (https://www.digikey.com/en/products/result?keywords=1528-1841-ND) |
| **Generic `603040`** | `40 × 30 × 6.0 mm` | 700 to 800 mAh | Amazon / AliExpress (`603040 3.7V lipo JST PH 2.0`) |

## 5. Switches, Keycaps, Magnets, and Mechanical Hardware

| Item | Spec | Qty | Suggested Source |
| :--- | :--- | :---: | :--- |
| **Switches** | Kailh Choc v2 (`PG1353`, **not** Choc v1); e.g., Kailh/Lofree Ghost, Phantom, Wizard, or Kailh Deep Sea Silent Islet/Whale (Choc v2) | 52 (+8 spares) | Lofree / Kailh Official (Taobao/AliExpress) / Typeractive / Lowprokb |
| **Keycaps** | 1U low-profile MX-stem keycaps (e.g., NuPhy, XVX, Lofree, or Womier low-profile PBT; all 52 keys are 1U at 19.05 mm MX pitch) | 52+ | NuPhy / XVX / Lofree / Amazon / Taobao |
| **Under-PCB Magnets** | K&J Magnetics `D31-N52` (`3/16" × 1/16"` ≈ `4.76 × 1.59 mm`, N52 axial disc) | 8 (+2 spares) | https://www.kjmagnetics.com/proddetail.asp?prod=d31-n52 |
| **Case Screws & Inserts** | M3 screws + M3 heat-set threaded inserts (for 6 interior standoffs per half) | 12 each | Amazon / McMaster-Carr |
| **3D-Printed Case** | `left_top_case.stl`, `left_bottom_case.stl`, `right_top_case.stl`, `right_bottom_case.stl` | 1 set | JLC3DP / local 3D print |
| **Left Volume Knob (planned)** | Low-profile clickable rotary encoder + flat cap (≤ 7.0 mm above top plate for face-to-face closing) | 1 | Mouser / DigiKey / AliExpress *(module PCB TBD)* |
