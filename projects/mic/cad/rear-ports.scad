// Rear-face port study for the assumed 14 mm capsule. Dimensions in mm.
// CC BY-SA 4.0, DeZi xP and contributors.
plenum_r = 6.2;
plenum_depth = 0.9;
vent_width = 3;
port_inner = 3.4;
port_outer = 6;
port_depth = 0.75;

// Keep an outer seating land. Two opposed outlets below the sleeve.
module rear_cut(floor_z, reach) {
  translate([0,0,floor_z-plenum_depth]) {
    cylinder(r=plenum_r,h=plenum_depth+0.1);
    translate([-vent_width/2,-reach,0]) cube([vent_width,2*reach,plenum_depth+0.1]);
  }
}

// Independent air gauge from the port band to both sides of the housing.
module rear_air(floor_z, reach) {
  translate([0,0,floor_z-port_depth]) {
    difference() {
      cylinder(r=port_outer,h=port_depth-0.01);
      translate([0,0,-1]) cylinder(r=port_inner,h=port_depth+2);
    }
    for (s=[0,180]) rotate([0,0,s])
      translate([-1.25,port_inner,0]) cube([2.5,reach-port_inner,port_depth-0.01]);
  }
}
