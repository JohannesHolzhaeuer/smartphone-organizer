// Test script v6 (parametric plug-in system, tenons at the bottom / pockets at the top) - checks the plug-in joints after
// parameters are changed. Usage: pwsh -File .\tests\run_tests.ps1 (all tests in parallel) or individually as below.
// Intersections of adjacent parts must be empty ("Top level object is empty").
// The engage_* tests measure the tenon volume that sits below the plate underside in the part below
// (pockets of the walls below or pockets of the base plate): this shows that the tenons really engage.
// Only use modules/functions from organizer.scad - `use` does not import variables!
//
//   openscad --render -D which=<test> -o out.stl joint_test.scad
//   level1         base plate / walls of the drawer level (tenons in the pockets, empty)
//   engage_base    tenon volume of the lowest walls within the plate thickness = in the pockets of the base plate
//                  (expected approx. 1.1 cm^3: 6 narrow tenons of the open box, each 10 x 3 x 6 mm minus chamfer)
//   corners        corner notches of the power-supply box: front/back wall against side walls (empty)
//   corners_open   corners of the drawer box (open at the front, empty)
//   stack          tenons of the drawer box against plate + power-supply walls above (empty)
//   rack           tenons of the power-supply box against rack plate with narrow tenons in closed pockets (empty)
//   fins           fin foot (ribs + foot plate) against rack plate with groove layer (empty)
//   fin_free       fin and watch holder at a freely chosen x position (not on the standard grid):
//                  the grooves run continuously from left to right, foot fits at any position (empty)
//   drawer         drawer (closed position) in the drawer box (empty)
//   drawer_pushed  drawer 4 mm beyond the closed position: only the front panel
//                  at the wall front edges (approx. 3.8 cm^3)
//   drawer_pulled  drawer at the stop (pulled out stop_travel mm): free (empty)
//   drawer_stop    drawer 3 mm beyond the stop: only the catch tabs against the
//                  stop blocks (expected > 0, otherwise the pull-out stop is missing)
//   drawer_parts   drawer parts against each other (empty)
//   drawer_lid     open lid channel over the side and back wall tops (empty)
//   drawer_divider drawer divider at all positions (1 .. div_slots) against the side walls and the lid (empty)
//   drawer_divider_clamp  divider pressed into the clamp bands of the applied clamp strips on the
//                  inner skin of the front panel / back wall and into the floor pockets of the
//                  drawer bottom (expected > 0)
//   divider_core_hex  divider honeycomb cell centres through the middle core layer are open (empty)
//   divider_skin_bottom, divider_skin_top  both 1-layer divider skins are closed at the cell centres (expected > 0)
//   drawer_handle_fit  handle pegs pressed into the blind press-fit pockets of the front panel
//                  (expected > 0, small overlap of the press fit)
//   two_levels     second drawer level: tenons of the walls above in the pockets of the walls below (empty)
//   engage_stack   tenon volume of the power-supply walls under the power-supply plate, in the pockets of the
//                  drawer box walls below (expected approx. 0.7 cm^3, narrow tenons)
//   engage_rack    tenon volume of the rack plate below its underside, in the closed
//                  pockets of the power-supply walls (narrow tenons, expected approx. 0.7 cm^3)
//   engage_fin     fins pressed 0.1 mm into the rack plate (expected > 0, otherwise the contact surface is missing)
//   devices        devices against the fins incl. cable holder (empty)
//   holder_cable   cable (0.1 mm thinner than the channel) lengthwise in the cable holder (standard and rearmost fin) against the fin (empty)
//   holder_pad     ring body anchored in the blade/saddle (expected > 0, otherwise the holder hangs free)
//   cable_wall     elongated cable slots: a test block the size of each hole against the front (USB) and
//                  rear (C7) power-supply wall (empty = the holes go through)
//   pocket_closed  closed pockets of all six wall types (drawer box back/left/right,
//                  power supply front (USB), side, back (C7)): on the outer and inner surface there is
//                  material in the pocket area of every wall (expected approx. 0.10 cm^3; empty would be an open slot)
//   watch_fit      charging adapter (Galaxy EP-OR900, Withings puck, Xplora Pogo) lifted 0.05 mm in the rotating trays (empty)
//   watch_cases    watch cases on the adapters against the rotating trays (empty)
//   watch_rack     three watch holders (base + rotating tray) in one fin row against the rack plate (display facing forward, slim round Ø10 mm stem with the platform centre offset toward the front, platform floating above the deck; empty)
//   watch_foot     foot ribs of the three watch holder bases in the groove layer of the rack plate (expected approx. 0.6 cm^3)
//   watch_fins     the three watch holders (foot with 3 ribs, slim round Ø10 mm stem with the platform centre offset toward the front on the Ø50 mm carrier/tray platform, platform floating above the deck, round platform tilted 45 degrees, display facing forward, rotating adapter tray with pocket + cable slot) against all other fins (also the tall one behind a tablet compartment; empty)
//   watch_side_by_side  three watch holders side by side in columns 0, 2, 4 (depth direction): no overlap (empty)
//   watch_turn     rotating adapter trays on their carrier pins at the four detent positions 0/90/180/270 degrees (lifted 0.05 mm): no overlap (empty)
//   watch_detent   detent nubs between the 90-degree positions (trays rotated 45 degrees, not lifted): nubs sit in the tray underside (expected approx. 21 mm^3, about 7 mm^3 per holder)
//   watch_ride     detent nubs between the 90-degree positions (trays rotated 45 degrees, lifted by watch_detent_h = 0.5 mm): nubs are clear of the tray underside (empty; tray slides over the nub tops)
//   watch_snap     snap retention: trays lifted 1.2 mm (above the 0.5 mm detent lift, below the 2.0 mm release lift): the barbs of the four flexible snap-pin fingers sit behind the narrow socket lip in the tray and hold the tray axially (expected approx. 2.0 mm^3, about 0.7 mm^3 per holder)
//   watch_release  trays lifted by the pin height watch_pin_h = 2.0 mm: the socket lip clears the snap pin, so the tray can be removed intentionally (empty)
//   watch_stem_fit carrier discs lifted 0.05 mm on the stem snap pins: the pins fit the sockets, no clash (empty)
//   watch_stem_snap carrier discs lifted 0.8 mm: the barbs of the stem snap-pin fingers sit behind the narrow socket lip (expected approx. 0.24 mm^3 for all three holders)
//   watch_stem_release carrier discs lifted by the pin height watch_stem_pin_h = 1.4 mm: the socket lip clears the stem snap pin, so the disc can be removed intentionally (empty)
//   watch_stem_turn    carrier discs rotated 45 and 90 degrees around the stem snap-pin axis: the asymmetric detent nubs (0/90/180 degrees) block the rotation (expected solid)
//   watch_tray_cable   cable (Ø watch_cable) lying on the pocket bottom through the open cable slot of each rotating tray (empty)
//   watch_stem_cable   cable (Ø watch_cable) laid into the open stem cable groove, full height (empty)
//   rack_cable         probe block inside each of the three cable holes in the rack plate (13.5 x 9 mm, through both layers; empty)
// organizer.scad is loaded via include: all variables and modules are available, and -D also overrides
// model parameters (variant tests, e.g. -D drawer_h=140 -D n_slots=4). no_output suppresses the output.
no_output = 1;
include <../organizer.scad>

which = "level1";

lv_top = (drawer_levels - 1) * drawer_h;   // top drawer level: only it butts against the power-supply level (with 1 level = level 0)
module lv_drawer_plate() { if (lv_top == 0) base_plate_at(lv_top); else translate([0, 0, lv_top]) plate(); }   // lowest level: base plate
module lv_drawer_walls() { box_walls(walls_z(lv_top), false); }                  // box_walls(z) is already positioned at z
module lv_base_plate()    { base_plate_at(0); }
module lv_base_walls()    { box_walls(walls_z(0), false); }
module lv_psu_plate()    { translate([0, 0, psu_level_z()]) plate(); }
module lv_psu_walls()    { box_walls(walls_z(psu_level_z()), true); }
module rack_at(z)        { translate([0, 0, z]) rack_plate(); }
module drawer_at(dy)     { translate([0, dy, drawer_z() + lv_top]) drawer_assembly(); }
module above(z)          { translate([-1, -1, z]) cube([600, 600, 300]); }
module below(z)          { translate([-1, -1, -1]) cube([600, 600, z + 1]); }

// Cable holders on top of the fin top edges: cable (0.1 mm thinner than the channel) runs lengthwise (axis parallel to x)
// in the ring, against the fin (empty). Channel in print orientation: y = fin_holder_yc(h), z = fin_holder_zc(shift), x = fin_holder_xc0() .. + fin_holder_len
module holder_cable(h, shift = 0) { translate([fin_holder_xc0() + 0.05, fin_holder_yc(h), fin_holder_zc(shift)]) rotate([0, 90, 0]) cylinder(d = fin_holder_d - 0.1, h = fin_holder_len - 0.1, $fn = 48); }

// Elongated cable slots of the power-supply walls in installed position: one test block per hole shape (lslot, round ends)
// through the wall thickness. usb_slot_list()/c7_slot_list() return the wall coordinates (x along the wall,
// y = height above the wall bottom edge); the placement is handled by stand_front/stand_back as in assembly.
module usb_plugs() {
  translate([0, 0, walls_z(psu_level_z())]) stand_front()
    for (s = usb_slot_list()) translate([s[0], s[1], -1]) lslot(s[2], s[3], wall + 2);
}
module c7_plugs() {
  translate([0, 0, walls_z(psu_level_z())]) stand_back()
    for (s = c7_slot_list()) translate([s[0], s[1], -1]) lslot(s[2], s[3], wall + 2);
}

module wall_probe(k) {
  if (k == 0) wall_back();
  else if (k == 1) wall_side();
  else if (k == 2) wall_side_r();
  else if (k == 3) psu_wall_front();
  else if (k == 4) psu_wall_side();
  else psu_wall_back();
}

if (which == "level1") intersection() { lv_base_plate(); lv_base_walls(); }
// Tenons of the lowest walls sit in the pockets of the base plate (volume below the plate top surface)
else if (which == "engage_base") intersection() { lv_base_walls(); translate([-1, -1, plate_t - pocket_h]) cube([600, 600, pocket_h]); }   // tenon part within the plate thickness = in the pockets
else if (which == "corners") intersection() { walls_long(walls_z(psu_level_z()), true); walls_sides(walls_z(psu_level_z()), true); }
else if (which == "corners_open") intersection() { walls_long(walls_z(0), false); walls_sides(walls_z(0), false); }
else if (which == "stack") intersection() { lv_drawer_walls(); union() { lv_psu_plate(); lv_psu_walls(); } }
else if (which == "rack")  intersection() { lv_psu_walls(); rack_at(rack_z()); }
// Two rows of hex cells between each pair of groove columns: a probe at every computed cell center stays free
else if (which == "rack_hex") intersection() {
  rack_at(rack_z());
  for (c = rack_hex_centers()) translate([c[0], c[1], rack_z() - 1]) cylinder(d = 2, h = rack_t + 2, $fn = 12);
}
else if (which == "fins")  intersection() { rack_fins(rack_z()); rack_at(rack_z()); }
// Continuous grooves: fin and watch holder at a freely chosen x position (17.3 mm next to the
// first standard row) must fit into the grooves in the same way (empty)
else if (which == "fin_free") union() {
  intersection() { fin_placed(rack_groove_x0() + 17.3); rack_at(rack_z()); }
  intersection() { translate([rack_groove_x0() + 6 + 17.3, watch_col_y(watch_slots[0]), rack_parts_z(rack_z())]) rotate([0, 0, -90]) watch(1); rack_at(rack_z()); }
}
else if (which == "drawer") intersection() { drawer_at(-(panel_t - rim_w)); union() { lv_drawer_plate(); lv_drawer_walls(); } }
else if (which == "drawer_pushed") intersection() { drawer_at(4 - (panel_t - rim_w)); union() { lv_drawer_plate(); lv_drawer_walls(); } }
else if (which == "drawer_parts") intersection() {
  union() { drawer_front_placed(); drawer_bottom_placed(); }
  union() { drawer_left_placed(); drawer_right_placed(); drawer_back_placed(); }
}
else if (which == "drawer_lid") intersection() {
  drawer_lid_placed();
  union() { drawer_left_placed(); drawer_right_placed(); drawer_back_placed(); }
}
// Divider at every position (1 .. div_slots): clears the side walls and stays below the lid legs (empty)
else if (which == "drawer_divider") intersection() {
  union() { for (k = [1 : div_slots]) drawer_divider_placed(0, k); }
  union() { drawer_left_placed(); drawer_right_placed(); drawer_lid_placed(); }
}
// Divider clamp: press fit in the three clamp bands of the applied clamp strips on the inner
// skin of the front panel and back wall, and in the floor pockets (feet) of the drawer bottom
// (expected > 0)
else if (which == "drawer_divider_clamp") intersection() {
  drawer_divider_placed();
  union() { drawer_front_placed(); drawer_back_placed(); drawer_bottom_placed(); }
}
// Divider honeycomb core: probe cylinders at the cell centres through the middle layer (between
// the two skins) stay free (empty); the same probes in the bottom and top 1-layer skin hit
// material (expected > 0 each)
else if (which == "divider_core_hex" || which == "divider_skin_bottom" || which == "divider_skin_top") {
  hs = hex_skin;
  z0 = which == "divider_core_hex" ? hs + 0.05 : which == "divider_skin_bottom" ? 0.03 : div_t - hs + 0.03;
  z1 = which == "divider_core_hex" ? div_t - hs - 0.05 : which == "divider_skin_bottom" ? 0.03 + hs - 0.06 : div_t - 0.03;
  intersection() {
    divider();
    for (c = hex_centers(div_y0 + hex_border, div_y1 - hex_border, hex_border, div_h - hex_border))
      translate([c[0], c[1], z0]) cylinder(d = 2, h = z1 - z0, $fn = 12);
  }
}
// Handle pegs pressed into the blind press-fit pockets of the front panel (expected > 0, small
// overlap of the press fit; the handle body itself stays clear in front of the panel)
else if (which == "drawer_handle_fit") intersection() {
  drawer_handle_placed();
  drawer_front_placed();
}
// at the stop (pulled out stop_travel): free - the catch tabs only touch the stop blocks
else if (which == "drawer_pulled") intersection() { drawer_at(-(panel_t - rim_w) - stop_travel); union() { lv_drawer_plate(); lv_drawer_walls(); } }
// 3 mm beyond the stop: only the catch tabs against the stop blocks (expected > 0)
else if (which == "drawer_stop") intersection() { drawer_at(-(panel_t - rim_w) - stop_travel - 3); union() { lv_drawer_plate(); lv_drawer_walls(); } }
// second drawer level: walls of the lowest level against plate + walls of the level above (independent of drawer_levels)
else if (which == "two_levels") intersection() {
  box_walls(walls_z(0), false);
  union() { translate([0, 0, drawer_h]) plate(); box_walls(walls_z(drawer_h), false); }
}
// Tenon volume of the power-supply walls under the plate underside (= in the pockets of the drawer box walls)
else if (which == "engage_stack") intersection() { lv_psu_walls(); below(psu_level_z()); }
// Tenon volume of the rack plate below its underside (= in the pockets of the power-supply walls)
else if (which == "engage_rack")  intersection() { rack_at(rack_z()); below(rack_z()); }
else if (which == "engage_fin")   intersection() { translate([0, 0, -0.1]) rack_fins(rack_z()); rack_at(rack_z()); }
// Elongated cable slots: test block matching the hole size through the front (USB) and rear (C7) wall (empty = hole free)
else if (which == "cable_wall") union() {
  intersection() { usb_plugs(); wall_front_placed(walls_z(psu_level_z()), true); }
  intersection() { c7_plugs();  wall_back_placed(walls_z(psu_level_z()), true); }
}
// closed pockets of all walls: in the pocket area there is material on both wall surfaces of every wall
else if (which == "pocket_closed") union() {
  // [wall type (wall_probe), length, height, first tenon centre in wall coordinates, mirror]
  specs = [
    [0, base_w - 2 * rim_w, dw_h, tp_long_o[0], false],   // wall_back
    [1, side_open, dw_h, tp_side_o[0], false],            // wall_side
    [2, side_open, dw_h, tp_side_o[0], true],             // wall_side_r
    [3, base_w - 2 * rim_w, pw_h, tp_long_o[0], false],   // psu_wall_front
    [4, side_closed, pw_h, tp_side_c[0], false],          // psu_wall_side
    [5, base_w - 2 * rim_w, pw_h, tp_long_o[0], false]    // psu_wall_back
  ];
  for (sp = specs)
    translate([sp[0] * 20, 0, 0])   // offset so the six test bodies do not overlap
      for (zs = [[0.1, 0.3], [wall - 0.4, 0.3]])
        intersection() {
          wall_probe(sp[0]);
          translate([(sp[4] ? sp[1] - sp[3] : sp[3]) - tenon_l / 2, sp[2] - notch_h + 0.2, zs[0]])
            cube([tenon_l, notch_h - 0.4, zs[1]]);
        }
}
else if (which == "holder_cable") union() {
  intersection() { fin_std(); holder_cable(fin_h, fin_holder_shift_std()); }
  intersection() { fin_tab(); holder_cable(fin_h_tab, fin_holder_shift_tab()); }
}
// Holder anchored in the blade: ring body against the fin without ring (blade + saddle) (expected > 0)
else if (which == "holder_pad") intersection() { fin(fin_h, ring = false); fin_ring_body(fin_h); }
// Devices (incl. case, leaning) against the fins incl. cable holder (empty)
else if (which == "devices") intersection() { devices(rack_top(rack_z()) + fin_flange_t + fin_overlap); rack_fins(rack_z()); }
// Watch holders: adapter and watch case sit in/on the rotating tray, feet in the plate, three holders side by side
// v6.6: display facing forward, slim round Ø10 mm stem with the platform centre offset toward the front on the Ø50 mm platform, platform floating above the deck, foot with 3 ribs, rotating adapter tray with pocket + cable slot
else if (which == "watch_fit") union() {
  for (i = [1 : 3]) intersection() { watch(i); translate([0, 0, 0.05]) watch_adapter_demo(i); }
}
else if (which == "watch_cases") union() {
  for (i = [1 : 3]) intersection() { watch(i); watch_case_demo(i); }
}
else if (which == "watch_rack") intersection() { watch_row_at(rack_parts_z(rack_z()), n_slots); rack_at(rack_z()); }
// Watch holders of the configured row (or the rearmost one if watch_row = 0) against all other fins
else if (which == "watch_fins") {
  r = watch_row > 0 ? watch_row - 1 : n_slots;
  intersection() {
    watch_row_at(rack_parts_z(rack_z()), r);
    for (i = [0 : n_slots]) if (i != r)
      translate([fx(i), fin_y0, rack_parts_z(rack_z())]) rotate([0, 0, 90]) rotate([90, 0, 0]) fin_i(i);
  }
}
else if (which == "watch_foot") intersection() {
  watch_row_at(rack_parts_z(rack_z()), n_slots);
  translate([-1, -1, rack_z() + plate_t]) cube([base_w + 2, rack_d + 2, tab_h]);
}
else if (which == "watch_side_by_side") union() {
  intersection() { translate([watch_row_x(n_slots), watch_col_y(watch_slots[0]), 0]) rotate([0, 0, -90]) watch(1); translate([watch_row_x(n_slots), watch_col_y(watch_slots[1]), 0]) rotate([0, 0, -90]) watch(2); }
  intersection() { translate([watch_row_x(n_slots), watch_col_y(watch_slots[1]), 0]) rotate([0, 0, -90]) watch(2); translate([watch_row_x(n_slots), watch_col_y(watch_slots[2]), 0]) rotate([0, 0, -90]) watch(3); }
}
// Rotating adapter trays on their base snap pins at the four detent positions 0/90/180/270 degrees
// (lifted 0.05 mm off the carrier face; nubs sit in the matching dimples)
else if (which == "watch_turn") union() {
  for (i = [1 : 3], a = [0 : 90 : 270])
    intersection() {
      watch_base(i);
      watch_head_frame(i) translate([0, 0, 0.05]) rotate([0, 0, a]) watch_tray_head(i);
    }
}
// Detent nubs (watch_detent_h = 0.5 mm high, four at 45 + 90*k degrees, tapered from watch_detent_d = 2.6 mm
// at the carrier face to watch_detent_top_d = 1.6 mm with 45-degree flanks):
// halfway between two detent positions (tray rotated 45 degrees, not lifted) the tray sits on the nubs,
// so the base nubs intersect the tray underside (expected approx. 21 mm^3 for all three holders,
// about 7 mm^3 each)
else if (which == "watch_detent") union() {
  for (i = [1 : 3], k = [0 : 2])
    intersection() {
      translate([0, watch_col_y(watch_slots[k]), 0]) watch_base(i);
      translate([0, watch_col_y(watch_slots[k]), 0]) watch_head_frame(i) rotate([0, 0, 45]) watch_tray_head(i);
    }
}
// Halfway between detent positions (tray rotated 45 degrees) lifted by watch_detent_h = 0.5 mm:
// the nubs are clear of the tray underside (the tray rests on the nub tops; empty)
else if (which == "watch_ride") union() {
  for (i = [1 : 3])
    intersection() {
      watch_base(i);
      watch_head_frame(i) translate([0, 0, watch_detent_h]) rotate([0, 0, 45]) watch_tray_head(i);
    }
}
// Snap retention: trays lifted 1.2 mm (above the 0.5 mm detent lift, below the 2.0 mm release lift).
// The barbs of the four flexible snap-pin fingers (watch_snap_engage = 0.25 mm undercut) sit in the
// narrow socket lip / 45-degree cone of the tray and hold it axially: without bending the fingers
// inward the tray cannot be lifted past the barbs (expected approx. 2.0 mm^3 for all three holders,
// about 0.7 mm^3 each)
else if (which == "watch_snap") union() {
  for (i = [1 : 3], k = [0 : 2])
    intersection() {
      translate([0, watch_col_y(watch_slots[k]), 0]) watch_base(i);
      translate([0, watch_col_y(watch_slots[k]), 0]) watch_head_frame(i) translate([0, 0, 1.2]) watch_tray_head(i);
    }
}
// Trays lifted by the pin height watch_pin_h = 2.0 mm: the socket lip clears the snap pin, so the
// tray can be removed intentionally (empty)
else if (which == "watch_release") union() {
  for (i = [1 : 3])
    intersection() {
      watch_base(i);
      watch_head_frame(i) translate([0, 0, watch_pin_h]) watch_tray_head(i);
    }
}
// Stem snap joint (stem pin in the carrier socket, like the tray joint but without detents;
// the pin axis is the stem axis, watch_joint_xy, so pin and socket are coaxial):
//   watch_stem_fit     carrier disc lifted 0.05 mm: the pin fits the socket, no clash (empty)
//   watch_stem_snap    disc lifted 0.8 mm (barb fully behind the narrow socket lip): the barbs
//                      of the four flexible stem pin fingers hold the disc axially (solid, about
//                      0.6 mm^3 for all three holders, about 0.2 mm^3 each)
//   watch_stem_release disc lifted by the pin height watch_stem_pin_h = 1.4 mm: the socket lip
//                      clears the stem pin, so the disc can be removed intentionally (empty)
else if (which == "watch_stem_fit") union() {
  for (i = [1 : 3])
    intersection() {
      watch_post(i);
      watch_head_frame(i) translate([0, 0, 0.05]) watch_base_head(i);
    }
}
else if (which == "watch_stem_snap") union() {
  for (i = [1 : 3])
    intersection() {
      watch_post(i);
      watch_head_frame(i) translate([0, 0, 0.8]) watch_base_head(i);
    }
}
else if (which == "watch_stem_release") union() {
  for (i = [1 : 3])
    intersection() {
      watch_post(i);
      watch_head_frame(i) translate([0, 0, watch_stem_pin_h]) watch_base_head(i);
    }
}
// Rotation lock: carrier discs rotated 45 and 90 degrees around the stem snap-pin axis
// (lifted 0.05 mm): the three detent nubs (0/90/180 degrees, asymmetric) hit the carrier
// underside wherever no dimple is, so the disc cannot be rotated on the stem (solid; the
// pin alone would let it spin, and at 90 degrees a symmetric 4-nub set would still fit)
else if (which == "watch_stem_turn") union() {
  for (i = [1 : 3], a = [45, 90])
    intersection() {
      watch_post(i);
      watch_head_frame(i) translate([0, 0, 0.05])
        translate([watch_joint_xy(i)[0], watch_joint_xy(i)[1], 0]) rotate([0, 0, a])
        translate([-watch_joint_xy(i)[0], -watch_joint_xy(i)[1], 0]) watch_base_head(i);
    }
}
// Cable (Ø watch_cable) lying on the pocket bottom through the open cable slot toward +y
// (head coordinates): the wide channel, the outer-ring section and the flare must all clear it
else if (which == "watch_tray_cable") union() {
  for (i = [1 : 3])
    intersection() {
      watch_tray_head(i);
      translate([0, watch_plat_r + 1, watch_floor_l(i) + watch_cable / 2]) rotate([90, 0, 0])
        cylinder(d = watch_cable, h = watch_plat_r + 2, $fn = 32);
    }
}
// Cable (Ø watch_cable) laid into the open stem cable groove, full height (stem print
// orientation; the cable rests on the groove back wall at x = watch_stem_chan_x + watch_cable / 2)
else if (which == "watch_stem_cable") union() {
  for (i = [1 : 3])
    intersection() {
      watch_post(i);
      translate([watch_stem_chan_x + watch_cable / 2, 0, -1])
        cylinder(d = watch_cable, h = watch_stem_chan_z1 + 1, $fn = 32);
    }
}
// Probe block inside each of the three cable holes in the rack plate (through both layers)
else if (which == "rack_cable") union() {
  for (k = watch_slots)
    intersection() {
      rack_plate();
      translate([watch_row_x(n_slots) - (watch_cable_hole_x - 1) / 2,
                 watch_col_y(k) - watch_stem_chan_yc - (watch_cable_hole_y - 1) / 2, -0.01])
        cube([watch_cable_hole_x - 1, watch_cable_hole_y - 1, rack_t + 0.02]);
    }
}
else echo(str("Unknown test: ", which));
