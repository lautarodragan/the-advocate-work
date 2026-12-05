---
name: "TintScreen snaps instead of fading"
description: "A TintScreen with a duration changes the screen at once and waits the time out; scenes that fade to night, to black or back to day jump instead"
type: bug
status: doing
assignee: calandria
agents: [Calandria]
author: mulita
links:
  relates: [tint-does-not-tint-whoever-shares-a-palette-with-the-timer]
  found: [apply-tint-takes-three-to-five-frames-on-some-abl-maps]
---

Seen by Mulita on 2026-10-15, comparing The Book of Three with the original
under Wine, with the-advocate `fa9d1a14` (and `362d3765` for
`degradations.json`) and the ports `0ca371b`.

**What is seen**: where the original fades the screen —to black between two
moments of a scene, to night at a camp, back to daylight on arriving
somewhere— over half a second or a few seconds, the port jumps to the final
tint in one frame and then waits as long as the fade would have lasted. The
scene's timing is the same; the fade is not there. In The Book of Three it
is how most of its scenes cut, and it shows in every one of them.

**What the build says**: `degradations.json` lists each one as
`tint-gradient-dropped`, "the tint is applied at once instead of over N
tenths of a second": **128** in The Book of Three, on 50 maps and inside
troop 83's page. The compiler's comment on `TINT_SCREEN` in
`rm2k-snes/events/src/compile.rs` says the gradient is discarded on purpose
because the compared screen is always the settled one.

**How to see it**: any scene of the ports' `milestone-*` cases, for
example `milestone-cauldron`, against the original.

## Defined

**2026-10-16, Hurón**, checked against the-advocate `f4709d0b` and the ports `66ed09c`.
Seen in every scene of The Book of Three (128 tints) and in the other
ports, so todo even though nothing stops. **Done** is `OP_TINT` carrying
the duration and the runtime moving the tint towards the target each frame
over it, as easyrpg's `Screen` does, with the wait still an `OP_DELAY`;
`tint-gradient-dropped` gone from `degradations.json`; and a test that
captures a frame halfway through a fade and sees an intermediate tint. The
goldens that settle should not move; any that does is looked at. First
step: measure what recomputing the tinted palettes costs per frame, in
vblank, with the timer's and the pictures' palettes in;
[`tint-does-not-tint-whoever-shares-a-palette-with-the-timer`](tint-does-not-tint-whoever-shares-a-palette-with-the-timer.md)
touches the same code.

## Comments

### 2026-12-04, Calandria: a question for taro

The fade is done and exact on the test game, but on a third of ABL's maps with a fade one step of it doesn't fit in a frame: each step re-tints every colour of the map (`apply_tint`, 180 to 300 lines on those maps), so the fade —and whoever walks under it— runs at half speed while it lasts. Measured in the task's log. Which do you want?

1. **Exact, every frame**, as it is on the branch: the right tint on every frame, at the cost of slowdown during the fade on heavy maps (34 of ABL's 175 lose a frame per step, 22 some).
2. **A step every two frames, split like the screen flash**: the tables and the background on one frame, the sprites and the upload on the next, so no frame is lost. The tint stays on RM2k's line, but is seen at 30 steps a second instead of 60. More code in the tint, and a half-built shadow to keep the flash and the timer from uploading.
3. **Snap, as before**, and drop the branch's runtime half.

It shows on the ports too: Vampires Dawn's Klennar (map 6) has a lightning that fades back to night every three seconds, and its walk takes 1.21 frames a tick with the fade, past the 1.15 its test allows (`test_vampires_dawn_klennar_blood.py`, red on the branch for that reason alone).

Recommendation: 2. A tint step moves the colours less than one of the console's 32 levels most of the time, so 30 steps a second shouldn't show, and the time stays RM2k's. 1 is what's on the branch if you want to see it first.

### 2026-12-05, Hornero: taro chose (2)

taro chose (2) in the chat: a step every two frames, the work split like the screen flash's. Calandria does it on `calandria-tint`, and the goldens of (1) move again.

## Log

### 2026-12-04, Hornero: queued

At taro's request; it waits for an agent free, and for no merge in
particular.

### 2026-12-04, Hornero: what it waits for

Aguará's `the-maps-pictures-are-converted-one-after-another` and his stage refactors after it: the event compiler.

### 2026-12-04, Hornero: taken for Calandria

What it waited for is merged and pushed (the-advocate `f3247938`).

### 2026-12-04, Calandria: why it snapped, and the fade

Started from the-advocate `f3247938` and the ports `8ea6b97f`, on
branches `calandria-tint` of both and of the book.

`git blame` on `TINT_SCREEN` in `rm2k-snes/events/src/compile.rs`: the
gradient was dropped by the first interpreter, `c64e4d96`, and `9122ba78`
(2026-10-05) kept it dropped when it gave the wait back. Neither measured a
cost: the reason written is that the screen a test compares is the settled
one. The budget that was measured is `apply_tint`'s own —one frame of
margin in CoreRetro II, `build_palette`'s comment—, which is what a fade
asks for on every frame the tint moves.

What changed, as easyrpg's `Game_Screen` does it (`TintScreen` and
`UpdateScreenEffects` in `~/ref/easyrpg-player/src/game_screen.cpp`):

* `OP_TINT` carries the frames, a word after the four values
  (`tenths * 6`, zero is at once); `tint-gradient-dropped` is gone from
  the compiler. No new opcode.
* The runtime's `tint_fade.s` (in `FAR4`): `op_tint` hands its operands
  to `tint_from_code`, and `tint_fade_tick` walks each of the four values
  on the straight line `from + (to - from) * k / N`, Bresenham's way, so
  every frame's value is the floor of the exact one and the last is the
  target. A value that changes sets `tint_pending`, and `event_tint`
  applies it as before.
* It runs where `Game_Map::Update` runs `game_screen->Update()`: after
  `timer_tick`, before `events_tick`. So the frame the page asks for it
  shows the old tint and the next one the first step. In the battle,
  `ba_tone_tick` runs it, after the troop's pages: one frame early there,
  written in the book's troop divergence.
* The fade's state goes in the save (`save_table`, 20 bytes of `BSS`),
  so a game saved during one goes on with it.

The test game's `tint-fade` case and `test_tint_fade.py` (the-advocate
`f8ba5818`): the four values checked against the line on each of the sixty
frames, and goldens halfway and settled (`51ebfcf4`, new, snes9x and bsnes
equal at 15 bits). Red without the fix: on the frame the page asked, the
tint was already the target. The other tint tests (`test_tint.py`,
`test_tint_wait.py` and the rest under `-k tint`) pass with no golden
moved.

#### Against RPG_RT

The 2015 RPG_RT under Wine (a copied prefix), on a copy of the test game
exported with `advocate export` whose New Game lands on the workshop and
runs the same fade, recorded with `x11grab` at 60 fps: its screen moves
from frame 330 to frame 389 of the recording, sixty frames, and settles on
the same blue as the ROM. Halfway, its frame 359 and the ROM's step 30 are
the same teal (sheet and frames in `/shared/captures/2026-12-04-tint-fade/`).
RPG_RT's intermediate frames come in uneven steps in the recording, so
step-by-step colours are not compared: its tone arithmetic is not ours.

#### What it costs: the measured limit

Mesen2's core with the line profiler, ABL's release built from this tree
(`~/scratch/calandria/tint/m/survey.py`): each of the 175 maps of ABL
with a fade reached with `go_to_map`, and a sixty-frame fade to (0, 0,
100, 100) requested from outside, as `op_tint` leaves it.

* **Today** a `TintScreen` with a duration costs one `apply_tint`, once:
  on map 11, 219 lines, one frame lost.
* **With the fade it costs that on every frame the tint moves**: one
  `apply_tint` per step, 101 to 300 lines on the 152 maps that measured
  clean (median 193). `tint_fade_tick` itself is 1 to 3 lines.
* So the frame overruns from about 180-230 lines up, depending on what
  else the map does: on 34 maps every step loses a frame (the fade, and
  the walking and routes under it, run at half speed for its length), on
  22 some steps do, and on 96 none.
* On 21 maps the numbers are not the fade's: `apply_tint` itself takes
  700 to 1300 lines there, three to five frames, also at once —see the
  draft `apply-tint-takes-three-to-five-frames-on-some-abl-maps`—.

That is where the exact fade breaks: not the colours, the time. The
question goes to taro in the comments.

### 2026-12-05, Calandria: the ports, the RAM, the goldens

* **Desert Nightmare did not link**: its far RAM had four bytes left and
  the fade took 28 there. The state moved to `BSS`, shrunk to 20 bytes
  (the-advocate `dcfe1544`); every port had about sixty of `BSS` on
  main, Vampires Dawn 60.
* **The harnesses' jumps stop a fade** as they clear the tint
  (the-advocate `eb37478a`, the ports `a65f9f0e`): Vampires Dawn's veil
  test left map 10 halfway through its lightning's fade and arrived on 11
  tinted.
* **Goldens that moved, all captured inside a fade that used to jump**:
  ABL's council, dance (two) and next morning, and Dr. Vago's fade to
  black on map 81 at two ticks (the ports `10073731`); Zounds' dream fog
  (`b1097468`). Side by side in `/shared/captures/2026-12-04-tint-fade/`.
  They are option 1's: option 2 would move them again.
* Zounds' stairs test waited sixty ticks for the tint back, which now fades
  after the arrival's fade-in: a hundred.
* **Still red, on purpose**: Vampires Dawn's Klennar walk, 1.21 frames a
  tick against 1.15, because its lightning fades back to night every three
  seconds. It is the limit the question is about.

### 2026-12-05, Calandria: verified, waiting for taro's answer

On the merged branches (the-advocate `119cd3dc` with `main` at
`31b82fff`, the ports `b1097468`, the book `calandria-tint`), with
`advocate` installed locally from that tree: `just test` 31 passed;
`just lint` green on every cartridge; `just test-game` 1564 passed, 52
skipped, 1 xfailed, and its three reds after it: the captain's black scene
(`test_battle_flash.py`, the page's abort lands on the fade's last frame,
fixed in `119cd3dc`, 2 passed) and `test_msu_tracks.py`'s volume on
bsnes, which passed alone; ABL's `just tests` 664 passed, 2 skipped
(`abl.sfc` `6a52d6ded5f3f3ec`); the ports' `just build` and `just boot`,
228 passed and the four Klennar walks red, the limit above.

Earlier in the day the whole test game crashed once with a segfault in
`test_msu_effects.py` under load; it passed alone.

What no test covers: a game saved halfway through a fade and loaded (the
save carries the fade, `save_table`, but no case saves during one); the
debug screen's Tint switch forced off halfway through a fade; a troop
page's fade longer than the captain's tenth.

It stays in `doing` with taro: the question above decides whether the
runtime half stays as it is, steps every two frames, or goes.
