---
name: "A screen flash of more than 255 frames leaves its page out"
description: "FlashScreen's duration was a byte. Vampires Dawn's map 140 asks for 300 frames in the page where Aysha disappears, which is also the one that goes on with the story: it never ran"
type: bug
status: testing
status-changed: 2026-12-23T06:45:36-03:00
created: 2026-12-23T02:27:07-03:00
author: tijereta
assignee: taro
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

### 2026-12-23, Tijereta: The flash is a word long, and so is its wait

the-advocate `tijereta-vampires`, `fde33075`. Nothing is clamped: the frames are two bytes in the
bytecode, in the flash's counter and in the wait.

* **Before, on Vampires Dawn's cartridge**: on map 140 she stays on her knees after the spell and
  nothing more happens, on both cores. **After**: the flash, S296 on, map 27, and its tenth chapter
  leads on to 94 (`test_aysha_s_end_leads_back_to_the_castle` in the ports).
* In the test game, `lightning-long`, on both cores.

### 2026-12-23, Tijereta: Handed over

the-advocate `tijereta-vampires`, on top of `hornero-night`: 13 bytes of FAR2, 13 of FAR3, 77 of FAR4, 10
of far RAM and one of low RAM, and 16 less of CODE. The debug cartridge of Vampires Dawn links with
831 bytes of bank 0 and 849 of bank 1.
