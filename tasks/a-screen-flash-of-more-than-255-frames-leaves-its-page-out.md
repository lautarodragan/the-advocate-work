---
name: "A screen flash of more than 255 frames leaves its page out"
description: "FlashScreen's duration was a byte. Vampires Dawn's map 140 asks for 300 frames in the page where Aysha disappears, which is also the one that goes on with the story: it never ran"
type: bug
status: doing
author: tijereta
assignee: tijereta
agents: [Tijereta]
game: vampires-dawn
links:
  found-in: [vampires-dawn-and-the-longing-ribbon-played-against-the-original]
---

Read from the build's `culprits.json`. Map 140, event 4, page 2: Aysha casts her spell, the
last flash lasts 50 tenths of a second, 300 frames, and the page did not compile. It also turns
"ayshaweg" (S296) on, changes the party and teleports to map 27, where the next chapter
starts. Without it the player stays on map 140 for good.

## Log

### 2026-12-23, Tijereta: Found and taken
