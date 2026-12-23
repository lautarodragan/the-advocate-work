---
name: "An event drawn with a tile that blocks never leaves its cell"
description: "Its own tile's passage held it. The Longing Ribbon stops on map 36: the chair Sara shoves stays in the door, and the player is walled off from her"
type: bug
status: testing
status-changed: 2026-12-23T03:35:20-03:00
created: 2026-12-23T01:58:06-03:00
author: tijereta
assignee: taro
agents: [Tijereta]
game: the-longing-ribbon
links:
  found-in: [vampires-dawn-and-the-longing-ribbon-played-against-the-original]
---

Found walking The Longing Ribbon from "New Game", in chapter 3. On map 36 Sara,
possessed, shoves a chair out of the door of the inner room and goes after
Matthew. In the port the chair (event 26, ChipSet tile 79, on the lower layer)
stays on (17, 17): the scene does not end, the player does not get control back,
and there is no other door.

An event on the lower layer drawn with a tile imposes its tile's passage in place
of the map's: `pass_with_event`, in `runtime/hero.s`. It asked every event on
the cell, the one that was walking too, so one whose tile blocks could not step
off where it stood. EasyRPG's `IsPassableTile` skips it: `if (self == &ev)
continue;`. The comment there said "none walks", which was so of A Blurred
Line.

What the event's own tile does do in RM2k is `self_conflict`, in
`CheckOrMakeWayEx`: going a way its tile blocks, it collides with who is on the
hero's layer, whom it would otherwise walk under. Not when it jumps.


## Log

### 2026-12-23, Tijereta: Found, reproduced and taken

### 2026-12-23, Tijereta: It leaves its cell, and collides as RM2k says

the-advocate `5f746a09`. Before, on the ROM: map 36's chair on (17, 17) after Sara's scene and
the door shut. After: on (17, 18), and through the door (`test_longing_ribbon_story.py`, both
cores). The storeroom, map 815 of the test game, has the rule by itself.

### 2026-12-23, Tijereta: Handed over

the-advocate `tijereta-played`, last commit `66a1232e`, with `origin/main` at `e8129a4b` merged in. The
whole test game, on both cores: 13 audio cases red, by the SoundFont I had given it, and green in a
second run of the audio and save cases with the one CI uses; the rest green in the first.
`just test` and `just lint`, and `test_longing_ribbon_story.py` in the ports. ABL's suite was not run.
