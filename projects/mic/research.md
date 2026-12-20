# Research: a mic anyone can hold

What already exists, what the numbers say, and what that points us at. Written 2026-12-18. Sources at the end.

## Retrofit on the wired handheld

The [Rig Rundown at 3:13–3:19](https://www.youtube.com/watch?v=IQLl7fZ9YxI&t=193s)
shows the wired handheld, labels it Telefunken M80 and shows Ari putting it away
by the rig. He mentions wanting a holster. [Telefunken's M80 specifications](https://www.telefunken-elektroakustik.com/products/m80?variant=45416998568022)
give 184 mm length, 48 mm diameter and 430 g. That diameter cannot size a sleeve.
Confirm the current model, measure the handle at both ends of the proposed grip
and check clearance with the windscreen, cable, controls and storage position.

Keep the cable. The [wireless link at 2:00](https://www.youtube.com/watch?v=IQLl7fZ9YxI&t=117s)
is for HDMI video. The [cellular links](https://www.youtube.com/watch?v=IQLl7fZ9YxI&t=60s)
carry the stream. Neither explains a preference for wired mic audio. No direct
statement about that preference was located in the rundown or ROLI walkthrough.
Telefunken offers an [M80-WH head](https://www.telefunken-elektroakustik.com/products/m80-wh-wireless-capsule)
with the same diaphragm and transformer. A radio adds power and reception dependencies
and [digital processing can add delay](https://www.shure.com/en-GB/insights/digital-wireless-latency-explained).
Changing transport alone cannot compensate for holding the capsule too far away.

Test a short, one-piece removable elastomer sleeve with a shallow rounded hand stop
below the grille. No loose clips, electronics or cable loading. Keep every acoustic
opening clear because [covering the grille changes directionality](https://www.shure.com/en-US/docs/education/house-of-worship-audio-systems).
Compare bare and sleeved under dry and wet handoffs. Check slipping, rubbing noise,
cleaning, removal and one-handed stowage. Drop-test a weighted dummy first. Reject
the sleeve if it snags, migrates, alters pickup or fails to improve uncoached holds.

Keep the upright versus 18° test first. The generic supercardioid model adds 6.0 dB
of matched beat at the chin and 7.9 dB at the chest when tilted 18° toward the guest.
These are two-source estimates, not M80 measurements. The rear pickup lobe matters.
Record the direct mic, speaker mix and stream mix separately if available.

## Why start the level grip horizontal

Here the capsule faces the guest. Pitch is **up from horizontal**, so use `grip_axis(90 - pitch, 0)`
in [holds.py](tools/holds.py). At each fixed capsule position take `v, b = levels("supercardioid", position, axis)`.
The table shows changes from horizontal in voice v and in beat after matching voice (b − v). Positive beat is worse.
The assumed mouth is at 1.55 m. These are point sources with a generic rear lobe and a rejection floor.

| Forward / below mouth | 20° voice / beat change, dB | 25° voice / beat change, dB |
|---|---:|---:|
| 4 / 0 cm | −0.34 / +8.26 | −0.53 / +9.78 |
| 5 / 10 cm | +2.08 / +6.55 | +2.45 / +7.31 |
| 10 / 30 cm | +2.52 / +5.43 | +2.99 / +5.77 |

At the last position the mouth is atan(30/10) = 71.6° up. Even 25° misses by 46.6°.
The horizontal 4 cm voice estimate is 27.96 dB versus 5.11 dB at the chest, a 22.85 dB difference.
For the grip, hand height and capsule height differ. With the hand halfway down the straight grip
the model raises the centreline about 127 + 11 + 57.5 − 39.3 = 156 mm above the hand.
Lift it the rest of the way. Start at 0°, then compare actual positions and recordings.
A real grille, windscreen, speaker arrangement and moving cable may change the choice.

## How distance and aim change the mix

[tools/holds.py](tools/holds.py) is a rough model of Ari's setup: a guest about 0.8 m (2.5 ft) in front of the rig,
his speakers hanging low on its front, the guest's mouth well above them. It compares each way of holding the mic
with holding a regular (cardioid) vocal mic at the lips. "Voice" shows the change for a cardioid. The other
columns are how much more beat the mic picks up once the guest is turned back up to the same level: more beat means
the guest sinks into the mix, and the speaker gets closer to ringing.

| Hold | Voice | More beat: cardioid | Supercardioid | Omni |
|---|---:|---:|---:|---:|
| At the lips, pointed at the mouth | 0 dB | 0 dB | −10 dB | +14 dB |
| Below the chin, pointed up at the mouth | −11 dB | +2 dB | +13 dB | +26 dB |
| At the chest, pointed up at the mouth | −21 dB | +14 dB | +21 dB | +37 dB |
| At the chest, pointed straight ahead | −30 dB | +45 dB | +50 dB | +37 dB |
| At the chest, tipped 30° down | −39 dB | +55 dB | +56 dB | +37 dB |
| Arm's length, pointed at the mouth | −24 dB | +25 dB | +20 dB | +42 dB |

It's a model (outdoors, ideal patterns, nothing rejected by more than 24 dB), so trust the differences, not the
exact numbers, until someone measures it. What it says:

- **Aiming at the mouth helps.** His speakers are low and mouths are high, so a mic pointing up at the face has
  its deaf side (the back) toward the speakers. At the chest, pointing up instead of straight ahead is about 30 dB
  less beat.
- **Below the chin, aimed at the mouth, comes close to the lips in this model.** The voice drops 11 dB, but so does the beat, so
  turning the guest up costs only about 2 dB. That's a hold strangers already do (the "ice cream cone"), so it's a
  realistic target. The lips aren't the only right answer.
- **Turning up alone fails when the mic points at the speakers.** Pointed ahead or down at the chest, bringing the
  voice back brings 45 to 55 dB more beat with it. No compressor or gain trick gets around that.
- **Don't switch to an omni** (the kind TV reporters use for street interviews): it hears his speakers as well as
  the voice in every hold.
- **A supercardioid isn't automatically better here.** It's the usual advice for more volume before ringing, and it
  wins at the lips and at arm's length, but its back lobe points down at his speakers whenever the mic points up.
  Test before buying.

## Will a hanging capsule do the same thing?

Gravity points the capsule straight up. A guest usually holds it a little in front of their mouth.
Here is the same model with a cardioid at each position, rotating only the capsule. The last two
columns compare speaker pickup after matching the voice level to the lips reference.

| Position relative to the mouth | Voice straight up | Beat aimed at mouth | Beat straight up |
|---|---:|---:|---:|
| 5 cm forward, 10 cm down (chin) | −11.9 dB | +2.4 dB | +9.4 dB |
| 10 cm forward, 30 cm down (chest) | −20.7 dB | +14.4 dB | +21.7 dB |
| 45 cm forward, 20 cm down (arm extended) | −27.4 dB | +24.7 dB | +21.3 dB |

At the chin, tilting about 27° toward the mouth changes voice pickup by only half a decibel,
but it puts the speakers closer to the back of the mic. That accounts for most of the 7 dB
difference in the mix. At the chest, straight up still beats pointing ahead by about 23 dB.
At arm's length the comparison reverses. A fixed tilt would also depend on which way the guest
turns the handle.

Run `python3 tools/holds.py` to compare all three patterns. These are idealized pickup estimates.
They can't tell us how much gain is safe, how the grille changes the sound, or how fast the head
will settle. Try the [paired test](README.md#test-the-angle-before-printing) first.

## What if the grip sets the angle?

The [fixed grips](cad/README.md#directional-grips) tip the capsule toward a tactile cue.
The second table from `python3 tools/holds.py` holds the capsule position fixed and the shaft
vertical. Turn is rotation around that shaft. Zero faces the guest. These are changes in
**cardioid beat pickup after matching voice, relative to straight up**. Negative is better.

| Position | Pitch | Facing guest | 45° off | Sideways | Backwards |
|---|---:|---:|---:|---:|---:|
| Chin | 18° | −7.0 | −4.3 | +1.3 | +6.4 |
| Chin | 27° | −7.0 | −4.3 | +2.7 | +9.1 |
| Chest | 18° | −7.1 | −4.0 | +1.0 | +5.5 |
| Chest | 27° | −8.8 | −4.8 | +2.1 | +7.8 |
| Arm extended | 18° | −1.9 | −0.7 | +3.5 | +9.2 |
| Arm extended | 27° | −2.5 | +0.1 | +5.5 | +13.3 |

**Try 18° first for a cardioid.** At the chin both pitches reach the model's rejection
floor for both speakers. Voice rises only 0.4 to 0.5 dB. At the chest 27° buys another
1.7 dB when aligned, but costs an extra 2.3 dB backwards. Neither grip protects against
a reversed handoff. A gravity head trades the aligned benefit for immunity to shaft rotation
if it settles within travel. An omni gets no directional benefit. With a supercardioid,
18° facing the guest actually adds 6.0 dB at the chin. Confirm the pattern first.

Add 18° to the [paired angle test](README.md#test-the-angle-before-printing). Then compare
rib and flat at 18° in randomized handoffs with inert mockups. Without coaching, record
which way the cue faces, shaft lean, distance and whether fingers cover the head. Repeat
with each hand. If the cue often ends up sideways or reversed, compare the observed holds
against straight up before choosing a grip. A moved capsule or leaning shaft changes the table.

## Can an array recover a bad hold?

**Worth a bench test if a clean beat feed is available.** A single well-aimed
cardioid still wins at the chin. Keep the 18° comparison first. For guests who
point the head away, [array_trial.py](tools/array_trial.py) tests six outward
cardioids facing opposite directions along three axes. One channel goes to the
output at a time, with a short crossfade. This is an offline simulation.

| Hold or stress case | Change in voice-to-interference ratio with feed, dB |
|---|---:|
| At the lips | 0.0 / 0.0 |
| Chin, 18° toward guest | −0.5 / −1.4 |
| Chin, pointing sideways | +17.8 / +16.5 |
| Chest, straight up | −0.4 / 0.0 |
| Chest, pointing at rig | +18.3 / +18.2 |
| Chest, 30° down toward rig | +29.5 / +29.8 |
| Chest toward rig, nearby second voice | +15.4 / +14.9 |
| Chest toward rig, feed late by 400 ms | +6.6 / 0.0 |

Each pair gives the medians for two synthesized voices (Samantha / Daniel) over
six shaft rotations from 0° through 75° in 15° steps. Positive means a cleaner
signal than the front capsule in the **same hold**. The worst holds start very
poorly. At the chest facing the rig, roughly −10 dB becomes +8 dB, still below
the +13 dB of a plain upright cardioid at that position. No gain in feedback
margin or speech intelligibility has been measured.

The front diaphragm stays at the position in the [hold model](tools/holds.py).
Each diaphragm sits 12 mm from the assumed center. Use the same ideal patterns,
distance law and −24 dB rejection floor, now with fractional propagation delays
at 343 m/s. Both speakers play the same generated beat, each at twice the
talker's source RMS. The second voice, when present, is at (0.15, 0.55, 1.5) m.
The 90° turn is a change between calibration and speech, with no motion during
the utterance. This omits hands, reflections, capsule mismatch, self-noise,
distortion, wind, live feedback and the physical fit of the six capsules.

### How the selector chooses

Every 100 ms, fit each mixed channel to delayed copies of the electrical beat
(0–6 ms) and rank by total power divided by fitted beat power. Switch on the
next block with a 15 ms fade if the ratio beats the current channel by 26%
and at least one channel has 70% of its power explained by the feed. Those
thresholds were tuned on the first synthetic example. The second voice used
the same settings. This chooses a channel without subtracting the beat or
identifying the guest. A competing talker can win. The first block uses the
front capsule. Real-time execution cost and switching artifacts need testing.

Picking the loudest channel lost 16–17 dB at the 18° chin hold. An alternative
without a feed divides mixed power by one second of beat-only calibration per
channel. Facing the rig after calibrating upright, that recovered 11–12 dB
versus about 18 dB with the feed. The best fixed face in the script uses isolated
sources for comparison only. The live choices never see isolated speech.

Run from the project directory with NumPy and two mono 16 kHz PCM16 speech WAVs.
Swap the inputs to test the other voice. With no rival file the stress case
uses a time-shifted copy of the first talker.

```sh
python3 tools/array_trial.py voice.wav --rival other.wav --demo /tmp/array-demo
python3 -m unittest discover -s tools -v
```

Compare `turn/front.wav`, `turn/calibrated.wav` and `turn/feed.wav` at fixed volume.
The script matches speech RMS offline and applies one common peak scale to all
versions. No automatic gain control is tested. Keep the mic out of the speaker
mix for the first bench trial. Record six synchronized raw channels plus the dry
beat, repeat the holds with continuous turns and an independent nearby talker,
then score speech-only and beat-only repetitions using the same switching trace.
Check whether a beat-only output is available on the actual rig before designing
around it. A feed containing the guest's voice could penalize the desired signal.

## Moving head limits

The [small head](cad/README.md#small-head-and-retention-study) is a CAD study. Run
`python3 cad/study.py` to reproduce these estimates from OpenSCAD. The 18° cardioid
grip remains the first acoustic comparison. Nothing here establishes physical performance.

### Can the lead follow the motion?

The failed control uses guides 1.5 mm beyond the retainer floor and 0.5 mm before
the bowl. The revised pocket moves the magnet inward while keeping those guides fixed.
The model fits two cubics and sets the length of 20 straight chords to 34 mm. Sampling both smooth
cubics at 400 intervals each gives the following results.

| Handle lean | Smooth length | Tightest centerline radius |
|---|---:|---:|
| 0° | 34.20 mm | 0.53 mm |
| 5° | 34.20 mm | 0.55 mm |
| 30° | 34.14 mm | 0.73 mm |
| 60° | 34.08 mm | 0.89 mm |

**Reject this route as a round 1.2 mm bundle.** Upright, the inside of the bend would
fold through itself. Separate strands could rearrange. Get the actual moving bend limit
for each insulated lead and temperature range ([igus bend guidance](https://toolbox.igus.com/motion-plastics-blog/what-is-a-cable-bend-radius-and-why-is-it-important/)).
The waypoint also jumps from +X upright to +Y at 1° in the sampled plane. A real
wire cannot choose a new bow independently at every pose. The replacement below keeps the bow on one side.

At 5° error gravity supplies about **0.222 N·mm**, equivalent to 9.23 mN tangentially
at the 24.1 mm tip. That budget includes bearing friction. As a sensitivity check,
assume a naturally straight elastic line of bending stiffness EI. Its bending energy
is EI times half the integral of curvature squared along the line. The change from
4° to 6° on this imposed path suggests an outward torque of 2.30 × EI at 5° lean
(EI in N·mm², torque in N·mm). Even 0.097 N·mm² would use the entire budget there.
This is a scale estimate for that path near an upright handle. The changing length,
tight bends and unconstrained bow preclude a prediction of actual drag or equilibrium.

On an inert fixture, measure slow signed force at a known perpendicular arm both ways
at the same angles, first bare and then wired. Multiply by arm length and subtract
the bare traces. The midpoint estimates cable bias and half the separation estimates
hysteresis. Check both axes and diagonals, cold and warm, with the handle at several
leans. Compare worst opposing torque including bare friction at ±5° error with the
gravity budget. Inspect for rub and repeat after cycling.

### Separate service loops

[The new path](cad/pivot-loops.scad) runs above the pivots. In upright ring coordinates
(mm), the X arch goes from the cup guide (12, 0, 6) to the ring (20, 0, 8). Two fixed
cubics carry the lead to (0, 20, 8). The Y arch ends at the frame guide (0, 29, 10).
Each arch leaves upward and arrives downward in the local guide frames. A single
positive control distance sets both tangent lengths, solved against 96 chords.
Each arch depends only on its own joint angle. Reversing the motion retraces the
same imposed shape. Actual slack may buckle, twist or exhibit hysteresis.

| Span | Length target or fixed length | Minimum centerline radius |
|---|---:|---:|
| Cup to ring | 22 mm | 1.865 mm |
| Along ring | 34.55 mm | 2.126 mm |
| Ring to frame | 24 mm | 2.190 mm |

Sampling each joint from −60° to +60° in 1° steps gives the tightest moving bends
upright. Smooth lengths differ from their targets by at most 0.0021 mm. Peak absolute
central differences of bending energy divided by EI are 0.346 and 0.411 per mm
for X and Y. These assume naturally straight, untwisted elastic spans. The fixed
span adds no angle derivative in this model. No measured stiffness or bend rating
is available. The fit sweep uses 24 chords per cubic and a faceted 1.2 mm combined
envelope. Design the four supports and static tails next, check each insulated
strand separately and repeat the torque and cycling tests above.

### Is copper worth testing across 8.8 mm?

For the assumed axially magnetized 8 × 4 × 3 mm ring, the script sums the fields of
two oppositely charged annular faces. It integrates squared normal field over a flat
copper footprint from radius 4 to 30 mm centered on the magnet. The inner cut models
the wire hole upright. Values are relative to the 8.8 mm case with the same hole.

| Face to plane | Relative field-squared integral |
|---|---:|
| 4 mm | 4.25 |
| 6 mm | 2.23 |
| 8 mm | 1.24 |
| 8.8 mm | 1.00 |
| 10 mm | 0.73 |

At 8.8 mm the hole leaves about 55% of the solid-plane integral. These are magnetic
exposure comparisons only. The actual bowl curves toward the magnet, the hole moves
off axis with lean, and current paths depend on edges, seams, thickness and conductivity.
See the [finite plate damping analysis](https://doi.org/10.1016/j.jsv.2008.02.022).
A smaller gap could also foul the loop. Use separate test fixtures for the gap comparison.

With a secured dummy assembly, compare no copper with a continuous copper sample
of recorded thickness at the measured nominal gap (8.8 mm before lining), then compare 6 and 4 mm where mechanically clear.
Keep magnet, moving mass, lead routing and release angle fixed. Film repeated releases
from ±30° on each axis. Record successive same-side peak angles, time to remain within
±5°, and final bias. Repeat at several handle leans. Check for magnetic attraction to
hardware and for pickup noise separately. Give damping no credit until the comparison
shows faster settling without added bias or contact.

Run `python3 cad/settling.py bare.csv copper.csv` on one release per file.
Use columns `time_s,error_deg` from release at zero seconds, signed against true
vertical. Use a fixed frame rate with gaps no greater than 0.1 s and equal recording
durations. The script reports the first sample after the last excursion outside ±5°
only if at least 0.5 s remains in band. Keep unconfirmed trials in the results.
The final half-second mean and peak-to-peak range expose bias and residual swing.
Compare paired times and their spread across both release signs. The window is a
test convention. Short recordings can miss later excursions. No releases have
been measured and no settling time follows from the field table.

## Could software remove the beat instead?

Looked up 2026-12-19. A newer kind of plugin keeps the voice and removes everything else, live. If it works, a guest
could hold the mic any way they like and still be turned up. Nothing here has been tried by us, and every delay
figure is the maker's own.

| Product | Delay it adds | Price | Notes |
|---|---:|---:|---|
| [CEDAR Voxis](https://cedaraudio.com/plugins/voxis) | under 10 ms | £199 + tax | Plugin, Mac and Windows, out August 2026. CEDAR says it suits live speech and singing. 14-day trial. |
| [WAVDSP Primary Vx](https://www.kvraudio.com/product/primary-vx-by-wavdsp) | under 5 ms | $699 | Plugin, Mac only so far. Made for live sound. Free trial. |
| [L-Acoustics Source Intelligence](https://l-acoustics.com/products/source-intelligence/) | under 8.5 ms | venue hardware | Runs on L-Acoustics' own processor. Not for a street rig. |
| [Waves Clarity Vx](https://waves.com/plugins/clarity-vx) | about 43 ms | | Too slow to play in time with. |
| [DeepFilterNet](https://github.com/rikorose/deepfilternet) (free, open) | 20 to 40 ms | free | Trained on speech and noise, not singing over music. |

[CEDAR StageVox](https://cedaraudio.com/plugins/stagevox) adds under 1 ms but only lowers steady noise. It doesn't
separate a voice from music.

What it would take in Ari's rig: he already carries a laptop running Ableton Live
([Equipboard](https://equipboard.com/pros/ariathome)), and the RC-505mkII can
[pass audio to and from a computer over USB](https://support.roland.com/hc/en-us/articles/4410019212187-RC-505mkII-Does-it-support-USB-audio).
The guest's mic would have to go through the laptop and the plugin before the looper. A laptop's own in-and-out delay
is about 7 to 8 ms at a small buffer ([Ableton forum](https://forum.ableton.com/viewtopic.php?p=1758379)), so the
guest's voice would reach the looper roughly 12 to 18 ms late. That is like standing 4 to 6 m from a speaker.

Open questions, all of them serious:

- **His beat has voices in it.** Ari's loops include his own singing and beatboxing, played through the speakers. A
  voice isolator may keep those as well as the guest. Not tested, and no source covers it.
- **Rap and singing.** No independent review yet says how natural either plugin leaves a sung or rapped voice.
- **A laptop in the voice path.** If the laptop stalls, the guest's mic goes with it. Today it only handles his
  instruments.
- **Where the guest's mic plugs in** is still not known.

How to check without his rig: a Mac, any mic, a speaker playing a looped beat with singing in it, and the two free
trials. Record the mic at the lips and at the chest, with and without the plugin.

## Cupping the ball makes it worse

Rappers often wrap a hand around the ball. On a cardioid mic, that blocks the openings that make it deaf at the back,
and it starts hearing all around, like an omni: more speaker, more ringing, a muffled voice. In the table, that's
the difference between the cardioid and omni columns: 14 dB more beat even at the lips. *(Sweetwater, Thomann,
ProSoundWeb, Shure)*

## What already exists

- **Mics that adjust to distance.** The Lewitt RAY (a studio mic) measures how far your face is with a
  time-of-flight sensor (5 to 100 cm) and adjusts its level by about 18 dB. The sound stays analog; only the gain
  changes. Reviewers say it sometimes misjudges the distance. *(Lewitt, Sound On Sound, Galaxus)*
- **A box for handheld mics.** Sabine's Phantom Mic Rider plugged in at the bottom of a handheld mic, ran on phantom
  power, and evened out quiet and loud talkers. One model had an infrared sensor that switched the mic on only when
  someone was in front of it. The handheld model is no longer sold. *(B&H, Sabine)*
- **Research behind it.** A Bell Labs paper (Etter, AES 2012) sets the gain from the measured talker distance instead
  of the sound level, so it doesn't "pump" or bring the street up between lines the way a compressor does, and it
  also corrects the boomy bass a mic gets up close. *(AES, Nokia Bell Labs)*
- **Lip mics.** Sports commentators in loud stadiums use lip mics like the Coles 4104: a bar rests on the upper lip,
  so the distance never changes. Proof that fixing the distance works, but nobody wants to put a stranger's mic on
  their lip. *(Coles, Canford)*
- **Throwable mics.** Catchbox, the soft cube that gets thrown to an audience, shows a mic can be built to survive
  drops and rough handling, and it mutes itself while it's moving. It's omni, and its own users are told to keep it
  away from speakers. *(Catchbox, University of Iowa)*
- **Self-leveling.** We found no mic that keeps itself pointing up. The idea is old in other gear: laser levels and
  camera rigs hang their part on a pivot below its center of weight, and some calm the swinging with magnets
  (eddy-current damping). *(US patents)*
- **Printable mic parts** exist (TPU grip covers and mounts for an SM58), but nothing that changes how a mic is held.
  *(MakerWorld, Printables)*

## His looper can take the gain from a sensor

The RC-505mkII's ASSIGN settings can control **MIC 1, 2 LEVEL** (each mic input's level) from a MIDI control
change (CC) sent by an outside device, within a range you set. So a sensor on the mic could turn the guests' mic up
and down through the looper, and nothing new would sit in the audio path. Two catches: ASSIGN settings are saved per
memory, and the guide doesn't say how many dB the 0 to 200 level range spans. *(BOSS guide, ASSIGN, pages 23 to 26)*

## What this points us at

1. **Make it point up** (the gimbal idea, refined). A holder that lets the mic hang from a pivot just below the
   ball, so its own weight and its cable keep the ball pointing up however the guest tilts the handle. No motors,
   no battery. The hard parts: stopping it swinging (magnets, or friction), no rattle or handling noise, and
   surviving a drop on concrete.
2. **The mic knows how it's held.** A printed collar with a small board that has a motion sensor and Bluetooth (for
   example a Seeed XIAO nRF52840 Sense) and a time-of-flight distance sensor (for example a VL53L1X) facing the
   mouth. It turns the guest up only when the mic points up at a face, never when it points at the speakers, by
   sending MIDI to the looper. About $30 in parts.
3. **A cupping guard.** A soft printed flare under the ball that keeps hands off it. The cheapest thing to print.
4. **Before building any of it:** compare straight up with aiming at the mouth, then run the looper test.
   If the model is right, that hold plus the looper's compressor may already be most of the way there.

## Sources

- Polar patterns and monitors: [Shure, polar pattern basics](https://www.shure.com/en-US/insights/microphone-directionality-polar-pattern-basics);
  [Guitar Center, dealing with feedback](https://www.guitarcenter.com/riffs/gear-tips/live-sound/how-to-deal-with-feedback).
- Cupping: [Sweetwater](https://www.sweetwater.com/insync/make-vocal-mic-feed-back-mdash-avoid/);
  [Thomann, directional characteristics](https://www.thomann.co.uk/onlineexpert_page_stage_vocal_mics_directional_characteristics.html).
- Supercardioid example: [Microphone Geeks, Shure Nexadyne 8/S review](https://microphonegeeks.com/shure-nexadyne-8s-supercardioid-vocal-microphone-review/).
- Reporters' omni mics: [NPR Training, which mic should I use](https://www.npr.org/sections/npr-training/2025/05/28/g-s1-66934/which-mic-should-i-use-mics-part-1);
  [Electro-Voice RE50/B](https://products.electrovoice.com/r/re50b).
- Distance-sensing mics: [Lewitt, how AURA works](https://www.lewitt-audio.com/blog/aura-technology-how-it-works);
  [Sound On Sound, Lewitt Ray review](https://www.soundonsound.com/reviews/lewitt-ray);
  [Galaxus, Lewitt Ray test](https://www.galaxus.ch/en/page/lewitt-ray-this-microphone-controls-itself-32705).
- Sabine Phantom Mic Rider: [B&H, PMR-HH2](https://www.bhphotovideo.com/c/product/651296-REG/Sabine_PMR_HH2_PMR_HH2_Phantom_Mic_Rider.html).
- Distance-based gain: W. Etter, "[Distance-Based Automatic Gain Control with Continuous Proximity-Effect
  Compensation](https://www.aes.org/e-lib/browse.cfm?elib=16528)," AES Convention 133, 2012
  ([Bell Labs page](https://www.nokia.com/bell-labs/publications-and-media/publications/distance-based-automatic-gain-control-with-continuous-proximity-effect-compensation/)).
- Lip mics: [Canford, Coles 4104](https://www.canford.co.uk/Products/92-392_COLES-4104-MICROPHONE-Lip).
- Throwable mics: [Catchbox, automute](https://help.catchbox.com/knowledge/what-is-automute-and-how-does-it-work);
  [University of Iowa, classroom Catchbox](https://its.uiowa.edu/services/university-classrooms/get-know-classroom-catchbox).
- Pendulum leveling and magnetic damping: [US 3,936,197, self-leveling laser assembly](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/3936197);
  [US 9,411,214, counterbalanced monopod jib](https://patents.justia.com/patent/9411214).
- Printable mic parts: [MakerWorld, TPU mic cover](https://makerworld.com/en/models/486560).
- The looper: [BOSS RC-505mkII Parameter Guide](https://static.roland.com/assets/media/pdf/RC-505mk2_Parameter_eng02_W.pdf)
  (INPUT, pages 9 and 10; ASSIGN, pages 23 to 26).
