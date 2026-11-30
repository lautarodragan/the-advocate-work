---
name: "An actor who joins only through a common event is left out"
description: "The converter sweeps the maps' pages for ChangePartyMembers to know who can be in the party and who can lead, and not the common events': an actor only a common event adds has no name in the battle's band and walks undrawn when it leads"
type: bug
status: draft
assignee: taro
agents: [chaja]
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
