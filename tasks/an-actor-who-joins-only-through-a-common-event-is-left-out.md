---
name: "An actor who joins only through a common event is left out"
description: "The converter sweeps the maps' pages for ChangePartyMembers to know who can be in the party and who can lead, and not the common events': an actor only a common event adds has no name in the battle's band and walks undrawn when it leads"
type: bug
status: doing
assignee: chaja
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

## Log

### 2026-12-10, Hornero: taken for Chajá

taro chose (b) on 2026-12-10; taken for Chajá.
