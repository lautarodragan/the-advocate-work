---
name: "The pages: an animation over the map under the pause menu"
description: "ABL's animation-drawing becomes a test game situation: a battle animation over the map with the pause menu opened on top"
type: test
game: test-game
status: done
status-changed: 2026-12-06T00:17:28-03:00
created: 2026-11-30T14:54:14-03:00
assignee: taro
agents: [tijereta]
author: hornero
links:
  part-of: [abl-s-release-test-pages-leave]
---

The A case of [`abl-s-release-test-pages-leave`](abl-s-release-test-pages-leave.md) of `test_animation_frames.py`: `animation-drawing`. The table there says what its page does.

## Log

### 2026-11-30, Tijereta: the case on the workshop

ABL's `test_animation_frames.py` asks `animation-drawing` for two things:
every frame of every one of ABL's animations (D, stays) and
`test_the_box_comes_back_whole_from_the_menu` (A, moves). Only the second
moves; the page and the first test stay in ABL as they are.

The place is not the gallery nor the meadow but the workshop, map 24,
where the test game's battle animations already happen
(`test_battle_animation.py`, the Blow on the hero): a new case of the
tester's "Commands", `animation-menu`, puts variable 2210 at 10, and the
Director's page 10 shows the Blow on the hero waited, waits a second, and
shows it again without waiting. The page ends a tick after the second one
starts, on its first frame, and the player opens the pause menu with B over
it. ABL's test wrote the ROM's animation row to start 78 again; here the
page plays it twice, so nothing is written. No number of the round's was
needed —no switch, variable, map or animation of mine—: the 2210 value 10
is the Director's next page; no other group of the round touches the
workshop.

What it measures, on the probe's ticks (snes9x): the waited Blow draws
frames 0 to 23 two ticks each, ends on tick 47, the wait lasts some 60
ticks, and the second Blow starts on tick 107 with the page already over.

#### The test, and the red

`test_the_box_comes_back_whole_from_the_menu`, in the test game's
`test_battle_animation.py`, in both cores (bsnes reads `ANIMB_BUF`, as
ABL's did, since libretro does not expose its VRAM): the box after each
frame of the waited Blow, then the menu opened on the second one's first
frame and closed after 30 frames, and every frame after the menu against
the first Blow's. Under the menu the animation stays on its frame, as the
map does. The menu is closed with a bare press and the ticks looked at
right away: the harness's `choose` runs half a second of map after the
press, and a first version compared only frames 14 to 23 because of it.

Shown red with `anim_buf_clear` commented out at the end of
`back_to_map` (runtime/enter_map.s), with the worktree's `advocate`
installed in `.local-tools`: frames 1 to 23 differ after the menu, in
snes9x and in bsnes. Green with it back. The whole test game, green:
1351 passed, 47 skipped, 1 xfailed. the-advocate `f7733ddc`.

### 2026-11-30, Tijereta: ABL's half, and the hand-back

In the ports, `test_the_box_comes_back_whole_from_the_menu` leaves
`abl/tests/rpgmaker/test_animation_frames.py`, whose docstring now says
where it went, and `tests/README.md` says the test game's
`test_battle_animation.py` has the box after the menu too. The case
`animation-drawing` stays: the same file's
`test_the_box_holds_every_frame_of_every_animation` (D in the table) still
starts from it to reach ABL's own animations. No golden was the menu
test's, so none is deleted and none is new; nothing went to `/shared`.

ABL's whole suite, green with the global tools: 834 passed, 2 skipped.
The ports `10e35473`, the-advocate `f7733ddc`, both on `tijereta-pages`;
`main` had not moved in either, so there was nothing to merge.

To install when merging: nothing. Only `test-game/` changed, which is
content and its tests; the `advocate` in the worktree's `.local-tools`
was only for showing the test red with a runtime line commented out, put
back before committing.

What the suite does not cover: the menu over an animation drawn on an
event rather than on the hero, and coming back to the map from the shop,
the slots or a battle with an animation on —`back_to_map` is the same
path, but no test opens those over a half-drawn animation—.

**2026-12-06, taro**: declared done on the review of 2026-12-05 by Calandria, against the-advocate 206750ce and the ports 31bc8e74: what the log says holds on main, and its tests ran.
