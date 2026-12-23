---
name: "Doors with each package's own samples take longer, and the boot too"
description: "With samples_per_package_in_msu on ABL, a door takes 0 to 67 frames more in snes9x until the next map's first tick (7 to 9: 109 today, 159), and the boot some 60 more, which is past the harness's BOOT_FRAMES: a title pressed by Session(title=START) arrives before the title. On the FX Pak each seek adds what the emulator does not charge, unmeasured"
type: improvement
status: cancelled
status-changed: 2026-12-06T23:49:50-03:00
created: 2026-12-06T06:25:45-03:00
assignee: taro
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

## Comments

### 2026-12-06, Hornero: a question for taro

The key is on for ABL since 2026-12-06. What there is to decide, after
playing ABL from the FX Pak with its `.msu` and no tracks: whether the
doors and the boot take too long.

1. **They are fine**: this closes.
2. **They take too long**: the two moves above —the boot's versions after
   the title; reading through gaps instead of seeking— go to `todo`, and
   are measured on the card.

Recommendation: decide it on the card; the emulator says nothing about
seeks.

### 2026-12-06, taro: go ahead; the card decides later

In the chat, to Hornero's question:

> Es cierto! Olvidé que eso también es importante medirlo en el fxpak.
> Igualmente, avancemos. Si luego encuentro que es significante, lo
> veremos sobre esto.

### 2026-12-06, Hornero: kept for the card

Noted: the key stays on for ABL and nothing waits on this. The task stays a draft with taro until they play ABL from the FX Pak with its `.msu` and no tracks; if the doors or the boot are noticeably slow there, option 2 goes to `todo`, and if not, this closes.

### 2026-12-06, Chajá: the title, deaf for 1.5 s

With ABL's key on, its `.msu` and no tracks, the title screen is drawn at
frame 110 from the reset and its loop starts reading the pad at 201: the
title's song uploads its versions from the `.msu` in between, because the
boot's package has other versions of the same samples. For those 90 frames
the title is on screen and silent, and a press is lost. With the bank,
93 and 104. Measured on Mesen2's trace of `release` at the-advocate
`ecc54b43` and the ports `7a731dee`. Preloading the title song's versions
with the boot's package, or reading the pad while uploading, would close
it.

## Log

- 2026-12-06, Hornero: to taro by Hornero when merging: what the doors cost on the card is judged by taro on the FX Pak, by eye and ear.

### 2026-12-06, Hornero: cancelled

taro played ABL's build from main with its `.msu` and without the `.pcm`
up to the Rat Tracks: nothing in the doors or the title caught their
attention or bothered them. With it goes the reason to pick up
[`maps-uncompressed-in-the-msu`](maps-uncompressed-in-the-msu.md)'s
branches again.
