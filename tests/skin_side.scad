// Checks the side of the honeycomb skin (one layer) in the installed state.
// A 0.2 mm thin plate directly at the inner or outer surface (in the honeycomb area) is intersected with the
// installed part: skin side = full plate, open side = only webs (significantly less).
//   openscad --render -D teil="box_left" -D seite="in" -o out.stl skin_side.scad
no_output = 1;
include <../organizer.scad>

w_t   = 0.2;
teil  = "box_left";     // box_left, box_right, drawer_left, drawer_right, plate, drawer_floor, box_back, drawer_back
seite = "in";           // in = inside (or top), out = outside (or bottom)

// neat 60 x 60 (or 60 x 40) mm probe in the honeycomb area, 3 mm behind the honeycomb edge
if (teil == "box_left" || teil == "box_right") {
  // drawer box, level 0: left wall x = rim_w..rim_w + wall, right wall x = base_w - rim_w - wall..base_w - rim_w
  x = teil == "box_left" ? (seite == "in" ? rim_w + wall - w_t : rim_w)
                         : (seite == "in" ? base_w - rim_w - wall : base_w - rim_w - w_t);
  intersection() {
    box_walls(walls_z(0), false);
    translate([x, rim_w + hex_border + 3, walls_z(0) + hex_border + 3]) cube([w_t, 60, 60]);
  }
} else if (teil == "drawer_left" || teil == "drawer_right") {
  // drawer in the assembly: left wall x = dx0..dx0 + dwt, right wall x = dx0 + body_w - dwt..dx0 + body_w
  x = teil == "drawer_left" ? (seite == "in" ? dx0 + dwt - w_t : dx0)
                            : (seite == "in" ? dx0 + body_w - dwt : dx0 + body_w - w_t);
  intersection() {
    union() { drawer_left_placed(); drawer_right_placed(); }
    translate([x, d_front + hex_border + 3, dz0 + lift + hex_border + 3]) cube([w_t, 60, 40]);
  }
} else if (teil == "plate") {
  // base plate: top = inside (closed skin), bottom = print bed
  z = seite == "in" ? plate_t - w_t : 0;
  intersection() {
    plate();
    translate([hex_border + 3, hex_border + 3, z]) cube([60, 60, w_t]);
  }
} else if (teil == "drawer_floor") {
  // drawer bottom: top = inside, bottom = outside
  z = seite == "in" ? dt - w_t : 0;
  intersection() {
    translate([dx0, panel_t, lift]) drawer_bottom();
    translate([dx0 + hex_border + 3, panel_t + hex_border + 3, lift + z]) cube([60, 40, w_t]);
  }
} else if (teil == "box_back") {
  // back wall of the drawer box: y = base_d - rim_w - wall..base_d - rim_w, inner surface at y = base_d - rim_w - wall
  y = seite == "in" ? base_d - rim_w - wall : base_d - rim_w - w_t;
  intersection() {
    box_walls(walls_z(0), false);
    translate([rim_w + hex_border + 3, y, walls_z(0) + hex_border + 3]) cube([60, w_t, 60]);
  }
} else if (teil == "drawer_back") {
  // back wall of the drawer: y = panel_t + body_d - dwt..panel_t + body_d, inner surface at y = panel_t + body_d - dwt
  y = seite == "in" ? panel_t + body_d - dwt : panel_t + body_d - w_t;
  intersection() {
    drawer_back_placed();
    translate([dx0 + hex_border + 3, y, dz0 + lift + hex_border + 3]) cube([60, w_t, 40]);
  }
} else echo(str("Unknown test: ", teil));
