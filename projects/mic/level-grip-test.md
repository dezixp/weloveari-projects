# Testing the level grip without the real mic

The [level grip](cad/README.md#the-level-grip-the-one-were-building) has only been checked on a computer. This is
the first real test. You don't need a Telefunken M80: a printed stand-in filled with coins takes its place.

**What this can tell us:** whether the parts go together, whether the mic stays level and settles quickly, whether a
cable upsets it, and whether people who pick it up end with the mic pointed at their mouth.

**What it can't:** whether the rings fit a real M80 (the stand-in is copied from the same photo tracing, so it has
the same error), where a real M80 balances, and what the pivot sounds like through a mic. Those need the real mic.

## What you need

- The four printed parts and their hardware: see [Printing it](cad/README.md#printing-it) and the hardware list
  above it.
- The stand-in mic: print [m80-dummy-mic-plate.3mf](cad/m80-dummy-mic-plate.3mf) (a hollow shell and a cap, no
  supports, add a brim because it is tall).
- 75 US nickels ($3.75), or anything dense that fits a 22 mm tube. A kitchen scale.
- Paper towel, tape, one cable tie, a ruler, a phone to film with.
- A mic cable, if you have one.

## Build it

1. **Fill the stand-in.** Stand it on its closed end. Stack 75 nickels inside, pack paper towel on top so they
   can't slide, press the cap in and tape it. It should weigh 430 g, the same as the M80: add or take out a coin
   until it is within 5 g. It should balance on a finger about 93 mm from the closed end.
2. **Put the cradle on.** Line both rings with the soft tape, slide them over the stand-in's narrow end and tighten
   the two M3 screws. The flat nose is the "head" end.
3. **Hang it.** Slide the saddle onto the rail from the small ring's end. Put the rod through one fork arm, an O-ring, the saddle, the other
   O-ring and the other arm, with a lock nut on each end. Bolt the fork into the grip.
4. **Balance it.** Hold the grip upright and slide the saddle until the stand-in sits level. Tighten the saddle's
   two screws. Mark where the saddle ended up.

## The tests

Film each one from the side, with something level in the background (a shelf, a door frame). An easy way to read
the angle: if the nose is 3 cm higher or lower than the tail, the mic is 10° off level.

| # | Test | What to do | It passes if |
|---|---|---|---|
| 1 | Fit | Put it together. Swing the grip as far as it goes each way. | Nothing needs forcing or filing. The grip leans at least 35° each way before it touches anything. |
| 2 | Drag | Loosen the nuts until the mic swings freely, then tighten a little at a time. At each setting tilt the grip 30° and hold it. | There is a setting where the mic comes back to within 10° of level **and** stops moving within about a second. This is the test that matters most. |
| 3 | Balance | With the drag set, move the saddle 5 mm toward the nose and hold the grip upright. | The mic tips by roughly 8° (the model says 1.5° for each mm). Then put the saddle back. |
| 4 | Moving | Walk ten steps with it. Then bounce and wave it the way someone rapping would. | The mic stays within 10° of level while walking. Note what it does while bouncing: no pass mark yet. |
| 5 | Cable | Tie a mic cable to the tail through the small hole, drop it through the slot in the fork's crossbar and let 1.5 m hang. Tug it. | The mic still sits within 10° of level, and a tug moves the grip, not the mic. |
| 6 | Noise | In a quiet room, tilt and shake it next to your ear. | No click, squeak or rattle you can hear. This only catches loud faults: the real check needs a mic. |
| 7 | Hands | See below. | At least 4 of 5 people end with the mic pointed at their mouth without being told how. |
| 8 | Drop | Last of all, once, from waist height onto carpet. | Write down what broke or came loose. |

Why 10°: this kind of mic loses less than a tenth of a decibel when it points 10° off the mouth, so closer than
that buys nothing.

### The hands test

This is the reason the grip exists, so it is worth doing with care.

1. Find five people who haven't seen it. Don't explain what it does.
2. Hand each one the bare stand-in first: "Pretend this is a mic and say your name into it." Take a photo from the
   side.
3. Put the grip on a table and let them pick it up. Same line, same photo.
4. For each photo write down: where the mic points (at the mouth, up, or away), how far the nose is from the mouth
   (the stand-in is 18 cm long, which gives the scale), and whether they held the grip the right way round, with
   the mic's nose toward them.

Ask before taking anyone's photo, and keep the photos to yourself. Only the counts go in the results.

## Write down

| | Result |
|---|---|
| Printer and material | |
| Did the parts fit? What needed fixing? | |
| Stand-in's weight, and where the saddle ended up | |
| Was there a drag setting that passed test 2? How long to settle? | |
| Degrees of tip for 5 mm of saddle | |
| Walking and bouncing | |
| Cable | |
| Any noise | |
| Hands: with the bare stand-in, how many of 5 pointed it at their mouth? | |
| Hands: with the grip, how many of 5? Typical distance from the mouth? | |
| Drop | |

Send the results, and a clip if you have one, as an [issue](https://github.com/dezixp/weloveari-projects/issues).

## What the results decide

- **No drag setting passes test 2:** the pivot needs a real damper, or the idea needs rethinking.
- **It rattles:** the pivot needs a soft bushing before it goes near a real mic.
- **People hold it the wrong way round:** the grip's shape needs to say more clearly which side faces you.
- **People aim it right but hold it far away:** the next part to build is a rest that sets the distance.
- **Everything passes:** the next step is someone with a real M80.

If you own a different handheld mic, say which one. The cradle's rings can be remade to fit it, and then the noise
test can be done properly.
