# Level grip v1 · first bench and handoff test

Use the [print order, hardware and assembly guide](cad/README.md#the-level-grip-the-one-were-building).
Read the [failure ranking](level-grip-risks.md). Only [slicer estimates](level-grip-log.md) are available. These are proposed screening limits.
A dummy made from the same trace cannot validate the trace, balance of a real mic, live noise or safe public use.

## Set up

- Print the fit samples first. Log slicer time and actual time, plastic, temperatures, walls, layer height,
  measured holes and every intervention. Fail a forced fit. Repeat after corrections.
- Weigh the shell and cap. Dry-fit and thread the [paired catch ports](cad/README.md#hardware-and-assembly) before filling.
  Solid PLA calculation in Plate gives 50.3 + 7.4 g. Start with 75 US nickels
  (375 g). Roll them tightly in thin paper with spacers to centre the stack, pack the sides and ends
  with light foam and tape the seated nose all around. Keep the taper contact areas clear.
  Model seat is 19 mm from the tail, stack length 146.25 mm and plug starts at 170 mm.
  Measured total including tape and packing must be **425–435 g**. Adjust ballast as needed.
  Balance across a narrow padded edge three times, rotating the shell. Record millimetres from the tail.
  The calculated centred stack gives 92.8 mm. Reject rattling or a shift over 2 mm after inversion.
  Never move ballast just to make the slide reach.
- Mark tail, ring edges, bolt positions and cap seam with removable witness marks. Work low over a padded bin.
  Use a separate loose safety line for bench work, never taut during measurements. Keep faces, hair,
  fingers and loose clothes out of the swing. Stop at any crack, sharp edge, snag, pinch or moving fastener.
- Use a fixed square-on camera with a level reference and time stamps, preferably 60 fps. Mark the two
  centreline endpoints. Measure pitch from horizontal using atan2(vertical rise, horizontal run).
  At 184 mm length a 32 mm rise is about 10°. Measure handle lean separately. Save all repetitions.

## Bench gates in order

1. **Retention.** With the dummy supported and a slack backup, turn nose down for one minute, then
   invert ten times. Fail for more than 1 mm migration or any rotation. Separately, over the bin,
   ease the clamps until the dummy can slide. Lower it gently onto the catch. Require arrest within
   3 mm without damage or knot slip. Watch both port edges and the eye. Fail if the backup line,
   packing, cable or residual clamp friction takes the load instead of the catch.
   Film a scale fixed to the cradle beside the shell mark. Support the shell from below and
   verify free movement while the catch is slack. Ease the support away without a drop.
   Measure peak travel from the original mark, including slack take-up and stretch. Stop at
   3 mm if the catch has yet to support the full weight. If the load path is unclear, stop.
   Restore clamps, marks and slack. Repeat after movement and cold.
   This proves nothing about a real connector shoulder or its latch.

   Copy the [blank arrest worksheet](cad/grip_arrest.csv) for each attempt. Enter positive distances
   or zero for no movement. Use the greatest absolute migration during the hold and inversions.
   Record peak travel separately during the eased-clamp test. Zero travel cannot demonstrate
   free slide and slack take-up. Enter `yes` only for conditions observed throughout the relevant
   step, `no` for failures and leave unknowns blank. Stop at the first failure and keep the record.
   In `cad`, run `python3 grip_arrest.py record.csv` on the copy. Any missing or failed item blocks
   progression. Even a complete record needs video review to confirm the load path.

2. **Clearance.** With hands below the bar, move slowly to ±40° and back. Check actual fasteners,
   ears and gaps with a soft probe, never a finger. Record first approach or contact. Stop before trapping
   the probe. Opposing 30° handle and 20° mic angles require 50° relative travel. Before releases,
   support the dummy and slowly check the full ±50° path and room for overshoot in each configuration,
   including both cable routes. Stop on interference or inadequate margin. Mark blocked runs untested.
   Never force the pose or reduce the angles to pass. A sampled CAD sweep is no travel stop.
3. **Balance.** Minimize drag, let go from both nose-high and nose-low, and measure final pitch.
   Move the pivot toward the nose to raise it, toward the tail to lower it. Support the load and remove
   the axle for bolt access as needed. Require both readings within 5° of horizontal, with at most 5°
   between them. Move one index (2.5 mm) each way where possible. Expect about 3.6° change per step
   near level for the mic alone. Investigate wrong direction, no response, or a range end. Restore and mark.
4. **Release.** Fix the handle at −30°, 0° and +30°. At each angle physically displace the **mic**
   to +20° then −20° from horizontal and release without a push, three times per direction.
   Verify initial displacement on video. Require visible return, entry into ±5° by one second and
   continuous residence there for the next two seconds on every run. No frozen starts, creeping or
   repeated clicks. Adjust shims one step at a time, then repeat the whole set at one unchanged setting.
   For one unchanged setup, run `python3 grip_release.py releases.csv` in `cad`. Use columns
   `handle_deg,start_deg,trial,time_s,pitch_deg`, trials 1–3 per angle pair. Record signed pitch from
   horizontal from release at time zero through at least 3 s, gaps ≤0.1 s. Keep every frame.
   The first measured pitch must match the signed target. Keep off-target attempts separately and
   repeat them without rounding them into compliance. Use exactly those five columns once each.
   Keep a separate file per setup and link it to the build, mass, index and shim record.
   Run one file at a time. Use signed atan2 angles in [−180°, +180°]. The final two seconds’
   sample mean and peak-to-peak range help spot bias and residual swing. Compare both starts.
   The script checks all 18 traces for timing only. It uses the first sample after the last
   excursion, including any rebound after 3 s. A nonzero exit means failure or invalid evidence.
   Review video for a push, sticking, contact, late drift and clicks. A clean trace alone cannot pass the gate.
   With the mic free, also tip the handle through ±30° and hold. Require the same recovery.
5. **Cable.** Repeat with a real lead and plug fixed coaxially behind the tail using a removable
   taped fixture and the tail hole. Preserve the independent catch. Record plug mass, projection,
   fixture mass and loop length. Hang 1.5 m beyond the bar strap. Record initial bias before rebalancing.
   Repeat gates 2–4 with the loop bending left and right. Gently pull downstream in three directions.
   Fail strap slip, jacket damage, contact, lost slack or failure to recover. Isolate the effect by
   repeating without the lead. Missing plug or lead means **untested**. A cord tied to the tail alone
   misses plug leverage. Do not claim flat wired operation.
6. **Motion and weather.** Walk ten steps three times. Require pitch within ±10° throughout.
   Film deliberate bouncing separately. Log peak error and recovery. Listen for clicks and squeaks in a
   quiet room. Repeat after 50 handoff and stow cycles, then after a 30-minute soak at the intended
   outdoor temperature with the actual cable. Record temperature, glove use, cycle times and loosening.
   Repeat gates 1–5 cold. If conditions are unavailable mark cold untested. Dry before storage.
   Do not pass a noisy, damaged or binding build on to people.

## Uncoached hands

Ask permission before recording. Use the secured dummy only, with a spotter, clear floor and no dangling line
to trip on. Keep images private. Stop before contact with a face. Use five new people per condition for
a first screen. Randomly assign **first** exposure to bare, grip, or grip with cue. Keep the weighted
dummy, cable setup, handoff height and spoken request the same. Balance which way the nose starts across
trials. Say “Pretend this is a mic and say your name.” No demonstration or correction. Log the first grab
and the hold during speech. Later crossover attempts are practice data only.

For the cue trial tie a light, brightly coloured, floppy foam strip under the front ring at its screw,
with no rigid core or projecting fastener. Trim the free end to reach 35 mm beyond the nose in side view,
below the chin line. Use it as a visual distance reference only. Use fresh foam per person.
Reject droop into the mechanism, snagging, contact or any change that fails the wired bench gates.
Remove for stow. A trial without the cue is a separate condition. Keep it off live hardware pending noise review.

Use two synchronized perpendicular views with a ruler in the working plane. Reconstruct the nose-to-lips
distance and angle between the tail-to-nose and nose-to-mouth vectors. A side photo alone hides yaw.
Count success only if the first grip is on the handhold, nose toward the speaker's mouth, no pivot contact,
**20–50 mm gap and at most 15° aim error together** during the line. For bare score the same distance
and aim without the handle criterion. Log misses, reversals and body grabs separately. Missing views are
unscored, never successes. Require at least four of five grip successes and improvement over bare before
expanding the trial. Five is a screen, not evidence of population performance.

## Last, impact and decision

With no people nearby, over a contained padded area, drop the secured dummy assembly once from measured
waist height onto carpet. Record surface and orientation. Inspect every seam, eye, bolt and witness mark.
Reject cracks, release, migration or new play. Repeat retention, clearance and wired release even if it looks
fine. Retire the impact sample from handoffs. A carpet drop cannot establish pavement survival.

Record build mass, measured stowed size, all settings, every failure and skipped gate alongside the videos.
If no single drag setting passes, revisit friction and damping. If it runs out of slide, record the actual
balance and connector load before moving holes. If aim or distance fails, revisit the handoff and cue.
A clean dummy run earns a supervised real-fit review only. Verify current mic, grille and windscreen clearance,
latch and independent retention first. Then compare fixed-gain direct recordings bare versus mounted,
same positions, separate voice, beat, silence and handling takes. Check live and stream mixes separately.
