---
name: "Vampires Dawn and The Longing Ribbon, played against the original"
description: "Both cartridges walked by the games' own path beside the original, and what their builds leave out sorted by whether it keeps the player from going on"
type: test
status: testing
status-changed: 2026-12-23T07:16:08-03:00
created: 2026-12-22T23:34:04-03:00
author: taro
assignee: taro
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

### 2026-12-23, Tijereta: The models walked, and no way into them in the game's data

Entered by a jump to 54 (46, 23), the models go through whole by their own transfers: 54, 59, 61,
55, 56, 58, 57, 62, 63, the chapter map 102 and the vault, 33. So the vault's entry is no longer by
a jump.

**What leads from 37 to 54 is not in the game's pages, as far as they were read**: the only
transfer to 54 from outside the models is in the first page of map 20's event 13, whose second page
has no condition either and so always wins, and what calls that event by number asks for page 2.
Chapter 6 (`Actual Chapter` = 6) is set on map 63 alone, past the models. It would stop the original
the same way; **read in the data, not seen in EasyRPG**.

### 2026-12-23, Tijereta: Vampires Dawn: its hinges and its four ends

On snes9x, with the tools of `tijereta-vampires`. **Hinges, not a walk**: each scene is entered by a
teleport with its own switch on, and played by its own pages from there.

* **Played**: the twelve chapters the black room (27) tells, each to its next map; Aysha's end, 140
  to 27 to 94; the game's own menu; the book of 231, four ways; Asgar's floors —the eight pages of
  event 12 of the room—; the last scenes after each last battle, 241, 244, 456 and 250, each
  through 27 and the credits to 70; 247, 248, 249 and 250, and 457, 455 and 456, by themselves.
* **Not walked**: everything between those —the world, the dungeons, the errands— and every battle,
  the four last ones too: what was entered is the scene after them.
* **Where it stopped**: three places, all fixed: 140, the book of 231 and the credits. And the
  game's own menu did not open.
* **By reading the build**: nothing else left out of it stops the story that was seen; an event of
  the world map that goes to 402 or 403, which are not in the cartridge, stays out
  (`vampires-dawn-maps-that-dont-fit-in-vram`).

### 2026-12-23, Tijereta: Vampires Dawn: what turns each chapter on, and a stretch walked

* **Each chapter's own trigger**, the event that turns its switch on, played from the cell beside it:
  14, 61 twice, 99, 95, 120, 125, 135, 184 and 219. The ten turn it on, and those that lead
  on do. In 184 and 219 it takes winning a battle, Aysha's and Abraxas', **won with the
  party's and the monster's numbers written in RAM**.
* **Walked from a new game** by the script, on its own transfers: the opening, 3, 4, 6, 7, 8,
  10 —its rope, by hand—, 11, 12, 13, 14, Valnar's end, 27, 16, 17, 15, and about twenty-five maps
  of the castle and its grounds, 24 to 87. It hung nowhere; it wandered there without finding
  what the story wants next.

### 2026-12-23, Tijereta: Both handed over

In `tijereta-vampires`, the-advocate and the ports, on top of `hornero-night`. Whole test game on
both cores, ABL's suite, and the tests of both games in the ports: green; the last merge of the
night, a golden of a battle menu and a line of a test, was checked with that menu's test, `just
lint`, `just test` and `rust-test`.

Not run: the ports' `just boot`. EasyRPG was not run beside the console: what RM2k does was read
from its source and from the games' pages.
