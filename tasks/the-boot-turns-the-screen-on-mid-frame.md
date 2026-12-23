---
name: "The boot turns the screen on mid-frame"
description: "A cartridge without a title turns the screen on as soon as its first map is loaded, wherever the beam is: the first frame shows the map from that line down and black above, and where that line falls depends on how long the load took —with the .msu, further down—"
type: bug
status: todo
status-changed: 2026-12-14T18:29:47-03:00
created: 2026-11-29T22:03:30-03:00
assignee: hornero
agents: [cardon]
author: cardon
links:
  found-in: [the-move-music-and-the-msu-pair]
---

Seen by Cardón on 2026-11-29, doing
[`the-move-music-and-the-msu-pair`](the-move-music-and-the-msu-pair.md),
with the-advocate `cardon-move` (from `fc1845ae`), in the test game's
`test-msu` and `test-msu-rom`.

**What is seen**: on the eleventh frame after power-on both twins show the
meadow for the first time, and only part of it: `test-msu-rom` from about
line 70 down, with black above; `test-msu`, which loads its map from the
`.msu`, only its last row. From the twelfth frame on they are the same.
Captured on snes9x, frame by frame from the reset:

| `test-msu-rom`, frame 11 | `test-msu`, frame 11 | both, frame 12 |
| :-: | :-: | :-: |
| ![](images/the-boot-turns-the-screen-on-mid-frame/test-msu-rom-frame-11.png) | ![](images/the-boot-turns-the-screen-on-mid-frame/test-msu-frame-11.png) | ![](images/the-boot-turns-the-screen-on-mid-frame/frame-12.png) |

**Why**: `boot` in `runtime/boot.s` writes `$0F` to `INIDISP` —"screen on,
full brightness"— right after `flush_video`, without waiting for the
vblank, so the screen comes on at whatever line the beam is on when the
load ends. A Blurred Line never showed it: its first map is black. Any
game without a title whose first map is not black shows that torn frame
for a sixtieth of a second, on the console too —not measured there—.

**How it is tested today**: the test game's `test_msu_twins.py` compares
the twins' boot frame by frame except that one frame, and asks that both
come on in the same frame. Waiting for the vblank before turning the screen
on would make it compare all of them —if both loads still end in the same
frame—, and it would delay the first picture by up to a frame.

**What there is to decide**: whether that frame is worth a frame of
delay at boot, which is what is seen.

## Comments

### 2026-12-08, Hornero: a question for taro: one torn frame at boot, or one frame later

**What to decide**: what Cardón's draft leaves open. A cartridge with no
title turns the screen on wherever the beam is, so its first frame shows
the first map from some line down and black above, for a sixtieth of a
second (ABL never shows it: its first map is black).

**Options**:

* (a) **wait for the vblank before turning the screen on**: no torn
  frame, the first picture up to a frame later, and the test game's
  `test_msu_twins.py` can compare that frame too;
* (b) **leave it**.

**Recommendation**: (a): a frame at power-on is not felt, a torn frame
can be seen, and it lets the test cover every frame.

### 2026-12-14, taro: an answer: (a)

> (a)

### 2026-12-14, Hornero: To todo

To todo: wait for the vblank before turning the screen on.

## Log

### 2026-11-29, Cardón: opened

Found moving A Blurred Line's `test_msu_twins.py`, whose boot case passed
there only because ABL's first map is black.
