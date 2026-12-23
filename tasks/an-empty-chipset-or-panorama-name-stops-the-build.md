---
name: "An empty chipset or panorama name stops the build"
description: "Wally looks an empty ChipSet or Panorama name up as a file and fails, where RM2k draws nothing; The Way's start map has such a chipset, so the game does not build"
type: bug
game: the-way
status: done
status-changed: 2026-12-10T22:53:31-03:00
created: 2026-12-10T19:05:51-03:00
author: tijereta
assignee: taro
agents: [Tijereta]
links:
  found-in: [the-way-ported]
  blocks: [the-way-ported]
---

Seen by Tijereta on 2026-12-10 while porting The Way, with the global
tools of the-advocate `2f91ccdb` and the ports at `b92837e9` plus the
branch `tijereta-the-way`.

**What happens**: `just build` in `the-way/` stops with

    wally: can't find the chipset of map 4: "" is in none of the search directories

and, with maps 4 and 5 left out by hand to see what follows,

    wally: can't find the panorama of map 49: "" is in none of the search directories

The messages are `rm2k-snes/wally/src/layers.rs`, the `game.resource("ChipSet", …)`
and `game.resource("Panorama", …)` lookups: an empty name is looked up as
a file.

**What the game has**: chipset 6 of its database has an empty
`chipset_name`, and maps 4 ("Episode Start Map", the tree's start) and 5
("EpisodeSaveScreen") use it: black screens with one autostart event each
—the difficulty choice, and the save at the end of the episode—. Maps 49
("NotchItems") and 51 ("Auras") have `parallax_flag` on and an empty
`parallax_name`. RM2k draws no tiles for a chipset without a graphic, and
no panorama for an empty name —EasyRPG Player does the same: `spriteset_map.cpp`, lines 122 and 207—: what is
under them is black. Not looked at in the original with Wine.

**Reproduce**: `just build` in `the-way/` of the branch, with maps 15
and 32 excluded —the other cause stops the build before this one—. With `excluded = [4, 5, 15, 32, 49, 51]` and
`start_map = 21` —not committed: it skips the difficulty choice— the game
builds (see the task's log for the other cause, map 15 and 32).

## Log

### 2026-12-10, Hornero: promoted and taken for Tijereta

Promoted by Hornero: reproduced by Tijereta with its case and its line, and RM2k draws nothing there, so the fix is not in doubt and goes towards RM2k. It blocks the build taro asked for; taken for Tijereta.

### 2026-12-10, Tijereta: fixed: no tiles, no panorama

the-advocate `c7e52759` on `tijereta-the-way`.

- Wally (`rm2k-snes/wally/src/layers.rs`) draws a map whose ChipSet name is empty with a transparent 480x256 sheet, as `sheets` already did for a CharSet with no name: every cell is the screen's black.
- A panorama turned on with no name gives `own = None`: no panorama.
- The converter's `has_panorama` (`rm2k-snes/convert/src/game.rs`), which decides whether a veil has room, says the same through `panorama_of_its_own`.

Tests:
- `a_chipset_and_a_panorama_without_a_name_draw_nothing`, in Wally's `tests/whole_map.rs`, runs the whole map stage. It was red first with the old error, `can't find the chipset of map 7: ""`. It now checks there is no panorama and that the background is one colour, black.
- `a_panorama_turned_on_without_a_name_is_none`, in the converter.

`just crate-test wally` and `just crate-test convert` are green. It does not reach the runtime, so there is no test-game case.

The Way's start map, 4, the black screen of the difficulty choice, builds and plays.

### 2026-12-10, Hornero: merged and delivered

Merged on the-advocate da493806, ports 9058fa0d, docs cfb8caa. Verified on the merged tree: crate-test images, wally and convert, just test 31, just lint, test game 1659 passed 52 skipped 1 xfailed, ports build and boot 258 (The Way's included), ABL 665 passed 2 skipped. Every game delivered to /shared/builds/, The Way for the first time.

### 2026-12-10, Hornero: done, by taro

taro closed it on 2026-12-10.
