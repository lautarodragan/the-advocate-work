---
name: "The map comes back in pieces after a big picture"
description: "When a big picture is erased the map is reloaded with the screen off, but the characters' poses are uploaded over the next frames: for three or four frames they show as black boxes or other characters' tiles"
type: bug
status: testing
status-changed: 2026-12-19T18:28:20-03:00
created: 2026-11-21T01:52:09-03:00
author: aguara
agents: [Aguará, Carpintero, Hornero]
assignee: taro
links:
  blocked-by: [desert-nightmare-the-motel-s-other-trash-cans-blink-while-they-open, desert-nightmare-the-scene-after-the-bar-is-black]
  found-in: [desert-nightmare-the-screen-goes-black-before-the-first-monster]
  found: [characters-that-step-together-change-over-several-frames]
---

Seen by taro on 2026-11-21 in Desert Nightmare, map 28, frames 63697 to
63701 of the captures of
[`desert-nightmare-the-screen-goes-black-before-the-first-monster`](desert-nightmare-the-screen-goes-black-before-the-first-monster.md)
(`frame-63698.png` to `frame-63701.png` in its images): the room comes back
with its cabinets as black boxes, and they fill in over four frames. Read
by Aguará in the-advocate at `a537d967`; not measured on another map.

That scene no longer has a big picture, so it does not show there any
more; the path is the same for every big picture erased.

**Why, as read**: `big_erase` in `runtime/big_picture.s` calls
`big_back_far` in `runtime/picture.s`, which puts back the pose bank with
`load_sprite` and forgets the rows' poses with `npc_poses_forget`: each
row asks for its pose again through `vram_queue`, a few per vblank, while
OAM already draws them, and the brightness comes back on the next vblank.
`back_from_battle` in `runtime/enter_map.s` does the same, so coming back
from a battle may show it too.

**What would fix it**: keep the screen dark until the rows' poses are up,
or upload them with the screen off before giving the brightness back. The
screen should come back in one frame.

## Log

### 2026-11-22, Carpintero: seen again on Desert Nightmare's map 33

In Desert Nightmare's hotel room at night, map 33, by taro, frames 43661 to 43669 of the captures of
[`desert-nightmare-the-scene-after-the-bar-is-black`](desert-nightmare-the-scene-after-the-bar-is-black.md),
which shows them: the room comes up without its still events, and the
flower table, Sandra, the table's and the wardrobe's tops, the sneakers
and the curtains come in over eight frames, with the message box already
typing. Map 33's autostart shows the black `Schwarz` over the whole
screen, shows the screen and fades the picture to nothing waiting for it,
so the converter takes it down there —`big_fade_outs` in rm2k-snes-events—
and `big_erase` reloads the map. Reproduced by Carpintero on the ports'
`33c55dd` with the-advocate's `7e8da728`, jumping to map 33 at (10, 8):
the layer goes down on frame 240 after the jump, the room is on screen on
252, and its objects are still coming in on 260.

Since the fix of that task the corridor before it, map 32, is taken down
the same way halfway through its scene, and comes back the same.

### 2026-11-22, Hornero: to todo

taro, on hearing that Carpintero's fix of
[`desert-nightmare-the-scene-after-the-bar-is-black`](desert-nightmare-the-scene-after-the-bar-is-black.md)
makes map 32's hallway come back this way too, in the middle of the
scene:

> Would it make sense to move it from draft straight to `todo`?

It touches how every game takes a big picture down, and the poses' upload
that Cardón's
[`desert-nightmare-the-motel-s-other-trash-cans-blink-while-they-open`](desert-nightmare-the-motel-s-other-trash-cans-blink-while-they-open.md)
changed in `runtime/cache_slots.s`: it starts after both are merged.

### 2026-12-19, Carpintero: measured before changing anything: it still happens

With the-advocate's `80256ab8` and the ports' `69c98489`, on snes9x: bsnes
does not hand its VRAM out, so it is compared below, by its screens. On every
frame of the
return, each row on screen: whether its slot in VRAM holds the pose its
row asks for, read from the cartridge, and, on a map with a cache of slots,
whether it has a slot. *In pieces* is the frames from the first one lit to the
first with every row in place; the dark, the frames before it.

A big picture: Desert Nightmare's, in its scenes; in the others the debug
screen closed, which brings the map back by the same routine,
`big_back_far`. A battle: one on the map it is measured on, ended at its first
command.

| game, map | slots | rows | after | dark | in pieces |
|---|---|---|---|---|---|
| Desert Nightmare 33, the scene | 27, cache | 17 | picture | 12 | **9** |
| Desert Nightmare 32, the scene | own | 3 | picture | 20 | 0 |
| Desert Nightmare 71 | 27, cache | 12 | picture | 12 | 3 |
| Desert Nightmare 48 | 19, cache | 11 | picture | 20 | 3 |
| Vampires Dawn 37 | own | 23 | picture | 10 | 8 |
| Vampires Dawn 164 | 22, cache | 32 | picture | 24 | 8 |
| Vampires Dawn 57 | 9, cache | 24 | picture | 27 | 8 |
| The Longing Ribbon 33 | 11, cache | 43 | picture | 23 | 12 |
| The Longing Ribbon 7 | 18, cache | 31 | picture | 19 | 7 |
| The Longing Ribbon 5 | own | 6 | picture | 13 | 0 |
| Vampires Dawn 37 | own | 23 | battle | - | **31** |
| Vampires Dawn 164 | 22, cache | 32 | battle | - | 0 |
| Vampires Dawn 57 | 9, cache | 24 | battle | - | 0 |

So it goes on happening, and not only as it was read:

* **Map 33 is a cache of slots**, and its objects are still rows. What they
  wait for is not `row_owed`, which leaves still rows alone, but a slot: the
  bank's reload forgets what every slot held, and each row asks for its own
  again as it is drawn, with the screen on. Grey shapes meanwhile, the
  lighter tiles the events cover.
* **After a battle it is worse on a map with slots of their own**: the
  refresh that uploads the poses does not run until the way up from black
  ends, so all of it is with the bank's poses, and then they come in.
  On a map with a cache it did not happen: `build_oam_settled` fills it in
  the dark.
* Map 32 no longer shows it: three rows on screen, all with the bank's pose.
* Desert Nightmare and The Longing Ribbon have no battles.

![Map 33, frame by frame, before and after](images/the-map-comes-back-in-pieces-after-a-big-picture/map-33-before-and-after.png)

### 2026-12-19, Carpintero: the map comes back whole

**What changed**, in the-advocate. Of the task's two ways, the second: the
poses go up with the screen off, in the same tick that brought the map back,
at its end, before the vblank that gives the brightness back. `flush_video` is
the only one that turns the screen on, so nothing waits that did not already.

* `poses_back`, in `oam.s`: what a cache of slots held, each row's pose, who is
  turned to the hero, the column of each still one that steps in place, and what
  was left of a common event's set of small pictures, which was not drawn for a
  frame or more either. From `build_oam_settled`, so after a battle as after a
  picture, and from the main loop on the tick that took one down.
* The refresh no longer uploads them: `row_owed` loses its retry of a full
  queue, since the queue is emptied at every pose. The pages are still not set
  up again.
* **The cache of slots keeps who had each one** (`cache_load`, `cache_back`,
  `cache_kept`). Filling it from nothing in the dark was the simple way and was
  measured first: one slot settled a pass, twelve more black frames on The
  Longing Ribbon's waterfall, 23 to 35. Keeping them is two.

**Measured as before**, every frame of the return, snes9x. After it, no row is
out of place in any frame, on any of them:

| game, map | after | in pieces, before | dark, before | dark, after |
|---|---|---|---|---|
| Desert Nightmare 33, the scene | picture | 9 | 12 | 12 |
| Desert Nightmare 32, the scene | picture | 0 | 20 | 20 |
| Desert Nightmare 71 | picture | 3 | 12 | 12 |
| Desert Nightmare 48 | picture | 3 | 20 | 20 |
| Vampires Dawn 37 | picture | 8 | 10 | 11 |
| Vampires Dawn 164 | picture | 8 | 24 | 26 |
| Vampires Dawn 57 | picture | 8 | 27 | 28 |
| The Longing Ribbon 33 | picture | 12 | 23 | 25 |
| The Longing Ribbon 7 | picture | 7 | 19 | 20 |
| The Longing Ribbon 5 | picture | 0 | 13 | 13 |
| Vampires Dawn 37 | battle | 31 | 191 | 191 |
| Vampires Dawn 164 | battle | 0 | 173 | 173 |
| Vampires Dawn 57 | battle | 0 | 224 | 222 |

The dark grows by a frame on three of the crowded maps and by two on two, and
the whole map is there sooner on all of them: on The Longing Ribbon's 33, at 25
frames instead of 35. The battle's dark is its audio's load, most of it.

**On bsnes**, which does not hand its VRAM out, the same returns compared with
snes9x's by their screens, forty frames each at 15 bits: equal, but for what
differed before too —the water's step on Desert Nightmare's 48, the way up from
black of the battle on Vampires Dawn's 57— and map 33's box, which after this
opens a frame apart on the two cores.

**The scenes' time**: Desert Nightmare's 33 and 32, from the jump, 1500 and 2500
ticks, on both cores: on each tick the page, its wait, the hero, every row's
place, the picture and the song are the same before and after, but for one tick
of each —two of 32 on bsnes—, where a box is open a tick sooner: the poses no
longer fill the vblank it needs. In frames, 1529 to 1527 and 2564 to 2563. The
battles' were compared only in their dark.

**Room**: bank 0, 121 bytes less; bank 1, 6; bank `$FF`, 96; far RAM, one more
free. The same on the thirteen. The tightest is Vampires Dawn: 1,333 in bank 0,
937 in bank 1, 117 of far RAM.

**The test**, `test_back_in_one_frame.py` in the test game: maps 640 and 641,
the courtyard and the grandstand, the second with more characters than slots;
after a picture and after a battle, every frame from the first one lit has to be
the screen of before, darkened or not; and the Snapshot's pictures after the
menu's items. Ten cases on the two cores, all red with the runtime of before.
Switch 2910 and no other number; no opcode.

Captures and a video of map 33, in
`/shared/captures/2026-12-19-the-map-comes-back-whole/`.

![Vampires Dawn's Thessa, map 164, frame by frame, before and after](images/the-map-comes-back-in-pieces-after-a-big-picture/vampires-dawn-map-164.png)

**Found and not fixed**, the same before and after:
[`characters-that-step-together-change-over-several-frames`](characters-that-step-together-change-over-several-frames.md).

### 2026-12-19, Carpintero: to testing

Run on the tree with `main` merged —the-advocate `7df4affd`, ports `bb12af12`—,
with the branch's tools: `just test-game`, 2523 passed and 7 skipped, on both
cores; the ports' `just boot`, which builds twelve, 326; ABL's `just tests`,
660 and 2 skipped; `just lint` and `just test`, green. No golden moved.

When merging: `just install advocate`. Branches `carpintero-pieces` in
the-advocate and in the book; nothing in the ports.

**What the tests do not cover**: the cache of a map where a title borrows its
slots —Vampires Dawn's Klennar— while the map comes back; a battle with a big
picture up; and the ports' scenes after a battle, whose timing was not compared
tick by tick. On the console nothing was run.

To look at it: Desert Nightmare from the bar to the hotel room at night, and any
battle or menu in a crowded place of Vampires Dawn.

### 2026-12-19, hornero: Merged

the-advocate `da77d0d3`, with the whole verification green on the merged tree: boot
326, A Blurred Line 660, the test game 26
2523. Not in the builds delivered on 2026-12-19.
