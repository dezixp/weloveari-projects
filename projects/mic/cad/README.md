# The point-up head (version 0)

The guest holds the handle at any angle. Inside the head, the capsule (the part that hears) hangs in two pivoting
rings, like a ship's compass, with its weight below the pivots, so it always points straight up: at the guest's
mouth, with its deaf back toward Ari's low speakers. Why up: [the research](../research.md).

![Top: the head with an SM58 capsule. Bottom: with a small capsule. Each at rest, with the handle tilted 45° forward, and 45° sideways. The capsule stays upright](point-up-head-tilts.png)

Gray: the capsule. Gold: the cup that holds it. Orange: the moving ring. Blue: the frame on the handle, with a bowl
under the capsule. Clear: where the grille goes. Top row: an SM58 capsule. Bottom row: a small capsule, drawn at the
same scale.

- **Pivots:** two pairs of 3 mm steel pins in small ball bearings (MR63, 3 × 6 × 2.5 mm), so it turns freely and
  quietly.
- **Calming the swing:** a small disc magnet at the bottom of the hanging part moves past copper tape lining the
  bowl, which slows it (the trick self-leveling laser levels use). Whether copper tape is enough is untested.
- **Handling noise:** the capsule sits in a soft rubber or TPU sleeve inside the cup.
- **The wire:** runs down the stem and out the side, in a loose loop to the handle. It has to bend more easily than
  the head rights itself (the file prints that number).
- **Tilt range:** stays upright through 60° in any direction.

![The parts taken apart: frame, ring, cradle and capsule](point-up-head-exploded.png)

## Does it fit? Checked before printing

[check_fit.py](check_fit.py) leans the handle in 12 directions, further and further, and asks OpenSCAD whether any
two parts end up in the same place: the cup and capsule against the ring, the frame, the handle and the grille, and
the ring against the frame and the grille. It also caught its own planted mistakes (parts forced to overlap, and
tilts past the limit).

- **SM58 capsule:** nothing touches up to 70° in any direction. It needs 60°.
- **Small capsule:** nothing touches up to 60°. The first version hit at 45°, because the stem down to the magnet ran
  into the ring. The file now works out the ring and stem sizes from the tilt range so that can't happen.

What it can't check yet, before printing:

- **The capsule's real size.** The SM58 numbers are a placeholder until someone measures a cartridge with calipers.
- **How your printer prints.** Printers are off by 0.1 to 0.3 mm. A small test piece (one bearing pocket and one pin
  hole, a few minutes to print) settles the fits before the full parts.
- **How it moves.** Whether it settles quickly and doesn't rattle only shows on a printed one.

## The big question: which capsule

| Capsule | Head diameter | Hanging part | Pull back to upright at 30° |
|---|---:|---:|---:|
| A Shure SM58 cartridge (the R59 spare part; not measured yet) | about 100 mm | about 92 g | about 3.9 N·mm |
| A small electret capsule, about 14 mm, plus 20 g of brass | about 65 mm | about 25 g | about 1.7 N·mm |

An SM58's ball is 51 mm, and a tennis ball is about 67 mm. The SM58 cartridge makes a head twice the size of a normal
mic: it works, but it looks odd and weighs more. A small capsule makes a head about the size of a tennis ball, but
needs a small phantom-power circuit and rights itself less strongly.

## What's next

1. **Measure** a capsule and put the real numbers in the file, then run `python3 check_fit.py` again.
2. **Print a test piece** for the fits, then the moving parts (cup, ring, frame) in PETG with a dummy weight in place
   of the capsule. Does it swing back upright, and how quickly does it settle when you wave the handle around?
3. **Then add the capsule** and listen: rattle, handling noise, and the five-hold test from the main page.

[point-up-head.scad](point-up-head.scad) opens in [OpenSCAD](https://openscad.org) (free). Set `preset` to `sm58` or
`small`, and tilt the handle with `handle_tilt_x` and `handle_tilt_y` to watch it work.
