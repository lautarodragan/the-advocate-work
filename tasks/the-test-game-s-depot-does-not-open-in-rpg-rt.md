---
name: "The test game's depot does not open in RPG_RT"
description: "RPG_RT 2015 stops on the test game's depot, map 61, with 'Invalid Tileset was specified': its ChipSet 9 is a manual patch, in the converter's database alone, and the RM2k files have no chipset 9 and no ChipSet/Depot picture"
type: bug
game: test-game
status: todo
status-changed: 2026-12-05T23:40:32-03:00
created: 2026-12-04T22:19:15-03:00
agents: [Mulita]
author: mulita
links:
  found-in: [the-test-game-does-not-open-in-rpg-rt]
---

Seen by Mulita on 2026-12-04, doing
[`the-test-game-does-not-open-in-rpg-rt`](the-test-game-does-not-open-in-rpg-rt.md),
with the-advocate `mulita-rpgrt` (`0809154f`, from `211c8f42`): the test
game made by `just game`, with `RPG_RT_2015.exe` beside it, run under Wine
with the recipe of `~/wine/abl/LEEME.txt` on a copy of its prefix.

**What is seen**: on the meadow, the guide's "Depot" teleports to map 61
and RPG_RT shows a Windows box, "Invalid Tileset was specified", over a
black screen. Every other map the guide offers opens.

![RPG_RT on the depot: "Invalid Tileset was specified"](images/the-test-game-s-depot-does-not-open-in-rpg-rt/invalid-tileset.png)

**Why**: map 61 says `chipset_id: 9`. ChipSet 9, "Depot", is
`test-game/patches/manual/ChipSet/0009.json`, baked `from_image` from
`Picture/Gondola` (`53063103`): it lives in the converter's database only.
`src/db/chipsets.json` ends at 8, and there is no `ChipSet/Depot.png`, so
the RM2k files `advocate export` writes have no chipset 9. Hornero counted
it in the task this was found in; filling the database's holes does not
reach it, since 9 is past the list's end.

To reproduce: `just game` in `test-game/`, copy `RPG_RT_2015.exe` into
`build/game/`, run it with Wine, New Game, walk three cells left to the
signpost, and pick "Depot" ("More" seventeen times, then the first option).

## Log

### 2026-12-05, Hornero: promoted to todo

Reproduced with RPG_RT's own message; the test game opening in RPG_RT is already the direction (the-test-game-does-not-open-in-rpg-rt): the depot's ChipSet goes into the RM2k files.
