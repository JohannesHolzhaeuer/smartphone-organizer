// Detail views of the plug-in joints (v6: tenons at the bottom, pockets at the top) for the README images.
// Called by render_images.ps1 (preview mode with colours, fixed camera).
// organizer.scad is loaded via include (see below): variables and modules are directly available.
//   which = "tenon"       : stack pulled apart - base plate with pockets, drawer box walls
//                           (tenons at the bottom, pockets at the top), plate with holes, power-supply walls, seen from front left
//   which = "tenon_rack"  : power-supply walls (pockets at the top) and rack plate (tenons at the bottom), pulled apart
//   which = "corner"      : front-left corner of the power-supply box from above (notches at the wall ends)
//   which = "cable"       : front power-supply wall (psu_wall_front) upright (elongated USB slots in the honeycomb pattern)
//   which = "roller"      : roller drawer with rollers on the plate, overview
//   which = "roller_close": rear-left fork with roller pulled out (close-up)
//   which = "stop"        : pull-out stop - catch tab on the bottom in front of the stop block of the box wall
//   which = "holder"      : cable holder at the front on the fin top edges (opening facing up) with demo cables, overview
//   which = "holder_close": cable holder at the front fin end with demo cable (close-up)
//   which = "watches"     : the three watch holders side by side in depth direction (columns 0, 2, 4; v6.6 geometry: base with foot of 3 ribs, slim round Ø10 mm stem with the platform centre offset toward the front on the Ø50 mm carrier disc and the platform floating above the deck, display facing forward, central snap pin with four spring fingers; separate rotating adapter tray, lighter colour, with snap socket, adapter pocket + cable slot; round platform tilted 45 degrees; Galaxy at 0°, ScanWatch and Kidzi at -90°) with charging adapters and watches
//   which = "watch_rack"  : the three watch holders (bases + rotating trays) in the rightmost fin row of the rack plate (v6.6 geometry: display facing forward, slim round Ø10 mm stem with the platform centre offset toward the front on the Ø50 mm carrier disc, platform floating above the deck, foot with 3 ribs, rotating adapter tray with pocket + cable slot), with adapters and watches
// Note: the cross-section images (intersection with a thin cut cube per part) are rendered in
// preview mode (without --render): only there does OpenSCAD colour each part in its colour,
// also inside cuts (in render mode the colour is lost).
//   which = "section"        : section through the left wall at the front tenon, full stack from the
//                             base plate to the rack plate with part names (render mode, colours)
//   which = "section_base"   : detail at the bottom - tenon of the side wall in the pocket of the base plate
//   which = "section_plate"  : detail in the middle - tenon of the power-supply wall through the plate into the pocket of the wall below
//   which = "section_rack"   : detail at the top - tenon of the rack plate in the closed pocket of the
//                              power-supply wall; the grooves of the rack plate run continuously from left to right
//   which = "section_back"   : detail at the back (section through the tenon of the back wall) - tenon in the pocket of the base plate
//   which = "section_drawer" : section through the left side wall of the drawer (front panel, bottom, side wall, back wall)
//   which = "stack"          : stacking order, pulled apart and numbered (1 base plate ... 5 rack plate)
// organizer.scad is loaded via include (all variables and modules available, -D overrides model parameters);
// no_output suppresses the output of the model.
no_output = 1;
include <organizer.scad>

which = "tenon";

// ======================================================================
//  Section images: section plane perpendicular to x, 0.2 mm thick. Each part is
//  cut and coloured individually - this requires render mode (--render),
//  only there the colours are preserved in cuts (intersection).
//  Labels as 2D drawing in the section plane (u = box y, v = station z),
//  0.5 mm in front of the cut surface (view from +x = from inside; front is left).
// ======================================================================
sec_x = rim_w + wall / 2;                                   // centre of the left wall: 5.5
ink  = "#1a1a1a";
dz   = 0.02;
module cut_part(c, y0, y1, z0, z1, x = sec_x) color(c) intersection() {
  children();
  color(c) translate([x - 0.1, y0, z0]) cube([0.2, y1 - y0, z1 - z0]);
}
// Stack at one location: base plate, drawer box wall, plate, power-supply wall, rack plate (installed position)
module section_stack(y0, y1, z0, z1, x = sec_x) {
  cut_part("#d3d9de", y0, y1, z0, z1, x)          base_plate_at(0);
  cut_part("#7fa7d6", y0, y1, z0, z1, x + dz)     wall_left_placed(walls_z(0), false);
  cut_part("#f4f4f4", y0, y1, z0, z1, x + 2 * dz)  translate([0, 0, psu_level_z()]) plate();
  cut_part("#d8582c", y0, y1, z0, z1, x + 3 * dz)  wall_left_placed(walls_z(psu_level_z()), true);
  cut_part("#8fd48a", y0, y1, z0, z1, x + 4 * dz)  translate([0, 0, rack_z()]) rack_plate();
}
// Drawer at one location: section through the centre of the left side wall (x = dx0 + dwt/2)
module section_drawer(y0, y1, z0, z1) {
  sx = dx0 + dwt / 2;
  module dcut(c, i) color(c) intersection() {
    children();
    color(c) translate([sx - 0.1 + i * dz, y0, z0]) cube([0.2, y1 - y0, z1 - z0]);
  }
  dcut("#e6dcc8", 0) drawer_front_placed();            // front panel
  dcut("#9fb3c8", 1) drawer_bottom_placed();            // bottom with tongue
  dcut("#4f8fd6", 2) drawer_left_placed();             // left side wall with forks
  dcut("#e07040", 3) drawer_back_placed();             // back wall
  if (with_rollers) for (ry = roller_y) dcut("#f0b060", 4) roller_placed(ry, -1);   // hub in the fork
}
// Cross-section (section plane perpendicular to y) and label in the x-z plane (view from the front)
module cut_part_y(c, y, x0, x1, z0, z1) color(c) intersection() {
  children();
  color(c) translate([x0, y - 0.1, z0]) cube([x1 - x0, 0.2, z1 - z0]);
}
module annot_y(y) color(ink) translate([0, y, 0]) rotate([90, 0, 0]) linear_extrude(0.3) children();
module annot(x = sec_x + 0.5) color(ink) translate([x, 0, 0]) rotate([90, 0, 90]) linear_extrude(0.3) children();
module lbl(s, y, z, size = 2.4, ha = "left") translate([y, z]) text(s, size = size, font = "Liberation Sans", halign = ha, valign = "center");
module seg(y0, z0, y1, z1, w = 0.25) translate([y0, z0]) rotate(atan2(z1 - z0, y1 - y0)) translate([0, -w / 2]) square([norm([y1 - y0, z1 - z0]), w]);
module hl(y0, y1, z, w = 0.25) seg(y0, z, y1, z, w);
module vl(y, z0, z1, w = 0.25) seg(y, z0, y, z1, w);
// Dimension line along z between z0 and z1 at y (end ticks, arrows)
module vdim(y, z0, z1) {
  a = 1.0;
  vl(y, z0, z1);
  hl(y - 1, y + 1, z0);
  hl(y - 1, y + 1, z1);
  translate([y, z0]) polygon([[-0.45, a], [0.45, a], [0, 0]]);
  translate([y, z1]) polygon([[-0.45, -a], [0.45, -a], [0, 0]]);
}
// Leader line from text edge (y_t, z_t) to point (y_p, z_p) with dot
module leader(y_t, z_t, y_p, z_p) {
  seg(y_t, z_t, y_p, z_p);
  translate([y_p, z_p]) circle(d = 1.4, $fn = 24);
}
// Ring with letter (marking a joint)
module tag(s, y, z, d = 7) translate([y, z]) {
  difference() { circle(d = d, $fn = 48); circle(d = d - 0.8, $fn = 48); }
  text(s, size = d * 0.62, font = "Liberation Sans", halign = "center", valign = "center");
}
// Number in a full dark disc with white digit (stacking order), facing the camera
module num(s, d = 18) {
  color(ink) linear_extrude(0.5) circle(d = d, $fn = 48);
  color("#ffffff") translate([0, 0, 0.5]) linear_extrude(0.3)
    text(s, size = d * 0.6, font = "Liberation Sans", halign = "center", valign = "center");
}

// Demo cable Ø 4 mm in station coordinates: runs lengthwise (parallel to the fin length, y) in the cable ring
// of each fin and comes from the front out of the power-supply compartment. Ring centre (installed position):
// x = fx(i) + fin_holder_zc(shift), y = fin_y0 + fin_holder_xc0() + fin_holder_len/2,
// z = rack_parts_z(rack_z()) + fin_holder_yc(h) (channel bottom edge on the fin top edge).
module demo_cable(i) {
  color("#303030")
    translate([fx(i) + fin_holder_zc(fin_holder_shift(i)),
               -6,
               rack_parts_z(rack_z()) + fin_holder_yc(fin_h_i(i))])
      rotate([-90, 0, 0]) cylinder(d = 4, h = 6 + fin_y0 + fin_holder_xc0() + fin_holder_len, $fn = 24);
}
module holder_cables() { for (i = [0 : n_slots]) demo_cable(i); }

// Exploded view of the stack by e per level: base plate, box walls (tenons at the bottom, pockets at the top), plate, power-supply walls
module exploded(e) {
  color("#d3d9de") base_plate_at(0);                                                // base plate (light grey) with pockets
  color("#7fa7d6") translate([0, 0, e]) box_walls(walls_z(0), false);              // drawer box walls (blue), tenons at the bottom
  color("#f4f4f4") translate([0, 0, psu_level_z() + 2 * e]) plate();               // plate (white) with holes
  color("#f0b060") translate([0, 0, 3 * e]) walls_long(walls_z(psu_level_z()), true);   // power-supply wall front/back (orange)
  color("#d8582c") translate([0, 0, 3 * e]) walls_sides(walls_z(psu_level_z()), true);  // power-supply wall left/right (red-orange)
}

// Heights of the joints (station z): tenon end / pocket bottom
zb0 = plate_t - base_t;                 // base plate underside: -4
zt0 = plate_t - tenon_h;                // tenon end of the lowest walls: -3
zb1 = psu_level_z();                    // plate underside of the power-supply level: 100 (pocket bottom of the box walls 0.3 below)
zt1 = zb1 + plate_t - tenon_h;          // tenon end of the power-supply walls: 97
zt2 = rack_z() - grip;                  // tenon end of the rack plate: 145

if (which == "tenon") exploded(18);
else if (which == "tenon_rack") {
  color("#d8582c") walls_sides(walls_z(psu_level_z()), true);               // power-supply walls (pockets at the top)
  color("#f0b060") walls_long(walls_z(psu_level_z()), true);
  color("#8fd48a") translate([0, 0, rack_z() + 22]) rack_plate();          // rack plate (green) with tenons at the bottom
}
else if (which == "corner") {
  color("#f0b060") walls_long(walls_z(psu_level_z()), true);
  color("#d8582c") walls_sides(walls_z(psu_level_z()), true);
}
// four power-supply walls side by side in print orientation (as on plate 7): front wall (USB) and rear
// wall (C7 on the right) one above the other on the left, the two identical side walls to the right of them; all with the
// tenons at the bottom edge (top in the image)
else if (which == "psu_walls") {
  color("#f0b060") psu_wall_front_p();
  color("#f0b060") translate([0, 62, 0]) psu_wall_back_p();
  color("#d8582c") translate([214, 0, 0]) psu_wall_side_p();
  color("#d8582c") translate([214, 62, 0]) psu_wall_side_p();
}
else if (which == "cable") wall_right_placed(walls_z(psu_level_z()), true);
// Roller drawer (v4.4): drawer with rollers on the plate (overview)
else if (which == "roller") {
  color("#d3d9de") plate();
  translate([0, -(panel_t - rim_w), drawer_z()]) color("#b9c0c7") drawer_assembly();
}
// Roller detail: left drawer side with its two forks on the plate, in front of it the left
// box wall; front roller inserted, rear roller pulled apart (disc, hub, mushroom)
else if (which == "roller_close") {
  color("#d3d9de") plate();
  color("#7fa7d6") wall_left_placed(walls_z(0), false);
  translate([0, -(panel_t - rim_w), drawer_z()]) {
    color("#b9c0c7") drawer_left_placed();
    color("#f0b060") roller_placed(56, -1);                          // roller_y = [56, 116] (organizer.scad)
    color("#f0b060") translate([8, 10, 12]) roller_placed(116, -1);
  }
}
// Pull-out stop: drawer bottom (without side wall) 6 mm before the stop, without plate,
// view from rear-inside-top onto the catch tab (bottom) and the stop block (box wall)
else if (which == "stop") {
  color("#7fa7d6") wall_left_placed(walls_z(0), false);
  translate([0, -(panel_t - rim_w) - stop_travel + 6, drawer_z()]) color("#b9c0c7") drawer_bottom_placed();
  // Highlight (0.1 mm above the real contours, station coordinates): catch tab red, stop block green
  color("#e05050", 0.8) translate([8.9, 82.9, 14.9]) cube([2.2, 6.2, 3.2]);
  color("#30b060", 0.8) translate([7.9, 68.9, 12.4]) cube([2.9, 8.2, 8.2]);
}
else if (which == "holder") {
  color("#d3d9de") translate([0, 0, rack_z()]) rack_plate();                        // rack plate (white)
  color("#c3cad1") rack_fins(rack_z());                                            // fins with cable holders
  color("#7fa7d6") wall_right_placed(walls_z(psu_level_z()), true);                // right power-supply wall (blue)
  holder_cables();                                                                  // demo cable (Ø 4 mm) in each ring
}
else if (which == "holder_close") {
  color("#d3d9de") translate([0, 0, rack_z()]) rack_plate();
  color("#c3cad1") rack_fins(rack_z());
  holder_cables();
}
else if (which == "section") {
  section_stack(-3, 26, zb0 - 1, rack_z() + rack_t + 3);
  annot() {
    for (a = [["Base plate 7 mm", 0, 1.5], ["Drawer box wall", 50, 5], ["Plate 3 mm", 101.5, 1.5],
              ["PSU wall", 125, 5]]) {
      lbl(a[0], -7, a[1], 3, "right");
      leader(-7, a[1], a[2], a[1]);
    }
    lbl("Rack plate 6 mm", -7, 153, 3, "right");
    lbl("Honeycomb + grooves", -7, 148.6, 3, "right");
    leader(-7, 151, 1.5, 151);
    for (a = [["A", 0, 14], ["B", 101.5, 14], ["C", 146.5, 14]]) {
      tag(a[0], 34, a[1]);
      leader(30.4, a[1], a[2], a[1]);
    }
  }
}
// Detail at the bottom (section x = 5.5, centre of the left wall): tenon of the side wall in the pocket of the base plate
else if (which == "section_base") {
  section_stack(-3, 24, zb0 - 2, 16);
  annot() {
    lbl("Base plate 7 mm", -5, -1, 2.2, "right");        leader(-5, -1, 1.5, -1);
    lbl("Pocket 6.3 mm", 26, 1, 2.2);                      leader(26, 1, 16.8, 0.8);
    lbl("Side wall", -5, 9.5, 2.2, "right");             leader(-5, 9.5, 6, 8.5);
    lbl("Tenon 6 mm", 26, 9.5, 2.2);                     leader(26, 9.5, 14, 1.5);
    vdim(10.5, zt0, plate_t);  lbl("6", 11.5, (zt0 + plate_t) / 2, 1.8);
    lbl("0.3 mm clearance", 26, -2.5, 2.2);                   leader(26, -2.5, 14, zt0 - 0.15);
  }
}
// Detail in the middle: tenon of the power-supply wall through the plate into the pocket of the box wall below
else if (which == "section_plate") {
  section_stack(-3, 24, 93, 113);
  annot() {
    lbl("Box wall", -5, 94.5, 2.2, "right");     leader(-5, 94.5, 5, 96);
    lbl("Pocket 3.3 mm", 26, 96, 2.2);             leader(26, 96, 16.8, 98.4);
    lbl("Plate 3 mm", -5, 101.5, 2.2, "right");   leader(-5, 101.5, 1.5, 101.5);
    lbl("Hole", 26, 101.5, 2.2);                   leader(26, 101.5, 16.8, 101.5);
    lbl("PSU wall", -5, 108, 2.2, "right");  leader(-5, 108, 7.5, 108);
    lbl("Tenon 6 mm", 26, 108, 2.2);              leader(26, 108, 14, 98.5);
    vdim(10.5, zt1, zb1 + plate_t);  lbl("6", 11.4, (zt1 + zb1 + plate_t) / 2, 1.8);
    lbl("0.3 mm clearance", 26, 93.5, 2.2);             leader(26, 93.5, 16, zt1 - 0.15);
  }
}
// Detail at the top: tenon of the rack plate in the pocket of the power-supply wall
else if (which == "section_rack") {
  section_stack(-3, 24, 138, 162);
  annot() {
    lbl("PSU wall", -5, 141, 2.2, "right");         leader(-5, 141, 7.5, 141);
    lbl("Closed pocket", 26, 143.5, 2.2);           leader(26, 143.5, 16.8, 146.2);
    lbl("Rack plate 6 mm", -5, 151, 2.2, "right");      leader(-5, 151, 1.5, 151);
    lbl("Tenon 3 mm", 26, 145.5, 2.2);                  leader(26, 145.5, 14, 146.5);
    vdim(10.5, zt2, rack_z());  lbl("3", 11.4, (zt2 + rack_z()) / 2, 1.8);
    lbl("0.3 mm clearance", 26, 138.5, 2.2);                  leader(26, 138.5, 16, zt2 - 0.15);
  }
}
// Detail at the back (section x = 14 through the left tenon of the back wall): tenon of the back wall in the pocket of the base plate
else if (which == "section_back") {
  section_stack(112, 186, zb0 - 2, 16, tp_long[0]);
  cut_part("#7fa7d6", 112, 186, zb0 - 2, 16, tp_long[0] + 2 * dz) wall_back_placed(walls_z(0), false);
  annot(tp_long[0] + 0.5) {
    lbl("Base plate", 114, -1.5, 2.2);
    lbl("Back wall", 118, 12.5, 2.2);                  leader(134, 12.5, 139.5, 11);
    lbl("Back wall tenon", 146, 10, 2.2);         leader(146, 10, 141.5, 1);
    lbl("Base plate pocket", 146, 5.5, 2.2);      leader(146, 5.5, 141.5, 0);
    vdim(133, zt0, plate_t);  lbl("6", 134.3, 0, 1.8);
    lbl("0.3 mm clearance", 146, -3, 2.2);                  leader(146, -3, 140.5, zt0 - 0.15);
  }
}
// Drawer: front panel, bottom with tongue, side wall, back wall (section through the left side wall)
else if (which == "section_drawer") {
  section_drawer(-3, 136, -1, 100);
  dx = dx0 + dwt / 2;
  annot(dx + 0.5) {
    lbl("Front panel", -5, 90, 2.4, "right");                       leader(-5, 90, 0.5, 90);
    lbl("Side wall,", -5, 42, 2.4, "right");                  lbl("front in the panel", -5, 39.2, 2.4, "right");
    leader(-5, 40.6, 2.6, 16.5);
    lbl("Bottom tongue", -5, 27, 2.4, "right");             lbl("in the panel pocket", -5, 24.2, 2.4, "right");
    leader(-5, 25.6, 2.6, 13.5);
    lbl("Bottom with groove", -5, 11, 2.4, "right");                leader(-5, 11, 20, 13);
    lbl("Fork with", -5, 5, 2.4, "right");  lbl("roller hub", -5, 2.2, 2.4, "right");
    leader(-5, 3.6, 50.5, 6);
    lbl("Back wall", 131, 107, 2.4);                          leader(131, 106, 128.4, 92);
    lbl("Side wall end in the notch of the back wall", 124, 114, 2.4, "right");
    leader(124, 112.6, 125.5, 90);
  }
}
// Watch holders: three holders side by side (columns 0, 2, 4) with charging adapters and watches (preview)
// v6.6: display facing forward, slim round Ø10 mm stem with the platform centre offset toward the front on the Ø50 mm platform, platform floating above the deck, foot with 3 ribs; rotating adapter tray (lighter) with pocket + cable slot; ScanWatch and Kidzi rotated 90°
else if (which == "watches") {
  for (m = [0 : len(watch_slots) - 1])
    translate([watch_row_x(n_slots), watch_col_y(watch_slots[m]), 0]) rotate([0, 0, -90]) {
      color("#c3cad1") watch_base(m + 1);
      color("#e2e7ec") watch_tray(m + 1, watch_tray_angle(m + 1));
      color("#30343a") watch_adapter_demo(m + 1);
      color("#3d4450") watch_case_demo(m + 1);
    }
}
// Watch holders in the rearmost fin row of the rack plate (preview)
// v6.6: display facing forward, slim round Ø10 mm stem with the platform centre offset toward the front on the Ø50 mm platform, platform floating above the deck, foot with 3 ribs; rotating adapter tray (lighter) with pocket + cable slot; ScanWatch and Kidzi rotated 90°
else if (which == "watch_rack") {
  color("#d3d9de") translate([0, 0, rack_z()]) rack_plate();
  for (m = [0 : len(watch_slots) - 1])
    translate([watch_row_x(n_slots), watch_col_y(watch_slots[m]), rack_parts_z(rack_z())]) rotate([0, 0, -90]) {
      color("#c3cad1") watch_base(m + 1);
      color("#e2e7ec") watch_tray(m + 1, watch_tray_angle(m + 1));
      color("#30343a") watch_adapter_demo(m + 1);
      color("#3d4450") watch_case_demo(m + 1);
    }
}
// Stacking order: 1 base plate, 2 box walls, 3 plate, 4 power-supply walls, 5 rack plate
else if (which == "stack") {
  e = 20;
  color("#d3d9de") base_plate_at(0);
  color("#7fa7d6") translate([0, 0, e]) box_walls(walls_z(0), false);
  color("#f4f4f4") translate([0, 0, walls_z(0) + dw_h + 2 * e]) plate();
  color("#d8582c") translate([0, 0, 3 * e]) walls_sides(walls_z(psu_level_z()), true);
  color("#f0b060") translate([0, 0, 3 * e]) walls_long(walls_z(psu_level_z()), true);
  color("#8fd48a") translate([0, 0, rack_z() + 4 * e]) rack_plate();
  for (n = [["1", -1], ["2", e + 51], ["3", 2 * e + 101.5], ["4", 3 * e + 125], ["5", 4 * e + 149.5]])
    translate([226, -10, n[1]]) rotate([66, 0, 32]) num(n[0]);
}
else echo(str("Unknown detail: ", which));
