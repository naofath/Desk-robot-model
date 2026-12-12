// ============================================================================
// Rugged Deskimon V2 - Kid-Proof Desktop Robot Toy (Booted Arch Edition)
// Mechanical & Enclosure CAD for 1.28" GC9A01 + ESP32-C3 + TP4056 + 500mAh LiPo
// Coordinate System:
//   X: Robot Right (-X) to Robot Left (+X) [Viewer Left = -X, Viewer Right = +X]
//   Y: Front Face (-Y) to Back Face (+Y)
//   Z: Desk Plane (Z = 0) to Top (+Z)
// Strictly ASCII comments and identifiers. Ready for F5 Preview / F6 STL Export.
// ============================================================================

// --- 1. EXPORT & PREVIEW MODE ---
// Options: "all_preview", "cutaway", "body", "head_back", "bottom_plate"
PART_TO_RENDER = "all_preview";

// Visual/silhouette options matching reference image (all kid-proof & solid)
INCLUDE_CAT_EARS    = true;   // Chunky blended cat ears on head crown
INCLUDE_CAT_TAIL    = true;   // Thick curled tail on +X hip
INCLUDE_PAW_EMBLEM  = true;   // Shallow 0.6mm chest paw engraving above buzzer
SHOW_MOCK_HARDWARE  = true;   // Ghosted electronics in preview & cutaway only

// --- 2. GLOBAL PARAMETERS & TOLERANCES ---
tol      = 0.35;              // 3D printing clearance tolerance (mm)
wall_min = 3.5;               // Minimum structural wall thickness (mm)
eps      = 0.05;              // Boolean overlap to prevent coplanar faces
$fn      = $preview ? 48 : 84;

// --- 3. FASTENER SPECS (M3 COUNTERSUNK) ---
M3_PILOT_D = 2.65;            // Self-tapping pilot hole diameter
M3_THRU_D  = 3.30;            // Clearance through-hole diameter
M3_CSK_D   = 6.00;            // Countersunk head outer diameter
M3_CSK_H   = 1.80;            // Countersunk head depth
M3_TOOL_D  = 6.60;            // Screw head & driver access bore through boot

// --- 4. VERTICAL ARCHITECTURE (LEGS ARCH + TORSO + HEAD) ---
ARCH_H          = 15.5;       // Open arch gap height between boots (Z = 0..10.5)
PLATE_T         = 3.5;        // Bottom plate structural flange thickness
CAV_Z0          = ARCH_H + PLATE_T; // 14.0mm: internal torso floor
CAV_H           = 46.5;       // Torso interior height (Z = 14.0 to 60.5)
CAV_Z_TOP       = CAV_Z0 + CAV_H;   // 60.5mm: internal torso ceiling
HEAD_Z          = 93.0;       // Head center Z (snug proportions matching photo)

// --- 5. HEAD & DISPLAY SPECS (1.28" GC9A01) ---
HEAD_R          = 31.5;       // Outer radius (63mm diameter)
HEAD_DEPTH      = 42.0;       // Total head depth (Y = -21 to +21)
BEZEL_RAISE     = 2.5;        // Protective front bezel protrusion
VIEW_D          = 32.6;       // Front viewing opening diameter
ACRYLIC_D       = 36.4;       // Slot for 36mm x 2mm acrylic protector
ACRYLIC_DEPTH   = 2.2;        // Slot depth
PCB_CAVITY_D    = 39.5;       // Fits 38mm round GC9A01 PCB with tolerance
FRONT_LIP_THICK = 1.5;        // Retainer lip thickness behind front face

// Head Back Cover
HEAD_BACK_R     = 25.5;       // Circular cover radius (51mm diameter)
HEAD_BACK_T     = 3.5;        // Cover thickness
HEAD_SCREW_X    = 21.2;       // Left/Right M3 screw offset from center

// --- 6. TORSO, NECK & INTERNAL CAVITY SPECS ---
CAV_W           = 46.0;       // Torso interior width
CAV_D           = 34.0;       // Torso interior depth
CAV_R           = 7.0;        // Interior corner radius
NECK_CHAN_D     = 24.0;       // Vertical wire channel diameter
DIVIDER_T       = 2.0;        // Internal battery divider wall thickness
DIVIDER_Y       = 5.5;        // Center Y of divider (rear LiPo, front MCU)
DIVIDER_H       = 38.5;       // Leaves 8mm wire pass-through at cavity top

// --- 7. BOTTOM PLATE, CHUNKY BOOTS & TP4056 SPECS ---
PLATE_W         = 58.0;       // Bottom plate flange width
PLATE_D         = 44.0;       // Bottom plate flange depth
PLATE_R         = 9.0;        // Bottom plate corner radius
PLATE_SCREW_X   = 21.5;       // Left/Right M3 screw X offset (inside boots)
PLATE_SCREW_Y   = -1.5;       // M3 screw Y offset (centered in boot ankle)

TP4056_PCB_W    = 17.2;       // Nominal TP4056 PCB width
TP4056_PCB_T    = 1.6;        // Nominal TP4056 PCB thickness
TP4056_Y        = -1.5;       // Centered in arch & front torso compartment
TP4056_RAIL_H   = 22.0;       // Vertical guide rail height above plate floor

// --- 8. SOUND (12mm BUZZER) & SWITCH (SS-12D00) SPECS ---
BUZZER_Z        = 36.0;       // Center Z of buzzer and pinholes on belly
BUZZER_D        = 12.0;       // 12mm passive buzzer diameter
BUZZER_PIN_D    = 1.6;        // Pinhole diameter
BUZZER_PIN_SP   = 4.5;        // Pinhole horizontal spacing

SWITCH_Z        = 31.0;       // Under right arm (-X armpit area, clear of boss)
SWITCH_Y        = -2.0;       // Slight forward offset for easy finger reach

// ============================================================================
// UTILITY MODULES
// ============================================================================

module rounded_rect_2d(w, d, r) {
    offset(r = r)
        square([w - 2 * r, d - 2 * r], center = true);
}

module stadium_2d(w, d) {
    r = min(w, d) / 2 - 0.01;
    rounded_rect_2d(w, d, r);
}

// M3 countersunk screw hole along +Z (countersink opens at Z = 0)
module m3_csk_hole_z(h_total) {
    union() {
        translate([0, 0, -eps])
            cylinder(h = eps, d = M3_CSK_D);
        cylinder(h = M3_CSK_H, d1 = M3_CSK_D, d2 = M3_THRU_D);
        translate([0, 0, -eps])
            cylinder(h = h_total + 2 * eps, d = M3_THRU_D);
    }
}

// ============================================================================
// EXTERIOR GEOMETRY MODULES (HEAD, TORSO, ARMS, TAIL)
// ============================================================================

// Rounded pillow-profile head centered at origin (revolved around Y axis)
module head_outer_shell() {
    r_front = 10.0; // Generous cute front curve
    r_back  = 4.0;  // Clean flush rim for rear cover
    half_d  = HEAD_DEPTH / 2;

    rotate([90, 0, 0])
        rotate_extrude()
            intersection() {
                translate([0, -half_d - 5])
                    square([HEAD_R + 5, HEAD_DEPTH + 10]);
                hull() {
                    // Back flat face (maps to +Y)
                    translate([0, -half_d])
                        square([HEAD_R - r_back, r_back]);
                    translate([HEAD_R - r_back, -half_d + r_back])
                        circle(r = r_back);
                    // Front pillow curve (maps to -Y)
                    translate([HEAD_R - r_front, half_d - r_front])
                        circle(r = r_front);
                    translate([0, half_d - r_front])
                        square([HEAD_R - r_front, r_front]);
                }
            }
}

// Raised 2.5mm protective front display bezel
module front_display_bezel() {
    bezel_od = 41.2;
    bezel_r  = bezel_od / 2;
    lip_r    = 1.4;
    y_start  = HEAD_DEPTH / 2 - 2.0; // Embeds 2mm into head face
    y_tip    = HEAD_DEPTH / 2 + BEZEL_RAISE;

    rotate([90, 0, 0])
        rotate_extrude()
            intersection() {
                translate([0, y_start - 1])
                    square([bezel_r + 2, (y_tip - y_start) + 2]);
                hull() {
                    translate([0, y_start])
                        square([bezel_r, 1.0]);
                    translate([bezel_r - lip_r, y_tip - lip_r])
                        circle(r = lip_r);
                    translate([0, y_tip - lip_r])
                        square([bezel_r - lip_r, lip_r]);
                }
            }
}

// Double-layered rounded headphone ear pods on sides of head
module head_ear_pods() {
    for (sx = [-1, 1]) {
        scale([sx, 1, 1]) {
            // Inner cushion pad
            translate([HEAD_R - 1.0, 0, HEAD_Z])
                scale([0.55, 0.92, 1.12])
                    sphere(r = 16.2);
            // Outer rounded ear cup dome
            translate([HEAD_R + 5.2, 0, HEAD_Z])
                scale([0.44, 0.72, 0.88])
                    sphere(r = 13.5);
        }
    }
}

// Chunky, non-fragile blended cat ears on top of head
module head_cat_ears() {
    for (sx = [-1, 1]) {
        scale([sx, 1, 1]) {
            hull() {
                translate([9.0, 0, HEAD_Z + 21.5])
                    scale([1.0, 0.80, 1.0])
                        sphere(r = 9.8);
                translate([22.5, 0, HEAD_Z + 15.5])
                    scale([1.0, 0.80, 1.0])
                        sphere(r = 9.2);
                translate([20.2, 0, HEAD_Z + 30.2])
                    scale([1.0, 0.82, 1.0])
                        sphere(r = 5.6);
            }
        }
    }
}

// Reinforced neck collar smoothly joining torso to head
module reinforced_neck() {
    hull() {
        translate([0, 0, CAV_Z_TOP - 1.0])
            cylinder(h = 2.0, r = 21.0);
        translate([0, 0, CAV_Z_TOP + 3.0])
            cylinder(h = 2.0, r = 18.8);
        translate([0, 0, CAV_Z_TOP + 9.0])
            cylinder(h = 2.0, r = 21.5);
    }
}

// Smooth chubby pear-shaped torso starting at hip seam (Z = ARCH_H = 10.5mm)
// Maintains >= 3.9mm wall around 58x44 plate recess and >= 4.0mm around cavity
module torso_outer_shell() {
    hull() {
        // Lower hip skirt wrapping flush around 58x44 bottom plate flange
        translate([0, 0, ARCH_H])
            linear_extrude(height = 5.0)
                rounded_rect_2d(66.5, 52.5, 13.0);
        // Plump lower-mid belly bulge
        translate([0, 0, 26.0])
            linear_extrude(height = 1.0)
                rounded_rect_2d(69.5, 53.5, 16.0);
        // Mid belly curve
        translate([0, 0, 38.0])
            linear_extrude(height = 1.0)
                rounded_rect_2d(68.0, 52.5, 16.0);
        // Upper chest taper
        translate([0, 0, 54.0])
            linear_extrude(height = 1.0)
                rounded_rect_2d(60.0, 46.0, 13.5);
        // Smooth rounded shoulder transition above Z = 60.5 cavity
        translate([0, 0, 60.5])
            linear_extrude(height = 1.0)
                rounded_rect_2d(56.0, 43.0, 11.5);
        // Soft shoulder crown (4.0mm ceiling thickness above cavity)
        translate([0, 0, 64.0])
            linear_extrude(height = 0.5)
                rounded_rect_2d(50.0, 38.5, 10.5);
    }
}

// Stubby rounded arms tucked smoothly into upper torso, shielding switch
module angled_arms() {
    for (sx = [-1, 1]) {
        scale([sx, 1, 1]) {
            hull() {
                // Soft shoulder root blended into rounded upper torso
                translate([24.5, 0.0, 55.0])
                    scale([1.0, 0.92, 1.05])
                        sphere(r = 9.4);
                // Mid arm curve
                translate([34.0, -1.5, 45.5])
                    scale([1.0, 0.90, 1.0])
                        sphere(r = 8.6);
                // Cute rounded mitten tip (41.0 + 8.0 = 49.0 -> 98mm span)
                translate([41.0, -3.0, 37.5])
                    scale([1.0, 0.88, 1.0])
                        sphere(r = 8.0);
            }
        }
    }
}

// Stout curled cat tail on +X hip (kept >= ARCH_H so body prints flat on bed)
module chunky_cat_tail() {
    intersection() {
        translate([-60, -60, ARCH_H])
            cube([120, 120, 60]);
        union() {
            hull() {
                translate([23.0, 14.0, 18.0]) sphere(r = 7.2);
                translate([34.5, 12.0, 16.8]) sphere(r = 6.2);
            }
            hull() {
                translate([34.5, 12.0, 16.8]) sphere(r = 6.2);
                translate([41.5, 8.5, 25.5])  sphere(r = 6.0);
            }
            hull() {
                translate([41.5, 8.5, 25.5])  sphere(r = 6.0);
                translate([41.8, 6.0, 34.0])  sphere(r = 6.6);
            }
        }
    }
}

// Shallow 0.6mm decorative chest paw engraving matching reference image
module chest_paw_engraving() {
    // Follows front chest slope between Z = 38 (Y = -26.25) and Z = 54 (Y = -23.0)
    slope_deg = atan2(3.25, 16.0);
    z_paw     = 48.0;
    y_surface = -26.25 + 3.25 * (z_paw - 38.0) / 16.0;

    translate([0, y_surface, z_paw])
        rotate([90 - slope_deg, 0, 0])
            translate([0, 0, -0.6])
                linear_extrude(height = 3.5) {
                    // Main central pad
                    translate([0, -1.6])
                        scale([1.25, 0.95])
                            circle(r = 2.6);
                    // Four toe beans
                    translate([-3.8, 1.4]) rotate([0, 0, 22])  scale([0.85, 1.15]) circle(r = 1.25);
                    translate([-1.4, 2.8]) rotate([0, 0, 8])   scale([0.85, 1.15]) circle(r = 1.30);
                    translate([ 1.4, 2.8]) rotate([0, 0, -8])  scale([0.85, 1.15]) circle(r = 1.30);
                    translate([ 3.8, 1.4]) rotate([0, 0, -22]) scale([0.85, 1.15]) circle(r = 1.25);
                }
}

// ============================================================================
// INTERNAL CAVITIES, BOSSES & CUTOUTS
// ============================================================================

// All subtracted cavities inside the main unibody
module main_body_cavities() {
    y_head_front    = -HEAD_DEPTH / 2;                  // -21.0
    y_acrylic_front = y_head_front + FRONT_LIP_THICK;   // -19.5
    y_pcb_front     = y_acrylic_front + ACRYLIC_DEPTH;  // -17.3
    y_back_recess   = HEAD_DEPTH / 2 - HEAD_BACK_T;     // +17.5

    // 1. Head Display & Rear Cover Cutouts
    translate([0, 0, HEAD_Z]) {
        // Front viewing opening (32.6mm dia through bezel and retainer lip)
        translate([0, y_head_front - BEZEL_RAISE - eps, 0])
            rotate([-90, 0, 0])
                cylinder(h = BEZEL_RAISE + FRONT_LIP_THICK + 2 * eps, d = VIEW_D);

        // Acrylic protector slot (36.4mm dia x 2.2mm deep)
        translate([0, y_acrylic_front - eps, 0])
            rotate([-90, 0, 0])
                cylinder(h = ACRYLIC_DEPTH + 2 * eps, d = ACRYLIC_D);

        // Display PCB & rear wiring cavity (39.5mm dia)
        translate([0, y_pcb_front - eps, 0])
            rotate([-90, 0, 0])
                cylinder(h = (y_back_recess - y_pcb_front) + 2 * eps, d = PCB_CAVITY_D);

        // Flush rear head cover recess (25.5 + tol radius, 3.5 + 0.15mm deep)
        translate([0, y_back_recess - 0.15, 0])
            rotate([-90, 0, 0])
                cylinder(h = HEAD_BACK_T + 1.5, r = HEAD_BACK_R + tol);
    }

    // 2. Neck vertical wire channel (24mm dia)
    translate([0, 0, CAV_Z_TOP - 2.0])
        cylinder(h = (HEAD_Z - PCB_CAVITY_D / 2) - CAV_Z_TOP + 8.0, d = NECK_CHAN_D);

    // 3. Main Torso Cavity (46 x 34 x 46.5mm, Z = 14.0 to 60.5)
    translate([0, 0, CAV_Z0 - eps])
        linear_extrude(height = CAV_H + eps)
            rounded_rect_2d(CAV_W, CAV_D, CAV_R);

    // 4. Flush Bottom Plate Recess (58 x 44mm + tol, Z = 10.5 to 14.15mm)
    translate([0, 0, ARCH_H - eps])
        linear_extrude(height = PLATE_T + 0.15 + eps)
            rounded_rect_2d(PLATE_W + 2 * tol, PLATE_D + 2 * tol, PLATE_R + tol);

    // 5. Buzzer 3x Front Pinholes (1.6mm dia, spaced 4.5mm apart at Z = 36mm)
    for (ix = [-1, 0, 1]) {
        translate([ix * BUZZER_PIN_SP, -30.0, BUZZER_Z])
            rotate([-90, 0, 0])
                cylinder(h = 16.0, d = BUZZER_PIN_D);
    }

    // 6. SS-12D00 Slide Switch Recessed Pocket under Right Arm (-X, Z = 31mm)
    // Outer protective finger pocket (recessed ~5.5mm inside outer wall)
    translate([-38.0, SWITCH_Y, SWITCH_Z])
        rotate([0, 90, 0])
            linear_extrude(height = 9.0)
                rounded_rect_2d(10.5, 15.0, 3.5);
    // Slider actuator slot through retaining web
    translate([-29.2, SWITCH_Y, SWITCH_Z])
        rotate([0, 90, 0])
            linear_extrude(height = 3.4)
                rounded_rect_2d(3.2, 7.2, 0.8);
    // Internal switch body seat (opens cleanly into -23mm torso cavity)
    translate([-26.0, SWITCH_Y, SWITCH_Z])
        rotate([0, 90, 0])
            linear_extrude(height = 3.6)
                rounded_rect_2d(5.2, 9.4, 0.6);

    // 7. Optional Shallow Chest Paw Emblem
    if (INCLUDE_PAW_EMBLEM) {
        chest_paw_engraving();
    }
}

// Internal structural features added inside cavities (bosses, divider, buzzer ring)
module main_body_internals() {
    y_back_recess = HEAD_DEPTH / 2 - HEAD_BACK_T;

    // 1. Internal 2mm Battery Divider Wall (separates rear LiPo from front MCU)
    translate([0, DIVIDER_Y, CAV_Z0 + DIVIDER_H / 2])
        cube([CAV_W + 1.0, DIVIDER_T, DIVIDER_H], center = true);

    // 2. Internal 12mm Buzzer Locating Cradle on Front Belly Wall
    translate([0, -CAV_D / 2, BUZZER_Z])
        rotate([-90, 0, 0])
            difference() {
                cylinder(h = 3.5, d = BUZZER_D + 2 * tol + 3.6);
                translate([0, 0, -eps])
                    cylinder(h = 3.5 + 2 * eps, d = BUZZER_D + tol);
                // Bottom notch for buzzer leads
                translate([-3.0, 3.5, -eps])
                    cube([6.0, 6.0, 3.5 + 2 * eps]);
            }

    // 3. Bottom Plate M3 Screw Bosses (stops at Z = 23.5mm, clear of switch)
    for (sx = [-1, 1]) {
        translate([sx * PLATE_SCREW_X, PLATE_SCREW_Y, CAV_Z0])
            cylinder(h = 9.5, r = 4.2);
    }

    // 4. Head Back Cover M3 Screw Bosses (behind GC9A01 PCB plane)
    for (sx = [-1, 1]) {
        translate([sx * HEAD_SCREW_X, y_back_recess - 11.5, HEAD_Z])
            rotate([-90, 0, 0])
                cylinder(h = 11.5, r = 3.6);
    }
}

// Self-tapping M3 pilot holes cut last so they are never occluded
module main_body_pilot_holes() {
    y_back_recess = HEAD_DEPTH / 2 - HEAD_BACK_T;

    // Bottom plate M3 pilot holes (2.65mm dia x 8.5mm deep)
    for (sx = [-1, 1]) {
        translate([sx * PLATE_SCREW_X, PLATE_SCREW_Y, CAV_Z0 - eps])
            cylinder(h = 8.5 + eps, d = M3_PILOT_D);
    }

    // Head back cover M3 pilot holes (2.65mm dia x 9.5mm deep)
    for (sx = [-1, 1]) {
        translate([sx * HEAD_SCREW_X, y_back_recess - 9.5, HEAD_Z])
            rotate([-90, 0, 0])
                cylinder(h = 9.5 + 0.5, d = M3_PILOT_D);
    }
}

// ============================================================================
// PRINTABLE PART 1: MAIN UNIBODY (HEAD + NECK + TORSO + ARMS + TAIL)
// ============================================================================

module part_body() {
    difference() {
        union() {
            difference() {
                union() {
                    // Head assembly
                    translate([0, 0, HEAD_Z]) {
                        head_outer_shell();
                        front_display_bezel();
                    }
                    head_ear_pods();
                    if (INCLUDE_CAT_EARS) head_cat_ears();

                    // Neck, rounded torso, arms, and tail
                    reinforced_neck();
                    torso_outer_shell();
                    angled_arms();
                    if (INCLUDE_CAT_TAIL) chunky_cat_tail();
                }
                main_body_cavities();
            }
            main_body_internals();
        }
        main_body_pilot_holes();
    }
}

// ============================================================================
// PRINTABLE PART 2: CIRCULAR REAR HEAD COVER (PRINT ORIENTATION: FLAT ON Z = 0)
// ============================================================================

module part_head_back() {
    difference() {
        cylinder(h = HEAD_BACK_T, r = HEAD_BACK_R);
        for (sx = [-1, 1]) {
            translate([sx * HEAD_SCREW_X, 0, 0])
                m3_csk_hole_z(HEAD_BACK_T);
        }
    }
}

// ============================================================================
// PRINTABLE PART 3: CHUNKY ARCHED BOOTS + BOTTOM BASE PLATE + TP4056 HOLDER
// Prints upright on flat boot soles (Z = 0).
// Features a 17.4mm wide x 10.5mm tall open arch between the two boots with
// the recessed USB-C charging port centered right between the two legs.
// ============================================================================

module chunky_boot_legs() {
    intersection() {
        // Keep strictly between Z = 0 (flat sole) and Z = ARCH_H + 1 (fuses into plate)
        translate([-60, -60, 0])
            cube([120, 120, ARCH_H + 1.0]);

        for (sx = [-1, 1]) {
            scale([sx, 1, 1]) {
                union() {
                    // 1. Upper leg / ankle column (X = 9.2 to 28.8 -> 18.4mm ankle gap)
                    hull() {
                        translate([19.0, -1.5, ARCH_H - 0.2])
                            linear_extrude(height = 1.2)
                                rounded_rect_2d(19.6, 28.0, 8.5);
                        translate([19.0, -2.0, 5.2])
                            linear_extrude(height = 1.2)
                                rounded_rect_2d(19.2, 27.0, 8.5);
                    }

                    // 2. Cute flared rounded boot shoe (X = 8.7 to 29.7 -> 17.4mm gap)
                    hull() {
                        // Dead-flat sole at Z = 0
                        translate([19.2, -3.5, 0.0])
                            linear_extrude(height = 2.4)
                                rounded_rect_2d(21.0, 32.0, 9.5);
                        // Plump rounded boot bumper mid-band
                        translate([19.2, -3.5, 4.2])
                            linear_extrude(height = 1.0)
                                rounded_rect_2d(21.4, 32.4, 9.8);
                        // Soft domed top cuff curving into ankle
                        translate([19.1, -2.8, 7.2])
                            linear_extrude(height = 0.6)
                                rounded_rect_2d(18.6, 28.4, 8.5);
                    }

                    // 3. Soft fillet flare blending inner leg into arch roof
                    hull() {
                        translate([19.0, -1.5, ARCH_H - 1.5])
                            linear_extrude(height = 2.0)
                                rounded_rect_2d(21.2, 29.5, 9.2);
                        translate([19.0, -1.5, ARCH_H - 3.2])
                            linear_extrude(height = 1.0)
                                rounded_rect_2d(19.2, 27.5, 8.5);
                    }
                }
            }
        }
    }
}

module part_bottom_plate() {
    slot_w    = TP4056_PCB_W + tol;        // 17.55mm PCB width slot
    slot_t    = TP4056_PCB_T + tol + 0.2;  // 2.15mm PCB thickness slot
    rail_wall = 2.0;                       // Outer spine thickness
    lip_wall  = 1.7;                       // Front/back retaining lip thickness
    lip_grip  = 1.8;                       // Lip inward overlap onto PCB edges

    difference() {
        union() {
            // 1. Two chunky boots with open central arch (Z = 0 to 10.5mm)
            chunky_boot_legs();

            // 2. Exact 58 x 44 x 3.5mm (R = 9mm) stepped mating flange (Z = 10.5 to 14.0mm)
            translate([0, 0, ARCH_H])
                linear_extrude(height = PLATE_T)
                    rounded_rect_2d(PLATE_W, PLATE_D, PLATE_R);

            // 3. Integrated vertical TP4056 C-channel guide rails (Z = 14.0 to 36.0mm)
            translate([0, TP4056_Y, CAV_Z0]) {
                for (sx = [-1, 1]) {
                    scale([sx, 1, 1]) {
                        // Outer vertical spine
                        translate([slot_w / 2, -(slot_t / 2 + lip_wall), 0])
                            cube([rail_wall, slot_t + 2 * lip_wall, TP4056_RAIL_H]);
                        // Front retaining lip
                        translate([slot_w / 2 - lip_grip, -(slot_t / 2 + lip_wall), 0])
                            cube([lip_grip + rail_wall, lip_wall, TP4056_RAIL_H]);
                        // Back retaining lip
                        translate([slot_w / 2 - lip_grip, slot_t / 2, 0])
                            cube([lip_grip + rail_wall, lip_wall, TP4056_RAIL_H]);
                        // Small base gusset for rail rigidity
                        translate([slot_w / 2 + rail_wall - 0.1, -(slot_t / 2 + lip_wall), 0])
                            cube([1.6, slot_t + 2 * lip_wall, 4.0]);
                    }
                }
            }
        }

        // 2x Recessed M3 screw bores through boots + countersink on 3.5mm plate
        for (sx = [-1, 1]) {
            translate([sx * PLATE_SCREW_X, PLATE_SCREW_Y, 0]) {
                // Clean vertical access bore from boot sole up to plate underside
                translate([0, 0, -eps])
                    cylinder(h = ARCH_H + 2 * eps, d = M3_TOOL_D);
                // M3 countersunk hole seated on the 3.5mm plate (uses M3x10mm screws)
                translate([0, 0, ARCH_H])
                    m3_csk_hole_z(PLATE_T);
            }
        }

        // Flush recessed Type-C charging port cutout centered right between the two legs
        translate([0, TP4056_Y, ARCH_H]) {
            // Through-slot for USB-C metal shell (10.5 x 4.6mm)
            translate([0, 0, -eps])
                linear_extrude(height = PLATE_T + 2 * eps)
                    stadium_2d(10.5, 4.6);
            // Underside flush plug relief well (14.5 x 8.4 x 1.4mm deep in arch ceiling)
            translate([0, 0, -eps])
                linear_extrude(height = 1.4 + eps)
                    stadium_2d(14.5, 8.4);
        }
    }
}

// ============================================================================
// OPTIONAL MOCK HARDWARE (FOR PREVIEW & CUTAWAY CLEARANCE CHECKS ONLY)
// ============================================================================

module mock_hardware() {
    y_acrylic_front = -HEAD_DEPTH / 2 + FRONT_LIP_THICK;
    y_pcb_front     = y_acrylic_front + ACRYLIC_DEPTH;

    // Clear 36mm x 2mm acrylic lens
    color([0.7, 0.9, 1.0, 0.45])
        translate([0, y_acrylic_front + 0.1, HEAD_Z])
            rotate([-90, 0, 0])
                cylinder(h = 2.0, d = 36.0);

    // 1.28" GC9A01 round display & 38mm PCB
    color([0.1, 0.1, 0.15])
        translate([0, y_pcb_front + 0.1, HEAD_Z])
            rotate([-90, 0, 0])
                cylinder(h = 2.0, d = 32.4);
    color([0.1, 0.45, 0.25])
        translate([0, y_pcb_front + 2.1, HEAD_Z])
            rotate([-90, 0, 0])
                cylinder(h = 1.6, d = 38.0);

    // 3.7V 500mAh LiPo battery in rear compartment
    color([0.75, 0.78, 0.82])
        translate([0, DIVIDER_Y + DIVIDER_T / 2 + 4.5, CAV_Z0 + 19.0])
            cube([30.0, 6.5, 35.0], center = true);

    // TP4056 Type-C board standing in guide rails right above the leg arch
    color([0.12, 0.35, 0.72])
        translate([0, TP4056_Y, CAV_Z0 + 13.0])
            cube([TP4056_PCB_W, TP4056_PCB_T, 26.0], center = true);

    // 12mm passive buzzer seated on front belly wall
    color([0.18, 0.18, 0.20])
        translate([0, -CAV_D / 2, BUZZER_Z])
            rotate([-90, 0, 0])
                cylinder(h = 9.5, d = BUZZER_D);

    // SS-12D00 slide switch in right armpit pocket
    color([0.65, 0.65, 0.70])
        translate([-24.0, SWITCH_Y, SWITCH_Z])
            cube([4.4, 8.6, 4.4], center = true);
    color([0.15, 0.15, 0.15])
        translate([-28.2, SWITCH_Y, SWITCH_Z])
            cube([4.0, 2.0, 2.0], center = true);
}

// ============================================================================
// ASSEMBLED VIEW & RENDER DISPATCHER
// ============================================================================

module assembled_robot() {
    color([0.97, 0.94, 0.90])
        part_body();

    color([0.82, 0.86, 0.90])
        translate([0, HEAD_DEPTH / 2, HEAD_Z])
            rotate([90, 0, 0])
                part_head_back();

    color([0.94, 0.91, 0.87])
        part_bottom_plate();

    if (SHOW_MOCK_HARDWARE) {
        mock_hardware();
    }
}

if (PART_TO_RENDER == "all_preview") {
    assembled_robot();
} else if (PART_TO_RENDER == "cutaway") {
    // Slices along YZ midplane (removes +X half) to inspect internal cavities,
    // leg arch, USB-C cutout, TP4056 rails, divider wall, buzzer & switch pocket
    difference() {
        assembled_robot();
        translate([0, -60, -10])
            cube([80, 120, 160]);
    }
} else if (PART_TO_RENDER == "body") {
    // Translates torso hip rim down to Z = 0 for dead-flat buildplate adhesion
    translate([0, 0, -ARCH_H])
        part_body();
} else if (PART_TO_RENDER == "head_back") {
    part_head_back();
} else if (PART_TO_RENDER == "bottom_plate") {
    part_bottom_plate();
} else {
    echo("ERROR: Invalid PART_TO_RENDER value.");
}