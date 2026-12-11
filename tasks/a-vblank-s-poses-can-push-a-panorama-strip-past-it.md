---
name: "A vblank's poses can push a panorama strip past it"
description: "With five poses to upload, each with its slot's zeroing, vram_drain runs to line 257-261 and the panorama's row that pano_vblank uploads after it lands on the screen's lines, where VRAM ignores it: bands of the wrong panorama across The Way's E1Map1 on Mesen2 and, by the same rule, on the console"
type: bug
status: doing
author: tijereta
assignee: tijereta
agents: [Tijereta]
links:
  found-in: [the-way-the-hero-is-not-drawn-on-e1map1]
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
