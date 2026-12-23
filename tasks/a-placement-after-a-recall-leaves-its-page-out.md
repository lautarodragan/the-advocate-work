---
name: "A ChangeEventLocation after a RecallToLocation leaves its page out"
description: "The compiler does not know the map after a recall, and gave the whole page up. The Longing Ribbon's coffee dream, map 106, has its only exit in one, and nobody leaves it"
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

Read from the build's `culprits.json`, and then seen on the ROM. Map 106 is entered
from the menu, by using the coffee beans, and it closes the menu. Its exit is
the strip at its left edge: event 6 recalls where the menu was opened and, if the
kitchen's barrel had been pushed, puts it back where it was. The placement did not
compile and took the page with it, so there was nothing on that cell.

`MoveEvent` and `FlashSprite` in the same place were already skipped with a warning.
The placement is now too, as `placement-skipped`. What stays lost is the
placement: coming back to the kitchen from the dream, a barrel that had been
pushed is where the map puts it.


## Log

### 2026-12-23, Tijereta: Found, reproduced and taken

### 2026-12-23, Tijereta: The placement is skipped and the page stays

the-advocate `8a711972`. Before, on the ROM: she stays on map 106 whatever she does. After: the
strip takes her back to the kitchen, map 4, and the menu is hers again
(`test_longing_ribbon_story.py`, red before and green after on both cores).

### 2026-12-23, Tijereta: Handed over

the-advocate `tijereta-played`, last commit `66a1232e`, with `origin/main` at `e8129a4b` merged in. The
whole test game, on both cores: 13 audio cases red, by the SoundFont I had given it, and green in a
second run of the audio and save cases with the one CI uses; the rest green in the first.
`just test` and `just lint`, and `test_longing_ribbon_story.py` in the ports. ABL's suite was not run.
