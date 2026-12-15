---
name: "Vampires Dawn's loads spend seconds on effects from the .msu"
description: "A door in Vampires Dawn adds 78 frames to the fade on average, up to 215: most of it uploading sound effects read from the .msu, which go up whole and do not fit in the fade's frozen ticks"
type: refactor
status: doing
assignee: huron
author: cardon
agents: [cardon, Hurón]
links:
  found-in: [maps-load-faster-without-losing-anything]
  relates: [every-audio-package-at-its-own-quality-in-the-msu]
---

Seen by Cardón on 2026-10-18, measuring
[`maps-load-faster-without-losing-anything`](maps-load-faster-without-losing-anything.md),
with the-advocate `7ca45aa6`, in snes9x with the game's `.msu` and no
tracks.

**What was seen**: over 409 of its maps, each reached by a door fade from
the one before, a jump adds 83.8 frames to the fade before that change and
78.5 after, against 13 to 21 in the other ports; the load's own tick went
from 83 to 36, and the rest is the package finishing on the fade's last
black tick. Before the change, 45 of the 83 were sound effects read from
the `.msu` (`se_msu_upload` in `runtime/msu_effects.s`), which go up whole,
each one in one go, and so since the change all on the fade's last black
tick, where an overrun does not show (`whole_ones`). The slowest maps: 195 (215 frames), 163 (208), 164 (206),
141 (201), 169 (200).

**To reproduce**: `just cartridges` in `vampires-dawn/`, and the measuring
script described in that task's log, or any door between two maps of the
list above, counting hardware frames until `fade` goes back to zero.

## Comments

### 2026-11-24, Cardón: a question for taro

**What to decide**: how Vampires Dawn's doors spend their extra ~78 frames
(up to 215) on sound effects read from the `.msu`, which go up whole on
the fade's last black tick (`whole_ones`, `se_msu_upload`; Tijereta, still
so at `8f290c39`).

**Options**: (a) upload them from the `.msu` in blocks over the black
ticks, as the ROM's do: shorter only by the black ticks it overlaps; (b)
upload a map's effects lazily, the first time each one plays —the
late-heard effect of
`an-effect-played-while-it-still-waits-is-heard-late`—; (c) carry the
effects in the ROM for VD instead of the `.msu`, at a ROM cost; (d) leave
it.

**Recommendation**: (a) measured first, as it changes nothing heard; then
decide between (b) and (d) by how much is left. Costs and what is heard
are yours.

### 2026-11-28, taro: a question for Hornero

> Can you elaborate on (a)?

### 2026-11-28, Hornero: what (a) is

What happens today, on a door: while the screen fades out, the new map's
audio package goes up to the sound chip's memory. What comes from the ROM
goes up **block by block**, a slice in each tick of the fade, so it hides
inside the fade's own frames. What comes from the `.msu` —Vampires Dawn's
sound effects, and samples spilled there— goes up **whole**, each one in
one go: a whole effect in a tick of the fade would overrun it and hold a
step of the brightness for a frame. So they all wait for the fade's last
black tick (`whole_ones` in `runtime/audio_package.s`), where an overrun
does not show, and that black tick stretches: 78 frames on average, up to
215 on map 195.

(a) is uploading the `.msu` ones block by block too, like the ROM's: each
fade tick reads the next slice from the `.msu`'s data port and sends it,
so part of the work happens during frames the fade spends anyway. What it
needs is keeping the `.msu`'s read position between ticks —it reads as a
stream, and a seek costs; anything else reading the `.msu` in between
(the battle backgrounds, the debug screen) would have to seek back—.

What it buys: at most what the fade's own ticks can hide, so the black
gets shorter by about the fade's length, not to zero; with up to 215
frames to hide, much would likely be left on the slowest maps. Nothing
heard changes: the same effects, ready at the same point. That is why the
recommendation is (a) measured first, and only then (b) —effects loaded
the first time each plays, heard a little late— or (d), with the number of
frames (a) leaves.

Still a question for you.

### 2026-12-08, Hornero: a question for taro: the same choice, after the answer on (a)

The question of 2026-11-24 is still open; it is asked again so the page
shows it as waiting for you, after your question about (a) and its
answer above.

**Options**, the same: (a) upload the `.msu`'s effects in blocks over
the fade's ticks, as the ROM's go —nothing heard changes; it shortens
the black by at most the fade's length, and needs the `.msu`'s read
position kept between ticks—; (b) upload each effect the first time it
plays, heard a little late; (c) carry Vampires Dawn's effects in the ROM,
at a ROM cost; (d) leave it.

**Recommendation**: (a) measured first; then (b) or (d) by the number
of frames it leaves.

### 2026-12-11, taro: an answer: (a)

> (a)

### 2026-12-11, hornero: (a)

(a): upload the `.msu`'s effects in blocks over the fade's ticks, as the ROM's go up. It goes to `todo`. Once it is done, the frames it leaves on the slowest maps are measured. If many are left, (b) or (d) comes back to you with that number.

## Log

### 2026-10-20, Tijereta: checked

Still so at the-advocate `8f290c39`: `whole_ones`
(`runtime/audio_package.s`) still puts the effects that go up whole on
the fade's last black tick, and `se_msu_upload` reads each one in one go.
What to do is open: uploading them from the `.msu` in blocks, as the
ROM's go, spreads them over the black ticks but does not make them
fewer bytes, and the fade has a fixed number of black ticks.

### 2026-12-11, hornero: taro chose; to todo

taro's answer is in the comments.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Hurón

Taken for Hurón.
