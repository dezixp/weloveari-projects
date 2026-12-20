# LevelGrip · A mic anyone can hold

When Ari hands a mic to someone on the street, they often hold it at their chest or point it
away from their mouth. Can we make a good mic position feel natural on the first try?

![LevelGrip V1 CAD render showing the orange handle leaning both ways while the mic stays horizontal](cad/m80-level-grip.jpg)

**LevelGrip V1** is a 3D-printable handle designed for the wired Telefunken M80. Hold the orange
grip like a candle. The mic hangs from a pivot above its balance point, so gravity can bring it
back toward horizontal as your wrist tips. No motors or batteries. You still have to lift the mic
close to your mouth and point it toward you.

**Ready for design review.** The picture shows the intended motion. Nothing has been printed yet.
The CAD and software suite passed 42 tests, including clearance checks at all 11 balance settings.
We still need to see how quickly it settles with a cable attached and whether the mechanism makes noise.
Independent retention for a real mic remains unresolved. Use a weighted dummy for testing.

**What would you change?** Which way would you grab it without instructions? Where might the cable
snag or a finger get pinched? How would you secure the mic if the clamps slipped?

[Design and print files](cad/README.md) · [First test print](level-grip-log.md) · [Bench tests](level-grip-test.md) · [Known risks](level-grip-risks.md)

An independent fan project by DeZi xP. Ari and his team decide whether to use it.

## Why it's hard

A handheld vocal mic only picks up a voice strongly from close up: an inch or two from the mouth, pointed at it.

- **Distance costs a lot.** Each time the distance doubles, the voice drops about 6 dB. Held at the chest, about ten
  times farther away than it should be, the voice is about 20 dB down: roughly a quarter as loud to the ear.
- **Angle costs more.** Most handheld mics are *cardioid*: they hear best straight in front of the ball and less
  from the sides. Held at an angle, the voice drops again, the highs that make words clear first.
- **"Just turn it up" doesn't fix it.** More gain brings up everything the mic hears: the street, the crowd, and the
  beat coming back from his speaker, until it starts to ring. And the gain that suits a guest holding it at their
  chest is far too much for the next one who holds it to their lips.
- **Ari can't ride the volume.** He's playing the beat while the guest is on the mic, so whatever evens it out has to
  work on its own.

A mic that's always at the mouth (a headset or a clip-on) fixes the distance, but handing one to a stranger is slower
and less hygienic than passing a handheld. So the answer is probably a mix: the mic, the way it's held, and the
settings behind it.

## First prototype for the existing mic

People like to hold a mic like a candle, with its top pointing up. Ari keeps asking them to point the top at
their mouth. So the first thing we're building is a [handle for the mic he already has](cad/README.md#the-level-grip-the-one-were-building),
the wired [Telefunken M80](research.md#retrofit-on-the-wired-handheld). The guest holds the handle upright, and the
mic hangs across the top. Its weight is meant to keep it horizontal as the hand tips forward and back. No motor or battery.

Version 1 has a hand-shaped grip, a longer fork, a bolt that locks the balance point and a place for a backup cord.
The guest still has to lift the head near their lips and turn it toward them. The [angle comparison](research.md#why-start-the-level-grip-horizontal)
favors starting level over a fixed upward tilt for keeping the beat out. We're trying a removable soft distance cue on the dummy only.
See the [ranked risks](level-grip-risks.md) before building.

Start with [six small test pieces](level-grip-log.md) to check the rings, sliding parts and bolt holes
before printing the full grip. Nothing has been printed yet. Follow the [weighted dummy test](level-grip-test.md)
before considering a real mic.

The 2025 mic was a **supercardioid**, which is why it has to point at the mouth. The cardioid predictions below
apply to the earlier designs. A [sleeve or collar](cad/README.md#side-idea-a-sleeve-or-collar-for-the-wired-m80)
for the same mic is a side idea.

## Ideas worth trying

![Like this: the mic close to the mouth and pointed at it. Not like this: the mic at the chest, pointed at the speakers](hold-the-mic.png)

The [model](research.md) predicts that a chest-high cardioid pointed straight up picks up about 23 dB
less beat than one pointed ahead, once the voice levels match. It still picks up about 22 dB more beat
than the reference at the lips. Below the chin, aiming toward the mouth looks better than pointing
straight up. We can [test that difference](#test-the-angle-before-printing) with an ordinary mic.

1. **Settings first.** The looper's own compressor on the guests' mic (the looper test below). Free.
2. **A handle that keeps the mic level** (the one we're building: [the design](cad/README.md#the-level-grip-the-one-were-building)).
   The guest holds it upright like a candle and lifts the horizontal mic to mouth height. Hard parts:
   swinging, rattle, the cable, drops.
3. **Make it point up** (an earlier idea: [the design](cad/README.md#the-point-up-head-version-0-an-earlier-idea)). The guest holds a handle at any angle; inside
   the head, the capsule hangs in two pivoting rings with its weight below, to keep it pointing up within its travel. No motors, no
   battery. Hard parts: swinging, rattle, drops, and the head's size.
4. **A mic that knows how it's held.** A printed collar with a motion sensor and a distance sensor that turns the
   guest up only when the mic points up at a face, through the looper's MIDI control of the mic level. About $30 in
   parts.
5. **A cupping guard.** A soft printed flare that keeps hands off the ball. A cupped mic hears the speakers too.
6. **Choose between six capsules.** The [array simulation](research.md#can-an-array-recover-a-bad-hold)
   uses a copy of the beat to choose a cleaner direction when the guest points the mic away.
   A physical test still needs synchronized channels and a suitable feed.

## What we know so far

From published sources only. Anything not listed here, we don't know yet.

- **He built the rig himself.** He had the idea in 2022, the first version was ready in April 2023, it "didn't even
  work very well until the very end of 2023 or 2024," and "stuff still randomly breaks." *(BOSS)*
- **It weighs about 55 lb (25 kg)**, and he calls performing outside "so physically taxing and difficult." *(BOSS)*
  Anything we add has to be light.
- **He wears it like a sandwich board**, with two ROLI Piano M keyboards on the front, and picks sounds by typing
  numbers on a keypad. *(ROLI)*
- **The BOSS RC-505mkII loop station is the core.** It records everything and keeps the time; Ableton Live is "mostly
  a patch bank" for his instruments. *(BOSS)*
- **The [Rig Rundown at 3:15](https://www.youtube.com/watch?v=IQLl7fZ9YxI&t=195s) labels
  the handheld Telefunken M80.** [Telefunken](https://www.telefunken-elektroakustik.com/products/m80?variant=45416998568022)
  specifies a supercardioid dynamic. Confirm the current mic before fitting anything.
- **The guests' mic is a wired handheld** on a long black-and-white braided cable that runs down into the rig, most
  often with a black foam windscreen on the ball. Ari uses his own headset mic (a boom on over-ear headphones), so
  the handheld is the guests' mic. *(Shorts)*
- **The speakers are small and low:** round speakers with blue grilles hang under the front of the rig, at about
  thigh height, facing the person in front of him. *(Shorts)* So a guest holding the mic at their chest, tipped
  down, is likely pointing it at the speakers: less voice, more beat.
- **Guests hold it every way, even in his best clips:** some at the lips, several below the chin. *(Shorts)*
- **His looper has a compressor for each mic input.** The RC-505mkII has two mic inputs (MIC 1, MIC 2), each with
  its own compressor (COMP: off or 1 to 100) and noise suppressor (NS: 0 to 100), under MENU → INPUT → DYNAMICS, and
  its own EQ with a low cut. If the guests' mic plugs in there, the first fix may be a setting he already has. The
  guide says these work "during loop recording"; whether they also change what comes out of the speaker live is
  the first thing to test. *(BOSS guide)*
- **Outside, mixing is hard and screens are hard to see** in the sun, so a fix that needs him to look at a screen or
  adjust settings mid-stream probably won't work. *(BOSS)*
- **The rig has changed.** In the [February 2025 rundown](https://www.youtube.com/watch?v=IQLl7fZ9YxI&t=97s)
  Ari describes separate headphone and speaker mixes and six Minirig speakers. In the
  [ROLI walkthrough](https://www.youtube.com/watch?v=IWzDT_1-iFI&t=461s) he describes adding
  two front speakers. The two-source simulation is a simplification.

Sources:

- *ROLI:* Sam Taylor, "[ROLI Meets ARIatHOME](https://roli.com/blog/roli-meets-ariathome)," ROLI blog,
  2 December 2025.
- *BOSS:* Carolyn Shlensky, "[Over and Over: ARIatHOME and the RC-505mkII Loop
  Station](https://articles.boss.info/over-and-over-ariathome-and-the-rc-505mkii-loop-station/)," BOSS Articles.
- *BOSS guide:* [RC-505mkII Parameter Guide](https://static.roland.com/assets/media/pdf/RC-505mk2_Parameter_eng02_W.pdf),
  pages 9 and 10 (INPUT: SETUP, EQ, DYNAMICS).
- *Shorts:* frames from Ari's YouTube Shorts, for example
  [8 mile in real life](https://www.youtube.com/shorts/74pEl8kiH9k) (the cable, the looper),
  [bro invented a new genre](https://www.youtube.com/shorts/RMrhA-XKgBQ) (the headset, a speaker),
  [drum and bass](https://www.youtube.com/shorts/Jb9j3SdegIM) (a speaker, the cable),
  [outside the Knicks game](https://www.youtube.com/shorts/YcYd2K6UG_c) (held below the chin) and
  [he hopped on the train](https://www.youtube.com/shorts/26XnZCISkdY) (the foam windscreen).

## What we need to know first

Some of this can come from watching his videos. The rest only Ari and his team can answer, and we need those answers
before trying the grip on the rig.

- Whether the current guest mic is still the wired M80. Measure the grip taper and stowage clearance.
- Where the guest mic connects, which speakers are active and how the stream and street mixes differ.
- Whether the looper's COMP is already on for the guests' mic, and at what setting.
- What else goes wrong besides quiet guests: wind, cold, street noise.
- What he'd never change.

## How to help

- **Check the current mic and speakers.** Watch a recent stream, and note the make and model and where the
  mic's cable plugs in, with the time in the video where it shows.
- **Have an RC-505mkII?** Run the looper test below. It's the quickest way to find out whether the fix is a setting.
- **Spot it on stream.** Note moments where a guest came out too quiet: the stream, the time, and how they held
  the mic. The catalog at
  [weloveari.com/songs](https://weloveari.com/songs) gets you to any moment.
- **Run the second test below** if you have any mic and speaker, and share what you found.
- **Sketch a grip** if you design or print things.

## Test the angle before printing

Use a directional handheld and a speaker playing the same short beat on repeat. Keep the mic out of
the speaker mix for this test. Record the mic directly with fixed gain, compression and automatic
level control off. A phone in the crowd would also hear the speaker directly.

1. Mark a spot for the capsule 5 cm in front of the mouth and 10 cm below it. Keep the guest and
   speaker still. Note the speaker height, distance and mic model.
2. Point straight up. Record the same spoken line with the beat muted, then the beat alone with
   the guest silent. Leave a few seconds of quiet to check background noise.
3. **Try 18° toward the mouth first** as a comparison with upright. Rotate around the capsule and repeat.
   Alternate straight up and 18° for three pairs. Then compare 27° with straight up at the chin.
   Repeat at chest height (10 cm forward, 30 cm below, about 18° toward the mouth).
4. For each take, subtract the voice level from the beat level using the same RMS meter in dB
   and matching sections. For example, a beat at −30 dBFS and voice at −20 dBFS gives −10 dB.
   Lower means less bleed. Compare the paired differences and report their range. Repeat noisy
   or clipped takes.

If aiming at the mouth consistently wins below the chin, try a grip that encourages that angle
before building the moving head. The [model](research.md) predicts about a 7 dB advantage there.
The [two grip designs](cad/README.md#directional-grips) use a rib or
flat to show which way to point the mic by feel. At the chin the [model](research.md#what-if-the-grip-sets-the-angle)
predicts about the same benefit for 18° and 27° with a cardioid, and a smaller penalty for 18°
if the grip ends up backwards. The live looper test below answers a separate question about compression.

## The looper test (for anyone with an RC-505mkII)

You need an RC-505mkII, a handheld dynamic mic, a speaker, and a phone to record.

1. Plug the mic into MIC 2 and the speaker into MAIN OUT. Play a loop or the rhythm at a normal busking level.
   Check MENU → INPUT → SETUP → STEREO LINK: with MIC on, both mic inputs share one setting.
2. Stand about 1 m (3 ft) in front of the speaker. Start with MIC2 COMP off. Holding the mic right, set the level (MENU → MIXER → MIC 2 IN) so your
   voice sits clearly on top of the beat. Don't touch it after this.
3. Put the phone about 2 m (6 ft) in front of the speaker and record the same line five times: at the lips, below
   the chin pointing up, at the chest pointing up, at the chest pointing ahead, and at arm's length.
4. Go to MENU → INPUT → DYNAMICS and set MIC2 COMP to 50. Record the five holds again. Then try 100.
5. Note what you hear: does COMP change the live sound from the speaker, or only what gets recorded into a loop? How
   close does the chest hold get to the right hold? Does the street come up between lines (NS is there for that)?
   Does it sound squashed or start to ring?
6. Share the recordings and the settings. If MENU → INPUT → SETUP → PREFERENCE for MIC is set to MEMORY, say so: the
   setting then lives in each memory, not the whole looper.

## The same test with any mic and speaker

You need a handheld mic, a speaker it plays through, a beat to play, and a phone to record.

1. Play a beat through the speaker at a normal busking level, and stand about 1 m (3 ft) from the speaker, facing
   it: the guest facing Ari's rig.
2. Hold the mic right (ball an inch or two from your mouth, pointed at it) and set the volume so your voice sits
   clearly on top of the beat. Don't touch the settings after this.
3. Put the phone about 2 m (6 ft) in front of the speaker, where the crowd would stand, and start recording.
4. Say the same line five times: at the lips, below the chin pointing up, at the chest pointing up, at the chest
   pointing ahead, and at arm's length.
5. If you can, turn the mic up until the chest-height voice is as loud as the right hold, and note what happens:
   how loud the street gets, and whether it starts to ring. Raise it slowly and back off at the first hint of
   ringing; protect your ears and your speaker.
6. If you have a compressor (many mixers and pedals do), do it again with the compressor on.
7. Share the recordings with the mic model, the speaker, the distances and the settings you noted.

**Status:** finding out what he uses, and testing the model. Known: a wired handheld for guests, small speakers low
on the rig, and a compressor for each mic in his looper. Next, compare the angles and run the five-hold looper test before building a head.
**Lead:** open: the first person who wants to run it.
