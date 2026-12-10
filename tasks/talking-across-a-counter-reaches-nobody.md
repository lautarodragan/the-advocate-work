---
name: "Talking across a counter reaches nobody"
description: "RM2k lets the action key reach an event up to three counter tiles away —the innkeeper behind the bar—; the runtime only asks the cell in front, so in Vampires Dawn's inn at Klennar Valnar cannot talk to Aysha"
type: bug
game: vampires-dawn
status: doing
assignee: mulita
author: hornero
agents: [Hornero, Mulita]
---

taro, on 2026-12-09, playing Vampires Dawn in the build of the-advocate
83a9a55b and the ports b6b5ee71, left three pictures in
`/shared/bug-reports-etc/vampires-dawn/klennar-inn-counter-tileset-setting/`:
`rpgmaker-game.png`, RM2k with Valnar below the inn's bar at Klennar
talking to Aysha, who stands behind it ("Valnar: Aysha ..."); `snes.png`,
ours in the same place, with no message; and `rpgmaker-tileset.png`, the
editor's Database, Tilesets, Upper Layer, with its **Counter** button: the
bar's tiles carry that flag.

RM2k's rule, from `Game_Player::CheckActionEvent` in EasyRPG's
`src/game_player.cpp`: after the cell in front, while no action event
answered and that cell's **upper-layer** tile is a counter
(`Game_Map::IsCounter`, the flag `Passable::Counter`, `0x40`, of the
tileset's upper passages, through the map's tile substitutions), the search
steps one more cell in the same direction, **at most three times**, asking
only for `action` pages.

The runtime does not do it: `runtime/action_key.s` in the-advocate says so
at its top —"What is not here yet is the loop of up to three counters"—
since a4fd1514. Nothing in the converter carries the counter flag yet.

What to do: carry the counter flag of each upper tile to the console, and
the loop in the action key, with a case in the test game —a counter of one
and of three tiles, and one of four that does not reach—. It changes what
is seen towards RM2k with nothing to choose.

## Log

### 2026-12-09, Hornero: opened

taro reported it with the pictures in /shared/bug-reports-etc/vampires-dawn/klennar-inn-counter-tileset-setting/. RM2k's counter loop, which the action key never had; against what RM2k does, with nothing to choose, so todo without asking.

### 2026-12-09, Hornero: taken for Mulita

taro asked for it on 2026-12-09; taken for Mulita.
