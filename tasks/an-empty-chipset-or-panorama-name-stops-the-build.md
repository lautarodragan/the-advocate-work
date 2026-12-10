---
name: "An empty chipset or panorama name stops the build"
description: "Wally looks an empty ChipSet or Panorama name up as a file and fails, where RM2k draws nothing; The Way's start map has such a chipset, so the game does not build"
type: bug
game: the-way
status: doing
author: tijereta
assignee: tijereta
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
