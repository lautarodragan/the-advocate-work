---
name: "ChangeClass and ChangeBattleCommands do not compile"
description: "RPG Maker 2003's two commands that change an actor's class and battle commands: Alter Aila runs 283 and 108 of them, from map 1's start page and eleven common events, and every page with one is left out"
type: feature
game: alter-aila
status: doing
author: calandria
assignee: mulita
agents: [Mulita]
links:
  found-in: [alter-aila-what-it-takes-to-port]
  relates: [a-2003-actor-s-command-window-is-the-2000-one]
---

Seen by Calandria on 2026-12-15, measuring Alter Aila
([`alter-aila-what-it-takes-to-port`](alter-aila-what-it-takes-to-port.md)),
with the-advocate `dc2d6352` plus `8b76e509` of the branch
`calandria-alter-aila`, and the ports `814eebb4`.

**What happens**: `ChangeClass` (1008) and `ChangeBattleCommands` (1009)
are not in the compiler's `codes.rs` list of what compiles, so a page with
one is left out whole. Zounds never used them.

**In Alter Aila a class is a weapon**: 90 classes named per colour and
gun —"Rifle", "Machine Gun", "EX Shotgun"…—, each with its battle
commands. Common events 79–87, "<colour> Weapon Check", look at what the
actor has equipped and run `ChangeClass` (249 of the 283 uses) and
`ChangeBattleCommands` (94 of the 108; the other 14 in common events 29
and 30, "… Change Commands"); the other 34 `ChangeClass` are on maps,
twelve of them in map 1's start page. In `culprits.json` they keep 11
common events and 12 map pages out, the start page among them
([`alter-aila-the-start-page-does-not-compile`](alter-aila-the-start-page-does-not-compile.md)).
What a class changes —its parameter curves, its commands— reaches the
battle, so how far these go depends on
[`a-2003-actor-s-command-window-is-the-2000-one`](a-2003-actor-s-command-window-is-the-2000-one.md).

**To reproduce**: build the survey's project and read `culprits.json`.

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: counted in Alter Aila with its pages and cases, what RPG_RT does and the console does not, the fix doing what RPG_RT does; engine-wide, whether or not Alter Aila is ported.

### 2026-12-15, hornero: Taken by Mulita

Taken by Mulita, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.
