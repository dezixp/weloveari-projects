// M80 level grip, version 0. Untested: nothing here has been printed or tried on a mic.
// CC BY-SA 4.0, DeZi xP and contributors. All dimensions in mm.
//
// A handle like a phone gimbal's. The guest holds the grip upright, like a candle.
// The mic lies across the top in a cradle that hangs from one pivot above the mic's
// balance point, so its own weight keeps it level and pointed at the guest's mouth
// while the handle leans toward or away from them.
//
// The pivot is the Y axis through the origin. The mic points along +X, at the guest.
// The four printed parts (cradle, saddle, fork, grip) come out the way they sit on the printer's bed.
part = "assembly"; // [assembly,cradle,saddle,fork,grip,dummy,dummy_cap,collisions,saddle_check,report]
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
liner = 1; // soft tape inside each ring
rail_w = 14;
rail_h = 6;
post_w = 8;
// Saddle: slides along the rail and carries the pivot tube.
saddle_len = 28;
lip = 2.5;
slide_fit = 0.3;
tube_d = 13;
axle_d = 5.4; // M5 rod or bolt
// Fork and grip, held by the guest.
arm_t = 8;
arm_x = 16; // the fork is one flat shape this thick, printed lying down
washer = 1.5; // rubber O-ring each side of the tube: tighten the axle nuts to set the drag
drop = 92; // pivot down to the top of the crossbar
bar_h = 12;
tang = [arm_x,12,28];
grip_d = 32;
grip_len = 115;
cable_d = 7;
max_tilt = 35;

// Stand-in mic, for testing without an M80: a hollow copy of its outside, filled with coins to the same weight.
dummy_wall = 2;
dummy_floor = 8; // solid at the cable end, then the hollow opens out at 45 degrees
coin = [21.21,1.95,5]; // a US nickel: diameter, thickness, grams
cap_plug = 6;
head = [[133,21],[149,23],[155,23],[171,21],[177,19],[184,19]]; // the grille, with a flat nose to print on

function dia(z) = lookup(z,stations);
function outside(z) = z<=128 ? dia(z)/2 : lookup(z,concat([[128,20]],head));
function hollow(z) = max(0,min(outside(z)-dummy_wall,z-dummy_floor));
// The lowest point a coin can sit, found by stepping up from the cable end.
function coin_seat(z=dummy_floor) = hollow(z)>=coin[0]/2+0.3 ? z : coin_seat(z+0.5);
coins_that_fit = floor((mic_len-cap_plug-coin_seat())/coin[1]);
function ring_out(z) = dia(z+ring_w/2)/2 + liner + ring_wall;
rail_z0 = ring_out(rings[1]) - 1; // bottom of the rail, above the mic's centreline
pivot_up = rail_z0 + rail_h + tube_d/2 + 1.5; // pivot above the mic's centreline
arm_in = max(head_r, ring_out(rings[1])) + 2.5; // inner face of each fork arm
arm_y = arm_in + arm_t/2;
slide = [rings[0]-ring_w/2+saddle_len/2+0.5, rings[1]-ring_w/2-saddle_len/2-0.5]; // how far the pivot can go

assert(pivot_at>=slide[0] && pivot_at<=slide[1], "The saddle can't reach that far along the rail");
assert(rail_z0-lip-slide_fit > ring_out(rings[0]), "The saddle's lips would catch the first ring");
assert(abs(tilt)<=max_tilt+25);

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
  translate([z-ring_w/2,0,0]) difference() {
    union() {
      along_x() cylinder(r=out,h=ring_w);
      // ears at the bottom, pulled together by one M3 screw
      for(s=[-1,1]) translate([0,s*1.5-(s<0?6:0),-out-9]) cube([ring_w,6,12]);
    }
    translate([-1,0,0]) along_x() cylinder(d1=dia(z-ring_w/2-1)+2*liner,d2=dia(z+ring_w/2+1)+2*liner,h=ring_w+2);
    translate([-1,-1.5,-out-10]) cube([ring_w+2,3,out]);
    translate([ring_w/2,0,-out-4.5]) along_y() cylinder(d=3.4,h=20,center=true,$fn=24);
  }
}

module cradle() on_mic() {
  for(z=rings) ring(z);
  translate([rings[0]-ring_w/2,-rail_w/2,rail_z0]) cube([rings[1]-rings[0]+ring_w,rail_w,rail_h]);
  for(z=rings) hull() {
    translate([z-ring_w/2,-post_w/2,rail_z0]) cube([ring_w,post_w,1]);
    translate([z-ring_w/2,-post_w/2,ring_out(z)-2]) cube([ring_w,post_w,1]);
  }
}

// The rail hangs on the saddle's two lips. One M4 screw from the top locks it.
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
    for(x=[-9.5,9.5]) translate([x,0,top]) cylinder(d=4.2,h=20,$fn=24);
  }
}

// One flat shape: two arms, a crossbar with a slot for the cable, and a tang for the grip.
module fork() {
  difference() {
    union() {
      for(s=[-1,1]) hull() {
        translate([0,s*arm_y,arm_x/2-arm_t/2]) along_x() cylinder(d=arm_t,h=arm_x,center=true);
        translate([-arm_x/2,s*arm_y-arm_t/2,-drop-bar_h]) cube([arm_x,arm_t,bar_h]);
      }
      translate([-arm_x/2,-arm_y-arm_t/2,-drop-bar_h]) cube([arm_x,2*arm_y+arm_t,bar_h]);
      translate([-tang[0]/2,-tang[1]/2,-drop-bar_h-tang[2]]) cube(tang);
    }
    along_y() cylinder(d=axle_d,h=2*arm_y+arm_t+2,center=true,$fn=32);
    // the cable drops through here, so a tug pulls on the handle and not on the mic
    translate([0,arm_y-11,-drop-bar_h/2]) along_x() cylinder(d=cable_d,h=arm_x+2,center=true,$fn=32);
    translate([-arm_x/2-1,arm_y-11-cable_d*0.4,-drop-bar_h-1]) cube([arm_x+2,cable_d*0.8,bar_h/2+1]);
    translate([0,0,-drop-bar_h-tang[2]/2-4]) along_y() cylinder(d=4.3,h=40,center=true,$fn=24);
  }
}

module grip() {
  top = -drop-bar_h;
  difference() {
    translate([0,0,top-grip_len]) hull() {
      translate([0,0,8]) cylinder(d=grip_d,h=grip_len-8);
      cylinder(d=grip_d-10,h=1);
    }
    translate([-tang[0]/2-0.2,-tang[1]/2-0.2,top-tang[2]-0.5]) cube([tang[0]+0.4,tang[1]+0.4,tang[2]+1]);
    translate([0,0,top-tang[2]/2-4]) along_y() cylinder(d=4.3,h=grip_d+2,center=true,$fn=24);
    // Finger hollows on the far side and a thumb flat on the near side, so the hand
    // falls into place with the mic's head toward the guest. A guess: test it.
    for(i=[0:3]) translate([-grip_d/2-7,0,top-34-i*21]) along_y() cylinder(r=11,h=grip_d+2,center=true);
    // its top slopes at 45 degrees so it prints without sagging
    translate([grip_d/2-2.5,grip_d/2,top-30]) rotate([90,0,0]) linear_extrude(grip_d) polygon([[0,0],[10,0],[10,34],[0,24]]);
  }
}

module dummy() {
  difference() {
    rotate_extrude() polygon(concat([[0,0]],[for(z=[0:mic_len]) [outside(z),z]],[[0,mic_len]]));
    rotate_extrude() polygon(concat([[0,dummy_floor]],[for(z=[dummy_floor+1:mic_len]) [hollow(z),z]],
                                    [[hollow(mic_len),mic_len+1],[0,mic_len+1]]));
    // for a cable tie, to hang a real cable off the tail
    translate([0,0,dummy_floor/2]) along_y() cylinder(d=3.5,h=40,center=true,$fn=24);
  }
}
// Closes the nose. Tape it on.
module dummy_cap() {
  nose = outside(mic_len);
  cylinder(r=nose,h=2);
  difference() {
    cylinder(r=nose-dummy_wall-0.2,h=2+cap_plug);
    translate([0,0,2]) cylinder(r=nose-2*dummy_wall-0.2,h=cap_plug+1);
  }
}

module held() { rotate([0,tilt,0]) { fork(); grip(); } }

if(part=="assembly") { mic(); color("#008982") cradle(); color("#1f5f8b") saddle(); color("#d9822b") held(); }
// Standing on the wide ring's end, so the layers run around both rings. The top ring needs supports.
else if(part=="cradle") translate([0,0,rings[1]+ring_w/2]) rotate([0,90,0]) translate([pivot_at,0,pivot_up]) cradle();
// Standing on one end.
else if(part=="saddle") translate([0,0,saddle_len/2]) rotate([0,-90,0]) saddle();
// Lying flat, so the layers run along the arms.
else if(part=="fork") translate([0,0,arm_x/2]) rotate([0,-90,0]) fork();
// Standing on its foot.
else if(part=="grip") translate([0,0,drop+bar_h+grip_len]) grip();
// Standing on its nose, open end down. The cap prints with its plug up.
else if(part=="dummy") translate([0,0,mic_len]) rotate([180,0,0]) dummy();
else if(part=="dummy_cap") dummy_cap();
// Both must be empty. The saddle is left out of the first: it is the pivot.
else if(part=="collisions") intersection() { held(); union() { mic(); cradle(); } }
else if(part=="saddle_check") intersection() { saddle(); union() { mic(); cradle(); } }
else if(part=="report") {
  d = pivot_up/1000; m = mic_mass/1000; L = mic_len/1000;
  inertia = m*L*L/12 + m*d*d; // the mic as a plain rod: rough
  echo(pivot_up=pivot_up);
  echo(slide=slide);
  echo(fork_inner_width=2*arm_in);
  echo(tilt_per_mm_off_balance=atan(1/pivot_up));
  echo(pull_back_at_10_degrees_Nmm=m*9.81*pivot_up*sin(10));
  echo(coin_seat=coin_seat(),coins_that_fit=coins_that_fit,their_weight_g=coins_that_fit*coin[2]);
  echo(swing_period_s=2*PI*sqrt(inertia/(m*9.81*d)));
}
