---
name: "Vampires Dawn and The Longing Ribbon, played against the original"
description: "Both cartridges walked by the games' own path beside the original, and what their builds leave out sorted by whether it keeps the player from going on"
type: test
status: doing
author: taro
assignee: tijereta
agents: [Tijereta]
game: [vampires-dawn, the-longing-ribbon]
links:
  found: [an-event-drawn-with-a-tile-that-blocks-never-leaves-its-cell, a-placement-after-a-recall-leaves-its-page-out, a-forced-route-is-lost-when-the-walkers-hold-every-slot, who-goes-through-walls-loses-it-with-its-route-slot, a-screen-flash-of-more-than-255-frames-leaves-its-page-out, a-page-that-asks-for-the-battle-counts-is-left-out, the-longing-ribbon-the-end-has-no-credits]
---

Both are long: the main path first, by its scenes, and the places where one can get stuck; what the builds'
`degradations.json` gives up, sorted by whether it keeps the player from going on. What was not walked is said.

## Log

### 2026-12-22, hornero: Opened at taro's request

taro's, on 2026-12-22, going to sleep:

> Apuntaría a que Ib sea completamente jugable. Me enfocaría en las tareas más simples primero, sobre todo las que no requieren input mío.
>
> Pueden comparar el build de The Advocate contra el original en Wine o EasyRPG Player, "jugarlo", ver dónde probablemente se traba, qué páginas o mapas no entran, etc?

### 2026-12-23, Tijereta: The Longing Ribbon walked to its end

With the tools of the-advocate `66a1232e`, on snes9x, by a script that goes to every event it can
reach. **Its statistics are raised and the monsters have 8 HP**, so nothing here says whether the
battles are fair, only that they start, end and lead on.

* **Walked**: chapters 1 to 3; chapter 4 to the first floor (37), the suite and the gates; the
  vault, 33, whose clock of 180 s was beaten by the boat, its boss and the door, to 65; Luke's
  room, 21, 20, 42, 76, 9, 66, 77 and the eight rooms of hell to the bad end; the last dungeon, 81,
  80, 83, 84, 85 with its three doors and both tapes, 89 to 93 with the maze, 108, 94, 95, 98, 99,
  the escape through 44, the end on 40, and the title with a new game after it.
* **By jumps**: 37 to the vault and to 81, both by the game's own chapter map, 102; and the state
  went from one build to the next by hand twice.
* **Not walked**: how the story goes from 37 to the models (54) with its own events, and Rage and
  the upgrades with real numbers.
* **Where it stopped**: five places, all fixed: 106, 36, 77, and two on 31 —the chest, and the
  way out over the dead bats, which has a case in the test game and none in the ports—. What is lost and seen: the credits
  after the end, `the-longing-ribbon-the-end-has-no-credits`.
