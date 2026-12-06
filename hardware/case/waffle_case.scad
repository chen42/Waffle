// Waffle Split Keyboard - Low-Profile Sculpted & Tented Case
// Parametric OpenSCAD model for 6-column + 2-thumb Kailh Choc V2 (PG1353) layout.
// Case cavity conforms directly to the tightly sculpted 24-segment PCB outline
// (hugs all 6 key columns top and bottom, angled outside SW24, with SW22/U2 moved
// above Col 4 and U1 battery JST tucked between SW19/SW20/SW24).
// 4 circular magnets (K&J D31-N52, 4.76x1.59 mm) are embedded into the bottom floor UNDER the PCB
// so they add zero width or length to the case.
// Built-in 10 mm tenting (inside edge 10 mm taller than outside edge, flat desk base).
// Upper bay (both halves): Waffle LCD module (waffle_module_lcd).
// Lower bay: left clickable volume knob (at SW20 level), right MTCH6102 trackpad.
//
// Render specific part from CLI:
//   openscad -D 'part="left_top"'     -o left_top_case.stl     waffle_case.scad
//   openscad -D 'part="left_bottom"'  -o left_bottom_case.stl  waffle_case.scad
//   openscad -D 'part="right_top"'    -o right_top_case.stl    waffle_case.scad
//   openscad -D 'part="right_bottom"' -o right_bottom_case.stl waffle_case.scad

part = "preview"; // "left_top", "left_bottom", "right_top", "right_bottom", "left_pcb", "right_pcb", "preview"
$fn = 48;

// --- Dimensions (mm) ---
pitch = 19.05;
choc_cutout = 13.85;       // Kailh Choc V2 (PG1353) snap-in cutout (13.8 mm nominal + 0.05 mm print clearance)
pcb_clearance = 0.35;      // Tight radial clearance between PCB Edge.Cuts and inner case wall
wall_t = 1.8;              // Sleek perimeter wall thickness
plate_t = 1.3;             // Switch plate thickness (1.2-1.3 mm for Choc V2 clip engagement)
bottom_floor_t = 1.6;      // Bottom case floor thickness at outside edge
cavity_h = 4.2;            // Internal height for 1.0mm PCB + Choc sockets + LiPo
top_wall_h = 3.2;          // Top shell skirt height
tent_rise = 10.0;          // Inside edge sits 10 mm taller than outside edge
case_x_min = -2.15;        // Approximate outside X in OpenSCAD coords
case_x_max = 138.65;       // Approximate inside X in OpenSCAD coords
tent_angle = atan2(tent_rise, case_x_max - case_x_min); // ~4.06 deg

// --- Coordinate helper ---
// Converts KiCad PCB coordinates (Y-down) into OpenSCAD 2D coordinates (Y-up).
pcb_x0 = 50.00;
pcb_y0 = 143.00;
function to_cad(pt) = [pt[0] - pcb_x0, pcb_y0 - pt[1]];

// --- Tight key-hugging PCB Edge.Cuts polygon (KiCad coordinates, mm) ---
// Matches hardware/waffle_left/waffle_left.kicad_pcb exactly (mirrored for right half).
left_pcb_poly_kicad = [
    [ 50.00,  58.0000],  // Col 5 top-left (SW26)
    [ 69.80,  58.0000],  // Col 5 -> Col 0
    [ 70.30,  57.0000],  // Col 0 top-left (SW1)
    [ 86.80,  57.0000],  // Col 0 -> Col 1
    [ 88.00,  47.5000],  // Col 1 top-left (SW2)
    [106.20,  47.5000],  // Col 1 -> Col 2
    [107.40,  38.8000],  // Col 2/3 top-left (SW21 reset, SW3, USB1)
    [145.50,  38.8000],  // Col 3 top-right
    [146.80,  42.0000],  // Col 4 top-left (SW22 power, U2 charger, C3)
    [164.80,  42.0000],  // Col 4 -> Module bay
    [165.80,  38.8000],  // Module bay top-left (U4 antenna)
    [186.50,  38.8000],  // Module bay top-right
    [186.50, 139.9240],  // Inner edge (SW25)
    [145.20, 139.9240],  // Bottom under SW25 & SW24
    [136.50, 121.8000],  // Angled transition outside SW24
    [127.20, 121.8000],  // Col 3 bottom-left (SW19)
    [126.00, 117.2000],  // Col 2 bottom-right (SW18)
    [109.20, 117.2000],  // Col 2 bottom-left
    [108.00, 121.8000],  // Col 1 bottom-right (SW17)
    [ 89.80, 121.8000],  // Col 1 bottom-left
    [ 88.60, 131.5000],  // Col 0 bottom-right (SW16)
    [ 70.30, 131.5000],  // Col 0 -> Col 5
    [ 69.80, 132.5000],  // Col 5 bottom-right (SW29)
    [ 50.00, 132.5000]   // Col 5 bottom-left
];

// --- Left half key centers & rotations (KiCad coordinates, mm; deg_cw > 0 is clockwise) ---
// 6 columns x 4 rows + 2 ergonomic thumb keys = 26 keys
left_keys_pcb = [
    // Col 5 (outermost, new, +1.0 mm lower)
    [60.55,  66.6875, 0], [60.55,  85.7375, 0], [60.55, 104.7875, 0], [60.55, 123.8375, 0],
    // Col 0
    [79.60,  65.6875, 0], [79.60,  84.7375, 0], [79.60, 103.7875, 0], [79.60, 122.8375, 0],
    // Col 1
    [98.65,  56.1625, 0], [98.65,  75.2125, 0], [98.65,  94.2625, 0], [98.65, 113.3125, 0],
    // Col 2
    [117.70, 51.4000, 0], [117.70, 70.4500, 0], [117.70, 89.5000, 0], [117.70, 108.5500, 0],
    // Col 3
    [136.75, 56.1625, 0], [136.75, 75.2125, 0], [136.75, 94.2625, 0], [136.75, 113.3125, 0],
    // Col 4
    [155.80, 56.1625, 0], [155.80, 75.2125, 0], [155.80, 94.2625, 0], [155.80, 113.3125, 0],
    // Thumb keys (SW24: 5 deg CW, SW25: 6 deg CW, +0.8 mm X spacing)
    [155.80, 132.3625, 5], [175.65, 132.3625, 6]
];

// 6 interior M3 mounting holes (matching PCB Edge.Cuts circles, zero edge bulge)
left_holes_pcb = [
    [ 70.075, 113.810],
    [109.000,  79.600],
    [109.000,  98.650],
    [146.275,  65.699],
    [146.275, 103.799],
    [168.143, 120.031]
];

// Top-edge ports and relocated electronics (KiCad PCB coordinates)
usb_pcb  = [134.35,  41.4000];  // USB1: HRO TYPE-C-31-M-12 SMD USB-C receptacle (Col 3 top)
sw21_pcb = [110.70,  41.0075];  // SW21: tactile reset switch (Col 2 top)
sw22_pcb = [156.00,  44.2000];  // SW22: slide power switch (relocated to Col 4 top)
u2_pcb   = [162.80,  47.0000];  // U2: TP4054 LiPo charger (next to SW22)
function u1_center_pcb(is_right) = [is_right ? 147.5 : 145.5, 120.05];  // U1: battery JST-PH (relocated between SW19/SW20/SW24)

// 4 circular magnets (K&J Magnetics D31-N52: 3/16" x 1/16" = 4.76 x 1.59 mm, Ø5.0 mm pocket)
// embedded into the bottom case floor BELOW the PCB (zero rim bosses, zero added case size).
left_magnets_pcb = [
    [ 70.1,  85.0, 5.0],  // Outer-middle (below Col 5/Col 0 gap)
    [117.7,  51.4, 5.0],  // Top-middle (below SW3)
    [117.7, 108.5, 5.0],  // Bottom-middle (below SW18)
    [150.0, 132.0, 5.0]   // Bottom-inner (below/outside SW24)
];
magnet_floor_depth = 1.75; // Recessed downward from cavity floor into tented bottom wedge

// Recessed flat-bottom LiPo battery bay in the deep inner tenting wedge (KiCad PCB coords)
// Sized 35.0 x 52.0 mm (X=150.0..185.0, Y=59.0..111.0) with a 1.4 mm solid desk floor,
// giving 9.2..11.7 mm vertical clearance under the PCB. Fits Typeractive 750 mAh (403450:
// 50x34x4.0), SparkFun PRT-13854 (43x34x6.2), 603040 (40x30x6.0), and Adafruit 1578 (36x29x4.8).
battery_bay_center_pcb = [167.5, 85.0];
battery_bay_w = 35.0;
battery_bay_l = 52.0;
battery_floor_z = 1.4; // Solid desk floor thickness under the battery bay (world Z)

// Module bay openings (KiCad PCB coordinates)
lcd_center_pcb = [177.325, 64.475];
knob_center_pcb = [175.65, 113.3125];
trackpad_center_pcb = [177.325, 102.85];

// --- 2D Profiles (derived directly from tightly sculpted PCB Edge.Cuts) ---
module pcb_outline_2d() {
    polygon([for (pt = left_pcb_poly_kicad) to_cad(pt)]);
}

module contoured_cavity_2d() {
    offset(r = pcb_clearance)
        pcb_outline_2d();
}

module contoured_outer_2d() {
    // Clean rounded corners without bloating the footprint
    offset(r = wall_t)
        contoured_cavity_2d();
}

// Shared helper for top-edge through-wall cutouts (USB1, SW21 reset, SW22 power)
module top_edge_cutouts(z_bot, h) {
    // USB-C (Col 3 top, 12 mm wide)
    up = to_cad(usb_pcb);
    translate([up[0] - 6.0, up[1] - 2.0, z_bot])
        cube([12.0, 12.0, h]);
    // SW21 tactile reset switch (Col 2 top, 6 mm wide)
    r1 = to_cad(sw21_pcb);
    translate([r1[0] - 3.0, r1[1] - 2.0, z_bot])
        cube([6.0, 10.0, h]);
    // SW22 slide power switch (relocated to Col 4 top, 10 mm wide)
    p2 = to_cad(sw22_pcb);
    translate([p2[0] - 5.0, p2[1] - 1.5, z_bot])
        cube([10.0, 10.0, h]);
}

// --- Top case (switch plate + perimeter skirt + module & top-edge openings) ---
module top_case_half(is_right=false) {
    mirror([is_right ? 1 : 0, 0, 0])
    difference() {
        union() {
            // Top switch plate
            translate([0, 0, top_wall_h])
                linear_extrude(height = plate_t)
                    contoured_outer_2d();
            // Perimeter skirt
            linear_extrude(height = top_wall_h)
                difference() {
                    contoured_outer_2d();
                    contoured_cavity_2d();
                }
            // Internal M3 screw bosses
            intersection() {
                linear_extrude(height = top_wall_h)
                    contoured_outer_2d();
                for (h = left_holes_pcb) {
                    p = to_cad(h);
                    translate([p[0], p[1], 0])
                        cylinder(h = top_wall_h, d = 5.4);
                }
            }
        }
        // 26 Kailh Choc V2 (PG1353) switch cutouts
        for (k = left_keys_pcb) {
            p = to_cad([k[0], k[1]]);
            translate([p[0], p[1], top_wall_h + plate_t/2])
                rotate([0, 0, -k[2]])
                    cube([choc_cutout, choc_cutout, plate_t + 1.0], center=true);
        }
        // Upper module opening (both halves): LCD module window (15.2 x 36.6 mm)
        lp = to_cad(lcd_center_pcb);
        translate([lp[0] - 7.6, lp[1] - 18.3, top_wall_h - 0.5])
            cube([15.2, 36.6, plate_t + 1.0]);
        // Lower module opening: clickable volume knob at SW20 level on left, trackpad on right
        if (!is_right) {
            kp = to_cad(knob_center_pcb);
            translate([kp[0], kp[1], top_wall_h - 0.5])
                cylinder(h = plate_t + 1.0, d = 18.0);
        } else {
            tp = to_cad(trackpad_center_pcb);
            translate([tp[0] - 7.6, tp[1] - 15.8, top_wall_h - 0.5])
                cube([15.2, 31.6, plate_t + 1.0]);
        }
        // M3 threaded insert / tap holes in bosses
        for (h = left_holes_pcb) {
            p = to_cad(h);
            translate([p[0], p[1], -0.2])
                cylinder(h = top_wall_h + 0.2, d = 2.6);
        }
        // USB-C, SW21 (reset), and SW22 (power) top-wall cutouts
        top_edge_cutouts(-0.5, top_wall_h + 0.5);
    }
}

// --- Bottom case (tented 10 mm, under-PCB embedded circular magnets, flat desk base) ---
module bottom_case_half(is_right=false) {
    mirror([is_right ? 1 : 0, 0, 0])
    difference() {
        union() {
            // Tilted upper tray (floor + rim + PCB standoffs)
            translate([case_x_min, 0, 0])
            rotate([0, -tent_angle, 0])
            translate([-case_x_min, 0, 0]) {
                // Solid contoured floor
                linear_extrude(height = bottom_floor_t)
                    contoured_outer_2d();
                // Outer rim wall
                translate([0, 0, bottom_floor_t])
                    linear_extrude(height = cavity_h)
                        difference() {
                            contoured_outer_2d();
                            contoured_cavity_2d();
                        }
                // PCB support standoffs at the 6 interior M3 holes
                intersection() {
                    linear_extrude(height = bottom_floor_t + 1.8)
                        contoured_outer_2d();
                    for (h = left_holes_pcb) {
                        p = to_cad(h);
                        translate([p[0], p[1], bottom_floor_t])
                            cylinder(h = 1.8, d = 5.4);
                    }
                }
            }
            // Tenting wedge under the tilted floor, trimmed flat at z = 0
            intersection() {
                translate([-25, -25, 0])
                    cube([210, 210, 40]);
                translate([case_x_min, 0, 0])
                rotate([0, -tent_angle, 0])
                translate([-case_x_min, 0, -25])
                    linear_extrude(height = 25.5)
                        contoured_outer_2d();
            }
        }
        // Cutouts in tilted frame
        translate([case_x_min, 0, 0])
        rotate([0, -tent_angle, 0])
        translate([-case_x_min, 0, 0]) {
            // M3 through-holes + counterbores extending down through tenting wedge
            for (h = left_holes_pcb) {
                p = to_cad(h);
                translate([p[0], p[1], -20])
                    cylinder(h = bottom_floor_t + 22.5, d = 3.2);
                translate([p[0], p[1], -20])
                    cylinder(h = 21.2, d = 5.8);
            }
            // 4 circular magnet pockets embedded BELOW the PCB in the bottom floor/wedge
            for (m = left_magnets_pcb) {
                mp = to_cad([m[0], m[1]]);
                translate([mp[0], mp[1], bottom_floor_t - magnet_floor_depth])
                    cylinder(h = magnet_floor_depth + 0.5, d = m[2]);
            }
            // USB-C, SW21 (reset), and SW22 (power) through-wall cutouts
            top_edge_cutouts(bottom_floor_t + 0.6, cavity_h + 1.0);
        }
        // Flat-bottomed LiPo battery bay cut into the tenting wedge (world Z >= battery_floor_z)
        // Leaves a 1.4 mm solid desk floor and clears all 6 interior M3 standoffs.
        bp = to_cad(battery_bay_center_pcb);
        translate([bp[0] - battery_bay_w/2, bp[1] - battery_bay_l/2, battery_floor_z])
            cube([battery_bay_w, battery_bay_l, 15.0]);
        // Clear the underside JST courtyard down to the battery floor.
        intersection() {
            translate([-25, -25, battery_floor_z]) cube([210, 210, 40]);
            translate([case_x_min, 0, 0]) rotate([0, -tent_angle, 0])
                translate([-case_x_min, 0, 0]) {
                    c = to_cad(u1_center_pcb(is_right));
                    translate([c[0] - 3.85, c[1] - 4.70, -15])
                        cube([7.70, 9.40, 19]);
                }
        }
        // Wire routing channel from the battery bay to U1
        u1p = to_cad(u1_center_pcb(is_right));
        hull() {
            translate([bp[0] - 8.0, bp[1] - battery_bay_l/2 + 2.0, battery_floor_z + 3.0])
                cylinder(h = 12.0, d = 6.5);
            translate([u1p[0], u1p[1] + 4.0, battery_floor_z + 3.0])
                cylinder(h = 12.0, d = 6.5);
        }
    }
}

// --- Battery pack visualization (Typeractive 750 mAh 403450: 34 x 50 x 4.0 mm LiPo pouch) ---
module battery_pack_half(is_right=false) {
    mirror([is_right ? 1 : 0, 0, 0]) {
        bp = to_cad(battery_bay_center_pcb);
        color("LightGray")
        translate([bp[0] - 17.0, bp[1] - 25.0, battery_floor_z + 0.2])
            cube([34.0, 50.0, 4.0]);
        // Yellow Kapton tape strip across PCM end
        color("Gold")
        translate([bp[0] - 17.0, bp[1] - 25.0, battery_floor_z + 0.2])
            cube([34.0, 5.0, 4.1]);
    }
}

// --- PCB visualization (1.0 mm sculpted FR4 + USB1, SW21, SW22, U1, U2, U4, switches, modules) ---
module pcb_half(is_right=false) {
    mirror([is_right ? 1 : 0, 0, 0]) {
        // 1.0 mm green FR4 PCB sitting on standoffs (bottom_floor_t + 1.8 = 3.4 mm)
        color("ForestGreen")
        linear_extrude(height = 1.0)
            difference() {
                pcb_outline_2d();
                for (h = left_holes_pcb) {
                    p = to_cad(h);
                    translate([p[0], p[1]]) circle(d = 3.2);
                }
            }
        // USB1: HRO TYPE-C-31-M-12 SMD USB-C receptacle (Col 3 top, 8.94 x 7.30 x 3.16 mm)
        up = to_cad(usb_pcb);
        color("Silver")
        translate([up[0] - 4.47, up[1] - 3.65, 1.0])
            cube([8.94, 7.30, 3.16]);
        // SW21: tactile reset switch (red, Col 2 top)
        r1 = to_cad(sw21_pcb);
        color("Crimson")
        translate([r1[0] - 2.3, r1[1] - 1.5, 1.0])
            cube([4.6, 3.5, 2.5]);
        // SW22: slide power switch (amber, relocated to Col 4 top)
        p2 = to_cad(sw22_pcb);
        color("DarkOrange")
        translate([p2[0] - 4.3, p2[1] - 2.2, 1.0])
            cube([8.6, 4.4, 3.0]);
        // U1: battery JST-PH connector (white, tucked between SW19/SW20/SW24)
        b1 = to_cad(u1_center_pcb(is_right));
        color("WhiteSmoke")
        translate([b1[0] - 3.0, b1[1] - 4.0, -4.5])
            cube([6.0, 8.0, 4.5]);
        // U2: TP4054 LiPo charger IC
        c2 = to_cad(u2_pcb);
        color("DimGray")
        translate([c2[0] - 1.5, c2[1] - 1.5, 1.0])
            cube([3.0, 3.0, 1.2]);
        // U4: Holyiot 20046 MCU module
        u4p = to_cad([174.35, 54.0875]);
        color("DimGray")
        translate([u4p[0] - 8.3, u4p[1] - 11.0, 1.0])
            cube([16.6, 22.0, 2.2]);
        // 26 Kailh Choc V2 (PG1353) switches
        for (k = left_keys_pcb) {
            p = to_cad([k[0], k[1]]);
            color("DarkSlateGray")
            translate([p[0], p[1], 1.0 + 1.1])
                rotate([0, 0, -k[2]])
                    cube([13.8, 13.8, 2.2], center=true);
        }
        // Upper LCD module (both halves)
        lp = to_cad(lcd_center_pcb);
        color("MidnightBlue")
        translate([lp[0] - 7.4, lp[1] - 18.1, 1.0])
            cube([14.8, 36.2, 2.2]);
        // Lower module: Knob on left, Trackpad on right
        if (!is_right) {
            kp = to_cad(knob_center_pcb);
            color("Silver")
            translate([kp[0], kp[1], 1.0])
                cylinder(h = 6.5, d = 16.5);
        } else {
            tp = to_cad(trackpad_center_pcb);
            color("Black")
            translate([tp[0] - 7.4, tp[1] - 15.6, 1.0])
                cube([14.8, 31.2, 1.6]);
        }
    }
}

// --- Dispatch ---
if (part == "left_top") {
    top_case_half(false);
} else if (part == "left_bottom") {
    bottom_case_half(false);
} else if (part == "right_top") {
    top_case_half(true);
} else if (part == "right_bottom") {
    bottom_case_half(true);
} else if (part == "left_pcb") {
    pcb_half(false);
} else if (part == "right_pcb") {
    pcb_half(true);
} else {
    // Side-by-side preview (bottom case + LiPo battery in wedge + PCB + exploded top case)
    translate([-150, 0, 0]) {
        color("SlateGray") bottom_case_half(false);
        battery_pack_half(false);
        translate([case_x_min, 0, 0])
        rotate([0, -tent_angle, 0])
        translate([-case_x_min, 0, 0]) {
            translate([0, 0, bottom_floor_t + 1.8]) pcb_half(false);
            translate([0, 0, bottom_floor_t + cavity_h + 8]) color("LightSteelBlue", 0.85) top_case_half(false);
        }
    }
    translate([150, 0, 0]) {
        color("SlateGray") bottom_case_half(true);
        battery_pack_half(true);
        translate([-case_x_min, 0, 0])
        rotate([0, tent_angle, 0])
        translate([case_x_min, 0, 0]) {
            translate([0, 0, bottom_floor_t + 1.8]) pcb_half(true);
            translate([0, 0, bottom_floor_t + cavity_h + 8]) color("LightSteelBlue", 0.85) top_case_half(true);
        }
    }
}
