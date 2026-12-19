# A mic anyone can hold

Ari hands his mic to strangers on the street, and most of them have never held one. They hold it at their chest, at
an angle, or out away from their mouth, and their voice comes out too quiet in his speaker, lost under the beat and
the street.

**The goal: a mic setup where every guest comes through loud and clear in his speaker, however they hold it,
outdoors, in any weather.**

This is a fan project. Nothing here comes from Ari or his team. When something works, we offer it to his team, and
Ari decides whether he uses it.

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

## Ideas worth trying

The [research](research.md) changed the plan. A rough model of his setup says **where the mic points matters more
than how far it is from the mouth**: his speakers are low and mouths are high, so a mic pointing up at the face
keeps its deaf side toward the speakers. Held below the chin and pointing up, a guest can be turned up with almost
no extra beat. At the chest pointing ahead, turning them up brings the beat up with them, and no setting fixes that.

1. **Settings first.** The looper's own compressor on the guests' mic (the looper test below). Free.
2. **Make it point up** (the one we're building: [the design](cad/)). The guest holds a handle at any angle; inside
   the head, the capsule hangs in two pivoting rings with its weight below, so it always points up. No motors, no
   battery. Hard parts: swinging, rattle, drops, and the head's size.
3. **A mic that knows how it's held.** A printed collar with a motion sensor and a distance sensor that turns the
   guest up only when the mic points up at a face, through the looper's MIDI control of the mic level. About $30 in
   parts.
4. **A cupping guard.** A soft printed flare that keeps hands off the ball. A cupped mic hears the speakers too.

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
- **The mic and speakers aren't named** in any write-up we've found: just "a mic that he passes to complete
  freestylers to rap or sing into" and "a set of speakers." *(ROLI)*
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
- **He shows the whole rig in his [Rig Rundown](https://www.youtube.com/watch?v=IQLl7fZ9YxI)** (February 2025, shot
  in Central Park). The mic, the speaker and how they connect may well be visible there.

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

Some of this can come from watching his videos. The rest only Ari and his team can answer, and the project waits on
it before anyone builds anything:

- Which mic it is (make and model). It's wired; the rest isn't known. *(Maybe visible in the Rig Rundown.)*
- What it plugs into: one of the RC-505mkII's mic inputs, or something else. And which speakers. *(Maybe visible in
  the Rig Rundown.)*
- Whether the looper's COMP is already on for the guests' mic, and at what setting.
- What else goes wrong besides quiet guests: wind, cold, street noise.
- What he'd never change.

## How to help

- **Name the mic or the speakers.** Watch the Rig Rundown, or any stream, and note the make and model and where the
  mic's cable plugs in, with the time in the video where it shows.
- **Have an RC-505mkII?** Run the looper test below. It's the quickest way to find out whether the fix is a setting.
- **Spot it on stream.** Note moments where a guest came out too quiet: the stream, the time, and how they held
  the mic. The catalog at
  [weloveari.com/songs](https://weloveari.com/songs) gets you to any moment.
- **Run the second test below** if you have any mic and speaker, and share what you found.
- **Sketch a grip** if you design or print things.
- **Talk it through** in the project's thread in the Cypher: [weloveari.com/cypher](https://weloveari.com/cypher).

## The looper test (for anyone with an RC-505mkII)

You need an RC-505mkII, a handheld dynamic mic, a speaker, and a phone to record.

1. Plug the mic into MIC 2 and the speaker into MAIN OUT. Play a loop or the rhythm at a normal busking level.
   Check MENU → INPUT → SETUP → STEREO LINK: with MIC on, both mic inputs share one setting.
2. Stand about 1 m (3 ft) in front of the speaker. Holding the mic right, set the level (MENU → MIXER → MIC 2 IN) so your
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
on the rig, and a compressor for each mic in his looper. Next: the looper test with the five holds, which checks the
model before anyone builds ideas 2 to 4.
**Lead:** open: the first person who wants to run it.
