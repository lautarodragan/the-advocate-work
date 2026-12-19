---
name: "A MovePicture does not move a picture fixed to the map"
description: "The compiler drops the place a MovePicture asks for if the picture goes with the map, after EasyRPG's rule for old RM2k; taro's EasyRPG moves Desert Nightmare's, and four games ask for such moves 39 times: the original runtime has to say"
type: bug
status: doing
assignee: tijereta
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
