# Multi-Device Charging Station "Plug-In System" (v6.6.4, parametric)

Charging station for **3 smartphones (6")**, **2 power banks**, and **1 tablet (10")** –
all devices in cases, standing on their long edge, screen facing forward,
**side by side** across the width of the box in narrow slots, each leaning to the right
against the fin beside it. The devices sit with their length in the depth direction
and may overhang at the front/back. Footprint only **210 × 145 mm**. For
**Bambu Lab P1S / X1C**. Optionally, **three watch holders with charging-adapter seats**
(Galaxy Watch 7, Withings ScanWatch, Xplora Kidzi) are added in place of one fin:
round Ø 50 mm platform tilted 45° upward so the display faces forward, slim
round Ø 10 mm stem on the right side of the platform, offset 18 mm from the platform
centre (the cantilevered platform floats almost freely above the deck, with 2 mm of
edge overhang beyond the stem), plus charging-adapter pocket and open cable slot
with clamp. The platform is split into a fixed carrier disc on the stem and a separate
**rotating adapter tray** (central snap pin + socket, four detent nubs + dimples) that
snaps onto the base (and cannot simply fall off), clicks into four 90° positions in the
inclined platform plane, so each watch can be aligned individually without changing the tilt. With the deck rotated 90°,
the three holders stand side by side in the depth direction.

**Every part is printed individually and flat, and is only plugged together** – no
standard part is taller than 16 mm, no print takes longer than a few hours, and no
screws, glue, or loose pins are needed (the optional watch holders consist of two
printed parts each: the bases are printed upright, print height 85.8 mm, with brim;
the adapter trays lie flat). Only edges that are **outside** in the
assembled state are rounded; all edges in the plug-in joints stay sharp and seat
fully there.

**New in v6.6.4:** **Release workflow compatible with GitHub immutable releases.** release-please now creates each GitHub release as a draft (`"draft": true`, `"force-tag-creation": true`), the build uploads the three ZIP assets to the draft release with `gh release upload --clobber`, and only then publishes it with `gh release edit --draft=false --latest`. Published immutable releases can no longer receive assets after publication, so this draft-first order keeps the release build working; `workflow_dispatch` with a tag rebuilds and overwrites the assets of an existing draft release. No model, part, plate, or image changes; volumes, part counts, and asset counts are unchanged from v6.6.3. **23 STL files**, **11 plates**, **12 3MF files** (`smartphone-organizer_v6.6.3mf`), **30 images**. All **35 tests** and variants pass, as does OpenSCAD 2021.01; STL and 3MF checks pass.

**New in v6.6.3:** **Snap-in retention for the rotating adapter trays.** The central pivot pin on each carrier disc is now a **snap pin**: four flexible spring fingers (30° wide, 0.5 mm wall, stem Ø 5.7 mm, barbs Ø 6.5 mm, 0.25 mm radial undercut, 45° insertion chamfer, 2.0 mm high) snap through a narrow lip (Ø 6.0 mm opening, 0.3 mm high) into a chamber (Ø 6.8 mm, 2.15 mm deep) in the tray underside. The trays click onto the bases, are held axially and **cannot simply fall off**; the 0.5 mm lift over the detent nubs stays clear of the barbs (0.15 mm clearance), so the 90° detents keep working smoothly. To remove a tray intentionally, lift it by the pin height of 2.0 mm so the barbs cam inward and pass the lip; the tray only starts catching after about 0.65 mm. To keep a 0.55 mm ceiling under the pocket floor, the material under the pocket grows by 1.2 mm (`watch_deck = 4.2` mm: 1.5 mm carrier disc + 2.7 mm tray floor; platform thickness 10.6 mm Galaxy, 13.3 mm Withings, 8.3 mm Xplora; base print height max 85.8 mm, trays 9.1 / 11.8 / 6.8 mm). Foot, stem, Ø 50 mm platform, tilt, pockets, cable slot, detents, preview angles, plate 11 layout, part counts, and asset counts are unchanged. **Volumes:** Galaxy 7.53 + 12.94 = 20.47, Withings 7.23 + 13.73 = 20.96, Xplora 7.78 + 12.04 = 19.82 cm³ (rounded **20.5 / 21.0 / 19.8 cm³**; together **61.2 cm³**, unrounded 61.25 cm³; with them **895.8 cm³**, unrounded 895.83 cm³; sum of rounded individual part volumes 896.0 cm³; standard 26 parts unchanged at **834.6 cm³**). **23 STL files**, **11 plates**, **12 3MF files** (`smartphone-organizer_v6.6.3mf`), **30 images**. All **35 tests** including the new `watch_snap` test (trays lifted 1.2 mm are still held by the barbs: about 2 mm³ for all three, about 0.7 mm³ each) and `watch_release` test (trays lifted 2.0 mm clear the pins for removal) and variants pass, as does OpenSCAD 2021.01.

**New in v6.6.2:** **90° detents for the rotating adapter trays.** Four small tapered nubs (`watch_detent_n = 4`, base Ø 2.6 mm, top Ø 1.6 mm, 0.5 mm high, 45° flanks, on a 20 mm radius at 45° + k·90°) on each fixed carrier disc engage four matching conical dimples (Ø 2.8 mm at the opening, 0.6 mm deep) in the tray underside, so each tray clicks into and is held at **0°, 90°, 180°, and 270°** in the inclined platform plane; the 45° flanks cam the tray up 0.5 mm over the nubs between positions (the pivot pin still engages at least 0.5 mm). Radial and top clearance are 0.1 mm, and the tray can still be lifted off upward. Geometry, print orientations, preview angles, plate 11, part counts, and asset counts are unchanged; the nubs and dimples change the volumes only marginally: Galaxy 7.68 + 10.63 = 18.31, Withings 7.38 + 11.42 = 18.80, Xplora 7.84 + 11.49 = 19.33 cm³ (rounded **18.3 / 18.8 / 19.3 cm³**; together **56.4 cm³**, unrounded 56.43 cm³; with them **891.0 cm³**, unrounded 891.02 cm³; sum of rounded individual volumes 891.3 cm³; standard 26 parts unchanged at **834.6 cm³**). **23 STL files**, **11 plates**, **12 3MF files** (`smartphone-organizer_v6.6.3mf`), **30 images**. All **33 tests** including the new `watch_detent` test (trays halfway between detents at 45° sit on the nubs: about 7 mm³ per holder, about 21 mm³ for all three) and `watch_ride` test (the trays lifted 0.5 mm at 45° clear the nubs) and variants pass, as does OpenSCAD 2021.01.

**New in v6.6.1:** **Rotating adapter trays on the watch stems.** Each watch holder now consists of two printed parts: a **base** (`watch_*_base`: groove foot, slim round Ø 10 mm stem, fixed carrier disc 1.5 mm thick with a central Ø 6 mm pivot pin) and a **rotating adapter tray** (`watch_*_tray`: Ø 50 mm disc with the adapter pocket and open cable slot/clamp, Ø 6.3 mm socket in its underside). The tray sits on the carrier face and turns freely around the platform normal on the pivot pin, so the charging adapter and watch can be rotated in the inclined platform plane without changing the forward/up tilt. The preview and assembly show Galaxy at 0° and ScanWatch and Kidzi rotated **−90°** so the **watch bands lie top and bottom** and the cable slot exits to the right; the Kidzi model now shows its bands perpendicular to the cable direction. Pocket and cable slot geometry are unchanged. The material under the pocket is split into a 1.5 mm carrier disc and a 1.5 mm tray floor (2.4 mm on Xplora because the platform is at least 8 mm thick; total 3.0 mm, 3.9 mm on Xplora; overall platform thickness 9.4 mm Galaxy, 12.1 mm Withings, 8.0 mm Xplora); the trays are printed flat, the bases upright (max print height 86.0 mm). **Volumes:** Galaxy base 7.7 + tray 10.6 = **18.3 cm³**, Withings 7.4 + 11.4 = **18.8 cm³**, Xplora 7.8 + 11.5 = **19.3 cm³**; all three watch holders together **56.4 cm³** (unrounded 56.44 cm³), with them **891.0 cm³** (32 parts / 23 different printed parts, unrounded 891.03 cm³; standard 26 parts unchanged at **834.6 cm³**). **23 STL files**, **11 plates** (plate 11 now holds the three bases and three trays in a 3 × 2 grid), combined project `smartphone-organizer_v6.6.3mf` with **12 3MF files**, **30 images**. All **31 tests** including the new `watch_turn` test (trays on their pivot pins at 0/90/180/270° must not collide) and variants pass, as does OpenSCAD 2021.01.

**New in v6.6:** **Deck rotated 90° – devices side by side, USB at the front, mains cable at the rear right, watch holders with round stem and forward-facing display.** The seven fins now run across (blades 131 mm long in depth direction y, 40 or 80 mm high, 2.9 mm thick) and carry the devices **side by side** across the width of the box: slot 1 on the left … slot 6 on the right, each device stands on its long edge, runs front to back, and leans to the right against the fin beside it. The rack plate is flush with the box (**210 × 145 × 6 mm**, no overhang; 15 continuous grooves now run from left to right, 5 columns × 3 grooves in the depth direction) and its volume drops from 152.7 to **126.3 cm³**: the lower honeycomb layer now has open cells between the groove columns – two centred hex rows in every free band between the five groove columns (default `hex_c = 6`, `hex_t = 1.7`: 4 gaps × 2 rows with 24 + 23 staggered cells = **188 cells**; the narrow outer bands stay solid; the 1.5 mm rings around the grooves and the tenons stay solid). The shorter fins go from 14.5 to **12.2 cm³** (standard) and from 24.0 to **20.1 cm³** (tall); with the cable clamp fitted, the fin top edge under the clamp stays sharp (no edge rounding across the blade thickness). **Power-supply box:** the six USB-C slots (14 × 8 mm) are in the **front** wall (`psu_wall_front`, centred on the wall), the C7 hole (21 × 11 mm) in the **rear** wall (`psu_wall_back`) on the **right**; the side walls have no cable holes and are the **same** part (`psu_wall_side`, 2×, the right one rotated 180°). Volumes: PSU wall front 34.3, rear 33.9, side 23.7 cm³ each. **Cable holder:** narrow C-ring (wall 1.2 → **0.9 mm**, plain round cross-section, outer Ø 6.2 mm) at the front top of each fin, channel longitudinal (y), opening at the top; the offset to the right is calculated from the device tilt (standard fin 0.709 mm, tall fin 0.793 mm). **Watch holders:** round Ø 50 mm platform tilted 45° upward so the display faces **forward**, with a slim **round Ø 10 mm stem** on the right side of the platform, offset **18 mm** from the platform centre – the stem spans the platform's right edge (2 mm overhang of the platform beyond the stem), and the platform cantilevers almost freely to the left above the deck. There is no 45° flare because the stem diameter equals the foot width (10 mm); the foot is still 3 ribs + a 10 × 12 mm foot plate in the rack grooves, and the adapter pocket, cable slot/clamp, and adapter data are unchanged. With the deck rotated 90°, the three holders stand side by side in depth direction y (columns 1, 3 and 5, spacing 52.5 mm) instead of a fin. Watch holder volumes: Galaxy **17.4**, Withings **17.9**, Xplora **19.3 cm³** (together **54.6 cm³**, unrounded 54.61 cm³). **Total volume standard** 878.3 → **834.6 cm³** (26 parts; unrounded 834.59 cm³), with watch holders 1121.8 → **889.2 cm³** (unrounded 889.20 cm³). All **30 tests** and variants (`wall = 3/4`, `plate_t = 2/5`, `wall_style = honeycomb_skin/solid`, `n_slots = 8, watch_row = 9`) pass, as does OpenSCAD 2021.01. Every test has a declared expectation, and the runner prints `COVERAGE: 30/30 tests passed (100.0%)` and exits nonzero on failure (new test `rack_hex`). CI (`.github/workflows/ci.yml`) runs the full unit tests plus the 100% coverage gate, Markdown/documentation checks, key variant tests, and builds the newest assets (20 STL, 12 3MF, 30 images). **20 STL files**, **11 plates**, combined project `smartphone-organizer_v6.6.3mf` with **12 3MF files**. The following version notes are historical; current dimensions and volumes are in the tables.

**New in v6.5:** **Closed tenon pockets on all walls.** As previously only on the four power-supply walls, now **all seven walls** have **closed pockets** at their top edge for the tenons of the wall or rack plate above: the tenons of all walls are only **`deck_tenon_w` wide** (default **3 mm**; `max(1,2; min(3; wall − 1.6))`) and centred in the wall thickness, the pockets **`deck_pocket_w` wide** (3.1 mm) and also centred (with `wall = 5`, 0.95 mm of wall remains on each side; with `wall = 3`, 0.75 mm). The **holes in the plate** and the **eight blind pockets of the base plate** are also only 3.1 mm wide and centred; the rack plate keeps its narrow tenons. The walls remain closed on the outer and inner faces (open only at the top). **Volumes:** base plate 117.4 → **118.5 cm³**, plate 49.8 → **50.4 cm³**, rear wall of drawer box 60.6 → **60.5 cm³**, box side walls 49.0 → **48.9 cm³** each, PSU walls front/rear 34.2 → **34.0 cm³**, left 23.9 → **23.7 cm³**, right (cable) 23.5 → **23.2 cm³**; **standard** 877.8 → **878.3 cm³** (26 parts; unrounded 878.26 cm³), with watch holders 1121.3 → **1121.8 cm³** (unrounded 1121.79 cm³). The `pocket_closed` test now checks **all six wall types** on both wall faces (drawer box rear/left/right and PSU front/rear, left, right with cable); all **29 tests** and variants (`wall = 3/4`, `plate_t = 2/5`, `wall_style = honeycomb_skin/solid`, `n_slots = 8, watch_row = 9`) pass, as does OpenSCAD 2021.01. **20 STL files**, **11 plates**, combined project `smartphone-organizer_v6.5.3mf` with **12 3MF files**.

**New in v6.4 (only up to v6.5; replaced in v6.6 by the slim-stem geometry):** **Watch holders for closed bands – band around the column, puck at the front.** The three watch holders are now **wrist-like columns** (52 × 32 mm, corner radius 4 mm, circumference about 161 mm) around which the watch is placed from above with its **band closed** – the band wraps around the column like around a wrist, and the watch no longer needs to be opened. The charging adapter sits in a **U-shaped seat open at the front and top** in the front face (adapter inserted from above, cable exits at the top); the watch lies **on its side** (12-6 horizontal) with its back on the puck, display facing forward. The column tilts 5° to the rear (the puck points slightly upward and rests on the pocket floor); the flare leads from 10 × 12 to 52 × 32 mm at 21 mm height; `watch_h = 70` mm puck centre above the deck, column top 97 mm above the deck, **print height 99.9 mm**. The column is hollow inside (3.5 mm wall, chamber open at the top) and can be printed upright **without supports**. The previous parameters `watch_tilt` and `watch_cable` are removed; `watch_h`, `watch_fit`, and `watch_row` remain. **Watch holders** Galaxy 30.7 → **81.2 cm³**, Withings 30.3 → **75.3 cm³**, Xplora 33.0 → **87.0 cm³** (together 93.9 → **243.5 cm³**, unrounded 243.53 cm³); **total volume standard** unchanged at **877.8 cm³** (26 parts; unrounded 877.9 cm³), with watch holders 971.8 → **1121.3 cm³** (sum of rounded individual volumes; unrounded 877.88 + 243.53 = 1121.41 cm³). The tests `watch_fit`, `watch_cases`, `watch_rack`, `watch_foot` (0.6 cm³), `watch_fins`, `watch_side_by_side`, and `fin_free` check the new geometry; all **29 tests** and variants pass. **20 STL files**, **11 plates**, combined project `smartphone-organizer_v6.4.3mf` with **12 3MF files**.

**New in v6.3:** **Continuous grooves in the rack plate – fins freely placeable.** The narrow grooves of the upper groove layer now run **in 5 columns with 3 grooves each side by side (15 grooves, each 2.1 mm wide, 3 mm deep) continuously from front to back** – from the front edge of the first fin row at y = 3 mm (standard `rim_w`) to the end of the rearmost foot strip at 157.4 mm, without interruption after three grooves. Matching this, fins and watch holders have **three continuous narrow ribs per column** (2 mm wide, 12 mm long in y, 2.9 mm high, anchored in the foot plate with `fin_rib_embed = 0.2`) and a **foot plate 10 × 12 × 1.2 mm** that rests on the deck: every fin and every watch holder can be plugged into the grooves at any y position, and the spacing between fins is freely selectable (friction fit with `fit = 0.1`). The preview still shows fin and watch holder rows at the previous standard positions (`fyr(i)`), the watch holders in columns 1, 3, and 5. **Rack plate** 159.7 → **152.7 cm³**, **fin** 14.3 → **14.5 cm³**, **rear fin** 23.8 → **24.0 cm³**, **watch holders** 30.7/30.2/32.9 → **30.7/30.3/33.0 cm³**; **total volume standard** 883.4 → **877.8 cm³** (26 parts; unrounded 877.9 cm³), with watch holders 977.2 → **971.8 cm³** (unrounded 971.8 cm³; watch holders together 93.9 cm³). New test `fin_free` (fin and watch holder at a freely chosen y position); all **29 tests** and variants pass. **20 STL files**, **11 plates**, combined project `smartphone-organizer_v6.3.3mf` with **12 3MF files**.

**New in v6.2:** **Watch holders tilted 45°, groove grid on a two-layer rack plate, closed pockets for the rack tenons, tighter cable holder.** The three watch holders are no longer upright: their round platform (Ø 50 mm) is **tilted 45° forward** (`watch_tilt = 45`), so the display faces diagonally forward/up and remains readable while charging. The platform centre is still 70 mm above the deck top surface; the foot is now a **column of the groove grid** (10 × 12 mm footprint: three narrow ribs 2 × 2.9 mm plus a 1.2 mm foot plate on the deck), above it a 45° flare to 18 × 18 mm and the column; the column ends at the 45° underside of the tilted disk (printable without supports, print height 89.8 mm, brim recommended). The **Galaxy Watch 7 adapter is round** (Samsung EP-OR900, Ø 29.3 × 6.8 mm; round pocket Ø 29.7 mm), Withings remains round (Ø 35 mm), Xplora rectangular. **Rack plate (cover) two-layered:** below a **honeycomb layer** (3 mm, full area, solid under foot areas and tenons; open cells from below, closed at the top by the groove layer), above it a **groove layer** (3 mm) – together **6 mm** instead of 3 mm. Instead of the square feet/slots, each fin row now has **5 columns side by side and 3 narrow grooves one behind the other in each** (grooves 10.1 × 2.1 mm, 3 mm deep; ribs 10 × 2 mm, 2.9 mm high); the fins have matching narrow ribs with a **foot plate 10 × 12 × 1.2 mm** that rests on the deck (the watch holders use one column each). Because of the 12 mm deep foot strip, the rack plate is **160.4 mm** deep (15.4 mm beyond the footprint; fin blades still end at 148.3 mm): rack plate 82.7 → **159.7 cm³**, rear fin 23.7 → 23.8 cm³, total volume standard 805.8 → **883.4 cm³** (26 parts; unrounded 883.7 cm³). The three watch holders together now weigh only **93.8 cm³** (Galaxy 30.7, Withings 30.2, Xplora 32.9; with them 977.2 cm³). **Closed pockets on the PSU walls:** the eight tenons of the rack plate are now only **3 mm wide** (`deck_tenon_w`; correspondingly narrower when `wall` is below 5 mm) and sit in **closed pockets** (10.1 × 3.1 × 3.3 mm) at the top edge of all four PSU walls, which surround the tenons on all four sides (open only at the top; with `wall = 5`, 0.95 mm of wall remains on each side). **Tighter cable holder:** `holder_d` 4.6 → **4.4 mm** (opening 4.0 mm); the ring weighs 88.5 instead of 90.2 mm³. **20 STL files**, **11 plates** (plate 11: three watch holders, 89.8 mm high), combined project `smartphone-organizer_v6.2.3mf` with **12 3MF files**. New test `pocket_closed` (pockets have material on both wall faces); the watch holder tests check the tilted geometry; all **28 tests** and variants pass.

**New in v6.1:** **Three optional watch holders with charging-adapter seats.** One printed part each for **Galaxy Watch 7 BT** (Samsung charger EP-OR900), **Withings ScanWatch** (round charging puck), and **Xplora Kidzi** (magnetic pogo charging cable). Each holder has **a square foot** (10 × 10 × 3 mm, like a fin foot) and plugs into one of the five square slots of **a fin row**; three holders stand side by side in slots 1, 3, and 5 (spacing 70 mm) **instead of the fin**. On top, each holder carries a round platform (Ø 50 mm, 70 mm above the rack plate) with a **pocket for the standard charging adapter**: the adapter is inserted from above, stands 0.4 mm proud of the platform, and stays in the holder; the charging cable exits to the rear through an open cable slot and is clamped in the ring. The watch is placed flat on the adapter (back on the adapter, display on top). The holders are solid and are printed upright on the foot (foot 10 × 10 mm, 45° flare to 18 × 18 mm, column, 45° cone to the platform – without supports, brim recommended). Around the holder row, **two slots in front and two behind must remain empty** (`slot = "none"`, correspondingly fewer at the edge), otherwise the platform hits fins or devices; example: `n_slots = 8`, `watch_row = 9` (slots 1–6 as standard, slots 7–8 empty). The rack plate is now **155.4 mm** deep (10.4 mm instead of 3.3 mm behind the footprint), so that even the rearmost fin foot or watch holder foot rests on the plate: rack plate 79.3 → **82.7 cm³**, total volume 802.4 → **805.8 cm³** (26 standard parts). On top come the three optional watch holders (Galaxy 43.1, Withings 44.0, Xplora 46.2 = **133.3 cm³**). **20 STL files**, **11 plates** (plate 11: the three watch holders), combined project with **12 3MF files**. New tests `watch_fit`, `watch_cases`, `watch_rack`, `watch_foot`, `watch_fins`, `watch_side_by_side`.

**New in v6.0:** **New plug-in system – tenons at the bottom, pockets at the top, plates with holes.** The walls of each box now have **tenons at the bottom edge** and **pockets at the top edge** (previously the other way round). The lowest plate of the stack is the **base plate** (7 mm thick): it has **no tenons, only eight blind pockets** from the top side, into which the tenons of the drawer box plug. The **plate** above it (cover of the drawer level, at the same time the floor of the power-supply compartment) is a flat sheet with **eight through holes**: the tenons of the walls below reach through the holes and engage the pockets on the underside of the PSU walls – so the tenons of the PSU walls pass through the plate into the pockets of the drawer walls. On top of the PSU box comes the **rack plate**; it is always at the very top and therefore has **eight tenons on its underside** that engage the pockets of the PSU walls. The joint is a **friction fit** (0.1 mm clearance per side, `fit_tenon`): the tenons do not slip out by themselves, but the levels can be separated without tools. Guide grooves, tongues, and corner blocks are gone – the plates are smooth. **Power-supply box:** the four PSU walls have a **third honeycomb row** (wall height 45 instead of 40 mm, inside height of the PSU compartment 45 mm). The USB holes are smaller (only a USB-C plug has to fit through: **14 × 8 mm**, horizontal), the mains cable hole has the former size of the USB holes (**21 × 11 mm**); the cable wall is a normal flat honeycomb wall like the left one; all holes are **horizontal and centred** and surrounded by a **2 mm wide solid frame** so the oval opening remains clearly visible. **Honeycomb in the rack plate and box side walls:** the rack plate carries equal numbers of cells to the left and right of the fin slots (3 columns each, the right strip is the mirror image of the left); the side walls of the drawer box carry one more honeycomb row than before (11 instead of 10, the honeycomb field reaches to 5 mm below the top edge). **Print orientation:** all walls lie flat on the print bed with the tenons at the bottom edge; the rack plate is always flipped (tenons up). 17 different printed parts, 26 parts, 10 plates. Created and checked with OpenSCAD 2026 (also runs with OpenSCAD 2021.01).

**New in v6.0.1:** The fins now plug into the rack plate with **five square feet each** (10 × 10 mm, 3 mm high) in **five square through slots** (instead of one continuous 150 mm slot); the webs between the slots and the blade ends support the blade. Rack plate 60.4 → 79.3 cm³, fin 17.3 → 14.3 cm³, rear fin 26.7 → 23.7 cm³; total volume 804.4 → **802.4 cm³**.

**New in v5.3 (earlier):** Drawer box anchored in the base plate (guide groove with dovetail) – replaced in v6.0 by the tenon-and-pocket joint.

**New in v4.4:** The drawer runs on **four rollers** (Ø 12 mm, loose
plug-in parts) in **printed-in forks** under its side walls, is guided by
**rails** on the inside faces of the box, and has a
**pull-out stop**: catch tabs on the drawer bottom hit stop blocks on the box walls after 45 mm of travel. As a result, the drawer sits 12 mm higher, the front panel has 2 mm clearance above the plate, and is 2 mm lower (94 instead of 96 mm).

**New in v5.2:** **Cable holders on top of the fins.** The printed-in cable holder of each fin now sits **on top of the fin's top edge** – the channel runs parallel to the fin length, its bottom edge lies on the fin top edge, and the **opening faces upward**: the USB cable is pressed into the slot from above and then rests on the fin. At the right fin end, the holder projects 3 mm beyond the end face as a nose. **Drawer only plugged:** the drawer bottom now has a **tongue** at the front edge that plugs into a pocket in the front panel (previously the bottom only abutted the front panel); the front panel pockets are 3 mm deep. **Handle with sharp edges at the front panel:** the handle bar projects from the front panel face at full width with sharp edges; only the front and the ends are rounded. **Open honeycomb:** by default, the honeycomb openings go through both sides (`wall_style = "honeycomb_open"`) – there is no 1-layer skin any more, nothing is printed over open cells; the skin remains an option (`honeycomb_skin`). **Uniform print orientation:** without skin, all parts in the print layout are oriented as in the assembly (walls with tenons up and pockets down, grooves up); only with skin are they flipped for printing.

**New in v5.0 – parametric:** The model can be adapted in the **MakerWorld "Parametric Model Maker"** and in the OpenSCAD Customizer: number and type of device holders (slots), number and height of drawers, height of the PSU compartment, number of USB holes, wall style (solid, honeycomb with skin, honeycomb open), drawer with or without rollers, with or without pull-out stop, cable holders on the fins with selectable diameter, width and depth of the box. The default values produce the model in the current version v6.6 (3 smartphones, 2 power banks, 1 tablet); the three watch holders are optional separate printed parts (`watch_row`). See section [Parametric Model](#parametric-model-makerworld).

**New in v5.1:** The **cable holders on the fins** (since v4.5) lie along the fin; since v5.2 they sit on top of the fin's top edge (see above). Since v6.6, the USB cable comes from the front out of the PSU compartment, runs through the ring, and then drops to the device's USB port. The holder is designed for nylon-braided USB cables (about 4 mm) (`holder_d` adjustable) and is printed together with the fin – there is no extra part.

**New in v4.3:** **Drawer bottom, side walls, and rear wall** now also have the
hexagon honeycomb like all other parts (10 mm solid border protects the groove,
front-panel pocket, and notches; since v5.2 the honeycomb is open, before that the skin was inside).
As a result, the drawer is about 60 cm³ lighter
(total 789.0 → 729.7 cm³).

**New in v4.2:** **Rounded edges only on outside edges.** The walls are now
sharp-edged – their top and bottom edges and their ends sit in the groove,
the plate above, and the notches, and now rest flat there (previously
they were rounded and touched the groove only along a line). The drawer bottom
and the rear of the front panel are also sharp; of the drawer walls, only the
top edge is rounded (the open rim of the drawer).

**New in v4.1:** Every plate has a **3 mm wide full-thickness rim** on the outside
(no more thin web at the plate edge), and the honeycomb cells are closed on the
**inside with a thin skin** (option `honeycomb_skin`,
default since v5.2: honeycomb open) – with skin, the openings remain visible from
the outside, while the inside faces are smooth (nothing falls through).

![Overall view](img/v6_iso.png)

## Dimensions

| | |
|---|---|
| Footprint | 210 × 145 mm (161 mm deep including the projecting drawer and handle); the rack plate is flush at 210 × 145 mm |
| Drawer level | 100 mm (base plate 7 mm, of which 4 mm project under the walls; walls 97 mm with 6 mm tenons, open at the front); interior approx. 194 × 134 × 97 mm |
| Drawer | body 188 × 125 × 82 mm, front panel 209 × 94 mm with handle (2 mm clearance above the plate); interior approx. 182 × 122 × 79 mm; travel 45 mm |
| Power-supply level | 48 mm (plate 3 mm, four walls 45 mm high = interior height); interior approx. 194 × 129 × 45 mm |
| Rack | rack plate 210 × 145 × 6 mm (two layers: bottom 3 mm honeycomb, top 3 mm grooves with **15 continuous narrow grooves from left to right**, 5 columns in depth direction y; the honeycomb layer has open cells in the free bands between the five groove columns, two centred hex rows per gap, 188 cells by default, while the narrow outer bands stay solid) with eight narrow tenons (3 mm wide, 3 mm high) on the underside; seven fins 40 mm high (blades 131 mm long in y, 2.9 mm thick), the fin to the right of the tablet slot 80 mm high; optional three watch holders, each in two printed parts (base: foot 10 × 12 mm, slim round Ø 10 mm stem offset 18 mm to the right of the platform centre under a cantilevered round carrier disc Ø 50 mm, tilted 45° upward with the display facing forward, platform centre 70 mm above the deck, base 85.8 mm high; rotating Ø 50 mm adapter tray with central snap socket, printed flat) |
| Height without devices | 244 mm to the top edge of the cable holder on the tall fin to the right of the tablet slot (blade top edge 239 mm; optionally the watch platforms reach up to 246 mm, and with watches placed on them up to about 255 mm) |
| Height with devices | approx. 317 mm (the tablet projects the highest) |

Slots from left to right: 2 × 20 mm (power bank), 3 × 20 mm (smartphone),
1 × 25 mm (tablet) = 125 mm, plus 7 fins at 2.9 mm = 20.3 mm; the fin rows
are centred across the rack width: the first fin starts at
x = 27.8 mm, the last ends with its foot at x = 182.2 mm, leaving
27.8 mm of margin on each side. The fin blades run in the depth direction from y = 7 to
138 mm (131 mm long); the 12 mm deep foot areas (foot plates with ribs)
lie between y = 15 and 130 mm. The 15 narrow grooves run
**continuously from left to right** (x = 3 to 207 mm) in 5 columns across the
depth; fins and watch holders can be plugged in along the grooves at any x position,
and the spacing between them is freely selectable. The devices sit centred in the
depth direction: power banks (140 mm) stay inside the rack with 2.5 mm on each side,
smartphones (146 mm) overhang by 0.5 mm at the front/back, the tablet (250 mm)
by 52.5 mm each.

> **Tablet:** A 10" tablet is about 250 mm long in landscape orientation (parameter default
> `tablet = [250, 160, 8]`), stands in slot 6, and overhangs the 145 mm deep box by about
> 52.5 mm at the front and back with its length; it leans against the
> 80 mm high fin to its right and remains stable there. If you want less overhang,
> reduce `tablet` or choose a smaller tablet.

## Construction (Plug-In System)

Stack from bottom to top: **base plate** (7 mm, pockets only) → **drawer box** (rear wall + two side walls, open at the front; tenons at the bottom in the base plate, pockets at the top) → **plate** (3 mm, eight through holes) → **power-supply box** (four walls; tenons at the bottom through the plate into the pockets of the drawer walls, pockets at the top) → **rack plate** (eight narrow tenons at the bottom in the closed pockets of the PSU walls, two-layered from honeycomb layer and groove layer, with the FINS on top). Each wall has tenons only at the bottom edge and pockets only at the top edge – nothing can be plugged in the wrong way round (see [The Plug-In Connections](#the-plug-in-connections)).

| Part | Quantity | Size (print orientation, L × W × H) | Volume |
|---|---|---|---|
| Base plate (lowest plate of the stack, pockets only) | 1 | 210 × 145 × 7 mm with eight blind pockets 6.3 mm deep from the top side | 118.5 cm³ |
| Plate (cover of the drawer levels, floor of the PSU compartment) | 1 | 210 × 145 × 3 mm with eight through holes | 50.4 cm³ |
| Rack plate (two layers: honeycomb layer + groove layer with 15 continuous grooves from left to right, with tenons) | 1 | 210 × 145 × 6 mm (3 mm honeycomb + 3 mm grooves, grooves 2.1 mm wide and 3 mm deep, continuous from x = 3 to 207 mm, 5 columns in y; honeycomb layer with open cells between the groove columns: two centred hex rows per gap, 188 cells by default, narrow outer bands solid) with eight tenons 3 mm on the underside (print height 9 mm) | 126.3 cm³ |
| Rear wall of drawer box | 1 | 204 × 103 × 5 mm (body 97 mm + two tenons 6 mm, closed pockets at the top) | 60.5 cm³ |
| Side wall of drawer box, left | 1 | 136.4 × 103 × 7.7 mm (with rail and stop block, two tenons at the bottom, closed pockets at the top) | 48.9 cm³ |
| Side wall of drawer box, right (mirror image) | 1 | 136.4 × 103 × 7.7 mm (with rail and stop block, two tenons at the bottom, closed pockets at the top) | 48.9 cm³ |
| PSU wall front (USB) | 1 | 204 × 51 × 5 mm (body 45 mm + two tenons 6 mm, closed pockets at the top; six USB slots 14 × 8 mm, evenly distributed and centred on the wall) | 34.3 cm³ |
| PSU wall rear (C7 on the right) | 1 | 204 × 51 × 5 mm (body 45 mm + two tenons 6 mm, closed pockets at the top; C7 slot 21 × 11 mm on the right) | 33.9 cm³ |
| PSU wall side (left and right, same part) | 2 | 133.8 × 51 × 5 mm (body 45 mm + two tenons 6 mm, closed pockets at the top, no cable holes) | 23.7 cm³ |
| Standard fin (for power-bank/smartphone slots) with cable holder | 6 | 134 × 48.7 × 12 mm in print orientation (blade 131 × 40 × 2.9 mm in y × z × x; foot: 5 columns in y with 3 continuous ribs each in x + foot plate 10 × 12 mm; holder sits at the front top of the sharp fin top edge and projects 3 mm beyond the front fin end) | 12.2 cm³ |
| Tall fin (to the right of the tablet slot) with cable holder | 1 | 134 × 88.7 × 12 mm in print orientation (blade 131 × 80 × 2.9 mm) | 20.1 cm³ |
| Front panel (with handle) | 1 | 209 × 94 × 4 mm, handle 12 mm high | 59.0 cm³ |
| Drawer bottom | 1 | 188 × 125 × 3 mm (with two catch tabs on the sides and a 2.8 mm long tongue at the front edge; printed size 192 × 127.8 mm) | 40.9 cm³ |
| Drawer side wall, left | 1 | 126.3 × 93 × 3 mm (with two forks for the rollers) | 21.5 cm³ |
| Drawer side wall, right (mirror image) | 1 | 126.3 × 93 × 3 mm (with two forks for the rollers) | 21.5 cm³ |
| Drawer rear wall | 1 | 188 × 80 × 3 mm | 28.4 cm³ |
| Roller (disk with hub and mushroom head) | 4 | Ø 12 × 7 mm | 0.3 cm³ |
| **Total** | **26 parts (17 different printed parts)** | | **834.6 cm³** |

**Optionally**, three watch holders are added, each in two printed parts:
Galaxy Watch 7 base **7.53 cm³** + tray **12.94 cm³** = **20.47 cm³** (rounded **20.5 cm³**),
Withings ScanWatch base **7.23 cm³** + tray **13.73 cm³** = **20.96 cm³** (rounded **21.0 cm³**),
Xplora Kidzi base **7.78 cm³** + tray **12.04 cm³** = **19.82 cm³** (rounded **19.8 cm³**) – together
**61.2 cm³** (rounded from 61.25; with them **895.8 cm³**, rounded from 895.83; 32 parts / 23 different printed parts).
The table rounds totals to one decimal place; unrounded the standard parts total
834.59 cm³ and with watch holders 895.83 cm³ (sum of rounded individual part volumes
834.9 + 61.1 = 896.0 cm³).

![Parts overview](img/v6_parts.png)

### The Plug-In Connections

Each wall has **tenons at the bottom edge** and **pockets at the top edge** –
never the other way round. The tenons sit in the pockets of the wall or plate
below, and the pockets at the top edge receive the tenons of the wall above.
The plates in between are flat sheets with through holes at the tenon positions:
the tenons of the walls reach through the holes and engage the pockets of the next
wall behind them. Only the two outer plates of the stack differ: the **base plate**
(lowest plate, 7 mm thick) has no tenons, but **eight blind pockets** from the top
side, and the **rack plate** (top plate) has **eight tenons on its underside** for
the pockets of the PSU walls. This makes it impossible to plug in a wall the wrong
way round: a wall whose tenons would match the pockets is upside down, and no plate
can be plugged into the wrong place.

| Joint | Dimensions | Effect |
|---|---|---|
| **Tenons** at the bottom edges of the walls | 10 mm long, 6 mm high (3 mm plate + 3 mm engagement depth), `deck_tenon_w` wide (default 3 mm; `max(1,2; min(3; wall − 1.6))`), centred in the wall thickness, chamfered 1 mm at the tip, two per wall | Sit in the narrow hole of the plate below (3.1 mm wide) and reach 3 mm into the closed pocket at the top edge of the wall above; at the lowest level they sit completely in the blind pocket of the base plate |
| **Pockets** at the top edges of the walls (all seven walls) | 10.1 mm long (tenon + 0.1 mm clearance), 3.3 mm deep (3 mm engagement depth + 0.3 mm clearance), `deck_pocket_w` wide (default 3.1 mm) and centred in the wall thickness; with `wall = 5`, 0.95 mm of wall remains on each side (with `wall = 3`: 0.75 mm) | Receive the tenons of the wall above; material remains on the outer and inner faces (open only at the top) |
| **Pockets of the base plate** | eight blind pockets, 10.1 × 3.1 mm, 6.3 mm deep from the top side (0.7 mm of material remains below the pocket floor) | Receive the tenons of the drawer box walls (6 mm high, 0.3 mm clearance to the pocket floor) – the base plate has no tenons |
| **Holes in the plate** | eight through holes, 10.1 × 3.1 mm | The tenons of the walls below reach through; the plate rests on the top edges of the walls |
| **Tenons of the rack plate** | eight, 10 mm long, 3 mm high, 3 mm wide (`deck_tenon_w` like all wall tenons; with `wall` below 5 mm, `wall` − 1.6 mm), chamfered 1 mm, on the underside | Sit in **closed pockets** at the top edges of the four PSU walls – the rack plate is always at the very top and therefore always has tenons |
| **Pockets of the PSU walls (rack tenons)** | eight closed pockets at the top edge, each 10.1 × 3.3 mm in plan, 3.1 mm wide (`deck_pocket_w` = `deck_tenon_w` + 0.1 mm), centred in the wall thickness (as on all walls) | Surround the narrow tenons of the rack plate on all four sides (open only at the top); the wall remains closed on the outer and inner faces |
| **Notches** at the wall ends | inner half of the wall (floor 2.2 mm from the outer face), 5.2 mm long | The side walls sit in them – the corners are flush and overlap |
| **Fin feet** | per fin, 5 columns in depth direction y (spacing 25 mm, foot area 115 mm long, each 8 mm shorter than the blade) with **3 narrow, continuous ribs** each in x (each 2 mm wide in y, 12 mm long in x, 2.9 mm high, anchored 0.2 mm in the foot plate) and a **foot plate** 10 × 12 × 1.2 mm (y × x) on the deck | The ribs sit in 3 narrow grooves per column (each 2.1 mm wide, 3 mm deep, **continuous from left to right**, x = 3..207 mm, 15 grooves in 5 columns) in the upper layer of the rack plate; the foot plates rest on the deck and carry the blade or holder. The fins can be plugged into the grooves at any x position – the spacing between them is freely selectable |
| **Watch holder foot** | 1 column (10 × 12 mm) per holder base: 3 narrow, continuous ribs in x (2 × 2.9 mm, 12 mm long in x) + 1.2 mm foot plate (like a fin foot, but only one column) | Plugs into one of the five columns in y; its x position is freely selectable along the continuous grooves, just like for the fins. Three holder bases sit side by side in depth direction y in columns 1, 3, and 5 (spacing 52.5 mm) instead of a fin. The holders (slim round Ø 10 mm stem offset 18 mm to the right of the platform centre, round carrier disc Ø 50 mm tilted 45° upward, rotating adapter tray on top) need **two empty slots on the left and two on the right** |
| **Charging-adapter seat** | pocket in the 45° tilted rotating Ø 50 mm adapter tray: adapter dimensions + `watch_fit` (0.4 mm, i.e. 0.2 mm per side), depth = adapter height − 0.4 mm; Galaxy round Ø 29.7 mm, Withings round Ø 35.4 mm, Xplora 10.4 × 20.4 mm; open cable slot with clamp (`watch_cable` − 0.1 mm) | The adapter is inserted from the platform side into the tray; its surface stands 0.4 mm proud of the tray, and the watch rests with its back on the adapter (display faces forward, tilted 45° upward, readable while charging). The tray snaps onto the base's central snap pin and is held axially there, so it cannot simply fall off. The tray can be indexed in 90° steps (four detent positions) around the platform normal so the adapter, watch, and cable exit can be oriented individually without changing the tilt. The charging cable exits through the open slot, is clamped in the narrowed neck, and thus holds the adapter in the pocket |
| **Watch holder construction** | foot ribs 2.9 mm high (3 ribs 2 × 12 mm in x) + foot plate 10 × 12 × 1.2 mm, slim round Ø 10 mm stem standing on the right side of the platform centre (offset 18 mm, spanning the platform's right edge with 2 mm overhang beyond the stem; no 45° flare because stem diameter = foot width), fixed carrier disc Ø 50 mm (1.5 mm thick) with central snap pin (four flexible spring fingers, 30° wide, 0.5 mm wall, stem Ø 5.7 mm, barbs Ø 6.5 mm, 0.25 mm radial undercut, 45° insertion chamfer, 2.0 mm high), plus separate rotating tray Ø 50 mm with snap socket in its underside (Ø 6.0 mm opening lip 0.3 mm high, 45° widening to Ø 6.8 mm chamber, 2.15 mm deep); tilted 45° upward | Bases print upright without supports (print height max 85.8 mm, footprint 10 × 12 mm, brim recommended); trays print flat with the underside on the bed and the pocket/slot open upward (no supports, no brim). Platform centre 70 mm above the deck and thus above the 40 mm fins of the neighbouring rows; the stem ends at the 45° underside of the carrier disc; the stem is round (radius 5 mm = half diameter, full rounding like the outer edges of plates and fins); only the upper outer edge of the tray is rounded (radius 1.5 mm). Snap retention: the barbs snap through the narrow lip into the chamber and hold the tray axially (0.15 mm radial clearance in the chamber and to the socket ceiling; the tray cannot simply fall off); to remove it intentionally, lift it by the pin height of 2.0 mm so the barbs cam inward and pass the lip; the 0.5 mm detent lift stays clear. Detents: four tapered nubs (base Ø 2.6 mm, top Ø 1.6 mm, 0.5 mm high, 45° flanks) on the carrier face (20 mm radius, at 45° + k·90°) engage four matching conical dimples (Ø 2.8 mm opening, 0.6 mm deep, 45° flanks) in the tray underside with 0.1 mm radial/top clearance, setting the tray at 0/90/180/270°; between detents the flanks cam the tray up 0.5 mm over the nubs |
| **Drawer:** pockets in the front panel | 3 mm deep; two vertical for the side walls, one horizontal at the bottom edge of the bottom | Receive the ends of the side walls and the tongue of the bottom |
| **Drawer:** tongue on the bottom | 3 mm thick (bottom thickness), 2.8 mm deep in the pocket (3 mm deep), between the side walls | The bottom plugs into the front panel – the drawer is plugged together at the front too |
| **Drawer:** groove in the bottom | 1 mm deep, 3.2 mm wide (left, right, rear) | Side and rear walls stand in it |
| **Drawer:** notches in the rear wall | inner half, 3.2 mm long | Receive the rear ends of the side walls |
| **Rollers:** forks on the drawer side walls | 14 mm wide, 13 mm below the bottom edge, hole Ø 3.5 mm | Receive the hub of the roller; the mushroom head (Ø 4 mm) of the hub holds the roller behind the fork |
| **Rails** on the box side walls | 3 mm high, 2.7 mm thick, full wall length, 60 mm above the underside of the plate | Guide the drawer with 0.3 mm clearance |
| **Pull-out stop:** catch tabs on the drawer bottom | 2 mm wide, 6 mm long, at both rear corners | Hit the stop blocks (8 × 8 mm) on the box side walls after 45 mm of travel |

The tenons are chamfered 1 mm at the tip so they slide easily into the pockets.
Tenons, pockets, and holes have **0.1 mm clearance per side**
(`fit_tenon = 0.1`); the other joints (fins, watch holder feet,
drawer, rollers) have 0.05 mm clearance per side (`fit = 0.1`). The
adapter seats of the watch holders have `watch_fit = 0.4` mm (0.2 mm per
side).

**Friction fit instead of a lift-off lock:** The tenons sit in the pockets with
0.1 mm clearance per side and do not slip out by themselves – the box can be lifted
by its side walls, but the levels can be separated without tools. The guide groove
with tongue (up to v5.3) is gone; the plates are smooth sheets without grooves,
tenons, or corner blocks – only the base plate has pockets and only the rack plate
has tenons. If a joint is too tight, increase `fit_tenon` to 0.15; if it wobbles,
decrease it to 0.05 and re-export the parts.

![Plug-in joints pulled apart](img/v6_joint.png)

*Exploded view of the stack: base plate (grey) with the blind pockets,
drawer box walls (blue) with tenons at the bottom and pockets at the top, plate
(white) with eight holes, PSU box walls (orange) with tenons at the bottom.*

![Plug-in joint at the rack plate (pulled apart)](img/v6_joint_rack.png)

*PSU box (orange) and rack plate (green) with their tenons on the
underside, pulled apart.*

#### How the Parts Plug Together (Section Views)

The section views show the assembly in cross-section (OpenSCAD preview with colours:
base plate and plates grey or white, drawer box blue, PSU box orange,
rack plate green). In the sections through the side wall, the front is on the left.

![Stack order](img/v6_stack.png)

*Stack order: 1 base plate (7 mm, pockets only), 2 walls of the
drawer box (tenons at the bottom, pockets at the top), 3 plate (holes only), 4 walls
of the PSU box (tenons at the bottom, pockets at the top), 5 rack plate (tenons at the bottom,
with the fins on top). All walls stand with tenons pointing down; the rack plate
is printed with tenons pointing up and flipped over for assembly.*

![Section through the whole stack](img/v6_section.png)

*Section through the left side wall (view from inside): **A** base plate with
the tenon of the box wall in its pocket, **B** plate of the PSU compartment – the
tenons of the PSU wall reach through the plate into the pockets of the
drawer box wall, **C** rack plate with its tenon in the pocket of the
PSU wall.*

![Joint at the base plate](img/v6_section_base.png)

*Detail A: The tenon of the side wall (6 mm high) sits in the blind pocket
of the base plate (6.3 mm deep, 0.3 mm clearance to the pocket floor).*

![Tenon of the rear wall in the base plate](img/v6_section_back.png)

*Rear (section through the left tenon of the rear wall): The tenon of the rear wall
sits in the pocket of the base plate.*

![Tenon through the plate](img/v6_section_plate.png)

*Detail B: The tenon of the PSU wall (6 mm) reaches through the hole of the
plate (3 mm) and 3 mm into the pocket at the top edge of the box wall (3.3 mm
deep, 0.3 mm clearance).*

![Tenon of the rack plate](img/v6_section_rack.png)

*Detail C: The tenon of the rack plate (3 mm) sits in the pocket at the
top edge of the PSU wall (3.3 mm deep).*

![Section through the drawer](img/v6_section_drawer.png)

*Drawer in section through the left side wall (view from inside, front on the left):
front panel (grey) with the tongue of the bottom in its pocket, bottom with groove, side wall
(blue) at the front in the pocket of the front panel and at the rear in the notch of the rear wall
(orange), below the forks with the holes for the roller hubs.*

### Rounded Edges

Only edges that are **outside** in the assembled state are rounded
(`round_edges = true`). Every edge that sits in a plug-in joint
remains sharp so that it rests fully there (no gap, no rocking edge):

| Part | Corners in plan | Edges across the thickness |
|---|---|---|
| Plate | radius 4 mm | rim fully rounded all round on the outside (radius = half thickness, 1.5 mm) – the plate rim projects 3 mm beyond the walls; holes sharp |
| Rack plate (6 mm) | radius 4 mm | rim fully rounded all round on the outside (radius = half thickness, 3 mm); grooves, tenons, and honeycomb sharp |
| Base plate (7 mm) | radius 4 mm | top and bottom edge each rounded with radius 1.5 mm, straight side wall between them; the pockets remain in the solid material and are sharp |
| Tenons of the rack plate | – | sharp (sit in the pockets of the PSU walls) |
| Fins | upper corners of the side profile radius 6 mm (`fin_r`) | without cable clamp: top edge and end edges fully rounded (1.45 mm = half fin thickness); with the cable clamp (`with_holder = true`, default): the top edge under the clamp and the end edges stay sharp; bottom edge, foot ribs, foot plate, and cable holder sharp (rest on or sit in the rack plate) |
| Watch holders | foot 10 × 12 mm right-angled; round stem Ø 10 mm (radius 5 mm, full round like the plate/fin outer edges); round platform Ø 50 mm | upper outer edge of the 45° tilted platform rounded (radius 1.5 mm); foot, ribs, adapter pocket, and cable slot sharp |
| Walls (all seven) | right-angled | **sharp** – the bottom edge rests on the plate, tenons and pockets sit in each other, the ends in the notches |
| Front panel (drawer front) | radius 4 mm | front rounded (radius 2 mm), rear sharp (rests against the drawer walls) |
| Handle | round ends (radius 4 mm) | front rounded (radius 4 mm = half handle height); sharp-edged at the front panel (full width, no transition radius) |
| Drawer walls (sides, rear) | right-angled | only the top edge rounded (radius 1.5 mm, open rim of the drawer); bottom edge in the groove of the bottom and the ends in the pockets sharp |
| Drawer bottom | right-angled | **sharp** (rests with the groove against the walls, at the front in the front panel) |
| Rollers | – | sharp; only the mushroom head of the hub is chamfered 45° (lead-in during insertion) |
| Forks on the drawer side walls | rounded at the bottom (radius 3 mm) | sharp (stand 1 mm clear above the plate, the hub runs in the hole) |

Tenons, pockets, holes, grooves, and notches are always sharp and precisely
fitting. With `round_edges = false`, all edges become sharp.

### Drawer Handle

The front panel carries a centred handle bar (60 × 8 mm, projecting 12 mm in front of
the panel). It is part of the front panel and is printed with it. The bar
projects from the panel face at full width with sharp edges; only its front
is rounded (semicircle, radius 4 mm), and the ends are round in
top view.

![Drawer (exploded view)](img/v6_drawer.png)

### Rollers, Rails, and Pull-Out Stop

The drawer runs on **four rollers** (disk Ø 12 × 2.5 mm with hub Ø 3.3 mm
and mushroom head Ø 4 mm – one part per roller, printed 7 mm high). Each
**drawer side wall** carries two **forks** at the bottom: they are printed
together with the wall (in the wall plane, 14 mm wide, 13 mm below the bottom edge,
rounded at the bottom) and have a 3.5 mm hole. The roller is **inserted from the inside through
the fork hole** – the disk runs on the inside next to the fork (0.5 mm
clearance), the hub sits in the hole, the mushroom head snaps behind the fork and
holds the roller: no loose connecting part, no glue. The hub is hollow
(0.8 mm wall) and expands over the mushroom head during insertion.

The rollers run on the plate of the box. As a result, the drawer sits
12 mm higher (top edge of the bottom 18 mm above the underside of the plate), the
front panel ends 2 mm above the plate and is 94 mm high. The roller axes
lie 55 mm (front) and 115 mm (rear) behind the front edge of the plate.

**Rails** (3 mm high, 2.7 mm thick) on the inner faces of the two
box side walls guide the drawer (0.3 mm clearance to the
drawer side walls). They extend over the full wall length and are
printed together with the wall.

**Pull-out stop:** At each rear corner of the drawer bottom sits a
2 mm wide, 6 mm long **catch tab** (printed with the bottom). After
**45 mm of travel** it hits a **stop block** (8 mm long, 8 mm
high, 2.7 mm thick) on the inner face of the box side wall. As a result, the drawer
cannot be pulled out completely; the front rollers remain
on the plate, and the centre of gravity of the drawer remains behind the
front roller axis.

![Drawer with rollers on the plate](img/v6_roller.png)

*The drawer stands on four rollers; the forks
with the roller hubs project below the side walls.*

![Roller in the fork](img/v6_roller_detail.png)

*Rear left fork with the roller pulled apart: The disk lies on the inside
next to the fork, the hub sits in the fork hole, the mushroom head behind it.*

![Pull-out stop](img/v6_stop.png)

*Pull-out stop: catch tab (red) on the drawer bottom just before the
stop block (green) on the box wall; top left the rail.*

### Additional Drawer Level

Every drawer box carries a plate with eight holes on top, and the
pockets at the top edges of the walls remain free – so additional drawer levels
can simply be stacked: set `drawer_levels = 2` in `organizer.scad`
and generate the plates with `pwsh -File .\make_3mf.ps1 -DrawerLevels 2`
(five additional plates). Each level increases the stack by 100 mm. The tenons
of the walls of the upper level reach through the holes of the plate into the pockets
of the walls of the level below – each level sits positively on the level
below; only the lowest plate of the stack is a base plate (7 mm, with
blind pockets).

![Two drawer levels](img/v6_iso_2drawers.png)

![Exploded view](img/v6_exploded.png)

## Honeycomb Structure

Plates, walls, fins, and drawer have a **dense hexagon honeycomb structure** (cell width 6 mm, web
1.7 mm = 4 perimeters). It saves material, lets air reach the power supply, and
makes the parts stiff without making them heavy. The honeycomb cells are cut
as openings in 2D from the outline and go **through the entire thickness**
(`wall_style = "honeycomb_open"`, default since v5.2): the pattern
is visible from both sides, and nothing is bridged over open cells during printing.
**Exception: rack plate.** It has two layers; the honeycomb cells sit
only in the lower 3 mm layer (open toward the bottom, closed toward the top by the solid
groove layer), and the upper 3 mm layer carries the grooves. Specifically, the open
cells sit in the free bands **between the five groove columns**: two centred hex rows
in every gap (with the default `hex_c = 6`, `hex_t = 1.7`, and `hex_border = 10`, that is
4 gaps × (24 + 23 staggered cells) = **188 cells**); the narrow outer bands and the groove
columns remain solid, including a 1.5 mm ring around the grooves and around the tenons.
Small parts can fall through the openings in the other parts – if you do not want that,
choose `solid` (everything solid) or `honeycomb_skin` (openings closed on the
inside with a 0.2 mm thick skin, one layer, parameter
`hex_skin`).

**Print orientation:** Every part lies flat on the print bed, and the honeycomb webs stand
vertically on it; the openings go all the way through, and there are no bridges over the
cells. In the print layout, all walls lie with **tenons pointing down** at the
bottom edge and pockets at the top edge – just as they are installed –
and the pockets of the base plate face upward. The **rack plate** is
always printed flipped (tenons up, the grooves lie on the print bed at the bottom;
with `honeycomb_skin`, its skin therefore lies at the bottom on the print bed;
the 15 continuous, 2.1 mm wide grooves are closed at the end of the 3 mm groove layer
by the solid strips of the honeycomb layer under the groove columns, with long, straight bridges (2.1 mm span)
– without supports). With `honeycomb_skin`, the STL files provide the part rotated so that
the skin is the **first layer on the print bed**, where the inside has no overhang to carry:
plates of the PSU compartment and further plates (the holes then lie open on the bed; the base plate
with its pockets on top is not flipped, its skin already lies at the bottom; the 3 mm
wide plate rim outside the honeycomb stands alone as a ring for the first 1 mm
on the bed and above that is connected to the plate again – not a problem),
drawer bottom (groove and catch tabs lie in the plate plane), drawer side
walls (the forks then point upward), and the three
PSU wall types front, rear, and sides (the cable slots go through
the entire thickness). The front panel lies with
the skin at the bottom. For the **rear walls** (box, PSU front/rear, drawer;
notch at the ends inside), the **fins** (cable holder on top of the
blade), and the **box side walls with rail and stop block**, the
skin with this option is the last layer
and bridges the honeycomb cells (span at most 7 mm – no problem without supports).
In the assembly, the skin is on the inside of all parts.

![Honeycomb in the rack](img/v6_rack.png)

Only areas that carry loads or have to seal remain solid:

| Part | Honeycomb | Solid |
|---|---|---|
| Plates | surface inside the 10 mm honeycomb border (in front of it the 3 mm plate rim) | plate rim, 1.5 mm around the holes (plate) or pockets (base plate) at the tenon positions |
| Walls | surface inside the 10 mm border; on the side walls of the drawer box down to 5 mm below the top edge (11 honeycomb rows instead of 10, the top row with a 11.7 mm border) | border, tenons, 1.5 mm around the pockets at the top edge; on the side walls of the drawer box additionally the areas of the rail and stop block |
| PSU wall front (USB) and rear (C7 on the right) | the same flat honeycomb pattern as the side walls (full surface, 10 mm border, three rows) | border, tenons, pockets at the top edge; around each horizontal, centred slot a 2 mm wide solid frame that covers the honeycomb webs (no cell is omitted). The front wall has six USB slots, the rear wall has the C7 hole on the right |
| PSU wall sides (left and right, same part) | full flat honeycomb pattern like the other walls (10 mm border, three rows) | border, tenons, pockets at the top edge; no cable holes |
| Rack plate | **lower 3 mm layer** (honeycomb layer): open cells in the free bands between the five groove columns, two centred hex rows per gap (default 4 gaps × (24 + 23 staggered cells) = 188 cells); the narrow outer bands remain solid; **upper 3 mm layer** (groove layer): no honeycomb, only the 15 continuous grooves | In the honeycomb layer: entire area of the five groove columns (1.5 mm ring around the continuous grooves, i.e. one solid strip per column) and 1.5 mm around the tenons on the underside; in the groove layer: the grooves (2.1 mm wide, 3 mm deep, continuous from x = 3 to 207 mm) and the tenons |
| Fins | blade between foot and top edge | foot plate (1.2 mm) and foot ribs under the blade, solid bottom edge (5 mm) and top edge (3 mm, support for the devices) |
| Cable holders on the fins | – | ring and saddle solid (functional small part, printed with the fin) |
| Watch holders | no honeycomb | foot, round stem, and the 45° tilted platform are solid; adapter pocket and cable slot are cut out (no honeycomb) |
| Front panel | surface between rim, pockets, and handle | rim, area of the pockets, area of the handle |
| Drawer bottom and walls | surface inside the 10 mm border | border, groove of the bottom, areas around front-panel pocket and notches |

Switches:

| Parameter | Default | Effect |
|---|---|---|
| `wall_style` | `"honeycomb_open"` | Style: `solid` = everything solid, `honeycomb_skin` = honeycomb with skin, `honeycomb_open` = honeycomb with through openings |
| `hex_plate` | `true` | Honeycomb also in the plates (bottoms) and in the lower layer of the rack plate. `false` = **closed bottoms** and solid rack plate (grooves only); honeycomb in walls, fins, and front panel remains |
| `hex_c`, `hex_t`, `hex_border` | 6, 1.7, 10 | Cell width, web width (4 perimeters), solid border |
| `hex_skin` | 0.2 | Thickness of the honeycomb skin on the inside (one layer); `0.4` = two layers. Only effective with `wall_style = "honeycomb_skin"` |
| `fin_foot`, `fin_cap` | 5, 3 | Solid foot and solid top edge of the fins |

> **Floor of the PSU compartment:** With open honeycomb (default), the
> openings go through the floor – small parts can fall into the drawer
> below. If you do not want that, set `hex_plate = false`
> (closed bottoms, solid rack plate) or `wall_style =
> "honeycomb_skin"` and re-export the plates (`export_stl.ps1`).

## Material

Modelled volume of all 26 standard parts: **834.6 cm³** (sum of the
rounded individual volumes 834.9 cm³; unrounded 834.59 cm³). The three optional
watch holders together have **61.2 cm³** (Galaxy 7.53 + 12.94 = 20.47,
Withings 7.23 + 13.73 = 20.96, Xplora 7.78 + 12.04 = 19.82 cm³;
unrounded 61.25 cm³) – with them **895.8 cm³** (sum of the
rounded individual volumes 896.0 cm³; unrounded 895.83 cm³).

Estimated total print weight **approx. 720–775 g** (0.2 mm layers,
2 wall loops, 15 % infill; the 3–5 mm thin parts are printed mostly solid;
with the three compact watch holders add roughly 50–70 g). The exact value
is shown in Bambu Studio at the bottom left after slicing.

> **Note:** The slicer prints the honeycomb webs (1.7 mm) solid, while it prints
> solid 5 mm walls hollow anyway (wall loops + infill). The honeycomb therefore saves
> less filament than the volume suggests – its benefit lies in
> stiffness, ventilation, and looks. If you want to save filament, print with
> 2 instead of 3 wall loops (Bambu default).

## Print Plan (11 Plates, +5 per Additional Drawer Level)

All files are in `plates/` – **each file is one plate**: open,
slice, print. Every part already lies flat and in print orientation on the
bed (print orientation = lying, thickness in Z). No plate takes longer than a few
hours.

| Plate | File | Parts | Space required |
|---|---|---|---|
| 1 | `plates/plate_1.3mf` | Base plate (7 mm thick, pockets only) | 210 × 145 × 7 mm |
| 2 | `plates/plate_2.3mf` | Rear wall + side wall of drawer box, left | 5 and 7.7 mm high |
| 3 | `plates/plate_3.3mf` | Side wall of drawer box, right (mirror image) + front panel with handle | 7.7 and 16 mm high |
| 4 | `plates/plate_4.3mf` | Drawer bottom + drawer side wall, left (with forks) | 3 mm high |
| 5 | `plates/plate_5.3mf` | Drawer rear wall + drawer side wall, right (mirror image) + 4 rollers | 3 and 7 mm high |
| 6 | `plates/plate_6.3mf` | Plate (PSU compartment) | 210 × 145 × 3 mm |
| 7 | `plates/plate_7.3mf` | 4 walls of the PSU box: front with the six USB slots, rear with the C7 hole on the right, plus 2× the same side wall | 5 mm high |
| 8 | `plates/plate_8.3mf` | Rack plate (honeycomb layer with open cells between the five groove columns – two centred hex rows per gap, 188 cells by default – + groove layer with 15 continuous grooves from left to right) with tenons (flipped for printing, tenons up, grooves down) | 210 × 145 × 9 mm high |
| 9 | `plates/plate_9.3mf` | 4 fins (40 mm) | 12 mm high |
| 10 | `plates/plate_10.3mf` | 2 fins (40 mm) + tall fin (80 mm) | 12 mm high |
| 11 | `plates/plate_11.3mf` | 3 watch holder bases (Galaxy Watch 7, Withings ScanWatch, Xplora Kidzi), upright, slim round Ø 10 mm stem with round carrier disc Ø 50 mm tilted 45° upward, display facing forward, central snap pin; plus the 3 rotating adapter trays, flat, with snap socket, adapter pocket + cable slot (3 × 2 grid) | Bases 85.8 mm high, footprint 10 × 12 mm each (brim recommended); trays flat, 9.1 / 11.8 / 6.8 mm high (Galaxy / Withings / Xplora) |

Plate 11 is optional – if you do not need watch holders, leave it out. With
`-DrawerLevels 2`, the script creates five additional drawer plates
(16 in total).

**Combined project for MakerWorld:** `plates/smartphone-organizer_v6.6.3mf` contains all **eleven** plates in one Bambu Studio project file; the printer settings are stored as profile IDs (Bambu Lab P1S 0.4 nozzle, process 0.20mm Standard, Bambu PLA Basic – other profiles via `-PrinterId`, `-ProcessId`, `-FilamentId` when generating). To print a single part, use the individual files; the project file is intended for slicing all plates at once in Bambu Studio and uploading the project as a print profile (3MF).

### Print Settings (Recommended)

| Setting | Value |
|---|---|
| Nozzle | 0.4 mm |
| Layer height | 0.2 mm |
| Perimeters/walls | 2 (Bambu default) |
| Infill | 15 % |
| Supports | **none** |
| Brim | not needed for the fins (foot plate 10 × 12 mm, flat blade) or the flat-printed adapter trays; for the upright-printed watch holder bases (10 × 12 mm footprint, 85.8 mm high), **brim approx. 5 mm** is recommended |

## Assembly

1. Place the **base plate** on the table (7 mm thick; the eight pockets face
   upward – two at the rear, two at the front, two on the left, two on the right, each
   at the height of the plate rim).
2. Plug the **rear wall** of the box with its two **tenons at the bottom edge** into
   the two rear pockets of the base plate (outer face flush with the outside
   of the plate rim, the plate rim projecting in front). Then fit the
   two **side walls**: tenons into the side pockets,
   ends into the **notches** of the rear wall (to 0.3 mm before
   the rear wall). On the left goes part `wall_side`, on the right
   `wall_side_r` – its **mirror image** (a separate printed part; rail and
   stop block point inward on both). Each wall stands with
   **tenons pointing down** and **pockets at the top edge pointing up** –
   a wall whose tenons would fit the pockets of the neighbouring wall
   is upside down. If a side wall does not fit into the pockets, it is
   upside down (tenons up) or it is the wrong side
   (swap left and right). The tenons sit in the pockets with 0.1 mm clearance per side
   – the box holds by friction but can be separated again without
   tools.
3. Plug the **drawer** together – everything is plugged, no glue: bottom with
   the groove facing up and the tongue facing forward, insert the side walls and rear wall
   (side walls at the rear into the notches of the rear wall).
   Left part `drawer_side`, right part `drawer_side_r` (mirror image).
   On both side walls, the end next to the next fork
   (11 mm spacing) belongs at the **rear** – then the forks lie opposite each other on both
   sides. Then fit the front panel: slide the two
   vertical pockets of the front panel over the front ends of the side walls
   and the horizontal pocket at its bottom edge over the tongue of the
   bottom (the tongue sits 2.8 mm in the front panel). The front panel
   closes flush with the walls at the front. Push the drawer into the
   box. In doing so, insert the **rollers** from the inside through the fork holes
   (disk inside, hub in the hole, mushroom head behind – the hub expands
   during insertion). The rollers run on the plate; the drawer
   can be pulled out 45 mm until the catch tabs hit the stop blocks.
4. Fit the **plate** (cover of the box, floor of the PSU compartment): place
   the eight **holes** of the plate over the tenons of the three walls until
   the plate rests on the top edges of the walls. The tenons reach 3 mm through
   the holes upward – there they engage the pockets of the
   PSU walls.
5. Build the **PSU box**: insert the **tenons** of the front wall
   (`psu_wall_front`, with the six USB slots), the rear wall
   (`psu_wall_back`, with the C7 hole), and the left side wall
   (`psu_wall_side`) at the bottom edge through the holes of the plate into the
   **pockets at the top edges** of the walls below; the ends of the
   left wall into the notches of the front and rear walls. The
   front wall points with the USB slots toward the **front**, the rear
   wall with the larger C7 hole toward the **rear**; the C7 hole sits on the right.
   The two side walls have no cable holes and are the same
   part. Insert the power supply.
6. Insert the **right side wall**: `psu_wall_side` as on the left, but rotated
   180° around the vertical axis; tenons into the pockets of the right
   box side wall below, ends into the notches of the front and
   rear walls. Route the **cables** from the inside through the slots to the outside:
   the USB cables through the six holes of the **front** wall toward the
   front, the mains cable with **C7 plug** through the hole in the **rear**
   wall toward the rear right (the plugs fit through the holes – plug first,
   then cable).
7. Fit the **rack plate** (the plate is printed with tenons pointing up
   and grooves down; flip it for assembly): insert the eight
   **narrow tenons on the underside** into the **closed pockets at the
   top edges** of the four PSU walls; the plate rests on the
   wall top edges and closes flush with the box. The groove layer
   faces upward; 15 narrow grooves (5 columns in the depth direction × 3)
   run **continuously from left to right** (x = 3 to 207 mm), without
   interruption. Then insert the **FINS** with the foot first into the grooves:
   in the standard layout, the six 40 mm fins and the 80 mm fin at the far right
   (to the right of slot 6, the tablet slot) – or distribute the fins freely along the grooves
   as required by the devices and desired spacing.
   Each fin has five columns in y with three continuous narrow ribs
   each (12 mm long in x); they fill the 5 × 3 grooves, and the foot plates
   (10 × 12 mm) rest on the deck. The fins can be slid along the grooves,
   repositioned, or removed at any time. The
   cable holders sit at the front top of the fin top edge on all fins
   (opening upward).
8. Route the **USB cables** through the slots of the front wall toward the front, up
   along the front edge of the rack plate, and press each cable from **above** into
   the opening of the cable holder on the fin: the lips move
   apart, and the cable snaps into the channel. It then lies lengthwise
   in the ring on the fin top edge (channel parallel to the fin length in y), comes
   from the front out of the PSU compartment, and drops with its end beside the holder
   down to the USB port of the device. The holder sits at the front of the fin; the ring
   is offset to the right just enough that it has room between the devices to the left and
   right of the fin (see cable holder).
9. **Watch holders (optional):** In `organizer.scad`, choose the desired fin row
   (e.g. `n_slots = 8`, `watch_row = 9`; slots 7 and 8 remain
   empty, the standard slots 1–6 are kept) and print the six parts
   `watch_galaxy_base`, `watch_galaxy_tray`, `watch_withings_base`,
   `watch_withings_tray`, `watch_xplora_base`, `watch_xplora_tray` (plate 11).
   Instead of the fin of this row, insert the three bases with the foot (three continuous
   ribs in x + foot plate) into columns 1, 3, and 5 in depth direction y
   – from front to back Galaxy, Withings, Xplora; their x position
   is freely selectable along the continuous grooves (watch the spacing to neighbouring fins
   and devices; two empty slots on the left and right). The foot plates
   rest on the deck; the Ø 50 mm carrier disc tilted 45° upward faces **forward**
   (display readable while charging) and the slim round Ø 10 mm stem stands on its right side
   under the disc, offset 18 mm from the platform centre. Place each rotating adapter tray
   with its underside snap socket onto the central snap pin of its base (dimples over the
   four nubs on the carrier face) and press it down until the barbs click into the socket
   chamber; the tray is then held axially and cannot simply fall off. The tray clicks into
   four 90° detent positions in the inclined platform plane around the platform normal
   (0°, 90°, 180°, 270°; the 45° tilt stays forward/up). To change orientation, turn the
   tray 90°: it rides up 0.5 mm over the nubs and drops into the next detent. To remove a
   tray intentionally, pull it upward by about 2 mm (the pin height) so the barbs cam
   inward and pass the socket lip. The preview shows Galaxy at 0° (cable slot toward the
   rear and up) and ScanWatch and Kidzi turned −90° (cable slot to the right, watch bands
   top and bottom). Insert the charging adapter from above into the tray pocket so that its
   cable runs through the open slot; press the cable from the edge into the narrowed neck
   until it is clamped. Turn the tray to the desired watch orientation (one of the four
   90° positions; the cable lies in the open slot at any of them). Place the watch on the
   adapter (back on the adapter, display facing forward and tilted 45° upward – readable
   while charging).

## Loading Devices

- Stand the devices **on their long edge**, display facing forward, **side by side**
  in the slots. The lower left edge rests on the foot plate of the
  left fin, and the back rests against the top edge of the right fin – the
  device stands on three points and cannot tip over.
- Tilt angles (with standard dimensions): smartphones approx. 13.1°, power banks
  approx. 5.8° (thicker devices stand more upright), tablet approx. 12.1°.
- The slots are **open at the front and rear**: insert devices in the depth direction from the front
  or rear, or place them in from above.
- The device's USB port is approached from the front: the cable comes out of the
  USB hole of the front PSU wall, is pressed from above into the cable holder on the fin,
  and runs lengthwise in the ring (channel parallel to the fin edge);
  its end drops beside the holder down to the port of the device.

## Cable Passages

The seven openings in total are distributed over **two** PSU walls:
The **six USB-C slots** sit in the **front** wall
(`psu_wall_front`, one per slot, evenly distributed and centred on the wall), the
**C7 hole** for the mains cable in the **rear** wall (`psu_wall_back`) on
the **right** side. The two side walls have no cable holes and are the
**same** part (`psu_wall_side`, 2×; the right one rotated 180°). All four
walls are flat honeycomb walls with the full pattern over the entire surface (10 mm
border; with 45 mm wall height, three honeycomb rows); the front and rear walls
use the same profiles. The slots are **horizontal** and **centred in
the wall height** (centres 22.5 mm above the plate), and each hole has a
**2 mm wide solid frame** (`cable_frame`): a slot enlarged by 2 mm
(the same oval, only wider and higher) lies over the honeycomb pattern across the entire
wall thickness and covers the honeycomb webs beneath it; in the
centre, the actual slot is cut through. Thus each of the
oval openings remains clearly visible in the honeycomb wall. The slots are large
enough for the **plugs** to pass through:

| Wall | Position | Cable | Slot (width × height) |
|---|---|---|---|
| **front** (`psu_wall_front`) | six openings, evenly distributed and centred on the wall | USB-C (power bank / smartphone / tablet) | 14 × 8 mm |
| **rear** (`psu_wall_back`) | right | mains cable with **C7 plug** ("figure-eight" coupler) | 21 × 11 mm |

The USB holes are distributed evenly between the notches of the front wall and
centred on it (default centres from the left in wall coordinates: x = 29.2 / 58.3 /
87.4 / 116.6 / 145.7 / 174.8 mm; in box coordinates add 3 mm each). The model
checks with `assert` that at least 1.5 mm of web remains between them. The
C7 hole sits fixed on the right in the rear wall (centre 24 mm from the right
wall end, box x = 183 mm) and can be switched off with `with_c7 = false`.
The USB-C holes extend from 18.5 mm to 26.5 mm above the plate, the
mains cable hole from 17 mm to 28 mm; with the frame, the border extends 2 mm beyond
each hole (USB: 16.5 to 28.5 mm, C7: 15 to 30 mm above the plate).
With a different wall height (`psu_h_inner`), there are correspondingly more or fewer
honeycomb rows (with 45 mm, three; 40–43 mm: two, 44–50 mm: three, 51–56 mm: four).

> The holes are **horizontal** because vertical ones (14 or 21 mm high) in the
> 45 mm high wall would cross all three honeycomb rows. The power supply has
> **no Schuko plug**, but a **C7 plug** – the mains cable is
> therefore routed through the smaller hole with the "figure-eight" coupler. The USB holes
> are sized for the **USB-C plug** (plug housing up to about 11 × 6 mm
> fits horizontally through 14 × 8 mm). If your power supply or plug does not fit,
> adjust the dimensions `usb_slot` and `c7_slot` in `organizer.scad` and re-export the front
> or rear PSU wall.

![PSU wall front with USB slots](img/v6_cable_wall.png)

*Front PSU wall (`psu_wall_front`) in print orientation (outer face down on
the print bed; with open honeycomb the openings go through; with skin, the
part is flipped and lies with the skin down): six USB slots, evenly distributed
and centred on the wall, each surrounded by a 2 mm wide solid frame.*

![PSU walls in print orientation](img/v6_psu_walls.png)

*The four PSU walls in print orientation (plate 7): the front wall with the
six USB slots, the rear wall with the C7 hole on the right, and twice the
same side wall; all with tenons at the bottom edge pointing down and
pockets at the top edge pointing up, and all with the same flat
honeycomb pattern (three rows).*

![PSU box](img/v6_psu.png)

### Cable Holders on the Fins

At its **front end** (in the installed position), each fin carries a cable holder
**on top of its top edge**, printed together with the fin: a
flat C-shaped ring sitting lengthwise along the fin – its channel runs
parallel to the fin length (in depth direction y), is 12 mm long, and lies with
its bottom edge on the fin top edge. The **opening faces upward**: the
USB cable is pressed into the slot from above, the lips move
apart, and the cable snaps into the channel. It then lies guided
parallel to the fin edge instead of projecting sideways out of the slot: it comes
from the front out of the PSU compartment (USB hole in the front wall), runs through the
ring, and drops beside the holder down to the USB port of the device. The channel has
an inside diameter of 4.4 mm with a **0.9 mm wall** (outer Ø **6.2 mm**);
the opening is 4.0 mm wide – suitable for nylon-braided USB cables of about
4 mm diameter.

The ring has a plain round cross-section (no flat head) and
projects about 4 mm beyond the blade side on the right; its top edge lies
5.3 mm above the fin top edge. A solid saddle in the blade plane fills
the honeycomb cells under the ring and connects it to the blade; at the front
fin end, the saddle runs as a **nose 3 mm** beyond the end face and
carries the ring there too. The ring is shifted to the right by a small offset
for each fin type (standard fin **0.709 mm**, tall fin **0.793 mm**): the
device in the left slot leans against the fin top edge and projects upward and to the right
of it; the device in the right slot stands close to the right of it. The offset is calculated
from device tilt and slot width so that the ring passes the
device back on the left and does not touch the right device. All
standard fins are therefore identical (`fin`); only the tall fin to the right of a
tablet slot is taller (`fin_rear`).

![Cable holders on the fins](img/v6_holder.png)

*The cable holders sit at the front of each fin on top of its top edge; the
dark demo cable (Ø 4 mm) comes from the front out of the PSU compartment and runs
lengthwise through the rings.*

![Cable holder in detail](img/v6_holder_detail.png)

*Detail: The ring sits at the front of the fin top edge, the opening faces
upward; the demo cable lies in the channel, which projects beyond the front fin end (nose).*

**Print orientation:** The holder is printed lying together with the fin – the blade lies
with its foot ribs and the foot plate on the print bed, and the ring is connected to
the blade through the saddle; the channel runs parallel to the print bed
(axis along the fin length), the opening faces upward, and the lips rise
gently – the holder needs no supports. Ring and saddle are solid
(functional small part, no honeycomb).

**Installation note:** All fins carry the holder at the same position, including
the tall fin to the right of a tablet slot. The offset there is calculated from the
tilt of the tablet (0.793 mm) so that the ring does not touch the back of
the tablet. The narrower devices sit centred in the depth direction
and cover the front holder area; depending on slot occupancy, individual holders remain
unused. The `devices` test checks the clearance of all
devices against the fins including holders; in case of doubt, set `with_holder =
false`. For other cable diameters, adjust `holder_d` (opening,
wall thickness, and position of the ring are calculated from it).

## Watch Holders (Optional)

The three watch holders are separate printed parts and are only needed when
watches are to be charged or stored; the standard assembly
(`watch_row = 0`) remains unchanged. Each holder consists of **two printed parts**:
a **base** (`watch_*_base`: groove foot, slim round stem, fixed carrier disc with
central snap pin) and a **rotating adapter tray** (`watch_*_tray`: round tray with
the adapter pocket, open cable slot/clamp, and a matching snap socket in its
underside). They have the **compact geometry with slim round stem**
and are installed with the deck rotated 90°. Each base
replaces part of a fin with **one column of the groove grid** (10 × 12 mm footprint:
three narrow, continuous ribs 2 × 2.9 mm, 12 mm long in x, plus a 1.2 mm
foot plate on the deck, like a fin foot): the three
bases stand side by side in depth direction y in columns 1, 3, and 5
(spacing **52.5 mm**, foot centres at y = 20 / 72.5 / 125 mm), i.e. **instead of
a fin**; their x position is freely selectable along the continuous grooves
(as with the fins). The feet hold in the grooves with the same clearance
as the fin feet (`fit = 0.1`) and can be slid along the grooves
to set the distance to neighbours yourself.

The round platform (Ø 50 mm) is **tilted 45° upward** (`watch_tilt = 45`) and faces
**forward**, so the watch display remains readable at an angle while charging. Its centre lies `watch_h = 70` mm above
the deck top surface (range 70–90 mm) and thus above the 40 mm fins of the
neighbouring rows. The platform is split into two 50 mm discs: the fixed carrier
disc (1.5 mm thick, fused to the stem, with the central snap pin) and the
rotating tray above it (tray floor under the pocket 2.7 mm, total material under
the pocket 4.2 mm on all three holders). The base (foot ribs with foot plate,
slim round Ø 10 mm stem, 45°-tilted carrier disc with snap pin) ends at the
45° underside of the disc and can be printed upright **without supports**
(print height max **85.8 mm**); because of the narrow footprint, a **brim**
(approx. 5 mm) is recommended. The trays lie flat with the underside on the print bed
(pocket and cable slot open upward) and need neither supports nor brim.

The stem stands on the **right side** of the round platform, offset **18 mm**
from the platform centre (`watch_stem_off`, print/orientation coordinates). With its
10 mm diameter it spans the platform's right edge, leaving **2 mm of platform overhang
beyond the stem**; the platform cantilevers almost freely to the left above the
deck (43 mm from the stem centre to the left platform edge). There is **no 45° flare**
because the stem diameter equals the foot width (10 mm); the foot is still three continuous
ribs plus a 10 × 12 mm foot plate in the rack grooves. The stem ends just below the
**inclined platform underside** outside the platform outline (0.05 mm clearance, no
coplanar contact); it reaches `watch_overlap` (0.4 mm) into the disc only inside the
round platform (0.2 mm inset), so it does not protrude beyond the platform edge on any
of the three holders.

| Holder (base + tray) | Watch | Standard charging adapter (researched) | Pocket in the rotating tray | Adapter stands proud by | Volume (base + tray) |
|---|---|---|---|---|---|
| `watch_galaxy_base` + `watch_galaxy_tray` | Galaxy Watch 7 BT (44 mm: 44.4 × 44.4 × 9.7 mm; 40 mm: 40.4 × 40.4 × 9.7 mm) | Samsung **EP-OR900**, wireless fast charger, **round puck Ø 29.3 × 6.8 mm**, cable at the side | round Ø 29.7 mm, 6.4 mm deep | 0.4 mm | 7.53 + 12.94 = 20.47 cm³ |
| `watch_withings_base` + `watch_withings_tray` | Withings ScanWatch (Ø 42 × 13.7 mm; 38 mm: Ø 38.4 × 13.2 mm) | round charging puck **Ø 35 × 9.5 mm**, cable at the side | round Ø 35.4 mm, 9.1 mm deep | 0.4 mm | 7.23 + 13.73 = 20.96 cm³ |
| `watch_xplora_base` + `watch_xplora_tray` | Xplora Kidzi (48 × 41 × 14 mm) | **magnetic pogo charging cable** (4-pin plug, cable at the side) – the exact plug dimensions are not public; assumed approx. 10 × 20 × 4.5 mm | rounded rectangle 10.4 × 20.4 mm, 4.1 mm deep | 0.4 mm | 7.78 + 12.04 = 19.82 cm³ |

The three holders together have **61.2 cm³** (rounded from 61.25 cm³; bases
7.53 / 7.23 / 7.78, trays 12.94 / 13.73 / 12.04 cm³). The bases are 84.1 / 82.2 /
85.8 mm high (Galaxy / Withings / Xplora; max **85.8 mm**); the trays are flat:
9.1 / 11.8 / 6.8 mm high. Measured STL bounds in print/layout coordinates (mm):
Galaxy base X −25.2..11.2, Y −43.0..7.0, Z 0..84.1; tray Ø 50 × 9.1 (X −25.0..25.0, Y −25.0..25.0, Z 0..9.1);
Withings base X −27.1..9.3, Y −43.0..7.0, Z 0..82.2; tray Ø 50 × 11.8 (X −25.0..25.0, Y −25.0..25.0, Z 0..11.8);
Xplora base X −23.5..12.9, Y −43.0..7.0, Z 0..85.8; tray Ø 50 × 6.8 (X −25.0..25.0, Y −25.0..25.0, Z 0..6.8).

**Snap-on rotating tray with 90° detents:** The carrier disc has a central snap pin
(`watch_pin_h = 2.0` mm high, `watch_pin_fingers = 4`): four flexible spring fingers
(`watch_pin_arc = 30`°, `watch_pin_wall = 0.5` mm, stem Ø 5.7 mm) with a barb flange
(Ø 6.5 mm, `watch_snap_engage = 0.25` mm radial undercut, 0.4 mm high) and a 45° insertion
chamfer (`watch_pin_tip_h = 0.4` mm). The tray has a matching snap socket in its underside:
a narrow opening lip (Ø `watch_pivot_d = 6` mm, `watch_snap_lip = 0.3` mm high), a 45°
widening to the chamber (Ø 6.8 mm) and the chamber up to `watch_snap_depth = 2.15` mm
(leaving a 0.55 mm ceiling to the pocket floor). The barbs snap through the lip into the
chamber and hold the tray axially: the tray cannot simply fall off. The pin/socket and
barbs/chamber have 0.15 mm radial clearance, and the pin top has 0.15 mm axial clearance to
the socket ceiling (`watch_pivot_fit = 0.15`). To remove a tray intentionally, lift it by
the pin height of 2.0 mm so the barbs cam inward and pass the lip again (the tray starts
catching after about 0.65 mm). **Four tapered nubs** (`watch_detent_n = 4`,
base Ø `watch_detent_d = 2.6` mm, top Ø `watch_detent_top_d = 1.6` mm, `watch_detent_h = 0.5` mm
high, 45° flanks) stand on the carrier face on `watch_detent_ring_r = 20` mm at 45° + k·90°
(diagonals, clear of the pockets and the cable slot). The tray underside has four matching
conical dimples (Ø 2.8 mm opening, `watch_detent_depth = 0.6` mm deep, 45° flanks) with
0.1 mm radial and top clearance (`watch_detent_fit = 0.1`). When aligned, the tray sits flat
on the carrier face with the nubs in the dimples, and the detents set and hold the tray at
**0°, 90°, 180°, and 270°** in the inclined platform plane. Halfway between detent positions
the tapered flanks cam the tray 0.5 mm up on the nubs; at that lift the socket cone top is
at the barb bottom with 0.15 mm radial clearance, so the snap fingers stay clear and the
tray stays retained. The snap pin and the detent depth end below the pocket floor, so they
never intrude into the adapter pocket. Preview and assembly use
`watch_tray_angle`: Galaxy 0° (cable slot toward the rear and up), ScanWatch and
Kidzi −90° (cable slot to the right), so the ScanWatch and Kidzi bands lie top and
bottom; all preview angles are detent positions. The Kidzi watch model is 48 × 41 × 14 mm
with its bands along tray x (perpendicular to the cable slot at +y); rotated −90° its
bands appear vertical.

The pocket is `watch_fit = 0.4` mm larger than the adapter (0.2 mm per side)
and 0.4 mm shallower than the adapter: the adapter sits on the pocket floor
and its top edge projects 0.4 mm above the tray, so the watch rests on the
adapter and not on the tray. Together with the tray, the
pocket is tilted 45° upward; the watch display faces **forward** and is tilted 45°
upward, so it remains readable while charging. In tray coordinates the charging
cable exits at the rear (+y; with the tray at 0° in the installed position
diagonally toward the rear and up) through an open slot: first 5.5 mm wide,
narrowed in the 3 mm long neck to `watch_cable` − 0.1 mm (default 3.4 mm), and then
wide again. The cable is pressed into the neck from the edge and clamped there;
thus the adapter stays permanently in its pocket. Because the tray indexes in 90°
steps, the slot and cable can point in any of the four detent directions in the
inclined platform plane.
The neck fits USB cables around 3.5 mm; for other cables, adjust `watch_cable`
(2.5–5 mm). On the Xplora holder, the pocket is deliberately generous for the
undocumented magnetic plug; larger plugs can be configured in `watch_adapter()` in
`organizer.scad`.

![Watch holders with adapters and watches](img/v6_watches.png)

*The three watch holders (front to back: Galaxy Watch 7, Withings
ScanWatch, Xplora Kidzi) with charging adapters and watches placed on them; each base
stands on a groove foot (ribs + foot plate), the 45° tilted round carrier disc faces
the front so the display is readable, and the slim round stem stands on the right side
under the cantilevered disc. The lighter rotating adapter trays snap onto the central snap
pins: Galaxy at 0° (cable slot toward the rear and up), ScanWatch and Kidzi rotated −90°
(cable slot to the right, watch bands top and bottom).*

![Watch holders on the rack plate](img/v6_watch_rack.png)

*The three watch holders in the rightmost fin row at the right edge of the
rack plate (demo); the bases sit in columns 1, 3, and 5 in the depth direction,
the 45° tilted carrier discs and rotating adapter trays project upward above the rack
plate with the round stem on the right under each platform.*

**Space required:** The 45° tilted platform (radius 25 mm) needs room around
the fin row. The model checks with `assert` that **two slots on the left
and two on the right are empty** (`slot = "none"`; at the left or right edge,
the missing slots are omitted). For the rightmost row, two
empty slots at the end are enough, e.g. `n_slots = 8`, `watch_row = 9` (standard slots
1–6 remain, slots 7–8 are empty; the rack depth stays 145 mm). The three
holders stand in depth direction y in columns 1, 3, and 5; the platforms extend
about y = 2 to 143 mm at the default depth and therefore remain within the 145 mm deep
box; in the outermost row (demo) they also stay within the 210 mm box width
(platform from about x = 133 to 183 mm). Because the stem sits on the right side of
the platform, the platform projects 43 mm to the left of the stem and only 7 mm to the right,
which is why two empty slots are required on the left. The platform centre lies
70 mm above the deck; with watches placed on them, the top edge is at about
255 mm depending on the model.

## Views

| | |
|---|---|
| ![Front view](img/v6_front.png) | ![Side view](img/v6_side.png) |
| ![Top view](img/v6_top.png) | ![Section](img/v6_cut.png) |

![Drawer level](img/v6_drawer_level.png)

## Parametric Model (MakerWorld)

`organizer.scad` is a self-contained OpenSCAD model without `include`s and
follows the rules of the MakerWorld "Parametric Model Maker" (PMM): all
adjustable parameters are in Customizer sections with description,
dropdown, or value range. The same applies to the OpenSCAD Customizer
(OpenSCAD: menu "Window → Customizer").

**Using on MakerWorld:**

1. Set parameters – the preview shows the assembly with the devices.
2. Under **Output → Part**, choose the desired printed part and download the STL
   file; then the next part. Which parts are required in which quantity
   is listed in the bill of materials below.
3. "Assembly" and the overviews (all parts, rack, PSU box,
   drawer box, drawer) are previews only – do not print.
4. **Print profile (3MF):** MakerWorld additionally requires a Bambu Studio project
   as a print profile. Open `plates/smartphone-organizer_v6.6.3mf` in Bambu Studio,
   check printer, filament, and process (stored: P1S 0.4, PLA Basic,
   0.20 mm Standard), slice all eleven plates, and save the project
   (File → Save Project). Upload the saved file to MakerWorld
   as the print profile.

**The eleven parameter groups:**

| Group | Parameters | Default |
|---|---|---|
| 1. Number and type of device holders | `n_slots` (1–8) and per slot `slot_1` … `slot_8` (empty, power bank, smartphone, tablet) | 6 slots: power bank, power bank, smartphone, smartphone, smartphone, tablet |
| 2. Number and height of drawers | `drawer_levels` (1–4), `drawer_h` (60–160 mm) | 1 level, 100 mm |
| 3. Height of the PSU compartment | `psu_h_inner` (inside height, 40–120 mm) | 45 mm |
| 4. Number of USB holes | `n_usb` (0–8), `with_c7` (hole for the mains cable) | 6, yes |
| 5. Wall style | `wall_style`: solid, honeycomb with skin, honeycomb open; `hex_plate` (honeycomb also in the plates) | honeycomb open, yes |
| 6. Drawer with or without rollers | `with_rollers` | yes |
| 7. Drawer with or without pull-out stop | `with_stop` (also possible without rollers) | yes |
| 8. Cable holders on the fins or without | `with_holder` | yes |
| 9. Diameter of the cable holders | `holder_d` (3–8 mm) | 4.4 mm |
| 10. Watch holders | `watch_h` (height of the platform centre above the deck, 70–90 mm), `watch_fit` (pocket clearance, 0.2–1 mm), `watch_cable` (cable width in the clamping neck, 2.5–5 mm), `watch_row` (fin row, 0 = not installed, 1 … `n_slots`+1); the platform is fixed tilted 45° upward (`watch_tilt = 45`) with the display facing forward, on a slim round Ø 10 mm stem offset 18 mm to the right of the platform centre; the adapter tray snaps onto a central snap pin (four flexible spring fingers with barbs behind the Ø 6 mm socket lip, held axially) and rotates in 90° steps around the platform normal (four detent nubs on the carrier engage matching dimples in the tray underside, clear of the snap barbs) | 70 mm, 0.4 mm, 3.5 mm, 0 |
| 11. Width of the box | `base_w` (160–250 mm), `base_d` (depth, 145–220 mm) | 210 × 145 mm |

In addition, under **Advanced**, there are the plug-in clearance (`fit_tenon` for tenons,
pockets, and holes, `fit` for fins, drawer, and rollers), wall thickness,
plate rim and thickness, fin thickness and heights, slot widths, rounded edges,
honeycomb dimensions, and the device dimensions (including case). Everything else – tenons, pockets,
holes, fin feet, rollers, rail, stop block, cable holes, cable holders,
watch holders – is calculated from these values and remains plug-compatible.

**What is calculated automatically:**

- **Slots and fins:** There are always `n_slots + 1` fins, which carry their blades in
  depth direction y. To the right of a tablet slot stands a tall fin
  (`fin_h_tab`, default 80 mm), all others are standard fins (`fin_h`,
  default 40 mm). Every fin carries the cable holder at the front top of its
  top edge. The slots stand side by side across the width: tablet slots
  are 25 mm wide, all others 20 mm (`slot_tab`, `slot_ph`); the
  fin rows are centred on `base_w`, and the devices are centred in
  depth direction y.
- **Tilt angles:** Each device rests with its back on the
  top edge of the right fin; the angle follows from slot width, device thickness,
  and fin height (the thicker the device, the more upright it stands; default: smartphone
  13.1°, power bank 5.8°, tablet 12.1°).
- **Cable holes:** The `n_usb` USB-C slots (14 × 8 mm) sit in the
  **front** PSU wall, evenly distributed between the notches and centred on the wall
  (minimum spacing enforced by `assert`). The C7 hole (21 × 11 mm) sits **at the rear right**. All holes
  are centred (centre 22.5 mm above the plate) and have a 2 mm wide
  solid frame in the full honeycomb pattern (the frame covers the
  honeycomb webs, no cell is omitted). The two side walls are the
  same part without holes and are rotated 180° in the assembly.
- **Drawer:** Body height, front panel, and handle follow `drawer_h`. Rails
  are printed with rollers or pull-out stop; stop blocks and
  catch tabs only with pull-out stop; without rollers, the stop block begins
  at the plate top surface.
- **Cable holder:** Opening width (diameter − 0.4 mm), wall thickness (0.9 mm),
  and position of the ring follow `holder_d` and the fin height: the ring sits at the front
  top of the fin top edge, the channel bottom edge lies on the top edge, and the
  saddle runs as a nose 3 mm beyond the front fin end. The offset to the
  right is calculated from the tilt of the devices resting on the left and right
  (standard fin 0.709 mm, tall fin 0.793 mm), so that the ring
  has room between both devices (see installation note).
- **Groove grid of the rack plate:** The upper layer is cut with **5 columns
  in depth direction y × 3 narrow grooves** (each 2.1 mm wide, 3 mm deep,
  15 grooves in total); each groove runs **continuously from left
  to right** (x = `rim_w` = 3 mm to x = `base_w` − `rack_t`/2 = 207 mm),
  without interruption. The lower layer remains as honeycomb layer: its open cells
  sit in the free bands between the five groove columns (two centred hex rows per gap,
  24 + 23 staggered cells per gap, 188 cells in total by default), while the groove
  columns (1.5 mm ring around the grooves), the tenons, and the narrow outer bands
  remain solid. The fins and watch holders carry, matching this, 5 or 1 column
  with 3 continuous ribs each (2 mm wide, 12 mm long in x, 2.9 mm high) and a foot plate
  10 × 12 × 1.2 mm. Fins and watch holders can be plugged in along the grooves at
  any x position (spacing between fins freely selectable); the
  preview shows the fins at the centred standard positions (`fx(i)`).
- **Watch holders:** The three holders consist of two separate printed parts each
  (`watch_galaxy_base` + `watch_galaxy_tray`, `watch_withings_base` +
  `watch_withings_tray`, `watch_xplora_base` + `watch_xplora_tray`) and are only
  placed in a fin row via `watch_row` (columns 0, 2, and 4 in depth direction =
  1st, 3rd, and 5th column, spacing 52.5 mm). Each base has the foot (one column
  with 3 ribs + foot plate), slim round Ø 10 mm stem on the right side of the
  platform centre (offset `watch_stem_off = 18` mm; no 45° flare because stem
  diameter = foot width), and a 45° tilted round carrier disc Ø 50 mm with central
  snap pin (four flexible spring fingers with barbs). The rotating tray Ø 50 mm
  snaps onto the pin (held axially, so it cannot simply fall off) and carries the
  pocket and cable slot; four detent nubs on the carrier face engage matching
  dimples in the tray underside and set the tray at 0/90/180/270°, while the 0.5 mm
  detent lift stays clear of the snap barbs. `watch_h`, `watch_tilt`,
  `watch_plat_d`, `watch_col_w`, `watch_stem_off`, `watch_deck`, `watch_turn_base`,
  `watch_tray_floor`, `watch_pivot_d`, `watch_pivot_fit`, `watch_pin_h`,
  `watch_snap_engage`, `watch_pin_stem_r`, `watch_pin_barb_r`, `watch_snap_chamber_r`,
  `watch_snap_lip`, `watch_snap_depth`, `watch_pin_fingers`, `watch_pin_wall`,
  `watch_pin_arc`, `watch_pin_barb_h`, `watch_pin_tip_h`,
  `watch_detent_n`, `watch_detent_ring_r`, `watch_detent_d`, `watch_detent_top_d`,
  `watch_detent_h`, `watch_detent_slope`, `watch_detent_fit`, `watch_detent_depth`, and
  `watch_detent_ang0` control the platform, snap pin/socket, and detents; the pocket dimensions come from `watch_adapter()` +
  `watch_fit`, the cable slot from `watch_cable`. The preview shows each tray at
  `watch_tray_angle(i)` (Galaxy 0°, ScanWatch and Kidzi −90°); the Kidzi case model
  is `[48, 41, 14]` mm with its bands perpendicular to the cable slot. The model
  aborts with a message if the row has no space (two empty slots on the left and
  two on the right, with `base_w` too narrow), if `watch_h` is outside 70–90 mm,
  if `watch_cable` is outside 2.5–5 mm, if the platform would be too thin for the
  adapter pocket, if the stem does not sit under the platform, or if `watch_h` is
  too small for the tilted platform. `watch_row = 0` leaves the assembly unchanged;
  for the preview, adapters and watches are drawn as demo bodies (`show_devices`).
- **Box:** Rack plate, fins, walls, front panel, and drawer follow the width;
  rollers, rails, and travel follow the depth. The rack plate is
  always `base_w × base_d` (no overhang), the fin blades are
  `base_d − 2 × 7 mm` long (default 131 mm), and the devices are centred in
  depth direction. The slots stand side by side across `base_w`; with
  more slots, increase `base_w` if necessary (the model checks that the fin rows
  including feet remain inside `base_w`). The watch holder example
  `n_slots = 8`, `watch_row = 9` fits with `base_d = 145 mm` (rack depth
  145 mm).

**Bill of materials for the default settings** (26 parts, 834.6 cm³; plus optionally three watch holders, each in two parts, with 61.2 cm³):

| Part (Output → Part) | Quantity |
|---|---|
| Base plate (lowest plate, pockets only) | 1 |
| Plate (PSU compartment, upper drawer levels) | 1 |
| Rack plate | 1 |
| Rear wall of drawer box | 1 |
| Side wall of drawer box, left | 1 |
| Side wall of drawer box, right (mirror image) | 1 |
| PSU wall front (USB, `psu_wall_front`) | 1 |
| PSU wall rear (C7 right, `psu_wall_back`) | 1 |
| PSU wall side (`psu_wall_side`, left and right, same part) | 2 |
| Standard fin | 6 |
| Tall fin (to the right of tablet slot) | 1 |
| Drawer front panel | 1 |
| Drawer bottom | 1 |
| Drawer side wall, left | 1 |
| Drawer side wall, right (mirror image) | 1 |
| Drawer rear wall | 1 |
| Roller | 4 |
| Watch holder base Galaxy Watch 7 (`watch_galaxy_base`, optional, plate 11) | 1 |
| Adapter tray Galaxy Watch 7 (`watch_galaxy_tray`, optional, plate 11) | 1 |
| Watch holder base Withings ScanWatch (`watch_withings_base`, optional, plate 11) | 1 |
| Adapter tray Withings ScanWatch (`watch_withings_tray`, optional, plate 11) | 1 |
| Watch holder base Xplora Kidzi (`watch_xplora_base`, optional, plate 11) | 1 |
| Adapter tray Xplora Kidzi (`watch_xplora_tray`, optional, plate 11) | 1 |

The model prints the bill of materials for the current setting in the
OpenSCAD console (`echo`). Invalid combinations abort the model
with a German message (`assert`), e.g. too many cable holes
for the wall length, a PSU compartment too low for the cable holes, or
a box that is too narrow.

## Files

| File | Contents |
|---|---|
| `organizer.scad` | Parametric model (`part = "assembly"` or a part name, see below) |
| `export_stl.ps1` | Exports the STLs from `organizer.scad` (23 printed parts: 17 standard parts + 6 optional watch holder parts: 3 bases + 3 rotating adapter trays) |
| `make_3mf.ps1` | Creates the Bambu Studio plates and the combined project from the STLs |
| `render_images.ps1` | Renders the 30 images for the manual |
| `joint_detail.scad` | Detail views of the plug-in joints (used by `render_images.ps1`) |
| `tests/` | Check scripts for the plug-in joints, meshes, coverage, and documentation: `run_tests.ps1` (all plug-in tests, 35 tests), `joint_test.scad` (test definitions), `measure_stl.ps1` (volume/dimensions of an STL), `stlcheck.ps1` (mesh analysis: closed, consistently wound, volume), `bbscheck.ps1` (replica of the Bambu Studio "reversed faces" check, `-F32` for 3MF plates), `coverage.ps1` (enforces 100 % coverage of tests, exported parts, plates, and images), `doccheck.ps1` (Markdown and documentation checks) |
| `.github/workflows/ci.yml` | GitHub Actions CI: full unit tests + 100 % coverage gate, Markdown/documentation checks, key variant tests, builds the newest assets (23 STL, 12 3MF, 30 images) and uploads them as workflow artifacts |
| `.github/workflows/release.yml` | GitHub Actions workflow: creates **draft** releases via release-please (compatible with immutable releases) and rebuilds all assets from the release tag; uploads the three ZIP assets to the draft with `gh release upload --clobber` and then publishes it (`gh release edit --draft=false --latest`); `workflow_dispatch` with a tag rebuilds and overwrites the assets of an existing draft release |
| `release-please-config.json`, `.release-please-manifest.json`, `version.txt` | Release configuration (versioning and changelog) |

The generated files are **not** in the repository; on each
release, the workflow `.github/workflows/release.yml` builds them from the sources and
attaches them as ZIP files to the GitHub release:

| Release asset | Contents |
|---|---|
| `smartphone-organizer_<tag>_stl.zip` | Exported individual parts (`stl/*.stl`, 23 files, print orientation) |
| `smartphone-organizer_<tag>_plates.zip` | Print-ready plates for Bambu Studio (`plates/plate_1…11.3mf`) and combined project `smartphone-organizer_v6.6.3mf` (all plates, print profile for MakerWorld) |
| `smartphone-organizer_<tag>_images.zip` | Renderings for the manual (`img/v6_*.png`, 30 images) |

Version numbers are assigned by [release-please](https://github.com/googleapis/release-please)
based on Conventional Commits (`feat:`, `fix:`, `chore:` …): commits on `main`
open or update a release PR; only when it is merged are the tag and
release created and the build triggered. `version.txt` currently contains `6.6.3`
(the latest released version), while this README already documents the upcoming
v6.6.4 state. Previous versions (`archive/`) are stored only locally
in the working folder and are not part of the repository.

### Tests and CI

The test suite in `tests/` comprises **35 tests**, including the new `watch_snap`
test (which checks that the snap barbs hold the tray axially: lifted 1.2 mm, the
barbs still sit in the tray socket lip/cone with about 2 mm³ for all three holders,
about 0.7 mm³ each) and `watch_release` (which checks that the trays lifted by the
pin height `watch_pin_h = 2.0` mm clear the pins for intentional removal), as well as
`watch_detent` (which checks that the detent nubs really stand proud between the 90°
positions: with the trays turned 45° and not lifted, the nubs sit in the tray
underside with about 7 mm³ per holder, about 21 mm³ for all three), `watch_ride`
(which checks that the trays lifted by 0.5 mm halfway between detents clear the
nubs), `watch_turn` (which checks that each rotating adapter tray clears its base
and snap pin at the four detent positions 0°, 90°, 180°, and 270°), and `rack_hex`
(which checks that every honeycomb cell of the rack plate – including the two centred
rows between each pair of groove columns – is open). Every test has a **declared
expectation** (`empty` or `solid`), and the runner fails the run if any test does
not meet its expectation. Tests print a per-test `PASS`/`FAIL` line and a final
summary; the summary for a full pass is exactly
`COVERAGE: 35/35 tests passed (100.0%)`, and the runner exits nonzero on any failure.
Collision tests report `EMPTY (ok)` when clear, and errors are reported as `ERROR`.

`tests/run_tests.ps1` runs all tests in parallel by default and supports `-Tests`
(comma-separated selection), `-Variant` (comma-separated parameter overrides passed to
OpenSCAD as `-D`, e.g. `-Variant 'n_slots=4,slot_3="tablet",n_usb=4'`), `-Tag`, and
`-OpenScad`. **Variant tests** override model parameters without editing
`organizer.scad`; the CI runs key tests on the variants `n_slots=8, watch_row=9`,
`wall_style="honeycomb_skin"`, `wall_style="solid"`, and `wall=3`.

Every push and pull request runs `.github/workflows/ci.yml` with three jobs:

- **Unit tests and 100 % coverage:** runs the full unit test suite, writes the test
  log `tests/out/test.log`, and runs `tests/coverage.ps1` with `-TestLog tests/out/test.log`
  and `-MinCoverage 100`. The coverage gate enforces 100 % coverage of tests, exported
  parts, plates, and images, and fails the build if the log is missing a test,
  reports a failure, or does not show 100.0 %. The job also runs key tests for
  model variants (`-Variant`) and uploads the test log as a workflow artifact.
- **Markdown and documentation checks (md/dc):** runs `tests/doccheck.ps1` to check
  Markdown syntax and links, image/part/plate documentation coverage, version
  consistency, and required project files.
- **Assets:** after unit tests and docs pass, exports and checks the 23 STL files,
  builds and checks the 12 3MF files (11 plates + combined project), renders the
  30 README images, re-runs `tests/doccheck.ps1` against the built assets, and
  uploads the newest asset bundle (`stl/`, `plates/`, `img/`) as a workflow artifact.

The release workflow `.github/workflows/release.yml` uses release-please on `main`.
When a release is created – or when it is started via `workflow_dispatch` with an
existing release tag – it checks out the release tag, runs the unit tests and the
100 % coverage gate, exports and checks the STLs, builds and checks the 3MF files,
renders the images, checks the documentation, packs the three ZIP archives, and
overwrites the release assets with `gh release upload --clobber`.

### Important Parameters (`organizer.scad`)

All adjustable parameters are in Customizer sections; the description is a
comment above each parameter (used as label in the Customizer and on MakerWorld).

| Section | Parameter | Default | Meaning |
|---|---|---|---|
| Output | `part` | `"assembly"` | Output (dropdown): assembly (preview), overviews (`layout`, `rack_only`, `psu_only`, `drawer_level_only`, `drawer_exploded`) and the 23 printed parts `base_plate` (base plate, pockets only), `plate`, `rack_plate`, `wall_back`, `wall_side`, `wall_side_r`, `psu_wall_front` (front, USB), `psu_wall_back` (rear, C7 right), `psu_wall_side` (sides, 2×), `fin`, `fin_rear`, `watch_galaxy_base`, `watch_galaxy_tray`, `watch_withings_base`, `watch_withings_tray`, `watch_xplora_base`, `watch_xplora_tray`, `drawer_front`, `drawer_bottom`, `drawer_side`, `drawer_side_r`, `drawer_back`, `roller` |
| Output | `show_devices` | `true` | Show devices in the assembly (preview) |
| Device holders | `n_slots` | 6 | Number of slots (1–8); each slot has a fin on the left and right |
| Device holders | `slot_1` … `slot_8` | pbank, pbank, phone, phone, phone, tablet, none, none | Device per slot (from left to right): `pbank` (power bank), `phone` (smartphone), `tablet`, `none` (empty slot). Only the first `n_slots` slots count |
| Drawers | `drawer_levels` | 1 | Number of drawer levels (plate, 3 walls, drawer per level), stackable (1–4); only the lowest level stands on the base plate |
| Drawers | `drawer_h` | 100 | Height of one drawer level including base plate (60–160 mm) |
| Drawers | `with_rollers` | `true` | Drawer on four rollers in forks, with rails. `false` = sliding drawer (without forks) |
| Drawers | `with_stop` | `true` | Pull-out stop: catch tabs on the bottom, stop blocks and rails on the box walls (also without rollers) |
| PSU compartment | `psu_h_inner` | 45 | Inside height of the PSU compartment (40–120 mm); all four PSU walls carry the same flat honeycomb pattern (three rows from 45 mm); front with the USB slots, rear with the C7 hole on the right, side walls without holes |
| Cable passages | `n_usb` | 6 | Number of USB slots in the **front** PSU wall (0–8); evenly distributed and centred on the wall |
| Cable passages | `with_c7` | `true` | Hole for the mains cable (C7 plug) in the rear PSU wall on the right |
| Walls | `wall_style` | `"honeycomb_open"` | `solid` = solid, `honeycomb_skin` = honeycomb with skin, `honeycomb_open` = open honeycomb |
| Walls | `hex_plate` | `true` | Honeycomb also in the base plates and in the lower layer of the rack plate. `false` = closed bottoms and solid rack plate |
| Cable holder | `with_holder` | `true` | Print cable holders on the fins |
| Cable holder | `holder_d` | 4.4 | Inside diameter of the cable holders (3–8 mm); opening (diameter − 0.4 mm), wall thickness (0.9 mm), and position of the ring are calculated from it |
| Watch holders | `watch_h` | 70 | Height of the platform centre above the deck top surface (70–90 mm); the round platform Ø 50 mm is fixed tilted 45° upward (`watch_tilt = 45`) so the display faces forward; the rotating adapter tray snaps onto a central snap pin (four flexible spring fingers with barbs behind the Ø 6 mm socket lip, `watch_pivot_fit = 0.15`) and turns in 90° detents; base print height 85.8 mm, trays flat |
| Watch holders | `watch_fit` | 0.4 | Clearance in the charging-adapter pocket (0.2–1 mm; 0.4 = 0.2 mm per side) |
| Watch holders | `watch_cable` | 3.5 | Width of the cable in the open cable slot (2.5–5 mm); narrowed in the 3 mm long neck to `watch_cable` − 0.1 mm |
| Watch holders | `watch_row` | 0 | Fin row in which the three watch holders sit instead of the fin (1 = left … `n_slots`+1 = right; 0 = not installed). Two slots on the left and two on the right must be empty (`slot = "none"`), example `n_slots = 8`, `watch_row = 9` |
| Box | `base_w`, `base_d` | 210, 145 | Width (160–250 mm, fits the 256 mm print bed) and depth (145–220 mm) of the box; the rack plate is always `base_w × base_d` (no overhang), the fin length follows `base_d − 14 mm` (default 131 mm); with more slots, increase `base_w` if necessary |
| Advanced | `fit`, `fit_tenon` | 0.1, 0.1 | Plug-in clearance per side: `fit` for fin grooves, drawer groove, and roller hub (groove = rib + `fit`), `fit_tenon` for tenons, pockets, and plate holes (pocket = tenon + `fit_tenon`); increase for tight fit, decrease for loose fit |
| Advanced | `wall`, `rim_w`, `plate_t` | 5, 3, 3 | Wall thickness of the boxes, plate rim (the tenon positions lie inside it), thickness of the plates (rack plate: 2 × `plate_t`); the base plate is fixed at 7 mm thick. The tenons of all walls and of the rack plate are `deck_tenon_w = max(1,2; min(3; wall − 1,6))` wide, the pockets and plate holes `deck_pocket_w = deck_tenon_w + fit_tenon`; thus the closed pockets keep material all around at every wall thickness |
| Advanced | `fin_t`, `fin_h`, `fin_h_tab` | 2.9, 40, 80 | Fin thickness, height of the standard fins, height of the fin to the right of a tablet slot |
| Advanced | `slot_ph`, `slot_tab` | 20, 25 | Slot width smartphone/power bank, slot width tablet |
| Advanced | `round_edges`, `corner_r` | `true`, 4 | Round only outside edges (`false` = all edges sharp); corner radius of plates and front panel |
| Advanced | `hex_c`, `hex_t`, `hex_border`, `hex_skin` | 6, 1.7, 10, 0.2 | Cell width, web width (4 perimeters), solid border, thickness of the honeycomb skin |
| Advanced | `phone`, `pbank`, `tablet` | [146,70,11], [140,70,16], [250,160,8] | Device dimensions including case: [length in depth direction y, height (standing upright), thickness] |
| (hidden) | `cut_y`, `explode` | 0, 0 | Section view or exploded view (preview) |

Calculated from these are, among others: tenons, pockets, and plate holes
(`tenon_*`, `notch_h`, `pocket_h`, `grip`, `deck_tenon_w`,
`deck_pocket_w`), fin feet and grooves (`fin_tabs`, `fin_tab_l`, `fin_tab_gap`,
`fin_foot_d`, `fin_ribs`, `fin_rib_w`, `fin_rib_gap`, `fin_rib_x`,
`fin_rib_embed`, `fin_rib_inset`, `fin_flange_t`, `fin_foot_h`, `fin_base_h`,
`tab_h`/`rack_t`, `fin_sh`, `fin_y0`, `fin_len`, `fin_foot_l`, `rack_d`,
`rack_x0`, `fx`/`fy`, `rack_groove_x0`/`rack_groove_x1`, `rack_grooves`,
`rack_hex_centers`), fin roundings (`fin_r`, `fin_er`), the solid zones of the fins
(`fin_foot`, `fin_cap`), rollers, hub, mushroom head, and forks (`roller_*`,
`hub_*`, `cap_*`, `fork_*`), front panel and handle (`panel_*`, `handle_*`),
rail and pull-out stop (`rail_*`, `stop_*`, `catch_*`), the cable holes (`usb_slot`,
`usb_slot_list`, `c7_slot`, `c7_slot_list`, `c7_x_local`, `cable_frame`), the cable holder
(`fin_holder_*`), and the watch holders (`watch_plat_d`, `watch_tilt`,
`watch_stem_off`, `watch_col_w`, `watch_stem_r`, `watch_cable`, `watch_chan_w`, `watch_neck_w`,
`watch_*`).

Test scripts and detail views include the model via `include` with
`no_output = 1` and can thus override any parameter via `-D`
(variant tests, see above).

### Recreate

```powershell
# Export all STLs (or only selected parts)
pwsh -File .\export_stl.ps1
pwsh -File .\export_stl.ps1 -Parts fin,fin_rear,rack_plate
pwsh -File .\export_stl.ps1 -Parts psu_wall_front,psu_wall_back,psu_wall_side
pwsh -File .\export_stl.ps1 -Parts watch_galaxy_base,watch_galaxy_tray,watch_withings_base,watch_withings_tray,watch_xplora_base,watch_xplora_tray
pwsh -File .\export_stl.ps1 -Solid                  # solid variant without honeycomb

# Create plate 3MFs
pwsh -File .\make_3mf.ps1                           # optional: -Open opens Bambu Studio
pwsh -File .\make_3mf.ps1 -DrawerLevels 2

# Render images
pwsh -File .\render_images.ps1

# Check plug-in joints (all tests in parallel, takes a few minutes;
# collision tests must report "EMPTY (ok)")
pwsh -File .\tests\run_tests.ps1
pwsh -File .\tests\run_tests.ps1 -Tests devices,fins,engage_fin,holder_cable -Variant 'n_slots=4,slot_3="tablet",n_usb=4' -Tag _var
                  # variant: override model parameters via -D (all parameters from organizer.scad)

# Check meshes: closed, consistently wound, volume (per STL)
Get-ChildItem .\stl\*.stl | ForEach-Object { .\tests\stlcheck.ps1 $_.FullName }

# Pre-check Bambu Studio warning "reversed faces" (replica of the
# check, per plate; must report "RESULT: ok")
1..11 | ForEach-Object { .\tests\bbscheck.ps1 -F32 ".\plates\plate_$_.3mf" }
```

OpenSCAD must be on the search path or specified via `-OpenScad`. Created and
checked with OpenSCAD 2026.11 (default backend Manifold; the STL files in `stl/` and the
plates were generated with it, `export_stl.ps1` selects the backend per part). The
model also runs with OpenSCAD 2021.01 (default backend CGAL there, slower); all 23
printed parts also export there without warning, and all 35 tests pass there too; only
the pure assembly preview (`assembly`) may then report the CGAL note "may not be a valid
2-manifold" – that affects only the preview, not the printed parts.

## Note: Bambu Studio Warning "Reversed Faces Detected"

Bambu Studio (version 2.9) checks every mesh when loading by casting rays
from the outside: it counts where a ray enters and leaves the mesh and
reports "Reversed faces detected" if it hits a back face first. This
check calculates with single-precision coordinates (float32). With the v4.0 plates,
a ray ran exactly along the centre plane of the plate and hit the rounded
outer edge **exactly on an edge line** of the 12-sided rounding tube. Due to
rounding to float32, the ray slipped past this corner, and the first
hit was then a honeycomb wall from the inside – a false report; the mesh was
fine (closed, consistently wound, no open edges).

v4.1 avoids this at the root: the rounding tubes are rotated by 15° so that
the ray hits a **face** (not an edge), and the bottom of the wall notches lies
0.3 mm beside the centre plane. All plates were checked with
a replica of the check (float32): no more back-face reports.

If Bambu Studio nevertheless shows the warning: **do not click "Repair"** –
the mesh is ready to print; repairing it can change the plug-in dimensions. Just
slice and print. The check is new in Bambu Studio and is being
further developed there (GitHub issue bambilab/BambuStudio #13526).

## Print Tips

- Print all parts with the flat side on the print bed – that is how they lie
  in the plates. Tenons, pockets, holes, and grooves then lie in the
  print plane and need no supports; the roundings start at 45°, which
  the printer prints without supports.
- **Open honeycomb (default):** The openings go through the whole part; the
  honeycomb webs stand vertically on the print bed during printing, and nothing is bridged over
  open cells. **Rack plate:** It is printed flipped
  (tenons up, grooves on the bed at the bottom); the 15 continuous,
  2.1 mm wide grooves are closed at the upper end of the 3 mm groove layer by the
  solid strips of the honeycomb layer with long, straight bridges (2.1 mm
  span, without supports); in the lower layer, the open cells sit between the groove
  columns (two centred hex rows per gap, 188 cells by default).
  With `wall_style =
  "honeycomb_skin"`, the skin lies on the inside face as the first
  layer on the print bed for parts without an overhanging structure (plates, base plate, rack plate, drawer bottom,
  drawer side walls, PSU walls front/rear/sides, front panel); only for the rear walls, the fins, and the
  box side walls with rail is it the last layer and bridges
  the honeycomb openings (span at most 7 mm) – printable on the P1S/X1C
  without special settings.
  If the skin sags in places there, set `hex_skin` to
  0.4 (two layers). **Print parts as the STL files and
  plates orient them** (lying, thickness in Z) and do not flip them yourself.
- With a heavily squashed first layer (elephant's foot), briefly sand the tenons, foot ribs,
  and foot plates or lightly chamfer them with a knife.
- The **rack plate** (plate 8) at 6 mm is twice as thick as the
  other plates and is printed flipped; the grooves lie on the
  bed at the bottom. The tenons of all walls and of the rack plate sit in closed
  pockets (open only at the top) – remove dust from the pockets before assembly.
- The tenons fit into their pockets with 0.1 mm clearance per side (`fit_tenon`).
  If a joint is too tight, increase `fit_tenon` to 0.15 and re-export the
  parts; if it wobbles, decrease `fit_tenon` to 0.05. The
  other joints (fins, drawer, rollers) have 0.1 mm clearance
  (`fit`).
- The fins lie flat (blade 2.9 mm high, foot plate 12 mm deep, ribs
  2.9 mm high) and print in a few minutes; they can therefore easily be
  reprinted in other heights or quantities when the devices
  change.
- The **watch holder bases** stand upright on their 10 × 12 mm footprint
  (print height max 85.8 mm) and are printed with **brim** (approx. 5 mm); the
  slim round Ø 10 mm stem (no 45° flare because stem diameter = foot width), the 45° tilted
  carrier disc and its four flexible snap-pin fingers (Ø 5.7 mm stem, Ø 6.5 mm barbs) need
  no supports. The **rotating adapter trays** lie flat (underside on the bed, pocket and
  cable slot open upward) and need neither supports nor brim; the snap socket (Ø 6.0 mm
  lip, 45° widening to the Ø 6.8 mm chamber) and the four conical detent dimples in the
  tray underside print without supports (the chamber ceiling is a 6.8 mm bridge). After
  printing, remove dust from the adapter pocket, cable slot, snap socket/pin, and
  dimples/nubs; press each tray onto the snap pin of its base until the barbs click into
  the chamber (the tray is then held axially and cannot fall off). The tray should sit flat
  on the carrier face with the nubs in the dimples at the four 90° positions (0.1 mm radial
  and top clearance) and click over the 0.5 mm high tapered nubs when turned by 90°
  (the snap barbs stay clear). To remove a tray, pull it upward by about 2 mm (the pin
  height). If the snap fit is too tight or the pin or detents bind, lightly sand the
  barbs/nubs or ream the socket/dimples; if the tray wobbles or pulls off too easily,
  increase `watch_snap_engage` slightly (e.g. 0.3 mm). The adapter is inserted into the pocket
  from above and should stay in place by itself
  with 0.2 mm clearance per side (if too tight, increase
  `watch_fit` to 0.6). Route the cable through the open slot
  and press it from the edge into the narrowed neck until it is clamped; for
  other cables, adjust `watch_cable`. If a brim line touches the foot or
  the foot plate, briefly release it with a knife and lightly chamfer the edges.
- Check each level on a flat table before stacking: The walls must
  stand flat on the plate with their bottom edge and their tenons must sit fully in
  the pockets, otherwise the level above will stand crooked.

## Changelog

| Version | Change |
|---|---|
| v6.6.4 | **Release workflow compatible with immutable GitHub releases:** `release-please-config.json` now creates draft releases (`"draft": true`, `"force-tag-creation": true`); `.github/workflows/release.yml` uploads the STL, plate, and image ZIPs to the draft release with `gh release upload --clobber` and publishes it afterward with `gh release edit --draft=false --latest`. This avoids the HTTP 422 "Cannot upload assets to an immutable release" error, because published immutable releases cannot receive assets afterward. `workflow_dispatch` with a tag rebuilds the assets of an existing draft release. No model changes; volumes, part counts, tests, plates, images, and asset counts are unchanged from v6.6.3 (watch holders 61.25 cm³; with standard parts 895.83 cm³; **23 STL files**, **11 plates**, **12 3MF files**, **30 images**, **35 tests**). |
| v6.6.3 | **Snap-in retention for the rotating adapter trays:** The central pivot pin on each carrier disc becomes a **snap pin** of four flexible spring fingers (`watch_pin_fingers = 4`, `watch_pin_arc = 30`°, `watch_pin_wall = 0.5` mm, stem Ø 5.7 mm, `watch_pin_h = 2.0` mm high) with barbs (Ø 6.5 mm, `watch_snap_engage = 0.25` mm radial undercut, 0.4 mm high) and a 45° insertion chamfer (`watch_pin_tip_h = 0.4` mm). The tray underside has a matching snap socket: narrow opening lip (Ø `watch_pivot_d = 6` mm, `watch_snap_lip = 0.3` mm high), 45° widening to the Ø 6.8 mm chamber and the chamber up to `watch_snap_depth = 2.15` mm (0.55 mm ceiling to the pocket floor). The barbs snap through the lip into the chamber and hold the tray axially, so the trays click onto the bases and **cannot simply fall off**; the 0.5 mm lift over the detent nubs stays clear of the barbs (0.15 mm radial clearance), keeping the four 90° detents working smoothly. Removal is intentional: lift a tray by the pin height of 2.0 mm so the barbs cam inward and pass the lip (it starts catching after about 0.65 mm). Material under the pocket grows by 1.2 mm to keep the ceiling: `watch_deck = 4.2` mm (1.5 mm carrier disc + 2.7 mm tray floor; platform thickness 10.6 / 13.3 / 8.3 mm; base print height max **85.8 mm**, trays 9.1 / 11.8 / 6.8 mm). Foot, stem, Ø 50 mm platform, tilt, pockets, cable slot, detents, preview angles, plate 11 layout, part counts, and asset counts are unchanged. **Volumes:** Galaxy 7.53 + 12.94 = 20.47, Withings 7.23 + 13.73 = 20.96, Xplora 7.78 + 12.04 = 19.82 cm³ (rounded **20.5 / 21.0 / 19.8 cm³**; together **61.2 cm³**, unrounded 61.25 cm³; with them **895.8 cm³**, unrounded 895.83 cm³; sum of rounded individual part volumes 896.0 cm³; 32 parts / 23 different printed parts; standard 26 parts unchanged at **834.6 cm³**). **23 STL files**, **11 plates**, **12 3MF files** (`smartphone-organizer_v6.6.3mf`), **30 images**. All **35 tests** including the new `watch_snap` test (trays lifted 1.2 mm are still held by the barbs: about 2 mm³ for all three, about 0.7 mm³ each) and `watch_release` test (trays lifted 2.0 mm clear the pins for intentional removal) and variants pass, as does OpenSCAD 2021.01; STL and 3MF checks pass. |
| v6.6.2 | **90° detents for the rotating adapter trays:** Four tapered nubs (base Ø 2.6 mm, top Ø 1.6 mm, 0.5 mm high, 45° flanks, `watch_detent_d = 2.6`, `watch_detent_top_d = 1.6`, `watch_detent_h = 0.5`, on the carrier face at `watch_detent_ring_r = 20` mm, 45° + k·90°) engage four matching conical dimples (Ø 2.8 mm opening, `watch_detent_depth = 0.6` mm deep, 45° flanks, 0.1 mm radial and top clearance) in the tray underside. The trays now click into and are held at **0°, 90°, 180°, and 270°** instead of turning freely; between detents the 45° flanks cam the tray 0.5 mm up over the nubs (the pivot pin still engages at least 0.5 mm). Everything else (geometry, print orientations, preview angles, plate 11, part counts, asset counts) is unchanged. **Volumes:** Galaxy 7.68 + 10.63 = 18.31, Withings 7.38 + 11.42 = 18.80, Xplora 7.84 + 11.49 = 19.33 cm³ (rounded **18.3 / 18.8 / 19.3 cm³**; together **56.4 cm³**, unrounded 56.43 cm³; with them **891.0 cm³**, unrounded 891.02 cm³; 32 parts / 23 different printed parts; standard 26 parts unchanged at **834.6 cm³**). **23 STL files**, **11 plates**, **12 3MF files** (`smartphone-organizer_v6.6.3mf`), **30 images**. All **33 tests** including the new `watch_detent` test (trays halfway between detents at 45° sit on the nubs: about 7 mm³ per holder, about 21 mm³ for all three; `watch_ride` checks they clear the nubs when lifted 0.5 mm; `watch_turn` checks the four detent positions are clear) and variants pass, as does OpenSCAD 2021.01; STL and 3MF checks pass. |
| v6.6.1 | **Rotating adapter trays on the watch stems:** Each watch holder is split into two printed parts: a **base** (`watch_galaxy_base`, `watch_withings_base`, `watch_xplora_base`: groove foot, slim round Ø 10 mm stem, fixed 1.5 mm carrier disc with central Ø 6 mm pivot pin) and a **rotating adapter tray** (`watch_galaxy_tray`, `watch_withings_tray`, `watch_xplora_tray`: Ø 50 mm disc with adapter pocket + open cable slot/clamp and Ø 6.3 mm blind socket in the underside). The tray turns freely through 360° around the platform normal on the pivot pin (0.15 mm radial and axial clearance, `watch_pin_h = 1.0` mm) without changing the forward/up 45° display tilt; no detents, held by gravity and friction. Material under the pocket is split into carrier + tray floor (`watch_deck = 3.0`, `watch_turn_base = 1.5`, `watch_tray_floor = 1.5`, 2.4 on Xplora); overall platform thickness 9.4 / 12.1 / 8.0 mm. Preview shows Galaxy at 0° and ScanWatch and Kidzi at −90° so their watch bands lie top and bottom (cable slot to the right); the Kidzi case model is 48 × 41 × 14 mm with bands along tray x. Bases print upright (max height **86.0 mm**, 85.0 / 83.1 / 86.0 mm), trays flat (7.9 / 10.6 / 6.5 mm high). **Volumes:** Galaxy 7.67 + 10.64 = **18.3 cm³**, Withings 7.37 + 11.43 = **18.8 cm³**, Xplora 7.83 + 11.50 = **19.3 cm³**; together **56.4 cm³** (unrounded 56.44 cm³); with them **891.0 cm³** (32 parts / 23 different printed parts, unrounded 891.03 cm³; standard 26 parts unchanged at **834.6 cm³**). **23 STL files**, **11 plates** (plate 11 now holds the three bases and three trays in a 3 × 2 grid), **12 3MF files** (`smartphone-organizer_v6.6.3mf`), **30 images**. All **31 tests** including the new `watch_turn` test (trays at 0/90/180/270° on their pivot pins must not collide) and variants pass, as does OpenSCAD 2021.01; STL and 3MF checks pass. |
| v6.6 | **Deck rotated 90° – devices side by side, USB at the front, C7 at the rear right, rack plate with honeycomb between the groove columns, watch holders with round stem and forward-facing display:** The fins now run across (blades 131 mm long in y, 40 or 80 mm high, 2.9 mm thick) and carry the devices side by side across the box width (slot 1 on the left … slot `n_slots` on the right), each device on its long edge, centred in the depth direction and leaning to the right against the fin beside it. Rack plate **210 × 145 × 6 mm** (no overhang; `rack_d = base_d`), the 15 continuous grooves (5 columns in y × 3, each 2.1 mm wide, 3 mm deep) run from left to right (x = 3..207 mm); fins and watch holders can be plugged freely along x. **Honeycomb between the groove columns:** the lower honeycomb layer gets two centred hex rows in every free band between the five groove columns (4 gaps × (24 + 23 staggered cells) = **188 cells** by default); the narrow outer bands, the 1.5 mm rings around the grooves, and the tenons stay solid. Volumes: rack plate 152.7 → **126.3 cm³**, fin 14.5 → **12.2 cm³**, tall fin 24.0 → **20.1 cm³** (fin top edge under the cable clamp sharp, no edge rounding across the blade thickness). **PSU box:** six USB-C slots (14 × 8 mm, centred on the wall) in the front wall (`psu_wall_front`, **34.3 cm³**), C7 hole (21 × 11 mm) in the rear wall (`psu_wall_back`) on the right (**33.9 cm³**); the side walls are the same part without holes (`psu_wall_side`, 2×, **23.7 cm³** each, the right one rotated 180°); the previous parts `psu_wall_fb`/`psu_wall_cable` are removed. **Cable holder:** narrow C-ring with plain round cross-section (wall 1.2 → **0.9 mm**, outer Ø 6.2 mm) at the front top of each fin, channel longitudinal in y, opening at the top; offset to the right calculated from device tilt (standard fin 0.709 mm, tall fin 0.793 mm; `holder_pad` 83.0 mm³). **Watch holders:** round Ø 50 mm platform tilted 45° upward so the display faces **forward**, slim **round Ø 10 mm stem** on the right side of the platform, offset **18 mm** from the platform centre (the stem spans the platform's right edge, 2 mm of platform overhang beyond the stem; the stem ends just below the inclined platform underside outside the platform outline (0.05 mm clearance) and overlaps into the disc only inside its round outline (0.2 mm inset), so it does not protrude beyond the platform edge; the cantilevered platform floats almost freely above the deck); no 45° flare because stem diameter = foot width (10 mm); the foot is still 3 ribs + a 10 × 12 mm foot plate in the rack grooves, the adapter pocket and open cable slot with clamp are unchanged; print height 89.8 mm. With the deck rotated 90°: three holders in depth direction y in columns 1, 3, and 5 (spacing 52.5 mm) instead of a fin; the column/puck geometry from v6.4/v6.5 is removed, and `watch_tilt` and `watch_cable` apply again. Watch holders Galaxy 30.7 → **17.4 cm³**, Withings 30.3 → **17.9 cm³**, Xplora 33.0 → **19.3 cm³** (together 93.9 → **54.6 cm³**, unrounded 54.61 cm³). **Total volume standard** 878.3 → **834.6 cm³** (26 parts; unrounded 834.59 cm³), with watch holders 1121.8 → **889.2 cm³** (unrounded 889.20 cm³). All **30 tests** and variants (`wall = 3/4`, `plate_t = 2/5`, `wall_style = honeycomb_skin/solid`, `n_slots = 8, watch_row = 9`) pass, as does OpenSCAD 2021.01; STL and 3MF checks (single-shell, no open/non-manifold edges, no back-face warning) pass. New test `rack_hex`; every test has a declared expectation, the runner prints `COVERAGE: 30/30 tests passed (100.0%)` and exits nonzero on failure. CI (`.github/workflows/ci.yml`) runs the full unit tests and the 100 % coverage gate, Markdown/documentation checks (`tests/doccheck.ps1`), key variant tests, and builds the newest assets (20 STL, 12 3MF, 30 images) as workflow artifacts. **20 STL files**, **11 plates**, **12 3MF files** (combined project `smartphone-organizer_v6.6.3mf`), 30 images. |
| v6.5 | **Closed tenon pockets on all walls:** As previously only on the PSU walls, now all seven walls have closed pockets at their top edge for the tenons of the wall or rack plate above. The tenons of all walls are `deck_tenon_w` wide (default 3 mm; `max(1,2; min(3; wall − 1,6))`) and centred in the wall thickness, the pockets `deck_pocket_w` wide (3.1 mm) and also centred (with `wall = 5`, 0.95 mm of wall per side; with `wall = 3`, 0.75 mm); the plate holes and the eight blind pockets of the base plate are also only 3.1 mm wide and centred. The rack plate keeps its narrow tenons. The walls remain closed on the outer and inner faces (open only at the top). Volumes: base plate 117.4 → **118.5 cm³**, plate 49.8 → **50.4 cm³**, box rear wall 60.6 → **60.5 cm³**, box side walls 49.0 → **48.9 cm³** each, PSU walls front/rear 34.2 → **34.0 cm³**, left 23.9 → **23.7 cm³**, right (cable) 23.5 → **23.2 cm³**; standard 877.8 → **878.3 cm³** (unrounded 878.26 cm³), with watch holders 1121.3 → **1121.8 cm³** (unrounded 1121.79 cm³). Test `pocket_closed` now checks all six wall types on both wall faces (0.1 cm³); all **29 tests** and variants (`wall = 3/4`, `plate_t = 2/5`, `wall_style = honeycomb_skin/solid`, `n_slots = 8, watch_row = 9`) pass, as does OpenSCAD 2021.01. **20 STL files**, **11 plates**, **12 3MF files** (combined project `smartphone-organizer_v6.5.3mf`). |
| v6.4 | **Watch holders for closed bands – band around the column, puck at the front:** The three watch holders are now wrist-like columns (52 × 32 mm, corner radius 4 mm, circumference about 161 mm) around which the watch is placed from above with its **band closed**; the watch no longer needs to be opened. The charging adapter sits in a **U-shaped seat open at the front and top** in the front face (inserted from above, cable exits at the top); the watch lies **on its side** (12-6 horizontal) with its back on the puck, display facing forward. The column is tilted 5° to the rear (the puck points slightly upward and rests on the pocket floor); the flare leads from 10 × 12 to 52 × 32 mm at 21 mm height; `watch_h = 70` mm puck centre above the deck, column top 97 mm above the deck, print height 99.9 mm. The column is hollow inside (3.5 mm wall, chamber open at the top) and printable without supports. The previous parameters `watch_tilt` and `watch_cable` are removed. Volumes: watch holders Galaxy 30.7 → **81.2 cm³**, Withings 30.3 → **75.3 cm³**, Xplora 33.0 → **87.0 cm³** (together 93.9 → **243.5 cm³**, unrounded 243.53 cm³); total volume standard 877.8 cm³ (26 parts; unrounded 877.88 cm³), with watch holders 971.8 → **1121.3 cm³** (sum of rounded individual volumes; unrounded 1121.41 cm³). Tests `watch_fit`, `watch_cases`, `watch_rack`, `watch_foot` (0.6 cm³), `watch_fins`, `watch_side_by_side`, and `fin_free` adapted to the new geometry; all **29 tests** and variants (`n_slots = 8, watch_row = 9`, `wall = 3/4`, `plate_t = 2/5`, `wall_style = honeycomb_skin/solid`) pass. **20 STL files**, **11 plates** (plate 11: watch holders, 99.9 mm high), and **12 3MF files** (combined project `smartphone-organizer_v6.4.3mf`). |
| v6.3 | **Continuous grooves in the rack plate – fins and watch holders freely placeable:** The grooves of the upper groove layer are now **15 continuous narrow grooves** (5 columns × 3 grooves side by side, each 2.1 mm wide, 3 mm deep) that run **without interruption from front to back** (y = `rim_w` = 3 mm to y = `rack_d` − `rack_t`/2 = 157.4 mm). Matching this, fins and watch holders carry **3 continuous ribs** per column (2 mm wide, 12 mm long in y, 2.9 mm high; anchored in the foot plate with `fin_rib_embed = 0.2`, `fin_rib_inset = 0.02` clear of the end edges of the foot plate) and a foot plate 10 × 12 × 1.2 mm on the deck. Every fin and every watch holder can be plugged in along the grooves at any y position; the spacing between fins is freely selectable (friction fit `fit = 0.1`). The preview still shows fin and watch holder rows on the previous grid (`fyr(i)`), the watch holders in columns 1, 3, and 5. Volumes: rack plate 159.7 → **152.7 cm³** (7.0 cm³ lighter thanks to the continuous grooves; the honeycomb layer is solid under the five continuous groove strips with 1.5 mm each), fin 14.3 → **14.5 cm³**, rear fin 23.8 → **24.0 cm³**, watch holders 30.7/30.2/32.9 → **30.7/30.3/33.0 cm³** (together 93.9 cm³); total volume standard 883.4 → **877.8 cm³** (26 parts; unrounded 877.9 cm³), with watch holders 977.2 → **971.8 cm³** (unrounded 971.8 cm³). Rack depth, wall thicknesses, tenons, and pockets remain unchanged. New test `fin_free` (fin and watch holder 17.3 mm beside the first standard row in the continuous grooves, empty); all **29 tests** and variants (`n_slots = 8, watch_row = 9`, `wall = 3/4`, `plate_t = 2/5`, `wall_style = honeycomb_skin/solid`) pass. **20 STL files** (all single-shell, also exportable with OpenSCAD 2021.01), **11 plates**, and **12 3MF files** (combined project `smartphone-organizer_v6.3.3mf`). The rack plate is still printed flipped; the continuous 2.1 mm grooves are covered by the lower layer with long, straight bridges. |
| v6.2 | **Watch holders tilted 45°, groove grid on a two-layer rack plate, closed pockets, tighter cable holder:** The three watch holders are no longer upright – the round platform (Ø 50 mm) is **tilted 45° forward** (`watch_tilt = 45`), the platform centre remains 70 mm above the deck (`watch_h`, 70–90 mm), and the watch is readable while charging. The foot is now a column of the groove grid (3 ribs 2 × 2.9 mm + foot plate 10 × 12 × 1.2 mm); 45° flare 10 → 18 mm, column 18 × 18 mm, which ends at the 45° underside of the disk (solid, printable without supports, print height 89.8 mm, brim recommended). The Galaxy Watch 7 adapter (Samsung EP-OR900) is **round** (Ø 29.3 × 6.8 mm, pocket Ø 29.7 mm instead of a rounded square). Watch holder volumes 43.1/44.0/46.2 → **30.7/30.2/32.9 cm³** (together 93.8 instead of 133.3 cm³). **Rack plate two-layered:** bottom 3 mm **honeycomb layer** (full area inside the 10 mm border, solid 1.5 mm under groove fields and tenons; honeycomb open downward, closed upward by the groove layer), above it 3 mm **groove layer** – total thickness **6 mm** (print height with tenons 9 mm). Instead of 5 square feet/slots per fin, now **5 columns × 3 narrow grooves one behind the other** (grooves 10.1 × 2.1 mm, 3 mm deep, spacing 1.5 mm; ribs 10 × 2 mm, 2.9 mm high, foot plate 10 × 12 × 1.2 mm on the deck). Rack depth 155.4 → **160.4 mm** (12 mm foot strip + `rack_t/2`; 15.4 mm beyond the footprint; fin blades still end at 148.3 mm). Volumes: rack plate 82.7 → **159.7 cm³**, rear fin 23.7 → **23.8 cm³**, PSU walls front/rear 34.1 → 34.2, left 23.8 → 23.9, right (cable) 23.3 → 23.5 cm³; total volume standard 805.8 → **883.4 cm³** (unrounded 883.7; 26 parts), with watch holders **977.2 cm³** (unrounded 977.5). **Closed pockets:** the eight tenons of the rack plate are now only **3 mm wide** (`deck_tenon_w = max(1,2; min(3; wall − 1,6))`); the four PSU walls have **closed pockets** at the top edge (10.1 × 3.1 × 3.3 mm, centred in the wall thickness; with `wall = 5`, 0.95 mm of wall per side), which surround the tenons on all four sides (open only at the top) – new test `pocket_closed`, `engage_rack` 0.7 cm³. **Cable holder:** `holder_d` 4.6 → **4.4 mm** (opening 4.0 mm, outer Ø 6.8 mm; `holder_pad` 88.5 instead of 90.2 mm³). Rack plate still printed flipped (grooves on the bed at the bottom, 2.1 mm bridges on the honeycomb layer); the 45° tilted watch platform projects horizontally to about 177 mm in the rearmost row (about 17 mm beyond the rack plate); height with watches approx. 255 mm. **20 STL files**, **11 plates** (plate 8: rack plate 9 mm high; plates 9/10: fins 12 mm high; plate 11: watch holders 89.8 mm high), and **12 3MF files** (combined project `smartphone-organizer_v6.2.3mf`). Tests `watch_fit`, `watch_cases`, `watch_rack`, `watch_foot` (0.5 cm³), `watch_fins` (tilted against all other fins), `watch_side_by_side` adapted to the new geometry; all **28 tests** and variants (`n_slots = 8, watch_row = 9`, `wall = 3/4`, `plate_t = 2/5`, `wall_style = honeycomb_skin/solid`) pass. |
| v6.1 | **Three optional watch holders with charging-adapter seats:** one printed part each for Galaxy Watch 7 BT (`watch_galaxy`, Samsung EP-OR900, pocket 29.7 × 29.7 × 6.4 mm), Withings ScanWatch (`watch_withings`, round puck Ø 35, pocket Ø 35.4 × 9.1 mm), and Xplora Kidzi (`watch_xplora`, magnetic pogo charging cable, pocket 10.4 × 20.4 × 4.1 mm – plug dimensions not public, therefore generous). Each holder has **one square foot** 10 × 10 × 3 mm like a fin foot and plugs into one of the five slots of a fin row; three holders stand in slots 1, 3, and 5 (spacing 70 mm) instead of the fin. Round platform Ø 50 mm, `watch_h = 70` mm above the plate (range 70–90 mm), solid, printable upright without supports (45° flare 10 → 18 mm, column, 45° cone; brim recommended). The charging adapter is inserted from above, stands `watch_proud = 0.4` mm proud of the platform, and stays in the holder; the charging cable exits to the rear through an open slot and is clamped in the neck to `watch_cable` − 0.1 mm (default 3.4 mm). New parameters `watch_h`, `watch_fit` (0.4), `watch_cable` (3.5), `watch_row` (0 = not installed; 1 … `n_slots`+1); `assert` requires two empty slots before and two behind (`slot = "none"`) as well as enough space between the slots; example `n_slots = 8`, `watch_row = 9` (slots 7–8 empty, standard slots 1–6 remain). **Rack plate lengthened:** It is now 155.4 instead of 148.3 mm deep so that the 10 mm deep foot of the rearmost fin (and of the watch holder) rests completely on the plate (10.4 instead of 3.3 mm beyond the footprint). Rack plate 79.3 → **82.7 cm³**, total volume standard 802.4 → **805.8 cm³** (26 parts; optionally three watch holders with 43.1 + 44.0 + 46.2 = **133.3 cm³**, together 939.1 cm³). **20 STL files**, **11 plates** (plate 11: three watch holders, 73 mm high), and **12 3MF files** (combined project `smartphone-organizer_v6.1.3mf`). New tests `watch_fit`, `watch_cases`, `watch_rack`, `watch_foot` (0.9 cm³ feet in the plate), `watch_fins` (against all other fins including the tall tablet fin), and `watch_side_by_side`; all 27 tests and variants (`n_slots = 8, watch_row = 9`, `base_w = 250`, front/middle row) pass, as do STL and 3MF checks and OpenSCAD 2021.01. New images `v6_watches`, `v6_watch_rack`; print the watch holders with brim. |
| v6.0.1 | **Square fin feet and slots:** Instead of one continuous 150 mm foot, each fin now has **five square feet** (each 10 × 10 mm, 3 mm high = plate thickness, spacing 25 mm), and the rack plate has **five square through slots** per fin (10.1 × 10.1 mm). The webs between the slots and the blade ends (8 mm each) carry the blade on the plate; the slot walls keep the feet straight. This also affects the tall rear tablet fin (`fin_rear`). Volumes: rack plate 60.4 → 79.3 cm³, fin 17.3 → 14.3 cm³, rear fin 26.7 → 23.7 cm³, total volume 804.4 → **802.4 cm³**. Tests `fins` and `engage_fin` and variants `base_w = 160`/`250` pass. |
| v6.0 | **New plug-in system – tenons at the bottom, pockets at the top, plates with holes:** All seven walls now have their tenons at the **bottom edge** (10 mm long, 6 mm high = 3 mm plate + 3 mm engagement depth, full wall thickness, chamfered 1 mm) and their pockets at the **top edge** (3.3 mm deep, continuous). The plates are smooth sheets without grooves, tenons, or corner blocks: the **plate** (cover of the drawer level, floor of the PSU compartment) has **eight through holes** (10.1 × 5.3 mm) through which the tenons of the walls below reach into the pockets of the walls above; the **base plate** (lowest plate of the stack, now 7 mm thick) has **no tenons, only eight blind pockets** (6.3 mm deep) for the tenons of the drawer box; the **rack plate** (always at the top) has **eight tenons on the underside** (3 mm high) for the pockets of the PSU walls. Guide grooves, dovetail tongues (v5.3), and corner blocks are removed. The joints hold as a **friction fit** with 0.1 mm clearance per side (new parameter `fit_tenon`, default 0.1); the levels can be separated without tools. Print orientation: All walls lie flat on the bed with the tenons at the bottom edge (wall body of the drawer walls 97 mm plus 6 mm tenons, print height 103 mm); with `honeycomb_skin`, the parts without an overhanging structure on the inside face (plates, drawer bottom and side walls, PSU walls left/right, box side walls without rail) are flipped so that the skin lies on the print bed; the base plate is never flipped and the rack plate always is (tenons up). **PSU box:** Inside height of the PSU compartment 40 → 45 mm (`psu_h_inner`, PSU level 43 → 48 mm); all four PSU walls therefore carry **three honeycomb rows** (print height 51 mm). **Cable holes smaller, centred in the honeycomb pattern:** USB holes 11 × 21 → **14 × 8 mm** (only the USB-C plug has to pass), mains cable hole (C7) 18 × 22 → **21 × 11 mm**; the cable wall is a normal flat honeycomb wall like the left one; the holes lie **horizontally and centred** (22.5 mm above the plate) and have a **2 mm wide solid frame** (a slot enlarged by 2 mm lies over the full honeycomb pattern and covers the webs), so that each oval opening remains clearly visible (`psu_h_inner` 40–120 mm). Volumes: base plate 47.2 → 117.4 cm³, plate 46.0 → 49.8 cm³, rack plate 69.4 → 60.4 cm³, box rear wall 57.8 → 60.6 cm³, box side walls 49.8 → 49.0 cm³ each, PSU wall front/rear 33.6 → 34.1 cm³ each, left 23.2 → 23.8 cm³, right 17.9 → 23.3 cm³, front panel 58.9 → 59.0 cm³, drawer side walls 21.4 → 21.5 cm³ each, drawer rear wall 28.3 → 28.4 cm³; fins unchanged. Total volume 730.7 → **804.4 cm³**. **More honeycomb in rack plate and box side walls:** The rack plate has equal numbers of cells to the left and right of the fin slots (3 columns each; the right strip is generated as the mirror image of the left and is identical to it). The two side walls of the drawer box carry **11 instead of 10 honeycomb rows**: their honeycomb field reaches to 5 mm below the top edge, the top row lies 85.3 mm above the bottom edge (11.7 mm border below the wall top edge); rail, stop block, and the pockets at the top edge remain excluded. **Plug-in clearance `fit` 0.2 → 0.1 mm** for fin feet, drawer joints, and roller hubs (fins therefore sit with less play in the slots; the tenon joints have their own value `fit_tenon`). 17 STL files, 26 parts, and 10 plates unchanged (plate 1: base plate, plate 6: plate, plate 8: rack plate with tenons). The `anchor_*` tests are replaced by `engage_base`, `engage_stack`, and `engage_rack` (tenon volume in the part below: 1.8 or 1.2 cm³ each); all collision tests and variants pass. New exploded and section images (stack, base plate, rear wall, plate, rack) in the manual. Created and checked with OpenSCAD 2026.11 (Manifold backend; STL export per part with CGAL or Manifold), still compatible with OpenSCAD 2021.01. |
| v5.3 | **Drawer box anchored in the base plate:** New printed part "base plate with tenons" (`base_plate`, lowest plate of the stack) with two tenons (10 × 5.3 × 4 mm above the groove floor, chamfered 1 mm at the top) in the rear groove for the pockets of the rear wall and two guide grooves with dovetail profile (45° flanks, opening 1.8 mm, 1.1 mm deep, 0.9 mm of plate bottom remaining) under the bottom of the side grooves. The side walls of the box (`wall_side`/`wall_side_r`) have a dovetail tongue at the bottom edge (1 mm high, web 1.6 mm, foot 3.6 mm wide, 133.5 mm long, interrupted at the pockets), which is pushed from the front into the guide groove; the lips of the groove grip over the foot and secure against lifting – the whole station can be lifted by the side walls (previously the box only stood in the groove). The plate of the PSU compartment and the plates of further drawer levels remain plates without tenons (now also with guide grooves); the tenons of all walls are still only at the top. Base plate 46.7 → 47.2 cm³, plate 46.7 → 46.0 cm³, box side walls 49.5 → 49.8 cm³ each; total volume 730.4 → 730.7 cm³. 17 instead of 16 STL files (26 parts unchanged), plate 1 contains the base plate with tenons, plate 6 the plate of the PSU compartment. New tests `anchor_base`, `anchor_side`, and `anchor_upper` (side walls lifted 0.5 mm: 90.5 mm³ tongue behind the groove lips each) and `anchor_back` (rear wall only on the tenons, empty). New section images (whole stack, base plate, guide, rear wall, plate, rack, drawer) and stack order in the manual. |
| v5.2 | **Cable holders on top of the fins:** The printed-in cable holder of each fin now sits on top of the fin top edge (lengthwise along the fin, channel 12 mm long, channel bottom edge on the top edge, opening upward – the USB cable is inserted from above). A saddle in the blade plane connects the ring to the blade and runs as a nose 3 mm beyond the fin end face; at the front, the ring is flush with the fin front face and projects about 4 mm to the rear and about 6 mm above the top edge. Behind a tablet slot, the holder is calculated from the tilt of the tablet and offset to the rear (default 2.0 mm), so that the tablet keeps about 1 mm clearance (previously 3 mm with a fixed ring below the top edge). Fin 17.6 → 17.3 cm³ (169 × 48.8 × 10 mm instead of 169 × 43 × 10 mm), rear fin 27.7 → 26.7 cm³ (169 × 88.8 × 10 mm instead of 169 × 83 × 10 mm). **Drawer only plugged:** The bottom has a tongue at the front edge (2.8 mm in the front panel), the front panel an additional horizontal pocket at its bottom edge; the front panel pockets are 3 mm deep (previously 2.2 mm), the side walls therefore 0.8 mm longer. **Handle sharp-edged at the front panel:** The handle bar projects from the front panel face at full width with sharp edges; only the front and ends are rounded. **Open honeycomb as default:** `wall_style = "honeycomb_open"` – no 1-layer skin any more, the openings go through; less material (base plate 49.4 → 46.7 cm³, box rear wall 59.4 → 57.8 cm³, drawer walls about 0.8–1.1 cm³ lighter each). **Uniform print orientation:** Without skin, the parts are no longer flipped – all walls lie with tenons up and pockets at the bottom edge down (as in the assembly), the grooves of the plates and of the drawer bottom face upward (previously base plates, drawer bottom and side walls, and PSU walls left and right were flipped so that the skin lies on the print bed – that now happens only with `honeycomb_skin`). Total volume 743.1 → 730.4 cm³. Tests `holder_cable` (channel lengthwise, standard and tablet fin) and `holder_pad` (ring anchored in saddle/blade, 90 mm³) adapted; `devices` checks the tablet clearance. Quantities, print plates, and STL files unchanged (26 parts, 10 plates, 16 STL files). |
| v5.1 | **Cable holders lie lengthwise on the fin:** The printed-in cable holder of each fin is newly designed. Instead of an upright arm on the fin top edge with a vertical ring outside the end face, a flat C-shaped ring now lies lengthwise on the fin rear side (the side facing the device) at the right fin end: channel parallel to the fin length (12 mm long, inside diameter 4.6 mm with 1.2 mm wall), opening 4.2 mm toward the rear. The USB cable is inserted from the rear, comes from the right out of the PSU compartment, and drops in front of the fin down to the USB port. The ring projects 4.3 mm from the blade and 3 mm beyond the fin end face; a solid pad fills the honeycomb cells under the ring, with 1.4 mm remaining below the channel. All fins carry the holder at the same position (no deeper-seated holder on the tall fin behind the tablet slot any more); the holder starts 1 mm to the right of the smartphones and power banks, and the tablet keeps about 3 mm clearance there. During printing, the holder lies flat on the blade (opening upward) and needs no supports. Fin 17.9 → 17.6 cm³ (169 × 43 × 10 mm instead of 172 × 42.9 × 10 mm), rear fin 27.7 cm³ (169 × 83 × 10 mm instead of 172 × 82.9 × 10 mm); total volume 744.8 → 743.1 cm³. New test `holder_pad` (anchoring of the ring in the blade), `holder_cable` checks the channel in the longitudinal direction. Quantities, print plates, and STL files unchanged (26 parts, 10 plates, 16 STL files). |
| v5.0 | **Parametric for MakerWorld:** `organizer.scad` follows the rules of the MakerWorld "Parametric Model Maker" (Customizer sections with labels, dropdowns, and value ranges, part selection for STL download, assembly as preview). New parameters: `n_slots` + `slot_1`…`slot_8` (slots with device type), `drawer_h`, `psu_h_inner`, `n_usb`, `with_c7`, `wall_style` (solid / honeycomb with skin / honeycomb open, replaces `hex_cut`), `with_stop` (pull-out stop separate from rollers), `with_holder`, `holder_d`, `base_w`, `base_d`. Tall fin with deeper holder now behind every tablet slot; plausibility checks (`assert`) and bill of materials in the console. The default values produce model v4.5 unchanged (26 parts, 744.8 cm³, 10 plates). **Right side walls as separate printed parts:** The right side walls of the drawer box and drawer are mirror images of the left in the assembly (tenons, stop block, rail, or forks are not symmetric to the wall centre) – a merely rotated second copy of the left part would not fit into the pockets of the plate. Therefore there is one left and one right part each (`wall_side`/`wall_side_r`, `drawer_side`/`drawer_side_r`, same print orientation, skin inside); plates 3 and 5 each contain the right mirror image instead of a second left wall (16 STL files). **Honeycomb skin on the print bed:** The parts without an overhanging structure on the inside face (base plates, drawer bottom, drawer side walls, PSU walls left/right) are flipped for printing so that the skin is the first layer on the print bed; assembly, dimensions, and volumes remain unchanged (only the print orientation of these parts changes). Check scripts include the model and test variants (`run_tests.ps1 -Variant`); checked are 2–8 slots with tablet slot at any position, two drawer levels, other drawer and PSU heights, without rollers/stop/holder, solid and open honeycomb, and a wider box. **Combined project as print profile:** `make_3mf.ps1` additionally creates `plates/smartphone-organizer_v6.0.3mf` – all plates in one Bambu Studio project file with stored profile IDs (P1S 0.4, 0.20 mm Standard, PLA Basic). Open in Bambu Studio, slice all plates, save, upload to MakerWorld as print profile. Each plate file now also carries these printer settings (otherwise Bambu Studio loads only the geometry); plate names no longer contain characters not allowed in Bambu Studio (`/` replaced by "Part 1/2"). |
| v4.5 | **Cable holders on the fins:** Each fin carries a printed-in cable holder at the top right (arm on the fin top edge, C-shaped ring outside the fin end face, opening to the right, inside diameter 4.6 mm, opening 4.2 mm, 12 mm long; `fin_holder_d` adjustable). The USB cable runs vertically through the ring to the device. On the rearmost fin, the holder sits 22 mm lower so that the tablet rests freely. No extra part (14 STL files, 26 parts, 10 plates); total volume 750.4 → 744.8 cm³. **Fin seat corrected:** Previously the fins stood 3 mm too high – the feet projected into the slots, and the devices penetrated the feet and fin top edges. Now the feet (3 mm high) sit in the slots of the rack plate; the slot is 150 mm long so that the blade ends rest on the plate with 8 mm each and the fin cannot fall through the continuous slot. New test `devices` (devices against fins including holder must be empty). |
| v4.4 | **Rollers, rails, pull-out stop:** The drawer runs on four loose rollers (Ø 12 mm) in printed-in forks under its side walls (hub in the fork hole, mushroom head holds the roller), is guided by rails on the inside faces of the box side walls, and can only be pulled out 45 mm (catch tabs on the bottom against stop blocks on the box walls). The drawer sits 12 mm higher, the front panel is 2 mm lower (94 mm) and has 2 mm clearance above the plate. New part "roller" ×4 (14 STL files, 26 parts); plates 4 and 5 of the drawer re-divided for this. `with_rollers = false` returns the sliding drawer of v4.3. |
| v4.3 | **Honeycomb also in the drawer:** Bottom, side, and rear walls now have hexagon honeycomb like all other parts (10 mm solid border protects groove, front-panel pocket, and notches; skin inside, so smooth bottom and smooth inside faces). Dimensions, rounded edges, and plug-in joints unchanged. Total volume 789.0 → 729.7 cm³. |
| v4.2 | **Rounded edges only on outside edges:** The seven walls are now completely sharp-edged (previously: all edges across the thickness rounded, corners in plan with 4 mm) – their top and bottom edges sit in the groove and plate above, the ends in the notches, and now rest flat there. The drawer bottom is also sharp, the rear of the front panel remains sharp (only the front is rounded), and of the drawer walls only the top edge is rounded. Plates, rack plate with corner blocks, and fins remain rounded as before. Dimensions and plug-in joints unchanged. |
| v4.1 | **Plate rim** (`rim_w = 3`): Every plate has a full-thickness rim on the outside, the groove lies inside it – no more thin web at the plate edge, the walls are held on both sides (corner blocks of the rack plate correspondingly larger, fins and drawer offset 3 mm to the rear). **Honeycomb skin** (`hex_skin = 0.2`): The honeycomb openings are closed on the inside with one layer (plates and walls at the top, front panel at the rear, fins at the rear) – the pattern remains visible from the outside, everything inside is smooth. Cable slots go through the skin as well. **Edge rounding** as a 12-sided shape with flat facets at top, bottom, and apex (exact dimensions, flat top/bottom surfaces) – fixes the false "Reversed faces detected" warning of Bambu Studio 2.9 (see below). |
| v4.0 | **Plug-in system:** Every wall, plate, fin, and drawer part is printed individually and flat (3–16 mm high) and only plugged together (groove, tenon, notches, fin slots) – no print takes longer than a few hours (v3.3: one-piece boxes with over a day of print time). Footprint 210 × 145 mm (previously 210 × 210), slots 20/20/20/20/20/25 mm (previously 30/30/40), PSU level 43 mm (inside height 40 mm, previously 50). Cable holes vertical in a row, PSU connection as C7 plug (18 × 22 mm instead of Schuko 44 × 26), a honeycomb row on the cable wall. All outer edges rounded (plates, walls, drawer parts, fins), handle on the front panel instead of a handle recess. Honeycomb cut in 2D (faster export). |
| v3.3 | Corner posts with pins and matching holes connect all levels positively. PSU box closed. (see `archive/`) |
| v3.2 | Each box has its own bottom; print orientation = installed orientation. |
| v3 | "Flat rack": flat stack instead of stair rack (v2). |
