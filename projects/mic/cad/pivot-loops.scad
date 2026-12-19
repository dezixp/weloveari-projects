// Flexible spans between strain reliefs, in ring coordinates. Dimensions in mm.
// Included by point-up-head.scad. CC BY-SA 4.0, DeZi xP and contributors.
x_free = 22;
y_free = 24;
route_steps = 24;
function trace(c,n) = [for(i=[0:n]) cubic(c[0],c[1],c[2],c[3],i/n)];
// Each end tangent is locked to its own body. Solve only for positive arch height.
function arch(a,b,u,v,h) = [a,a+h*u,b+h*v,b];
function solve_arch(a,b,u,v,target,lo=0,hi=32) =
  let(h=(lo+hi)/2,c=arch(a,b,u,v,h),l=length_of(trace(c,96)))
  hi-lo<0.0001 ? assert(abs(l-target)<0.001,"Free lead cannot span this tilt") c :
  l<target ? solve_arch(a,b,u,v,target,h,hi) : solve_arch(a,b,u,v,target,lo,h);

function spans(x,y) =
  let(up=[0,0,1], cup=[0,-sin(x),cos(x)], frame_up=[-sin(y),0,cos(y)],
      a=[12,0,0]+6*cup, b=[20,0,8], c=[0,20,8], d=[0,29,0]+10*frame_up,
      m=[14,14,6], t=[-6,6,0])
  [solve_arch(a,b,cup,up,x_free),
   [b,b-5*up,m-t,m], [m,m+t,c-5*up,c],
   solve_arch(c,d,up,frame_up,y_free)];

module pivot_route(tx,ty) {
  paths=spans(cradle_angle(tx,ty),ring_angle(tx,ty));
  at_ring(tx,ty) for (k=[0:3]) {
    path=trace(paths[k],route_steps);
    color(k==0 || k==3 ? "crimson" : "teal")
      for(i=[0:route_steps-1]) hull()
        for(j=[i,i+1]) translate(path[j]) sphere(d=wire_d,$fn=10);
  }
}
