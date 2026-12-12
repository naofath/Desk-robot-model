// ============================================================================
// Rugged Deskimon V2 - Pro Smooth & Multi-Color Preview Edition
// Hardware: 1.28" GC9A01 + ESP32-C3 SuperMini + TP4056 + 3.7V 500mAh LiPo
// Coordinate System:
//   X: Robot Right (-X) to Robot Left (+X) [Viewer Left = -X, Viewer Right = +X]
//   Y: Front Face (-Y) to Back Face (+Y)
//   Z: Desk Plane (Z = 0) to Top (+Z)
// Strictly ASCII comments and identifiers.
// Auto-Optimized: Snappy & smooth on F5 Preview, Ultra-fine on F6 STL Export.
// ============================================================================

// --- 1. EXPORT & PREVIEW MODE ---
// Options: "all_preview", "cutaway", "body", "head_back", "bottom_plate"
PART_TO_RENDER = "all_preview";

// Visual/silhouette options (all kid-proof, rounded & solid)
INCLUDE_CAT_EARS    = true;   // Plump rounded cat ears on head crown
INCLUDE_POM_TAIL    = true;   // Cute round pom-pom ball tail centered on back
INCLUDE_PAW_EMBLEM  = true;   // Shallow 0.6mm chest paw engraving above buzzer
SHOW_MOCK_HARDWARE  = true;   // Ghosted electronics & glowing face in preview

// --- 2. COLOR MODULE & THEME PRESETS (CHANGE ANY PART COLOR HERE) ---
// Theme options: "pastel_toy", "classic_cream", "cyber_mecha"
COLOR_THEME = "pastel_toy";

function pick_col(c_pastel, c_cream, c_cyber) =
    (COLOR_THEME == "classic_cream") ? c_cream :
    (COLOR_THEME == "cyber_mecha")   ? c_cyber :
                                       c_pastel;

// Per-part RGB color palette (each part has its own dedicated color)
COL_HEAD       = pick_col([0.98, 0.96, 0.92], [0.98, 0.95, 0.91], [0.92, 0.94, 0.97]);
COL_BEZEL      = pick_col([0.20, 0.23, 0.28], [0.24, 0.24, 0.27], [0.14, 0.16, 0.20]);
COL_EARS       = pick_col([0.98, 0.65, 0.72], [0.96, 0.85, 0.83], [1.00, 0.56, 0.18]);
COL_EARPOD_IN  = pick_col([0.52, 0.84, 0.78], [0.91, 0.87, 0.82], [0.24, 0.28, 0.35]);
COL_EARPOD_OUT = pick_col([0.98, 0.65, 0.72], [0.95, 0.92, 0.88], [0.12, 0.76, 0.92]);
COL_NECK       = pick_col([0.28, 0.44, 0.60], [0.76, 0.72, 0.68], [0.22, 0.25, 0.30]);
COL_TORSO      = pick_col([0.62, 0.84, 0.97], [0.97, 0.94, 0.89], [0.85, 0.88, 0.92]);
COL_ARMS       = pick_col([0.94, 0.97, 1.00], [0.95, 0.91, 0.86], [0.26, 0.30, 0.38]);
COL_TAIL       = pick_col([0.98, 0.65, 0.72], [0.94, 0.82, 0.80], [1.00, 0.56, 0.18]);
COL_PELVIS     = pick_col([0.50, 0.74, 0.92], [0.94, 0.90, 0.85], [0.24, 0.28, 0.34]);
COL_BOOTS      = pick_col([0.25, 0.64, 0.74], [0.86, 0.82, 0.78], [0.12, 0.76, 0.92]);
COL_PAW        = pick_col([0.22, 0.25, 0.30], [0.28, 0.27, 0.29], [0.12, 0.76, 0.92]);
COL_HEAD_BACK  = pick_col([0.42, 0.58, 0.74], [0.84, 0.80, 0.76], [0.20, 0.24, 0.30]);
COL_PLATE      = pick_col([0.34, 0.42, 0.52], [0.75, 0.72, 0.68], [0.18, 0.20, 0.25]);
COL_CAVITY     = pick_col([0.36, 0.40, 0.46], [0.72, 0.69, 0.65], [0.26, 0.29, 0.34]);

// --- 3. GLOBAL PARAMETERS & AUTO-OPTIMIZED MESH RESOLUTION ---
tol      = 0.35;              // 3D printing clearance tolerance (mm)
wall_min = 3.5;               // Minimum structural wall thickness (mm)
eps      = 0.05;              // Boolean overlap to prevent coplanar faces

// Fast smooth F5 preview, ultra-smooth injection-molded quality on F6 export
$fn            = $preview ? 36 : 104;
LOFT_ANG_STEPS = $preview ? 48 : 112; // Must be multiple of 4
TORSO_Z_STEPS  = $preview ? 24 : 56;
BOOT_Z_STEPS   = $preview ? 14 : 32;
TUBE_SEG_STEPS = $preview ? 14 : 30;
TUBE_RING_PTS  = $preview ? 22 : 48;

// --- 4. FASTENER SPECS (M3 COUNTERSUNK) ---
M3_PILOT_D = 2.65;            // Self-tapping pilot hole diameter
M3_THRU_D  = 3.30;            // Clearance through-hole diameter
M3_CSK_D   = 6.00;            // Countersunk head outer diameter
M3_CSK_H   = 1.80;            // Countersunk head depth
M3_TOOL_D  = 6.60;            // Screw head & driver access bore through boot

// --- 5. VERTICAL ARCHITECTURE (15.5mm LEGS ARCH + TORSO + SLEEK NECK) ---
ARCH_H          = 15.5;       // Open arch height between boots (Z = 0..15.5)
PLATE_T         = 3.5;        // Bottom plate structural flange thickness
CAV_Z0          = ARCH_H + PLATE_T; // 19.0mm: internal torso floor
CAV_H           = 46.5;       // Torso interior height (Z = 19.0 to 65.5)
CAV_Z_TOP       = CAV_Z0 + CAV_H;   // 65.5mm: internal torso ceiling
HEAD_Z          = 102.0;      // Snug head height for sleek designer neck gap

// --- 6. HEAD & DISPLAY SPECS (1.28" GC9A01) ---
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

// --- 7. TORSO, NECK & INTERNAL CAVITY SPECS ---
CAV_W           = 46.0;       // Torso interior width
CAV_D           = 34.0;       // Torso interior depth
CAV_R           = 7.0;        // Interior corner radius
NECK_CHAN_D     = 24.0;       // Vertical wire channel diameter
DIVIDER_T       = 2.0;        // Internal battery divider wall thickness
DIVIDER_Y       = 5.5;        // Center Y of divider (rear LiPo, front MCU)
DIVIDER_H       = 38.5;       // Leaves 8mm wire pass-through at cavity top

// --- 8. BOTTOM PLATE, SMOOTH PELVIS BOOTS & TP4056 SPECS ---
PLATE_W         = 58.0;       // Bottom plate flange width
PLATE_D         = 44.0;       // Bottom plate flange depth
PLATE_R         = 9.0;        // Bottom plate corner radius
PLATE_SCREW_X   = 21.5;       // Left/Right M3 screw X offset (inside boots)
PLATE_SCREW_Y   = 4.0;        // Shifted back to clear lower switch pocket

TP4056_PCB_W    = 17.2;       // Nominal TP4056 PCB width
TP4056_PCB_T    = 1.6;        // Nominal TP4056 PCB thickness
TP4056_Y        = -1.5;       // Centered in arch & front torso compartment
TP4056_RAIL_H   = 22.0;       // Vertical guide rail height above plate floor

// --- 9. SOUND (12mm BUZZER) & SWITCH (SS-12D00) SPECS ---
BUZZER_Z        = 40.5;       // Center Z of buzzer and pinholes on belly
BUZZER_D        = 12.0;       // 12mm passive buzzer diameter
BUZZER_PIN_D    = 1.6;        // Pinhole diameter
BUZZER_PIN_SP   = 4.5;        // Pinhole horizontal spacing

SWITCH_Z        = 25.5;       // Lowered well below right hand for easy access
SWITCH_Y        = -5.0;       // Forward side hip: clear of arm & screw boss

// ============================================================================
// MATH, LOFTING & SINGLE-MESH TUBE SWEEP ENGINE
// ============================================================================

function bez3(p0, p1, p2, p3, t) =
    let(u = 1 - t)
    u*u*u*p0 + 3*u*u*t*p1 + 3*u*t*t*p2 + t*t*t*p3;

function bez3_pt(p0, p1, p2, p3, t) = [
    bez3(p0[0], p1[0], p2[0], p3[0], t),
    bez3(p0[1], p1[1], p2[1], p3[1], t),
    bez3(p0[2], p1[2], p2[2], p3[2], t)
];

function smoothstep(t) = t * t * (3 - 2 * t);

function vnorm(v) =
    let(l = norm(v))
    l > 1e-9 ? v / l : [0, 0, 1];

function tube_tangents(pts) =
    let(m = len(pts))
    [
        for (i = [0 : m - 1])
            vnorm(
                i == 0     ? pts[1] - pts[0] :
                i == m - 1 ? pts[m - 1] - pts[m - 2] :
                             pts[i + 1] - pts[i - 1]
            )
    ];

function tube_step_u(u_prev, t_cur) =
    let(proj = u_prev - (u_prev * t_cur) * t_cur)
    norm(proj) > 1e-6 ? vnorm(proj) :
    vnorm(cross(abs(t_cur[2]) < 0.85 ? [0, 0, 1] : [0, 1, 0], t_cur));

function tube_frames_rec(Ts, i, acc) =
    (i >= len(Ts)) ? acc :
    let(
        t_cur  = Ts[i],
        u_prev = acc[i - 1][0],
        u_cur  = tube_step_u(u_prev, t_cur),
        v_cur  = cross(t_cur, u_cur)
    )
    tube_frames_rec(Ts, i + 1, concat(acc, [[u_cur, v_cur]]));

function tube_frames(Ts) =
    let(
        t0  = Ts[0],
        ref = abs(t0[2]) < 0.85 ? [0, 0, 1] : [0, 1, 0],
        u0  = vnorm(cross(ref, t0)),
        v0  = cross(t0, u0)
    )
    tube_frames_rec(Ts, 1, [[u0, v0]]);

module smooth_tube(pts, radii, n_a = TUBE_RING_PTS) {
    m   = len(pts);
    Ts  = tube_tangents(pts);
    Fms = tube_frames(Ts);

    cap_angs_s = [78, 60, 42, 24, 10];
    cap_angs_e = [10, 24, 42, 60, 78];

    s_c = [for (a = cap_angs_s) pts[0] - radii[0] * sin(a) * Ts[0]];
    s_r = [for (a = cap_angs_s) radii[0] * cos(a)];
    s_f = [for (a = cap_angs_s) Fms[0]];

    e_c = [for (a = cap_angs_e) pts[m - 1] + radii[m - 1] * sin(a) * Ts[m - 1]];
    e_r = [for (a = cap_angs_e) radii[m - 1] * cos(a)];
    e_f = [for (a = cap_angs_e) Fms[m - 1]];

    all_c = concat(s_c, pts, e_c);
    all_r = concat(s_r, radii, e_r);
    all_f = concat(s_f, Fms, e_f);
    M     = len(all_c);

    ring_pts = [
        for (ri = [0 : M - 1])
            let(
                c = all_c[ri],
                r = all_r[ri],
                u = all_f[ri][0],
                v = all_f[ri][1]
            )
            for (j = [0 : n_a - 1])
                let(ang = j * (360 / n_a))
                c + r * (cos(ang) * u + sin(ang) * v)
    ];

    bot_pole = pts[0] - radii[0] * Ts[0];
    top_pole = pts[m - 1] + radii[m - 1] * Ts[m - 1];
    all_pts  = concat(ring_pts, [bot_pole, top_pole]);

    idx_bot = M * n_a;
    idx_top = M * n_a + 1;

    side_f1 = [
        for (i = [0 : M - 2])
            for (j = [0 : n_a - 1])
                let(
                    jn  = (j + 1) % n_a,
                    p00 = i * n_a + j,
                    p10 = (i + 1) * n_a + j,
                    p11 = (i + 1) * n_a + jn
                )
                [p00, p10, p11]
    ];
    side_f2 = [
        for (i = [0 : M - 2])
            for (j = [0 : n_a - 1])
                let(
                    jn  = (j + 1) % n_a,
                    p00 = i * n_a + j,
                    p01 = i * n_a + jn,
                    p11 = (i + 1) * n_a + jn
                )
                [p00, p11, p01]
    ];
    bot_f = [
        for (j = [0 : n_a - 1])
            [idx_bot, j, (j + 1) % n_a]
    ];
    top_f = [
        for (j = [0 : n_a - 1])
            let(base = (M - 1) * n_a)
            [idx_top, base + (j + 1) % n_a, base + j]
    ];

    polyhedron(
        points    = all_pts,
        faces     = concat(side_f1, side_f2, bot_f, top_f),
        convexity = 8
    );
}

function rr_pt(cx, cy, w, d, r, j, n_a) =
    let(
        n_q = n_a / 4,
        q   = floor(j / n_q),
        k   = j - q * n_q,
        ang = q * 90 + (k + 0.5) * (90 / n_q),
        sx  = (q == 0 || q == 3) ? 1 : -1,
        sy  = (q == 0 || q == 1) ? 1 : -1,
        rr  = min(r, min(w, d) / 2 - 0.1),
        hx  = max(0.02, w / 2 - rr),
        hy  = max(0.02, d / 2 - rr)
    )
    [cx + sx * hx + rr * cos(ang), cy + sy * hy + rr * sin(ang)];

module smooth_loft_rr(rings, n_a = LOFT_ANG_STEPS) {
    m = len(rings);
    ring_pts = [
        for (i = [0 : m - 1])
            for (j = [0 : n_a - 1])
                let(
                    rg = rings[i],
                    xy = rr_pt(rg[1], rg[2], rg[3], rg[4], rg[5], j, n_a)
                )
                [xy[0], xy[1], rg[0]]
    ];
    bot_c = [rings[0][1], rings[0][2], rings[0][0]];
    top_c = [rings[m - 1][1], rings[m - 1][2], rings[m - 1][0]];
    pts   = concat(ring_pts, [bot_c, top_c]);

    idx_bot = m * n_a;
    idx_top = m * n_a + 1;

    side_faces_1 = [
        for (i = [0 : m - 2])
            for (j = [0 : n_a - 1])
                let(
                    jn  = (j + 1) % n_a,
                    p00 = i * n_a + j,
                    p10 = (i + 1) * n_a + j,
                    p11 = (i + 1) * n_a + jn
                )
                [p00, p10, p11]
    ];
    side_faces_2 = [
        for (i = [0 : m - 2])
            for (j = [0 : n_a - 1])
                let(
                    jn  = (j + 1) % n_a,
                    p00 = i * n_a + j,
                    p01 = i * n_a + jn,
                    p11 = (i + 1) * n_a + jn
                )
                [p00, p11, p01]
    ];
    bot_faces = [
        for (j = [0 : n_a - 1])
            [idx_bot, j, (j + 1) % n_a]
    ];
    top_faces = [
        for (j = [0 : n_a - 1])
            let(base = (m - 1) * n_a)
            [idx_top, base + (j + 1) % n_a, base + j]
    ];

    polyhedron(
        points    = pts,
        faces     = concat(side_faces_1, side_faces_2, bot_faces, top_faces),
        convexity = 8
    );
}

module rounded_rect_2d(w, d, r) {
    offset(r = r)
        square([w - 2 * r, d - 2 * r], center = true);
}

module stadium_2d(w, d) {
    r = min(w, d) / 2 - 0.01;
    rounded_rect_2d(w, d, r);
}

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
// SMOOTH TORSO PROFILE FUNCTIONS (SOFT HIP SEAM + PLUSH SHOULDER ROLL-OFF)
// ============================================================================

function torso_profile_wd(h) =
    (h <= 46.2) ?
        let(u = h / 46.2)
        [
            bez3(66.8, 72.4, 67.6, 58.2, u),
            bez3(52.8, 56.4, 53.0, 45.2, u)
        ]
    :
        let(
            a0    = 16.0,
            rz    = 10.4,
            rx    = 9.6,
            ry    = 7.6,
            sin_a = min(1.0, sin(a0) + (h - 46.2) / rz),
            cos_a = sqrt(max(0.0, 1.0 - sin_a * sin_a)),
            dc    = cos(a0) - cos_a
        )
        [
            58.2 - 2 * rx * dc,
            45.2 - 2 * ry * dc
        ];

// ============================================================================
// EXTERIOR GEOMETRY MODULES (EACH PART COLORED SEPARATELY)
// ============================================================================

module head_outer_shell() {
    r_front = 10.5;
    r_back  = 5.2;
    half_d  = HEAD_DEPTH / 2;

    color(COL_HEAD)
        rotate([90, 0, 0])
            rotate_extrude()
                intersection() {
                    translate([0, -half_d - 5])
                        square([HEAD_R + 5, HEAD_DEPTH + 10]);
                    hull() {
                        translate([0, -half_d])
                            square([HEAD_R - r_back, r_back]);
                        translate([HEAD_R - r_back, -half_d + r_back])
                            circle(r = r_back);
                        translate([HEAD_R - r_front, half_d - r_front])
                            circle(r = r_front);
                        translate([0, half_d - r_front])
                            square([HEAD_R - r_front, r_front]);
                    }
                }
}

module front_display_bezel() {
    bezel_od = 41.6;
    bezel_r  = bezel_od / 2;
    lip_r    = 1.6;
    y_start  = HEAD_DEPTH / 2 - 2.2;
    y_tip    = HEAD_DEPTH / 2 + BEZEL_RAISE;

    color(COL_BEZEL)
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

// Two-tone headphone ear pods (inner cushion & outer dome have distinct colors)
module head_ear_pods() {
    for (sx = [-1, 1]) {
        scale([sx, 1, 1]) {
            color(COL_EARPOD_IN)
                translate([HEAD_R - 1.2, 0, HEAD_Z])
                    scale([0.55, 0.92, 1.12])
                        sphere(r = 16.2);
            color(COL_EARPOD_OUT)
                translate([HEAD_R + 5.0, 0, HEAD_Z])
                    scale([0.44, 0.72, 0.88])
                        sphere(r = 13.5);
        }
    }
}

module head_cat_ears() {
    color(COL_EARS)
        for (sx = [-1, 1]) {
            scale([sx, 1, 1]) {
                hull() {
                    translate([9.0, 0, HEAD_Z + 21.5])
                        scale([1.0, 0.82, 1.0])
                            sphere(r = 9.8);
                    translate([22.5, 0, HEAD_Z + 15.5])
                        scale([1.0, 0.82, 1.0])
                            sphere(r = 9.2);
                    translate([20.2, 0, HEAD_Z + 29.8])
                        scale([1.0, 0.84, 1.0])
                            sphere(r = 6.0);
                }
            }
        }
}

module reinforced_neck() {
    z_bot   = 67.2;
    z_waist = 70.3;
    z_top   = 77.2;
    n_lo    = $preview ? 8 : 16;
    n_hi    = $preview ? 10 : 20;

    lo_pts = [
        for (i = [0 : n_lo])
            let(
                t = i / n_lo,
                z = z_bot + t * (z_waist - z_bot),
                r = 15.8 + 2.6 * pow(1 - t, 2)
            )
            [r, z]
    ];

    hi_pts = [
        for (i = [1 : n_hi])
            let(
                t = i / n_hi,
                z = z_waist + t * (z_top - z_waist),
                r = 15.8 + 1.9 * smoothstep(t)
            )
            [r, z]
    ];

    pts = concat([[0, z_bot]], lo_pts, hi_pts, [[0, z_top]]);
    color(COL_NECK)
        scale([1.05, 1.0, 1.0])
            rotate_extrude()
                polygon(pts);
}

module torso_outer_shell() {
    n_body = TORSO_Z_STEPS;
    n_cap  = $preview ? 8 : 14;

    wd0 = torso_profile_wd(0);
    bevel_rings = [
        [ARCH_H,       0, 0, wd0[0] - 1.2, wd0[1] - 1.2, 0.254 * (wd0[1] - 1.2)],
        [ARCH_H + 0.5, 0, 0, wd0[0] - 0.3, wd0[1] - 0.3, 0.254 * (wd0[1] - 0.3)]
    ];

    body_rings = [
        for (i = [1 : n_body - 1])
            let(
                h  = 0.9 + (i / n_body) * (46.2 - 0.9),
                wd = torso_profile_wd(h),
                r  = 0.254 * wd[1]
            )
            [ARCH_H + h, 0, 0, wd[0], wd[1], r]
    ];

    cap_rings = [
        for (i = [0 : n_cap])
            let(
                a  = 16.0 + (i / n_cap) * (88.0 - 16.0),
                h  = 46.2 + 10.4 * (sin(a) - sin(16.0)),
                wd = torso_profile_wd(h),
                r  = 0.254 * wd[1]
            )
            [ARCH_H + h, 0, 0, wd[0], wd[1], r]
    ];

    color(COL_TORSO)
        smooth_loft_rr(concat(bevel_rings, body_rings, cap_rings), LOFT_ANG_STEPS);
}

module angled_arms() {
    p0 = [22.5,  0.0, ARCH_H + 42.5];
    p1 = [34.0, -1.0, ARCH_H + 37.5];
    p2 = [40.2, -2.8, ARCH_H + 31.0];
    p3 = [41.0, -3.8, ARCH_H + 25.8];

    n = TUBE_SEG_STEPS;
    arm_pts = [for (i = [0 : n]) bez3_pt(p0, p1, p2, p3, i / n)];
    arm_rad = [for (i = [0 : n]) 9.2 - 1.4 * smoothstep(i / n)];

    color(COL_ARMS)
        for (sx = [-1, 1]) {
            scale([sx, 1, 1])
                smooth_tube(arm_pts, arm_rad, TUBE_RING_PTS);
        }
}

module pom_pom_tail() {
    R_ball = 9.0;
    rf     = 2.6;
    y_wall = 3.6;
    y_c    = 10.6;
    y_f    = y_wall + rf;
    dy     = y_c - y_f;
    r_f    = sqrt(pow(R_ball + rf, 2) - dy * dy);
    a_s    = atan2(dy, r_f);

    n_fil  = $preview ? 8 : 16;
    n_sph  = $preview ? 14 : 28;

    fil_pts = [
        for (i = [0 : n_fil])
            let(phi = 270.0 - (i / n_fil) * (270.0 - (180.0 - a_s)))
            [r_f + rf * cos(phi), y_f + rf * sin(phi)]
    ];

    sph_pts = [
        for (i = [1 : n_sph])
            let(ang = -a_s + (i / n_sph) * (90.0 + a_s))
            [max(0.0, R_ball * cos(ang)), y_c + R_ball * sin(ang)]
    ];

    profile = concat([[0, 0], [r_f, 0]], fil_pts, sph_pts);

    color(COL_TAIL)
        translate([0, 23.0, ARCH_H + 11.0])
            rotate([-90, 0, 0])
                rotate_extrude()
                    polygon(profile);
}

module chest_paw_engraving() {
    h_paw     = 37.5;
    d_mid     = torso_profile_wd(h_paw)[1];
    d_lo      = torso_profile_wd(h_paw - 1.0)[1];
    d_hi      = torso_profile_wd(h_paw + 1.0)[1];
    slope_deg = atan2((d_lo - d_hi) / 2.0, 2.0);
    y_surface = -d_mid / 2.0;

    color(COL_PAW)
        translate([0, y_surface, ARCH_H + h_paw])
            rotate([90 - slope_deg, 0, 0])
                translate([0, 0, -0.6])
                    linear_extrude(height = 3.5) {
                        translate([0, -1.6])
                            scale([1.25, 0.95])
                                circle(r = 2.6);
                        translate([-3.8, 1.4]) rotate([0, 0, 22])  scale([0.85, 1.15]) circle(r = 1.25);
                        translate([-1.4, 2.8]) rotate([0, 0, 8])   scale([0.85, 1.15]) circle(r = 1.30);
                        translate([ 1.4, 2.8]) rotate([0, 0, -8])  scale([0.85, 1.15]) circle(r = 1.30);
                        translate([ 3.8, 1.4]) rotate([0, 0, -22]) scale([0.85, 1.15]) circle(r = 1.25);
                    }
}

// ============================================================================
// INTERNAL CAVITIES, BOSSES & KID-SAFE BEVELED CUTOUTS
// ============================================================================

module main_body_cavities() {
    y_head_front    = -HEAD_DEPTH / 2;
    y_acrylic_front = y_head_front + FRONT_LIP_THICK;
    y_pcb_front     = y_acrylic_front + ACRYLIC_DEPTH;
    y_back_recess   = HEAD_DEPTH / 2 - HEAD_BACK_T;

    // 1. Head Display & Rear Cover Cutouts
    translate([0, 0, HEAD_Z]) {
        // Front viewing opening colored to match bezel
        color(COL_BEZEL)
            translate([0, y_head_front - BEZEL_RAISE - eps, 0])
                rotate([-90, 0, 0]) {
                    cylinder(h = BEZEL_RAISE + FRONT_LIP_THICK + 2 * eps, d = VIEW_D);
                    cylinder(h = 0.9, d1 = VIEW_D + 1.6, d2 = VIEW_D);
                }

        color(COL_CAVITY) {
            translate([0, y_acrylic_front - eps, 0])
                rotate([-90, 0, 0])
                    cylinder(h = ACRYLIC_DEPTH + 2 * eps, d = ACRYLIC_D);

            translate([0, y_pcb_front - eps, 0])
                rotate([-90, 0, 0])
                    cylinder(h = (y_back_recess - y_pcb_front) + 2 * eps, d = PCB_CAVITY_D);

            translate([0, y_back_recess - 0.15, 0])
                rotate([-90, 0, 0])
                    cylinder(h = HEAD_BACK_T + 1.5, r = HEAD_BACK_R + tol);
            translate([0, HEAD_DEPTH / 2 - 0.7, 0])
                rotate([-90, 0, 0])
                    cylinder(h = 1.0, r1 = HEAD_BACK_R + tol, r2 = HEAD_BACK_R + tol + 1.0);
        }
    }

    // 2. Neck channel, Torso Cavity & Bottom Plate Recess
    color(COL_CAVITY) {
        translate([0, 0, CAV_Z_TOP - 2.0])
            cylinder(h = (HEAD_Z - PCB_CAVITY_D / 2) - CAV_Z_TOP + 8.0, d = NECK_CHAN_D);

        translate([0, 0, CAV_Z0 - eps])
            linear_extrude(height = CAV_H + eps)
                rounded_rect_2d(CAV_W, CAV_D, CAV_R);

        translate([0, 0, ARCH_H - eps])
            linear_extrude(height = PLATE_T + 0.15 + eps)
                rounded_rect_2d(PLATE_W + 2 * tol, PLATE_D + 2 * tol, PLATE_R + tol);
    }

    // 3. Buzzer 3x Front Pinholes
    color(COL_PAW)
        for (ix = [-1, 0, 1]) {
            translate([ix * BUZZER_PIN_SP, -32.0, BUZZER_Z])
                rotate([-90, 0, 0])
                    cylinder(h = 18.0, d = BUZZER_PIN_D);
        }

    // 4. SS-12D00 Slide Switch Soft-Beveled Recessed Pocket (-X Lower Hip)
    color(COL_NECK) {
        translate([-39.5, SWITCH_Y, SWITCH_Z])
            rotate([0, 90, 0])
                linear_extrude(height = 10.5)
                    rounded_rect_2d(11.5, 16.0, 4.0);
        hull() {
            translate([-32.2, SWITCH_Y, SWITCH_Z])
                rotate([0, 90, 0])
                    linear_extrude(height = 0.2)
                        rounded_rect_2d(11.5, 16.0, 4.0);
            translate([-39.5, SWITCH_Y, SWITCH_Z])
                rotate([0, 90, 0])
                    linear_extrude(height = 0.2)
                        rounded_rect_2d(16.0, 20.5, 5.5);
        }
        translate([-29.2, SWITCH_Y, SWITCH_Z])
            rotate([0, 90, 0])
                linear_extrude(height = 3.4)
                    rounded_rect_2d(3.2, 7.2, 0.8);
        translate([-26.0, SWITCH_Y, SWITCH_Z])
            rotate([0, 90, 0])
                linear_extrude(height = 3.6)
                    rounded_rect_2d(5.2, 9.4, 0.6);
    }

    // 5. Optional Shallow Chest Paw Emblem
    if (INCLUDE_PAW_EMBLEM) {
        chest_paw_engraving();
    }
}

module main_body_internals() {
    y_back_recess = HEAD_DEPTH / 2 - HEAD_BACK_T;

    color(COL_CAVITY) {
        // 1. Internal 2mm Battery Divider Wall
        translate([0, DIVIDER_Y, CAV_Z0 + DIVIDER_H / 2])
            cube([CAV_W + 1.0, DIVIDER_T, DIVIDER_H], center = true);

        // 2. Internal 12mm Buzzer Locating Cradle
        translate([0, -CAV_D / 2, BUZZER_Z])
            rotate([-90, 0, 0])
                difference() {
                    cylinder(h = 3.5, d = BUZZER_D + 2 * tol + 3.6);
                    translate([0, 0, -eps])
                        cylinder(h = 3.5 + 2 * eps, d = BUZZER_D + tol);
                    translate([-3.0, 3.5, -eps])
                        cube([6.0, 6.0, 3.5 + 2 * eps]);
                }

        // 3. Bottom Plate M3 Screw Bosses
        for (sx = [-1, 1]) {
            translate([sx * PLATE_SCREW_X, PLATE_SCREW_Y, CAV_Z0])
                cylinder(h = 9.5, r = 4.2);
        }

        // 4. Head Back Cover M3 Screw Bosses
        for (sx = [-1, 1]) {
            translate([sx * HEAD_SCREW_X, y_back_recess - 11.5, HEAD_Z])
                rotate([-90, 0, 0])
                    cylinder(h = 11.5, r = 3.6);
        }
    }
}

module main_body_pilot_holes() {
    y_back_recess = HEAD_DEPTH / 2 - HEAD_BACK_T;

    color(COL_CAVITY) {
        for (sx = [-1, 1]) {
            translate([sx * PLATE_SCREW_X, PLATE_SCREW_Y, CAV_Z0 - eps])
                cylinder(h = 8.5 + eps, d = M3_PILOT_D);
        }
        for (sx = [-1, 1]) {
            translate([sx * HEAD_SCREW_X, y_back_recess - 9.5, HEAD_Z])
                rotate([-90, 0, 0])
                    cylinder(h = 9.5 + 0.5, d = M3_PILOT_D);
        }
    }
}

// ============================================================================
// PRINTABLE PART 1: MAIN UNIBODY (HEAD + SLEEK NECK + TORSO + ARMS + POM TAIL)
// ============================================================================

module part_body() {
    difference() {
        union() {
            difference() {
                union() {
                    translate([0, 0, HEAD_Z]) {
                        head_outer_shell();
                        front_display_bezel();
                    }
                    head_ear_pods();
                    if (INCLUDE_CAT_EARS) head_cat_ears();

                    reinforced_neck();
                    torso_outer_shell();
                    angled_arms();
                    if (INCLUDE_POM_TAIL) pom_pom_tail();
                }
                main_body_cavities();
            }
            main_body_internals();
        }
        main_body_pilot_holes();
    }
}

// ============================================================================
// PRINTABLE PART 2: CIRCULAR REAR HEAD COVER (SOFT CHAMFERED OUTER EDGE)
// ============================================================================

module part_head_back() {
    difference() {
        color(COL_HEAD_BACK)
            union() {
                cylinder(h = 0.7, r1 = HEAD_BACK_R - 0.7, r2 = HEAD_BACK_R);
                translate([0, 0, 0.7 - eps])
                    cylinder(h = HEAD_BACK_T - 0.7 + eps, r = HEAD_BACK_R);
            }
        color(COL_CAVITY)
            for (sx = [-1, 1]) {
                translate([sx * HEAD_SCREW_X, 0, 0])
                    m3_csk_hole_z(HEAD_BACK_T);
            }
    }
}

// ============================================================================
// PRINTABLE PART 3: SMOOTH PELVIS BOOTS (15.5mm) + BOTTOM PLATE + TP4056 HOLDER
// ============================================================================

function boot_ring(t) =
    let(
        z      = t * (ARCH_H + 1.0),
        u_shoe = min(1.0, z / 8.5),
        u_leg  = max(0.0, (z - 8.5) / max(1.0, ARCH_H - 8.5)),
        hip_s  = smoothstep(min(1.0, u_leg)),

        w_base = (z <= 8.5) ?
                    bez3(20.6, 22.2, 20.6, 18.8, u_shoe) :
                    18.8 + 1.6 * hip_s,
        d_base = (z <= 8.5) ?
                    bez3(31.8, 33.6, 31.8, 27.4, u_shoe) :
                    27.4 + 2.0 * hip_s,
        sole_c = (z < 1.2) ? 1.4 * pow(1 - z / 1.2, 2) : 0.0,
        w      = w_base - sole_c,
        d      = d_base - sole_c,

        cy = (z <= 8.5) ?
                bez3(-3.5, -3.6, -3.1, -1.8, u_shoe) :
                -1.8 + 0.4 * hip_s,
        cx = 19.2 - 0.1 * smoothstep(min(1.0, z / ARCH_H)),
        r  = min(w, d) * 0.45
    )
    [z, cx, cy, w, d, r];

module pelvis_skirt_with_arch() {
    n_p = $preview ? 8 : 16;
    z_lo = 10.6;
    z_hi = ARCH_H;

    pelvis_rings = concat(
        [
            for (i = [0 : n_p - 1])
                let(
                    t = i / n_p,
                    s = sin(t * 90),
                    z = z_lo + t * (z_hi - 0.5 - z_lo),
                    w = 57.5 + (66.4 - 57.5) * s,
                    d = 38.0 + (52.4 - 38.0) * s,
                    r = 0.254 * d
                )
                [z, 0, 0, w, d, r]
        ],
        [
            [z_hi, 0, 0, 65.4, 51.4, 0.254 * 51.4]
        ]
    );

    difference() {
        color(COL_PELVIS)
            smooth_loft_rr(pelvis_rings, LOFT_ANG_STEPS);

        color(COL_PELVIS)
            translate([0, 0, z_lo - 1.0])
                rotate([90, 0, 0])
                    linear_extrude(height = 70, center = true)
                        hull() {
                            translate([0, -2.0])
                                square([22.0, 2.0], center = true);
                            for (sx = [-1, 1]) {
                                translate([sx * 6.8, (z_hi - z_lo) - 1.4])
                                    circle(r = 2.4);
                            }
                        }
    }
}

module chunky_boot_legs() {
    rings = [
        for (i = [0 : BOOT_Z_STEPS])
            boot_ring(i / BOOT_Z_STEPS)
    ];

    union() {
        color(COL_BOOTS)
            for (sx = [-1, 1]) {
                scale([sx, 1, 1])
                    smooth_loft_rr(rings, LOFT_ANG_STEPS);
            }
        pelvis_skirt_with_arch();
    }
}

module part_bottom_plate() {
    slot_w    = TP4056_PCB_W + tol;
    slot_t    = TP4056_PCB_T + tol + 0.2;
    rail_wall = 2.0;
    lip_wall  = 1.7;
    lip_grip  = 1.8;

    difference() {
        union() {
            chunky_boot_legs();

            color(COL_PLATE) {
                translate([0, 0, ARCH_H])
                    linear_extrude(height = PLATE_T)
                        rounded_rect_2d(PLATE_W, PLATE_D, PLATE_R);

                translate([0, TP4056_Y, CAV_Z0]) {
                    for (sx = [-1, 1]) {
                        scale([sx, 1, 1]) {
                            translate([slot_w / 2, -(slot_t / 2 + lip_wall), 0])
                                cube([rail_wall, slot_t + 2 * lip_wall, TP4056_RAIL_H]);
                            translate([slot_w / 2 - lip_grip, -(slot_t / 2 + lip_wall), 0])
                                cube([lip_grip + rail_wall, lip_wall, TP4056_RAIL_H]);
                            translate([slot_w / 2 - lip_grip, slot_t / 2, 0])
                                cube([lip_grip + rail_wall, lip_wall, TP4056_RAIL_H]);
                            translate([slot_w / 2 + rail_wall - 0.1, -(slot_t / 2 + lip_wall), 0])
                                cube([1.6, slot_t + 2 * lip_wall, 4.0]);
                        }
                    }
                }
            }
        }

        color(COL_CAVITY) {
            for (sx = [-1, 1]) {
                translate([sx * PLATE_SCREW_X, PLATE_SCREW_Y, 0]) {
                    translate([0, 0, -eps])
                        cylinder(h = ARCH_H + 2 * eps, d = M3_TOOL_D);
                    translate([0, 0, -eps])
                        cylinder(h = 0.7, d1 = M3_TOOL_D + 1.2, d2 = M3_TOOL_D);
                    translate([0, 0, ARCH_H])
                        m3_csk_hole_z(PLATE_T);
                }
            }

            translate([0, TP4056_Y, ARCH_H]) {
                translate([0, 0, -eps])
                    linear_extrude(height = PLATE_T + 2 * eps)
                        stadium_2d(10.5, 4.6);
                translate([0, 0, -eps])
                    linear_extrude(height = 1.4 + eps)
                        stadium_2d(14.5, 8.4);
            }
        }
    }
}

// ============================================================================
// MOCK HARDWARE & CUTE GLOWING FACE (PREVIEW ONLY - EXCLUDED FROM STL)
// ============================================================================

module cute_mock_face() {
    // Glowing cyan happy eyes and "w" mouth
    color([0.18, 0.84, 1.0])
        linear_extrude(height = 0.25) {
            for (sx = [-1, 1]) {
                translate([sx * 6.4, 1.6])
                    difference() {
                        circle(r = 4.1);
                        circle(r = 2.5);
                        translate([-5.0, -5.0])
                            square([10.0, 5.0]);
                    }
                translate([sx * 1.6, -1.6])
                    difference() {
                        circle(r = 1.9);
                        circle(r = 0.9);
                        translate([-3.0, 0.1])
                            square([6.0, 3.0]);
                    }
            }
        }

    // Cute pink forehead heart and rosy blush cheeks
    color([1.0, 0.40, 0.68])
        linear_extrude(height = 0.25) {
            for (sx = [-1, 1]) {
                translate([sx * 8.6, -2.8])
                    scale([1.4, 0.72])
                        circle(r = 1.7);
            }
            translate([0, 9.2]) {
                translate([-1.2, 0.8]) circle(r = 1.45);
                translate([ 1.2, 0.8]) circle(r = 1.45);
                polygon([[-2.5, 0.3], [2.5, 0.3], [0, -2.3]]);
            }
        }
}

module mock_hardware() {
    y_acrylic_front = -HEAD_DEPTH / 2 + FRONT_LIP_THICK;
    y_pcb_front     = y_acrylic_front + ACRYLIC_DEPTH;

    // 1.28" GC9A01 round black screen & green PCB
    color([0.07, 0.08, 0.11])
        translate([0, y_pcb_front + 0.15, HEAD_Z])
            rotate([-90, 0, 0])
                cylinder(h = 2.0, d = 32.4);
    color([0.10, 0.48, 0.26])
        translate([0, y_pcb_front + 2.15, HEAD_Z])
            rotate([-90, 0, 0])
                cylinder(h = 1.6, d = 38.0);

    // Cute glowing face rendered right on the screen surface
    translate([0, y_pcb_front + 0.15, HEAD_Z])
        rotate([90, 0, 0])
            cute_mock_face();

    // 3.7V 500mAh LiPo battery in rear compartment
    color([0.76, 0.80, 0.85])
        translate([0, DIVIDER_Y + DIVIDER_T / 2 + 4.5, CAV_Z0 + 19.0])
            cube([30.0, 6.5, 35.0], center = true);

    // TP4056 Type-C board standing in guide rails
    color([0.12, 0.38, 0.78])
        translate([0, TP4056_Y, CAV_Z0 + 13.0])
            cube([TP4056_PCB_W, TP4056_PCB_T, 26.0], center = true);

    // 12mm passive buzzer seated on front belly wall
    color([0.16, 0.16, 0.19])
        translate([0, -CAV_D / 2, BUZZER_Z])
            rotate([-90, 0, 0])
                cylinder(h = 9.5, d = BUZZER_D);

    // SS-12D00 slide switch in right lower hip pocket
    color([0.68, 0.70, 0.74])
        translate([-24.0, SWITCH_Y, SWITCH_Z])
            cube([4.4, 8.6, 4.4], center = true);
    color([0.12, 0.12, 0.14])
        translate([-28.2, SWITCH_Y, SWITCH_Z])
            cube([4.0, 2.0, 2.0], center = true);

    // Clear 36mm x 2mm acrylic lens (drawn last so screen shines through cleanly)
    color([0.75, 0.92, 1.0, 0.25])
        translate([0, y_acrylic_front + 0.1, HEAD_Z])
            rotate([-90, 0, 0])
                cylinder(h = 2.0, d = 36.0);
}

// ============================================================================
// ASSEMBLED VIEW & RENDER DISPATCHER
// ============================================================================

module assembled_robot() {
    part_body();

    translate([0, HEAD_DEPTH / 2, HEAD_Z])
        rotate([90, 0, 0])
            part_head_back();

    part_bottom_plate();

    if (SHOW_MOCK_HARDWARE) {
        mock_hardware();
    }
}

if (PART_TO_RENDER == "all_preview") {
    assembled_robot();
} else if (PART_TO_RENDER == "cutaway") {
    difference() {
        assembled_robot();
        translate([0, -60, -10])
            cube([80, 120, 175]);
    }
} else if (PART_TO_RENDER == "body") {
    translate([0, 0, -ARCH_H])
        part_body();
} else if (PART_TO_RENDER == "head_back") {
    part_head_back();
} else if (PART_TO_RENDER == "bottom_plate") {
    part_bottom_plate();
} else {
    echo("ERROR: Invalid PART_TO_RENDER value.");
}