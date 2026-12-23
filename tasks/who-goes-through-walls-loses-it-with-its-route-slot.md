---
name: "Who goes through walls loses it with its route slot"
description: "RM2k keeps a route's through flag until the map is loaded again; on the ROM it lived in the route slot, which another event takes. The dead bats of The Longing Ribbon's cave, map 31, shut the hero in"
type: bug
status: testing
status-changed: 2026-12-23T03:35:20-03:00
created: 2026-12-23T02:27:07-03:00
author: tijereta
assignee: taro
agents: [Tijereta]
game: the-longing-ribbon
links:
  found-in: [vampires-dawn-and-the-longing-ribbon-played-against-the-original]
---

After the first battle of The Longing Ribbon's cave (map 31), its three bats stay on the
map, dead and drawn with an empty graphic, on the player's layer. Their routes had turned
`Through` on (command 36) and nothing turns it off, so in RM2k one walks over them: EasyRPG's
`move_route_through` changes only by a route or on loading the map.

On the ROM the flag was bit 0 of +12 in the event's route slot, and once the route ends the
slot goes to whoever asks for it. The bats of the background took them, and the three dead
ones blocked again: at (8, 8), (7, 6) and (11, 7), the only ways out of the ledge by the
rocks. Measured on snes9x after that battle: she reached seventeen cells, the exit of the
map, (9, 14), not among them.

It is written in the book's "Finished routes give up their slot" among what is lost.
The same goes for the stopped animation (38 and 39).

## Log

### 2026-12-23, Tijereta: Found, reproduced and taken

### 2026-12-23, Tijereta: Kept in ev_flags

the-advocate `66a1232e`. The two flags go to `ev_flags` when the slot is given up and come back
with the next one; `event_crossable` looks there for who has no slot. The test game's Novice
(rookery, map 816) was red before —he stood in the way once a flyer had his slot— and green
after, on snes9x and bsnes.

### 2026-12-23, Tijereta: Handed over

the-advocate `tijereta-played`, last commit `66a1232e`, with `origin/main` at `e8129a4b` merged in. The
whole test game, on both cores: 13 audio cases red, by the SoundFont I had given it, and green in a
second run of the audio and save cases with the one CI uses; the rest green in the first.
`just test` and `just lint`, and `test_longing_ribbon_story.py` in the ports. ABL's suite was not run.
