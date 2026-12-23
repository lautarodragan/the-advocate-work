---
name: "Vampires Dawn: 36 samples of other maps lose rate under the 6 kHz relief"
description: "Relieving map 4's package at 6 kHz uploads Game22 apart and raises its music, but 36 samples of other maps go down (VIOLN68 23.3→16.7 kHz on map 221, TRMBN62A 13.8→9.2 on 240) and 9 go up; why was not measured"
type: bug
status: done
status-changed: 2026-10-20T11:49:07-03:00
created: 2026-10-17T00:02:15-03:00
author: hornero
---

Seen by Cardón on 2026-10-16, making the relief trigger at 6 kHz
([`overloaded-audio-package-the-floor-is-a-cliff`](overloaded-audio-package-the-floor-is-a-cliff.md)),
comparing Vampires Dawn's `release` `converter.log` with main against the
variant: map 4's `Game22` goes up apart and its music rises from ~5.8 to
~7.4 kHz with no effect lost, but 36 samples of other maps go down and 9
go up. The worst: VIOLN68 23.3→16.7 kHz on map 221, TRMBN62A 13.8→9.2 on
240, the kit of 360 17.3→14.3; the best, POLY_48A and BS_LD48 12.5→14.6 on
236. The bank goes from 202 to 200 versions. Probably the package with its
song apart competes for the directory's copies; not measured. Worth
hearing.

## taro's decision (2026-10-20)

Closed: nothing to do about it for now.
