// Checks the side of the honeycomb skin of the EXPORTED STL files (print orientation = STL coordinates).
// Probe: 0.15 mm thick plate (100 x ph mm) in the honeycomb area (x 13..113), once 0.03..0.18 mm
// above the underside, once 0.03..0.18 mm below the top surface and once at the mid position
// (reference = only cell webs). Skin side: significantly more than the mid position (for tall walls
// the full plate, 100 x ph x 0.15 mm^3); open side: roughly like the mid position.
// Probe window: tall walls (box, drawer) y 25..55 - away from the stop block (y <= 20) and
// rail (y >= 56); power-supply walls (48 mm high, honeycomb area y 3..45) y 12..28 - on the
// front wall (elongated USB slots) the window lies between the slot rows and the edges.
// Print orientation: skin at the BOTTOM (print bed) for plate, drawer_bottom, drawer_side,
// drawer_side_r, psu_wall_front, psu_wall_back, psu_wall_side as well as wall_side/wall_side_r without
// rail and stop (flipped, see organizer.scad "print orientation with the honeycomb skin on the print bed");
// skin at the TOP for drawer_front and drawer_back (outer face on the bed: honeycomb -> skin ->
// applied clamp strips, no supports), wall_back (blade notch inside), rack_plate (corner blocks),
// fin/fin_rear (cable holder) and wall_side/wall_side_r with rail.
//   openscad --render -D part_file="drawer_bottom" -D seite="top" -o out.stl stl_skin.scad
part_file = "drawer_bottom";   // plate, drawer_bottom, drawer_front, drawer_back, drawer_side, drawer_side_r, wall_side, wall_side_r, wall_back, psu_wall_front, psu_wall_back, psu_wall_side
seite = "top";                 // top = top surface in print orientation, bottom = underside (print bed), mid = mid position (reference: webs only)
no_output = 1;
include <../organizer.scad>

t = part_file == "plate" ? plate_t
  : part_file == "drawer_bottom" ? dt
  : part_file == "drawer_front" ? panel_t
  : (part_file == "drawer_side" || part_file == "drawer_side_r" || part_file == "drawer_back") ? dwt : wall;
z = seite == "top" ? t - 0.18 : seite == "mid" ? t / 2 - 0.075 : 0.03;
is_psu = part_file == "psu_wall_front" || part_file == "psu_wall_back" || part_file == "psu_wall_side";
py0 = is_psu ? 12 : 25;
ph  = is_psu ? 16 : 30;

intersection() {
  import(str("../stl/", part_file, ".stl"));
  translate([13, py0, z]) cube([100, ph, 0.15]);
}
