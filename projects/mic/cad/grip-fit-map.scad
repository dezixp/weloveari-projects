// Identification view only. Print the unlabelled six-piece STL.
// openscad --render --camera=42,25,0,25,0,0,350 --projection=o --imgsize=960,760 --colorscheme=Tomorrow -o grip-fit-map.png grip-fit-map.scad
color("#087e86") import("m80-grip-coupon.stl");
module label(x,y,name) color("#1b3650") translate([x,y,0])
  linear_extrude(0.5) text(name,size=4.2,halign="center",font="Arial:style=Bold");
label(4,80,"Saddle");
label(40,80,"Rail");
label(70,80,"Pocket");
label(102,80,"Tongue");
label(0,-35,"Rear hoop");
label(58,-35,"Front hoop");
