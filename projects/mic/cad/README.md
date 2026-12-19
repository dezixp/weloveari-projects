# The point-up head (version 0)

The guest holds the handle at any angle. Inside the head, the capsule (the part that hears) hangs in two pivoting
rings, like a ship's compass, with its weight below the pivots, so it always points straight up: at the guest's
mouth, with its deaf back toward Ari's low speakers. Why up: [the research](../research.md).

![The head at rest, with the handle tilted 45° forward, and 45° sideways: the capsule stays upright](point-up-head-tilts.png)

Gray: the capsule. Gold: the cup that holds it. Orange: the moving ring. Blue: the frame on the handle, with a bowl
under the capsule. Clear: where the grille goes.

- **Pivots:** two pairs of 3 mm steel pins in small ball bearings (MR63, 3 × 6 × 2.5 mm), so it turns freely and
  quietly.
- **Calming the swing:** a small disc magnet at the bottom of the hanging part moves past copper tape lining the
  bowl, which slows it (the trick self-leveling laser levels use). Whether copper tape is enough is untested.
- **Handling noise:** the capsule sits in a soft rubber or TPU sleeve inside the cup.
- **The wire:** runs down the stem and out the side, in a loose loop to the handle. It has to bend more easily than
  the head rights itself (the file prints that number).
- **Tilt range:** stays upright through 60° in any direction.

![The parts taken apart: frame, ring, cradle and capsule](point-up-head-exploded.png)

## The big question: which capsule

The file works everything out from the capsule's size:

| Capsule | Head diameter | Hanging part | Pull back to upright at 30° |
|---|---:|---:|---:|
| A Shure SM58 cartridge (the R59 spare part; size not measured yet) | about 100 mm | about 92 g | about 3.9 N·mm |
| A small electret capsule, about 14 mm, plus 20 g of brass | about 52 mm | about 26 g | about 1.3 N·mm |

An SM58's ball is 51 mm, so the SM58 cartridge makes a head twice the size of a normal mic: it works, but it looks
odd and weighs more. A small capsule fits in a normal-size head, but needs a small phantom-power circuit and rights
itself less strongly.

## What's next

1. **Measure** an SM58 cartridge (or whichever capsule) and put the real numbers in the file.
2. **Print the moving parts** (cup, ring, frame) in PETG with a dummy weight in place of the capsule, and check:
   does it swing back upright, and how quickly does it settle when you wave the handle around?
3. **Then add the capsule** and listen: rattle, handling noise, and the five-hold test from the main page.

[point-up-head.scad](point-up-head.scad) opens in [OpenSCAD](https://openscad.org) (free). Set `preset` to `sm58` or
`small`, and tilt the handle with `handle_tilt_x` and `handle_tilt_y` to watch it work.
