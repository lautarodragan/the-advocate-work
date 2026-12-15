---
name: "ChangeClass and ChangeBattleCommands do not compile"
description: "RPG Maker 2003's two commands that change an actor's class and battle commands: Alter Aila runs 283 and 108 of them, from map 1's start page and the nine \"Weapon Check\" common events, and every page with one is left out"
type: feature
game: alter-aila
status: draft
author: calandria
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
actor has equipped and run `ChangeClass` (283 uses in all, 249 of them in
common events) and `ChangeBattleCommands` (108, all there); map 1's start page
runs twelve more `ChangeClass`. In `culprits.json` they keep 9 common
events and 12 map pages out, the start page among them
([`alter-aila-the-start-page-does-not-compile`](alter-aila-the-start-page-does-not-compile.md)).
What a class changes —its parameter curves, its commands— reaches the
battle, so how far these go depends on
[`a-2003-actor-s-command-window-is-the-2000-one`](a-2003-actor-s-command-window-is-the-2000-one.md).

**To reproduce**: build the survey's project and read `culprits.json`.
