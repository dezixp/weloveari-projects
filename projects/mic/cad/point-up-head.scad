// The point-up mic head, version 0: a sketch to check sizes, not a part to print yet.
//
// The guest holds the handle at any angle. Inside the head, the capsule (the part that hears) hangs in two pivoting
// rings, like a ship's compass, with its weight below the pivots, so it always points straight up: at the guest's
// mouth, with its deaf back toward Ari's low speakers (see ../research.md). A magnet at the bottom of the hanging
// part moves past a copper-lined bowl, which slows the swing (eddy-current damping, as in self-leveling laser levels).
//
// Everything is worked out from the capsule's size. Measure the real capsule and change the numbers below. The
// console prints the head's size and how strongly it rights itself.
//
// Views:  part = "assembly" (tilt the handle with handle_tilt_x / handle_tilt_y), "exploded", or one part:
//         "cradle", "ring", "frame", "handle". Render in OpenSCAD, or from the command line, for example:
//         openscad -D 'part="assembly"' -D handle_tilt_y=45 -o head.png point-up-head.scad
//
// Licence: CC BY-SA 4.0 (designs). DeZi xP and contributors.

/* [View] */
part = "assembly"; // [assembly, collisions, exploded, cradle, ring, frame, handle]
handle_tilt_x = 0; // degrees: the guest tilting the handle sideways
handle_tilt_y = 0; // degrees: the guest tilting the handle forward or back
show_grille = true;

/* [The capsule: measure yours] */
preset = "sm58"; // [sm58, small]
// A Shure SM58 cartridge (sold as a spare part, the R59). Placeholder sizes until someone measures one.
// "small": a small electret capsule (about 14 mm), which would need its own phantom-power circuit.
capsule_d = preset == "sm58" ? 34 : 14;
capsule_len = preset == "sm58" ? 40 : 10;
capsule_mass = preset == "sm58" ? 90 : 4; // grams: weigh it
// How far the capsule's middle sits below the pivots. Lower means it rights itself harder, but the head gets bigger.
capsule_drop = preset == "sm58" ? 8 : 1;
// How much of the capsule's top stands above the cup, open to sound.
capsule_out = preset == "sm58" ? 10 : 3;

/* [Damping and weight] */
magnet_d = preset == "sm58" ? 10 : 6; // a disc magnet (N42) at the bottom: 10 x 3 mm, or 6 x 3 mm
magnet_h = 3;
stem_d = 6; // the stem down to the magnet: room for the capsule's wire inside
weight_mass = preset == "sm58" ? 0 : 20; // grams of brass in the stem, if the capsule alone is too light

/* [Build] */
iso = preset == "sm58" ? 2 : 1.5; // soft rubber or TPU sleeve around the capsule, against handling noise
wall = preset == "sm58" ? 2 : 1.5;
gap = 1.5; // running clearance between moving parts
pin_d = 3; // steel pins
bearing_od = 6; // MR63 bearings: 3 x 6 x 2.5 mm
bearing_w = 2.5;
ring_t = 4; // the moving ring: radial thickness
ring_h = bearing_od + 4; // and height
arm_t = 5; // the frame's two arms
bowl_t = 3;
max_tilt = 60; // degrees the capsule can stay upright through, in any direction
handle_d = 34;
handle_len = 150;

$fn = 64;

// ---- Worked out from the numbers above ----
cup_r = capsule_d / 2 + iso + wall;
capsule_mid = -capsule_drop;
capsule_top = capsule_mid + capsule_len / 2;
cup_top = capsule_top - capsule_out;
cup_bottom = capsule_mid - capsule_len / 2 - wall;
// The moving ring sits just outside everything the cup can reach.
cup_reach = sqrt(cup_r * cup_r + max(cup_bottom * cup_bottom, capsule_top * capsule_top));
holder_r = magnet_d / 2 + 1.5; // the magnet's holder at the bottom of the stem
holder_len = magnet_h + 2;
// Tilted all the way, the stem passes under the ring: the ring has to be wide enough that the stem clears its bottom.
ring_in = max(cup_reach + gap, (ring_h / 2 + gap + stem_d / 2 * sin(max_tilt)) / cos(max_tilt));
ring_out = ring_in + ring_t;
ring_reach = sqrt(ring_out * ring_out + (ring_h / 2) * (ring_h / 2));
// The magnet reaches past the ring, and far enough down that its holder clears the ring when tilted all the way.
stem_tip = max(ring_reach + gap, holder_len + (ring_h / 2 + gap + holder_r * sin(max_tilt)) / cos(max_tilt));
bowl_in = stem_tip + gap;
bowl_out = bowl_in + bowl_t;
// The arms stand outside the ring, and outside the magnet's holder when it swings toward them.
arm_in = max(ring_out + gap, stem_tip * sin(max_tilt) + holder_r * cos(max_tilt) + gap);
arm_out = arm_in + arm_t;
head_r = max(bowl_out, sqrt(arm_out * arm_out + (ring_h / 2) * (ring_h / 2))) + 1;

// Righting: the hanging part's center of weight below the pivots (plastic left out, so it's a little better than this).
magnet_mass = 7.5 * PI * pow(magnet_d / 20, 2) * (magnet_h / 10);
hanging_mass = capsule_mass + magnet_mass + weight_mass;
weight_z = -(stem_tip - magnet_h - 6);
com_z = (capsule_mass * capsule_mid + magnet_mass * -(stem_tip - magnet_h / 2) + weight_mass * weight_z) / hanging_mass;
// Torque pulling it back upright when tilted 30 degrees, in newton-millimetres.
righting_30 = hanging_mass / 1000 * 9.81 * -com_z * sin(30);

echo(str("Head diameter: ", round(2 * head_r), " mm (an SM58's ball is 51 mm)"));
echo(str("Hanging part: ", round(hanging_mass), " g, center of weight ", round(-com_z * 10) / 10, " mm below the pivots"));
echo(str("Pull back to upright at 30 degrees: ", round(righting_30 * 10) / 10, " N mm (the capsule's wire must bend more easily than this)"));
assert(cup_top > 0, "The cup has to reach up past the pivots: lower capsule_drop or capsule_out.");

// ---- Parts ----

// The cup that holds the capsule, with the pins' bosses at the sides and a stem down to the magnet.
module cradle() {
  boss_r = 4;
  difference() {
    union() {
      translate([0, 0, cup_bottom]) cylinder(r = cup_r, h = cup_top - cup_bottom);
      // Bosses out to the ring, along X, on the pivot line.
      for (s = [-1, 1]) rotate([0, s * 90, 0]) cylinder(r = boss_r, h = ring_in - gap / 2);
      // The stem down to the magnet.
      translate([0, 0, -(stem_tip - holder_len)]) cylinder(d = stem_d, h = stem_tip - holder_len + cup_bottom + 1);
      translate([0, 0, -stem_tip]) cylinder(r = holder_r, h = holder_len);
    }
    // Room for the capsule and its soft sleeve.
    translate([0, 0, cup_bottom + wall]) cylinder(r = capsule_d / 2 + iso, h = cup_top);
    // Pin holes.
    rotate([0, 90, 0]) cylinder(d = pin_d - 0.1, h = 2 * ring_in, center = true);
    // The magnet's pocket, open at the bottom.
    translate([0, 0, -stem_tip - 0.1]) cylinder(d = magnet_d + 0.2, h = magnet_h + 0.1);
    // The capsule's wire: down through the cup and out the side of the stem.
    translate([0, 0, -(stem_tip - magnet_h - 2)]) cylinder(d = 3, h = stem_tip);
    translate([0, 0, -(stem_tip - magnet_h - 4)]) rotate([0, 90, 0]) cylinder(d = 3, h = magnet_d);
  }
}

// The capsule itself, for the pictures.
module capsule() {
  color("dimgray") translate([0, 0, capsule_mid - capsule_len / 2]) cylinder(d = capsule_d, h = capsule_len);
}

// The moving ring: bearings for the cradle's pins on X, its own pins on Y.
module ring() {
  difference() {
    translate([0, 0, -ring_h / 2]) difference() {
      cylinder(r = ring_out, h = ring_h);
      translate([0, 0, -1]) cylinder(r = ring_in, h = ring_h + 2);
    }
    for (a = [0, 180]) rotate([0, 0, a]) {
      // Bearing pocket from the inside face, then a through hole.
      translate([ring_in - 0.1, 0, 0]) rotate([0, 90, 0]) cylinder(d = bearing_od + 0.1, h = bearing_w + 0.1);
      rotate([0, 90, 0]) cylinder(d = pin_d + 0.3, h = ring_out + 1);
    }
    for (a = [90, 270]) rotate([0, 0, a]) rotate([0, 90, 0]) cylinder(d = pin_d - 0.1, h = ring_out + 1);
  }
}

// Fixed to the handle: the bowl the magnet swings past (copper tape inside), and two arms holding the ring's bearings.
module frame() {
  difference() {
    union() {
      // The bowl: a band of sphere around the bottom, wide enough for the magnet's whole swing.
      intersection() {
        difference() {
          sphere(r = bowl_out);
          sphere(r = bowl_in);
        }
        translate([0, 0, -bowl_out]) cylinder(r = bowl_out * sin(max_tilt + 12), h = bowl_out * (1 - cos(max_tilt + 12)));
      }
      // Two arms from the bowl's rim up to the pivots.
      for (s = [-1, 1]) translate([-arm_t, s > 0 ? arm_in : -arm_out, -bowl_out * cos(max_tilt + 12)])
        cube([2 * arm_t, arm_t, bowl_out * cos(max_tilt + 12) + ring_h / 2 + 2]);
      // A neck down into the handle.
      translate([0, 0, -bowl_out - 20]) cylinder(d = handle_d - 4, h = 22);
    }
    // Bearing pockets on Y, from the arms' inside faces.
    for (s = [-1, 1]) {
      translate([0, s * (arm_in - 0.1), 0]) rotate([s * -90, 0, 0]) cylinder(d = bearing_od + 0.1, h = bearing_w + 0.1);
      rotate([90, 0, 0]) cylinder(d = pin_d + 0.3, h = 2 * arm_out + 2, center = true);
    }
    // The wire's way down into the handle.
    translate([0, 0, -bowl_out - 21]) cylinder(d = 8, h = 25);
  }
}

// The handle the guest holds: a tube with the XLR connector at the bottom.
module handle() {
  translate([0, 0, -bowl_out - 20 - handle_len + 20]) difference() {
    cylinder(d1 = handle_d - 10, d2 = handle_d, h = handle_len);
    translate([0, 0, -1]) cylinder(d1 = handle_d - 14, d2 = handle_d - 4, h = handle_len + 2);
  }
}

// The grille's shell, and the same as a see-through outline for the pictures.
module grille_shell() {
  difference() {
    sphere(r = head_r + 1.5);
    sphere(r = head_r);
    translate([0, 0, -2 * head_r - bowl_out * cos(max_tilt + 12) + 2]) cube(4 * head_r, center = true);
  }
}
module grille() { %grille_shell(); }

// How the parts move. The guest tilts the handle (and the frame and grille with it). The ring turns on the frame's Y
// pins and the cradle on the ring's X pins, by just the angles that keep the cradle upright:
function cradle_angle(tx, ty) = -asin(sin(tx) * cos(ty));
function ring_angle(tx, ty) = atan2(-sin(ty), cos(tx) * cos(ty));
module at_frame(tx, ty) { rotate([tx, ty, 0]) children(); }
module at_ring(tx, ty) { at_frame(tx, ty) rotate([0, ring_angle(tx, ty), 0]) children(); }
module at_cradle(tx, ty) { at_ring(tx, ty) rotate([cradle_angle(tx, ty), 0, 0]) children(); }
module cradle_and_capsule() { cradle(); capsule(); }

module assembly() {
  at_frame(handle_tilt_x, handle_tilt_y) {
    color("lightsteelblue") frame();
    color("silver") handle();
    if (show_grille) grille();
  }
  color("orange") at_ring(handle_tilt_x, handle_tilt_y) ring();
  color("gold") at_cradle(handle_tilt_x, handle_tilt_y) cradle();
  at_cradle(handle_tilt_x, handle_tilt_y) capsule();
}

// The fit check: everywhere two parts would be in the same place at this tilt. If nothing is drawn, it fits.
// check_fit.py runs this over every tilt the head should handle.
module collisions(tx, ty) {
  intersection() { at_cradle(tx, ty) cradle_and_capsule(); at_frame(tx, ty) frame(); }
  intersection() { at_cradle(tx, ty) cradle_and_capsule(); at_frame(tx, ty) handle(); }
  intersection() { at_cradle(tx, ty) cradle_and_capsule(); at_frame(tx, ty) grille_shell(); }
  intersection() { at_cradle(tx, ty) cradle_and_capsule(); at_ring(tx, ty) ring(); }
  intersection() { at_ring(tx, ty) ring(); at_frame(tx, ty) frame(); }
  intersection() { at_ring(tx, ty) ring(); at_frame(tx, ty) grille_shell(); }
}

if (part == "assembly") assembly();
else if (part == "collisions") collisions(handle_tilt_x, handle_tilt_y);
else if (part == "exploded") {
  color("lightsteelblue") translate([0, 0, -40]) frame();
  color("orange") ring();
  color("gold") translate([0, 0, 40]) cradle();
  translate([0, 0, 40]) capsule();
}
else if (part == "cradle") cradle();
else if (part == "ring") ring();
else if (part == "frame") frame();
else if (part == "handle") handle();
