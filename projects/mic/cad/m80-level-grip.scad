// M80 level grip, version 1. Untested: nothing here has been printed or tried on a mic.
// CC BY-SA 4.0, DeZi xP and contributors. All dimensions in mm.
//
// A handle like a phone gimbal's. The guest holds the grip upright, like a candle.
// The mic lies across the top in a cradle that hangs from one pivot above the mic's
// balance point, so its own weight keeps it level and pointed at the guest's mouth
// while the handle leans toward or away from them.
//
// The pivot is the Y axis through the origin. The mic points along +X, at the guest.
// The four printed parts (cradle, saddle, fork, grip) come out the way they sit on the printer's bed.
part = "assembly"; // [assembly,cradle,saddle,fork,grip,dummy,dummy_cap,collisions,saddle_check,report,coupon,joint,pin_check,axle_check,dummy_check]
reverse_joint = false;
pin_offset = 0;
tilt = 0; // how far the handle leans, degrees. Positive: its foot swings away from the guest.
pivot_at = 90; // where the pivot sits along the mic, from its cable end. Slide the saddle to balance.
$fn = 96;

// Handle shape of the mic, traced from a photograph: see m80-retrofit.scad.
stations = [[0,20],[5,25.1],[10,27.3],[25,28],[40,28.6],[55,29.2],
            [70,29.8],[80,30.4],[90,31.5],[100,33],[110,35.1],[115,36.2],
            [120,37.6],[125,39],[128,40]];
mic_mass = 430; // g, published
mic_len = 184;
head_r = 24;

// Cradle: two split rings on the mic's handle, joined by a rail over the top.
rings = [64,120]; // ring centres, from the cable end. They miss the badge (83 to 98).
ring_w = 12;
ring_wall = 4;
liner = 1.6; // soft tape inside each ring
rail_w = 14;
rail_h = 7;
post_w = 8;
// Saddle: slides along the rail and carries the pivot tube.
saddle_len = 28;
lip = 2.5;
slide_fit = 0.3;
tube_d = 13;
axle_d = 5.5; // M5 rod or bolt
// Fork and grip, held by the guest.
arm_t = 8;
arm_x = 16; // the fork is one flat shape this thick, printed lying down
washer = 1.5; // thrust washer stack per side, tune with shims
drop = 127; // pivot down to the top of the crossbar
bar_h = 11;
tang = [arm_x,14,21];
key = 5; // offset toward the open face of the grip
joint_fit = 0.3;
pin_d = 3.5;
bolt_d = 4.5;
eye_d = 4;
grip_len = 115;
strap_d = 5;
max_tilt = 90;

// Stand-in mic, for testing without an M80: a hollow copy of its outside, filled with coins to the same weight.
dummy_wall = 2;
catch_at = 105; // pair of ports between rings, forward of the rear eye
catch_d = 3.5;
catch_y = 5;
dummy_floor = 8; // solid at the cable end, then the hollow opens out at 45 degrees
coin = [21.21,1.95,5]; // a US nickel: diameter, thickness, grams
cap_plug = 4;
seam = 174;
cap_fit = 0.35;
head = [[133,21],[149,23],[155,23],[171,21],[177,19],[184,19]]; // the grille, with a flat nose to print on

function dia(z) = lookup(z,stations);
function outside(z) = z<=128 ? dia(z)/2 : lookup(z,concat([[128,20]],head));
function hollow(z) = max(0,min(outside(z)-dummy_wall,z-dummy_floor));
// The lowest point a coin can sit, found by stepping up from the cable end.
function coin_seat(z=dummy_floor) = hollow(z)>=coin[0]/2+0.3 ? z : coin_seat(z+0.5);
coins_that_fit = floor((seam-cap_plug-coin_seat())/coin[1]);
function ring_out(z) = dia(z+ring_w/2)/2 + liner + ring_wall;
rail_z0 = ring_out(rings[1]) - 1; // bottom of the rail, above the mic's centreline
pivot_up = rail_z0 + rail_h + tube_d/2 + 1.5; // pivot above the mic's centreline
arm_in = max(head_r, ring_out(rings[1])) + 4; // inner face of each fork arm
arm_y = arm_in + arm_t/2;
slide = [rings[0]-ring_w/2+saddle_len/2+0.5, rings[1]-ring_w/2-saddle_len/2-0.5]; // how far the pivot can go

assert(pivot_at>=slide[0] && pivot_at<=slide[1], "The saddle can't reach that far along the rail");
assert(rail_z0-lip-slide_fit > ring_out(rings[0]), "The saddle's lips would catch the first ring");
assert(abs(tilt)<=max_tilt);
top_z = -drop-bar_h;
pin_z = rail_z0+rail_h/2-pivot_up;
function lock_x(i) = 75+i*5;

module along_x() { rotate([0,90,0]) children(); }
module along_y() { rotate([90,0,0]) children(); }
// Everything that hangs is drawn with the mic's cable end at x = -pivot_at.
module on_mic() { translate([-pivot_at,0,-pivot_up]) children(); }

module mic() on_mic() along_x() {
  color("#252933") rotate_extrude() polygon(concat([[0,0]],[for(p=stations) [p[1]/2,p[0]]],[[0,128]]));
  color("silver") translate([0,0,128]) cylinder(d1=40,d2=42,h=5);
  color("#747b83") rotate_extrude() polygon([[0,133],[21,133],[23,149],[23,155],
        [21,171],[19,177],[16,181],[10,183],[0,184]]);
}

module ring(z) {
  out = ring_out(z);
  tail = z==rings[0] ? 8 : 0;
  translate([z-ring_w/2,0,0]) difference() {
    union() {
      along_x() cylinder(r=out,h=ring_w);
      // ears at the bottom, pulled together by one M3 screw
      for(s=[-1,1]) translate([0,s*1.5-(s<0?6:0),-out-9-tail]) cube([ring_w,6,12+tail]);
    }
    translate([-1,0,0]) along_x() cylinder(d1=dia(z-ring_w/2-1)+2*liner,d2=dia(z+ring_w/2+1)+2*liner,h=ring_w+2);
    translate([-1,-1.5,-out-10-tail]) cube([ring_w+2,3,out+tail]);
    if(tail) translate([ring_w/2,0,-out-12.5]) along_y() cylinder(d=eye_d,h=20,center=true,$fn=32);
    translate([ring_w/2,0,-out-4.5]) along_y() cylinder(d=pin_d,h=20,center=true,$fn=24);
  }
}

module cradle() on_mic() difference() {
  union() {
    for(z=rings) ring(z);
    translate([rings[0]-ring_w/2,-rail_w/2,rail_z0]) cube([rings[1]-rings[0]+ring_w,rail_w,rail_h]);
    for(z=rings) hull() {
      translate([z-ring_w/2,-post_w/2,rail_z0]) cube([ring_w,post_w,1]);
      translate([z-ring_w/2,-post_w/2,ring_out(z)-2]) cube([ring_w,post_w,1]);
    }
  }

  for(i=[0:5]) translate([lock_x(i),0,rail_z0+rail_h/2]) along_y()
    cylinder(d=pin_d,h=rail_w+2,center=true,$fn=32);
}

// A cross bolt through either cheek hole indexes the slide at half pitch.
module pin(x=0,d=3) translate([x,0,pin_z]) along_y() cylinder(d=d,h=26,center=true,$fn=32);
module axle(d=5) along_y() cylinder(d=d,h=90,center=true,$fn=32);
module saddle() {
  half = arm_in - washer;
  top = rail_z0 + rail_h - pivot_up; // top of the rail, seen from the pivot
  difference() {
    union() {
      translate([-saddle_len/2,-rail_w/2-4,top-rail_h-lip-slide_fit]) cube([saddle_len,rail_w+8,rail_h+lip+2*slide_fit+3]);
      hull() {
        translate([-saddle_len/2,-rail_w/2-4,top+slide_fit]) cube([saddle_len,rail_w+8,3]);
        along_y() cylinder(d=tube_d,h=rail_w+8,center=true);
      }
      // The tube, flat down to one end of the saddle: it prints standing on that end with no supports.
      hull() {
        along_y() cylinder(d=tube_d,h=2*half,center=true);
        translate([-saddle_len/2,-half,-tube_d/2]) cube([1,2*half,tube_d]);
      }
    }
    along_y() cylinder(d=axle_d,h=2*half+2,center=true,$fn=32);
    // channel for the rail, and the gap between the lips for the posts
    translate([-saddle_len/2-1,-rail_w/2-slide_fit,top-rail_h-slide_fit]) cube([saddle_len+2,rail_w+2*slide_fit,rail_h+2*slide_fit]);
    translate([-saddle_len/2-1,-post_w/2-0.5,top-rail_h-lip-slide_fit-1]) cube([saddle_len+2,post_w+1,lip+2]);
    for(x=[-7.5,0,7.5]) pin(x,pin_d);
  }
}

// A flat fork, with a closed tie point outside the hand and a one-sided lap joint.
module joint_bolt(d=bolt_d) translate([0,0,top_z-11]) along_y() cylinder(d=d,h=40,center=true,$fn=32);
module tongue(g=0) translate([-arm_x/2-g,key-tang[1]/2-g,top_z-tang[2]-g])
  cube([arm_x+2*g,tang[1]+2*g,tang[2]+2*g]);

module fork() difference() {
  union() {
    for(s=[-1,1]) hull() {
      translate([0,s*arm_y,arm_x/2-arm_t/2]) along_x() cylinder(d=arm_t,h=arm_x,center=true);
      translate([-arm_x/2,s*arm_y-arm_t/2,top_z]) cube([arm_x,arm_t,bar_h]);
    }
    translate([-arm_x/2,-arm_y-arm_t/2,top_z]) cube([arm_x,2*arm_y+arm_t,bar_h]);
    tongue();
  }
  axle(axle_d);
  translate([0,arm_y-8,top_z+bar_h/2]) along_x() cylinder(d=strap_d,h=arm_x+2,center=true,$fn=32);
  joint_bolt();
}

// Broad flat back on the bed. Layers run from the joint to the heel.
// Thumb shelf on the nose side, finger scallops opposite, flared heel.
module grip() translate([0,0,top_z]) difference() {
  along_y() linear_extrude(24,center=true) offset(r=3) offset(delta=-3)
    polygon([[-17,0],[17,0],[23,-20],[23,-25],[16,-31],[15,-103],
             [19,-grip_len],[-19,-grip_len],[-16,-103]]);
  for(i=[0:3]) translate([-24,0,-34-i*20]) along_y() cylinder(r=11,h=30,center=true);
  translate([0,0,-top_z]) { tongue(joint_fit); joint_bolt(); }
}

// In shell coordinates +X faces down when assembled. Cut only the lower wall.
// Straight leg from outer ear face to port mouth, ignoring edge bends and stretch.
function leg(dx) = norm([catch_at+dx-rings[0],catch_y-7.5,
    ring_out(rings[0])+12.5-sqrt(pow(outside(catch_at),2)-pow(catch_y,2))]);

module catch_ports(d) for(s=[-1,1])
  translate([12,s*catch_y,catch_at]) along_x() cylinder(d=d,h=10,$fn=32);

module shell(end) difference() {
  rotate_extrude() polygon(concat([[0,0]],[for(z=[0:end]) [outside(z),z]],[[0,end]]));
  rotate_extrude() polygon(concat([[0,dummy_floor]],[for(z=[dummy_floor+1:end]) [hollow(z),z]],
                                  [[hollow(end),end+1],[0,end+1]]));
  catch_ports(catch_d);
  translate([0,0,dummy_floor/2]) along_y() cylinder(d=pin_d,h=40,center=true,$fn=24);
}
module dummy() shell(seam);
// The removable nose finishes the 184 mm length. Print face down.
module nose() rotate_extrude() polygon(concat(
  [for(z=[seam:mic_len]) [outside(z),z]],
  [[0,mic_len],[0,mic_len-2],[outside(mic_len)-3,mic_len-2],
   [hollow(seam)-cap_fit-2,seam-cap_plug],[hollow(seam)-cap_fit,seam-cap_plug],
   [hollow(seam)-cap_fit,seam]]));
module dummy_cap() translate([0,0,mic_len]) rotate([180,0,0]) nose();

module print_cradle() translate([0,0,rings[1]+ring_w/2]) rotate([0,90,0]) translate([pivot_at,0,pivot_up]) cradle();
module print_saddle() translate([0,0,saddle_len/2]) rotate([0,-90,0]) saddle();
module print_fork() translate([0,0,arm_x/2]) rotate([0,-90,0]) fork();
module print_grip() translate([0,0,12]) rotate([90,0,0]) rotate([0,90,0]) translate([0,0,-top_z]) grip();

// Loose samples, same bed axes. Two bore slices plus a rail section, saddle,
// and a short working lap joint. Keep holes at their production orientations.
coupon_width = 2.4;
module coupon() {
  for(i=[0:1]) translate([i*58,0,-1]) intersection() {
    translate([0,0,ring_w/2]) rotate([0,90,0]) translate([-rings[i],0,0]) ring(rings[i]);
    translate([-27,-28,1]) cube([55,56,coupon_width]);
  }
  translate([0,58,-9]) intersection() { print_saddle(); translate([-10,-11,9]) cube([30,22,10]); }
  translate([12,58,-31]) intersection() {
    print_cradle(); translate([rail_z0,-rail_w/2,31]) cube([rail_h,rail_w,10]);
  }
  translate([83,50,0]) intersection() {
    print_grip(); translate([-16,-11,0]) cube([10,22,14]);
  }
  translate([94,50,0]) rotate([0,-90,0]) translate([arm_x/2,0,-top_z])
    intersection() { difference() { tongue(); joint_bolt(); } translate([-8,-2,top_z-16]) cube([16,5,10]); }
}

// Check the largest assumed handle, without compressible lining.
plug_r = 12;
module wired() on_mic() along_x() {
  translate([0,0,-65]) cylinder(r=plug_r,h=65);
  translate([0,0,128]) cylinder(r=head_r,h=56);
}
profile_error = 1;
module handle_check() intersection() {
  cradle();
  on_mic() along_x() rotate_extrude() polygon(concat([[0,0]],
    [for(p=stations) [p[1]/2+profile_error/2,p[0]]],[[0,128]]));
}
module held() { rotate([0,tilt,0]) { fork(); grip(); } }

if(part=="assembly") { mic(); color("#008982") cradle(); color("#1f5f8b") saddle(); color("#d9822b") held(); }
else if(part=="cradle") print_cradle();
else if(part=="saddle") print_saddle();
else if(part=="fork") print_fork();
else if(part=="grip") print_grip();
else if(part=="coupon") coupon();
else if(part=="dummy") translate([0,0,seam]) rotate([180,0,0]) dummy();
else if(part=="dummy_cap") dummy_cap();
else if(part=="handle_check") handle_check();
else if(part=="joint_hole") intersection() { joint_bolt(4); union() { fork(); grip(); } }
else if(part=="catch_check") intersection() { dummy(); catch_ports(3); }
// Independent gauges at the documented port centres. A moving cutter can
// otherwise carry its own gauge with it. Require intact material between ports.
else if(part=="port_locations") intersection() {
  dummy();
  for(y=[-5,5]) translate([11,y,105]) along_x() cylinder(d=3,h=11,$fn=32);
}
else if(part=="port_bridge") difference() {
  translate([15.2,-3,104]) cube([1,6,2]);
  dummy();
}
else if(part=="eye_check") intersection() {
  cradle();
  on_mic() translate([rings[0],0,-ring_out(rings[0])-12.5]) along_y() cylinder(d=3,h=20,center=true);
}
// Fixed rear eye centre, 64 mm from tail and 33 mm below the axis.
// Require a continuous annulus inside each ear, even if a cord still passes.
else if(part=="eye_rims") difference() {
  on_mic() for(y=[-4.5,4.5]) translate([64,y,-33]) along_y() difference() {
    cylinder(r=4,h=5.8,center=true);
    cylinder(r=2.1,h=6,center=true);
  }
  cradle();
}
else if(part=="tie_check") intersection() {
  fork(); translate([0,arm_y-8,top_z+bar_h/2]) along_x() cylinder(d=4,h=20,center=true);
}
else if(part=="joint") intersection() { fork(); rotate([0,0,reverse_joint?180:0]) grip(); }
else if(part=="pin_check") intersection() { pin(pin_offset); union() { saddle(); cradle(); } }
else if(part=="axle_check") intersection() { axle(); union() { saddle(); fork(); } }
else if(part=="dummy_check") intersection() { dummy(); translate([0,0,0.01]) nose(); }
else if(part=="wired_check") intersection() { held(); wired(); }
else if(part=="collisions") intersection() { held(); union() { mic(); cradle(); saddle(); } }
else if(part=="saddle_check") intersection() { saddle(); union() { mic(); cradle(); } }
else if(part=="report") {
  d = pivot_up/1000; m = mic_mass/1000; L = mic_len/1000;
  inertia = m*L*L/12 + m*d*d; // the mic as a plain rod: rough
  echo(catch_station=catch_at, leg_growth=leg(3)-leg(0));
  echo(pivot_up=pivot_up);
  echo(slide=slide);
  echo(fork_inner_width=2*arm_in);
  echo(tilt_per_mm_off_balance=atan(1/pivot_up));
  echo(pull_back_at_10_degrees_Nmm=m*9.81*pivot_up*sin(10));
  echo(coin_seat=coin_seat(),coins_that_fit=coins_that_fit,their_weight_g=coins_that_fit*coin[2]);
  echo(swing_period_s=2*PI*sqrt(inertia/(m*9.81*d)));
}
