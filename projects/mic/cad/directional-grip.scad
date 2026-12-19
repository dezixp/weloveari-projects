// Fixed small-capsule grip studies, mm. CC BY-SA 4.0, DeZi xP and contributors.
// Hold the shaft vertically with the tactile cue toward the guest (-X).
include <rear-ports.scad>
part = "pair"; // [pair, grip, assembly, port_check, seat_check]
cue = "rib"; // [rib, flat]
pitch = 18; // degrees toward the cue
capsule_d = 14;
capsule_len = 10;
sleeve = 1.5;
exposed = 3;
$fn = 64;

seat_r = capsule_d/2 + sleeve;
floor_z = 19;
top = floor_z + capsule_len - exposed;
assert(pitch >= 0 && pitch <= 45 && seat_r < 11 && exposed < capsule_len);
assert(cue == "flat" || cue == "rib");

module tilted(angle) { rotate([0,-angle,0]) children(); }

module grip(angle, style) {
  difference() {
    union() {
      difference() {
        hull() {
          translate([0,0,-115]) cylinder(r=14,h=2);
          translate([0,0,-12]) cylinder(r=16,h=2);
        }
        if (style == "flat") translate([-33,-20,-116]) cube([21,40,108]);
      }
      if (style == "rib") hull()
        for (z=[-89,-28]) translate([-15,0,z]) sphere(r=2.5);
      // Flare keeps the hand below the capsule.
      translate([0,0,-14]) cylinder(r1=16,r2=20,h=5);
      hull() {
        translate([0,0,-10]) cylinder(r=20,h=1);
        tilted(angle) translate([0,0,top-1]) cylinder(r=12,h=1);
      }
    }
    translate([0,0,-116]) cylinder(r=9,h=107);
    translate([0,0,-12]) cylinder(r=3,h=15);
    tilted(angle) {
      translate([0,0,-2]) cylinder(r=3,h=floor_z+3);
      rear_cut(floor_z,30);
      translate([0,0,floor_z]) cylinder(r=seat_r,h=capsule_len+20);
    }
  }
}

module study(angle,style) {
  color("steelblue") grip(angle,style);
  tilted(angle) translate([0,0,floor_z]) {
    color("dimgray") cylinder(d=capsule_d,h=capsule_len);
    %translate([0,0,capsule_len]) cylinder(r=0.6,h=35);
  }
}

if (part == "pair") {
  translate([-34,0,0]) study(18,"rib");
  translate([34,0,0]) study(27,"flat");
}
else if (part == "grip") grip(pitch,cue);
else if (part == "assembly") study(pitch,cue);
else if (part == "seat_check") intersection() {
  grip(pitch,cue);
  tilted(pitch) translate([0,0,floor_z+0.001]) cylinder(r=seat_r-0.001,h=capsule_len+15);
}
else if (part == "port_check") intersection() {
  grip(pitch,cue);
  tilted(pitch) rear_air(floor_z,30);
}
