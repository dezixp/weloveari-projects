// The point-up mic head, version 0: a sketch to check sizes, not a part to print yet.
//
// The guest holds the handle at any angle. Inside the head, the capsule (the part that hears) hangs in two pivoting
// rings, like a ship's compass, with its weight below the pivots, so it aims straight up, toward a guest's
// mouth when held below it (see ../research.md). A magnet at the bottom of the hanging
// part moves past a copper-lined bowl, which may slow the swing (eddy-current damping, as in self-leveling laser levels).
//
// Everything is worked out from the capsule's size. Measure the real capsule and change the numbers below. The
// console prints the head's size and how strongly it rights itself.
//
// Views:  part = "assembly" (tilt the handle with handle_tilt_x / handle_tilt_y), "exploded", or one part:
//         "cradle", "ring", "frame", "handle". Render in OpenSCAD, or from the command line, for example:
//         openscad -D 'part="assembly"' -D handle_tilt_y=45 -o head.png point-up-head.scad
//
// Licence: CC BY-SA 4.0 (designs). DeZi xP and contributors.

include <rear-ports.scad>

/* [View] */
part = "assembly"; // [assembly, section, ballast, retainer, magnet, wiring, pivots, pivot_check, pivot_study, study, rivet, port_check, mount_check, coupon, seat_check, collisions, exploded, cradle, ring, frame, handle]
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
small = preset == "small";
magnet_d = small ? 8 : 10;
magnet_bore = small ? 4 : 0; // ring magnet leaves the lead path open
magnet_h = 3;
stem_d = small ? 8 : 6; // the stem down to the magnet: room for the capsule's wire inside
brass_d = 20.73; // roughly preserve mass with larger bore
brass_id = 8.4;
brass_h = 8.4;
brass_density = 8.5; // g/cm³
socket_h = 3.9; // bonded overlap on stem
socket_d = 8.2; // load magnet from above before inserting stem
lip_h = 0.8;
lip_id = 5;
head_seat = 4.3;
rivet_d = 0.8;
rivet_offset = 2.75;
wire_d = 1.2; // envelope of both insulated leads
loop_len = 34; // free length between two axial guides

/* [Build] */
iso = preset == "sm58" ? 2 : 1.5; // soft rubber or TPU sleeve around the capsule, against handling noise
wall = preset == "sm58" ? 2 : 1.5;
gap = 1.5; // running clearance between moving parts
pin_d = 3; // steel pins
bearing_od = 6; // MR63 bearings: 3 x 6 x 2.5 mm
bearing_w = 2.5;
pin_fit = -0.1; // add to pin diameter for the retaining holes
bearing_fit = 0.1; // add to bearing diameter for the pockets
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
holder_r = magnet_d / 2 + (small ? 1.8 : 1.5); // the magnet's holder at the bottom of the stem
holder_len = magnet_h + (small ? socket_h + 0.3 : 2);
bond = 0.1; // axial adhesive films
shoulder = -cup_bottom + brass_h + 2*bond;
brass_reach = sqrt(pow(brass_d / 2, 2) + pow(shoulder, 2));
small_ring = max(brass_reach + gap, (holder_r + ring_h / 2 * sin(max_tilt) + gap) / cos(max_tilt));
// Tilted all the way, the stem passes under the ring: the ring has to be wide enough that the stem clears its bottom.
ring_in = small ? max(small_ring, cup_reach + gap) : max(cup_reach + gap, (ring_h / 2 + gap + stem_d / 2 * sin(max_tilt)) / cos(max_tilt));
ring_out = ring_in + ring_t;
ring_reach = sqrt(ring_out * ring_out + (ring_h / 2) * (ring_h / 2));
// The small holder sits beneath the brass. The SM58 holder reaches past the ring.
stem_tip = small ? shoulder + holder_len : max(ring_reach + gap, holder_len + (ring_h / 2 + gap + holder_r * sin(max_tilt)) / cos(max_tilt));
bowl_in = small ? max(ring_reach + gap, stem_tip + lip_h + 8) : stem_tip + gap;
bowl_out = bowl_in + bowl_t;
// The arms stand outside the ring, and outside the magnet's holder when it swings toward them.
arm_in = max(ring_out + gap, stem_tip * sin(max_tilt) + holder_r * cos(max_tilt) + gap);
arm_out = arm_in + arm_t;
head_r = max(bowl_out, sqrt(arm_out * arm_out + (ring_h / 2) * (ring_h / 2))) + 1;

// Righting: the hanging part's center of weight below the pivots (excluding plastic, leads and adhesive).
function annulus_mass(d, bore, h, density) = density * PI * (d*d - bore*bore) * h / 4000;
magnet_mass = annulus_mass(magnet_d, magnet_bore, magnet_h, 7.5);
weight_mass = small ? annulus_mass(brass_d, brass_id, brass_h, brass_density) : 0;
hanging_mass = capsule_mass + magnet_mass + weight_mass;
weight_z = cup_bottom - bond - brass_h / 2;
com_z = (capsule_mass * capsule_mid + magnet_mass * -(stem_tip - magnet_h / 2) + weight_mass * weight_z) / hanging_mass;
// Torque pulling it back upright when tilted 30 degrees, in newton-millimetres.
righting_30 = hanging_mass / 1000 * 9.81 * -com_z * sin(30);

echo(str("Head diameter: ", round(2 * head_r), " mm (an SM58's ball is 51 mm)"));
echo(str("Hanging part: ", round(hanging_mass), " g, center of weight ", round(-com_z * 10) / 10, " mm below the pivots"));
echo(str("Pull back to upright at 30 degrees: ", round(righting_30 * 10) / 10, " N mm (the capsule's wire must bend more easily than this)"));
assert(preset == "sm58" || preset == "small", "Unknown capsule preset");
assert(max_tilt > 0 && max_tilt < 90, "Tilt must be between 0 and 90 degrees");
assert(cup_top > 0, "The cup has to reach up past the pivots: lower capsule_drop or capsule_out.");

if (small) {
  assert(brass_d > brass_id && brass_id > stem_d && brass_id < 2 * holder_r);
  assert(socket_d > stem_d && socket_d < 2 * holder_r && brass_h > 0 && socket_h > 0);
  assert(socket_d > magnet_d && lip_id < magnet_d && lip_id >= magnet_bore && lip_h > 0);
  assert(stem_d > magnet_bore && head_seat > socket_d/2);
  echo(ligaments=[rivet_offset-(rivet_d+0.1)/2-1.5,stem_d/2-rivet_offset-(rivet_d+0.1)/2]);
  assert(wire_d > 0 && wire_d < min(3, magnet_bore));
  assert(plenum_depth < wall && plenum_r < capsule_d/2 && port_inner > wire_d/2);
  assert(rivet_offset-rivet_d/2-0.05 > 1.5 && rivet_offset+rivet_d/2+0.05 < stem_d/2);
  assert(socket_h/2 > 1 && rivet_d > 0 && rivet_d+0.1 < 1.3);
  echo(brass_g = weight_mass, brass_center_mm = weight_z, ring_id = 2 * ring_in);
}

module ballast() {
  translate([0,0,-shoulder+bond]) difference() {
    cylinder(d=brass_d, h=brass_h);
    translate([0,0,-1]) cylinder(d=brass_id, h=brass_h+2);
  }
}

// Offset chord leaves the axial lead bore open. Recess both formed heads.
module cross_axis() {
  translate([0,rivet_offset,-shoulder-socket_h/2]) rotate([0,90,0]) children();
}
module cross_hole() {
  cross_axis() cylinder(d=rivet_d+0.1,h=2*holder_r+2,center=true);
}
module rivet() {
  cross_axis() {
    cylinder(d=rivet_d,h=2*(head_seat+0.1),center=true);
    for (s=[0,180]) rotate([s,0,0]) translate([0,0,head_seat+0.1]) cylinder(d=1.3,h=0.4);
  }
}
module retainer() {
  difference() {
    socket();
    cross_hole();
    cross_axis() for (s=[0,180]) rotate([s,0,0])
      translate([0,0,head_seat]) cylinder(d=1.5,h=holder_r);
  }
}
module socket() {
  translate([0,0,-stem_tip-lip_h]) difference() {
    cylinder(r=holder_r, h=holder_len+lip_h);
    translate([0,0,lip_h-bond]) cylinder(d=socket_d,h=holder_len+1);
    translate([0,0,-1]) cylinder(d=lip_id,h=holder_len+lip_h+2);
  }
}

module magnet() {
  translate([0,0,-stem_tip]) difference() {
    cylinder(d=magnet_d, h=magnet_h);
    if (small) translate([0,0,-1]) cylinder(d=magnet_bore, h=magnet_h+2);
  }
}

// ---- Parts ----

// Three pairs of horizontal bores. The clipped top left corner marks the tight end.
module coupon() {
  difference() {
    cube([60, arm_t, 12]);
    translate([0, -1, 12]) rotate([-90, 0, 0]) cylinder(r = 3, h = arm_t + 2);
    for (i = [0:2]) {
      delta = (i - 1) * 0.1;
      translate([6 + 20 * i, -0.1, 6]) rotate([-90, 0, 0]) {
        cylinder(d = bearing_od + bearing_fit + delta, h = bearing_w + 0.1);
        cylinder(d = pin_d + 0.3, h = arm_t + 0.2);
      }
      translate([15 + 20 * i, -0.1, 6]) rotate([-90, 0, 0])
        cylinder(d = pin_d + pin_fit + delta, h = arm_t + 0.2);
    }
  }
}

// The cup that holds the capsule, with the pins' bosses at the sides and a stem down to the magnet.
module cradle() {
  boss_r = 4;
  difference() {
    union() {
      translate([0, 0, cup_bottom]) cylinder(r = cup_r, h = cup_top - cup_bottom);
      // Bosses out to the ring, along X, on the pivot line.
      for (s = [-1, 1]) rotate([0, s * 90, 0]) cylinder(r = boss_r, h = ring_in - gap / 2);
      // The stem down to the magnet.
      stem_depth = small ? shoulder + socket_h + 0.2 : stem_tip - holder_len;
      translate([0,0,-stem_depth]) cylinder(d=stem_d, h=stem_depth + cup_bottom + 1);
      if (!small) translate([0, 0, -stem_tip]) cylinder(r = holder_r, h = holder_len);
    }
    // Room for the capsule and its soft sleeve.
    translate([0, 0, cup_bottom + wall]) cylinder(r = capsule_d / 2 + iso, h = max(cup_top, boss_r) + 1 - (cup_bottom + wall));
    // Pin holes.
    rotate([0, 90, 0]) cylinder(d = pin_d + pin_fit, h = 2 * ring_in, center = true);
    if (small) {
      translate([0,0,-stem_tip]) cylinder(d=3, h=stem_tip);
      cross_hole();
      rear_cut(cup_bottom+wall,cup_r+1);
    }
    else {
      // The magnet's pocket, open at the bottom.
      translate([0, 0, -stem_tip - 0.1]) cylinder(d = magnet_d + 0.2, h = magnet_h + 0.1);
      // The capsule's wire: down through the cup and out the side of the stem.
      translate([0, 0, -(stem_tip - magnet_h - 2)]) cylinder(d = 3, h = stem_tip);
      translate([0, 0, -(stem_tip - magnet_h - 4)]) rotate([0, 90, 0]) cylinder(d = 3, h = magnet_d);
    }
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
      translate([ring_in - 0.1, 0, 0]) rotate([0, 90, 0]) cylinder(d = bearing_od + bearing_fit, h = bearing_w + 0.1);
      rotate([0, 90, 0]) cylinder(d = pin_d + 0.3, h = ring_out + 1);
    }
    for (a = [90, 270]) rotate([0, 0, a]) rotate([0, 90, 0]) cylinder(d = pin_d + pin_fit, h = ring_out + 1);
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
      translate([0, s * (arm_in - 0.1), 0]) rotate([s * -90, 0, 0]) cylinder(d = bearing_od + bearing_fit, h = bearing_w + 0.1);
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
module cradle_and_capsule() {
  color("gold") cradle();
  capsule();
  if (small) {
    color("peru") ballast();
    color("gold") retainer();
    color("silver") rivet();
    color("silver") magnet();
  }
}

// Frame coordinates. Construct one possible constant-length service loop.
// Find a waypoint on a sphere by increasing the bow normal to the tilt plane.
function cubic(a,b,c,d,t) =
  pow(1-t,3)*a + 3*t*pow(1-t,2)*b + 3*t*t*(1-t)*c + t*t*t*d;
function length_of(path,i=1) = i==len(path) ? 0 : norm(path[i]-path[i-1])+length_of(path,i+1);
function controls(a,b,p) =
  let(m=4*(b-a)/norm(b-a))
  [[a,a+3*a/norm(a),p-m,p],[p,p+m,b-3*b/norm(b),b]];
function loop_path(a,b,p) =
  let(pair=controls(a,b,p), steps=10)
  [for (j=[0:1]) let(c=pair[j]) for (i=[j:steps]) cubic(c[0],c[1],c[2],c[3],i/steps)];
function flex(a,b,u,v,r,len,lo=0,hi=90) =
  let(t=(lo+hi)/2, p=r*(cos(t)*u+sin(t)*v), path=loop_path(a,b,p))
  hi-lo < 0.001 ? path :
  length_of(path) < len ? flex(a,b,u,v,r,len,t,hi) : flex(a,b,u,v,r,len,lo,t);

module wiring(tx,ty,report=false) {
  down = [0,0,-1];
  axis = [sin(ty), -sin(tx)*cos(ty), -cos(tx)*cos(ty)];
  a = (stem_tip+lip_h+1.5)*axis;
  b = (bowl_in-0.5)*down;
  u = (axis+down)/norm(axis+down);
  n = cross(axis,down);
  v = norm(n)<0.00001 ? [1,0,0] : n/norm(n);
  loop = flex(a,b,u,v,bowl_in-3,loop_len);
  assert(abs(length_of(loop)-loop_len)<0.01, "Free lead cannot span this tilt");
  path = concat([(-cup_bottom-wall+wire_d/2+0.01)*axis],loop,[(bowl_out+handle_len)*down]);
  if (report) echo(curve=[ty,controls(a,b,loop[10])]);
  else for (i=[0:len(path)-2]) hull()
    for (j=[i,i+1]) translate(path[j]) sphere(d=wire_d,$fn=12);
}

include <pivot-loops.scad>

module wire_hits(tx,ty,pivots=false) {
  intersection() {
    if (pivots) pivot_route(tx,ty);
    else at_frame(tx,ty) wiring(tx,ty);
    union() {
      at_cradle(tx,ty) cradle_and_capsule();
      at_ring(tx,ty) ring();
      at_frame(tx,ty) { frame(); handle(); grille_shell(); }
    }
  }
}

module assembly() {
  at_frame(handle_tilt_x, handle_tilt_y) {
    color("lightsteelblue") frame();
    color("silver") handle();
    if (show_grille) grille();
  }
  color("orange") at_ring(handle_tilt_x, handle_tilt_y) ring();
  at_cradle(handle_tilt_x, handle_tilt_y) cradle_and_capsule();
  if (small) color("crimson") at_frame(handle_tilt_x,handle_tilt_y) wiring(handle_tilt_x,handle_tilt_y);
}

// The fit check: everywhere two parts would be in the same place at this tilt. If nothing is drawn, it fits.
// check_fit.py runs this over every tilt the head should handle.
module collisions(tx, ty) {
  if (small) {
    wire_hits(tx,ty);
    if (cos(tx)*cos(ty) >= cos(max_tilt)-0.000001) wire_hits(tx,ty,true);
  }
  intersection() { at_cradle(tx, ty) cradle_and_capsule(); at_frame(tx, ty) frame(); }
  intersection() { at_cradle(tx, ty) cradle_and_capsule(); at_frame(tx, ty) handle(); }
  intersection() { at_cradle(tx, ty) cradle_and_capsule(); at_frame(tx, ty) grille_shell(); }
  intersection() { at_cradle(tx, ty) cradle_and_capsule(); at_ring(tx, ty) ring(); }
  intersection() { at_ring(tx, ty) ring(); at_frame(tx, ty) frame(); }
  intersection() { at_ring(tx, ty) ring(); at_frame(tx, ty) grille_shell(); }
}

// Upright section through the wire bore. Leave the lead intact for contrast.
module section() {
  for (i=[0:$children-1]) intersection() {
    children(i);
    translate([-head_r,0,-bowl_out-6]) cube([2*head_r,head_r,bowl_out+20]);
  }
}

if (part == "pivots" && small) pivot_route(handle_tilt_x,handle_tilt_y);
else if (part == "pivot_check" && small) wire_hits(handle_tilt_x,handle_tilt_y,true);
else if (part == "pivot_study" && small) {
  echo(free=[x_free,y_free]);
  for (a=[-max_tilt:max_tilt]) echo(spans=[a,spans(a,a)]);
}
else if (part == "assembly") assembly();
else if (part == "section" && small) {
  color("lightsteelblue") section() frame();
  color("orange") section() ring();
  color("gold") section() { cradle(); retainer(); }
  color("peru") section() ballast();
  color("silver") section() { magnet(); rivet(); }
  color("dimgray") section() capsule();
  color("crimson") intersection() {
    wiring(0,0);
    translate([-head_r,-head_r,-bowl_out-6]) cube(2*head_r);
  }
}
else if (part == "mount_check" && small) {
  intersection() { rivet(); union() { cradle(); retainer(); ballast(); magnet(); } }
  intersection() { cradle(); magnet(); }
  intersection() { cradle(); ballast(); }
  intersection() { cradle(); retainer(); }
  intersection() { retainer(); magnet(); }
  intersection() { ballast(); retainer(); }
}
else if (part == "study" && small) {
  echo(head=[wire_d,loop_len,righting_30,stem_tip+lip_h,bowl_in,magnet_d,magnet_bore,magnet_h,lip_h]);
  for (angle=[0:1:max_tilt]) wiring(0,angle,true);
}
else if (part == "rivet" && small) rivet();
else if (part == "port_check" && small) intersection() {
  rear_air(cup_bottom+wall,cup_r+1);
  union() { cradle(); ballast(); wiring(0,0); }
}
else if (part == "ballast" && small) ballast();
else if (part == "retainer" && small) retainer();
else if (part == "magnet") magnet();
else if (part == "wiring" && small) at_frame(handle_tilt_x,handle_tilt_y) wiring(handle_tilt_x,handle_tilt_y);
else if (part == "coupon") coupon();
else if (part == "seat_check") {
  echo(max_tilt = max_tilt);
  // The capsule and sleeve must slide in from above, past both pin bosses.
  intersection() {
    cradle();
    translate([0, 0, capsule_mid - capsule_len / 2 + 0.001])
      cylinder(r = capsule_d / 2 + iso - 0.001, h = capsule_len + 10);
  }
}
else if (part == "collisions") collisions(handle_tilt_x, handle_tilt_y);
else if (part == "exploded") {
  color("lightsteelblue") translate([0, 0, -40]) frame();
  color("orange") ring();
  translate([0,0,40]) {
    color("gold") cradle();
    capsule();
    if (small) {
      color("peru") translate([0,0,-10]) ballast();
      color("gold") translate([0,0,-14]) retainer();
      color("silver") translate([15,0,-14]) rivet();
      color("silver") translate([0,0,-20]) magnet();
    }
  }
}
else if (part == "cradle") cradle();
else if (part == "ring") ring();
else if (part == "frame") frame();
else if (part == "handle") handle();
