/* =====================================================================
   Multi-Device Charging Station v6.6 - parametric slot-together system
   =====================================================================

   For smartphones, power banks and tablets in cases. Since v6.6 the
   lid (rack) is rotated by 90 degrees: the devices stand SIDE BY SIDE
   (slot 1 on the left, slot n_slots on the right). Each device stands on its
   long edge in the depth direction (y) and leans to the right against the fin
   next to it; longer devices protrude at the front/back. The fin blades
   run from front to back (y) and are shorter (fin_len = base_d -
   2*fin_y0 = 151 mm). The box footprint remains base_w x base_d
   (default 230 x 165 mm).

   PARAMETRIC (MakerWorld "Parametric Model Maker" / OpenSCAD
   Customizer): all adjustment parameters are in Customizer sections
   (block comments of the form [Name]), followed by the values calculated
   from them. The default values generate model v6.6 (2
   power banks, 3 smartphones 6", 1 tablet 10"); three optional
   watch holders with charging-adapter pocket are separate printed parts
   (watch_row = 0: not mounted). To print, select a part under "Output" and
   load it as STL; "Assembly" shows everything (preview only).

   Footprint: base_w x base_d mm. Stack from bottom to top:
      Drawer level  = base plate + 3 walls (open at the front) + drawer
      PSU level     = plate + 4 walls (closed); USB cable at the front,
                      mains cable (C7) at the back right
      Rack          = rack plate + (n_slots + 1) transverse fins

   Slot-together system: no printed part is larger than a plate or a
   wall. All walls, fins and drawer parts are printed individually and FLAT
   (only 3-5 mm high) and only plugged together - without screws,
   glue or pins.
      1. Wall -> plate: every wall stands with its bottom edge on the
         plate. Two narrow tenons (10 x 3 x 6 mm, centred in the
         wall thickness) on the bottom edge pass through the plate and 3 mm into
         the closed pockets on the top edge of the wall below.
         The tenons fit with little clearance (fit_tenon): the joint
         holds by friction but can be released again.
      2. Wall -> wall (corners): rebates at the ends of the front and
         back walls, in which the side walls sit.
      3. Plates: the base plate (lowest plate, 7 mm thick) has no
         tenons, only closed pockets for the tenons of the lowest
         walls. All plates above it (top of the drawer levels, bottom
         of the PSU compartment) have only through, narrow holes: the
         tenons of the walls above reach through them into the pockets of the
         walls below.
      4. Closed pockets on all walls: the pockets on the
         top edge of every wall (including the PSU walls) are only as wide
         as the narrow tenons and centred in the wall thickness; material
         remains on both wall faces (open only towards the top).
         PSU box -> rack plate: the rack plate (always at the very top)
         has eight narrow tenons on its underside (3 mm wide); they
         engage in the closed pockets on the top edge of the
         PSU walls.
      5. Fin -> rack plate (lid): the rack plate is two-layered -
         a honeycomb layer below, a groove layer above. It contains
         5 columns (side by side in the depth direction y), each column with 3 narrow
         grooves (2 mm wide) running continuously from left to right (x); the
         fins have matching narrow ribs with a foot plate on the
         deck and can be positioned freely along the grooves
         (spacing chosen freely).
      6. Drawer: front panel with pockets, side walls, back wall with
         rebates, bottom with tongue and groove (plugs into the front panel) -
         also only plugged together.
    Right walls: the right side walls of the drawer box and of the
    drawer are mirror images of the left ones in the assembly (same
    outer face, honeycomb skin inside, tenons on top) and therefore separate
    printed parts (wall_side_r, drawer_side_r) - not a second copy of the
    left part: tenons, stop block and forks are not symmetrical
    about the wall centre, a merely rotated part would not fit. The right
    PSU wall, in contrast, is the same smooth honeycomb part as the left
    one (psu_wall_side) and is rotated by 180 degrees in the assembly.

   Rollers, rails, pull-out stop (v4.4): the drawer stands on four
   loose rollers in forks on the side walls (with_rollers) and is
   therefore raised by roller_d. Rails on the box side walls
   guide it; catch tabs on the bottom hit stop blocks after stop_travel mm
   of travel (with_stop).

   Roundings (round_edges): only outer edges (plate rim,
   front panel front, upper edge of the drawer walls, fin top and end edges
   when no cable clamp is fitted); all edges in plugged joints remain sharp.
   The fin top edge under the cable clamp stays sharp (no edge fillet across
   the blade thickness), only the upper blade corners keep their fin_r
   rounding in the blade plane. 12-sided with flat
   facets top/bottom/at the apex (exact outer dimensions).

   Honeycomb (wall_style): hexagonal openings (hex_c / hex_t) in plates,
   walls, fins, front panel and drawer with hex_border mm solid border;
   the drawer divider carries a sealed honeycomb core between two 1-layer
   skins (thickness hex_skin on both faces). Solid remain groove, tenons,
   pockets, wall ends, fin feet and top edges, the cable clamps and the
   2-mm frame around each cable slot (the full honeycomb pattern remains).
   Default: "honeycomb_open" = open honeycomb (no skin; both sides
   show the open cells, nothing is printed over cells).
   Option "honeycomb_skin": skin (hex_skin mm) on one side.
   The drawer always gets a 1-layer inner skin (drawer_skin, thickness hex_skin)
   so its inside is sealed even with open honeycomb.

   Print orientation: every part lies with one face on the print bed. With
   "open honeycomb" the orientation does not matter (through openings). With
   "honeycomb with skin" the skin lies on the print bed if possible (first
   layer, no printing over open cells): for this, the
   plates (except the base plate), drawer bottom, drawer side walls, drawer back wall and the
   three PSU walls (front, back, sides) are flipped for printing (modules *_p); the
   front panel already lies with the skin at the bottom. The rack plate is always flipped,
   because its tenons point downwards in the installed position. They cannot be flipped:
   the base plate (pockets on top), back walls (blade rebate inside), fins
   (cable clamp) and box side walls with rail and stop block. The drawer back wall's
   rebate ends float 1.8 mm above the bed when flipped - it needs supports.

   Cables (v6.6): the USB-C slots (14 x 8 mm, one per slot, centred on the
   wall) sit in the FRONT PSU wall
   (psu_wall_front), the mains cable hole (C7, 21 x 11 mm) in the BACK
   PSU wall (psu_wall_back) on the right. Both walls carry the full
   honeycomb pattern; around each slot is a 2 mm wide solid frame
   (cable_frame) that covers the honeycomb webs. The side
   PSU walls are smooth (psu_wall_side, 2x the same part).

   Cable clamp (with_holder): each fin carries, in the installed position at the front of
   its top edge, a low C-ring that sits LENGTHWISE (channel
   parallel to the fin length y, 12 mm long, channel bottom = fin top edge)
   and is printed together with the fin; a saddle in the blade plane
   connects the ring to the blade and runs as a nose (fin_holder_nose
   mm) over the front fin end. The opening faces upwards: the cable
   is pressed from above into the slot, the lips snap over it.
   It comes from the front out of the PSU compartment (USB hole in
   psu_wall_front), runs lengthwise through the clamp and drops next to the
   clamp to the USB port of the device. The ring's left
   rounding is flush with the left blade side and is offset to the right per fin type by
   fin_holder_shift: thus it remains on the left at the back face of the device in the left slot
   and on the right passes the face of the device in the right slot
   (offset calculated from lean and slot width,
   see fin_holder_shift_std / fin_holder_shift_tab). All
   standard fins are identical (fin), only the fin behind a tablet slot
   is taller (fin_rear, fin_h_tab).

   Watch holders (watch_galaxy_stem / watch_galaxy_plate / watch_galaxy_tray,
   watch_withings_stem / watch_withings_plate / watch_withings_tray,
   watch_xplora_stem / watch_xplora_plate / watch_xplora_tray): one
   holder each for Galaxy Watch 7 BT (round charging adapter Samsung EP-OR900),
   Withings ScanWatch (round charging puck) and Xplora Kidzi (magnetic pogo
   charging cable). Each holder consists of three printed parts, all printable
   without supports: a stem with the groove foot, the slim round Ø10 mm honeycomb
   stem and a snap pin, a flat carrier disc (snap socket, snap pin, detent nubs),
   and a round adapter tray that snaps onto and rotates on the carrier around the
   platform normal (central snap pin with four flexible spring fingers + matching socket with lip
   and chamber, so the tray is held axially and cannot simply fall off). Four small
   tapered nubs on the carrier face engage matching conical dimples in the tray
   underside and set the tray every 90 degrees (0/90/180/270 degrees); between the
   detents the tray cams up over the nubs while the snap pin stays clear. The tray
   carries the adapter pocket and open cable slot, so the
   watch/charging adapter can be indexed in the inclined platform plane without
   changing the tilt: Galaxy at 0 degrees, ScanWatch and Kidzi rotated 90
   degrees by default so the watch bands lie top and bottom. The geometry
   corresponds to v6.3.0 and is rotated by
   90 degrees with the lid: each holder has ONE foot in the groove grid (one
   column with three continuous narrow ribs, like a fin foot) and
   plugs into one of the five columns; the three holders stand side by side in
   the depth direction y in columns 0, 2 and 4 (spacing
   62.5 mm at base_d = 165) instead of the fin. The grooves run continuously
   from left to right, so fin and watch-holder rows can be freely plugged
   along the grooves. Each holder has a slim round Ø10 mm stem with a sealed
   honeycomb interior (7 hex cells) and the platform centre offset toward the
   front (watch_stem_off = 12 mm); there is no flare because the stem diameter
   equals the foot width. The Ø50 mm
   platform floats almost freely above the deck and is tilted by watch_tilt =
   45 degrees so the display faces the front (tilted 45° up); the watch rests with its back
   on the charging adapter in a pocket of the rotating tray (adapter stands watch_proud mm
   proud, the charging cable exits through an open cable slot with
   clamp); the foot still has 3 ribs in the grooves. The base is printed upright
   on the foot (foot plate 10 x 12 mm), the tray flat with its underside on the
   print bed - no supports. Around the
   holder row two slots on the left and two on the right must remain empty
   (slot = "none"); example: n_slots = 8, watch_row = 9.

   Printing: every part is output in its print orientation (lying flat,
   underside on z = 0), no supports.
   ===================================================================== */

/* [Output] */
// Part to print. "Assembly" shows everything (preview only); to print, choose a part and download it as STL.
part = "assembly"; // [assembly:Assembly (preview), layout:All parts side by side (preview), rack_only:Rack (preview), psu_only:Power-supply box (preview), drawer_level_only:Drawer box (preview), drawer_exploded:Drawer (preview), base_plate:Base plate (lowest plate, pockets only), plate:Plate (top of the drawer levels, bottom of the PSU compartment), rack_plate:Rack plate (honeycomb + grooves, with tenons), wall_back:Back wall of drawer box, wall_side:Side wall of drawer box left, wall_side_r:Side wall of drawer box right (mirror image), psu_wall_front:PSU wall front with USB holes, psu_wall_back:PSU wall back with mains cable hole on the right, psu_wall_side:PSU wall left and right (1 each), fin:Fin standard, fin_rear:Fin behind tablet slot (tall), watch_galaxy_stem:Watch holder stem Galaxy Watch 7 (groove foot + honeycomb stem with snap pin), watch_galaxy_plate:Watch carrier disc Galaxy Watch 7 (Ø50, snap socket, snap pin), watch_galaxy_tray:Rotating adapter tray Galaxy Watch 7 (EP-OR900), watch_withings_stem:Watch holder stem Withings ScanWatch (groove foot + honeycomb stem with snap pin), watch_withings_plate:Watch carrier disc Withings ScanWatch (Ø50, snap socket, snap pin), watch_withings_tray:Rotating adapter tray Withings ScanWatch (charging puck), watch_xplora_stem:Watch holder stem Xplora Kidzi (groove foot + honeycomb stem with snap pin), watch_xplora_plate:Watch carrier disc Xplora Kidzi (Ø50, snap socket, snap pin), watch_xplora_tray:Rotating adapter tray Xplora Kidzi (magnetic charging cable), drawer_front:Drawer front panel, drawer_handle:Drawer handle (separate, plugged into the front panel), drawer_bottom:Drawer bottom, drawer_side:Drawer side wall left, drawer_side_r:Drawer side wall right (mirror image), drawer_back:Drawer back wall, drawer_lid:Drawer lid (open frame, pushed onto the wall tops), roller:Roller]
// Show devices in assembly
show_devices = true;

/* [Device holders] */
// Number of slots (1 to 8). Each slot has a fin on the left and right.
n_slots = 6; // [1:1:8]
// Slot 1 (leftmost)
slot_1 = "pbank"; // [none:empty, pbank:power bank, phone:smartphone, tablet:tablet]
// Slot 2
slot_2 = "pbank"; // [none:empty, pbank:power bank, phone:smartphone, tablet:tablet]
// Slot 3
slot_3 = "phone"; // [none:empty, pbank:power bank, phone:smartphone, tablet:tablet]
// Slot 4
slot_4 = "phone"; // [none:empty, pbank:power bank, phone:smartphone, tablet:tablet]
// Slot 5
slot_5 = "phone"; // [none:empty, pbank:power bank, phone:smartphone, tablet:tablet]
// Slot 6
slot_6 = "tablet"; // [none:empty, pbank:power bank, phone:smartphone, tablet:tablet]
// Slot 7
slot_7 = "none"; // [none:empty, pbank:power bank, phone:smartphone, tablet:tablet]
// Slot 8 (rightmost)
slot_8 = "none"; // [none:empty, pbank:power bank, phone:smartphone, tablet:tablet]

/* [Drawers] */
// Number of drawer levels (each level: base plate, 3 walls, drawer)
drawer_levels = 1; // [1:1:4]
// Height of one drawer level in mm (incl. base plate)
drawer_h = 100; // [60:5:160]
// Drawer on rollers (4 loose rollers in forks on the side walls); without rollers the
// drawer runs directly on the plate, still guided by the side rails and the pull-out stop
with_rollers = false;
// Pull-out stop (catch tabs on the drawer bottom, stop blocks and rails on the box walls)
with_stop = true;

/* [Power-supply compartment] */
// Inner height of the PSU compartment in mm (40: two honeycomb rows, from 45 three rows in all four walls)
psu_h_inner = 45; // [40:1:120]

/* [Cable openings] */
// Number of USB slots in the front PSU wall (usually as many as slots)
n_usb = 6; // [0:1:8]
// Hole for the mains cable (C7 connector)
with_c7 = true;

/* [Walls] */
// Style of plates, walls, fins, front panel and drawer
wall_style = "honeycomb_open"; // [honeycomb_open:open honeycomb, honeycomb_skin:honeycomb with skin, solid:solid]
// Honeycomb also in the base plates (otherwise closed plates)
hex_plate = true;

/* [Cable clamps] */
// Print the cable clamp (C-ring, sits lengthwise on top of the fin top edge, opening upwards) together with the fin
with_holder = true;
// Inner diameter of the cable clamps in mm (matching the cable, e.g. 4.4 for nylon-sheathed USB cables)
holder_d = 4.4; // [3:0.2:8]

/* [Watch holders] */
// Height of the watch platform above the rack plate in mm (fins are 40 or 80 mm high; the platform must reach above the 40-mm fins of neighbouring rows)
// Platform height above the deck top: high enough that the tilted Ø50 mm platform rim
// clears the cable-holder rings of neighbouring fins (the rim dips 25*sin(45°) below the
// platform centre; at 70 mm it grazed the ring of the fin next to a watch row)
watch_h = 75; // [70:5:90]
// Clearance in the charging-adapter pocket in mm (0.4 = 0.2 per side)
watch_fit = 0.4; // [0.2:0.1:1]
// Width of the cable in the open cable slot of the watch platform in mm
watch_cable = 4.4; // [2.5:0.05:5]
// Fin row in which the three watch holders sit instead of a fin (1 = left ... n_slots+1 = right; 0 = not mounted). Leave two slots empty on the left and right (slot = "none"); example: n_slots = 8, watch_row = 9 (slots 1-6 as default, 7-8 empty).
watch_row = 0; // [0:1:9]

/* [Box] */
// Width of the box in mm (at most 250: the base plate must fit the 256-mm print bed of the P1S/X1C)
base_w = 230; // [160:5:250]
// Depth of the box in mm (the fin blades get longer with depth; the devices stand side by side and protrude slightly at the front/back)
base_d = 165; // [145:5:220]

/* [Advanced] */
// Plug clearance for fin feet, drawer and rollers: slot/groove/pocket = part + clearance (0.1 = snug fit; increase for tight fit, decrease for loose fit)
fit = 0.1; // [0:0.05:0.6]
// Clearance for the tenons in pockets and plate holes (0.1 = snug fit, holds by friction; 0.2 = easy sliding; increase if too tight)
fit_tenon = 0.1; // [0:0.05:0.6]
// Wall thickness of the boxes
wall = 5; // [3:1:8]
// Plate rim: the rim is this wide solid at the outer edge of each plate (the tenon holes lie in it)
rim_w = 3; // [2:1:6]
// Plate thickness
plate_t = 3; // [2:0.5:5]
// Fin thickness
fin_t = 2.9; // [2:0.1:4]
// Height of the fins (without foot)
fin_h = 40; // [25:5:70]
// Height of the fins behind a tablet slot (without foot)
fin_h_tab = 80; // [50:5:120]
// Slot width smartphone and power bank
slot_ph = 20; // [15:1:40]
// Slot width tablet
slot_tab = 25; // [15:1:45]
// Rounding of outer edges (false = all edges sharp)
round_edges = true;
// Corner radius of plates and front panel in plan view
corner_r = 4; // [0:1:10]
// Honeycomb cell size (distance between opposite sides); 5.75 keeps the outer
// margins on the walls at least one long cell diagonal (2 * hex_c / sqrt(3))
// and centres the patterns in all wall areas without dropping edge cells
hex_c = 5.75; // [4:0.25:12]
// Web between honeycomb cells (= 4 perimeters of 0.42 mm)
hex_t = 1.7; // [0.8:0.1:3]
// Solid border around each honeycomb area
hex_border = 10; // [4:1:15]
// Thickness of the honeycomb skin on the inside (only with "honeycomb with skin"; one layer = 0.2)
hex_skin = 0.2; // [0.2:0.2:0.8]
// 1-layer inner skin for the drawer (side walls, back wall, bottom, front panel), independent of
// wall_style: the inside is sealed even with open honeycomb elsewhere. Thickness = hex_skin
// (0.2 = one layer); drawer_bottom and the side walls print with the skin on the bed, while the
// front panel and the back wall print with the outer face on the bed (honeycomb -> inner skin ->
// applied divider clamp strips on top, see print orientation). The divider always receives a
// 1-layer skin on both faces around its sealed honeycomb core (thickness hex_skin each).
drawer_skin = true; // [true, false]
// Smartphone incl. case: [length, height (standing upright), thickness]
phone = [146, 70, 11];
// Power bank incl. case: [length, height (standing upright), thickness]
pbank = [140, 70, 16];
// Tablet incl. case: [length, height (standing upright), thickness]
tablet = [250, 160, 8];

/* [Hidden] */
explode = 0;             // 1 = exploded view (preview)
cut_y   = 0;             // > 0 = section view: cut away everything in front of y = cut_y (preview)
// Which edges (across the thickness) are rounded: [y = 0, y = D, x = 0, x = L] in print orientation.
// Only edges that are OUTSIDE in the assembly are rounded; edges in
// plugged joints (wall top/bottom edges and ends, drawer internal parts) remain sharp.
no_round  = [false, false, false, false];   // walls, drawer bottom: all sharp
top_round = [false, true,  false, false];   // drawer walls: only the upper edge (rim of the open drawer)
$fn       = 48;

// ------------------------- Derived values --------------------------
// Test scripts set no_output = 1 before the include so that output does not run
// (`use` does not import variables, `include` does).
hex_cut  = wall_style != "solid";                        // solid variant = no honeycomb
skin_t   = wall_style == "honeycomb_skin" ? hex_skin : 0;   // honeycomb skin (0 = through openings)
// Drawer skin: global skin if set, otherwise the drawer's own 1-layer inner skin
drawer_skin_t = max(skin_t, drawer_skin ? hex_skin : 0);

slot_types = [slot_1, slot_2, slot_3, slot_4, slot_5, slot_6, slot_7, slot_8];
slot_dev   = [for (i = [0 : n_slots - 1]) slot_types[i]];                     // device per slot
// true if slot k (0-based) is empty or outside the box (for the space of the watch holders)
function slot_is_free(k) = k < 0 || k >= n_slots || slot_dev[k] == "none";
// Watch holder row r (1-based, fin i = r - 1): two slots on the left (i - 2, i - 1) and two on the right (i, i + 1)
// must be empty so that the round platform does not hit fins or devices anywhere (slot j 0-based: j = r-3 .. r).
function watch_slots_free(r) = len([for (j = [max(0, r - 3) : min(n_slots - 1, r)]) if (!slot_is_free(j)) 1]) == 0;
slots      = [for (d = slot_dev) d == "tablet" ? slot_tab : slot_ph];          // slot widths from left to right

// ----------------------------- Base dimensions -----------------------------
psu_h     = psu_h_inner + plate_t;    // height of the PSU level (incl. plate)

// --------------------------- Slot system v6 ---------------------------
// Principle: tenons below, pockets above. Each wall carries two narrow tenons on its BOTTOM EDGE
// (tenon_l x tenon_h, across the wall deck_tenon_w wide and
// centred in the wall thickness) and two CLOSED pockets on its TOP EDGE
// (notch_h deep, deck_pocket_w wide and centred in the wall thickness; material
// remains on both wall faces). The tenon of a wall reaches through the
// plate below it (plate_t) and grip mm into the pocket of the wall below; the
// plate holes and the pockets of the base plate are also only
// deck_pocket_w wide. The tenons of the rack plate engage directly in the
// pockets on the top edge of the PSU walls. The base plate has no
// tenons, only pockets. The joints hold by friction alone (clearance
// fit_tenon) - no positive locking against lifting, everything can be separated again.
chan_d      = 1;             // depth of the continuous groove in the drawer bottom
chan_slack  = 0.3;           // clearance between wall and groove of the drawer or rail and back wall
grip        = 3;             // engagement depth: how deep a tenon reaches into the pocket of the wall below
tenon_l     = 10;            // tenon length (along the wall)
tenon_h     = plate_t + grip;   // tenon height below the wall bottom edge: 6 (plate + engagement depth)
tenon_in    = 6;             // tenon distance from the wall end (behind the blade rebate)
notch_h     = grip + 0.3;    // pocket on the wall top edge: 3.3 mm
pocket_h    = plate_t + notch_h;     // pocket depth of the base plate: 6.3 (tenon end 0.3 mm above the pocket bottom)
base_t      = 7;             // thickness of the base plate (pocket bottom 0.7 mm)
// Closed pockets for all walls (v6.5, previously only on the PSU walls for the rack plate):
// The tenons of all walls and of the rack plate are narrower than the wall (deck_tenon_w) and centred in
// the wall thickness; the pockets on the top edge of every wall, the plate holes and the pockets of the
// base plate are deck_pocket_w wide. This leaves material on both wall faces.
deck_tenon_w  = max(1.2, min(3.0, wall - 1.6));   // tenon width across the wall: 3 at wall = 5 (pocket 3.1 -> 0.95 mm wall per side)
deck_pocket_w = deck_tenon_w + fit_tenon;         // width of the closed pocket and plate holes across the wall: 3.1

dw_h        = drawer_h - plate_t;                   // height of the drawer box walls: 97
pw_h        = psu_h_inner;                          // height of the PSU box walls: 45
yf_closed   = rim_w + wall / 2 + fit;             // side wall start in the closed box: 5.6
side_open   = base_d - 2 * rim_w - wall / 2 - fit; // side wall in the open box (starting at the rim at the front): 136.4
side_closed = base_d - 2 * yf_closed;             // side wall in the closed box: 133.6
// Tenon centres in box coordinates (x of the long walls, y of the side walls),
// symmetrical about the edge centre so that plate holes and pockets match
tp_long   = [rim_w + tenon_in + tenon_l / 2, base_w - rim_w - tenon_in - tenon_l / 2];   // front / back (box x)
tp_side   = [rim_w + tenon_in + tenon_l / 2, base_d - rim_w - tenon_in - tenon_l / 2];   // left / right (box y)
tp_long_o = [for (p = tp_long) p - rim_w];            // long walls (wall starts at box x = rim_w): 11 / 193
tp_side_o = [for (p = tp_side) p - rim_w];            // open box (wall starts at box y = rim_w): 11 / 128
tp_side_c = [for (p = tp_side) p - yf_closed];       // closed box (wall starts at yf_closed): 8.3 / 125.3

// ------------------------------- Rack (v6.6: lid rotated by 90 degrees, devices side by side) -------------------------------
// The lid is rotated by 90 degrees: the devices now stand SIDE BY SIDE (slot 1 left,
// slot n_slots right), each device stands on its long edge in the depth direction (y) and
// leans to the right against the fin next to it. The fin blades run from front to back (y) and
// are shorter (fin_len = base_d - 2*fin_y0); the devices protrude slightly at the front/back.
// The rack plate is two-layered as since v6.2: below the honeycomb layer (plate_t, honeycomb like the
// other plates, solid under the foot areas and tenons), above it the groove layer (tab_h = plate_t).
// The fin feet are narrow ribs (fin_tabs = 5 columns one above the other in the depth direction y, fin_ribs = 3 ribs
// per column). In the installed position the ribs run from left to right (x) and plug into 15 continuous
// narrow grooves that are cut only into the upper layer (groove bottom = honeycomb layer). The grooves
// run through across the full rack width without interruption: fins and watch holders can be
// positioned freely along the grooves, the spacing between them is freely selectable.
// The rack honeycomb: rack_hex_centers() / rack_hex_2d() place centred hex rows in every free band
// between the five groove columns (with the default 5.75 mm cells: 216 open cells in total; the end
// bands are too narrow), avoiding grooves, groove rims and tenons. The rings around the grooves
// (1.5 mm) and the tenons remain solid.
// The watch holders use the same groove grid: one column (3 ribs) per holder.
// The rack plate is now base_w x rack_d = base_w x base_d (box footprint, no overhang).
tab_h      = plate_t;         // height of the groove layer = height of the foot ribs
rack_t     = plate_t + tab_h; // total thickness of the rack plate: 6 (honeycomb layer + groove layer)
fin_h_std  = fin_h;           // height of the standard fins
fin_sh     = 8;               // bearing length: this is how far each blade end rests on the plate (the foot is correspondingly shorter)
fin_tabs   = 5;               // columns per fin (= 5 groups one above the other in the depth direction y)
fin_tab_l  = 10;              // width of a foot plate / column (longitudinal direction y)
fin_foot_d = 12;              // depth of the foot area (ribs run in x = print-orientation z)
fin_ribs   = 3;               // narrow ribs/grooves side by side per column (5 x 3 = 15 continuous grooves)
fin_rib_w  = 2;               // width of a narrow rib/groove (y)
fin_rib_gap = (fin_tab_l - fin_ribs * fin_rib_w) / (fin_ribs + 1);               // border/web between the ribs: 1.0
function fin_rib_x(j) = fin_rib_gap + j * (fin_rib_w + fin_rib_gap);             // start of the j-th rib in the column: 1 / 4 / 7
fin_flange_t = 1.2;           // foot plate on the rack plate (connects the ribs to the blade/stem; 3 perimeters)
fin_overlap  = 0.02;          // overlap of the foot plate with blade/flare (one closed shell; support +0.02)
fin_rib_embed = 0.2;          // ribs extend this far into the foot plate (full fusion, one shell)
fin_rib_inset = 0.02;         // ribs end this far before the end edges of the foot plate (no coplanar faces)
fin_foot_h = tab_h - fit;     // height of the foot ribs (fit clearance at the bottom to the groove bottom)
fin_base_h = fin_foot_h + fin_flange_t;   // height of the foot plate top surface in the printed part (blade/stem start here)
fin_r      = 6;               // radius of the rounded upper corners of the fins (side profile)
fin_er     = fin_t / 2;       // edge radius of fins without cable clamp (top edge, end edges), max. fin_t/2; 0 = sharp
fin_y0     = 7;               // rim front/back: fin blade starts at y = 7 and ends at base_d - 7
fin_len    = base_d - 2 * fin_y0;   // length of the fin blade in the depth direction (151 at base_d = 165)
fin_foot_l = fin_len - 2 * fin_sh;                               // length of the foot area (centre of the foot): 115
fin_tab_gap = (fin_foot_l - fin_tabs * fin_tab_l) / (fin_tabs - 1);   // spacing between the columns: 16.25
function fin_tab_x(k) = fin_sh + k * (fin_tab_l + fin_tab_gap);       // start of the k-th column in print-orientation x
// Honeycomb area of the fin blades: full height [0, h - hex_t] (cells always stay
// hex_t away from the bottom and top edges), so one more row fits than with the
// former 5 mm foot / 3 mm cap margins.

// Slot widths: the slots now lie side by side in x; slot i (0-based) between fin i (left) and fin i+1 (right)
function fy(i) = i <= 0 ? 0 : fy(i - 1) + fin_t + slots[i - 1];
// Standard grid centred on the rack width: first fin at rack_x0, last foot strip ends at rack_x0 + fy(n_slots) + fin_foot_d
rack_x0 = (base_w - (fy(n_slots) + fin_foot_d)) / 2;
function fx(i) = rack_x0 + fy(i);   // left edge (blade start) of the i-th fin on the rack plate
// Rack depth = box depth (no overhang any more; the rack plate is flush with the footprint)
rack_d = base_d;

// --------------------- Devices (incl. case) -------------------------
// [ length (Y, depth), height (Z, standing upright), thickness (X) ]
function dev_dims(name) =
  name == "phone"  ? phone  :
  name == "pbank"  ? pbank  :
  name == "tablet" ? tablet :
                     [0, 0, 0];

// Fin i is to the left of slot i (i = 0: leftmost fin, i = n_slots: rightmost fin). To the left of a tablet slot
// (i.e. the fin behind the tablet in the x direction) the fin is tall (fin_h_tab), because the tablet is taller than the fins.
function fin_is_tab(i) = i > 0 && slot_dev[min(i, n_slots) - 1] == "tablet";
// All fins are identical (clamp in the installed position at the front top of the end face); only the height differs.
function fin_h_i(i)  = fin_is_tab(i) ? fin_h_tab : fin_h;

// ------------------------------ Cables (v6.6: USB front, mains cable back right) --------------------------------
// The USB-C slots (14 x 8 mm) sit in the FRONT PSU wall (psu_wall_front), one per slot,
// evenly distributed horizontally and centred on the wall (vertically at pw_h / 2). The mains cable hole
// (C7, 21 x 11 mm) sits in the BACK PSU wall (psu_wall_back) on the right. Both walls are normal
// honeycomb walls (full area, border hex_border); around each slot is a 2 mm wide solid frame
// (cable_frame, see wall slot_frame) that covers the honeycomb webs - the oval opening remains clearly visible.
// Slots [width along the wall, height] - large enough for the connector:
// USB-C: connector housing up to approx. 11 x 6 mm fits lying flat through 14 x 8 mm;
// Mains cable (C7 connector, "figure-8" coupler): 21 x 11 mm.
usb_slot = [14, 8];
c7_slot  = [21, 11];
cable_frame = 2;
cable_wall_l = base_w - 2 * rim_w;                    // length of the front/back PSU wall: 204
cable_x0 = wall + fit + cable_frame;                  // usable area in wall coordinates (behind the rebate)
cable_x1 = cable_wall_l - wall - fit - cable_frame;
// USB centres (wall coordinates, x = 0 .. cable_wall_l): evenly distributed and centred on the wall
function usb_slot_list() =
  let (n = n_usb, g = (cable_x1 - cable_x0 - n * usb_slot[0]) / (n + 1))
    [for (k = [0 : n - 1]) [cable_x0 + g + usb_slot[0] / 2 + k * (usb_slot[0] + g), pw_h / 2, usb_slot[0], usb_slot[1]]];
// Mains cable hole (C7) on the right of the back wall (wall coordinates, x = 0 .. cable_wall_l)
c7_margin = 24;
c7_x_local = cable_wall_l - c7_margin;
function c7_slot_list() = with_c7 ? [[c7_x_local, pw_h / 2, c7_slot[0], c7_slot[1]]] : [];

// ---------------------- Rollers, rails, pull-out stop (v4.4) ----------------------
// With rollers (with_rollers) the drawer stands on four rollers: each
// side wall carries two forks at the bottom (printed in one piece, in the wall plane) with
// a hole in which the hub of the roller runs. The roller is inserted from the inside
// through the fork hole; the mushroom head at the hub end snaps behind the
// fork and holds it. The drawer therefore stands "lift" higher, the
// front panel remains panel_gap clearance above the plate. Rails on the
// inner faces of the box side walls guide it (with rollers or with
// pull-out stop), and a catch tab at each rear corner of the
// drawer bottom hits a stop block on the box wall after stop_travel mm of
// travel (with_stop).
roller_d      = 12;                // roller diameter
roller_t      = 2.5;               // thickness of the roller disc
roller_gap    = 0.5;               // clearance between disc and fork
hub_d         = 3.3;               // hub outer (runs in the fork hole fork_hole)
hub_bore      = 1.7;               // hub inner (thin wall that stretches over the mushroom head)
hub_len       = 4.5;               // hub length from the disc: 3 mm fork + 0.5 clearance + 1 mm mushroom head
cap_d         = 4.0;               // mushroom head at the hub end (holds the roller behind the fork)
cap_h         = 0.5;               //   height
cap_ch        = 0.5;               //   chamfer at the bottom (lead-in, 45 degrees)
fork_hole     = 3.5;               // hole in the fork
fork_w        = 14;                // fork width (depth direction)
fork_drop     = 13;                // fork height below the side wall bottom edge (1 mm above the plate)
roller_y      = [56, 116];        // roller centres (depth direction) in drawer coordinates
lift          = with_rollers ? roller_d : 0;   // lift of the drawer by the rollers
panel_gap     = 2;                 // clearance between front panel bottom edge and plate top
rail_w        = 2.7;               // rail thickness (from the wall inner face; 0.3 mm clearance to the drawer)
rail_h        = 3;                 // rail height
with_rails    = with_rollers || with_stop;     // rails guide the drawer (rollers or stop)
rail_z        = drawer_h - 40;     // rail bottom edge, station z (plate bottom edge = 0)
stop_travel   = 45;                // travel to the stop
stop_len      = 8;                 // length of the stop block (depth direction)
stop_h        = 8;                 // height of the stop block
catch_w       = 2;                 // catch tab on the bottom: width beyond the outer edge
catch_len     = 6;                 //   length (depth direction)

// ------------------------------ Fin cable clamp (v6.6: at the front of the fin, cables come from the front wall) ------------------------------
// In the installed position, each fin carries a small cable clamp at the FRONT end on top of its top edge,
// sitting LENGTHWISE: a low C-ring whose channel runs parallel to the fin length (y, fin_holder_len
// mm long), the channel bottom lies fin_holder_lift mm above the fin top edge (0 = the cable lies
// on the fin). In print orientation (fin lies flat, blade length = print-orientation x, blade height = y, blade thickness
// = z) the ring stands with its underside on the print bed, the slot points vertically upwards -
// no overhanging material, no supports. A saddle in the blade plane (print orientation z = 0..fin_t)
// fills the honeycomb cells under the ring, connects the ring to the blade and runs along as a nose (up to
// fin_holder_nose mm beyond the blade end) under the ring. In the installed position the opening faces
// upwards: the cable is pressed from above into the slot (fin_holder_neck), the lips snap over
// it. It comes from the front out of the PSU compartment (USB hole in psu_wall_front), runs lengthwise through
// the clamp and drops next to the clamp to the USB port of the device.
// The clamp sits at the front fin end (nose fin_holder_nose mm beyond the blade). In the new arrangement
// side by side, the device in the slot LEFT of the fin leans against the fin top edge and protrudes above it to the
// right; the device in the slot RIGHT stands with its left face close beside the fin top edge.
// The ring is therefore offset to the right per fin type by fin_holder_shift (in print orientation +z):
// on the left passing the device back face (minimum offset, fin_holder_shift_min_dev) and on the right still
// within the clear width of the right slot (maximum offset, fin_holder_shift_max_dev).
// This only works because all devices are centred in the depth direction y and the clamp is at the front:
// even the longest device (tablet) covers the clamp area (y = fin_y0 - nose .. + length).
fin_holder_d     = holder_d;                                   // inner diameter of the cable ring (nylon-sheathed USB cables: approx. 4 mm)
fin_holder_wall  = 0.9;                                        // wall thickness of the ring (narrower than v6.3 so that the ring fits into the narrow slots side by side)
fin_holder_len   = 12;                                         // length of the clamp along the fin (cable direction)
fin_holder_neck  = fin_holder_d - 0.4;                         // slot width between the lips (cable snaps in from the side)
fin_holder_lift  = 0;                                         // clearance between fin top edge and channel bottom (0 = cable lies on the fin)
fin_holder_clr   = 1.0;                                       // no longer used (offset comes from fin_holder_shift_min_dev / _max_dev)
fin_holder_nose  = 3;                                         // clamp protrudes this far beyond the fin end at the front (space requirement in the layout)
function fin_holder_xc0()     = -fin_holder_nose;                              // clamp start in print orientation (blade starts at x = 0)
function fin_holder_ro()      = fin_holder_d / 2 + fin_holder_wall;             // outer radius of the ring
function fin_holder_yc(h)     = fin_base_h + h + fin_holder_lift + fin_holder_d / 2; // ring centre (height) in print orientation
function fin_holder_zc(shift) = fin_holder_ro() + shift;                        // ring centre (thickness) in print orientation: frontmost rounding flush with the blade front
function fin_holder_protr()   = 2 * fin_holder_ro() - fin_t;                    // how far the clamp protrudes to the right from the blade (without offset)
function fin_holder_top()     = fin_holder_d + fin_holder_wall;                // how far the clamp protrudes above the fin top edge
// Offset to the right (new arrangement: devices side by side, clamp at the front of the fin):
// The device in the slot LEFT of the fin (d = [length y, height, thickness x], slot width w, fin height hf) leans
// against the fin top edge (lean angle th = lean(w, hf, d[2])) and protrudes above it to the right over the fin.
// Its left face lies at a distance (height above the fin top edge)*tan(th) to the left of the top edge.
// The ring (centre at zc = ro + shift, left point at zc - ro) must pass on the left of it, so
//   shift >= ri*tan(th) + ro*(1/cos(th) - 1)   (ring on the left at the deepest point of the device back face).
// The device in the slot RIGHT (slot width w, fin height hfr of the fin behind it, height hfi of this fin)
// starts to the right of the fin at fin_t + w - T/cos(th) + (hfi - hfr)*tan(th) (bottom left, depending on height);
// the ring must not reach it, so
//   shift <= fin_t + w - T/cos(th) + (hfi - hfr)*tan(th) + ri*tan(th) - ro*(1/cos(th) + 1).
// Between the two limits a fixed offset is chosen per fin type (standard fin or tall fin),
// so that all fins can be built as the same two printed parts (fin / fin_rear). The offset
// depends only on the device dimensions and slot widths, not on the actual slot assignment
// (whose devices are never wider than the standard slots).
function fin_holder_shift_min_dev(d, w, hf) =
  let (th = lean(w, hf, d[2]))
    (fin_holder_d / 2) * tan(th) + fin_holder_ro() * (1 / cos(th) - 1);
function fin_holder_shift_max_dev(d, w, hf, hfi, hfr) =
  let (th = lean(w, hf, d[2]))
    fin_t + w - d[2] / cos(th) + (hfi - hfr) * tan(th) + (fin_holder_d / 2) * tan(th)
      - fin_holder_ro() * (1 / cos(th) + 1);
function fin_holder_shift_pick(req, allow) =
  allow > req ? req + min(0.25, (allow - req) / 2) : req;
function fin_holder_shift_std() =
  let (req = max([for (d = [phone, pbank]) fin_holder_shift_min_dev(d, slot_ph, fin_h)]),
       allow = min([fin_holder_shift_max_dev(phone, slot_ph, fin_h, fin_h, fin_h),
                    fin_holder_shift_max_dev(pbank, slot_ph, fin_h, fin_h, fin_h),
                    fin_holder_shift_max_dev(tablet, slot_tab, fin_h_tab, fin_h, fin_h_tab)]))
    fin_holder_shift_pick(req, allow);
function fin_holder_shift_tab() =
  let (req = fin_holder_shift_min_dev(tablet, slot_tab, fin_h_tab),
       allow = min([fin_holder_shift_max_dev(phone, slot_ph, fin_h, fin_h_tab, fin_h),
                    fin_holder_shift_max_dev(pbank, slot_ph, fin_h, fin_h_tab, fin_h),
                    fin_holder_shift_max_dev(tablet, slot_tab, fin_h_tab, fin_h_tab, fin_h_tab)]))
    fin_holder_shift_pick(req, allow);
function fin_holder_shift(i) = fin_is_tab(i) ? fin_holder_shift_tab() : fin_holder_shift_std();

// ------------------------------ Watch holders (v6.3 geometry, rotated by 90 degrees with the lid) ------------------------------
// Three watch holders, each with ONE foot in the groove grid of the rack plate: one column (10 mm wide)
// with three narrow, continuous ribs side by side (like a fin foot, but only one
// column). They plug into three of the five columns (instead of the fin), side by side in the
// depth direction y in columns 0, 2 and 4 (spacing 62.5 mm at base_d = 165); their position in the
// fin-row direction (x) is freely selectable along the continuous grooves, as with the fins.
// At the top each holder carries a round platform (watch_plat_d) tilted by watch_tilt = 45 degrees;
// because of the lid rotation its upper face points to the front (tilted 45° up): the display faces the front
// and is tilted 45° up, so it can be read while charging. The platform is split into a fixed carrier
// disc (fused to the stem) and a separate rotating adapter tray: a central snap pin on the carrier
// (four flexible spring fingers with barbs) snaps through a narrow lip into a chamber in the tray
// underside, so the tray is held axially (it clicks on and cannot simply fall off) and can be turned in
// the inclined platform plane around its normal while the tilt stays forward/up. Four tapered nubs on
// the carrier face (watch_detent_n, on watch_detent_ring_r, 45 degrees offset, 45-degree flanks) engage
// matching conical dimples in the tray underside and set the tray every 90 degrees (0/90/180/270);
// between the detents the tray cams up watch_detent_h over the nubs (the snap fingers stay clear of the
// socket cone), so it clicks into the next 90-degree position; to remove it, lift it about 1.6 mm so the
// barbs cam back in and pass the lip. The tray holds the pocket
// for the standard charging adapter; it is inserted from above and stays in the tray, the watch is placed
// flat on it (back on the adapter). The pocket is slightly shallower than the adapter (depth = adapter
// height - watch_proud), so that its top edge stands watch_proud above the platform. The charging cable
// exits through an open cable slot; in the outer ring the slot keeps a small clearance
// (watch_cable + 0.3 mm) so the cable drops in easily. Preview orientation: Galaxy 0 degrees,
// ScanWatch and Kidzi rotated 90 degrees so the watch bands lie top and bottom.
// Shape of the holders: each holder is three printed parts, all printable without supports:
// a stem (upright on the foot: three ribs 2 x 2.9 mm, 12 mm long in x, in the grooves, above
// them a foot plate 10 x 12 x 1.2 mm on the deck; a slim round Ø10 mm stem with a sealed
// 7-cell honeycomb interior, 45-degree top face with a snap pin), a flat carrier disc Ø50 mm
// (printed face down: snap pin, four detent nubs up, snap socket in the underside -
// the pin snaps into the socket and seats the disc tilted 45 degrees, platform centre offset toward
// the front by watch_stem_off = 12 mm), and the rotating adapter tray (printed flat).
// The carrier floats almost freely above the deck: it is a 2.0 mm disc in a 45-degree plane,
// held only by the stem snap pin in the socket.
watch_plat_d  = 50;             // diameter of the round watch platform (Ø 35 Withings puck + 7.5 mm rim)
watch_plat_r  = watch_plat_d / 2;
watch_col_w   = 10;             // diameter of the round stem (print orientation x/y): slim so that the platform appears to float freely
watch_stem_r  = watch_col_w / 2; // stem radius (full rounding, like the outer edges of plates and fins)
watch_stem_off = 12;            // offset of the platform centre from the stem axis, toward the front (12 = platform 12 mm in front of the stem; 0 = centred)
watch_foot_w  = fin_tab_l;      // width of the foot plate: 10
watch_flare_h = max(0, (watch_col_w - watch_foot_w) / 2);   // 45-degree flare from foot to stem (0 with 10-mm stem)
watch_tilt    = 45;             // tilt of the platform (degrees; display faces front/up)
// Azimuth of the tilt direction: keeps the 45-degree cut's extreme vertices (and the stem/cut
// junction) off the y=0 and x=0 planes, so ray-based slicer diagnostics (Bambu Studio's
// "reversed faces" check, cf. bambulab/BambuStudio#13526) cannot graze a wall edge exactly
watch_head_az = 5;
// The stem and the carrier disc are two separate, plug-together parts (both print without
// supports), joined like the carrier and the tray: a snap pin on the stem top (four flexible
// fingers with barbs, perpendicular to the 45-degree top face) snaps through a narrow lip
// into a socket in the carrier underside. The stem top is cut flat in the plane of the
// carrier underside (the same 45-degree face as the fused design), so the pin seats the
// disc at the 45-degree tilt; the barbs hold it axially and it is removed by lifting it
// about watch_stem_pin_h = 1.4 mm. The pin axis is the stem axis (watch_joint_xy).
// Three tapered detent nubs on the stem top face (0/90/180 degrees, asymmetric) engage
// matching conical dimples in the carrier underside, so the disc seats in one azimuth only
// and cannot be rotated on the stem.
watch_stem_pin_h       = 1.4;    // height of the stem snap pin above the stem top face
watch_stem_pivot_d     = 4.8;    // diameter of the socket opening in the carrier underside
watch_stem_pivot_r     = watch_stem_pivot_d / 2;
watch_stem_fit         = 0.15;   // radial clearance of pin/socket and barbs/chamber, and axial ceiling clearance of the pin
watch_stem_snap_engage = 0.15;   // radial undercut of the snap barbs behind the narrow socket lip
watch_stem_pin_stem_r  = watch_stem_pivot_r - watch_stem_fit;       // outer radius of the four flexible pin fingers (Ø 4.5 mm)
watch_stem_pin_barb_r  = watch_stem_pivot_r + watch_stem_snap_engage; // outer radius of the snap barbs (Ø 5.1 mm)
watch_stem_snap_chamber_r = watch_stem_pin_barb_r + watch_stem_fit;   // socket chamber radius (Ø 5.4 mm)
watch_stem_snap_lip    = 0.3;    // height of the narrow socket opening lip before the 45-degree widening
watch_stem_snap_depth  = watch_stem_pin_h + watch_stem_fit;           // depth of the carrier socket (leaves 0.45 mm ceiling in the 2.0 mm disc)
watch_stem_pin_fingers = 4;      // number of flexible fingers on the stem snap pin
watch_stem_pin_wall    = 0.4;    // radial wall thickness of the stem pin fingers
watch_stem_pin_arc     = 30;     // angular width of each stem pin finger (degrees)
watch_stem_pin_barb_h  = 0.25;   // height of the barb flange at the top of each stem pin finger
watch_stem_pin_tip_h   = watch_stem_pin_barb_r - watch_stem_pin_stem_r; // height of the 45-degree top chamfer (0.3 mm) that guides the barbs into the socket
watch_stem_detent_n    = 3;      // detent nubs on the stem top face (0/90/180 degrees: one seatable azimuth)
watch_stem_detent_ring_r = 3.9;  // distance of the stem detent nubs from the stem axis
watch_stem_detent_d    = 1.8;    // base diameter of the tapered stem detent nubs
watch_stem_detent_top_d = 1.0;   // top diameter of the tapered stem detent nubs
watch_stem_detent_r    = watch_stem_detent_d / 2;
watch_stem_detent_top_r = watch_stem_detent_top_d / 2;
watch_stem_detent_h    = 0.4;    // height of the nubs above the stem top face
watch_stem_detent_slope = (watch_stem_detent_r - watch_stem_detent_top_r) / watch_stem_detent_h; // flanks (1 = 45 degrees)
watch_stem_detent_fit  = 0.1;    // radial and top clearance of a nub in its dimple
watch_stem_detent_depth = watch_stem_detent_h + watch_stem_detent_fit; // depth of the dimples in the carrier underside
watch_stem_honeycomb = true;    // sealed honeycomb inside the stem (1 centre + 6 hex cells; saves ~0.8 cm3 per stem)
watch_hc_apothem = 1.0;         // hex cell apothem; keeps the walls between the cells at watch_hc_ring - 2 * watch_hc_apothem
watch_hc_ring  = 2.9;           // distance of the six ring cells from the stem axis
watch_hc_z0    = 12;            // cells start this high (solid below: foot junction)
watch_hc_z1    = 45;            // cells end this high (solid above the 45-degree top face; the +x cell is the tightest)
// Cable channel in the stem: an open vertical groove (trough) on the front side (+x in print
// orientation) running the full stem height, so the cable can be laid in from the side (not
// threaded through: the plug does not fit through a bore). The groove is covered by a foldable
// flap (thin hinge web along one edge, folds open sideways) and opens at the bottom through
// the foot plate into a hole in the rack plate (at the right fin row under the watch columns),
// so the cable runs straight into the PSU compartment below.
watch_stem_chan_d   = holder_d + 0.4;   // groove width: same room as the fin cable holders (inner Ø holder_d) plus 0.2 mm per side
watch_stem_chan_x   = 1.2;      // back wall of the groove (flat at x = 1.2; cable centre at x = 3.4)
watch_stem_chan_z1  = watch_top_z() - 31;   // top of groove and flap: below the carrier underside plane even at the flap (x = 6.8)
watch_stem_chan_yc  = watch_stem_chan_x + (watch_stem_r - watch_stem_chan_x) / 2; // groove centre in print orientation x (3.1): rack hole centre offset
watch_stem_chan_flap_x = 6.8;   // outer face of the flap (flap plate 6.2..6.8, hinge web 4.0..6.2; usable depth 1.2..6.2 = 5.0 mm)
// Cable hole in the rack plate: big enough to push a USB-A plug (12 x 7.5 mm) through,
// through both layers (the plug cannot pass the 2.1 mm grooves)
watch_cable_hole_x  = 13.5;     // hole length along rack x (centred at base_w / 2)
watch_cable_hole_y  = 9.0;      // hole width along rack y (centred on the groove opening)
watch_proud   = 0.4;            // how far the charging adapter stands above the platform (watch rests on the adapter)
watch_deck    = 4.7;            // total material under the adapter pocket (rotating tray floor + fixed carrier disc)
watch_turn_base = 2.0;          // thickness of the fixed carrier disc (lower part of the platform; the stem snap socket needs the depth)
watch_tray_floor = watch_deck - watch_turn_base;   // material under the adapter pocket in the rotating tray (2.7 mm)
watch_pivot_d = 6.0;            // diameter of the snap socket opening in the tray underside
watch_pivot_r = watch_pivot_d / 2;
watch_pivot_fit = 0.15;         // radial clearance of pin/socket and barbs/chamber, and axial ceiling clearance of the pin
watch_pin_h   = 2.0;            // height of the central snap pin above the carrier face
watch_snap_engage = 0.25;       // radial undercut of the snap barbs behind the narrow socket lip
watch_pin_stem_r = watch_pivot_r - watch_pivot_fit;        // outer radius of the four flexible pin fingers (Ø 5.7 mm)
watch_pin_barb_r = watch_pivot_r + watch_snap_engage;      // outer radius of the snap barbs (Ø 6.5 mm)
watch_snap_chamber_r = watch_pin_barb_r + watch_pivot_fit; // socket chamber radius (Ø 6.8 mm)
watch_snap_lip = 0.3;           // height of the narrow socket opening lip before the 45-degree widening
watch_snap_depth = watch_pin_h + watch_pivot_fit;   // depth of the tray socket (leaves 0.55 mm ceiling to the pocket floor)
watch_pin_fingers = 4;          // number of flexible fingers on the snap pin
watch_pin_wall = 0.5;           // radial wall thickness of the fingers
watch_pin_arc = 30;             // angular width of each finger (degrees)
watch_pin_barb_h = 0.4;         // height of the barb flange at the top of each finger
watch_pin_tip_h = watch_pin_barb_r - watch_pin_stem_r;     // height of the 45-degree top chamfer (0.4 mm) that guides the barbs into the socket
watch_detent_n = 4;             // number of detent nubs on the carrier = locking positions (every 90 degrees)
watch_detent_ring_r = 20.0;     // distance of the detent nubs from the platform centre
watch_detent_d = 2.6;           // base diameter of the tapered detent nubs on the carrier face
watch_detent_top_d = 1.6;       // top diameter of the tapered detent nubs
watch_detent_r = watch_detent_d / 2;
watch_detent_top_r = watch_detent_top_d / 2;
watch_detent_h = 0.5;           // height of the nubs above the carrier face (tray rides up by this between detents)
watch_detent_slope = (watch_detent_r - watch_detent_top_r) / watch_detent_h;   // flanks (lateral offset per height; 1 = 45 degrees)
watch_detent_fit = 0.1;         // radial and top clearance of a nub in its dimple
watch_detent_depth = watch_detent_h + watch_detent_fit;   // depth of the dimples in the tray underside
watch_detent_ang0 = 45;         // first nub angle (diagonals keep all nubs clear of the cable slot and pockets)
watch_edge_r  = 1.5;            // rounding of the upper outer edge of the platform (only with round_edges)
watch_chan_w  = watch_cable + 2.6;           // wide cable slot from the adapter pocket
watch_neck_w  = watch_cable + 0.3;           // outer-ring section with clearance (cable drops in from above)
watch_neck_y0 = watch_plat_r - 7;            // start of the clamp (distance from the centre)
watch_neck_y1 = watch_plat_r - 4;            // end of the clamp, then flare to the edge
watch_slots   = [0, 2, 4];      // columns of the fin row (depth direction y): 1st, 3rd and 5th column (spacing 2*(fin_tab_l+fin_tab_gap))

// Standard charging adapter: [shape (0 = round, 1 = rounded rectangle), width x, depth y, height, corner radius]
// 1 = Galaxy Watch 7 BT: Samsung EP-OR900, round puck Ø 29.3 x 6.8 mm (watch Ø 44.4 x 9.7 or Ø 40.4 x 9.7 mm)
// 2 = Withings ScanWatch: round charging puck Ø 35 x 9.5 mm (watch Ø 42 x 13.7 or Ø 38.4 x 13.2 mm)
// 3 = Xplora Kidzi: magnetic pogo charging head, approx. 11 x 27 x 11 mm (flat, cable exits
//     from the long +y end); watch bands are perpendicular to the cable direction
//     (watch 48 x 41 x 14 mm, bands along tray x). The pocket is 11.4 x 27.4 mm and
//     10.6 mm deep, so the head stands watch_proud above the platform; the cable is
//     clamped in the slot. Larger connectors: adjust the values in watch_adapter.
function watch_adapter(i) =
  i == 1 ? [0, 29.3, 29.3, 6.8, 14.65] :
  i == 2 ? [0, 35.0, 35.0, 9.5, 17.5] :
  i == 3 ? [1, 11.0, 27.0, 11.0, 4.5] :
           [0, 0, 0, 0, 0];
function watch_pocket_w(i)     = watch_adapter(i)[1] + watch_fit;
function watch_pocket_d(i)     = watch_adapter(i)[2] + watch_fit;
function watch_depth(i)        = watch_adapter(i)[3] - watch_proud;            // depth of the adapter pocket from the platform top (adapter stands watch_proud proud)
function watch_plat_t_req(i)   = watch_depth(i) + watch_deck;                  // platform thickness required by adapter i
function watch_plat_t(i)       = max(8, watch_plat_t_req(1), watch_plat_t_req(2), watch_plat_t_req(3));   // one common thickness for all three platforms (set by the thickest adapter, Withings)
function watch_tray_t(i)       = watch_plat_t(i) - watch_turn_base;            // thickness of the rotating adapter tray (same for all three)
// Platform centre (pivot of the tilt) in part coordinates; foot bottom edge = 0, deck top = fin_foot_h.
// watch_h is the height of the platform centre above the deck top (installed position).
function watch_top_z()         = fin_foot_h + watch_h;                         // platform top (centre) in the rotated head = pivot
function watch_floor_l(i)      = -watch_depth(i);                              // pocket bottom in head coordinates (top = 0)
// Foot centres in the installed position: y = centreline of the k-th column (depth), x = centre of fin row i
// (preview/default position; in the grid the grooves are continuous, x is freely selectable)
function watch_col_y(k) = fin_y0 + fin_tab_x(k) + fin_tab_l / 2;
function watch_row_x(i) = fx(i) + fin_foot_d / 2;
// Watch case (for preview/tests only): [width x, depth y, thickness].
// Bands run perpendicular to the cable slot (+y): for the rectangular Kidzi along tray x.
function watch_case_dims(i) =
  i == 1 ? [44.4, 44.4, 9.7] :
  i == 2 ? [42.0, 42.0, 13.7] :
  i == 3 ? [48.0, 41.0, 14.0] :
           [0, 0, 0];
// Preview/assembly orientation of the rotating trays: ScanWatch and Kidzi rotated 90 degrees
// so the watch bands lie top and bottom and the cable slot exits to the right (head +x).
function watch_tray_angle(i) = i == 1 ? 0 : -90;
// Angle of detent nub k (degrees, head/tray coordinates); the four nubs are 90 degrees apart,
// so a 90-degree tray rotation maps the dimple set onto the nub set.
function watch_detent_angle(k) = watch_detent_ang0 + k * 360 / watch_detent_n;
// Joint axis of the stem snap pin / carrier socket in head coordinates: the point where the
// stem axis (global x = 0, y = 0) pierces the carrier underside plane (head z = -watch_plat_t(i)).
// Both the pin (watch_post) and the socket (watch_base_head) are placed at this point, so
// they are coaxial by construction.
function watch_joint_xy(i) =
  [watch_stem_off * cos(watch_head_az),
   -watch_plat_t(i) - sqrt(2) * watch_stem_off * sin(watch_head_az)];

// 2D outline of an adapter/pocket (centre at origin): round or rounded rectangle
module watch_shape_2d(w, d, r, round_shape) {
  if (round_shape) circle(d = w, $fn = 48);
  else translate([-w / 2, -d / 2]) polygon(rrect(w, d, r, 0, 8));
}
// Head coordinates: platform top = z 0, +z = display normal (in the installed position forward/up),
// +y = direction of the cable slot in tray coordinates. The head modules are tilted with watch_head_frame(i):
// display faces the front (installed position), the platform centre is offset from the stem axis (watch_stem_off).
module watch_head_frame(i) {
  translate([0, -watch_stem_off, watch_top_z()]) rotate([0, 0, 90 + watch_head_az]) rotate([watch_tilt, 0, 0]) children();
}
// Frame of the rotating tray: same tilt, plus the rotation around the platform normal (detents every 90 degrees)
module watch_tray_frame(i, rot) {
  watch_head_frame(i) rotate([0, 0, rot]) children();
}
module watch_pocket_cut(i) {
  a  = watch_adapter(i);
  z0 = watch_floor_l(i);
  translate([0, 0, z0])
    linear_extrude(-z0 + 1)
      watch_shape_2d(watch_pocket_w(i), watch_pocket_d(i), a[4], a[0] == 0);
}
// Open cable slot towards +y (head coordinates): wide channel from the pocket to the clamp,
// narrow clamp (watch_neck_w), then wide again to the outer edge. Down to the pocket bottom.
module watch_chan_cut(i) {
  z0 = watch_floor_l(i);
  h  = -z0 + 1;
  translate([-watch_chan_w / 2, 0, z0]) cube([watch_chan_w, watch_neck_y0 + 0.01, h]);
  translate([-watch_neck_w / 2, watch_neck_y0, z0]) cube([watch_neck_w, watch_neck_y1 - watch_neck_y0, h]);
  translate([-watch_chan_w / 2, watch_neck_y1, z0]) cube([watch_chan_w, watch_plat_r + 1 - watch_neck_y1, h]);
}
// Profile of the round platform (rotate_extrude, head coordinates): underside flat at z0, top
// at z1 = 0, upper outer edge rounded
function watch_profile(R, z0, z1, er, n = 6) =
  let (m = er > 0.01 ? n : 0)
  concat([[0, z0], [R, z0]],
         m > 0 ? [for (k = [0 : m]) [R - er + er * cos(k * 90 / m), z1 - er + er * sin(k * 90 / m)]] : [[R, z1]],
         [[0, z1]]);
// One flexible snap-pin finger (local coordinates, base plane z = 0, axis +z): an annular-sector
// cantilever with a barb flange near its top and a 45-degree insertion chamfer. Used for the
// carrier pin (four of them snap into the tray socket and hold the tray axially, while still
// allowing the 0.5 mm lift needed to ride over the detent nubs) and for the stem pin (four of
// them snap into the carrier socket and hold the disc axially).
module watch_snap_pin_finger(p_h, r_stem, r_barb, wall, arc, barb_h, tip_h) {
  anch = 0.4;
  r_in = r_stem - wall;
  z_tip  = p_h - tip_h;
  z_barb = z_tip - barb_h;
  intersection() {
    rotate_extrude($fn = 63)
      polygon([[0, -anch], [r_stem, -anch], [r_stem, z_barb],
               [r_barb, z_barb], [r_barb, z_tip],
               [r_stem, p_h], [0, p_h]]);
    rotate([0, 0, -arc / 2])
      rotate_extrude(angle = arc, $fn = 63)
        polygon([[r_in, -anch], [r_barb + 0.5, -anch],
                 [r_barb + 0.5, p_h], [r_in, p_h]]);
  }
}
module watch_snap_pin(p_h, r_stem, r_barb, wall, arc, barb_h, tip_h, n) {
  for (k = [0 : n - 1])
    rotate([0, 0, 360 * k / n]) watch_snap_pin_finger(p_h, r_stem, r_barb, wall, arc, barb_h, tip_h);
}
// Snap socket cut (local coordinates, underside plane at z = z_under): narrow opening lip,
// 45-degree widening to the chamber, chamber up to depth d above the underside. The barbs of
// the flexible pin fingers snap through the narrow lip into the chamber and hold the mating
// part axially; lifting the part by about p_h lets the barbs cam back in and pass the lip.
module watch_snap_socket_cut(z_under, r_open, r_chamber, lip, d) {
  cone = r_chamber - r_open;
  rotate_extrude($fn = 63)
    polygon([[0, z_under - 1], [r_open, z_under - 1], [r_open, z_under + lip],
             [r_chamber, z_under + lip + cone], [r_chamber, z_under + d], [0, z_under + d]]);
}
// Fixed carrier disc (separate print part) with the central snap pin, the four detent nubs
// (the tray snaps onto the pin, turns on it, and clicks into the nubs every 90 degrees) and the
// stem snap socket in the underside: at the stem axis (watch_joint_xy), perpendicular to the
// underside, for the stem pin (the barbs snap through the narrow lip into the chamber).
// Print orientation: underside on the bed (socket is a vertical hole, pin and nubs up) -
// no overhangs.
module watch_base_head(i) {
  tt = watch_tray_t(i);
  difference() {
    union() {
      rotate_extrude($fn = 64) polygon([[0, -watch_plat_t(i)], [watch_plat_r, -watch_plat_t(i)],
                                       [watch_plat_r, -tt], [0, -tt]]);
      translate([0, 0, -tt])
        watch_snap_pin(watch_pin_h, watch_pin_stem_r, watch_pin_barb_r, watch_pin_wall,
                       watch_pin_arc, watch_pin_barb_h, watch_pin_tip_h, watch_pin_fingers);
      for (k = [0 : watch_detent_n - 1])
        rotate([0, 0, watch_detent_angle(k)])
          translate([watch_detent_ring_r, 0, -tt - 0.2])
            cylinder(r1 = watch_detent_r + watch_detent_slope * 0.2, r2 = watch_detent_top_r,
                     h = watch_detent_h + 0.2, $fn = 24);
    }
    // stem snap socket: at the stem axis (watch_joint_xy), perpendicular to the underside;
    // extended below the underside so the mouth cut is not coplanar with the underside face
    translate(watch_joint_xy(i))
      watch_snap_socket_cut(-watch_plat_t(i), watch_stem_pivot_r, watch_stem_snap_chamber_r,
                            watch_stem_snap_lip, watch_stem_snap_depth);
    // stem detent dimples (0/90/180 degrees, matching the nubs on the stem top face): lock
    // the disc's azimuth so it cannot rotate on the stem
    for (k = [0 : watch_stem_detent_n - 1])
      translate([watch_joint_xy(i)[0] + watch_stem_detent_ring_r * cos(90 * k),
                 watch_joint_xy(i)[1] + watch_stem_detent_ring_r * sin(90 * k),
                 -watch_plat_t(i) - 1])
        cylinder(r1 = watch_stem_detent_r + watch_stem_detent_fit + watch_stem_detent_slope,
                 r2 = watch_stem_detent_r + watch_stem_detent_fit - watch_stem_detent_slope * watch_stem_detent_depth,
                 h = watch_stem_detent_depth + 1, $fn = 24);
  }
}
// Rotating adapter tray: pocket and cable slot; central snap socket for the pin and four matching
// detent dimples in the underside (set the tray every 90 degrees)
module watch_tray_head(i) {
  tt = watch_tray_t(i);
  er = round_edges ? min(watch_edge_r, tt / 2) : 0;
  difference() {
    // $fn not divisible by 4: no rim vertex on the y=0/x=0 planes (ray-diagnostic knife edges)
    rotate_extrude($fn = 63) polygon(watch_profile(watch_plat_r, -tt, 0, er));
    watch_pocket_cut(i);
    watch_chan_cut(i);
    watch_snap_socket_cut(-tt, watch_pivot_r, watch_snap_chamber_r, watch_snap_lip, watch_snap_depth);
    for (k = [0 : watch_detent_n - 1])
      rotate([0, 0, watch_detent_angle(k)])
        translate([watch_detent_ring_r, 0, -tt - 1])
          cylinder(r1 = watch_detent_r + watch_detent_fit + watch_detent_slope,
                   r2 = watch_detent_r + watch_detent_fit - watch_detent_slope * watch_detent_depth,
                   h = watch_detent_depth + 1, $fn = 24);
  }
}
// Foot (ribs + foot plate), 45-degree flare and stem. The stem top is cut in the plane of the
// carrier underside and carries a snap pin perpendicular to that face (four flexible fingers
// with barbs). The stem is a separate part from the carrier disc: it prints upright (vertical
// cylinder + 45-degree top face and pin, the same overhang class as the fused design) and the
// pin snaps into the matching carrier socket, holding the disc at the 45-degree tilt.
// Honeycomb cells inside the stem (sealed voids): one hex cell on the axis plus a ring of six,
// vertical, from watch_hc_z0 to watch_hc_z1. The stem stays solid below (foot junction) and
// above (snap pin at the top), so the joints are unaffected; the slicer simply leaves the voids
// empty (saves ~0.8 cm3 material per stem). The cable channel (open groove + foldable
// flap, see watch_stem_chan_*) is cut through the stem and foot plate in the same difference.
module watch_stem_hc_cell() {
  R = watch_hc_apothem / cos(30);   // circumscribed radius of the hexagon
  translate([0, 0, watch_hc_z0]) linear_extrude(watch_hc_z1 - watch_hc_z0)
    polygon(points = [for (a = [0 : 5]) [R * cos(60 * a + 30), R * sin(60 * a + 30)]]);
}
module watch_stem_honeycomb() {
  union() {
    watch_stem_hc_cell();
    for (k = [0 : 5]) rotate([0, 0, 60 * k]) translate([watch_hc_ring, 0, 0]) watch_stem_hc_cell();
  }
}
module watch_post(i) {
  zfl = fin_base_h + watch_flare_h;
  zhi = watch_top_z() + watch_col_w + 2;
  difference() {
    union() {
      for (j = [0 : fin_ribs - 1])                                                // three narrow ribs in the grooves
        translate([-fin_tab_l / 2 + fin_rib_x(j), -fin_foot_d / 2 + fin_rib_inset, 0])
          cube([fin_rib_w, fin_foot_d - 2 * fin_rib_inset, fin_foot_h + fin_rib_embed]);
      // foot plate 10 x 12 on the deck; extends fin_overlap above fin_base_h so that it overlaps the flare
      translate([-fin_tab_l / 2, -fin_foot_d / 2, fin_foot_h])
        cube([fin_tab_l, fin_foot_d, fin_flange_t + fin_overlap]);
      if (watch_col_w > watch_foot_w + 0.01)
        hull() {                                                                  // 45-degree flare foot -> stem
          translate([0, 0, fin_base_h]) linear_extrude(0.02) square(watch_foot_w, center = true);
          translate([0, 0, zfl - 0.02]) linear_extrude(0.02) square(watch_col_w, center = true);
        }
      // slim round Ø10 stem, top cut in the plane of the carrier underside
      difference() {
        // $fn not divisible by 4: no tessellation vertex lands on the y=0 plane, so ray-based
        // slicer diagnostics (Bambu Studio reversed-faces check) cannot graze a wall edge exactly
        translate([0, 0, max(fin_base_h, zfl - 0.02)])
          cylinder(r = watch_stem_r, h = zhi - max(fin_base_h, zfl - 0.02) + 0.04, $fn = 63);
        watch_head_frame(i) translate([-400, -400, -watch_plat_t(i)])
          cube([800, 800, 800]);
      }
      // snap pin: perpendicular to the stem top face (the carrier normal), on the stem axis
      // (watch_joint_xy), base plane at the top face (the finger anchor extends into the stem);
      // a 45-degree feature in print orientation, like the carrier rim of the fused design
      watch_head_frame(i)
        translate(concat(watch_joint_xy(i), [-watch_plat_t(i)]))
          watch_snap_pin(watch_stem_pin_h, watch_stem_pin_stem_r, watch_stem_pin_barb_r,
                         watch_stem_pin_wall, watch_stem_pin_arc, watch_stem_pin_barb_h,
                         watch_stem_pin_tip_h, watch_stem_pin_fingers);
      // detent nubs on the stem top face (0/90/180 degrees, asymmetric): they engage the
      // dimples in the carrier underside and lock the disc's azimuth, so it cannot rotate
      // on the stem; base sunk 0.2 mm into the top face
      watch_head_frame(i)
        for (k = [0 : watch_stem_detent_n - 1])
          translate([watch_joint_xy(i)[0] + watch_stem_detent_ring_r * cos(90 * k),
                     watch_joint_xy(i)[1] + watch_stem_detent_ring_r * sin(90 * k),
                     -watch_plat_t(i) - 0.2])
            cylinder(r1 = watch_stem_detent_r + watch_stem_detent_slope * 0.2,
                     r2 = watch_stem_detent_top_r,
                     h = watch_stem_detent_h + 0.2, $fn = 24);
      // foldable flap over the cable-channel groove: plate (x 6.2..6.8) joined to the
      // stem by a thin hinge web (0.4 mm in y) along its -y edge; folds open sideways
      // so the cable can be laid into the groove; from the deck top (fin_foot_h) up, so
      // in the installed position it rests on the rack plate top and never dips into it
      translate([6.2, -2.7, fin_foot_h])
        cube([0.6, 5.4, watch_stem_chan_z1 - fin_foot_h]);
      translate([4.0, -2.7, fin_foot_h])
        cube([2.2, 0.4, watch_stem_chan_z1 - fin_foot_h]);
    }
    if (watch_stem_honeycomb) watch_stem_honeycomb();
    // cable channel: open vertical groove on the front side of the stem, through the
    // foot plate as well (open at the bottom into the rack plate hole); the cable is
    // laid in from the side under the flap, not threaded through
    translate([watch_stem_chan_x, -watch_stem_chan_d / 2, -1])
      cube([4.4, watch_stem_chan_d, watch_stem_chan_z1 + 1]);   // x 1.2..5.6: through the stem wall, clear of the flap (x >= 6.2)
  }
}
// Assembled watch holder base (stem + carrier disc snapped on, azimuth locked by the detent
// nubs): used for previews and the joint tests; the print parts are watch_post (stem) and
// watch_plate_p (carrier disc)
module watch_base(i) {
  union() {
    watch_post(i);
    watch_head_frame(i) watch_base_head(i);
  }
}
// Rotating adapter tray in installed coordinates, rotated by rot degrees around the platform normal
module watch_tray(i, rot = 0) {
  watch_tray_frame(i, rot) watch_tray_head(i);
}
// Rotating adapter tray in print orientation: flat, underside on the print bed, pocket/slot opening upward
module watch_tray_p(i) {
  translate([0, 0, watch_tray_t(i)]) watch_tray_head(i);
}
// Carrier disc in print orientation: underside on the print bed (socket mouth opening toward the
// bed, snap pin and detent nubs up) - no overhangs, no supports
module watch_plate_p(i) {
  translate([0, 0, watch_plat_t(i)]) watch_base_head(i);
}
// Complete watch holder i (base + rotating tray), foot ribs at the bottom on the print bed;
// without rot the preview orientation watch_tray_angle(i) is used.
module watch(i, rot = undef) {
  r = is_undef(rot) ? watch_tray_angle(i) : rot;
  union() {
    watch_base(i);
    watch_tray(i, r);
  }
}
// Charging adapter and watch (for preview/tests only, holder coordinates): adapter stands on the pocket bottom,
// watch lies flat on the adapter (back watch_proud above the platform, display facing front/up);
// they turn with the tray (rot; default preview orientation watch_tray_angle(i)).
module watch_adapter_demo(i, rot = undef) {
  r = is_undef(rot) ? watch_tray_angle(i) : rot;
  a = watch_adapter(i);
  watch_tray_frame(i, r) translate([0, 0, watch_floor_l(i)])
    linear_extrude(a[3]) watch_shape_2d(a[1], a[2], a[4], a[0] == 0);
}
module watch_case_demo(i, rot = undef) {
  r = is_undef(rot) ? watch_tray_angle(i) : rot;
  d = watch_case_dims(i);
  watch_tray_frame(i, r) translate([0, 0, watch_proud])
    if (i == 1 || i == 2) cylinder(d = d[0], h = d[2], $fn = 48);
    else linear_extrude(d[2]) translate([-d[0] / 2, -d[1] / 2]) polygon(rrect(d[0], d[1], 8, 0, 8));
}
// Three watch holders in fin row i (0..n_slots), order from front to back: Galaxy, Withings, Xplora
module watch_row_at(z, i) {
  for (m = [0 : len(watch_slots) - 1])
    translate([watch_row_x(i), watch_col_y(watch_slots[m]), z]) rotate([0, 0, -90]) watch(m + 1);
}
// Preview: adapters and watches in a mounted fin row (only with show_devices)
module watch_demo_row(z, i) {
  for (m = [0 : len(watch_slots) - 1])
    translate([watch_row_x(i), watch_col_y(watch_slots[m]), z]) rotate([0, 0, -90]) {
      color("#30343a") watch_adapter_demo(m + 1);
      color("#3d4450") watch_case_demo(m + 1);
    }
}

// ------------------------------ Drawer ------------------------------
dwt      = 3;                    // wall thickness of the drawer
dt       = 3;                    // bottom thickness of the drawer
dz0      = dt - chan_d;                      // wall bottom edge in the drawer bottom: 2
dchan_w  = dwt + chan_slack;     // groove in the drawer bottom
body_w   = base_w - 2 * rim_w - 2 * wall - 6;   // 208 (3 mm clearance per side to the box walls)
body_d   = base_d - 20;                      // insertion depth: 145
body_h   = drawer_h - plate_t - 1 - lift - dz0;   // height of the drawer body: 94 (without rollers)
dx0      = (base_w - body_w) / 2;            // 11
panel_w  = base_w - 1;                       // 229 (0.5 mm clearance per side)
panel_h  = drawer_h - plate_t - 1 - (with_rollers ? panel_gap : 0);   // 96 (with rollers 94: 1 mm clearance to the plate above, panel_gap below)
panel_t  = 4;
pk_d     = 3;                                // pocket depth in the front panel (side walls and tongue of the bottom); 1 mm front panel remains
handle_w  = 60;                              // handle on the front panel: width
handle_h  = 8;                               //   height of the handle bar
handle_d  = 12;                              //   protrudes this far in front of the front panel
handle_r  = 4;                               //   rounding of the two front corners in plan view
handle_y  = panel_h / 2;                     //   centre of the front panel above its bottom edge
// Handle attachment: two press-fit pegs on the back face of the separate handle engage blind
// pockets in the front face of the front panel (hidden under the handle mounting pad, no glue/screws).
handle_peg_w = 8;                            // width of each rectangular peg (along the handle length)
handle_peg_h = 5;                            // height of each peg above the lower edge of the handle
handle_peg_l = 3;                            // length of the pegs (into the front panel thickness)
handle_grip  = 0.05;                         // press fit of the pegs in their pockets (per side)
handle_peg_x = [handle_w / 4, 3 * handle_w / 4];   // peg centres along the handle length
handle_socket_d = handle_peg_l + 0.1;        // pocket depth in the front panel (0.1 mm axial clearance)
d_h      = body_h - dz0;                     // wall height of the drawer: 92
d_front  = panel_t - pk_d + fit;             // side wall start (in the front panel pocket): 1.1
d_back   = panel_t + body_d - dwt / 2 - fit; // side wall end (in the back wall rebate): 147.4
dside_len = d_back - d_front;                // 146.3
// Open lid: U-shaped channel frame pushed onto the side and back wall tops from above
// (front open, so the drawer can still be pulled by the front panel). The channel
// (hat section) wraps each wall top: slot = wall thickness + fit per side, two legs
// and a web on top; the web bridges the slot when printing flat (no supports).
lid_leg_h = 3;                               // leg height of the channel (down the wall tops)
lid_web_t = 1.5;                             // web thickness on top of the legs
lid_leg_w = 1.8;                             // leg width
lid_y0    = 1;                               // front end of the side rails (1 mm behind the front panel back face)
// Drawer divider: full-height vertical plate (printed flat, 2 mm) that slides in from above
// between applied clamp strips on the inner skin of the front panel and the back wall (the
// honeycomb walls and their 1-layer inner skin stay continuous; the strips sit on top of the
// skin). The divider itself always has a sealed honeycomb core with a 1-layer skin on both
// faces (thickness hex_skin, 0.2 mm by default), so both visible sides are closed. Each position
// has three clamp strips (bottom/middle/top), each with a slot that narrows
// to div_t - 2 * div_grip in the clamp band and grips the divider faces; matching press-fit
// pockets in the drawer bottom (one pair per position) receive two feet of the divider.
// The divider top stays below the lid legs, so the lid can be pushed on and off over it.
div_slots    = 12;               // number of divider positions (clamp strip pairs)
div_t        = 2;                // thickness of the divider plate
div_fit      = 0.15;             // clearance of the divider face in the clamp strips (per side)
div_grip     = 0.05;             // press fit of the clamp strips and floor pockets (per side)
div_band     = 6;                // height of each clamp band
div_taper    = 2;                // lead-in taper above and below each clamp band
div_top_gap  = 0.5;              // gap between divider top edge and the lid legs
div_strip_t  = 2;                // protrusion of the clamp strips from the inner skin into the drawer
div_strip_w  = 2;                // width of the clamp strip material beside the slot
div_foot_len = 5;                // length of the two feet at the divider bottom edge
div_foot_h   = 1.2;              // height of the feet below the divider bottom edge
div_foot_m   = 0.5;              // margin of the floor pockets from the front panel / back wall inner face
div_pk_d     = 1.5;              // depth of the floor pockets (top face of the drawer bottom)
div_pos      = 6;                // divider position shown in the assembly preview (1 .. div_slots)
div_w        = div_t + 2 * div_fit;                    // slot width between the clamp bands
div_cw       = div_t - 2 * div_grip;                   // slot width in the clamp bands and floor pockets (press fit)
div_h        = body_h - lid_leg_h - div_top_gap - dt;  // plate height above the drawer bottom top face: 87.5
div_y0       = div_fit;                                // front end of the plate (clearance to front inner face): 0.15
div_y1       = body_d - dwt - div_fit;                 // back end (clearance to back wall inner face): 141.85
div_depth    = div_y1 - div_y0;                        // depth of the divider plate: 141.7
div_pk_u     = div_foot_len + 2 * div_fit;             // length of a floor pocket (along the depth): 5.3
div_clamp_frac = [0.15, 0.5, 0.85];                    // clamp band centres (bottom, middle, top) as fraction of div_h
function div_x(k) = dwt + (k - 0.5) * (body_w - 2 * dwt) / div_slots;   // x of position k (1 .. div_slots) in bottom coordinates
function div_clamp_z(i) = dt + div_h * div_clamp_frac[i];               // clamp band centre i in drawer coordinates
// Half width of the groove at height z (drawer coordinates): groove width outside the bands,
// clamp width inside, linear taper in between.
function div_hw(z) =
  let (gw = div_w / 2, cw = div_cw / 2, hb = div_band / 2)
  min([for (i = [0 : 2]) let (d = abs(z - div_clamp_z(i)))
         d <= hb ? cw : d >= hb + div_taper ? gw : cw + (gw - cw) * (d - hb) / div_taper]);
// Break points of the groove profile between z = s0 and s1 (drawer coordinates, ascending)
function div_z_levels(s0, s1) =
  let (e = div_band / 2 + div_taper)
  concat([s0],
         [for (i = [0 : 2], q = [-e, -div_band / 2, div_band / 2, e])
            let (z = div_clamp_z(i) + q)
            if (z > s0 + 1e-6 && z < s1 - 1e-6) z],
         [s1]);
// Roller centre in station z: the roller stands roller_d / 2 above the plate top
roller_cz = plate_t + roller_d / 2;                    // 9
fork_cy   = roller_cz - plate_t - dz0 - lift;         // roller axis in side wall coordinates (height): -8
// Rear edge of the stop block in wall x of the box side wall: front edge of the catch tab
// (box y = body_d - catch_len + panel_t - (panel_t - rim_w)) after stop_travel travel, minus rim_w
stop_x1   = body_d - catch_len - stop_travel;         // 74
// Centre of the catch tab in wall y of the box side wall (wall bottom edge = plate top); without rollers it lies
// directly above the plate, the block then starts at the wall bottom edge.
stop_y0   = max(0, lift + dt / 2 - stop_h / 2);   // with rollers 9.5, without rollers 0

// ------------------------------ Checks ------------------------------
assert(n_slots >= 1 && n_slots <= 8, "n_slots must be between 1 and 8");
assert(drawer_levels >= 1, "drawer_levels must be at least 1");
assert(n_usb >= 0 && n_usb <= 8, "n_usb must be between 0 and 8");
assert(n_usb == 0 || (cable_x1 - cable_x0 - n_usb * usb_slot[0]) / (n_usb + 1) >= 1.5,
       "USB slots do not fit side by side in the front PSU wall (reduce the number)");
assert(body_h >= 20, "Drawer level too low (increase drawer_h)");
assert(div_slots >= 10 && div_slots <= 20, "div_slots must be between 10 and 20 (at least 10 clamp positions)");
assert(div_t > 2 * div_grip && div_fit > 0 && div_grip > 0, "Invalid divider thickness or fit (div_t, div_fit, div_grip)");
assert(div_t > 2 * hex_skin, "Divider too thin for the 1-layer skins on both sides (increase div_t or reduce hex_skin)");
assert(div_strip_t > 0 && div_strip_w > 0 && div_strip_t < div_depth / 2,
       "Invalid divider clamp strip size (div_strip_t, div_strip_w)");
assert(div_x(1) - (div_w / 2 + div_strip_w) > dwt + fit &&
       div_x(div_slots) + (div_w / 2 + div_strip_w) < body_w - dwt - fit,
       "Divider clamp strips do not fit between the drawer side rebates (reduce div_strip_w or div_slots)");
assert(div_top_gap > 0 && div_h > 3 * div_band + 2 * div_taper &&
       div_clamp_z(0) - div_band / 2 - div_taper > dt &&
       div_clamp_z(2) + div_band / 2 + div_taper < dt + div_h,
       "Drawer too low for the divider (increase drawer_h or reduce the clamp bands)");
assert(div_foot_m + div_pk_u <= hex_border && div_foot_h < div_pk_d && div_pk_d < dt,
       "Divider floor pockets must stay in the solid border of the drawer bottom (reduce div_foot_len / div_pk_u or increase hex_border)");
assert(div_pos >= 1 && div_pos <= div_slots, "div_pos must be between 1 and div_slots");
assert(handle_grip > 0 && handle_peg_l > 0 && handle_peg_w > 2 * handle_grip && handle_peg_h > 2 * handle_grip &&
       handle_peg_h <= handle_h && handle_peg_l < panel_t,
       "Invalid handle pegs or grip (handle_peg_w, handle_peg_h, handle_peg_l, handle_grip)");
assert(handle_socket_d <= panel_t - 0.5,
       "Handle pockets too deep for the front panel (reduce handle_peg_l)");
assert(fy(n_slots) + fin_foot_d <= base_w - 2 * rim_w,
       "The slot row does not fit on the rack plate (increase base_w or use narrower slots)");
assert(fin_tabs >= 2 && fin_tab_gap >= 2, "Box too narrow for the fin feet (increase base_d)");
assert(holder_d >= 3 && holder_d <= 8, "holder_d must be between 3 and 8");
assert(watch_row >= 0 && watch_row <= n_slots + 1, "watch_row must be between 0 and n_slots + 1");
assert(watch_row == 0 || watch_slots_free(watch_row),
       "The fin row with the watch holders needs space: leave two slots empty on the left and two on the right (slot = none; e.g. n_slots = 8, watch_row = 9)");
assert(watch_row == 0 || 2 * (fin_tab_l + fin_tab_gap) >= watch_plat_d + 2,
       "Three watch holders side by side need more space between the fin columns (increase base_d)");
assert(watch_h >= 70 && watch_h <= 90,
       "watch_h must be between 70 and 90 mm (the watch platform must reach above the 40-mm fins of neighbouring rows)");
assert(watch_stem_snap_depth + 0.4 <= watch_turn_base,
        "Stem snap socket too deep for the carrier disc (the socket ceiling must stay below the tray interface, decrease watch_stem_snap_depth)");
assert(abs(watch_stem_off) + watch_col_w / 2 <= watch_plat_r,
       "The stem must sit under the watch platform (decrease the absolute value of watch_stem_off)");
assert(watch_hc_ring + watch_hc_apothem / cos(30) + 0.8 <= watch_stem_r,
       "Honeycomb cells too large for the stem (decrease watch_hc_ring or watch_hc_apothem)");
assert(watch_hc_ring - 2 * watch_hc_apothem >= 0.8,
       "Honeycomb wall between the cells too thin (increase the gap between watch_hc_ring and watch_hc_apothem)");
assert(watch_hc_z0 >= fin_foot_h + fin_flange_t + 2 &&
       watch_hc_z1 + 1 <= watch_top_z() - watch_plat_t(1) * sqrt(2)
                          - (watch_hc_ring + watch_hc_apothem / cos(30)),
        "Honeycomb cell zone must stay inside the stem (foot junction and snap pin need solid stem; the 45-degree top face slopes down toward +x, so the outer cell is the tightest)");
assert(watch_stem_pin_barb_r + 1 <= watch_stem_r && watch_stem_off + watch_stem_snap_chamber_r <= watch_plat_r - 1,
        "Stem snap pin too wide for the stem top face, or the socket too close to the carrier edge");
assert(watch_stem_snap_engage > 0 && watch_stem_snap_lip > 0,
        "Stem snap barrier and lip must be positive");
assert(watch_stem_chan_z1 <= watch_top_z() - sqrt(2) * watch_plat_t(1) - watch_stem_chan_flap_x - 2,
        "Stem cable channel too high (the flap would hit the carrier underside; lower watch_stem_chan_z1)");
assert(watch_stem_chan_x + watch_stem_chan_d / 2 <= watch_stem_r - 0.5,
        "Stem cable channel too close to the stem surface (decrease watch_stem_chan_x or watch_stem_chan_d)");
assert(watch_cable_hole_y / 2 <= watch_stem_chan_yc + 1.5,
        "Rack cable hole too wide (it would cut into the back rib groove of the watch foot)");
assert(watch_stem_detent_ring_r + watch_stem_detent_r <= watch_stem_r,
        "Stem detent nubs do not fit on the stem top face (decrease watch_stem_detent_ring_r or watch_stem_detent_d)");
assert(watch_stem_detent_ring_r - (watch_stem_detent_r + watch_stem_detent_fit) >
       watch_stem_pivot_r + (watch_stem_detent_depth - watch_stem_snap_lip) + 0.1,
        "Stem detent dimples break into the snap socket cone (increase watch_stem_detent_ring_r)");
assert(watch_cable >= 2.5 && watch_cable <= 5, "watch_cable must be between 2.5 and 5 mm");
assert(watch_snap_depth <= watch_tray_floor - 0.4,
        "watch_tray_floor is too thin above the snap socket (increase watch_deck)");
assert(watch_snap_engage > 0 && watch_snap_lip > 0, "snap barrier and lip must be positive");
// Vertical slot: width w along X, height hh along Y, depth along Z (0..d)
module vslot(w, hh, d) {
  hull() {
    translate([0, -(hh - w) / 2, 0]) cylinder(d = w, h = d);
    translate([0,  (hh - w) / 2, 0]) cylinder(d = w, h = d);
  }
}

// Slot in any orientation: width w along X, height hh along Y, depth along Z (0..d) - a
// vertical slot (vslot, rounding = shorter dimension), placed crosswise if the width is the larger one
module lslot(w, hh, d) {
  if (w > hh) rotate([0, 0, 90]) vslot(hh, w, d);
  else vslot(w, hh, d);
}

// Vertical slot as 2D area: width w along X, height hh along Y, centre at origin
module vslot2d(w, hh) {
  hull() {
    translate([0, -(hh - w) / 2]) circle(d = w);
    translate([0,  (hh - w) / 2]) circle(d = w);
  }
}

// ======================================================================
//  Rounded plate: footprint L x D with corner radius rr, thickness t.
//  With round_edges, the edges selected by "edges" are fully rounded
//  across the thickness (radius t/2), the others are sharp. The body consists only
//  of simple primitives - a footprint (core) reduced by t/2 and extruded,
//  tubes (cylinders) along the rounded edges and
//  quarter rings at the rounded corners. Without round_edges: 2D footprint with
//  rounded corners, extruded.
// ======================================================================
// Points of the footprint reduced by re (centreline of the edge rounding)
function rrect(L, D, rr0, re, n = 8) =
  let (rr = max(rr0, re), R = rr - re, m = R > 0.01 ? n : 0, q = 90 / max(m, 1))
    concat(
      m > 0 ? [for (k = [0 : m]) [rr - R * cos(k * q),     rr - R * sin(k * q)]]      : [[re, re]],
      m > 0 ? [for (k = [0 : m]) [L - rr + R * sin(k * q), rr - R * cos(k * q)]]      : [[L - re, re]],
      m > 0 ? [for (k = [0 : m]) [L - rr + R * cos(k * q), D - rr + R * sin(k * q)]]   : [[L - re, D - re]],
      m > 0 ? [for (k = [0 : m]) [rr - R * sin(k * q),     D - rr + R * cos(k * q)]]  : [[re, D - re]]);

// Rectangle (x0, y0)-(x1, y1) with its own radius per corner (bottom left, bottom right,
// top right, top left; 0 = right angle), counter-clockwise like rrect.
function rrect4(x0, y0, x1, y1, r00, r10, r11, r01, n = 8) =
  let (q = 90 / max(n, 1))
    concat(
      [for (k = [0 : r00 > 0.01 ? n : 0]) [x0 + r00 * (1 - cos(k * q)), y0 + r00 * (1 - sin(k * q))]],
      [for (k = [0 : r10 > 0.01 ? n : 0]) [x1 - r10 * (1 - sin(k * q)), y0 + r10 * (1 - cos(k * q))]],
      [for (k = [0 : r11 > 0.01 ? n : 0]) [x1 - r11 * (1 - cos(k * q)), y1 - r11 * (1 - sin(k * q))]],
      [for (k = [0 : r01 > 0.01 ? n : 0]) [x0 + r01 * (1 - sin(k * q)), y1 - r01 * (1 - cos(k * q))]]);

// Tube (cylinder) along x or y, axis at height z. The 12-gon is rotated by 15 degrees
// (half a facet): thus no node edge lies at the height of the tube axis
// (= centre of the thickness). A ray exactly in the centre plane would otherwise hit
// a corner vertex; Bambu Studio's check for "reversed faces" (ray test with
// float32 coordinates) rejects such a hit and falsely reports a back face.
// With the rotation the ray hits the facet centre.
// tube_r: circumradius of an n-gon whose facets (not the corners) lie on radius r -
// this keeps the outer dimension, top and bottom exactly at r.
function tube_r(r, n = 12) = r / cos(180 / n);
module tube12(r, h) { rotate([0, 0, 180 / 12]) cylinder(r = tube_r(r), h = h, $fn = 12); }
module tube_x(r, x0, x1, y, z) { translate([x0, y, z]) rotate([0, 90, 0]) tube12(r, x1 - x0); }
module tube_y(r, y0, y1, x, z) { translate([x, y0, z]) rotate([-90, 0, 0]) tube12(r, y1 - y0); }

// Quarter ring (torus segment) around (cx, cy) at height z, radius R, tube radius r,
// from angle a0 (degrees) over 90 degrees. If the tube crosses the axis (R <= r,
// e.g. wall: corner radius 4, edge radius 2.5), a chain of spheres
// takes over the arc (15-degree steps, deviation from the ideal surface < 0.01 mm).
module torus_seg(R, r, cx, cy, z, a0) {
  if (R > r + 0.01)
    translate([cx, cy, z]) rotate([0, 0, a0])
      rotate_extrude(angle = 90, $fn = 12)
        translate([R, 0, 0]) rotate(180 / 12) circle(r = tube_r(r), $fn = 12);   // profile rotated like the tubes (facet at the apex)
  else
    for (k = [0 : 6])
      translate([cx + R * cos(a0 + 15 * k), cy + R * sin(a0 + 15 * k), z]) sphere(d = 2 * r, $fn = 12);
}

// Core extrusion of a footprint (point list) from z0 to z1. cut = true: the
// 2D children (hex_2d) are cut out of the footprint before extruding
// (one node instead of hundreds of prism cuts).
module ext(pts, z0, z1, cut = true) {
  translate([0, 0, z0]) linear_extrude(z1 - z0)
    if (cut && $children > 0) difference() {
      polygon(pts);
      for (i = [0 : $children - 1]) children(i);
    } else polygon(pts);
}

// Core with honeycomb skin: skin = "top" (skin at z1, the honeycomb openings at z0 - the surface
// at z1 is closed), "bottom" (skin at z0), "none" (honeycomb through or none).
// sk = skin thickness (default: global skin_t; the drawer passes drawer_skin_t).
module core_z(pts, z0, z1, skin = "top", sk = skin_t) {
  s = sk > 0 && $children > 0 ? sk : 0;
  if (skin == "top" && s > 0) {
    if (z1 - z0 > s + 1e-6) ext(pts, z0, z1 - s) { if ($children > 0) for (i = [0 : $children - 1]) children(i); }
    ext(pts, z1 - s, z1, false);
  } else if (skin == "bottom" && s > 0) {
    ext(pts, z0, z0 + s, false);
    if (z1 - z0 > s + 1e-6) ext(pts, z0 + s, z1) { if ($children > 0) for (i = [0 : $children - 1]) children(i); }
  } else
    ext(pts, z0, z1) { if ($children > 0) for (i = [0 : $children - 1]) children(i); }
}
module core(pts, t, skin_top = true, sk = skin_t) { core_z(pts, 0, t, skin_top ? "top" : "bottom", sk) { if ($children > 0) for (i = [0 : $children - 1]) children(i); } }

// Rounded plate: an optional 2D child (e.g. hex_2d) is cut out of the core footprint
// before extruding, in 2D (see ext).
// edges = [edge y = 0, edge y = D, edge x = 0, edge x = L]: only these edges across the
// thickness are rounded (radius t/2) - roundings only on edges that are outside
// in the assembly. Edges in plugged joints remain sharp (full contact, no gap).
// A footprint corner is only rounded (radius rr) if both edges at it are rounded;
// otherwise it remains a right angle, and the tube of the rounded edge ends flat there.
// flat = true: flat underside (edges sharp), only the top edges are rounded (
// front panel - otherwise the rounding tubes would touch the plate top only tangentially).
// skin_top: side of the honeycomb skin (see core) - true = top side (z = t).
// sk: skin thickness (default: global skin_t; the drawer passes drawer_skin_t).
module rbox(L, D, t, rr, flat = false, skin_top = true, edges = [true, true, true, true], er, sk = skin_t) {
  re = is_undef(er) ? t / 2 : er;    // edge radius (default t/2: edges rounded across the full thickness)
  if (round_edges && !flat) {
    rrm = max(rr, re);                                           // corner centres = corners of the reduced footprint
    R  = rrm - re;
    ex0 = edges[2]; ex1 = edges[3]; ey0 = edges[0]; ey1 = edges[1];
    full = t > 2 * re + 1e-6;                                    // edges not fully rounded: shell between top and bottom edge
    if (full)                                                    // shell with full footprint between the two roundings
      core_z(rrect(L, D, rrm, 0), re, t - re, "none") {
        if ($children > 0) for (i = [0 : $children - 1]) children(i);
      }
    core(rrect4(ex0 ? re : 0, ey0 ? re : 0, L - (ex1 ? re : 0), D - (ey1 ? re : 0),
                ex0 && ey0 ? R : 0, ex1 && ey0 ? R : 0, ex1 && ey1 ? R : 0, ex0 && ey1 ? R : 0), t, skin_top, sk) {
      if ($children > 0) for (i = [0 : $children - 1]) children(i);
    }
    tx0 = ex0 ? rrm : 0;  tx1 = L - (ex1 ? rrm : 0);              // tubes: at rounded corners up to the corner centre
    ty0 = ey0 ? rrm : 0;  ty1 = D - (ey1 ? rrm : 0);
    for (zz = full ? [re, t - re] : [re]) {                       // edges bottom (and top if not fully rounded)
      if (ey0) tube_x(re, tx0, tx1, re, zz);
      if (ey1) tube_x(re, tx0, tx1, D - re, zz);
      if (ex0) tube_y(re, ty0, ty1, re, zz);
      if (ex1) tube_y(re, ty0, ty1, L - re, zz);
      for (c = [[ex0 && ey0, rrm, rrm, 180], [ex1 && ey0, L - rrm, rrm, 270],
                [ex1 && ey1, L - rrm, D - rrm, 0], [ex0 && ey1, rrm, D - rrm, 90]])   // rounded corners
        if (c[0])
          if (R > 0.01) torus_seg(R, re, c[1], c[2], zz, c[3]);
          else translate([c[1], c[2], zz]) sphere(d = 2 * re, $fn = 12);
    }
  } else if (round_edges) {
    rrm = max(rr, re);
    R  = rrm - re;
    core_z(rrect(L, D, rrm, 0), 0, t - re, skin_top ? "none" : "bottom", sk) {   // full footprint up to t/2, sharp underside
      if ($children > 0) for (i = [0 : $children - 1]) children(i);
    }
    translate([0, 0, t - re]) {
      core_z(rrect(L, D, rrm, re), 0, re, skin_top ? "top" : "none", sk) {       // core top
        if ($children > 0) for (i = [0 : $children - 1]) children(i);
      }
      tube_x(re, rrm, L - rrm, re, 0);                                 // edges
      tube_x(re, rrm, L - rrm, D - re, 0);
      tube_y(re, rrm, D - rrm, re, 0);
      tube_y(re, rrm, D - rrm, L - re, 0);
      for (c = [[rrm, rrm, 180], [L - rrm, rrm, 270], [L - rrm, D - rrm, 0], [rrm, D - rrm, 90]])   // rounded corners
        if (R > 0.01) torus_seg(R, re, c[0], c[1], 0, c[2]);
        else translate([c[0], c[1], 0]) sphere(d = 2 * re, $fn = 12);
    }
  } else
    core(rrect(L, D, rr, 0), t, skin_top, sk) {
      if ($children > 0) for (i = [0 : $children - 1]) children(i);
    }
}

// Does the cell (centre cu, cv, corner radius R) touch the area a = [u0, v0, u1, v1] (each incl. web)?
function rect_hit(cu, cv, R, a) =
  cu + hex_c / 2 + hex_t > a[0] && cu - hex_c / 2 - hex_t < a[2] &&
  cv + R + hex_t > a[1] && cv - R - hex_t < a[3];

function any_hit(cu, cv, R, avoid, i = 0) =
  i >= len(avoid) ? false :
  rect_hit(cu, cv, R, avoid[i]) ? true : any_hit(cu, cv, R, avoid, i + 1);


//  Honeycomb: hexagonal cells (points top/bottom) in a rectangular
//  area u in [u0,u1], v in [v0,v1]. All parts lie in print orientation
//  (area in XY), the cells are cut along Z (centre w,
//  thickness d). Cells that touch one of the "avoid" areas [u0,v0,u1,v1]
//  are omitted (cable holes, pockets, slots).
// ======================================================================
// Centres of all cells in the area u in [u0,u1], v in [v0,v1]. The pattern is
// centred in the area: half of the leftover space (area minus fitted pattern)
// goes to each side, in u and in v, so the margins at the lower and upper edge
// are equal. Cells that touch one of the "avoid" areas [u0,v0,u1,v1] are
// omitted (cable holes, pockets, slots) - checked after the centring shift.
// Centring is only kept per axis if it does not drop cells (near avoid areas
// a shift can push a cell into a forbidden zone); among the four shift
// combinations (both, u only, v only, none) the one with the most cells wins,
// ties preferring more centring.
function hex_centers(u0, u1, v0, v1, avoid = []) =
  let (R = hex_c / sqrt(3), p = hex_c + hex_t, dy = p * sqrt(3) / 2,
       nx = floor((u1 - u0 - 2 * hex_t) / p), ny = floor((v1 - v0 - 2 * hex_t - 2 * R) / dy),
       eps = 1e-3,                              // tolerance against rounding errors at the boundaries
       raw = [for (j = [0 : ny], i = [0 : nx + 1])
         let (cu = u0 + hex_t + hex_c / 2 + i * p + (j % 2 ? p / 2 : 0),
              cv = v0 + hex_t + R + j * dy)
         if (cu - hex_c / 2 >= u0 + hex_t - eps && cu + hex_c / 2 <= u1 - hex_t + eps &&
             cv - R >= v0 + hex_t - eps && cv + R <= v1 - hex_t + eps)
         [cu, cv]],
       // shift by half the slack on the far side (the near side starts at the bound)
       sx = len(raw) ? ((u1 - hex_t) - max([for (c = raw) c[0] + hex_c / 2])) / 2 : 0,
       sy = len(raw) ? ((v1 - hex_t) - max([for (c = raw) c[1] + R])) / 2 : 0,
       cells_at = function(offx, offy)
         [for (c = raw)
           let (cu = c[0] + offx, cv = c[1] + offy)
           if (cu - hex_c / 2 >= u0 + hex_t - eps && cu + hex_c / 2 <= u1 - hex_t + eps &&
               cv - R >= v0 + hex_t - eps && cv + R <= v1 - hex_t + eps && !any_hit(cu, cv, R, avoid))
           [cu, cv]],
       lists = [cells_at(sx, sy), cells_at(sx, 0), cells_at(0, sy), cells_at(0, 0)],
       counts = [for (l = lists) len(l)],
       maxc = max(counts))
    counts[0] == maxc ? lists[0] :
    counts[1] == maxc ? lists[1] :
    counts[2] == maxc ? lists[2] : lists[3];

// Honeycomb as 2D area (points top/bottom). Subtracted from the
// footprint before extruding - one node instead of hundreds of prism cuts.
module hex_2d(u0, u1, v0, v1, avoid = []) {
  for (c = hex_centers(u0, u1, v0, v1, avoid))
    translate([c[0], c[1]]) rotate(30) circle(d = 2 * hex_c / sqrt(3), $fn = 6);
}

// Honeycomb as 3D cut along Z (centre w, thickness d)
module hex_cells(u0, u1, v0, v1, w, d, avoid = []) {
  translate([0, 0, w]) linear_extrude(d + 2, center = true) hex_2d(u0, u1, v0, v1, avoid);
}

// Enlarge area around rectangles
function grow(rs, g) = [for (r = rs) [r[0] - g, r[1] - g, r[2] + g, r[3] + g]];

// ======================================================================
//  Tenon positions (plate coordinates): 8 rectangles [x0,y0,x1,y1],
//  ll long along the wall, hw wide across the wall, centred in the wall strip
//  (rim_w .. rim_w + wall or opposite). tenon_rects() = holes of the
//  plates and pockets of the base plate (hole width deck_pocket_w, tenon length
//  + clearance fit_tenon); tenon_rects(deck_tenon_w, tenon_l) = tenons of the rack plate.
// ======================================================================
function tenon_rects(hw = deck_pocket_w, ll = tenon_l + fit_tenon) =
  let (tl = ll / 2, c0 = rim_w + wall / 2, c1 = base_w - rim_w - wall / 2, d1 = base_d - rim_w - wall / 2)
  concat(
    [for (x = tp_long) [x - tl, c0 - hw / 2, x + tl, c0 + hw / 2]],      // front
    [for (x = tp_long) [x - tl, d1 - hw / 2, x + tl, d1 + hw / 2]],      // back
    [for (y = tp_side) [c0 - hw / 2, y - tl, c0 + hw / 2, y + tl]],      // left
    [for (y = tp_side) [c1 - hw / 2, y - tl, c1 + hw / 2, y + tl]]       // right
  );

// Plate holes: rectangles of the tenon positions, depth deep from the plate top (depth = t: through)
module plate_holes(t, depth) {
  for (r = tenon_rects())
    translate([r[0], r[1], t - depth]) cube([r[2] - r[0], r[3] - r[1], depth + 1]);
}

// Plate core (honeycomb omitted around the tenon positions, without holes). Edges rounded with radius plate_t/2
// - also for the thicker base plate, so that the pockets remain in solid material.
module plate_body(t = plate_t, skin_top = true) {
  rbox(base_w, base_d, t, corner_r, skin_top = skin_top, er = plate_t / 2)
    if (hex_cut && hex_plate)
      hex_2d(hex_border, base_w - hex_border, hex_border, base_d - hex_border, grow(tenon_rects(), 1.5));
}

// ======================================================================
//  Plate base_w x base_d x 3 (top of the drawer levels, bottom of the PSU
//  compartment): with eight through holes only. The tenons of the walls below
//  reach through them into the pockets of the walls above.
//  Print orientation = installed position (honeycomb skin on top; with skin flipped for printing).
// ======================================================================
module plate()   { difference() { plate_body(); plate_holes(plate_t, plate_t); } }
module plate_p() { bed_flip(base_d, plate_t) plate(); }

// ======================================================================
//  Base plate: lowest plate of the stack, base_t thick, no tenons -
//  only eight pockets (pocket_h deep, from the top) for the tenons of the
//  lowest walls. In the stack its top lies at
//  level_z + plate_t like any plate (it extends downwards). Print orientation = installed position
//  (pockets on top, honeycomb skin at the bottom).
// ======================================================================
module base_plate()   { difference() { plate_body(base_t, skin_top = false); plate_holes(base_t, pocket_h); } }
module base_plate_p() { base_plate(); }

// ======================================================================
//  Rack plate base_w x rack_d (= base_d) x rack_t (6 mm) of two layers:
//    below honeycomb layer (plate_t, honeycomb like the other plates; solid under the
//    foot areas and tenons),
//    above groove layer (tab_h = plate_t) with the narrow grooves.
//  5 columns (fin_tabs) one above the other in the depth direction y, each column with fin_ribs (3) narrow
//  grooves (fin_rib_w + fit wide) SIDE BY SIDE; each groove runs from left to right
//  through (x = rim_w .. base_w - rack_t/2), without interruption after three grooves.
//  This allows fins and watch holders to be positioned freely along the grooves and
//  the spacing between them to be chosen freely. The watch holders use one
//  column each. The grooves are cut only into the upper layer, the groove bottom
//  is the solid lower layer. Three 13.5 x 9 mm cable holes through both layers
//  (at the right fin row, x = watch_row_x(n_slots), under the groove opening of
//  the watch columns 0, 2, 4; big enough for a USB-A plug) let the watch stem
//  cable channels through into the PSU compartment below. Plus eight narrow tenons (deck_tenon_w x
//  tenon_l, grip mm) on the underside for the closed pockets on the
//  top edge of the PSU walls.
//  Installed position: tenons at the bottom; print orientation: flipped (rack_plate_p: tenons on top,
//  grooves at the bottom on the bed; the 2.1-mm grooves are covered by the lower layer
//  as long, straight bridges).
// ======================================================================
// Continuous grooves in the installed position: [x0, y0, x1, y1] per column k and rib j (with clearance fit).
// They run across the full rack width from x = rim_w to x = base_w - rack_t/2.
function rack_groove_x0() = rim_w;
function rack_groove_x1() = base_w - rack_t / 2;
function rack_grooves() =
  [for (k = [0 : fin_tabs - 1], j = [0 : fin_ribs - 1])
    let (y0 = fin_y0 + fin_tab_x(k) + fin_rib_x(j))
    [rack_groove_x0(), y0 - fit / 2, rack_groove_x1(), y0 + fin_rib_w + fit / 2]];

// Rack plate honeycomb (installed position): between the groove blocks of each column
// lies a free band. There the cell rows are placed centred so that
// multiple rows of honeycomb cells fit between the grooves (with smaller cells accordingly
// more, with larger ones fewer). The rings around the grooves (1.5 mm) and the tenons
// remain solid. With the default values this gives 216 open cells in total
// (the end bands are too narrow).
// Return: [cu, cv] per cell.
function rack_hex_centers() =
  let (R = hex_c / sqrt(3), p = hex_c + hex_t, dy = p * sqrt(3) / 2,
       u0 = hex_border, u1 = base_w - hex_border,
       v0 = hex_border, v1 = rack_d - hex_border,
       clr = 0.5, eps = 1e-3,
       av = grow(tenon_rects(deck_tenon_w, tenon_l), 1.5),
       // groove blocks per column in y: [start, end] incl. 1.5 mm border
       blocks = [for (k = [0 : fin_tabs - 1])
         let (ya = fin_y0 + fin_tab_x(k) + fin_rib_x(0) - fit / 2,
              ye = fin_y0 + fin_tab_x(k) + fin_rib_x(fin_ribs - 1) + fin_rib_w + fit / 2)
         [ya - 1.5, ye + 1.5]],
       // free bands between groove blocks (and at the edge if there is room there)
       bands = let (b = [for (i = [-1 : fin_tabs - 1])
         let (lo = i < 0 ? v0 : max(v0, blocks[i][1]),
              hi = i >= fin_tabs - 1 ? v1 : min(v1, blocks[i + 1][0]))
         if (hi - lo > 1e-6) [lo, hi]])
         b,
        maxi = ceil((u1 - u0) / p) + 2,
        // rows are centred in each free band (cv around the band middle);
        // columns are centred in u the same way (half the slack on each side)
        raw = [for (band = bands)
          let (lo = band[0], hi = band[1], H = hi - lo,
               n = (H >= 2 * R + 2 * clr) ? floor((H - 2 * clr - 2 * R) / dy) + 1 : 0,
               mid = (lo + hi) / 2)
          for (r = [0 : n - 1])
            let (cv = mid + (r - (n - 1) / 2) * dy,
                 stag = (r % 2) * p / 2)
            for (i = [0 : maxi])
              let (cu = u0 + hex_t + hex_c / 2 + i * p + stag)
              if (cu - hex_c / 2 >= u0 + hex_t - eps && cu + hex_c / 2 <= u1 - hex_t + eps &&
                  cv - R >= v0 + hex_t - eps && cv + R <= v1 - hex_t + eps)
              [cu, cv]],
        sx = len(raw) ? ((u1 - hex_t) - max([for (c = raw) c[0] + hex_c / 2])) / 2 : 0,
        // keep the u-centring only if it drops no cells (avoid areas)
        cells_at = function(offx)
          [for (c = raw)
            let (cu = c[0] + offx)
            if (cu - hex_c / 2 >= u0 + hex_t - eps && cu + hex_c / 2 <= u1 - hex_t + eps &&
                !any_hit(cu, c[1], R, av))
            [cu, c[1]]])
    len(cells_at(sx)) >= len(cells_at(0)) ? cells_at(sx) : cells_at(0);
module rack_hex_2d() {
  for (c = rack_hex_centers())
    translate([c[0], c[1]]) rotate(30) circle(d = 2 * hex_c / sqrt(3), $fn = 6);
}

// Tenon profile (a = longitudinal direction, z): h downwards from the plate underside, tip chamfered by c
function tenon_poly(a0, a1, h, c) =
  [[a0, 0.5], [a1, 0.5], [a1, -h + c], [a1 - c, -h], [a0 + c, -h], [a0, -h + c]];
// Tenons below a plate (z < 0) at the 8 wall positions: w wide (across the wall), h high
module plate_tenons(h, w = deck_tenon_w) {
  c = 1;                                                        // chamfer of the tenons
  for (r = tenon_rects(w, tenon_l))
    if (r[2] - r[0] > r[3] - r[1])                                 // front/back: profile (x, z), extruded along y
      translate([0, r[3], 0]) rotate([90, 0, 0]) linear_extrude(r[3] - r[1]) polygon(tenon_poly(r[0], r[2], h, c));
    else                                                           // left/right: profile (y, z), extruded along x
      translate([r[0], 0, 0]) rotate([0, 0, 90]) rotate([90, 0, 0]) linear_extrude(r[2] - r[0]) polygon(tenon_poly(r[1], r[3], h, c));
}

module rack_plate() {
  grooves = rack_grooves();
  difference() {
    rbox(base_w, rack_d, rack_t, corner_r)
      if (hex_cut && hex_plate)
        rack_hex_2d();
    // grooves only in the upper layer (z = plate_t .. rack_t); the lower layer remains as the bottom
    for (s = grooves)
      translate([s[0], s[1], plate_t - 0.01])
        cube([s[2] - s[0], s[3] - s[1], tab_h + 1.01]);
    // cable holes for the watch stems: 13.5 x 9 mm through both layers, at the right fin
    // row (x = watch_row_x(n_slots)) under the groove opening of the three watch columns
    // (0, 2, 4); big enough to push a USB-A plug through. Plug the watch holders into the
    // right fin row and their cable (laid into the stem groove) exits into the PSU
    // compartment below
    for (k = watch_slots)
      translate([watch_row_x(n_slots) - watch_cable_hole_x / 2,
                 watch_col_y(k) - watch_stem_chan_yc - watch_cable_hole_y / 2, -0.01])
        cube([watch_cable_hole_x, watch_cable_hole_y, rack_t + 0.02]);
  }
  plate_tenons(grip, deck_tenon_w);
}

// ======================================================================
//  Wall in wall coordinates (print orientation of the printed parts see *_p): x = length, y = height
//  (0 = bottom edge to h; tenons from -tenon_h to 0), z = thickness (0 = outer face,
//  skin at z = t = inside).
//  tpos   = tenon centres along x: tenons on the bottom edge, pockets on the top edge
//  rebate = rebate at both ends (inner half of the thickness) for the side wall
//  slots  = cable slots [[centre x, centre y, width, height], ...] (horizontal or vertical)
//  hex_area = honeycomb area [x0, y0, x1, y1]; [] = [hex_border, hex_border, L - hex_border, h - hex_border]
//             (box side walls: up to 5 mm below the top edge, so that one more honeycomb row has room)
//  slot_gap = spacing of the cells around the slots (only effective if slot_frame = 0)
//  slot_frame = width of the solid border around each slot (> 0: the full honeycomb pattern remains,
//             no cell is omitted; around each slot is a solid frame of this width,
//             which covers the honeycomb webs underneath) - cable walls (psu_wall_front/back)
//  avoid_extra = additional areas [x0, y0, x1, y1] without honeycomb cells (rail, stop block)
//  pocket_w = width of the closed pockets on the top edge (default deck_pocket_w, centred
//             in the wall thickness; material remains on both wall faces)
//  mir = true: mirror image of the wall (right part, same wall coordinates). Tenons, pockets and
//         slots then lie at mirrored positions (x -> L - x) and the honeycomb pattern
//         is mirrored - the values tpos/slots/avoid_extra always describe the left
//         wall. The footprint is axis-symmetric; the rounding tubes are not
//         mirrored (they touch the core only tangentially, mirroring would degenerate them).
// ======================================================================
module wall(L, h, t, tpos, rebate = false, slots = [], hex = true, hex_area = [], avoid_extra = [], mir = false, slot_gap = 1.5, slot_frame = 0, pocket_w = deck_pocket_w, pocket_margin = 1.5) {
  c = 1;                                        // chamfer of the tenons
  ha = len(hex_area) ? hex_area : [hex_border, hex_border, L - hex_border, h - hex_border];
  tp3 = mir ? [for (tp = tpos) L - tp] : tpos;                 // tenons and pockets (3D)
  sl3 = mir ? [for (s = slots) [L - s[0], s[1], s[2], s[3]]] : slots;   // slots (3D)
  // omit cells around the slots (except with frames) and the pockets on the top edge
  avoid = concat(avoid_extra,
    slot_frame > 0 ? [] : [for (s = slots) [s[0] - s[2] / 2 - slot_gap, s[1] - s[3] / 2 - slot_gap, s[0] + s[2] / 2 + slot_gap, s[1] + s[3] / 2 + slot_gap]],
    [for (tp = tpos) [tp - tenon_l / 2 - fit_tenon / 2 - pocket_margin, h - notch_h - pocket_margin, tp + tenon_l / 2 + fit_tenon / 2 + pocket_margin, h + pocket_margin]]);
  difference() {
    union() {
      difference() {
        // core with honeycomb (2D, cut before extruding); honeycomb skin at the top = inside
        rbox(L, h, t, corner_r, edges = no_round) {
          if (hex_cut && hex)
            if (mir) mirror([1, 0, 0]) translate([-L, 0, 0]) hex_2d(ha[0], ha[2], ha[1], ha[3], avoid);
            else hex_2d(ha[0], ha[2], ha[1], ha[3], avoid);
        }
        // blade rebate at the ends: thinner inside, the side wall plugs here.
        // The bottom of the rebate lies 0.3 mm below the centre plane - a ray exactly along
        // that plane would run along the surface (numerically indeterminate, see tube12).
        // It extends only over the wall body (not into the tenons).
        if (rebate)
          for (sx = [0, 1])
            translate([sx ? L - t - fit : -1, 0, t / 2 - 0.3])
              cube([t + fit + 1, h + 1, t + 1]);
      }
      // Border of the cable slots: each slot enlarged by slot_frame (stadium with
      // the same centre and the same length, only wider/taller) as a solid area through
      // the full wall thickness. Adjacent frames overlap and form a continuous web between the holes;
      // the honeycomb cells continue underneath (the full pattern remains).
      if (slot_frame > 0)
        for (s = sl3)
          translate([s[0], s[1], 0]) lslot(s[2] + 2 * slot_frame, s[3] + 2 * slot_frame, t);
      // tenons at the bottom (narrow and centred in the wall thickness; protrude through the plate below into the
      // closed pockets of the wall below)
      for (tp = tp3)
        translate([0, 0, (t - deck_tenon_w) / 2])
          linear_extrude(deck_tenon_w)
            polygon([[tp - tenon_l / 2, 0.5], [tp + tenon_l / 2, 0.5],
                     [tp + tenon_l / 2, -tenon_h + c], [tp + tenon_l / 2 - c, -tenon_h],
                     [tp - tenon_l / 2 + c, -tenon_h], [tp - tenon_l / 2, -tenon_h + c]]);
    }
    // cable slots: 3D through the full thickness (also through the honeycomb skin)
    for (s = sl3)
      translate([s[0], s[1], -1]) lslot(s[2], s[3], t + 2);
    // Closed pockets on the top edge for the tenons of the wall (or rack plate) above:
    // pocket_w wide and centred in the wall thickness, material remains on both wall faces.
    for (tp = tp3)
      translate([tp - tenon_l / 2 - fit_tenon / 2, h - notch_h, (t - pocket_w) / 2])
        cube([tenon_l + fit_tenon, notch_h + 1, pocket_w]);
  }
}

// ======================================================================
//  The individual walls (wall coordinates; print orientation = *_p). All walls have
//  tenons on the bottom edge and pockets on the top edge; the PSU walls
//  carry the same full-area honeycomb pattern (at 45 mm three rows). The two
//  cable walls (front USB, back C7 right) are normal honeycomb walls with the
//  slots punched into them (see psu_wall_front / psu_wall_back).
// ======================================================================
module wall_back()       { wall(base_w - 2 * rim_w, dw_h, wall, tp_long_o, true); }          // drawer box, back
// drawer box, left/right - with rail (with rollers or pull-out stop) and stop block
// (pull-out stop) on the inner face = top side in print orientation; wall coordinates, see wall).
// Rail: wall y = rail_z - plate_t (station z - plate thickness), over the full length. Stop block:
// wall x up to stop_x1, wall y from stop_y0 (catches the catch tab of the drawer bottom, starts at the plate top).
// r = true: right part - mirror image of the left part with the same wall coordinates (outer face z = 0,
// skin on top): tenons, pockets and stop block are counted from the back (x -> L - x). In the assembly
// it is mounted rigidly (stand_right) and thus meets the same positions as the left part.
// The right walls must be separate printed parts: tenons, stop block and forks are not
// symmetrical about the wall centre - a merely rotated second copy of the left part would not fit.
function rail_avoid() =
  let (L = side_open)
    concat(with_rails ? [[-1, rail_z - plate_t - 1, L + 1, rail_z - plate_t + rail_h + 1]] : [],   // rail: no additional border, the cell size hex_t is enough
           with_stop  ? grow([[stop_x1 - stop_len, stop_y0, stop_x1, stop_y0 + stop_h]], 1.5) : []);
module wall_side_dir(r = false) {
  L  = side_open;
  rail_l = base_d - 2 * rim_w - wall - chan_slack;   // up to 0.3 mm before the back wall inner face
  // honeycomb area up to notch_h + hex_t (5 mm) below the wall top edge: so the wall carries 11 instead of 10 rows
  // (top row 85.3 mm above the bottom edge, 11.7 mm border below the wall top edge). The pockets on
  // the top edge remain free (avoid in wall); rail and stop block remain omitted (rail_avoid).
  hex_area = [hex_border, hex_border, L - hex_border, dw_h - notch_h - hex_t];
  union() {
    wall(L, dw_h, wall, tp_side_o, false, [], true, hex_area, rail_avoid(), r);
    if (with_rails)
      translate([r ? L - rail_l : 0, rail_z - plate_t, wall]) cube([rail_l, rail_h, rail_w]);       // rail, ends before the back wall
    if (with_stop)
      translate([r ? L - stop_x1 : stop_x1 - stop_len, stop_y0, wall]) cube([stop_len, stop_h, rail_w]);   // stop block
  }
}
module wall_side()            { wall_side_dir(false); }                                 // left side wall
module wall_side_r()          { wall_side_dir(true); }                                  // right side wall (mirror image)
// The four PSU walls carry closed pockets on the top edge like all walls
// (default deck_pocket_w) for the narrow tenons of the rack plate or of the wall above.
// Front wall: USB-C slots (one per slot, centred on the wall); back wall:
// mains cable hole (C7) on the right; left and right walls are the same smooth honeycomb part (psu_wall_side),
// the right one is rotated by 180 degrees about the vertical axis in the assembly (stand_right).
// Honeycomb area of the PSU walls: up to notch_h + hex_t below the top edge (like the
// drawer box side walls), so the walls carry one more honeycomb row (4 instead of 3 at
// pw_h = 45). The pockets on the top edge remain free (avoid in wall, pocket_margin
// 1.0 mm instead of 1.5 mm so the top row fits); the cable slots keep their solid
// frames (slot_frame).
function psu_hex_area(L) = [hex_border, hex_border, L - hex_border, pw_h - notch_h - hex_t + 1.0];
module psu_wall_front() {
  L = base_w - 2 * rim_w;
  // rebate at the ends (rebate = true) for the side walls; full honeycomb wall with solid frame around the holes
  wall(L, pw_h, wall, tp_long_o, true, usb_slot_list(), true, psu_hex_area(L), [], false, 1.5, cable_frame, deck_pocket_w, 1.0);   // PSU box, front (USB)
}
module psu_wall_back() {
  L = base_w - 2 * rim_w;
  wall(L, pw_h, wall, tp_long_o, true, c7_slot_list(), true, psu_hex_area(L), [], false, 1.5, cable_frame, deck_pocket_w, 1.0);    // PSU box, back (C7 right)
}
module psu_wall_side()   { wall(side_closed, pw_h, wall, tp_side_c, false, [], true, psu_hex_area(side_closed), [], false, 1.5, 0, deck_pocket_w, 1.0); }  // PSU box, left and right (same part)

// ======================================================================
//  Fin in print orientation: blade x = 0..fin_len, y = fin_base_h..fin_base_h+h, z = 0..fin_t;
//  foot: fin_tabs columns x = fin_tab_x(k)..+fin_tab_l, each column fin_ribs narrow
//  ribs (x = fin_rib_x(j)..+fin_rib_w, length fin_foot_d in z, height fin_foot_h) on
//  the print bed, above them a foot plate (y = fin_foot_h..fin_base_h + fin_overlap,
//  z = 0..fin_foot_d) on the deck. In the rack the ribs plug into the continuous
//  grooves of the upper rack layer (fin_rib_w + fit wide, full rack depth); the
//  foot plates rest on the deck top. In the installed position the ribs run
//  in y (front-back), the fin can be slid freely along the grooves.
//  Roundings: The two upper corners of the blade (side profile) are rounded with
//  fin_r. Its top edge and end edges get the edge fillet fin_er (full rounding =
//  half the fin thickness) only when no cable clamp is fitted; with the cable
//  clamp (default) the top edge where the clamp sits stays sharp across the blade
//  thickness, the end edges are sharp as well, and the front upper corner (under
//  the clamp) is sharp in the side profile too, so the clamp's saddle has full
//  contact with the blade top edge. The bottom edge remains sharp.
// ======================================================================
// Points of the side profile reduced by re (centreline of the edge rounding),
// bottom edge remains at y = 0 (support). With sharp_front (cable clamp fitted) the front
// upper corner is a sharp 90-degree corner instead of the rounded arc, so the clamp's
// saddle has full contact with the blade top edge; only the back upper corner stays rounded.
function fin_profile(L, h, rr0, re, sharp_front = false, n = 8) =
  let (rr = max(rr0, re), R = rr - re, m = R > 0.01 ? n : 0, q = 90 / max(m, 1), cy = h - rr,
       sharp = sharp_front && re <= 0.01)
    concat([[re, 0], [L - re, 0]],
           m > 0 ? [for (k = [0 : m]) [L - rr + R * cos(k * q), cy + R * sin(k * q)]] : [[L - re, cy]],
           sharp ? [[0, h]] :
                   m > 0 ? [for (k = [0 : m]) [rr - R * sin(k * q),     cy + R * cos(k * q)]] : [[re, cy]]);

// Fin blade with rounded edges (simple primitives only): core, tubes at the
// end edges and the top edge, quarter rings at the rounded upper corners.
// The bottom edge remains sharp and full thickness - the fin stands on the plate with it.
// An optional 2D child (hex_2d) is cut out of the core before extruding.
// skin_top: side of the honeycomb skin (see core) - true = z = fin_t (back side in the rack).
module fin_blade(L, h, t, rr, re, skin_top = true, sharp_front = false) {
  if (re > 0.01) {
    rr = max(rr, re);                                            // corner centres = corners of the reduced footprint
    R  = rr - re;
    cy = h - rr;
    core(fin_profile(L, h, rr, re, sharp_front), t, skin_top) {
      if ($children > 0) for (i = [0 : $children - 1]) children(i);
    }
    tube_y(re, 0, cy, re, t / 2);                                   // end edges
    tube_y(re, 0, cy, L - re, t / 2);
    tube_x(re, rr, L - rr, h - re, t / 2);                          // top edge
    if (R > 0.01) { torus_seg(R, re, rr, cy, t / 2, 90); torus_seg(R, re, L - rr, cy, t / 2, 0); }
    else { translate([rr, cy, t / 2]) sphere(d = t, $fn = 12); translate([L - rr, cy, t / 2]) sphere(d = t, $fn = 12); }
  } else
    core(fin_profile(L, h, rr, 0, sharp_front), t, skin_top) {
      if ($children > 0) for (i = [0 : $children - 1]) children(i);
    }
}

// Cross-section of the cable clamp body (2D, ring centre at origin): slim circle; the slot
// cuts the opening towards +y (the lips are the two arms of the C-ring). In the new
// arrangement side by side the ring sits between two devices; the round cross-section fits into the
// narrow wedge above the fin, without the shoulders of a flat head (width remains 2*ro).
module fin_clip_body_2d() {
  circle(d = 2 * fin_holder_ro(), $fn = 72);
}
// Cutout: cable channel and slot towards +y. The slot width fin_holder_neck is smaller than the channel:
// the cable snaps in between the lips.
module fin_clip_cut_2d() {
  ri = fin_holder_d / 2;
  ro = ri + fin_holder_wall;
  union() {
    circle(d = 2 * ri, $fn = 72);
    translate([-fin_holder_neck / 2, 0]) square([fin_holder_neck, ro + 1]);
  }
}
// Ring body (body = true) or cutout (false) along print-orientation x (length len):
// 2D x (blade thickness) -> print-orientation z, 2D y (height, opening upwards) -> print-orientation y.
module fin_clip_extrude(len, body) {
  rotate([90, 0, 90]) linear_extrude(len) rotate(-90) if (body) fin_clip_body_2d(); else fin_clip_cut_2d();
}
// Position of the clamp in print orientation (all fins identical): at the front of the blade (x = -nose .. +length), ring centre (y, z) from the functions above
// Ring body at its position (for the test holder_pad)
module fin_ring_body(h, shift = 0) { translate([fin_holder_xc0(), fin_holder_yc(h), fin_holder_zc(shift)]) fin_clip_extrude(fin_holder_len, true); }

// Fin in print orientation with cable clamp on top of the top edge at the front end (installed position), lengthwise to the fin
// (print-orientation x = fin length -> installed-position y; print-orientation z = fin_t = back side in the installed position), channel
// parallel to the fin length, opening upwards.
// shift: offset of the clamp to the right (in print orientation +z; devices lean left and right against the fin, see fin_holder_shift).
// ring = false: blade and saddle only (check of the anchoring).
module fin(h, ring = true, shift = 0) {
  ro  = fin_holder_ro();
  // Edge fillet of the blade across its thickness. With the cable clamp fitted the top edge
  // under the clamp (and the end edges) stay sharp, and the front upper corner in the blade
  // plane is sharp too, so the clamp's saddle has full contact with the blade top edge;
  // only the back upper corner keeps the fin_r rounding.
  re  = round_edges && !with_holder ? min(fin_er, fin_t / 2) : 0;
  xc0 = fin_holder_xc0();
  yc  = fin_holder_yc(h);
  zc  = fin_holder_zc(shift);
  difference() {
    union() {
      // honeycomb cells in the blade (2D in the core), full height [0, h]:
      // hex_centers centres the rows in the blade height (equal margins top and
      // bottom), one more row than with the former foot/cap margins.
      translate([0, fin_base_h, 0]) fin_blade(fin_len, h, fin_t, fin_r, re, sharp_front = with_holder) {
        if (hex_cut && h > hex_c + 3 * hex_t)
          hex_2d(hex_border, fin_len - hex_border, 0, h);
      }
      for (k = [0 : fin_tabs - 1]) {                                           // foot per column: foot plate + narrow ribs
        x0 = fin_tab_x(k);
        // foot plate extends fin_overlap above fin_base_h so that it overlaps the blade (one closed shell)
        translate([x0, fin_foot_h, 0]) cube([fin_tab_l, fin_flange_t + fin_overlap, fin_foot_d]);
        // three narrow ribs side by side, in print orientation along z (foot depth 12 mm);
        // fin_rib_embed connects them fully to the foot plate, fin_rib_inset keeps the
        // end edges of the ribs clear of the foot plate end edges
        for (j = [0 : fin_ribs - 1])
          translate([x0 + fin_rib_x(j), 0, fin_rib_inset])
            cube([fin_rib_w, fin_foot_h + fin_rib_embed, fin_foot_d - 2 * fin_rib_inset]);
      }
      if (with_holder) {
        // Saddle in the blade plane: fills the honeycomb cells under the ring and connects the ring to the
        // blade (up to the ring centre), runs beyond the blade end (nose under the ring).
        // It follows the offset of the ring (shift) so that its front side remains behind the back face
        // of a device leaning against the fin top edge.
        translate([xc0, yc - ro, shift]) cube([fin_holder_len, ro, fin_t]);
        // ring: sits on the fin top edge, opening upwards
        if (ring) fin_ring_body(h, shift);
      }
    }
    // cable channel and slot
    if (with_holder && ring)
      translate([xc0 - 1, yc, zc]) fin_clip_extrude(fin_holder_len + 2, false);
  }
}
module fin_std()  { fin(fin_h, shift = fin_holder_shift_std()); }
module fin_tab()  { fin(fin_h_tab, shift = fin_holder_shift_tab()); }
// Fin behind slot i - 1 in print orientation: tall behind a tablet slot (fin_rear), otherwise standard fin (fin)
module fin_i(i)   { fin(fin_h_i(i), shift = fin_holder_shift(i)); }
// Height of the fin printed part in print orientation (with clamp above the fin top edge) - space requirement in the layout
function fin_part_h(h) = fin_base_h + h + (with_holder ? fin_holder_top() : 0);

// ======================================================================
//  Drawer (drawer coordinates: x as box, front panel y = 0..4,
//  body y = 4..149, bottom z = 0..3). All parts in print orientation.
// ======================================================================
// Handle of the front panel (separate print part): bar on the front side, length along X,
// rectangular 8 mm high with rounded front corners in plan view; flat back face against the
// front panel. Two press-fit pegs on the back face engage blind pockets in the front panel.
// Printed lying on its flat lower side (drawer_handle_p): body with vertical walls, pegs
// rising from the bed - no supports. In the assembly local x = along the bar, y = height
// above the lower edge, z = distance in front of the front panel (back face z = 0,
// pegs extend to z = -handle_peg_l into the front panel).
function handle_x0() = (panel_w - handle_w) / 2;
function handle_rect() = [handle_x0() - 1.5, handle_y - handle_h / 2 - 1.5,
                          handle_x0() + handle_w + 1.5, handle_y + handle_h / 2 + 1.5];
function handle_peg_xs() = [for (x = handle_peg_x) handle_x0() + x];   // peg centres in front panel x
// Blind pockets in the front face for the handle pegs (press fit: smaller than the pegs by handle_grip per side)
function handle_socket_rects() =
  [for (xc = handle_peg_xs())
     let (sw = handle_peg_w - 2 * handle_grip, sh = handle_peg_h - 2 * handle_grip,
          y0 = handle_y - handle_h / 2 + handle_grip)
       [xc - sw / 2, y0, xc + sw / 2, y0 + sh]];
module drawer_handle() {
  // body: footprint in X/Z (rounded front corners) extruded over the height Y
  translate([0, handle_h, 0]) rotate([90, 0, 0])
    linear_extrude(handle_h)
      polygon(rrect4(0, 0, handle_w, handle_d, 0, 0, handle_r, handle_r));
  // pegs on the back face (z = -handle_peg_l .. 0, slightly overlapping into the body)
  for (xc = handle_peg_x)
    translate([xc - handle_peg_w / 2, 0, -handle_peg_l])
      cube([handle_peg_w, handle_peg_h, handle_peg_l + 0.1]);
}
// Applied divider clamp strip (2D footprint in the wall plane): block around the divider slot
// at xc, height centre zc in drawer coordinates (mapped to the wall's local y by + yoff).
// The slot follows the former groove profile: narrow press fit in the clamp band, wider with
// clearance above and below, with lead-in tapers; material remains on both sides of the slot.
module div_clamp_strip_2d(xc, zc, yoff = 0) {
  e = div_band / 2 + div_taper;
  w = div_w / 2 + div_strip_w;
  zlo = zc - e;
  zhi = zc + e;
  zs = div_z_levels(zlo, zhi);
  difference() {
    translate([xc - w, zlo + yoff]) square([2 * w, 2 * e]);
    polygon(concat([for (z = zs) [xc - div_hw(z), z + yoff]],
                   [for (i = [len(zs) - 1 : -1 : 0]) [xc + div_hw(zs[i]), zs[i] + yoff]]));
  }
}
// All three clamp strips (bottom/middle/top) of one wall, extruded from ez0 over ed;
// xoff shifts the positions in wall x, yoff maps drawer z to the wall's local y.
module div_clamp_strips(xoff = 0, yoff = 0, ez0 = 0, ed = 1) {
  translate([0, 0, ez0]) linear_extrude(ed)
    for (k = [1 : div_slots], i = [0 : 2])
      translate([xoff, 0]) div_clamp_strip_2d(div_x(k), div_clamp_z(i), yoff);
}
// Floor pockets (front and back pair) for the two divider feet at position k:
// rectangles [x0, y0, x1, y1] in drawer-bottom coordinates
function div_pocket_rects(k) =
  let (x = div_x(k), hw = div_cw / 2,
       uf = div_foot_m + div_pk_u, ub = body_d - dwt - div_foot_m)
  [[x - hw, div_foot_m, x + hw, uf], [x - hw, ub - div_pk_u, x + hw, ub]];
function div_pocket_avoid() = [for (k = [1 : div_slots], r = div_pocket_rects(k)) r];
// Front panel 229 x 96 x 4: outer/front face z = 4, inner skin z = 0.
// Continuous honeycomb (openings face front, 1-layer skin on the inside) with applied divider
// clamp strips on the inner skin (protruding into the drawer, z < 0) and a separate handle
// (drawer_handle) plugged onto the front face. Pockets in the back side: two vertical for the
// side walls, one horizontal at the bottom edge of the bottom for its tongue (pk_d deep).
// Blind press-fit pockets in the front face for the handle pegs (inside the solid mounting pad
// behind the handle). Prints with the front face on the bed (drawer_front_p).
module drawer_front() {
  pk  = lift - (with_rollers ? panel_gap : 0);          // offset of the pockets: side walls stand this much higher than the front panel
  yb  = lift - (with_rollers ? panel_gap : 0);         // bottom edge of the drawer bottom in front panel coordinates
  xl  = dx0 - 0.5 - fit / 2;                            // pocket stop on the left (front panel x = box x - 0.5)
  xr  = dx0 + body_w - dwt - 0.5 - fit / 2;             // pocket start on the right
  pockets = [[xl, d_front - fit / 2 + pk, xl + dwt + fit, body_h + fit / 2 + pk],      // side wall left
             [xr, d_front - fit / 2 + pk, xr + dwt + fit, body_h + fit / 2 + pk],      // side wall right
             [xl + dwt + fit, yb - fit / 2, xr, yb + dt + fit / 2]];                   // tongue of the bottom
  difference() {
    union() {
      // inner skin at z = 0 (back face = drawer inside), 1 layer, independent of wall_style
      rbox(panel_w, panel_h, panel_t, corner_r, flat = true, skin_top = false, sk = drawer_skin_t) {
        if (hex_cut)
          hex_2d(hex_border, panel_w - hex_border, hex_border, panel_h - hex_border,
                 concat(grow(pockets, 1.5), [handle_rect()]));
      }
      // applied divider clamp strips on the inner skin (overlap 0.1 mm into the skin)
      div_clamp_strips(dx0 - 0.5, pk, -div_strip_t, div_strip_t + 0.1);
    }
    for (p = pockets)                                                  // pockets in the back side
      translate([p[0], p[1], -1]) cube([p[2] - p[0], p[3] - p[1], pk_d + 1]);
    for (r = handle_socket_rects())                                    // blind handle peg pockets in the front face
      translate([r[0], r[1], panel_t - handle_socket_d])
        cube([r[2] - r[0], r[3] - r[1], handle_socket_d + 1]);
  }
}

// Bottom body_w x body_d x 3 with groove on the top side (left, right, back) and tongue at the
// front edge (lies in the pocket of the front panel: the bottom plugs into the front panel, nothing is just
// glued on). With rollers: open slots at the side edges for the forks of the side walls
// and catch tabs at the rear corners (pull-out stop against the stop blocks).
module drawer_bottom() {
  difference() {
    union() {
      // inner skin (top face = drawer inside), 1 layer, independent of wall_style
      rbox(body_w, body_d, dt, 3, edges = no_round, sk = drawer_skin_t) {
        if (hex_cut) hex_2d(hex_border, body_w - hex_border, hex_border, body_d - hex_border, div_pocket_avoid());
      }
      // Tongue: in the plane of the bottom, reaches (pk_d - fit) in front of the front edge into the front panel pocket,
      // between the side walls (fit clearance each)
      translate([dwt + fit, -(pk_d - fit), 0]) cube([body_w - 2 * dwt - 2 * fit, pk_d - fit + 1, dt]);
      if (with_stop)
        for (sx = [0, 1])                                                    // catch tabs
          translate([sx ? body_w : -catch_w, body_d - catch_len, 0]) cube([catch_w, catch_len, dt]);
    }
    translate([0, 0, dt - chan_d]) {
      cube([dchan_w, body_d, chan_d + 1]);                                         // left
      translate([body_w - dchan_w, 0, 0]) cube([dchan_w, body_d, chan_d + 1]);      // right
      translate([0, body_d - dchan_w, 0]) cube([body_w, dchan_w, chan_d + 1]);     // back
    }
    if (with_rollers)
      for (ry = roller_y, sx = [0, 1])                                              // fork slots
        translate([sx ? body_w - dwt - fit / 2 : -1, ry - panel_t - fork_w / 2 - fit / 2, -1])
          cube([dwt + fit / 2 + 1, fork_w + fit, dt + 2]);
    for (k = [1 : div_slots], r = div_pocket_rects(k))                              // divider clamp pockets (feet)
      translate([r[0], r[1], dt - div_pk_d]) cube([r[2] - r[0], r[3] - r[1], div_pk_d + 1]);
  }
}

// Side wall dside_len x d_h x 3 (outer face z = 0; print orientation flipped with the skin on the print bed: drawer_side_p).
// With rollers: two forks (printed in one piece, in the wall plane) below the bottom edge with hole
// for the roller hub; the roller centre lies fork_cy below the bottom edge (height).
// r = true: right part (mirror image of the left part, same wall coordinates: outer face z = 0, skin
// on top) - the forks are counted from the back and the honeycomb pattern is mirrored (the footprint with its
// rounding is axis-symmetric and remains untouched). In the assembly mounted rigidly (drawer_right_placed).
module drawer_side_dir(r = false) {
  fx = [for (ry = roller_y) r ? dside_len - (ry - d_front) : ry - d_front];   // fork centres (depth direction)
  // Honeycomb up to notch_h + hex_t below the top edge (like the PSU walls), plus 0.5 mm
  // so the extra row fits at d_h = 92: 11 instead of 10 rows. The top 6 mm stay solid
  // (grip zone of the lid legs, 3 mm tall).
  hy1 = d_h - notch_h - hex_t + 0.5;
  difference() {
    union() {
      // inner skin (z = dwt = drawer inside), 1 layer, independent of wall_style
      rbox(dside_len, d_h, dwt, 3, edges = top_round, sk = drawer_skin_t) {
        if (hex_cut) {
          if (r) mirror([1, 0, 0]) translate([-dside_len, 0, 0]) hex_2d(hex_border, dside_len - hex_border, hex_border, hy1);
          else hex_2d(hex_border, dside_len - hex_border, hex_border, hy1);
        }
      }
      if (with_rollers)
        for (x = fx)
          translate([x, 0, 0]) linear_extrude(dwt)
            hull() {
              for (sx = [-1, 1]) translate([sx * (fork_w / 2 - 3), -fork_drop + 3]) circle(3);
              translate([-fork_w / 2, 0]) square([fork_w, 0.5]);
            }
    }
    if (with_rollers)
      for (x = fx)
        translate([x, fork_cy, -1]) cylinder(d = fork_hole, h = dwt + 2);
  }
}
module drawer_side()      { drawer_side_dir(false); }                                  // left side wall
module drawer_side_r()    { drawer_side_dir(true); }                                   // right side wall (mirror image)

// Back wall 208 x 92 x 3 with rebates at the ends (inside) for the side walls.
// Bottom of the rebate 0.3 mm below the centre plane (see wall).
// Continuous honeycomb (openings face outside, 1-layer inner skin at z = dwt) with applied
// divider clamp strips on the inner skin (protruding into the drawer). Prints with the outer
// face on the bed (drawer_back_p): honeycomb, skin, then the clamp strips on top; the rebates
// open upward and no longer float, so no supports are needed.
module drawer_back() {
  hy1 = d_h - notch_h - hex_t + 0.5;   // honeycomb up to 5 mm below the top edge: one more row (see drawer_side_dir)
  difference() {
    union() {
      // inner skin (z = dwt = drawer inside), 1 layer, independent of wall_style
      rbox(body_w, d_h, dwt, 3, edges = top_round, sk = drawer_skin_t) {
        if (hex_cut) hex_2d(hex_border, body_w - hex_border, hex_border, hy1);
      }
      // applied divider clamp strips on the inner skin (overlap 0.1 mm into the skin)
      div_clamp_strips(0, -dz0, dwt - 0.1, div_strip_t + 0.1);
    }
    for (sx = [0, 1])
      translate([sx ? body_w - dwt - fit : -1, -1, dwt / 2 - 0.3])
        cube([dwt + fit + 1, d_h + 2, dwt + 1]);
  }
}

// Open lid in print orientation (drawer-bottom coordinates: x 0..body_w, y 0..body_d,
// legs on the bed, web on top): U-shaped channel frame over the side and back wall
// tops, front open. The slot (wall thickness + fit per side) slides over the 3 mm wall
// tops; the legs grip the inner and outer faces, the web bridges the slot (3.2 mm)
// when printing flat. In the assembly the lid sits on the wall tops (z = lift + body_h).
module drawer_lid() {
  slot = dwt + 2 * fit;                       // channel slot over the wall top
  // Side rails: channel along y from lid_y0 to the back wall inner face
  for (sx = [0, 1]) {
    xo = sx ? body_w - dwt - fit : -fit;      // outer edge of the slot
    translate([xo - lid_leg_w, lid_y0, 0]) cube([lid_leg_w, body_d - dwt - lid_y0, lid_leg_h]);
    translate([xo + slot, lid_y0, 0]) cube([lid_leg_w, body_d - dwt - lid_y0, lid_leg_h]);
    translate([xo - lid_leg_w, lid_y0, lid_leg_h]) cube([slot + 2 * lid_leg_w, body_d - dwt - lid_y0, lid_web_t]);
  }
  // Back rail: channel along x over the back wall top (full width, corners included)
  yo = body_d - dwt - fit;                    // outer edge of the slot
  xw = body_w + 2 * fit + 2 * lid_leg_w;      // from the left outer leg to the right outer leg
  translate([-lid_leg_w - fit, yo - lid_leg_w, 0]) cube([xw, lid_leg_w, lid_leg_h]);
  translate([-lid_leg_w - fit, yo + slot, 0]) cube([xw, lid_leg_w, lid_leg_h]);
  translate([-lid_leg_w - fit, yo - lid_leg_w, lid_leg_h]) cube([xw, slot + 2 * lid_leg_w, lid_web_t]);
}

// Drawer divider in print orientation (flat on the bed): x = drawer depth (drawer-bottom
// coordinates y), y = height above the drawer bottom top face, z = plate thickness 0..div_t.
// The plate spans div_y0 .. div_y1 (ends between the applied clamp strips on the front panel
// and back wall inner skins, with a small clearance to the skins) and has
// height div_h with rounded top corners; two feet (div_foot_len x div_foot_h) below the bottom
// edge sit in the press-fit floor pockets of the drawer bottom. Honeycomb core (hex_c / hex_t,
// hex_border solid border) is cut only through the middle layer, leaving a 1-layer skin on both
// faces (hex_skin each, independent of drawer_skin). In the drawer it stands vertical
// (drawer_divider_placed) and splits the interior left/right at one of div_slots positions.
module divider() {
  rr = 3;
  hs = hex_skin;
  difference() {
    linear_extrude(div_t) {
      polygon(rrect4(div_y0, 0, div_y1, div_h, 0, 0, rr, rr));
      translate([div_foot_m + div_fit, -div_foot_h]) square([div_foot_len, div_foot_h + 0.01]);
      translate([body_d - dwt - div_foot_m - div_fit - div_foot_len, -div_foot_h])
        square([div_foot_len, div_foot_h + 0.01]);
    }
    if (hex_cut)
      translate([0, 0, hs]) linear_extrude(div_t - 2 * hs)
        hex_2d(div_y0 + hex_border, div_y1 - hex_border, hex_border, div_h - hex_border);
  }
}

// ======================================================================
//  Roller in print orientation: disc (roller_d x roller_t) on the print bed,
//  hub (hub_d, bore hub_bore) upwards, at the end the mushroom head (cap_d) with
//  chamfer. In the drawer the hub runs in the fork hole (fork_hole) of the
//  side wall; the mushroom head behind the fork holds the roller. The thin
//  hub wall (0.8 mm) stretches over the mushroom head when inserted.
// ======================================================================
module roller() {
  h1 = roller_t + hub_len - cap_h - cap_ch;        // start of the mushroom chamfer
  difference() {
    union() {
      cylinder(d = roller_d, h = roller_t);                                  // disc
      translate([0, 0, roller_t]) cylinder(d = hub_d, h = h1 - roller_t);     // hub
      translate([0, 0, h1]) cylinder(d1 = hub_d, d2 = cap_d, h = cap_ch);    // mushroom chamfer
      translate([0, 0, h1 + cap_ch]) cylinder(d = cap_d, h = cap_h);          // mushroom head
    }
    translate([0, 0, -1]) cylinder(d = hub_bore, h = roller_t + hub_len + 2);  // bore (0.8 mm wall)
  }
}

// ======================================================================
//  Devices: stand side by side, each on its long edge, and lean to the right
//  against the fin on the right (fin i + 1); the right face rests on the
//  top edge of the right fin.
// ======================================================================
function lean(D, hf, T, th = 0, n = 0) =
  (n > 25) ? th : lean(D, hf, T, atan((D - T * cos(th)) / hf), n + 1);

module device_at(i, d, z0) {
  hf = fin_h_i(i + 1);                          // fin height to the right of the slot (tall behind a tablet slot)
  th = lean(slots[i], hf, d[2]);                  // lean angle (clear slot width between the blades)
  x0 = fx(i + 1) - hf * tan(th);                // x of the lower right edge (on the deck)
  y0 = (base_d - d[0]) / 2;                     // centred in the depth direction (y); longer devices protrude at the front/back
  translate([x0, y0, z0])
    rotate([0, th, 0])
      translate([-d[2], 0, 0])
        cube([d[2], d[0], d[1]]);
}

module devices(z0) {
  for (i = [0 : n_slots - 1]) {
    d = dev_dims(i < len(slot_dev) ? slot_dev[i] : "none");
    if (d[0] > 0) color("#3d4450") device_at(i, d, z0);
  }
}

// ======================================================================
//  Assembly: the parts are only stood up from the print orientation.
// ======================================================================
// Wall placement: outer face (print orientation z = 0) faces outwards, in the plate rim.
// back:  outer face at y = base_d - rim_w
// front: outer face at y = rim_w   (mirroring of the thickness)
// left:  outer face at x = rim_w, start at box y = y0
// right: outer face at x = base_w - rim_w, start at box y = y0. The part is the mirror image
//        of the left one (wall_side_r / psu_wall_side, see wall with mir = true) and is mounted rigidly:
//        placed like the left one, but additionally rotated by 180 degrees about its vertical axis (rotate([0, 180, 0])) - skin inside, tenons on top,
//        its start (x = 0) lies at the back. L = part length (side_open or side_closed).
module stand_back()        { translate([rim_w, base_d - rim_w, 0]) rotate([90, 0, 0]) children(); }
module stand_front()       { translate([rim_w, rim_w, 0]) rotate([90, 0, 0]) mirror([0, 0, 1]) children(); }
module stand_left(y0)      { translate([rim_w, y0, 0]) rotate([0, 0, 90]) rotate([90, 0, 0]) children(); }
module stand_right(y0, L)    { translate([base_w - rim_w, y0, 0]) rotate([0, 0, 90]) rotate([90, 0, 0]) rotate([0, 180, 0]) translate([-L, 0, 0]) children(); }

// Walls of a box, wall bottom edge at z (individual modules also for test scripts)
module wall_back_placed(z, closed)  { translate([0, 0, z]) stand_back()  { if (closed) psu_wall_back(); else wall_back(); } }
module wall_front_placed(z, closed) { translate([0, 0, z]) stand_front() { if (closed) psu_wall_front(); else wall_back(); } }
module wall_left_placed(z, closed)  { translate([0, 0, z]) stand_left(closed ? yf_closed : rim_w)  { if (closed) psu_wall_side(); else wall_side(); } }
module wall_right_placed(z, closed) { translate([0, 0, z]) stand_right(closed ? yf_closed : rim_w, closed ? side_closed : side_open) { if (closed) psu_wall_side(); else wall_side_r(); } }
module walls_long(z, closed)  { wall_back_placed(z, closed); if (closed) wall_front_placed(z, closed); }   // front + back
module walls_sides(z, closed) { wall_left_placed(z, closed); wall_right_placed(z, closed); }            // left + right
module box_walls(z, closed)   { walls_long(z, closed); walls_sides(z, closed); }
// Wall bottom edge of a level with plate bottom edge level_z: the wall stands on the plate top
function walls_z(level_z) = level_z + plate_t;
// Level heights (plate bottom edge) for assembly and test scripts
function drawer_level_z(k) = k * drawer_h;            // k-th drawer level (k from 0)
function psu_level_z()    = drawer_levels * drawer_h; // PSU level
function rack_z()         = psu_level_z() + psu_h;    // rack plate (bottom edge)
function plate_top(level_z) = level_z + plate_t;      // plate top
function rack_top(level_z)  = level_z + rack_t;        // deck top of the rack plate
// Installed position of the rack parts (fins, watch holders): foot ribs at the bottom (fit above the groove bottom),
// foot plates rest on the deck top (rack_z + rack_t).
function rack_parts_z(level_z) = level_z + plate_t + fit;
// Base plate in installed position at level_z: its top lies at level_z + plate_t like any plate
module base_plate_at(z) { translate([0, 0, z + plate_t - base_t]) base_plate(); }

// Drawer level: base plate (lowest level) or plate + walls (open at the front)
module drawer_level(z, base = false) {
  lift = explode ? 25 : 0;
  color("#d3d9de") if (base) base_plate_at(z); else translate([0, 0, z]) plate();
  color("#c3cad1") translate([0, 0, lift]) box_walls(walls_z(z), false);
}

// PSU level: base plate + 4 walls
module psu_level(z) {
  lift = explode ? 25 : 0;
  color("#d3d9de") translate([0, 0, z]) plate();
  color("#c3cad1") translate([0, 0, lift]) box_walls(walls_z(z), true);
}

// Rack: plate + fins (fin behind a tablet slot tall)
module rack(z) {
  lift = explode ? 25 : 0;
  color("#d3d9de") translate([0, 0, z]) rack_plate();
  color("#c3cad1") translate([0, 0, lift]) rack_fins(z);                     // ribs plug into the grooves, foot plates rest on the deck
}
// All fins are identical: print-orientation x = 0 (clamp end) lies at the front in the installed position (y = fin_y0),
// the clamp sits on the fin top edge and protrudes to the right into the next slot; the blade length
// runs in the depth direction (y). If watch_row is set (1..n_slots+1), the fin of this row is
// omitted and replaced by the three watch holders in columns 0, 2 and 4 (depth direction).
module rack_fins(z) {
  zp = rack_parts_z(z);
  for (i = [0 : n_slots])
    if (watch_row <= 0 || i != watch_row - 1)
      translate([fx(i), fin_y0, zp]) rotate([0, 0, 90]) rotate([90, 0, 0]) fin_i(i);
  if (watch_row > 0) watch_row_at(zp, watch_row - 1);
}
// A single fin in installed position at freely chosen x position (for the test fin_free)
module fin_placed(x, z = rack_z(), h = fin_h, shift = 0) {
  translate([x, fin_y0, rack_parts_z(z)]) rotate([0, 0, 90]) rotate([90, 0, 0]) fin(h, shift = shift);
}

// Drawer in assembly (front panel lies 4 mm in front of the box)
module drawer_placed(z) {
  color("#b9c0c7") translate([0, 0, z]) drawer_assembly();
}
module drawer_front_placed(e = 0)  { translate([0.5, panel_t - e, with_rollers ? panel_gap : 0]) rotate([90, 0, 0]) drawer_front(); }   // front panel
module drawer_handle_placed(e = 0) { translate([0.5, panel_t - e, with_rollers ? panel_gap : 0]) rotate([90, 0, 0])
                                       translate([handle_x0(), handle_y - handle_h / 2, panel_t]) drawer_handle(); }   // separate handle plugged into the front panel
module drawer_bottom_placed(e = 0) { translate([dx0, panel_t, lift - e]) drawer_bottom(); }                                           // bottom
module drawer_left_placed(e = 0)   { translate([dx0 - e, d_front, dz0 + lift]) rotate([0, 0, 90]) rotate([90, 0, 0]) drawer_side(); }                // left
module drawer_right_placed(e = 0)  { translate([dx0 + body_w + e, d_front, dz0 + lift]) rotate([0, 0, 90]) rotate([90, 0, 0]) rotate([0, 180, 0]) translate([-dside_len, 0, 0]) drawer_side_r(); }   // right (mirror image, mounted rigidly)
module drawer_back_placed(e = 0)   { translate([dx0, panel_t + body_d + e, dz0 + lift]) rotate([90, 0, 0]) drawer_back(); }  // back
module drawer_lid_placed(e = 0)    { translate([dx0, panel_t, lift + body_h + e]) drawer_lid(); }                          // open lid on the wall tops
// Divider at position k (1 .. div_slots), standing in the drawer (drawer coordinates; bottom top face = lift + dt)
module drawer_divider_placed(e = 0, k = div_pos) {
  translate([dx0 + div_x(k) - div_t / 2, panel_t, lift + dt + e]) rotate([90, 0, 90]) divider();
}
// Roller in the fork (side = -1 left, +1 right): disc inside next to the fork, hub through the fork hole, mushroom head outside behind it
module roller_placed(ry, side) {
  x0 = side < 0 ? dx0 + dwt + roller_gap + roller_t : dx0 + body_w - dwt - roller_gap - roller_t;
  translate([x0, ry, roller_cz - plate_t]) rotate([0, side < 0 ? -90 : 90, 0]) roller();
}
module rollers_placed() {
  if (with_rollers)
    for (ry = roller_y) {
      roller_placed(ry, -1);
      roller_placed(ry, 1);
    }
}
module drawer_assembly(e = 0) {
  drawer_front_placed(e);
  drawer_handle_placed(e);
  drawer_bottom_placed(e);
  drawer_left_placed(e);
  drawer_right_placed(e);
  drawer_back_placed(e);
  drawer_lid_placed(e);
  drawer_divider_placed(e);
  rollers_placed();
}
function drawer_z() = plate_t;                       // drawer bottom edge in the box

// ======================================================================
//  Print orientation with the honeycomb skin on the print bed (better print result:
//  the skin is the first layer, nothing is printed over the open cells).
//  Parts whose inner face (skin side) carries no structure are flipped for
//  printing (180 degrees about the longitudinal axis) - the modules *_p deliver every
//  printed part in print orientation (output, layout). In the assembly the skin therefore
//  remains inside; the geometry of the parts and the assembly do not change.
//  Only with wall_style = "honeycomb_skin" (skin_t > 0) are the parts flipped
//  whose skin would otherwise lie on top; without skin (open honeycomb, solid) they remain in
//  installed position. Exception: rack plate: its tenons point downwards in the installed position
//  and must point upwards when printing - it is always flipped.
//  The drawer parts flip with their own 1-layer inner skin (drawer_skin_t, drawer_skin) even
//  with open honeycomb elsewhere: drawer_bottom and the side walls (no clamp strips) print
//  with the skin directly on the bed. The front panel and the back wall carry the applied
//  divider clamp strips on their inner skin, so they print with the OUTER face on the bed:
//  honeycomb wall first, then the 1-layer inner skin, then the clamp strips on top. This is
//  support-free, and the back wall rebate ends no longer float above the bed. The front
//  panel lies flat with its front face on the bed (the handle is a separate part,
//  drawer_handle, printed lying on its flat lower side). No part needs supports.
//  Flipped: plates (honeycomb skin on top), rack plate (always), drawer bottom
//  (groove = recess, catch tabs in the plate plane), side walls of the
//  drawer (forks in the wall plane), PSU walls left and right
//  (slots through), box side walls without rail and stop block
//  (with_rails = false). Drawer front panel: flipped with the outer face on the bed.
//  Not flipped: base plate (pockets on top, skin at the bottom), drawer back wall
//  (outer face on the bed, rebates open upward), fins (foot and cable clamp protrude
//  above the blade plane), box side walls with rail and stop block.
//  bed_flip(ymax, t): ymax = largest y coordinate of the part body, t = thickness; the flipped
//  part lies at y = 0 .. ymax - ymin, z = 0 .. t. The tenons of the walls protrude in wall coordinates
//  below the bottom edge (y < 0): for printing all walls are first shifted by tenon_h
//  (tenons y = 0 .. tenon_h, body above) and only then flipped if necessary.
// ======================================================================
module bed_flip(ymax, t) { if (skin_t > 0) translate([0, ymax, t]) rotate([180, 0, 0]) children(); else children(); }
// Drawer parts flip with their own inner skin (drawer_skin_t), even with open honeycomb elsewhere
module drawer_bed_flip(ymax, t) { if (drawer_skin_t > 0) translate([0, ymax, t]) rotate([180, 0, 0]) children(); else children(); }
module plate_p()             { bed_flip(base_d, plate_t) plate(); }
module base_plate_p()        { base_plate(); }                     // do not flip: pockets on top, skin at the bottom
module drawer_bottom_p()     { drawer_bed_flip(body_d, dt) drawer_bottom(); }
module psu_wall_side_p()     { bed_flip(pw_h + tenon_h, wall) translate([0, tenon_h, 0]) psu_wall_side(); }
module psu_wall_front_p()    { bed_flip(pw_h + tenon_h, wall) translate([0, tenon_h, 0]) psu_wall_front(); }
module psu_wall_back_p()     { bed_flip(pw_h + tenon_h, wall) translate([0, tenon_h, 0]) psu_wall_back(); }
module drawer_side_p()       { drawer_bed_flip(d_h, dwt) drawer_side(); }
module drawer_side_r_p()     { drawer_bed_flip(d_h, dwt) drawer_side_r(); }
module wall_side_p()         { if (with_rails) translate([0, tenon_h, 0]) wall_side();     else bed_flip(dw_h + tenon_h, wall) translate([0, tenon_h, 0]) wall_side(); }
module wall_side_r_p()       { if (with_rails) translate([0, tenon_h, 0]) wall_side_r(); else bed_flip(dw_h + tenon_h, wall) translate([0, tenon_h, 0]) wall_side_r(); }
// remaining printed parts: print orientation = part coordinates (structure on the inner face or behind the blade)
// Rack plate: always flipped (tenons on top, skin at the bottom)
module rack_plate_p()        { translate([0, rack_d, rack_t]) rotate([180, 0, 0]) rack_plate(); }
// rack_plate_p is the print orientation; the grooves also run continuously there (in x).
// remaining printed parts: print orientation = part coordinates (structure on the inner face or behind the blade); walls shifted by tenon_h (tenons below the bottom edge)
module wall_back_p()         { translate([0, tenon_h, 0]) wall_back(); }
module drawer_front_p()      { translate([0, panel_h, panel_t]) rotate([180, 0, 0]) drawer_front(); }   // outer face on the bed; skin + clamp strips up
module drawer_handle_p()     { translate([0, handle_d, 0]) rotate([90, 0, 0]) drawer_handle(); }        // lying on its flat lower side, pegs from the bed
module drawer_back_p()       { drawer_back(); }   // outer face on the bed; skin + clamp strips up, rebates open upward
module drawer_lid_p()        { drawer_lid(); }      // print orientation = module coordinates (legs on the bed)
module divider_p()           { divider(); }         // print orientation = module coordinates (flat on the bed)
module fin_p()               { fin_std(); }
module fin_rear_p()          { fin_tab(); }
module roller_p()            { roller(); }
// Height of the drawer side wall in print orientation (forks protrude below the bottom edge with rollers)
dside_ph = d_h + (with_rollers ? fork_drop : 0);

// All printed parts in print orientation, clearly arranged side by side (parts overview)
module layout() {
  g = 8;
  color("#d3d9de") {                                                       // plates
    base_plate_p();
    translate([base_w + g, 0, 0]) plate_p();
    translate([2 * (base_w + g), 0, 0]) rack_plate_p();
  }
  color("#c3cad1") {                                                       // drawer box walls
    translate([0, base_d + g, 0]) wall_back_p();
    translate([0, base_d + g + dw_h + tenon_h + g, 0]) wall_side_p();
    translate([0, base_d + 2 * (dw_h + tenon_h + g), 0]) wall_side_r_p();
  }
  y0 = base_d + 3 * (dw_h + tenon_h + g);
  color("#b9c0c7") {                                                       // PSU box walls (front, back, 2x side)
    for (k = [0 : 3])
      translate([0, y0 + k * (pw_h + tenon_h + g), 0])
        if (k == 0) psu_wall_front_p(); else if (k == 1) psu_wall_back_p(); else psu_wall_side_p();
  }
  xb = base_w + g + fin_holder_nose;                                        // space for the clamp above the fin end
  color("#c3cad1") {                                                       // fins: standard fins, behind them the tablet fins
    n_tab = len([for (i = [0 : n_slots]) if (fin_is_tab(i)) 1]);
    for (k = [0 : n_slots - n_tab]) translate([xb, base_d + g + k * (fin_part_h(fin_h) + g), 0]) fin_p();
    for (k = [0 : n_tab - 1]) translate([xb, base_d + g + (n_slots + 1 - n_tab) * (fin_part_h(fin_h) + g) + k * (fin_part_h(fin_h_tab) + g), 0]) fin_rear_p();
  }
  xc = xb + fin_len + g;
  color("#b9c0c7") {                                                       // drawer (to the right of the fins)
    yc = base_d + g;                                                       // like walls and fins, only behind the plate row
    yd0 = yc + body_d + g;                                                  // front panel
    yd1 = yd0 + panel_h + g;                                               // back wall
    yd2 = yd1 + d_h + g;                                                   // side wall left
    yd3 = yd2 + dside_ph + g;                                              // side wall right (forks on top)
    translate([xc, yc, 0]) drawer_bottom_p();
    translate([xc, yd0, 0]) drawer_front_p();
    translate([xc, yd1, 0]) drawer_back_p();
    translate([xc, yd2, 0]) drawer_side_p();
    translate([xc, yd3, 0]) drawer_side_r_p();
    translate([xc, yd3 + dside_ph + g, 0]) drawer_lid_p();
    translate([xc + body_w + g, yd1, 0]) divider_p();                        // divider (to the right of the lid, below the watch holders)
    translate([xc + body_w + g, yd1 + div_depth + g, 0]) drawer_handle_p();  // separate handle
    if (with_rollers)
      for (i = [0 : 3])                                                     // rollers
        translate([xc + dside_len + g + 12 + i * 18, yd3 + dside_ph + g + 10, 0]) roller_p();
  }
  color("#c3cad1") {                                                       // watch holders (to the right of the drawer)
    wd = 2 * watch_plat_r * cos(watch_tilt) + watch_plat_t(2) * sin(watch_tilt);   // plan depth of the inclined platform
    for (m = [0 : len(watch_slots) - 1]) {
      color("#c3cad1") translate([xc + body_w + g + watch_plat_r,
                 base_d + g + wd / 2 + m * (wd + g), 0]) watch_base(m + 1);
      color("#e2e7ec") translate([xc + body_w + g + 3 * watch_plat_r + g,
                 base_d + g + wd / 2 + m * (wd + g), 0]) watch_tray_p(m + 1);
    }
  }
}

module assembly() {
  gap = explode ? 70 : 0;
  // The base plate protrudes by base_t - plate_t below the bottom edge of the first level: the stack therefore stands
  // on z = 0, all level heights (drawer_level_z, psu_level_z, rack_z) remain unchanged.
  translate([0, 0, base_t - plate_t]) {
    for (k = [0 : drawer_levels - 1]) {
      zk = k * (drawer_h + gap);
      drawer_level(zk, k == 0);                           // lowest level: base plate (plates above)
      translate([0, -(panel_t - rim_w) - (explode ? 80 : 0), zk + plate_t]) drawer_placed(0);   // front panel butts against the side wall ends (y = rim_w)
    }
    zp = drawer_levels * (drawer_h + gap);
    psu_level(zp);
    zr = zp + psu_h + gap;
    rack(zr);
    if (show_devices) {
      devices(zr + rack_t + fin_flange_t + fin_overlap);     // devices rest on the foot plates of the fins (1.22 mm above the deck)
      if (watch_row > 0) watch_demo_row(rack_parts_z(zr) + (explode ? 25 : 0), watch_row - 1);
    }
  }
}

// ======================================================================
//  Output: every part in print orientation
// ======================================================================
n_std_fins = len([for (i = [0 : n_slots]) if (!fin_is_tab(i)) 1]);   // standard fins (fin), incl. last fin without tablet slot
n_tab_fins = n_slots + 1 - n_std_fins;                             // fins behind a tablet slot (fin_rear)
echo(str("Part: ", part, "   Rack depth: ", rack_d, " mm (box depth ", base_d, " mm)   Drawer levels: ", drawer_levels,
         "   Honeycomb: ", hex_cut ? (skin_t > 0 ? "with skin" : "open") : "none", "   Plate rim: ", rim_w, " mm",
         "   Cable clamp: ", with_holder ? str("yes, inner diameter ", fin_holder_d, " mm") : "no"));
echo(str("Parts list: base plate x1, plate x", drawer_levels, ", rack plate x1, back wall of drawer box x", drawer_levels,
         ", side wall of drawer box left x", drawer_levels, ", side wall of drawer box right (mirror image) x", drawer_levels, ", PSU wall front (USB) x1, PSU wall back (C7 right) x1, PSU wall side x2,",
         " fin standard x", n_std_fins, ", fin right of tablet slot x", n_tab_fins, ", front panel x", drawer_levels, ", drawer bottom x", drawer_levels,
         ", drawer side wall left x", drawer_levels, ", drawer side wall right (mirror image) x", drawer_levels, ", drawer back wall x", drawer_levels, ", drawer lid (open frame) x", drawer_levels, ", drawer divider x", drawer_levels, ", drawer handle x", drawer_levels, ", roller x", with_rollers ? 4 * drawer_levels : 0));
echo(str("Watch holders (optional, 1 each): watch_galaxy_stem + watch_galaxy_plate + watch_galaxy_tray, watch_withings_stem + watch_withings_plate + watch_withings_tray, watch_xplora_stem + watch_xplora_plate + watch_xplora_tray - each with a stem (groove foot 10 x 12 mm, 3 continuous ribs, slim round Ø", watch_col_w, " mm honeycomb stem with a snap pin), a flat carrier disc Ø", watch_plat_d, " mm (snap socket, snap pin, 4 detent nubs) that snaps onto the stem with the platform centre offset ", watch_stem_off, " mm toward the front, tilted by ", watch_tilt, " degrees, and a snap-on rotating adapter tray (Ø", watch_pivot_d, " mm snap socket, 4 spring fingers) with adapter pocket + cable slot",
         watch_row > 0 ? str("; mounted in fin row ", watch_row, " (columns 1, 3, 5 instead of the fin)") : " (watch_row = 0: not mounted)"));
echo("Grooves: 5 columns x 3 narrow grooves (2.1 mm wide) continuously from left to right - fins/watch holders freely pluggable along x");
echo(str("Drawer divider: ", div_slots, " positions (applied clamp strip pairs on the inner skin of front panel and back wall with 3 clamp bands each at bottom/middle/top, press-fit floor pockets in the drawer bottom); plate ", div_depth, " x ", div_h, " x ", div_t, " mm, sealed honeycomb core with ", hex_skin, " mm skin on both faces, top ", div_top_gap, " mm below the lid legs"));
echo(str("Cables: USB slots (", usb_slot[0], " x ", usb_slot[1], " mm) front in psu_wall_front, mains cable hole C7 (", c7_slot[0], " x ", c7_slot[1], " mm) back right in psu_wall_back"));

module output() {
  if (part == "base_plate")        color("#d3d9de") base_plate_p();
  else if (part == "plate")          color("#d3d9de") plate_p();
  else if (part == "rack_plate")   color("#d3d9de") rack_plate_p();
  else if (part == "wall_back")    color("#c3cad1") wall_back_p();
  else if (part == "wall_side")    color("#c3cad1") wall_side_p();
  else if (part == "wall_side_r")  color("#c3cad1") wall_side_r_p();
  else if (part == "psu_wall_front") color("#c3cad1") psu_wall_front_p();
  else if (part == "psu_wall_back") color("#c3cad1") psu_wall_back_p();
  else if (part == "psu_wall_side") color("#c3cad1") psu_wall_side_p();
  else if (part == "fin")          color("#c3cad1") fin_p();
  else if (part == "fin_rear")     color("#c3cad1") fin_rear_p();
  else if (part == "watch_galaxy_stem") color("#c3cad1") watch_post(1);
  else if (part == "watch_galaxy_plate") color("#c3cad1") watch_plate_p(1);
  else if (part == "watch_galaxy_tray") color("#c3cad1") watch_tray_p(1);
  else if (part == "watch_withings_stem") color("#c3cad1") watch_post(2);
  else if (part == "watch_withings_plate") color("#c3cad1") watch_plate_p(2);
  else if (part == "watch_withings_tray") color("#c3cad1") watch_tray_p(2);
  else if (part == "watch_xplora_stem") color("#c3cad1") watch_post(3);
  else if (part == "watch_xplora_plate") color("#c3cad1") watch_plate_p(3);
  else if (part == "watch_xplora_tray") color("#c3cad1") watch_tray_p(3);
  else if (part == "drawer_front") color("#b9c0c7") drawer_front_p();
  else if (part == "drawer_handle") color("#b9c0c7") drawer_handle_p();
  else if (part == "drawer_bottom") color("#b9c0c7") drawer_bottom_p();
  else if (part == "drawer_side")  color("#b9c0c7") drawer_side_p();
  else if (part == "drawer_side_r") color("#b9c0c7") drawer_side_r_p();
  else if (part == "drawer_back")  color("#b9c0c7") drawer_back_p();
  else if (part == "drawer_lid")   color("#b9c0c7") drawer_lid_p();
  else if (part == "divider")      color("#b9c0c7") divider_p();
  else if (part == "roller")       color("#b9c0c7") roller_p();

  else if (part == "layout")        layout();
  else if (part == "drawer_exploded") drawer_assembly(40);
  else if (part == "rack_only")     rack(0);
  else if (part == "psu_only")      psu_level(0);
  else if (part == "drawer_level_only") drawer_level(0);
  else                             assembly();
}

// Assembly as preview for the MakerWorld Parametric Model Maker (preview only, no printed part)
module mw_assembly_view() { assembly(); }

// Output (test scripts set no_output = 1 before the include). Section view: remove everything in front of the plane y = cut_y
if (is_undef(no_output)) {
  if (cut_y > 0) intersection() {
    output();
    translate([-1, cut_y, -1]) cube([base_w + 2, base_d, 500]);
  } else output();
}
