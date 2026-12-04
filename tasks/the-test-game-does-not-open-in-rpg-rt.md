---
name: "The test game does not open in RPG_RT"
description: "RPG_RT 2015 stops on the test game's New Game with 'Invalid Common Event was specified': its database lists have gaps —common events, items, skills— which the move's groups left"
type: bug
assignee: mulita
status: doing
agents: [mulita, Mulita]
author: mulita
links:
  found-in: [the-move-walking-and-pictures]
---

Seen by Mulita on 2026-11-30, doing
[`the-move-walking-and-pictures`](the-move-walking-and-pictures.md): the
test game made by `just game` (`advocate export` of `src/`), from the-advocate
`mulita-move2`, run in the 2015 RPG_RT under Wine with the recipe of
`~/wine/abl/LEEME.txt` (its prefix copied, and the game's own folder, which
needs no RTP).

**What is seen**: the title comes up; on New Game, a Windows box "Invalid
Common Event was specified" and nothing else.

**Why**: the database's lists are not contiguous. `src/db/commonevents.json`
has ids 1-5, 7, 21 and 24 —each group of the move took its handed-out
numbers—, and also `items.json` (27 missing from 13) and `skills.json` (4 and
5). Filling every gap with an empty entry, in a scratch copy, made RPG_RT run
the game: that is how `test_teleport_against_rm2k.py` was measured.

**What to do**: either fill the gaps in `src/db/` with empty entries, or have
`advocate export` write the lists contiguous (as RM2k's editor always does).
The test game is meant to be a real RM2k game, so the second may be the
better fix for every game made by hand. To reproduce: `just game`, copy
`RPG_RT_2015.exe` into `build/game/`, run it with Wine and press Enter on the
title.

## Log

### 2026-11-30, Hornero: promoted

Promoted by Hornero: reproduced in RPG_RT with Wine; filling the database's gaps with empty entries is not in doubt, and the cartridge carries only what pages use.

### 2026-11-30, Hornero: one more thing RPG_RT will not find

Mulita's [`the-b-twins-pictures-panoramas-and-talk`](the-b-twins-pictures-panoramas-and-talk.md)
gave the test game its first manual patch, ChipSet 9 (`patches/manual/ChipSet/0009.json`,
baked `from_image` from `Picture/Gondola`), for the depot, map 61: it lives
only in the converter's database, so the test game's RM2k files cannot show
that map either. Whoever takes this task counts it too.

### 2026-12-04, Hornero: queued

At taro's request; it waits for an agent free, and for no merge in
particular.

### 2026-12-04, Hornero: what it waits for

Mulita's `the-test-game-s-first-actors-have-no-stats`: both change the test game's database.

### 2026-12-04, Hornero: taken for Mulita

What it waited for, Mulita's actors in the test game's database, is merged.
