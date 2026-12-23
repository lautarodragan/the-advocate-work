---
name: "An actor who joins only through a common event is left out"
description: "The converter sweeps the maps' pages for ChangePartyMembers to know who can be in the party and who can lead, and not the common events': an actor only a common event adds has no name in the battle's band and walks undrawn when it leads"
type: bug
status: testing
status-changed: 2026-12-10T03:25:26-03:00
created: 2026-11-29T22:04:59-03:00
assignee: taro
agents: [chaja, Chajá]
author: chaja
links:
  found-in: [the-move-battle]
---

Seen by Chajá on 2026-11-29, doing
[`the-move-battle`](the-move-battle.md), with the-advocate `chaja-move`
(from `fc1845ae`), in the test game's `release` in snes9x.

**What is seen**: the arena's team —Kael, Mira and Tobb, actors 7 to 9—
joined the party from common event 27, which the arena's autostart page
called on arriving. Kael then led and **the hero was not drawn**, and in
the battle the band had **no names**: `Normal HP300/300` and nothing to
its left. Moving the same nine `ChangePartyMembers` into the map's own
page draws Kael and writes the three names.

**Why**: `scan.rs` of `rm2k-snes-convert` decides who can be in the party
—`possible_members`, for the names and faces the cartridge carries— and
who can lead on each map —`possible_leaders`, for the actor table each map
loads— by sweeping the maps' pages, and, for the members, the cases'
commands: never `game.db.common_events`. In RPG Maker 2000 a common event
called from any map, or a parallel or autostart one, changes the party
like any page; `has_sandstorm` in the same converter does look at the
common events.

**How to reproduce**: in the test game, give the arena's `Team` event
(`src/maps/Map0037.json`) a page that only calls a common event with the
nine `ChangePartyMembers`, build, take the guide's "Arena" and look at the
hero; then walk into the field until the Wasps come and look at the band.

**What is left to decide**: for the members it is a sweep of the common
events too. For the leaders, a common event can run on any map that
calls it —or on every map, if it is parallel or autostart—, so the
simplest right answer counts the actors it puts first as possible leaders
on every map, which costs each map a palette per actor; following which
maps call it is cheaper and more work.

## Comments

### 2026-12-08, Hornero: a question for taro: who can lead where, when a common event changes the party

**What to decide**: the members' half is not in doubt —the converter
sweeps the common events' `ChangePartyMembers` too, as `has_sandstorm`
already does—. The leaders' half has a cost to choose: each possible
leader on a map is one more palette that map loads.

**Options**:

* (a) **every actor a common event puts first counts as a possible leader
  on every map**: simple and always right, and costs every map of the
  game a palette per such actor —for a game with many, maps that are
  tight on palettes lose something else—;
* (b) **follow which maps call each common event** (and every map for a
  parallel or autostart one, whose switch can be on anywhere): only the
  maps that can run it pay, more converter work;
* (c) (a) now, (b) when a game is seen paying for it.

**Recommendation**: (b). It costs only converter code, nothing at run
time and no palette a map does not need; (a) is the kind of cost the
tightest maps notice, and no port needs this today but the test game.

### 2026-12-10, taro: an answer: (b)

> (b)

### 2026-12-10, Hornero: your answer, taken

(b): the converter follows which maps call each common event —every map for a parallel or autostart one—. Taken for Chajá, who found it.

### 2026-12-10, taro: a comment

> Can this be seen in ABL or one of the other games currently ported?

### 2026-12-10, Hornero: your question, answered

Yes, in Vampires Dawn; in no other port —ABL and the other seven came out byte for byte the same—. Its summoning skills turn a switch on, and a parallel common event adds the summoned actor to the party: Summon Skeleton (skill 67, switch 18, common event 1), Summon Skeleton Mage (70, switch 22, common event 5), Summon Demon (73, switch 25, common event 8), Summon Golem (74, switch 26, common event 9), and Asgar's twins (68 and 71, switches 148 and 149). The actor-side Valnar learns Summon Skeleton at level 6 and Asgar has his from level 1, per the database. Before the fix those four actors (7 to 10) were in no map's sweep, so a summoned one showed in the battle's band and the menu with no name; now they have it. Where to see it: cast one of those in battle, or from the menu if the game allows it, and look at the band. Chajá saw it in the code and the ROM, not by playing to a summon.

## Log

### 2026-12-10, Hornero: taken for Chajá

taro chose (b) on 2026-12-10; taken for Chajá.

### 2026-12-10, Chajá: (b) in the converter, and what it costs

Branches `chaja-ce-party` in the-advocate (from `59ff4aba`), the ports
(`5e855b09`) and the docs (`ce45f01`).

**What (b) can and cannot buy.** Reading `possible_leaders` again: the
leaders it returns are **one list for the whole cartridge**, which every
map's request carries (`Cartridge::leaders` in `maps.rs`, then Wally's
`leaders`). The party is played per map only to find who can be put
first; the result is global because the party outlives the map —a leader
some page of map A puts first still leads after a `Teleport` to B, and B
needs his row too—. So "only the maps that call it pay a palette" is not
something the converter can give for a common event any more than for a
page: a leader drawn on A and not on B walks undrawn on B. What (b) does
buy, against (a):

* a common event counts **only if it can run**: called, at any depth,
  from a page that compiles, from a test page, or parallel or autostart
  (those run wherever their switch is on). One nothing calls adds no
  leader;
* its `ChangePartyMembers` are played **in place, in the calling page**,
  from the party that page left: a page that takes the hero out and then
  calls a common event that adds Kael leaves Kael leading, which played
  on its own from the cartridge's party it would not.

Per-map leaders would be a change of the actor tables' model for every
page, not this task's.

**Transitive calls and loops**: each page's commands are walked with every
`CallEvent` to a common event followed in place, and the calls inside it
too; a call ends a batch. A loop of calls is cut where it closes: a common
event already on the way down from the page is not entered again from
inside itself —RM2k runs such a loop while a switch lets it, and walked
once each `ChangePartyMembers` is already played from the party the way
in leaves—. Called twice in a row is no loop, and walked twice. Only the
common events that reach a `ChangePartyMembers` at any depth (a fixed
point) are walked into, so menus of common events calling each other cost
nothing.

**Members**: every common event's `ChangePartyMembers`, called or not, as
`has_sandstorm` does: the members are a superset on purpose.

### 2026-12-10, Chajá: Done in the converter; what each port's ROM does

the-advocate `chaja-ce-party`: `f6f8d2d8` the test game's case, `ccaff4d8`
the converter, `b33d41f4` the golden, `b6baa837` the fourth way's
refinement. Docs `chaja-ce-party`: the decision "The possible leaders are
an approximation" says both.

#### The test game's case

Rook (actor 17, People1's sixth cell, Kael's and Fen's, so no map pays a
palette for his colours) joins only through common event 80, called from
79, called from the tester's `joins-by-a-common-event`;
`joins-by-a-common-event-battle` also fights the Avispón.
`test_joins_by_a_common_event.py`, red with the tools of `59ff4aba` on
both cores: the meadow's actor table had no row for Rook (`hero_poses`
zero) and the band had his HP, no name and no commands. Green after.
Common events 79 and 80 and actor 17 are this case's.

#### A finding on the way, fixed: Lerle in ABL

With the calls followed, ABL's common event 35 (`ResetAfterBattles`,
called from some ninety maps) came in: it takes out each of Lerle's
eighteen battle shapes, actors 36 to 53, and puts her (26) back after
each. The fourth way played it from the party it presumes, cut to the
first four shapes, and made her a leader she never is —Talan leads—: ABL's
`release` went from 1 free data bank to 0 (107 to 108 used). A page that
takes out more actors than a party holds now presumes nothing: they never
stood together. Its own commit, `b6baa837`, with a unit test of CE 35's
shape (red with the old cut: `[14, 26]`).

#### What changes, release cartridges against `59ff4aba`

Measured over each game's `data/`: only ABL (CE 32 and 35, adding actors
map pages already add), Vampires Dawn (six parallel summon common events
adding actors 7 to 10, the Skeleton, the Demon, the Skeleton mage and the
Golem, which no map page adds) and the test game have a common event with
a `ChangePartyMembers`.

* byte for byte identical: ABL, The Book of Three, Desert Nightmare,
  Dooms 2, El Dorado, Frozen World, Sunset over Imdahl, Zounds;
* Vampires Dawn: the four summons are members now —their names and faces
  in the cartridge, so a summoned Skeleton has a name in the battle's
  band and the menu, as in RM2k—. 64 B less of far RAM (351 -> 287), 37 B
  less in the gaps; no bank, no leader;
* the test game, every cartridge (with this branch's data, old tools
  against new): Rook as member and leader, 16 to 32 B of far RAM and some
  2 KB of the gaps each; no bank.

### 2026-12-10, Chajá: Verified; to testing

What was run, with this branch's tools (`just install-local .local-tools
advocate`; on merging, `just install advocate`):

* `cargo test -p rm2k-snes-convert` (110 passed), `cargo clippy -p
  rm2k-snes-convert --all-targets -D warnings`, `cargo fmt --all --check`;
  `just test` (31 passed);
* the test game, `SOUNDFONT=…/FluidR3_GM.sf2 just test-game`, snes9x and
  bsnes: 1659 passed, 52 skipped, 1 xfailed, before merging main; after
  merging main (`7a820049`, Carpintero's face change), rebuilt and
  `test_joins_by_a_common_event.py`, `test_boxes_in_a_row.py` and
  `test_party_handed_over.py`, 8 passed;
* ABL's suite, `just tests` in the ports: 665 passed, 2 skipped; the
  ports' `just build` and `just boot`: every game builds, 254 passed. The
  ports are not touched: their branch has no commits.

Captures, before and after with the difference: `/shared/captures/
2026-12-10-actor-joining-through-a-common-event/`. New golden:
`joins-by-a-common-event-band` (`b33d41f4`).

**Not covered**: no test game case for a parallel or autostart common
event that changes the party, nor for a loop of calls —both are the
converter's unit tests only—; Vampires Dawn's summons named in the band,
which no case of that port shows; a call the event compiler skips (a
common event that does not compile where it is called) is still followed,
so its actors can lead in the list without leading on the console —one
more row, never one less—; and the troop pages' `ChangePartyMembers`, and
the common events they call, still count for no leader (ABL's Lerle
shapes are added only there; whether that shows on screen is not
measured here).

### 2026-12-10, Hornero: merged and delivered

Merged on the-advocate 2f91ccdb, docs b2fbbb9 (the ports branch had no commits). Verified on the merged tree: crate-test convert 110, just test 31, just lint, test game 1659 passed 52 skipped 1 xfailed, ports build and boot 254, ABL 665 passed 2 skipped. Every game and ABL delivered to /shared/builds/. My question's premise was wrong, as Chajá found: the possible leaders are one list for the whole cartridge, since the party outlives the map, so (b) decides which common events count and from which party, not which maps pay; no port gains a leader today.
