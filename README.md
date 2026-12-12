# Rugged Deskimon V3.0

OpenSCAD parametric 3D model of a rounded, cat-inspired desktop robot enclosure with a circular face display, internal electronics mounts, audio hardware, and a three-part print-ready assembly.

The project is a collection of standalone OpenSCAD variants. The recommended and most complete source is [`model with blottoth modiul.scad`](./model%20with%20blottoth%20modiul.scad), identified as **Rugged Deskimon V3.0 - SPACIOUS AUDIO & VOICE EDITION**.

## Overview

Deskimon is a 3D-printable desk robot shell for a compact circular display and rechargeable audio/electronics hardware. The main body combines the head, neck, torso, arms, and optional pom-pom tail. The rear head cover and bottom assembly are separate printable parts.

The V3.0 model contains mounting geometry for:

- A 1.28-inch GC9A01 circular LCD
- An ESP32-C3 SuperMini
- A TP4056 LiPo charging board
- A 600-1000 mAh 3.7 V LiPo battery
- A mini Bluetooth audio/amp PCB
- A 470-1000 uF electrolytic capacitor
- A 28 mm, 4-ohm, 3 W speaker
- A 6 mm electret microphone
- An SS-12D00 slide switch
- 3 mm acrylic face protection

The `.scad` files provide geometry and preview/mock hardware only. They do not contain firmware, Bluetooth code, display software, or an electrical schematic.

## Key Features

- Pastel, classic-cream, and cyber-mecha preview palettes
- Assembled, exploded, cutaway, STL-part, and fit-test modes
- Separate export geometry for body, rear head cover, and bottom plate
- Preview-only mock electronics and glowing face display
- 1.28-inch GC9A01 display cavity and acrylic lens slot
- Keyed circular rear cover with M3 fastening and anti-inversion key
- Open 54 x 44 x 54.5 mm torso cavity for hand assembly
- Dedicated TP4056, ESP32-C3, LiPo, Bluetooth board, and capacitor mounts
- Recessed 28 mm speaker cradle with a 19-hole acoustic grille
- Acoustically isolated 6 mm chin microphone pocket
- SS-12D00 side switch pocket
- Built-in fit-test coupon
- Smooth lofted and swept meshes for the torso, boots, arms, and tail

## Project Structure

| File | Purpose |
| --- | --- |
| [`model with blottoth modiul.scad`](./model%20with%20blottoth%20modiul.scad) | Recommended V3.0 source with expanded cavity and mounts for speaker, microphone, Bluetooth audio board, ESP32-C3, capacitor, and LiPo battery. |
| [`project final model.scad`](./project%20final%20model.scad) | V2.5 master model with ESP32-C3, TP4056, recessed 12 mm buzzer, refined head cover, and fit-test coupon. |
| [`final with pom pom  tails.scad`](./final%20with%20pom%20pom%20%20tails.scad) | V2.4 print-ready model with a refined pom-pom tail and 12 mm buzzer. |
| [`colourful model.scad`](./colourful%20model.scad) | Earlier V2 multi-color preview model with rounded geometry, 12 mm buzzer, switch, and basic printable-part exports. |

The files are independent alternatives. No file uses `include` or `use` to share modules with another file, so open and edit only the variant you intend to work with.

## Hardware and Enclosure Components

The V3.0 source describes the following nominal component dimensions.

| Component | Model specification |
| --- | --- |
| Circular LCD | 1.28-inch GC9A01, 32.4 mm active area |
| LCD PCB | Approximately 38 mm round PCB |
| Face protector | 36 mm diameter, 2 mm thick acrylic |
| Speaker | 28 mm, 4-ohm, 3 W |
| Microphone | 6 mm electret capsule; 4 mm is mentioned as an alternative in comments |
| Main controller | ESP32-C3 SuperMini |
| Charger | TP4056, 17.2 x nominal 1.6 mm PCB |
| Battery | 3.7 V LiPo, 800-1000 mAh shown in mock hardware; 600-1000 mAh supported by rear-bay geometry |
| Bluetooth board | Mini Bluetooth speaker/audio/amp PCB, up to 32 mm wide |
| Capacitor | 470-1000 uF electrolytic capacitor, standard 8 or 10 mm diameter |
| Slide switch | SS-12D00 |
| Fasteners | Four standard ISO M3 x 10 mm countersunk screws |

## V3.0 Technical Dimensions

All dimensions in the source are millimeters unless otherwise stated.

| Area | Dimension |
| --- | --- |
| Bottom plate | 66 x 54 x 3.5 mm; rounded 10 mm corners |
| Open leg arch | 15.5 mm high |
| Torso cavity | 54 x 44 x 54.5 mm |
| Torso cavity floor | Z = 19 mm |
| Torso cavity ceiling | Z = 73.5 mm |
| Head center | Z = 110 mm |
| Head outer diameter | 63 mm |
| Head depth | 42 mm |
| Rear head cover diameter | 51 mm |
| Rear head cover thickness | 3.5 mm |
| 28 mm speaker center | Z = 42.5 mm |
| Chin microphone center | Z = 85.5 mm |
| Slide switch center | Z = 25.5 mm |
| Rear LiPo bay depth | 12 mm |
| Base 3D-print clearance | 0.35 mm |
| Reference wall thickness | 3.5 mm |

Fastener and fit details:

- M3 pilot hole diameter: 2.65 mm
- M3 clearance hole diameter: 3.30 mm
- M3 countersink outer diameter: 6.00 mm
- M3 countersink depth: 1.35 mm
- Boot screwdriver access bore: 7.60 mm

## Printable Assembly

V3.0 defines three main printable groups.

### 1. Main body

- Head and protective display bezel
- Cat ears
- Neck
- Lofted torso
- Angled arms
- Optional seam-buried pom-pom tail
- Speaker, microphone, switch, and display cavities
- Internal bosses and pilot holes

### 2. Head back cover

- 51 mm circular cover
- 3.5 mm thickness
- Horseshoe anti-backout retainer
- Two M3 countersunk holes
- Matching anti-inversion key/notch

### 3. Bottom plate

- Boots and pelvis arch
- Bottom plate
- TP4056 vertical guide rails
- ESP32-C3 center-spine stand
- Capacitor cradle
- LiPo divider wall
- Bluetooth PCB mezzanine shelf
- USB-C plug relief
- M3 tool and countersink bores

The mock electronics, LCD, acrylic lens, battery, speaker, microphone, switch, PCB, and capacitor are preview objects only. They are not unioned into the STL export geometry.

## How It Works

1. Open a `.scad` file in OpenSCAD.
2. Set one `PART_TO_RENDER` value.
3. The top-level dispatcher calls assembled, cutaway, exploded, coupon, or printable-part geometry.
4. `part_body()`, `part_head_back()`, and `part_bottom_plate()` create the three printable groups.
5. Mock hardware appears only when `SHOW_MOCK_HARDWARE` is true.
6. Press `F6` for export-quality rendering, then export STL.

The V3.0 `bore_y()` helper creates horizontal teardrop/roof bores for the display, microphone, and speaker pockets. Boolean cavities are cut from the body and mounts, while preview-only hardware uses separate colored cylinders and boxes.

## Opening and Exporting

### Software

- OpenSCAD is required.
- A slicer capable of importing STL is required for printing.
- The exact minimum OpenSCAD version is **Not specified**.
- The exact slicer, profile, filament, and machine parameters are **Not specified**.

### Preview

1. Open [`model with blottoth modiul.scad`](./model%20with%20blottoth%20modiul.scad).
2. Press `F5` for the lower-resolution preview.
3. Keep one `PART_TO_RENDER` line active.
4. Set `SHOW_MOCK_HARDWARE` and the visual toggles as needed.

Preview resolution is lower (`$fn = 36`) for faster rendering. Export rendering uses `$fn = 104`.

### STL export

Keep only one export mode active, for example:

```scad
PART_TO_RENDER = "body";
// PART_TO_RENDER = "head_back";
// PART_TO_RENDER = "bottom_plate";
```

Press `F6`, then export the rendered part as STL.

Available V3.0 modes:

- `all_preview`
- `exploded_view`
- `front_cutaway`
- `back_cutaway`
- `side_cutaway`
- `side_cutaway_r`
- `top_cutaway`
- `test_coupon`
- `body`
- `head_back`
- `bottom_plate`

For the `body` STL, the source translates the part down by `-ARCH_H`. Verify the exported STL on a flat build plate before slicing.

## Fit-Test Coupon

The V3.0 model includes `test_coupon`, described as a 12-minute, approximately 11 g test with zero supports. It provides representative fit geometry for:

- TP4056 guide rails and USB-C opening
- Horizontal and vertical M3 holes
- A 6 mm microphone socket
- A 28 mm speaker socket and grille
- An SS-12D00 switch pocket

Print time and filament weight vary by printer and slicer and should not be treated as guaranteed values.

## Configuration and Customization

### Part selection

```scad
PART_TO_RENDER = "all_preview";
```

Use only one active assignment.

### Visual options

```scad
INCLUDE_CAT_EARS = true;
INCLUDE_POM_TAIL = true;
INCLUDE_PAW_EMBLEM = true;
SHOW_MOCK_HARDWARE = true;
```

- Disable mock hardware to inspect empty chambers.
- Disable optional ears or tail.
- The paw emblem is a shallow 0.6 mm chest engraving.

### Color themes

Set `COLOR_THEME` to:

- `"pastel_toy"`
- `"classic_cream"`
- `"cyber_mecha"`

Individual `COL_*` variables can be replaced for more detailed custom colors.

### Cutaway depth

```scad
FRONT_CUT_Y = -5.5;
BACK_CUT_Y = 9.5;
TOP_CUT_Z = 46.0;
```

The file contains alternate preset values in comments.

## Design Decisions

- **Separate printable parts:** The head, body, and bottom assembly are exported independently.
- **Coordinate system:** X is lateral, Y is front to back with front at negative Y, and Z is vertical from the desk plane.
- **Print-friendly bores:** Horizontal bores use a teardrop profile with a flat cap and 45-degree roof.
- **Toleranced electronics fit:** Named variables add clearance around PCB, speaker, lens, switch, and fastener dimensions.
- **Wide-open cavity:** V3.0 enlarges the torso for hand assembly.
- **Mock hardware separation:** Ghosted parts are preview-only and do not become printable objects.
- **Adaptive mesh resolution:** Preview uses fewer curve and loft segments; export uses finer settings.
- **Poka-yoke head fitting:** The rear cover has a matching key/notch and anti-backout horseshoe retainer.

## Hardware Assembly Notes

The source geometry indicates the following intended layout:

- TP4056 USB-C faces front (-Y).
- ESP32-C3 SuperMini stands upright with USB-C facing up.
- The LiPo battery sits behind the divider wall.
- The Bluetooth audio/amp PCB sits on the upper mezzanine shelf.
- The electrolytic capacitor sits in a right-side cradle next to the ESP32-C3.
- The 28 mm speaker is recessed in the belly.
- The microphone is isolated in the chin and faces forward.
- The switch is on the left side in the model coordinate convention.

Wire routing, exact lead lengths, adhesives, full battery retention, and the assembled wiring diagram are **Not specified**.

## Known Limitations

- There is no firmware or software controller implementation.
- No complete circuit schematic or wiring diagram is included.
- No STL or rendered model is included.
- Mock component positions should be checked against purchased component tolerances.
- Print settings, resin/filament recommendations, and support settings are **Not specified**.
- Component fit can vary with real PCB thickness and manufacturing tolerances.
- Source comments state preferred dimensions, but real printability requires physical fit testing.

## Project Status

The project contains developed, print-ready OpenSCAD variants. V3.0 is the newest file header in the collection and is the most complete integration described by the sources.

The model does not include a validated firmware build, fabrication guide, or exported STL release. The status of physical fabrication and long-term testing is **Not specified**.

## Future Improvements

- Export checked STL and 3MF files for each printable part
- Add electrical schematics and firmware
- Add documented assembly and wiring steps
- Document verified slicer profiles and print orientation
- Publish measured, real-world fit-test results
- Add validated battery retention beyond the divider geometry
- Add a bill of materials with exact vendor and package variants
