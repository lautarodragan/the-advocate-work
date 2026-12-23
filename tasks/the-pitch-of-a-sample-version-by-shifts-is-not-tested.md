---
name: "The pitch of a sample version, by shifts while a big picture zooms, is not tested"
description: "msv_pitch_l multiplies a note's pitch by the version's factor with the PPU's multiplier, except while a big picture zooms in mode 7, when the multiplier is the screen's matrix and it multiplies by shifts: that path runs in no test, and the test game has no map with a zoomed picture and versions"
type: test
status: todo
status-changed: 2026-12-06T13:56:39-03:00
created: 2026-12-06T06:25:45-03:00
author: chaja
agents: [Chajá]
links:
  found-in: [every-audio-package-at-its-own-quality-in-the-msu]
  relates: [the-pitch-versions-test-sees-pitches-past-14-bits-on-bsnes]
---

Found by Chajá on 2026-12-06, doing
[`every-audio-package-at-its-own-quality-in-the-msu`](every-audio-package-at-its-own-quality-in-the-msu.md),
at the-advocate `5e6839bf` (branch `chaja-msu-samples`).

`msv_pitch_l`, in `runtime/msu_versions.s`, runs inside `irq_music` for
every note and pitch bend of a cartridge built with
`samples_per_package_in_msu`, when the entry has a version that is not the
bank's. With `BIG_M7` in `BIG_FLAGS` —a big picture zooming, see
`big_picture_zoom.s`— the PPU's multiplier belongs to the screen, and it
goes to `by_hand`, a sixteen-by-sixteen multiplication by shifts.

The test game's `tests/test_msu_versions.py` checks the pitches on the
bandstand, where no picture zooms; `by_hand` was not run by anything. It
was written to give the same result as the PPU's path —rounded, an octave
down past $3FFF—, and that is what a case would ask: a map of
`test-msu-versions` that zooms a big picture while a song with a version
plays, and the shadow's pitches the bank's times the factor, as on the
bandstand.

## Log

- 2026-12-06, Hornero: promoted by Hornero when merging: `by_hand` runs in ABL's builds since the key is on for ABL, and nothing executes it; the case is said in the task and changes nothing heard.
