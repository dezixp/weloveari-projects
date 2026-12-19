# Designs for the mic

## The level grip (the one we're building)

![The same handle three times: tilted one way, upright, and tilted the other way. The mic on top stays level each time](m80-level-grip.jpg)

People like to hold a mic like a candle, with its top pointing up. Ari keeps telling them to point the top at their
mouth. [m80-level-grip.scad](m80-level-grip.scad) is a handle for the mic he already uses, the wired
[Telefunken M80](../research.md#retrofit-on-the-wired-handheld), that turns the candle hold into the right one. It
works like the handle of a phone gimbal, with no motor:

- **The grip and fork (orange)** are what the guest holds, upright.
- **The cradle (teal)** clamps onto the mic's handle with two rings.
- **The saddle (blue)** slides along the cradle's rail and carries the pivot. The mic hangs from that one pivot,
  38 mm above its centreline. With the pivot right above the point where the mic balances, the mic's own weight
  keeps it level while the handle leans toward the guest or away.

Leaning the handle sideways only rolls the mic around its own length, which doesn't change where it points. Turning
it left or right, and how high and how close it is, are still up to the guest.

| Part | File | Rough weight, printed solid |
|---|---|---:|
| Cradle | [m80-grip-cradle.stl](m80-grip-cradle.stl) | 28 g |
| Saddle | [m80-grip-saddle.stl](m80-grip-saddle.stl) | 20 g |
| Fork | [m80-grip-fork.stl](m80-grip-fork.stl) | 54 g |
| Grip | [m80-grip-grip.stl](m80-grip-grip.stl) | 103 g |

Lighter with normal infill. The mic itself is 430 g. Also needed: an M5 threaded rod about 85 mm long with two lock
nuts (the pivot), two rubber O-rings or washers (they sit each side of the pivot, and tightening the nuts sets how
freely it swings), two M3 × 16 screws and nuts (the rings), two M4 screws (to lock the saddle), one M4 × 35 bolt and
nut (fork to grip), and 1 mm soft tape to line the rings.

**Setting it up:** clamp the rings on, plug the cable in and drop it through the slot in the fork's crossbar, then
slide the saddle until the mic sits level, or nose-up a little for guests who hold it low. Lock the saddle.

**Checked on the computer** (`python3 -m unittest -v test_m80`): the handle swings 40° each way without touching the
mic or the cradle, wherever the saddle sits, and the saddle slides without catching.

**The numbers, from the file:** a mic 1 mm off balance sits 1.5° off level. At 10° off level its weight pulls it
back with about 28 N·mm. Left to swing freely it would rock about once every 0.7 s, which is why the pivot needs
some drag.

Not known yet, and nothing here has been printed:

- **Where the mic balances.** The saddle reaches from 73 to 99 mm from the mic's cable end. That range is a guess.
- **The handle's real size.** It is traced from a photo, good to about 1 mm. The rings have 1 mm of tape to take up
  some of that. The [gauge rings](#side-idea-a-sleeve-or-collar-for-the-wired-m80) would settle it.
- **Swinging and rattle.** A pivot right next to a microphone can be heard. This is the biggest risk.
- **The cable.** A stiff cable will push the mic off level. The slot in the crossbar is there to take the tug.
- **Whether hands fall into place.** The grip has finger hollows on the far side and a thumb flat on the near side,
  so the mic's head ends up toward the guest. That is a guess until strangers try it.
- **Drops,** and how Ari would stow it.
- **How close it's held.** The grip doesn't help with that. A soft chin rest on the cradle is the next idea.

### Printing it

[m80-level-grip-plate.3mf](m80-level-grip-plate.3mf) holds all four parts, laid out the way they print. It fits a
bed as small as 180 × 180 mm, which covers every Bambu printer. Open it in the printer's own program (Bambu Studio
for a Bambu), choose the printer and the material there, and slice. The file holds shapes only, with no print
settings, and it hasn't been opened in Bambu Studio yet: OpenSCAD reads it back correctly. The four STL files in the
table are the same parts in the same positions, for printing one at a time.

- **Material:** PLA for a first try. PETG is tougher if the printer allows it.
- **Supports:** turn them on. Only the cradle uses them, under its top ring. The other three parts are shaped to
  print without.
- **A place to start, not tested:** 0.2 mm layers, 4 walls, 20% infill.
- **How each part sits:** the fork lies flat so its layers run along the arms. The grip stands on its foot. The
  saddle stands on one end. The cradle stands on its wide ring so the layers run around both rings, which is what
  lets them clamp without splitting.
- **If the library limits how long a print can run,** print the grip on its own. It is the biggest part.
- **Holes come out a little tight.** Twist a drill bit through by hand if a screw or the rod won't go.

### Testing it without the mic

Nobody on the project has an M80. [m80-dummy-mic-plate.3mf](m80-dummy-mic-plate.3mf) is a stand-in to print: a
hollow copy of the mic's outside ([shell](m80-dummy.stl), 53 g, and [cap](m80-dummy-cap.stl)) that takes 75 US
nickels to reach the M80's 430 g. It should then balance about 93 mm from its closed end, inside the saddle's reach. It prints standing
on its flat nose with no supports: add a brim. [The test write-up](../level-grip-test.md) says what to do with it.

`python3 plate.py` makes all of these files again from the model.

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
