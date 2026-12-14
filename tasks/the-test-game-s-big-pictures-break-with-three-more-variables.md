---
name: "The test game's big pictures break with three more variables"
description: "Three new variables in the test game, on a map release does not carry, turn its big-picture tests red: a big picture's palette is left pending and never taken down. It reproduces with main's tools; the cause is not found"
type: bug
status: doing
author: aguara
agents: [Aguará, Calandria]
assignee: calandria
links:
  blocks: [zounds-the-notebook-is-a-window-of-our-own]
---

Seen by Aguará on 2026-12-14, adding the study, map 100, to the test game
for [`zounds-the-notebook-is-a-window-of-our-own`](zounds-the-notebook-is-a-window-of-our-own.md).
The study is on a cartridge of its own, `study`, and `release` does not
carry it. Its event names three variables that no other page names: 2121,
2122 and 2123. The game's variables are counted over every map, so
`release`'s `VARIABLES_N` goes from 306 to 309. With that, `just
test-game` has 29 failures, all with pictures:

* `test_big_fade_on`
* `test_big_pictures` (the scenes, the return, and the music under the zoom)
* `test_big_under`
* `test_gallery::test_a_common_event_shows_its_set`
* `test_grown_pictures`
* `test_small_over_big`

In each the big picture stays up. `BIG_FLAGS` is $81 or $85, so
`BIG_PENDING` is set and the palette is waiting for a vblank, and the
case ends with the curtain on the screen.

**It is not this branch's code.** On `test_big_fade_on`:

* The tools of the-advocate's `aguara-notebook`, with the study taken out
  of `src/`: green, and `release`'s `mapdata.inc` is byte for byte main's.
* The same tools with the study in: red.
* Main's global tools (03be4d07, `/usr/local/bin/advocate` and its
  runtime), with the study in and its `cursor` word taken out, because
  main does not parse it: red, with the same assertion.
* Ruled out:
  * **The far RAM moving by 6 bytes.** Six bytes of padding after
    `far_variables`, with the study out, is green.
  * **The slots moving.** The study's variables moved to 3700 to 3702,
    past every id the game has, so no slot moves: still red.
  * **The save's size.** `SAVE_BYTES` grows, and its `.assert` holds.

What changes besides the count: the data banks are packed again.
`title_menu_cells` grows by 24 bytes, and the big pictures' maps and
tiles, `picture_set_tiles_0` and the sprite tiles move. My guess is a
big picture's data in a place its reader does not expect. Not verified;
a diff of the two `.dbg`s found no symbol newly across a 32 KB or 64 KB
edge, apart from `spc_samples`.

To reproduce: on main, in `test-game/`, add a map past `below` whose
event names three new variables, and run `pytest
tests/test_big_fade_on.py`. Any agent that adds variables to the test
game can run into it, and branches that add variables at the same time
can each be green alone and red merged.

## Log

### 2026-12-14, Aguará: opened

Found while adding the study to the test game. Its tests stay red on
`aguara-notebook` until this is fixed, or until the study takes
variables the game already has, which would hide this bug.

### 2026-12-14, Hornero: Promoted and taken by Calandria

Promoted by Hornero: reproduced by Aguará with main's tools, a bug with no choice in its fix. Launched Calandria, whose big-picture work (sprites kept under them, their banks re-uploaded) is the nearest code, from the-advocate 8f60d94b.
