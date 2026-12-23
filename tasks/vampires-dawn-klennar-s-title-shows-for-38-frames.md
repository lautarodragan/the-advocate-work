---
name: "Vampires Dawn: Klennar's title shows for 38 frames"
description: "Klennar's title, which in RM2k fades in over two seconds and out over two more, shows for only 38 frames in our build, though the runtime draws a picture from transparency 75 down"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-10T22:53:31-03:00
created: 2026-12-09T12:42:48-03:00
assignee: taro
author: hornero
agents: [Hornero, Calandria]
links:
  found-in: [a-title-the-vram-cannot-hold-is-not-drawn]
  found: [vampires-dawn-klennar-s-title-and-the-box-swap-palettes]
---

taro, on 2026-12-09, playing the build of the-advocate 26d8ca1d and the
ports 8ffd8581:

> El título se va demasiado rápido en nuestro build.
>
> Se muestra por 38 cuadros.

The event is map 6's `EV0123` at (2, 32), a parallel process with no
condition (map 239 has a copy): `ShowPicture 20 "klennar"` at (160, 120)
with transparency 100 —invisible—, `MovePicture` to transparency 0 in 20
tenths with wait, `MovePicture` back to 100 in 20 tenths with wait,
`ErasePicture`, and switch 155 on, which turns the event to its empty page
2. That is a fade in over two seconds and a fade out over two more: the
sixth parameter is RM2k's **transparency**, not an opacity.

What our runtime should give for it: `PIC_HIDDEN` is 76
(`runtime/picture_far.s`) —a picture is drawn from 75 down, half mixed from
75 to 25 and opaque under that (`runtime/picture.s`, "the translucency
experiment")—, so on two linear ramps of 120 frames each the title should
be drawn for about 180 frames, not 38. 38 frames is about a transparency
under 16 on each ramp, or the title arriving late and leaving on time.

Suspects, unmeasured: the title borrows 6 of the cache's 17 slots while it
shows (`runtime/band.s`, Calandria's `4cfc1446`), and the borrowed slots
going up one per vblank —or waiting for the cache's handover— may hold the
title back for most of its fade in; or the half step not drawing on this
map because its character palettes reach past 3 (the colour math mixes only
sprite palettes 4 to 7).

To do: measure on map 6 the frame the title is first drawn and the last,
against the transparency each frame, on both cores; say which suspect it
is; and fix it so the title is drawn from 75 down.

## Log

### 2026-12-09, Hornero: opened

From taro's report in the chat; nothing measured yet.

### 2026-12-09, Hornero: RM2k fades it in and out; taken for Calandria

taro checked it in RPG_RT, on 2026-12-09:

> Hmm en RPG_RT hace fade in y fade out la imagen. Tiene sentido.

Promoted by Hornero: a bug against what RM2k does, with the fix not in doubt —the title drawn from transparency 75 down, as `PIC_HIDDEN` says—. Taken for Calandria, who wrote the slots' lending.

### 2026-12-09, Calandria: measured: the message box takes the title off

On the build taro played (the-advocate 26d8ca1d, ports 8ffd8581, the same
`vampires-dawn.sfc` byte for byte as `/shared/builds/vampires-dawn/`),
frame by frame on map 6, the picture's transparency against `BAND_KIND`
—whether the band is on the screen— and `LEND_PHASE`, both cores.

#### Arriving by a harness door, nothing else on the screen

The same on snes9x and bsnes, from six doors of map 6 ((22, 4), (9, 36),
(11, 11), (15, 58), (30, 14), (21, 38), (3, 45)), with and without the
thunder's tint, standing or walking:

- the lent slots are up on frame 1 or 2 after the arrival (`LEND_PHASE` 3):
  **the lending is not late**;
- the transparency crosses 75 on frame 28; the band is drawn from frame 38,
  at 67 —its five rows are read and put one per vblank, two vblanks each—,
  to frame 218, at 76: **181 frames**, the ~180 the cut at `PIC_HIDDEN`
  gives. Map 239 the same (243 frames, its battle animations stretch the
  ticks).

#### Arriving as the game does

The first arrival is Valnar's door on map 4, EV0012 (its first page): it
tints black, teleports to map 6 (9, 36), tints to 30 in a second with wait,
and says "What a lousy weather !" with Valnar's face. Played so, A pressed
90 frames after the box is typed (snes9x):

| frames from the arrival | transparency | band |
|---|---|---|
| 112 | 75 | rows going up |
| 132 – 168 | 67 – 50 | **drawn** |
| 169 | 49 | the box opens: **off** |
| 281 | 43 | box closed, rows going up again |
| 292 – 340 | 51 – 76 | **drawn** |

87 frames in all, cut in two; taro, reading the box a little longer, gets
the 38 of the fade out alone.

#### The cause

Neither suspect: **the message box wins over the band**. Map 6's band has
palette 0, the window's —the map's cells use every other background
palette—, and `band_beside` (band.s) lets a band stay up with a window only
with a palette of its own, 2 or over. The window is at the bottom, lines
144 to 223; the band is rows 11 to 15, lines 88 to 127: the lines do not
overlap, only the palette does. RPG_RT draws the picture under the box the
whole time.

### 2026-12-09, Calandria: fixed: palette 0 shared with the box by lines

On `calandria-fade` in the-advocate (3ebc4f25, 91156fb2), with the test
game's procession, map 75, and its test (87497611, f59c869b) and goldens
(d24a985d, eded2dec).

#### The fix

The title and the box do not share lines, only palette 0. So palette 0
holds the higher one's colours from the vblank, and on the fifteen lines
above the lower one HDMA channel 5 writes its colours, one a line, as a
face's palette goes in on the window's lines. Channel 5 is the face's, so
with a face up the table —built in RAM when the window's place or the face
changes— carries the face's entries too, and the face gets its own table
back when the band stops sharing. The box's ink (a colour typed, the
window's last entry) is kept on the window's lines: without it the first
version drew "The banner" in colour 2 black. A window fewer than fifteen
lines from the band still wins: Klennar's title is lines 88 to 127, so a
box at the bottom (from 144) shares it, one at the top or in the middle
does not. `runtime/band.s`, "palette 0 beside a window".

#### Measured after

Map 6 on the way the game arrives, the same press: drawn from frame 132
(transparency 67) to 341 (76), **210 frames without a break**, on both
cores, against 87 cut in two before. The lent slots, the cut at
`PIC_HIDDEN` and the 20 frames the rows take to go up are as before.

#### Test

`test-game/tests/test_procession.py`: the garden with the banner fading in
from one parallel event and two boxes, with a face and without, each with
a coloured word, from another (in two events: the converter keeps a
picture its own list talks over out of a band). Red with 26d8ca1d's
runtime on both cores —"60 ticks and still not the band up beside the
box"—; the ink seen black on the capture of 3ebc4f25's; green after.

Captures, before and after and the goldens:
`/shared/captures/2026-12-09-klennar-title-fade/`.

### 2026-12-09, Calandria: verified; to testing

Branches, each with `main` merged (Hurón's enums): `calandria-fade` in
the-advocate (703d45a3) and in the docs (dde171f, the band decision and
`internals/cgram.md`); the ports' only fast-forwarded, nothing of mine
there. When merging: `just install advocate` (only the runtime changed;
the binary carries the merge's).

Run on the merged tree with its tools: `just test` (31 passed), `just
lint` with FluidR3 (green), `just test-game` (1624 passed, 52 skipped,
1 xfailed), the ports' `just build` (all eight built) and `just boot`
(253 passed), ABL's `just tests` (665 passed, 2 skipped; `abl.sfc`
81897578). Vampires Dawn's bank 1 still 49 B: the new code is FAR4's.

Not covered by any test: a box at the top or in the middle beside a band
in palette 0, which share by lines too when fifteen lines part them, and
the band and the window changing place while the box is up; the frame on
which the window opens or closes; and the hardware, where only the face's
channel had written CGRAM in HBlank before. Not changed: the title still
appears at transparency 67 —its rows take some 20 frames to go up— and the
cut at 76 is the one the band's task asked about.

### 2026-12-09, Calandria: verified again after Carpintero's merge

`main` moved while the suites ran: Carpintero's debug screen went to FAR4,
the band's bank too. Merged into `calandria-fade` (the-advocate 37a802bf,
docs 2187ce6) and run again with the merge's tools: `just test` 31
passed, `just lint` green, `just test-game` 1627 passed, 52 skipped, 1
xfailed; the ports' `just build` all built, `just boot` 253 passed; ABL's
`just tests` 665 passed, 2 skipped, `abl.sfc` 44a34156. Vampires Dawn's
FAR4 has 15,680 B left.

### 2026-12-09, Hornero: merged and delivered

Merged into main (the-advocate 83a9a55b, docs ec82d1de) by Hornero. Verified on the merged tree with the merge's advocate installed: just test, 31 passed; just lint; just test-game, 1627 passed, 52 skipped, 1 xfailed; the ports' just build and just boot, 253 passed; ABL's just tests, 665 passed, 2 skipped. Delivered to /shared/builds/ for every game, and ABL's. Not covered: Mednafen and the console, where taro plays.

### 2026-12-10, Hornero: done, by taro

taro closed it on 2026-12-10.
