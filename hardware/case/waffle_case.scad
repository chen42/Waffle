// Waffle Split Keyboard - Low-Profile Contoured Case
// Parametric OpenSCAD model for 6-column + 2-thumb Choc PG1350 layout.
// Top and bottom case edges follow the column stagger of the keys (not flat).
// Left module bay: clickable rotary encoder / volume knob (mute/unmute).
// Right module bay: MTCH6102 capacitive trackpad.
//
// Render specific part from CLI:
//   openscad -D 'part="left_top"'    -o left_top_case.stl    waffle_case.scad
//   openscad -D 'part="left_bottom"' -o left_bottom_case.stl waffle_case.scad
//   openscad -D 'part="right_top"'   -o right_top_case.stl   waffle_case.scad
//   openscad -D 'part="right_bottom"'-o right_bottom_case.stl waffle_case.scad

part = "left_top"; // "left_top", "left_bottom", "right_top", "right_bottom", "preview"
$fn = 48;

// --- Dimensions (mm) ---
pitch = 19.05;
choc_cutout = 13.85;       // Kailh Choc PG1350 snap-in cutout
col_half_w = pitch / 2;    // 9.525 mm
key_pad_y = 10.5;          // Margin from key center to outer wall along Y
wall_t = 2.0;              // Perimeter wall thickness
plate_t = 1.5;             // Switch plate thickness (Choc low-profile)
bottom_floor_t = 1.6;      // Bottom case floor thickness
cavity_h = 4.2;            // Internal height for 1.0mm PCB + Choc sockets + LiPo
top_wall_h = 3.2;          // Top shell skirt height
outer_fillet = 3.2;        // Outer corner fillet radius
inner_fillet = 2.5;        // Concave transition fillet radius

// --- Coordinate helper ---
// Converts KiCad PCB coordinates (Y-down, origin at left PCB outer edge X=50.8, Y=139.924)
// into OpenSCAD 2D coordinates (Y-up).
pcb_x0 = 50.80;
pcb_y0 = 143.00;
function to_cad(pt) = [pt[0] - pcb_x0, pcb_y0 - pt[1]];

// --- Left half key centers (KiCad coordinates, mm) ---
// 6 columns x 4 rows + 2 thumb keys = 26 keys
// Col 5 (outermost) is 19.05 mm outside Col 0 and 1.0 mm lower (+1.0 in KiCad Y).
left_keys_pcb = [
    // Col 5 (outermost, new)
    [60.55,  66.6875], [60.55,  85.7375], [60.55, 104.7875], [60.55, 123.8375],
    // Col 0
    [79.60,  65.6875], [79.60,  84.7375], [79.60, 103.7875], [79.60, 122.8375],
    // Col 1
    [98.65,  56.1625], [98.65,  75.2125], [98.65,  94.2625], [98.65, 113.3125],
    // Col 2
    [117.70, 51.4000], [117.70, 70.4500], [117.70, 89.5000], [117.70, 108.5500],
    // Col 3
    [136.75, 56.1625], [136.75, 75.2125], [136.75, 94.2625], [136.75, 113.3125],
    // Col 4
    [155.80, 56.1625], [155.80, 75.2125], [155.80, 94.2625], [155.80, 113.3125],
    // Thumb keys (SW24, SW25)
    [155.80, 132.3625], [174.85, 132.3625]
];

// M3 mounting hole centers (KiCad PCB coordinates, mm)
left_holes_pcb = [
    [74.300, 130.500],
    [107.350, 65.699],
    [107.350, 103.799],
    [146.275, 65.699],
    [146.275, 103.799]
];

// USB-C port center (KiCad PCB coordinates)
usb_pcb = [134.35, 43.83];

// Module bay center (KiCad PCB coordinates): knob on left, trackpad on right
module_center_pcb = [174.85, 86.0];

// --- Contoured 2D outer silhouette (follows key column stagger top & bottom) ---
module column_block_pcb(xc, y_top, y_bot, extra_w=0) {
    w = pitch + extra_w;
    p_top = to_cad([xc, y_top]);
    p_bot = to_cad([xc, y_bot]);
    h = p_top[1] - p_bot[1];
    translate([p_bot[0] - w/2, p_bot[1]])
        square([w, h]);
}

module raw_contoured_2d() {
    union() {
        // Col 5 (outermost, 1.0 mm lower than Col 0)
        column_block_pcb(60.55,  66.6875 - key_pad_y, 123.8375 + key_pad_y, extra_w=2.4);
        // Col 0
        column_block_pcb(79.60,  65.6875 - key_pad_y, 122.8375 + key_pad_y, extra_w=0.4);
        // Col 1
        column_block_pcb(98.65,  56.1625 - key_pad_y, 113.3125 + key_pad_y, extra_w=0.4);
        // Col 2 (middle finger, highest arch)
        column_block_pcb(117.70, 51.4000 - key_pad_y, 108.5500 + key_pad_y, extra_w=0.4);
        // Col 3 (includes USB-C clearance at top)
        column_block_pcb(136.75, 44.0000 - 3.0,       113.3125 + key_pad_y, extra_w=0.4);
        // Col 4 + thumb SW24
        column_block_pcb(155.80, 56.1625 - key_pad_y, 132.3625 + key_pad_y, extra_w=0.4);
        // Inner module bay + thumb SW25
        column_block_pcb(174.85, 44.0000 - 3.0,       132.3625 + key_pad_y, extra_w=2.4);
    }
}

module contoured_outer_2d() {
    // Smooth concave transitions then outer corners
    offset(r = outer_fillet)
        offset(r = -outer_fillet)
            offset(r = -inner_fillet)
                offset(r = inner_fillet)
                    raw_contoured_2d();
}

module contoured_cavity_2d() {
    offset(r = -wall_t)
        contoured_outer_2d();
}

// --- Top case (switch plate + perimeter skirt + module opening) ---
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
            for (h = left_holes_pcb) {
                p = to_cad(h);
                translate([p[0], p[1], 0])
                    cylinder(h = top_wall_h, d = 5.4);
            }
        }
        // 26 Kailh Choc PG1350 switch cutouts
        for (k = left_keys_pcb) {
            p = to_cad(k);
            translate([p[0] - choc_cutout/2, p[1] - choc_cutout/2, top_wall_h - 0.5])
                cube([choc_cutout, choc_cutout, plate_t + 1.0]);
        }
        // Module opening: circular knob opening on left, rectangular trackpad window on right
        mp = to_cad(module_center_pcb);
        if (!is_right) {
            // Left half: clickable rotary encoder / volume knob opening (18 mm bore)
            translate([mp[0], mp[1], top_wall_h - 0.5])
                cylinder(h = plate_t + 1.0, d = 18.0);
        } else {
            // Right half: trackpad active surface window (18 x 54 mm)
            translate([mp[0] - 9.0, mp[1] - 27.0, top_wall_h - 0.5])
                cube([18.0, 54.0, plate_t + 1.0]);
        }
        // M3 threaded insert / tap holes in bosses
        for (h = left_holes_pcb) {
            p = to_cad(h);
            translate([p[0], p[1], -0.2])
                cylinder(h = top_wall_h + 0.2, d = 2.6);
        }
        // USB-C cutout on top wall
        up = to_cad(usb_pcb);
        translate([up[0] - 5.0, up[1] + 2.0, -0.5])
            cube([10.0, 8.0, top_wall_h + 0.5]);
    }
}

// --- Bottom case (contoured tray + M3 countersunk screw holes) ---
module bottom_case_half(is_right=false) {
    mirror([is_right ? 1 : 0, 0, 0])
    difference() {
        union() {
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
            // PCB support standoffs at M3 holes
            for (h = left_holes_pcb) {
                p = to_cad(h);
                translate([p[0], p[1], bottom_floor_t])
                    cylinder(h = 1.8, d = 5.4);
            }
        }
        // M3 through-holes + bottom countersinks
        for (h = left_holes_pcb) {
            p = to_cad(h);
            translate([p[0], p[1], -0.2])
                cylinder(h = bottom_floor_t + 2.5, d = 3.2);
            translate([p[0], p[1], -0.1])
                cylinder(h = 1.2, d1 = 5.8, d2 = 3.2);
        }
        // USB-C clearance notch in top wall
        up = to_cad(usb_pcb);
        translate([up[0] - 5.0, up[1] + 2.0, bottom_floor_t + 0.8])
            cube([10.0, 8.0, cavity_h + 1.0]);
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
} else {
    // Side-by-side preview
    translate([-150, 0, 0]) {
        color("SlateGray") bottom_case_half(false);
        translate([0, 0, bottom_floor_t + cavity_h + 1]) color("LightSteelBlue") top_case_half(false);
    }
    translate([150, 0, 0]) {
        color("SlateGray") bottom_case_half(true);
        translate([0, 0, bottom_floor_t + cavity_h + 1]) color("LightSteelBlue") top_case_half(true);
    }
}
