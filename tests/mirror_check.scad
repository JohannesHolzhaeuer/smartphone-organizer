// Checks that the right-hand printed parts (wall_side_r, drawer_side_r, psu_wall_side), rigidly mounted
// (only rotated/translated, not mirrored), produce exactly the right wall modelled in the assembly -
// otherwise the model could not be built from the printed parts.
// Rigid mounting: outer surface (print orientation z = 0) at x = x_out facing outwards, skin inside, tenons
// at the top, the part starts at the back (x = 0 of the part at the back of the box).
//   intersection volume (modelled right wall, rigidly mounted printed part) = wall volume -> matches
//   smaller                                                                -> error
//   openscad --render -D which="box" -o out.stl mirror_check.scad
no_output = 1;
include <../organizer.scad>

which = "box";   // box, drawer, psu  (section)   vol_box, vol_drawer, vol_psu  (volume of the modelled wall)

module rigid_right(L, y0, x_out, z0 = 0) {
  translate([x_out, y0, z0]) rotate([0, 0, 90]) rotate([90, 0, 0]) rotate([0, 180, 0]) translate([-L, 0, 0]) children();
}

if (which == "box")
  intersection() {
    wall_right_placed(0, false) wall_side_r();
    rigid_right(side_open, rim_w, base_w - rim_w) wall_side_r();
  }
else if (which == "drawer")
  intersection() {
    drawer_right_placed();
    rigid_right(dside_len, d_front, dx0 + body_w, dz0 + lift) drawer_side_r();
  }
// Right side of the power-supply box: since v6.6 the same smooth honeycomb part as on the left (psu_wall_side), rotated 180 degrees
else if (which == "psu")
  intersection() {
    wall_right_placed(0, true) psu_wall_side();
    rigid_right(side_closed, yf_closed, base_w - rim_w) psu_wall_side();
  }
else if (which == "vol_box")      wall_right_placed(0, false) wall_side_r();
else if (which == "vol_drawer")   drawer_right_placed();
else if (which == "vol_psu")      wall_right_placed(0, true) psu_wall_side();
else echo(str("Unknown test: ", which));
