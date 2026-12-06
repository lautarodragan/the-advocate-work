---
name: "Doors with each package's own samples take longer, and the boot too"
description: "With samples_per_package_in_msu on ABL, a door takes 0 to 67 frames more in snes9x until the next map's first tick (7 to 9: 109 today, 159), and the boot some 60 more, which is past the harness's BOOT_FRAMES: a title pressed by Session(title=START) arrives before the title. On the FX Pak each seek adds what the emulator does not charge, unmeasured"
type: improvement
status: draft
author: chaja
agents: [Chajá]
links:
  found-in: [every-audio-package-at-its-own-quality-in-the-msu]
---

Measured by Chajá on 2026-12-06, doing
[`every-audio-package-at-its-own-quality-in-the-msu`](every-audio-package-at-its-own-quality-in-the-msu.md),
at the-advocate `5e6839bf` and the ports `e09c0013` (branch
`chaja-msu-samples` in both), on ABL's `release` with the key on, in
snes9x. The table of seventeen doors is in the book's
[Each package at its own quality, in the `.msu`](https://lautarodragan.github.io/the-advocate-docs/research/2026-12-06-each-package-at-its-own-quality-in-the-msu.html#the-doors).

**What is seen in the emulator**: from 0 to 67 frames more than today
until the next map moves; 7 → 9, 109 today and 159; 19 → 18, with Gaden
going on, 81 and 142. No sample a song was playing is lost. The boot
takes some 60 frames more —the first package's versions—, which is past
`BOOT_FRAMES`: ABL's harness, with `Session(title=START)`, presses Start
before the title is there, and a suite with the key on would have to wait
for the title instead of counting frames. The measuring scripts did that
(`title=None`, 150 frames, then `pass_the_title`).

**What is not measured**: the FX Pak. The emulator answers every seek at
once; on the card a seek with no track playing is some 48 ms. A package
seeks once per gap of 8 KB or more in its run (`MSV_SKIP_MAX`), so a
package whose versions are spread could add seconds. The build in
`/shared/builds/abl-msu-samples/` is for taro to hear that.

**What could be done**, once the card says whether it matters: the boot's
package's versions after the title instead of before, and the gaps of a
run —versions already in ARAM, skipped— read through up to a larger
`MSV_SKIP_MAX` if a seek turns out to cost more than reading.
