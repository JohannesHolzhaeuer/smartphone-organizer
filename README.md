# Multi-Device Charging Station "Plug-In System" (v6.6.6, parametric)

Modular charging station for **3 smartphones (6")**, **2 power banks**, and **1 tablet (10")** in cases, standing side by side on their long edges and leaning to the right against the next fin. Footprint **230 × 165 mm**, built for **Bambu Lab P1S / X1C**, modeled in **OpenSCAD 2026.11**.

Every part is printed individually and flat, then only plugged together - no screws or glue. Plates, walls, fins, and drawer use an open honeycomb structure; the drawer additionally has a continuous 1-layer inner skin, with applied divider clamp strips on the inner face of the front panel and back wall (no strips on the side walls). The separate `drawer_handle` plugs into two blind press-fit pockets in the front panel, so all parts print without supports. The `divider` has a sealed honeycomb core with a 1-layer skin on both faces. Optionally, three watch holders (Galaxy Watch 7, Withings ScanWatch, Xplora Kidzi) replace one fin row. Each holder is three printed parts, all printable without supports: an upright stem (slim Ø 10 mm honeycomb stem on a groove foot, 45° top face with a snap pin), a flat Ø 50 mm carrier disc (printed face down; its socket receives the stem pin and it carries the central snap pin and four detents), and a rotating adapter tray (adapter pocket with cable slot) that snaps onto the pin, clicks into 90° detents (0/90/180/270°), and cannot simply fall off. The platform tilts 45° upward. Intentional removal: lift the tray by about 2 mm, the carrier disc by about 1.4 mm.

**Standard volume:** 1001.8 cm³ (25 parts, 19 different printed parts). **With the three optional watch holders:** 1082.6 cm³ (34 parts, 28 different printed parts; watch holders 80.8 cm³).

## Print Plan (13 Plates)

Each plate is a separate Bambu Studio file in `plates/`. Printer settings (P1S 0.4 nozzle, 0.20 mm Standard, PLA Basic) are stored as profile IDs. `-DrawerLevels 2` adds seven drawer plates (the six drawer plates plus a divider + handle plate, appended at the end).

| Plate | Parts (output names) | Contents |
|---|---|---|
| `plates/plate_1.3mf` | `base_plate` | Base plate, 7 mm, blind pockets only |
| `plates/plate_2.3mf` | `wall_back`, `wall_side` | Drawer box: rear wall + left side wall |
| `plates/plate_3.3mf` | `wall_side_r`, `drawer_front` | Drawer box: right side wall (mirror image) + drawer front panel |
| `plates/plate_4.3mf` | `drawer_bottom`, `drawer_side` | Drawer bottom + left drawer side wall |
| `plates/plate_5.3mf` | `drawer_back`, `drawer_side_r` | Drawer rear wall + right side wall (mirror image) |
| `plates/plate_6.3mf` | `drawer_lid` | Drawer lid: open U-shaped channel frame, pushed onto the side and back wall tops from above (front open) |
| `plates/plate_7.3mf` | `plate` | Plate between drawer level and power-supply compartment, 3 mm |
| `plates/plate_8.3mf` | `psu_wall_front`, `psu_wall_back`, `psu_wall_side` ×2 | Power-supply box walls (USB front, C7 rear, 2 side walls) |
| `plates/plate_9.3mf` | `rack_plate` | Rack plate, 6 mm, 15 continuous grooves, honeycomb layer, tenons; flipped for printing |
| `plates/plate_10.3mf` | `fin` ×4 | 4 standard fins with cable holders |
| `plates/plate_11.3mf` | `fin` ×2, `fin_rear` | 2 standard fins + tall fin behind the tablet slot |
| `plates/plate_12.3mf` | `watch_galaxy_stem`, `watch_galaxy_plate`, `watch_withings_stem`, `watch_withings_plate`, `watch_xplora_stem`, `watch_xplora_plate`, `watch_galaxy_tray`, `watch_withings_tray`, `watch_xplora_tray` | Optional watch holders: 3 stems (upright, honeycomb) + 3 carrier discs (flat, face down) + 3 adapter trays (flat, 11.8 mm high) |
| `plates/plate_13.3mf` | `divider`, `drawer_handle` | Drawer divider (flat plate 141.7 × 87.5 × 2 mm with two feet, sealed honeycomb core and 1-layer skin on both faces; slides between the applied clamp strips on the inner skin of the front panel and back wall, 12 positions) + separate handle (printed on its flat lower side, two press-fit pegs) |

Combined project with all plates: `plates/smartphone-organizer_v6.6.3mf`.

**Print settings:** 0.2 mm layers, 2 wall loops, 15 % infill, **no supports**. Use a brim (approx. 5 mm) for the three upright watch stems. All other parts print flat without brim - the carrier discs print face down (socket mouth toward the bed) and the trays lie flat with the pocket opening up. The front panel and back wall print with their outer face on the bed: honeycomb, then the continuous 1-layer inner skin, then the applied divider clamp strips on top (the back wall rebates open upward). The separate `drawer_handle` prints lying on its flat lower side with its pegs rising from the bed; the divider prints flat with its honeycomb core sealed between the two 1-layer skins, and the clamp pockets in the drawer bottom print flat. Remove dust from pockets, sockets, and joints before assembly.

## Assembly and Use

1. **Stack:** `base_plate` → drawer box (`wall_back`, `wall_side`, `wall_side_r`) → `plate` → power-supply box (`psu_wall_front`, `psu_wall_back`, `psu_wall_side` ×2) → `rack_plate`. Walls carry tenons on the bottom and closed pockets on top; the rack plate is always printed flipped (tenons up).
2. **Drawer:** plug `drawer_front`, `drawer_bottom`, `drawer_side`, `drawer_side_r`, and `drawer_back` together, press the two pegs of the separate `drawer_handle` into the blind pockets on the front face (no glue or screws), then push the open `drawer_lid` frame onto the side and back wall tops from above - its channel grips the wall tops and holds the walls together (front stays open). The drawer runs directly on the plate, guided by the side rails, and is limited to 45 mm travel by the pull-out stop (`with_stop = true`). Optionally slide the `divider` from above into one of 12 positions between the applied clamp strips on the inner skin of the front panel and back wall: each position has three clamp strips (bottom/middle/top) that grip the plate's front and back edges, and the two feet at its bottom edge snap into a pair of clamp pockets printed in the drawer bottom (12 positions, evenly spaced). The divider top stays below the lid legs, so the lid can be pushed on and off over it. Remove the lid or pull the divider straight up to move it to another position.
3. **Rack:** plug the fins (`fin`, `fin_rear`) and optional watch holder bases into the 15 continuous grooves (5 columns × 3 ribs); spacing along the grooves is freely selectable. The rack plate has 216 open honeycomb cells between the groove columns.
4. **Cables:** USB-C slots are in `psu_wall_front`; the C7 mains hole is on the right in `psu_wall_back`. Route cables through the fin cable holders (`with_holder = true`) to the devices.
5. **Watch holders (optional):** plug the three stems into one fin row instead of the fin, leaving two slots empty on each side. Press each carrier disc onto its stem until the snap pin clicks into the socket; the detent nubs lock the disc's azimuth, so it seats at 45° and cannot rotate on the stem (the platform floats on the snap pin, the tray and its load rest on the carrier snap pin). Insert the charging adapter into the tray pocket, route the cable through the open slot, then press the tray onto the carrier snap pin until the barbs click into the socket. Each stem has an open cable groove (full height, with a foldable flap) that runs down through the foot into a 13.5 × 9 mm hole in the rack plate at the right fin row under the watch columns – large enough to push a USB-A plug through. Lay the cable into the groove (no threading needed) and plug the holders into the right fin row to route the cable directly into the power-supply compartment. Turn the tray in 90° steps; the 0.5 mm detent lift stays clear of the snap barbs. Pull upward by about 2 mm to remove a tray; lift the carrier disc by about 1.4 mm to release it from the stem pin.

## Parameters (short)

Set in `organizer.scad` (OpenSCAD Customizer or MakerWorld).

| Group | Parameter | Default | Description |
|---|---|---|---|
| Output | `part` | `"assembly"` | Part to export (`assembly`/`layout`/`rack_only`/`psu_only`/`drawer_level_only`/`drawer_exploded` for preview), or a printed part name |
| Output | `show_devices` | `true` | Show demo devices in the preview |
| Device holders | `n_slots` | `6` | Number of slots, 1–8 |
| Device holders | `slot_1` … `slot_8` | `pbank`, `pbank`, `phone`, `phone`, `phone`, `tablet`, `none`, `none` | Device type per slot: `none`, `pbank`, `phone`, `tablet` |
| Drawers | `drawer_levels` | `1` | Number of drawer levels, 1–4 |
| Drawers | `drawer_h` | `100` | Height of one drawer level in mm, 60–160 |
| Drawers | `with_rollers` | `false` | Drawer on 4 loose rollers (off: runs directly on the plate, rails and pull-out stop stay) |
| Drawers | `with_stop` | `true` | Pull-out stop |
| Power supply | `psu_h_inner` | `45` | Inner height of PSU compartment in mm, 40–120 |
| Power supply | `n_usb` | `6` | Number of USB-C slots in the front PSU wall, 0–8 |
| Power supply | `with_c7` | `true` | C7 mains cable hole in the rear PSU wall |
| Walls | `wall_style` | `"honeycomb_open"` | `honeycomb_open`, `honeycomb_skin`, or `solid` |
| Walls | `hex_plate` | `true` | Honeycomb also in plates and rack lower layer; `false` = closed plates and solid rack plate |
| Cable clamps | `with_holder` | `true` | Print cable holder on each fin |
| Cable clamps | `holder_d` | `4.4` | Inner cable holder diameter in mm, 3–8 |
| Watch holders | `watch_h` | `75` | Platform centre height above deck in mm, 70–90 |
| Watch holders | `watch_fit` | `0.4` | Charging-adapter pocket clearance in mm, 0.2–1 |
| Watch holders | `watch_cable` | `4.4` | Cable slot width in mm, 2.5–5 |
| Watch holders | `watch_row` | `0` | Fin row for the three watch holders (1 … `n_slots`+1); 0 = not installed |
| Box | `base_w` | `230` | Width in mm, 160–250 (fits the 256 mm print bed) |
| Box | `base_d` | `165` | Depth in mm, 145–220 |

**Advanced parameters** (all in `organizer.scad`):

| Parameter | Default | Description |
|---|---|---|
| `fit` | `0.1` | Plug clearance for fin feet, drawer, and rollers |
| `fit_tenon` | `0.1` | Clearance for tenons in pockets and plate holes |
| `wall` | `5` | Wall thickness in mm |
| `rim_w` | `3` | Solid plate rim width in mm |
| `plate_t` | `3` | Plate thickness in mm |
| `fin_t` | `2.9` | Fin thickness in mm |
| `fin_h` | `40` | Standard fin height in mm |
| `fin_h_tab` | `80` | Tall fin height behind a tablet slot in mm |
| `slot_ph` | `20` | Slot width for smartphone/power bank in mm |
| `slot_tab` | `25` | Slot width for tablet in mm |
| `round_edges` | `true` | Round outer edges; `false` = all edges sharp |
| `corner_r` | `4` | Corner radius of plates and front panel in mm |
| `hex_c`, `hex_t`, `hex_border`, `hex_skin` | `5.75`, `1.7`, `10`, `0.2` | Honeycomb cell width, web width, solid border, and skin thickness in mm |
| `div_slots` | `12` | Drawer divider positions (clamp strip pairs), 10-20 |
| `div_t`, `div_fit`, `div_grip` | `2`, `0.15`, `0.05` | Divider thickness, slot clearance per side, and press fit per side of the clamp bands and floor pockets in mm |
| `div_band`, `div_taper`, `div_top_gap` | `6`, `2`, `0.5` | Height and lead-in taper of each clamp band (bottom/middle/top), and gap between the divider top and the lid legs in mm |
| `div_strip_t`, `div_strip_w` | `2`, `2` | Protrusion of the applied clamp strips from the inner skin and strip width beside the divider slot in mm |
| `handle_w`, `handle_h`, `handle_d`, `handle_r` | `60`, `8`, `12`, `4` | Drawer handle width, height, protrusion in front of the panel, and rounding of the two front corners in plan view in mm |
| `handle_peg_w`, `handle_peg_h`, `handle_peg_l`, `handle_grip` | `8`, `5`, `3`, `0.05` | Handle peg width/height (rising from the lower edge), insertion depth into the front panel, and press fit per side in mm |
| `div_foot_len`, `div_foot_h`, `div_pk_d`, `div_pos` | `5`, `1.2`, `1.5`, `6` | Divider foot length/height, floor pocket depth (all in mm), and divider position shown in the assembly preview |
| `phone`, `pbank`, `tablet` | `[146,70,11]`, `[140,70,16]`, `[250,160,8]` | Device envelope incl. case: length, height, thickness in mm |

Watch snap-pin, detent, and platform geometry is derived from fixed values at the top of `organizer.scad` (`watch_deck`, `watch_pivot_d`, `watch_pin_h`, `watch_snap_*`, `watch_detent_*`, etc.); normally these need no changes. Example for a watch row with the default six slots: `n_slots = 8, watch_row = 9` (slots 7 and 8 empty).

## Build, Tests and Files

OpenSCAD 2026.11 is required for the scripts. Generated `stl/`, `plates/`, `img/`, and `tests/out/` are ignored by git; the release workflow builds them from the tag, uploads the ZIPs to a draft release, and then publishes it.

```powershell
pwsh -File .\export_stl.ps1 -OpenScad '<path-to>\openscad.com'   # 28 STL files
pwsh -File .\make_3mf.ps1                                        # 13 plates + combined 3MF
pwsh -File .\render_images.ps1 -OpenScad '<path-to>\openscad.com' # 30 README images
pwsh -File .\tests\run_tests.ps1 -OpenScad '<path-to>\openscad.com' # 48 collision tests
pwsh -File .\tests\coverage.ps1 -TestLog .\tests\out\test.log -MinCoverage 100
pwsh -File .\tests\doccheck.ps1                                  # README/doc/version checks
```

| File | Purpose |
|---|---|
| `organizer.scad` | Parametric model (all parts and preview scenes) |
| `export_stl.ps1`, `make_3mf.ps1`, `render_images.ps1` | Export STLs (28 parts), build plates/combined 3MF (13 + 1 files), render images (30) |
| `joint_detail.scad` | Detail scenes used for joint and section images |
| `tests/` | Test runner (`run_tests.ps1`, `joint_test.scad`), mesh checks (`stlcheck.ps1`, `bbscheck.ps1`), `coverage.ps1`, `doccheck.ps1`; 48/48 tests, 100 % coverage |
| `.github/workflows/ci.yml`, `release.yml` | CI tests/assets build; release-please release with draft-first asset upload |
| `release-please-config.json`, `.release-please-manifest.json`, `version.txt` | Versioning and changelog metadata |

## Images

| | | |
|---|---|---|
| ![Isometric](img/v6_iso.png) | ![Front](img/v6_front.png) | ![Side](img/v6_side.png) |
| ![Top](img/v6_top.png) | ![Section view](img/v6_cut.png) | ![Exploded](img/v6_exploded.png) |
| ![Two drawer levels](img/v6_iso_2drawers.png) | ![Parts layout](img/v6_parts.png) | ![Honeycomb rack](img/v6_rack.png) |
| ![Power-supply box](img/v6_psu.png) | ![Drawer level](img/v6_drawer_level.png) | ![Drawer exploded](img/v6_drawer.png) |
| ![PSU front with USB slots](img/v6_cable_wall.png) | ![Plug-in joint](img/v6_joint.png) | ![Rack joint](img/v6_joint_rack.png) |
| ![PSU walls](img/v6_psu_walls.png) | ![Rollers](img/v6_roller.png) | ![Roller detail](img/v6_roller_detail.png) |
| ![Pull-out stop](img/v6_stop.png) | ![Cable holders](img/v6_holder.png) | ![Cable holder detail](img/v6_holder_detail.png) |
| ![Watch holders](img/v6_watches.png) | ![Watch holders on rack](img/v6_watch_rack.png) | ![Section](img/v6_section.png) |
| ![Stack](img/v6_stack.png) | ![Base plate section](img/v6_section_base.png) | ![Rear wall section](img/v6_section_back.png) |
| ![Plate section](img/v6_section_plate.png) | ![Rack section](img/v6_section_rack.png) | ![Drawer section](img/v6_section_drawer.png) |
