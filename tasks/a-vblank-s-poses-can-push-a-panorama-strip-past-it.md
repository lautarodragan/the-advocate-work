---
name: "A vblank's poses can push a panorama strip past it"
description: "With five poses to upload, each with its slot's zeroing, vram_drain runs to line 257-261 and the panorama's row that pano_vblank uploads after it lands on the screen's lines, where VRAM ignores it: bands of the wrong panorama across The Way's E1Map1 on Mesen2 and, by the same rule, on the console"
type: bug
status: done
status-changed: 2026-12-15T02:15:01-03:00
created: 2026-12-11T10:35:29-03:00
author: tijereta
assignee: taro
agents: [Tijereta]
links:
  found-in: [the-way-the-hero-is-not-drawn-on-e1map1]
  found: [abl-s-save-point-room-fills-the-vblank]
---

Found by Tijereta on 2026-12-11, measuring taro's report on
[`the-way-the-hero-is-not-drawn-on-e1map1`](the-way-the-hero-is-not-drawn-on-e1map1.md),
with the-advocate `1f99224b` and `d2e6c40e` and the ports `5ba72754`.

**What is seen**: on The Way's E1Map1 (map 13), walking up from the
arrival towards the rock and the tree's shadow, rows 8 px tall of the
panorama are wrong —the river's light blue across the grass, rows cut short
or shifted— and stay until the camera goes over them again. On Mesen2's
core (the one `just profile` uses); snes9x and the suite's bsnes draw it
right. taro saw it playing the build of `d2e6c40e`. Left snes9x, right
Mesen2, the same tick of the same build, two spots:

![E1Map1 on snes9x and Mesen2](images/a-vblank-s-poses-can-push-a-panorama-strip-past-it/snes9x-and-mesen2.png)

**It is older than the hero's fix**: the build at `1f99224b` shows the
same bands on Mesen2, behind the hero drawn as dots
(`/shared/captures/2026-12-11-the-way-bands/`).

**What was measured** (Mesen2, `~/scratch/tijereta/hero2/py/lines.py` and
`poses.py`: the scanline each instruction of a routine ran on, 236 ticks
up and left from the arrival):

* E1Map1's panorama is mode 3, BG2, and does not fit the 64x32 ring, so
  `pano_vblank` uploads a row or a column of its tilemap as the camera
  uncovers it. It runs in `flush_video` after `vram_drain` and
  `push_strips`.
* Every twelve frames the river's ripples (four `WaterMovement` events,
  slots of the cache) queue their poses at once. `vram_drain` uploads up
  to `VQ_PER_FRAME`, five, and each takes about 6 lines: the mask's tiles
  and the slot's zeroing, up to 1024 bytes. Starting at line 233-239
  (after `push_oam`, and the tint's upload while "Daybreak" fades), the
  fourth ends at 257 and the fifth at 261.
* On three of those frames a panorama row was waiting, and `pano_vblank`
  ran at lines 261 and 0: its DMA landed with the screen on. Those are the
  three bands of the walk up. The same three frames on both builds.
* On the frames with five poses and no strip, the fifth pose itself ends
  past 261 (3 frames of 236 at `1f99224b`, 9 at `d2e6c40e`: with the hero
  in a block of his own the ripples' burst carries one pose more). That
  pose's last rows are lost the same way; not looked for on screen.

**Why the pose count does not cover it**: the map's strips subtract a
pose from `vq_cap` when they wait (`vblank.s`, since 2026-09-10); the
panorama's, added on 2026-10-05, do not. Tried: subtracting one for them
too. The frames with a row waiting then upload four poses, and the fourth
still ends at 257-259 with zeroing, so the row still lands at line 261-0:
not a fix, reverted. The count is the wrong unit while a pose can cost
twice another.

**What would fix it**, to decide: `vram_drain` looking at the clock
—`vblank_line`, as `upload_line` does for the window— and leaving the rest
of the queue for the next vblank once a pose and the strips would not fit
before line 261; or a budget in bytes, counting the zeroing. The first is
generic and costs a counter read per pose; the hero's pose, which goes in
front, still goes up first.

**Reproduce**: `CORE=/usr/local/lib/libretro/mesen2_libretro.so python3
~/scratch/tijereta/hero2/py/walk.py <out> <ports checkout>` plays the boot
and walks; `lines.py <ports checkout> pano_vblank vram_drain` prints the
lines.

## Log

### 2026-12-11, hornero: Promoted to todo by Hornero

Promoted to todo by Hornero when merging. The finding is verified: lines measured in Mesen2 on both builds. The fix is not in doubt: a vblank upload must not run past the vblank, which is the hardware's rule. The only change to what is seen is the bands going away, and the draft says what to try (have `vram_drain` watch the clock, or give it a byte budget). taro reported the bands.

### 2026-12-11, Hornero: taken for Tijereta

taro, in the chat:

> Dale, lanzalos.

Launched Tijereta on this and its sibling together (the E1Map1 bands and the storm's bsnes flake), from the-advocate `da5076d5`, the ports `d2ecef47`, the book `6b5bf62`.

### 2026-12-11, Tijereta: The carousel shows it, and the poses yield to the strips

From the-advocate `da5076d5` and the ports `d2ecef47`, on branch
`tijereta-vblank` in both.

#### Measured again on E1Map1 before

Mesen2, `~/scratch/tijereta/hero2/py/lines.py` and `poses.py`, 240
frames walking up and left from the arrival: the ripples' burst every
twelve frames; on 18 frames `pano_vblank` or `push_strips` ran at
255-261 or on lines 0-2 of the screen. A pose took 2-3 lines without
zeroing and 6-7 with it; on 5 frames five poses ran to 260-261 or line
0 (`~/scratch/tijereta/vblank/way/before-*.txt`).

#### The case: the carousel, map 85

On `test-vblank`: `Quilt`, a 640x480 panorama too big for the ring,
scrolling 8 px a frame on both axes (a row and a column every vblank),
and eight `Pinwheel` characters spinning in step every six frames, a
whole block facing up or down and a dot facing sideways, so each turn
queues seven poses that draw or zero a whole slot. The probe leaves
`VBLANK_MAP_LINE`, the line the map's uploads ended on.
`tests/test_carousel.py`, red before the fix on both cores: 39 of 120
frames past `VBLANK_WRITES_END`, every turn's first on line 4 or 7 of
the screen; the audit core: 192 or 352 VRAM writes lost on 20 frames.

#### The fix, and what yields to what

1. The strips —the map's and the panorama's, with the flash palettes and
   the scroll— go **before** the poses in `flush_video`: one left out
   stays wrong until the camera goes over it again.
2. The poses after them, while a whole one fits: `vram_drain` asks
   `vblank_line` before each and stops at `POSE_LATEST`,
   `VBLANK_WRITES_END` less 7 lines (the heaviest pose measured). One
   left out goes up in the next vblank, a frame late.
3. The window's line after the poses, with its own clock and its
   `vq_cap` reservation, untouched (the map strip's subtraction of a pose
   stays, for it).

`build_oam_settled` (screen off) sets `vb_forced` around its drain, or
it would loop for ever.

**The measured limit**: on the carousel, with a row and a column of the
panorama in every vblank, the map's uploads end at 253 at worst, and
two of the heaviest poses fit in a vblank (one on a turn's first): a
turn of seven takes four frames, where it took two —past the vblank—.
Green on snes9x, bsnes and the audit core.

### 2026-12-11, Tijereta: E1Map1 on Mesen2, before and after

The Way built in the ports' `d2ecef47` with the-advocate's `da5076d5`
(before) and `f7013cc0` (after), on Mesen2's core, walking E1Map1 from
the arrival —240 frames up, 120 left, 120 down, 120 up—:

* Before: the bands at the top on the way up and at the bottom on the
  way down; per frame, five poses ending on 260-261 or line 0 and the
  panorama's strip on lines 0-2, 18 frames late.
* After: no band in the same frames; no pose ends past 253, the
  panorama's strip by 239, no frame late. Poses per frame over the walk:
  139 frames with none, 41 with one, 55 with two, 5 with three: a burst
  of five goes up over two or three frames.

Captures and the per-frame lines in `/shared/captures/2026-12-11-vblank-bands/`.
The bands' line comes out of The Way's "Known issues" in the book
(branch `tijereta-vblank` of the-advocate-docs).

### 2026-12-11, Tijereta: Three test-game goldens move with it

On the tree merged with main (Calandria's mist), the test game had four
reds, two tests on both cores, all on the `test-vblank` cartridge; on
main's runtime with the rest of the branch they are green, and with only
the bands' commit back in they are red again:

* `grove-middle`: the old golden had the crowns behind the middle box's
  first line sliced —a flat top and a seam, rows of the map out of
  place—; the new capture has them whole. A birth defect of the golden,
  the bands' family.
* `terrace-rain-first-box` and `terrace-rain-three-lines`: the same
  scene a frame apart (rain, the panorama's scroll a pixel over, a
  walker's step): a pose that does not fit goes up a vblank later.

Taken from snes9x, the same at 15 bits on bsnes, in their own commit,
the-advocate `e39be072`; side by side in
`/shared/captures/2026-12-11-vblank-bands/`.

### 2026-12-11, Tijereta: Verified merged, to testing

**Branches** (`tijereta-vblank`, main merged in each): the-advocate
`e39be072` —the carousel `0da08481`, the fix `f7013cc0`, its golden
`79724994`, the storm's `9280f8b9`, the grove's and terrace's goldens
`e39be072`—; the ports `0fd3c119` —ABL's save point goldens—; the book
`89a3207` —the bands out of The Way's "Known issues", and channel 5 in
`internals/cgram.md`—.

**Verified on the tree merged with main** (`f3e9f406`, Calandria's
mist), with the branch's `advocate` from `just install-local`:
`cargo fmt --all --check`, `just test`, `just lint` (SOUNDFONT
FluidR3_GM; the lint cartridge's bank 1 has 9 B left), `just test-game`
1689 passed, 53 skipped, 1 xfailed; the ports' `just build` and `just
boot` (262 passed); ABL's `just tests` 665 passed, 2 skipped. ABL's
`abl.sfc`: sha256 `8a0f453bee7c7dfd…`.

**Every release ROM changes beyond the build id**: every cartridge
assembles the runtime this changes (`vblank.s`, `load_graphics.s`,
`oam.s`, `message_face.s`); the test game's also gains map 85 in the
guide's hub, under one more "More". Not measured with `advocate
compare`: there is nothing the same to show.

**What no test covers**: The Way's E1Map1 itself (the walk on Mesen2
is a scratch script, `~/scratch/tijereta/hero2/py/`); Mesen2's core
—the one that drops VRAM writes out of the vblank as the console does—
runs no test; a face that changes in a box kept up (`msg_face_put`'s
channel step) while a band in palette 0 shares channel 5, which
`face_channel` now leaves to the band.

**What to look at, playing**: the bands gone on E1Map1; anything
animated a frame late where a vblank is full —ABL's save point's
sparkle is one frame behind in every golden of its scene, and why that
room's vblank leaves no room for it was not measured—.

### 2026-12-11, Hornero: merged to main

Tijereta's branches merged into the-advocate, the ports and the book. Verified on the merged tree with its `advocate`: `cargo fmt --check`, `just test`, `just lint`, the test game on both cores (1689 passed, the storm included), the ports' `just build` and `just boot` (262 passed), ABL's `just tests` (665 passed). Goldens looked at: the grove's old one had the tree tops cut, the new one is whole; ABL's save point glow is a frame late, now `abl-s-save-point-room-fills-the-vblank`. Delivered: every game and ABL.
