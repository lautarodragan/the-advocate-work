---
name: "Ib, played from start to end"
description: "The cartridge played through as a player does, chapter by chapter to its endings, to find where it gets stuck or shows something that keeps one from going on"
type: test
status: testing
status-changed: 2026-12-23T03:50:41-03:00
created: 2026-12-22T23:34:04-03:00
author: taro
assignee: taro
agents: [Mulita]
game: ib
links:
  relates: [ib-what-the-build-leaves-out]
  found: [ib-the-candle-s-circle-in-the-dark-room-is-black]
---

Nobody has played Ib's port to an ending. What is asked: go through it in the emulator with the harness, by the
game's own path, solving its puzzles as the events ask, and list every place where the player cannot go on,
crashes, or lacks what they need to see to solve something. How far it got, and by which path, is part of the
answer, and so is what was not walked.

## Log

### 2026-12-22, hornero: Opened at taro's request

taro's, on 2026-12-22, going to sleep:

> Apuntaría a que Ib sea completamente jugable. Me enfocaría en las tareas más simples primero, sobre todo las que no requieren input mío.
>
> Pueden comparar el build de The Advocate contra el original en Wine o EasyRPG Player, "jugarlo", ver dónde probablemente se traba, qué páginas o mapas no entran, etc?

### 2026-12-23, Mulita: the whole game played, both rounds

Played with the ports' harness, by the events and not by teleport.

**The first round, in one go from reset**, on snes9x and on bsnes: the
gallery, every coloured area, the dolls' room, the storybook, the sketched
stretch and the last room. **Every ending is reached and closes**, back to
the title or on to the second round. Each one starts from the state the
walk leaves, with the switches and counters that ending asks for, which
the tests name.

**The second round**, from map 98's stairs to the black key, the
exhibition behind it and back to the museum. It begins from the first
round's state with one round written in variable 92.

**Fixed on the way, a blocker**: on map 31 the lady in blue held the
player until the petals ran out. A route the event itself gives the player
kept them from walking off; the-advocate's `event_routes.s`, with its case
on the test game's map 800.

**Compared with EasyRPG Player**: map 122, whose lit circle is black on
the console. It is
[`ib-the-candle-s-circle-in-the-dark-room-is-black`](ib-the-candle-s-circle-in-the-dark-room-is-black.md);
the room is still crossed.

**Left to Huron**, who had them already: the black endings and credits,
the portraits of common events, the rose in the corner, the wrong colours
under a face over a big picture.

**The rooms off the walk**: the three of map 18's die (17, 19, 52) and the
four of the dolls' door (58, 67, 105, 106), each asked for by its seed and
each left again; being out of time with the dolls, and the way back from
it (74); the museum's other wing (6, 7), and maps 80, 100 and 103.

**The tests** are `test_ib_played.py`, `test_ib_endings.py`,
`test_ib_second_round.py`, `test_ib_side_rooms.py` and
`test_ib_save_and_game_over.py`, in the ports: a chapter a test, each from
the state the one before leaves, on both cores.

### 2026-12-23, Mulita: to testing

Run with the branch's tools, one at a time, all green: the-advocate's
`just test`, `just test-game` and `just lint`; ABL's `just tests`; and the
ports' `just boot`, which builds every game and includes all of Ib's walk.

**Branches**, all `mulita-ib-played` and with `main` merged: the-advocate
(`1e0f7297`), the ports (`566101ea`) and the book (`1b43c73`).
**When merging, `just install advocate`**: the fix is in `runtime/`.

### 2026-12-23, hornero: In main

the-advocate `4c2b6398`, ports `4ab30121`, with the rest of the night's branches. Run on the merged tree: the
test game, 2633; ABL's suite, 660; just test, rust-test and lint; and the ports' boot, 599 of 601, whose two reds, one
chapter of Ib's walk on both cores, were fixed and all of Ib's 200 run again.
