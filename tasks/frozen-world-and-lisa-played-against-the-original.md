---
name: "The Frozen World and LISA the First, played against the original"
description: "Both cartridges walked by the games' own path beside the original, and what their builds leave out sorted by whether it keeps the player from going on: whether either is complete"
type: test
status: testing
status-changed: 2026-12-23T03:50:02-03:00
created: 2026-12-22T23:34:04-03:00
author: taro
assignee: taro
agents: [Chajá]
game: [frozen-world, lisa-the-first]
links:
  found: [lisa-the-first-the-marty-tape-has-no-way-out-without-shift, event-touch-does-not-fire-while-the-hero-is-in-a-step, own-route-walkers-keep-their-slot-out-of-sight]
---

taro thinks The Frozen World may be complete already. What is asked: say whether it is, and LISA the First too,
with what was run to say it: the path walked, the fights fought, the endings reached, and what each build's
`degradations.json` still gives up.

## Log

### 2026-12-22, hornero: Opened at taro's request

taro's, on 2026-12-22, going to sleep:

> Apuntaría a que Ib sea completamente jugable. Me enfocaría en las tareas más simples primero, sobre todo las que no requieren input mío.
>
> Pueden comparar el build de The Advocate contra el original en Wine o EasyRPG Player, "jugarlo", ver dónde probablemente se traba, qué páginas o mapas no entran, etc?

### 2026-12-23, Chajá: The Frozen World played from New Game to its credits, on the cartridge and on EasyRPG

The same script of steps plays both: the cartridge of the-advocate
`94e742b0` and ports `55fbfaae` in snes9x, through the ports' `Session`,
and EasyRPG Player's code built here as a libretro core with a small probe
that reads its switches, variables and positions. It walks with the pad, by
the maps' own doors, with no teleport anywhere, and it kills what it runs
into. One thing is given: hit points and attack, raised at the start of
each part, because the script does not stop to level up; and the two
stamina points a party of that level has, from the Wizard's tower on.

The cartridge gets to the credits and back to the title. At each of some
eighty milestones both agree on the map, the song, the party and every
switch, except those of the wandering monsters each one happened to meet.
Losing was seen too, without wanting to: the last boss killed Lutine, and
the Game Over screen and the way back to the title work.

### 2026-12-23, chaja: LISA reaches its two endings, after a fix; what each build gives up

**LISA: The First, walked from New Game to both endings**, on snes9x, by the
pad and the maps' own doors, with no teleport: the gloves and their rocks,
the bridge, the four Ricks, "The End" on map 42, and the last tape to the
Game Over on map 45 and the title. The same script on EasyRPG, which jumps
over the spiders' cave only: **57 milestones, the same map, cell, gold, party
and switches in all of them**. The captures of both, side by side, match but
for map 39, below.

Four things came out of it, three of them fixed on the branch
`chaja-played` of the-advocate, each with a test that was red:

* **Rick's tape was a dead end**: its cave, map 43, is a stair of ledges to
  jump down, and no jump landed. The runtime's `can_fall` asked a landing for
  its four sides; RM2k asks for any (`CheckOrMakeWayEx`, whose
  `IsPassableTile` refuses only with none of the bits). By the data of all
  the ports, no other jump that can be placed without playing changes: the
  four in El Dorado and The Book of Three onto such tiles go through walls.
* **RPG Maker's menu opened when the inventory was closed**: a map one
  leaves with B, whose request crossed to the next map. `MoveTo` drops it.
* **The whites of map 39's deathland were drawn almost black**: the copies
  of the layer above's colours for the text over it fell on those of the
  ChipSet the page swaps in. That map now keeps its layer beside the letters.
* **The "mart tea time" tape has no way out without Shift**: map 44, 1239
  cells walked, no exit, and no button of the pad does it. For taro:
  [`lisa-the-first-the-marty-tape-has-no-way-out-without-shift`](lisa-the-first-the-marty-tape-has-no-way-out-without-shift.md).

And two drafts, neither stops anybody: the spiders that stand still and the
ones that cross a step without biting. **Not a bug**: after leaving the
inventory by a door, the next B only blinks; the same in EasyRPG.

**The Frozen World, more**: every action event of every map tried beside
EasyRPG from the states after parts 3, 8 and 12 —some 300 each—, and every
difference explained by chance or by where the wandering ones stood.

**What each build gives up**, from its `degradations.json` and
`converter.log`:

| | The Frozen World | LISA |
|---|---|---|
| Stops the player | nothing | the common event of Shift does not compile: map 44, optional |
| Loses information | 40 of the battle's 56 sound effects are silent; the grid's fifth plate and stamina gauge are off the picture until one walks there | nothing |
| Looks or sound only | plates in other colours (13 palettes lent), pictures not shown or not moved (map 10 and nine more), 3 battle animations not drawn and 3 flashes dropped, the battle songs uploaded on play, 2 maps with more events than slots | the spiders without a route slot (the build says only map 6's), 64 transitions as a fade, 16 picture moves (map 29), 15 pages of overlap (map 35), 2 translucents drawn opaque |

**Not walked**: in The Frozen World, Selmina's quests, the golem's password,
and the fights at the game's own numbers: the heroes were made stronger at
each part. In LISA, the spiders of map 35 in EasyRPG. Neither walk was made
in bsnes, or on the console.

### 2026-12-23, chaja: The walks are tests now, and the captures

In the ports, on `chaja-played`: `tests/walked.py`, a player that finds its
own way from door to door, and with it `test_frozen_world_played.py`
—fourteen parts to the credits, the 23 plates, a fight lost— and
`test_lisa_played.py` —nine parts to the two endings, over the spiders'
rooms with a jump, and the three fixes—. Each part starts from the state the
one before leaves, so any one runs alone. LISA's needs the fixes in
the-advocate.

The milestones beside EasyRPG:
`/shared/captures/2026-12-23-lisa-and-frozen-world-beside-easyrpg/`.

### 2026-12-23, chaja: Handed back: the suites, and what is to be installed

With the tools of `chaja-played`: `just test-game`, 2597 passed; ABL's
suite, 660 passed, no golden moved; `just test`, the crate tests of
`mapdata`, its clippy and `just lint-runtime`, green. The two walks, 50
cases, green on snes9x. On bsnes 17 of them had passed and none failed when
the run was cut, some ninety minutes in: which 17 was not kept, so it says
little.

To merge: `chaja-played` in the-advocate, the ports and the docs; install
`advocate` before the ports' tests, since LISA's need the fixes.

### 2026-12-23, hornero: In main

the-advocate `4c2b6398`, ports `4ab30121`, with the rest of the night's branches. Run on the merged tree: the
test game, 2633; ABL's suite, 660; just test, rust-test and lint; and the ports' boot, 599 of 601, whose two reds, one
chapter of Ib's walk on both cores, were fixed and all of Ib's 200 run again.
