---
name: "A MovePicture does not move a picture fixed to the map"
description: "The compiler drops the place a MovePicture asks for if the picture goes with the map, after EasyRPG's rule for old RM2k; taro's EasyRPG moves Desert Nightmare's, and four games ask for such moves 39 times: the original runtime has to say"
type: bug
status: testing
status-changed: 2026-12-19T01:40:07-03:00
created: 2026-12-18T22:45:19-03:00
assignee: taro
author: hornero
agents: [Hornero, Tijereta]
links:
  blocks: [desert-nightmare-the-shadow-at-the-warehouse-window-does-not-walk]
  relates: [the-way-the-mist-on-maps-36-to-38-is-fixed-to-the-map]
---

Found on 2026-12-18 from taro's report on
[`desert-nightmare-the-shadow-at-the-warehouse-window-does-not-walk`](desert-nightmare-the-shadow-at-the-warehouse-window-does-not-walk.md).

**What we do**: `compile_picture` in `rm2k-snes/events/src/compile.rs` compiles
such a move with its tone and transparency, and without its place ("One that
goes with the map stays where it is, as in RM2k 2000"), since 2026-10-16. The
book says the same in "What pictures as sprites do not model".

**Where it comes from**: easyrpg-player, `Game_Pictures::Picture::Move`:
`ignore_position = Player::IsLegacy() && data.fixed_to_map`. Legacy is RM2k
before 1.50. Nobody compared it with an original runtime, as far as the tasks
and the book say.

**Why it is in doubt**: the games ask for it. A picture shown with the map and
then moved elsewhere by its page, counted over each port's `data/` in the order
the commands are written:

| game | moves | maps |
|---|--:|---|
| Desert Nightmare | 7 | 21, 82, 95 |
| Sunset Over Imdahl | 15 | 12, 13, 14, 15, 58 |
| The Way | 15 | 36, 37, 38 |
| The Longing Ribbon | 2 | 53, 85 |
| the other nine | 0 | |

The `RPG_RT.exe` those four ship has three logos and no version, which
EasyRPG takes for the old RM2k. And yet Desert Nightmare's shadow **moves in
the EasyRPG taro played** on 2026-12-18, where by that rule it would not; and
its author drew a wall with a hole for it to walk behind, which only makes
sense if they saw it walk.

## What to do

1. **Ask the original**: each game's own `RPG_RT.exe` under Wine, and not only
   the 2015 one: does the picture move? Desert Nightmare's map 21, and one of
   the others.
2. If it does, such a move takes its place, in the map's pixels. What is drawn
   into the map and would now have to move —The Way's mist, Sunset's— is looked
   at one by one, and not changed blindly.
3. If it does not in some versions, each game goes by its own runtime.

## Log

### 2026-12-18, tijereta: the original moves it, by a rule of its own

Run under Wine with the `RPG_RT.exe` Desert Nightmare ships —a copy of the
game whose party starts on map 21—, and then with the 2015 one: **the shadow
walks in both**.

![The window of map 21: above, the game's own RPG_RT.exe; below, the 2015 one](images/a-movepicture-does-not-move-a-picture-fixed-to-the-map/rpg-rt-under-wine.png)

Then a probe: a map that scrolls (102) with one event of mine, whose pictures
are magenta squares that show, move and wait while the camera pans, and their
places read off the captures. The shipped runtimes —Desert Nightmare's, which
is The Longing Ribbon's byte for byte; The Way's; Sunset's; El Dorado's for the
first half of the probe— answer the same, and the 2015 one something else.
RM2k's x, every move to x = 200, 150 or 100 after a show at 100:

| what | shipped | 2015 |
|---|--:|--:|
| shown at 100, moved to 200 | 200 | 200 |
| then to 150 | **250** | 150 |
| then to 150 again | **300** | 150 |
| shown at 100, the camera 48 further, moved to 200 | **152** | 200 |
| then to 200 again | **252** | 200 |
| moved to 200 in 2 s and, 1 s in, to 200 again | **300** | — |
| moved to 200 in 2 s and, 1 s in, to 100 | **200** | — |
| shown at 100 and not fixed, the same moves | to its place | to its place |

So:

* **The old runtime**: each move adds *its place minus the place of the
  `ShowPicture`* to where the picture was going. It goes with the map all the
  time, also while it moves. The y, the same.
* **The 2015 one**: to its place on the screen when the move runs, and from
  there with the map, as EasyRPG does outside `IsLegacy`.
* **EasyRPG's `ignore_position` for the old one is wrong**: it does move. Both
  agree on the one thing the games rely on, a first move with the camera where
  it was at the show.

The four games that ask for it ship the old one.

### 2026-12-18, Tijereta: the move, compiled; the games one by one

The move's place goes into the bytecode as it is, and the console works out the
rest: `pic_move_with_map` in `runtime/picture_far.s`, with the place of the
`ShowPicture` and where the picture was going kept per slot. No opcode: 0x6E was
not used. The test game's `test_moves_with_the_map.py` holds it, on both cores.

The moves of the table, looked at one by one:

| game | what its moves do | today |
|---|---|---|
| Desert Nightmare 21 | the shadow | **walks** |
| Desert Nightmare 82 | the flashlight, 320x256, goes up 64 in 1.2 s under an opaque blocker | a big picture: not this rule, unchanged |
| Desert Nightmare 95 | four pieces of the dream slide down and off under another | the same |
| Sunset 12 to 15 | shadows and lights fade to nothing in 1.5 s as the page leaves the map, going up or down up to 192 pixels meanwhile | drawn into the map: they neither fade nor move. Unchanged |
| Sunset 58 | two clouds at 200 % cross the map in a minute | left out, "it is zoomed". Unchanged |
| The Way 36 to 38 | the mist slides left as it grows | not drawn; its own task, whose question had the wrong premise: told there |
| The Longing Ribbon 53, 85 | the key spins and flies off the screen | it rotates, which the console does not show. Unchanged |

So only Desert Nightmare's shadow changes what is seen, and no scene is worse.

### 2026-12-19, hornero: Merged

the-advocate `331d05ac`, ports `c11f4fda`, with the whole verification
green on the merged tree: boot 311, A Blurred Line 660, the test game 2,190. All
thirteen ROMs change, since the move is in the runtime they share. It goes in
the delivery of today.
