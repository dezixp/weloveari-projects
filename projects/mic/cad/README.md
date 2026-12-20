# Designs for the mic

## The level grip (the one we're building)

![Three views of the model with the handle leaning either way and the mic held horizontally](m80-level-grip.jpg)

Version 1 is a passive mini boom for the wired M80. The orange handle turns about a single axle.
The blue saddle and teal cradle hang below it. Balance the loaded rig so gravity tends to return the mic
to horizontal. It cannot steer left or right, raise a low hand or follow a mouth.
See [why level](../research.md#why-start-the-level-grip-horizontal), the [risks](../level-grip-risks.md)
and the [test sheet](../level-grip-test.md). The picture shows intended positions, with hardware omitted.
**[Six fit samples sliced](../level-grip-log.md) in reference profiles. No print or real mic trial yet.**

### Printing it

Use the 3MF files as geometry only. Keep the supplied orientations. Each layout has over 5 mm edge clearance
on 180 × 180 mm and stays below 180 mm tall in the Plate tests. Check purge lines and brims separately.
Start with PETG for handling trials or PLA for indoor fit checks. Try 0.2 mm layers, four walls and 20% infill.
Check bridges over small holes and the closed end of the dummy in preview. Block support inside bores.

1. **[Fit samples](m80-grip-coupon.3mf)** or [one STL](m80-grip-coupon.stl). Six loose pieces in one file.
   Try 0.24 mm layers and three walls, using the same extrusion calibration as production.
   The X1 Carbon 0.4 mm Generic PLA preview estimates 30m 29s, or 32m 22s with a 3 mm outer brim.
   Inspect bridges and first-layer adhesion. Record actual settings and fit in the [log](../level-grip-log.md).
2. **[Dummy and cap](m80-dummy-mic-plate.3mf)** ([body](m80-dummy.stl), [nose](m80-dummy-cap.stl)).
   Both stand open joint or nose face down as supplied. Brim the 174 mm body. Test the rings on it.
3. **[Fork, cradle and saddle](m80-level-grip-plate.3mf)**. The [fork](m80-grip-fork.stl) lies flat along
   both arms. The [cradle](m80-grip-cradle.stl) stands on the big ring to keep strands around the hoops.
   Support only its raised small ring and ears. Remove support fully. The [saddle](m80-grip-saddle.stl)
   stands on its broad end. Confirm the slide before printing the handhold.
4. **[Handhold](m80-handle-plate.3mf)** ([grip](m80-grip-grip.stl)). Flat on its side with the pocket up,
   so strands run along the handle. The separate plate preserves bed clearance with this orientation.

Solid PLA at 1.24 g/cm³ times STL volume gives about 64 g fork, 29 g cradle, 21 g saddle and 104 g handhold.
Normal infill changes that. Weigh the build with fasteners. The longer fork costs 35 mm of height over v0.
Pivot to heel is 253 mm. A one-sided arm would hang the load off one side of the hand.

### Fit samples

Use the [labelled drawing](grip-fit-map.png) to identify the six loose pieces called the fit coupon.
Cool before measuring. Keep a note of material, profile, actual bore sizes and any cleanup. Reject binding,
cracks, drooping ceilings, excess play or any fit that needs force. Remove first-layer flare before changing CAD.

- The two thin split hoops sample the taper about 68 and 124 mm from the cable end. Compare inside diameters
  using calipers and the [face-specific targets](../level-grip-log.md#cooled-coupon--actual-measurements). Try the dummy at those stations with loose liner strips.
  They sample bore size, not full clamp strength, badge passage or the real profile.
- Slide the short rail through the blue part's channel by hand and align the centre holes.
  Pass M3 through both and the smooth 5 mm axle through the round tube. Check for rocking.
- Seat the narrow tongue slice in the open pocket slice and pass M4 across both. These are sections through
  the bolt plane. They check width, bolt alignment and hole size. The full joint checks depth and reversal.
- In [the model](m80-level-grip.scad), adjust `slide_fit` or `joint_fit` (0.30 mm per side), `pin_d`,
  `bolt_d` or `axle_d` (3.5, 4.5, 5.5 mm) in 0.1 mm steps if needed. Keep the bolt snug without scraping.
  Change `liner` for bore radius allowance. Regenerate all affected pieces and repeat the coupon and checks.
  Never scale a whole plate to fix a hole.

### Hardware and assembly

Use flat washers and nylon-insert locknuts on all bolts. Sizes are starting lengths under the head.
Check full nylon engagement and a thread or two beyond it. Trim or cap exposed ends. Reject crushed plastic.

- Two M3 × 22–25 ring screws, one M3 × 30 saddle bolt, one M4 × 35 grip bolt.
- One M5 × 90 pivot bolt with a smooth bearing span through the saddle, or a smooth 5 mm axle threaded
  at both ends with two locknuts. Check shank length against the actual stack. Two low-friction nylon thrust
  washers with thin shims or compliant backing, targeting 1.5 mm per side inside the fork. No thread on the bearing.
- Removable soft lining in 0.5 mm increments, roughly 1–2.5 mm per side. Thin nonstretch braided cord
  for the catch, a soft tie through the bar and a reusable padded cable strap. Contrasting grip tape,
  soft foam for the optional dummy cue, padding for exposed hardware. Test supplies are on the test sheet.

1. Unplug first. Trial the bare cradle from the tail, large ring leading toward the grille.
   Centres are 64 and 120 mm from the tail. Keep the badge and grille clear. The photo error of ±1 mm
   in diameter gives about 1.1–2.1 mm radial room from a nominal 1.6 mm. Fit removable strips in stages,
   without dragging adhesive across the finish. Snug the two screws evenly. Leave a visible split.
   If the ears touch, add liner. Stop for badge interference, marking or creep.
2. **Dummy only.** Face the paired 3.5 mm ports at 105 mm down between the rings.
   Before packing, thread thin nonstretch cord in one port and out the other. Keep the inside span
   against the shell, clear of the coins. Weigh and balance the packed dummy outside the cradle.
   Feed the free ends through the large ring toward the nose as it passes the ports. Fit lining
   afterward. Stop if the cord catches. Run one leg down each side to the lower rear ear eye,
   pass through both ears and tie a closed loop outside. Keep the knot clear of the split and screw.
   Allow 1–2 mm slack per leg. Check again after packing, tightening and inversion. Reject sharp edges,
   pinched cord, damaged strands or binding. Repeat the arrest test before trusting any change.
   The tail hole is for the plug fixture. A direct loop to the tail or a connector **shortens** as the
   dummy slips nose first. Never use that route as the catch. No real-mic attachment is validated.
3. Slide the saddle on from the small ring end. Bolt across both cheeks and rail. The six rail holes
   run from 75 to 100 mm every 5 mm. Use the middle cheek hole for 75 through 95 mm, or an outer hole
   7.5 mm from centre for half steps. Lockable pivot range is 72.5–97.5 mm. Start at 92.5.
4. Seat the offset fork tongue in the side pocket and through-bolt it. Put the grille above the thumb shelf,
   finger hollows toward the cable. The joint blocks reversal, but the whole hanging unit can still be turned
   around before inserting the axle. Insert axle, thrust washer, saddle, washer, far arm and locknut.
   Take up side play without bowing the fork. Cover sharp ends. Keep hands below the crossbar.
5. Leave a loose cable loop from the plug to the bar. Thread the soft tie through the closed 5 mm hole
   and use it to secure the padded strap around the lead. Check jacket, bend and sweep. Tune balance with
   the cable attached. Remove load before moving the cross bolt. For stow, support the head and wrap
   the reusable strap around the parked assembly after freeing the cable. Never force it flat.

### What the checks mean

Run `python3 -m unittest` here. After changes run `python3 plate.py` to refresh files, then compare again.
Plate checks bed bounds, flat ceilings, saved volumes and imported 3MFs. They do not simulate extrusion.
LevelGrip checks sampled bare swings through ±90° at all 11 locks including the saddle, and a **separate** 48 mm head and
65 × 24 mm plug envelope through ±40°, extended to ±50° in 5° steps at all 11 lock stations for release.
A plug hits at +65° in a planted case. Neither includes flexible wire, cord,
hands, padding, screw heads or windscreen. Stay within measured travel. Other faults include the old short fork,
an oversized profile relative to the liner allowance, tight holes, reversed joint, misindexed lock, oversized nose plug
and thickened coupon. Nose clearance is checked 0.01 mm off its seating face to isolate the plug.

The model estimates 2.79 mm of straight cord growth per leg for 3 mm of nose-first motion.
A tail attachment loses tension. Two fixed 3 mm probes check the documented ports independently
of the cutters. A 1 × 6 × 2 mm block must remain solid inside the bridge between them.
Planted faults shift or merge the ports, enlarge them through the bridge or thin the wall.
A separate gauge requires material from radius 2.1 to 4 mm through the middle 5.8 mm of each rear ear
around the nominal eye centre. An enlarged eye, encroaching screw hole or displaced rear ring
can pass the cord probe and still fail this check. These gauges ignore bends at the ear, slack redistribution, stretch,
knots and shell strength. Verify independent arrest physically. It does not restrain tail-first slip.

The model's report puts the pivot 39.27 mm above centre. A point balance error of 1 mm gives atan(1/39.27)
≈ 1.46°. A nearest 2.5 mm index leaves up to 1.25 mm or 1.82° inside range. At 10° the mic alone gives
0.43 × 9.81 × 39.27 × sin(10°) ≈ 28.8 N·mm restoring torque. A 0.32 N sideways load at 90 mm can cancel it.
The uniform rod estimate is 0.67 s per free swing. None of these predict damping or prove the cable behaves.

Unknowns include real taper, badge, balance, connector and catch strength, layer strength, cold, wear,
impact, pinch clearance, friction, rattle through a live mic, first grabs, actual mouth distance, sound,
carry weight and stow space. Use the [bench gates](../level-grip-test.md) before any handoff.

## The point-up head (version 0, an earlier idea)

This came first, when the plan was a capsule that points straight up. It is kept as a study.

The design target is 60° of handle tilt. Inside the head, the capsule (the part that hears) hangs in two pivoting
rings, like a ship's compass, with its weight below the pivots, so gravity tends to point it straight up. The mouth may be off to one side.
Try the [angle test](../README.md#test-the-angle-before-printing) before building the head.

![Top: the head with an SM58 capsule. Bottom: with a small capsule. Each at rest, with the handle tilted 45° forward, and 45° sideways. The capsule stays upright](point-up-head-tilts.png)

Gray: the capsule. Gold: the cup that holds it. Orange: the moving ring. Blue: the frame on the handle, with a bowl
under the capsule. Clear: where the grille goes. Top row: an SM58 capsule. Bottom row: a small capsule, drawn at the
same scale. These overview pictures predate the small head redesign. See the small-head section and revision notes below.

- **Pivots:** two pairs of 3 mm steel pins in small ball bearings (MR63, 3 × 6 × 2.5 mm), so it turns freely and
  quietly.
- **Calming the swing:** a small magnet at the bottom of the hanging part moves past copper tape lining the
  bowl, which may slow it (the trick self-leveling laser levels use). Whether copper tape is enough is untested.
- **Handling noise:** the capsule sits in a soft rubber or TPU sleeve inside the cup.
- **The wire** exits sideways on the SM58 sketch. The small head compares the old axial route with two [pivot loops](#cable-and-damping).
  Even a light lead can bias the resting angle.
- **Tilt range:** the model allows 60° of travel in the sampled directions.

![The parts taken apart: frame, ring, cradle and capsule](point-up-head-exploded.png)

## Does it fit? Checked before printing

[check_fit.py](check_fit.py) first checks that the capsule and sleeve can slide into the cup from above.
The original cut left plastic across the opening in both sizes. The check now catches that fault.
It then samples 12 directions in 5° tilt steps plus the exact target and asks OpenSCAD whether any
two parts end up in the same place: the cup and capsule against the ring, the frame, the handle and the grille, and
the ring against the frame and the grille. For `small` it also checks the mount internally,
includes the collar, retainer and magnet in the moving solid, and checks the lead against the solids. It also caught its own planted mistakes (parts forced to overlap, and
tilts past the limit).

- **SM58 capsule:** clear through 70° at the sampled angles. It needs 60°.
- **Small capsule:** clear through 60° at the sampled angles. Run `python3 check_fit.py small` here to repeat.
  The first version hit the ring at 45°. The new ring allows room for the collar and retainer.

What it can't check yet, before printing:

- **The capsule's real size.** The SM58 numbers are a placeholder until someone measures a cartridge with calipers.
- **How your printer prints.** Try the coupon below with the actual hardware.
- **How it moves.** Whether it settles quickly and doesn't rattle only shows on a printed one.

## Check the bearing and pin fits

Print [fit-coupon.stl](fit-coupon.stl) at 100% with the 60 × 5 mm base on the bed. Use the intended
material and layer height. Face the larger openings toward you with the rounded cutout at top left.
Each pair has a bearing pocket on the left and a pin hole on the right.

| Pair | Bearing pocket | Pin hole | bearing_fit | pin_fit |
|---|---:|---:|---:|---:|
| Left | 6.0 mm | 2.8 mm | 0 | −0.2 |
| Middle | 6.1 mm | 2.9 mm | +0.1 | −0.1 |
| Right | 6.2 mm | 3.0 mm | +0.2 | 0 |

Start on the right. Choose the pocket that holds the bearing without binding the inner race and
the hole that grips the pin without splitting the plastic. They can come from different pairs.
Transfer the two offsets to the SCAD file. To try another range, set `part = "coupon"` and export
again. The middle pair uses your settings, with 0.1 mm steps either side. The flat coupon only
approximates the curved ring.

## The big question: which capsule

| Capsule | Head diameter | Hanging part | Pull back to upright at 30° |
|---|---:|---:|---:|
| A Shure SM58 cartridge (the R59 spare part; not measured yet) | about 100 mm | about 92 g | about 3.9 N·mm |
| A small electret capsule, about 14 mm, plus 20 g of brass | about 72 mm | about 25 g | about 1.3 N·mm |

An SM58's ball is 51 mm, and a tennis ball is about 67 mm. The SM58 cartridge makes a head twice the size of a normal
mic and adds weight. A small capsule makes a head about the size of a tennis ball, but
needs a small phantom-power circuit and rights itself less strongly.

### Small head and retention study

![Cutaway showing the brass collar in brown around the gold stem, a silver ring magnet and a red wire loop inside the blue bowl](small-section.png)

The picture shows the obsolete axial loop and predates the captive mount, rivet and rear vents. Set `preset="small"` and `part="section"` for this view. Use `exploded` for part locations.
All dimensions are design assumptions in mm. The reported diameter is twice the grille's inner
radius. Allow another 3 mm across the shell, before foam.

1. Slide the brass collar (20.73 OD × 8.4 ID × 8.4 high) over the 8 mm stem.
   Its larger OD compensates for the wider bore. Allow 0.1 mm adhesive at each flat face.
2. Load the 8 OD × 4 ID × 3 magnet from the **top** of the 11.6 OD retainer through
   its 8.2 bore. The integral floor has a 5 mm opening, giving 1.5 mm radial overlap.
   The magnet face sits 0.8 mm above the outside surface (0.7 mm floor plus 0.1 mm
   bond space). Bond to prevent chatter. Keep the axial passage open.
3. Slide the retainer onto the stem. The stem enters 4.1 mm and closes the pocket
   with 0.1 mm clearance above the magnet. Align the 0.9 mm cross holes along X,
   1.95 mm below the shoulder and offset 2.75 mm in Y. Fit the 0.8 mm rivet with
   two 1.3 × 0.4 heads in 1.5 mm counterbores. The magnet is already inside during
   forming. Support the socket independently and test with inert substitutes first.

The shoulder overlaps the collar by 1.6 mm radially. The cross hole now leaves
0.80 mm to both the 3 mm lead bore and the outer stem surface on the center section,
up from 0.30 mm. Drilling error, forming loads, head pull-through, adhesive squeeze-out
and magnet fracture still need testing. Use containment for pull, shake and drop
trials with inert parts. Inspect both the lip and the rivet after each trial.

At 8.5 g/cm³ the brass weighs 20.14 g centered 11.8 mm below the pivot. Including
the assumed 4 g capsule and 0.85 g magnet gives a center 10.4 mm down. This omits
plastic, sleeve, glue, pins, rivet and wire. The magnet face now sits 8.8 mm from
the nominal bowl surface upright, before lining. Inspect with `ballast`, `retainer`,
`rivet`, `magnet` or `section`.

### Rear-port clearance

[rear-ports.scad](rear-ports.scad) assumes a rear-facing port somewhere between radii
3.4 and 6 mm. Both small designs have a 6.2 mm radius recess 0.9 mm deep and two 3 mm
wide outlets along ±Y below the sleeve. This leaves a nominal 0.8 mm outer seating land
except at the outlets and 0.6 mm of floor over the brass. Keep adhesive out of the slots.
`part="port_check"` must be empty. It checks a 0.75 mm deep air space under that band
and two 2.5 mm wide paths to the outside of the cup or grip. The head check includes
the collar and upright lead. The gauge ends at the cup exterior.

Measure the real port positions, solder pads, terminal height and sleeve compression.
Side ports require a different cut. Check the assembled path through the ring, lining,
grille and foam at tilt. Compare front and rear pickup across frequency with the same
bare capsule and fixture. Open passages alone cannot establish the polar pattern.

### Cable and damping

**Keep the 34 mm route only as a failed control.** The red wire in `assembly`,
`section` and `wiring` bends too tightly. Use `part="pivots"` for the candidate
[pivot loops](pivot-loops.scad). Red spans flex with X and Y. The teal span follows
the moving ring. The two routes are alternatives. Each is checked independently
against the solids through the target cone. Use `pivot_check` to isolate the new one.

The pivot study covers only the continuous span between assumed strain reliefs.
It omits the actual supports, capsule and handle tails, individual strands, wire
self-contact, pins, bearings, terminals, electronics, copper lining and SM58 lead.
See [bend limits and release measurements](../research.md#moving-head-limits).
No route is ready for fabrication. In this directory run:

```sh
python3 check_fit.py small
python3 check_fit.py sm58
python3 study.py
python3 -m unittest -v
```

The tests force 0.3 mm relative motion at the magnet, collar, socket, stem and rivet heads to
check for mechanical stops. They also check all four grip combinations, plant blocked
vents, mount interference, short leads and a loop that crosses the grille. They check
curve resolution and trace the guides through upright, around the 60° rim and back
in 1° steps. Only the coarser fit sweep checks solid interference. The
stops establish nominal geometric capture only. No material strength is modeled.

## Directional grips

![Raised rib on the left grip and broad flat on the right. Both heads tilt toward the cue.](directional-grips.png)

[directional-grip.scad](directional-grip.scad) shows two rigid alternatives for a small capsule.
The left grip has an 18° head and raised rib. The right has a 27° head and flat. The thin lines
show aim. Hold the shaft upright with the cue facing you. Both have a hand stop and cable bore.
Both use the assumed rear recess above. They omit the grille, electronics and strain relief.

Set `part="grip"` or `"assembly"`, then choose `cue="rib"` or `"flat"` and `pitch=18` or `27`.
For each combination, `part="seat_check"` should render empty. Compare both cues at the
**same pitch** first. See the [model and handoff test](../research.md#what-if-the-grip-sets-the-angle).

## Side idea: a sleeve or collar for the wired M80

![Two M80 microphones: one with the long teal grip sleeve, one with the short teal collar under the head. In front: the loose collar, the loose sleeve and four orange gauge rings](m80-retrofit.jpg)

[m80-retrofit.scad](m80-retrofit.scad) has two soft parts for the mic Ari already uses, the wired
[Telefunken M80](../research.md#retrofit-on-the-wired-handheld). Each is one piece of flexible TPU that slides on
from the cable end, with no clips, glue or electronics. Print one or the other.

![Front view of both: the sleeve covers 70 mm of the handle and the badge and has a 2 mm lip; the collar is a 4.6 mm rounded ridge under the head and leaves the badge and handle bare](m80-compare.jpg)

| | Grip sleeve | Collar |
|---|---|---|
| Size | 70 mm long, on the middle of the handle | 14 mm tall, just under the head |
| Hand stop | a 2 mm lip at its top | a 4.6 mm rounded ridge, as wide as the head (47.5 mm against 48) |
| Weight | about 15 g | about 7 g |
| Covers the badge | yes | no |
| If the handle is 1 mm off the estimate | loose, or hard to push on | sits about 5 mm higher or lower |

**What they do:** give the hand a place to stop below the grille, so it's less likely to creep up and cover it. A
[covered grille hears the speakers](../research.md#cupping-the-ball-makes-it-worse). **What they don't do:** fix a mic
held too far away or pointed at the speakers. Someone who wants to cup the ball still can.

**Start with the collar.** It wedges where the handle flares, so the fit doesn't depend on exact numbers, and it
leaves the badge and the screw near the cable end uncovered.

### The handle isn't measured yet

Nobody on the project has an M80. The handle's shape in the file is traced from the maker's product photo and scaled
to the published 184 × 48 mm. The photo's length and width disagree by 2%, so treat every diameter as good to about
1 mm. The same photo shows three things the parts have to respect: a V-shaped flat on the front up to about 58 mm
from the cable end, a set screw at about 17 mm, and the badge from about 83 to 98 mm.

**If you have an M80, measure it in a minute** with [m80-gauges.stl](m80-gauges.stl): four rigid rings (PLA or PETG),
told apart by 1 to 4 notches.

1. Unplug the cable. Slide a ring on from the cable end until it stops. Don't force it.
2. Measure from the cable end of the mic's body to the ring's top face.
3. Do the same for the other three, and share the four numbers.

| Notches | Ring's hole | Where the file expects it to stop |
|---:|---:|---:|
| 1 | 29.2 mm | 55 mm |
| 2 | 33.5 mm | 102 mm |
| 3 | 35.5 mm | 112 mm |
| 4 | 37.5 mm | 120 mm |

Each pair goes into `stations` in the file as `[distance, hole]`. If the badge stands proud of the handle, say so:
ring 1 has to stop below it.

### Printing

- **Collar:** [m80-collar.stl](m80-collar.stl), TPU 95A, wide end up, no supports.
- **Sleeve:** [m80-sleeve.stl](m80-sleeve.stl), TPU 95A, upright, no supports. Print
  [m80-rings.stl](m80-rings.stl) first: five short rings of the sleeve, from loose (1 notch) to tight (5 notches).
  They all go at the same place, 66 mm from the cable end. Pick the one that grips without a fight and set
  `undersize` to match: −0.4, 0, 0.4, 0.8 or 1.2.

`python3 -m unittest -v test_m80` checks that both parts stay clear of the grille, the cable end and the badge, that
the collar is no wider than the head, and the weights. It checks them against the traced shape, not a real mic.

Not tested at all: fit on a real M80, slipping in wet hands, rubbing noise, how it stows, whether it changes what the
mic picks up, and whether strangers hold the mic any better with it.

## What's next

1. **Run the [18° cardioid comparison](../README.md#test-the-angle-before-printing) first.** Measure a capsule and put the real numbers in the file, then rerun `python3 check_fit.py small` or `python3 check_fit.py sm58` as appropriate.
2. **Design the strain reliefs and fixed tails**, check actual strand bend limits and verify capture on sacrificial parts before a moving build.
3. **Print a test piece** for the fits, then the moving parts (cup, ring, frame) in PETG with a dummy weight in place
   of the capsule. Does it swing back upright, and how quickly does it settle when you wave the handle around?
4. **Then add the capsule** and listen: rattle, handling noise, and the five-hold test from the main page.

[point-up-head.scad](point-up-head.scad) opens in [OpenSCAD](https://openscad.org) (free). Set `preset` to `sm58` or
`small`, and tilt the handle with `handle_tilt_x` and `handle_tilt_y` to watch it work.
