# Research: a mic anyone can hold

What already exists, what the numbers say, and what that points us at. Written 2026-12-18. Sources at the end.

## The numbers: where the mic points matters more than how far it is

[tools/holds.py](tools/holds.py) is a rough model of Ari's setup: a guest about 0.8 m (2.5 ft) in front of the rig,
his speakers hanging low on its front, the guest's mouth well above them. It compares each way of holding the mic
with holding a regular (cardioid) vocal mic at the lips. "Voice" is how much quieter the guest gets. The other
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

- **Pointing up is most of the fix.** His speakers are low and mouths are high, so a mic pointing up at the face has
  its deaf side (the back) toward the speakers. At the chest, pointing up instead of straight ahead is about 30 dB
  less beat.
- **Below the chin, pointing up, is nearly as good as the lips.** The voice drops 11 dB, but so does the beat, so
  turning the guest up costs only about 2 dB. That's a hold strangers already do (the "ice cream cone"), so it's a
  realistic target. The lips aren't the only right answer.
- **Turning up alone fails when the mic points at the speakers.** Pointed ahead or down at the chest, bringing the
  voice back brings 45 to 55 dB more beat with it. No compressor or gain trick gets around that.
- **Don't switch to an omni** (the kind TV reporters use for street interviews): it hears his speakers as well as
  the voice in every hold.
- **A supercardioid isn't automatically better here.** It's the usual advice for more volume before ringing, and it
  wins at the lips and at arm's length, but its back lobe points down at his speakers whenever the mic points up.
  Test before buying.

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
4. **Before building any of it:** the looper test on the main page, plus one more hold: below the chin, pointed up.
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
