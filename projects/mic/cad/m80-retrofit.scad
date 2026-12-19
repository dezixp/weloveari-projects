// M80 Retrofit V1. Removable elastomer parts, all dimensions in mm.
// Two alternatives: a long grip sleeve, or a short collar under the head.
// CC BY-SA 4.0, DeZi xP and contributors. See README before using.
// z=0 is the cable end of the microphone, with the cable unplugged.
part = "assembly"; // [assembly,sleeve,installed,section,rings,body,clearance,report,collar,collar_assembly,collar_section,collar_clearance,gauges]
$fn = 144;
// Approximate silhouette from the standard front photograph, NOT measured sections.
// Replace with caliper readings at these stations, checking more than one azimuth.
stations = [[0,20],[5,25.1],[10,27.3],[25,28],[40,28.6],[55,29.2],
            [70,29.8],[80,30.4],[90,31.5],[100,33],[110,35.1],[115,36.2],
            [120,37.6],[125,39],[128,40]];
base = 42;
top = 112;
undersize = 0.4; // diametral reduction in free state, calibrate for material/printer
wall = 1.55;
stop = 2.2; // additional radial rise
rib = 0.30;
gauge_z = 66; // between the flat and the badge
gauge_h = 9;
ring_steps = [-0.4,0,0.4,0.8,1.2]; // diametral undersize of each trial ring
// Seen in the same photograph, unmeasured: a V-shaped flat on the front from the
// cable end to about z=58, a set screw near z=17 and the badge at about z=83 to 98.
flat_top = 58;
badge = [83,98];
screw_z = 17;
// Collar: a short ring that wedges where the handle flares, above the badge.
collar_z = 104; // lower edge when the handle matches the stations
collar_h = 14;
collar_wall = 1.3;
collar_rise = 4.6; // radial height of the hand stop
collar_under = 0.5; // diametral reduction in free state
head_d = 48; // published maximum diameter
fit_error = 1; // assumed diametral uncertainty of the stations
// Rigid slide-on gauges. Each stops where the handle reaches its bore.
gauge_bores = [29.2,33.5,35.5,37.5];
grille_start = 128; // assumed lower trim edge
base_keepout = 35; // reserve access to the cable end
function dia(z) = lookup(z,stations);
function bore(z,delta) = (dia(z)-delta)/2;
function relief(z) =
  let(t=top-z, f=z-base, a=(z-base-8)/5,
      bead=(a>=0 && a<=9) ? rib*pow(sin(180*a),6) : 0,
      crown=t<10 ? stop*pow(sin(180*t/10),2) : 0,
      edge=min(f,t))
  wall + bead + crown - (edge<0.6 ? 0.6-sqrt(max(0,0.36-pow(0.6-edge,2))) : 0);
assert(undersize>=0 && undersize<=1 && wall>=1.3 && wall<=2.5);
assert(stop>=0 && stop<=3 && rib>=0 && rib<=0.5);
assert(top-base>=64 && base>=0 && top<=128);
assert(gauge_z>=base && gauge_z+gauge_h<=top);
assert(gauge_z>=flat_top && gauge_z+gauge_h<=badge[0]);
assert(base_keepout>=screw_z+8);
assert(collar_z>=badge[1]+2, "Collar would sit on the badge");
assert(collar_h>=8 && collar_wall>=1 && collar_rise>=0);
for(i=[1:len(stations)-1]) assert(stations[i][0]>stations[i-1][0] && stations[i][1]>=stations[i-1][1]);
module sleeve(delta=undersize) {
  n=round((top-base)*5);
  rotate_extrude() polygon(concat(
    [for(i=[0:n]) let(z=base+i*(top-base)/n) [bore(z,delta)+relief(z),z]],
    [[bore(top,delta),top]],
    [for(i=[len(stations)-1:-1:0]) let(z=stations[i][0])
      if(z>base && z<top) [bore(z,delta),z]], [[bore(base,delta),base]]));
}
module notches(count,r,z) {
  // Count the notches to tell the rings apart.
  for(k=[0:count-1]) rotate([0,0,k*14]) translate([r,0,z]) rotate([0,90,0])
    cylinder(d=1.6,h=6,center=true,$fn=16);
}
module rings() {
  // Elastic trial rings, loosest first. All go at the SAME station, gauge_z.
  n=len(ring_steps);
  for(i=[0:n-1]) translate([(i-(n-1)/2)*40,0,0]) {
    d=ring_steps[i];
    a=bore(gauge_z,d);
    b=bore(gauge_z+gauge_h,d);
    difference() {
      rotate_extrude() polygon([[a,0],[a+wall,0],[b+wall,gauge_h],[b,gauge_h]]);
      notches(i+1,b+wall/2,gauge_h);
    }
  }
}
// Height at which the stations reach a given diameter.
function z_at(d) = lookup(d,[for(p=stations) [p[1],p[0]]]);
function slope(z) = (dia(z+2)-dia(z-2))/4;
module gauges() {
  // Print rigid. Slide each on from the cable end until it stops, then measure
  // from the cable end of the body to the ring's TOP face: that is [z, bore].
  n=len(gauge_bores);
  for(i=[0:n-1]) translate([(i-(n-1)/2)*52,0,0]) difference() {
    cylinder(d=gauge_bores[i]+7,h=5);
    translate([0,0,-1]) cylinder(d=gauge_bores[i],h=7);
    translate([0,0,-0.01]) cylinder(d1=gauge_bores[i]+1.6,d2=gauge_bores[i],h=0.8);
    notches(i+1,gauge_bores[i]/2+3.5,5);
  }
}
function hump(u) = pow(sin(180*pow(u,1.4)),2);
function collar_out(z,delta) =
  let(u=(z-collar_z)/collar_h, edge=min(z-collar_z,collar_z+collar_h-z))
  bore(z,delta) + collar_wall + collar_rise*hump(u)
    - (edge<0.5 ? 0.5-sqrt(max(0,0.25-pow(0.5-edge,2))) : 0);
collar_od = max([for(i=[0:60]) 2*collar_out(collar_z+i*collar_h/60,0)]);
// If the handle is thinner than the stations, the collar rides higher.
collar_ride = fit_error/slope(collar_z+collar_h/2);
assert(collar_od<=head_d, "Collar is wider than the head");
assert(collar_z+collar_h+collar_ride<=grille_start-4, "Collar could reach the grille");
module collar(delta=collar_under) {
  n=round(collar_h*8);
  rotate_extrude() polygon(concat(
    [for(i=[0:n]) let(z=collar_z+i*collar_h/n) [collar_out(z,delta),z]],
    [for(i=[n:-1:0]) let(z=collar_z+i*collar_h/n) [bore(z,delta),z]]));
}
module body() {
  rotate_extrude() polygon(concat([[0,0]],[for(p=stations) [p[1]/2,p[0]]],[[0,128]]));
}
module mic() {
  color("#252933") body();
  color("silver") translate([0,0,128]) cylinder(d1=40,d2=42,h=5);
  color("#747b83") rotate_extrude() polygon([[0,133],[21,133],[23,149],[23,155],
        [21,171],[19,177],[16,181],[10,183],[0,184]]);
  color("#292a2d") translate([0,0,149]) cylinder(d=48,h=5);
}
module fitted() { sleeve(0); }
if(part=="sleeve") translate([0,0,-base]) sleeve();
else if(part=="rings") rings();
else if(part=="installed") fitted();
else if(part=="body") body();
else if(part=="report") {
  echo(dimensions=[base,top,dia(base),dia(top),undersize,wall,stop,grille_start-top]);
  echo(collar=[collar_z,collar_z+collar_h,collar_od,collar_ride,grille_start-collar_z-collar_h]);
  echo(gauge_stops=[for(d=gauge_bores) [d,z_at(d)]]);
}
else if(part=="collar") translate([0,0,-collar_z]) collar();
else if(part=="gauges") gauges();
else if(part=="collar_clearance") intersection() {
  // Worst case: the collar has ridden up by collar_ride.
  translate([0,0,collar_ride]) collar(0);
  union() {
    translate([0,0,-1]) cylinder(r=40,h=badge[1]+1);
    translate([0,0,grille_start-4]) cylinder(r=40,h=70);
    difference() { cylinder(r=40,h=184); translate([0,0,-1]) cylinder(d=head_d,h=186); }
  }
}
else if(part=="collar_assembly" || part=="collar_section") {
  mic();
  color("#008982") difference() {
    collar(0);
    if(part=="collar_section") translate([-30,-30,0]) cube([60,30,150]);
  }
}
else if(part=="clearance") intersection() {
  fitted();
  union() {
    translate([0,0,-1]) cylinder(r=40,h=base_keepout+1);
    translate([0,0,grille_start]) cylinder(r=40,h=70);
    difference() { cylinder(r=40,h=184); translate([0,0,-1]) cylinder(r=24,h=186); }
  }
}
else if(part=="assembly" || part=="section") {
  mic();
  color("#008982") difference() {
    fitted();
    if(part=="section") translate([-30,-30,0]) cube([60,30,150]);
  }
}
