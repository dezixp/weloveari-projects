# Level grip v1 · coupon and bench record

**2026-12-19 · Sliced only.** Nothing printed or measured. No dummy gate has passed.
Use the [build guide](cad/README.md) and [test procedure](level-grip-test.md) together.
Keep one copy of the blank fields per build. A dash means untested.

## What to print first

The **fit coupon** is one small print containing six test pieces. The two hoops sample the rings
that wrap around the mic. Slide the rail into the saddle to check the balance adjustment.
Fit the tongue into the pocket to check where the handle joins the fork. Try the bolts and axle
after cooling. This saves printing the full assembly if the parts bind.

![The six test pieces in print order with the saddle, rail, pocket and tongue above the two hoops](cad/grip-fit-map.png)

The labels are only in this drawing. Send the [unlabelled STL](cad/m80-grip-coupon.stl) with the request below.
The print desk confirmed an X1 Carbon. Its actual settings are unknown.

## Request for the print desk

> Please print one copy of m80-grip-coupon.stl in PLA, at 100% in millimetres.
> Keep all six loose pieces in their supplied positions and orientation. Use the flat
> faces on the bed, no supports. If available, use a 0.4 mm nozzle, 0.24 mm layers,
> three walls and 20% grid. Add an outer brim if needed for adhesion.
> Please leave the holes and mating edges as printed, mark the bed side of each hoop
> and return all six pieces. A picture of the slicer settings and the finished job’s
> elapsed time and filament use would help us measure fit. Please include any changes
> to scale, hole compensation or first-layer compensation in the notes.

Keep identifying details and screenshots private. Copy only the settings into the log.

## Coupon preview

Open [the geometry-only 3MF](cad/m80-grip-coupon.3mf) at 100% as one object with six loose
pieces. Keep their orientation. Centre on the available bed clear of calibration and purge lines.
The [STL](cad/m80-grip-coupon.stl) contains the same six pieces.

Bambu Studio 02.09.02.65, Bambu Lab X1 Carbon 0.4 mm, Generic PLA, textured PEI,
0.24mm Draft @BBL X1C, first layer 0.20 mm, three walls, 20% grid, supports off,
220 °C nozzle and 55 °C bed. These are reference settings. Confirm the actual setup before printing.
The CLI run used the bundled presets with inherited settings and machine templates resolved.
Both runs returned success with no slicer warnings.

| Brim | Model time | Total estimate | PLA estimate |
|---|---:|---:|---:|
| Auto, no brim paths generated | 23m 07s | 30m 29s | 10.16 g |
| Outer only, 3 mm, 0.15 mm gap | 24m 59s | 32m 22s | 10.74 g |

The auto run has 67 layers. Outer wall extrusion starts at Z 0.20 on all six pieces.
Inspect these bridge layers in preview and check for sag with hardware after cooling.
Layer heights below are toolpath positions, never caliper measurements.

| Piece | Last outer wall Z (mm) | Bridge Z (mm) |
|---|---:|---|
| Both hoops | 2.36 | 1.40 |
| Saddle | 10.04 | 1.40, 6.92, 7.88, 9.08 |
| Rail | 10.04 | 1.88, 6.92 |
| Pocket | 14.12 | 8.84 |
| Tongue | 16.04 | 4.76, 10.52, 15.08 |

For comparison, PrusaSlicer 2.9.8 with Original Prusa MINI & MINI+, 0.4 mm, Generic PLA,
0.20mm QUALITY @MINI changed to 0.24 mm, three walls and 20% infill flagged low adhesion
without a brim (56m 38s, 10.58 g). The same outer brim cleared that warning (1h 1m 49s,
11.15 g). Check the narrow tongue footprint. Remove any brim fully before gauging.

## Cooled coupon · actual measurements

Build ID, slicer and profile — · printer, nozzle, plate and material — · temperatures —
Layer heights, walls, infill, brim and compensation — · predicted / elapsed time — · mass —

Record both axes where possible, the smallest usable bore, and signed error (actual minus CAD).
Mark the bed face before removal. Measure each tapered hoop just inside each face without
squeezing the split. Keep raw and cleaned readings. Targets below are nominal diameters
at the mesh vertices rounded to 0.01 mm. Faceting can reduce readings across flats by
about 0.02 mm. Record instrument resolution — and repeat spread —. These targets describe
the coupon geometry only. No printer tolerance has been measured.

| Feature | CAD target (mm) | Raw / cleaned (mm) | Error / fit / intervention |
|---|---:|---|---|
| Rear hoop, bed face at 69 | 32.98 | — | — |
| Rear hoop, top face at 66.6 | 32.88 | — | — |
| Front hoop, bed face at 125 | 42.31 | — | — |
| Front hoop, top face at 122.6 | 41.64 | — | — |
| Rail width / channel width | 14 / 14.6 | — | — |
| Rail height / channel height | 7 / 7.6 | — | — |
| M3 rail / saddle | 3.5 / 3.5 | — | — |
| Smooth axle bore | 5.5 | — | — |
| Tongue / pocket width | 16 / 16.6 | — | — |
| M4 tongue / pocket | 4.5 / 4.5 | — | — |

Record total clearance using the smallest cleaned opening minus the largest mating dimension.
Rail width —, height — and tongue width — (CAD 0.60 mm each). For each bolt or axle subtract
the actual maximum shank diameter from the smallest usable bore. M3 —, M4 —, axle —
(CAD 0.50 mm over nominal). Positive clearance alone cannot establish fit.

Hand slide, rocking, aligned hardware, sag, cracks and decision —. Stop on forced fit.
Repeat the coupon after any correction. Check the full joint and lined dummy separately.

## Weighted dummy · only after fit passes

- Shell / cap / ballast / packing / secured total (g) —. Three balance readings from tail and
  shift after inversion (mm) —. Rattle —. Liner and remaining splits —.
- [Arrest worksheet](cad/grip_arrest.csv) ID and video reference —. Keep a separate record per attempt.
- Catch cord, knot, slack, port and eye condition —. Nose-down migration after 60 s and ten
  inversions (mm) —. Rotation —. Clamps eased, independent arrest distance (mm) —.
  Free slide confirmed before tension —. Left / right leg slack (mm) —. Peak travel from
  original marks under full load (mm) —. Catch alone supporting weight —. Backup still slack —.
  Knot movement, port tearing, eye damage or cap shift —. Clamps and marks restored —.
- Measured free sweep each way, first obstruction and probe result —. Index, shims, pitches
  from both sides and adjacent-index response —.
- For each setup log plug / fixture mass, projection, lead drop, loop direction and length,
  initial bias, unchanged settings, 18 release traces, worst entry time, final two-second mean and range by trial, tip recovery, noise
  and contact —. Repeat bare, left, right and bare again. Keep failures and skipped runs.
- Strap pulls, walking, cycles, cold, first grabs, impact and repeat gates —.
  **Real mic blocked.** Independent retention for a real body remains unresolved.

## Digital checks · 2026-12-19

42 tests passed. All seven regenerated STLs and four 3MFs matched the previous files byte for byte.
The sampled bare ±90° and connector ±50° sweeps now both cover all 11 locks. The new rear eye
gauge caught a shifted ring, a widened eye and an enlarged screw hole. The arrest worksheet
and release checker were exercised with synthetic records only. The next physical step is the
six-piece test print above. Leave tolerances and bench outcomes blank until measured.
