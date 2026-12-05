---
name: "The test game does not open in RPG_RT"
description: "RPG_RT 2015 stops on the test game's New Game with 'Invalid Common Event was specified': its database lists have gaps —common events, items, skills— which the move's groups left"
type: bug
assignee: mulita
status: doing
agents: [Mulita]
author: mulita
links:
  found-in: [the-move-walking-and-pictures]
  found: [the-test-game-s-depot-does-not-open-in-rpg-rt]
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

### 2026-12-04, Mulita: which lists, and what a blank entry is

From the-advocate `211c8f42`, the ports `8ea6b97f`. The lists that can have
holes are the database's arrays of entries with an id —liblcf's
`fields.csv`, `Database,*,Array<…>`—: actors, skills, items, enemies,
troops, terrains, attributes, states, animations, chipsets, switches,
variables, common events, and RM2k3's classes and battler animations.
liblcf writes a list as its count and then each entry with its id
(`Struct<S>::WriteLcf`, `reader_struct_impl.h`) and reads it the same,
ignoring whether the ids follow each other; RPG_RT does not.

In `test-game/src/db/` at `211c8f42` there are holes in chipsets (5-7),
common events (19 of 36), items (20 of 308), skills (6 of 71), states (6),
switches and variables (two entries each, ids up to 1851 and 2346); and
`items.json` is out of order: 13 and 17 come after 300.

What the editor writes for an untouched entry, read from the exact dumps of
six of the corpus's games (`advocate import` of El Dorado, Dooms 2, The
Frozen World, Vampires Dawn, Book of Three and Desert Nightmare into
scratch): the id alone —no chunk— for items, skills, common events,
chipsets, states, terrains, attributes, switches and variables; and one
shape, the same in every game, for four lists: an enemy with one `attack`
action, a troop with one empty page, an animation with twenty empty frames,
and an actor with the editor's starting curves.

### 2026-12-04, Mulita: `advocate export` fills the holes

the-advocate `0809154f` on `mulita-rpgrt`. After Ditto's `pack`, `export`
reads the `.ldb` it wrote back, and every list of entries —by shape, an
array of objects with an `id`, as Ditto splits the database— goes out in
order of id and contiguous, each hole the editor's blank entry for that
list: the id alone, or the shape measured above for actors, animations,
enemies and troops, kept in `rm2k-snes/advocate/src/blank_entries.json`.
A repeated id, or id 0, is an error. Not in Ditto's `pack`: `import`'s
round trip goes through it, and it has to write back a game's holes
byte for byte if a game has them. The build says what it filled, one line
per list. Six unit tests in `export.rs`, one of them that every blank entry
reads into liblcf's types and back unchanged.

#### The cartridges

All twelve of the test game's cartridges, built with the tools before and
after (`just -f test-game/justfile build`, FluidR3_GM), against the same
`src/`: every `.msu` is the same; every `.sfc` differs in **four bytes**
and its checksum. They are the converter's state tables —`state_priority`,
`state_hit`, `state_end`, `state_turn_loss`— for **state 6**, the hole in
`states.json`: before, a missing state got zeros; now it is a blank state,
which carries liblcf's defaults (priority 50, hit 100, released at the
end of battle, 3 turns). Nothing in the test game inflicts state 6: the
`ChangeCondition`s name 1, 2 and 7, and no skill or item sets it. Every
other hole —19 common events, 20 items, 6 skills, 3 chipsets, and the
switches' and variables' names— leaves the cartridge as it was (the
converter compiles the 36 common events now and not 17, and the empty
ones give no byte).

#### RPG_RT

The 2015 RPG_RT under Wine, `~/wine/abl/LEEME.txt`'s recipe on a copy of
the prefix, its own Xvfb, on `build/game/` with `RPG_RT_2015.exe` beside
it. Before the change, New Game stops with "Invalid Common Event was
specified"; after it, New Game lands on the meadow. Then each of the
guide's 66 options, one run each from New Game: **every map opens but the
depot**, map 61, "Invalid Tileset was specified" —its ChipSet 9 is a
manual patch, in the converter's database alone—: draft
[`the-test-game-s-depot-does-not-open-in-rpg-rt`](the-test-game-s-depot-does-not-open-in-rpg-rt.md).
And five of the tester's cases —two battles, the shop's letters, a
battle's letters, a picture in battle— open. What any of them draws was
not compared with the ROM. The captures are in
`/shared/captures/2026-12-04-test-game-rpg-rt/`.
