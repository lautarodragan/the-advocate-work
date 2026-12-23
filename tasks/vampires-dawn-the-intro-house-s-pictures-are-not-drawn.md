---
name: "Vampires Dawn: the intro house's pictures are not drawn"
description: "On map 27, Introhaus, where the old man tells the story, the converter leaves out thirteen small pictures —Vampire3, vampir1, vampire2, bluttrane, menugesicht and Ende21 to ende28— because the map's sprites already take four palettes and they need five more"
type: bug
game: vampires-dawn
status: draft
status-changed: 2026-12-07T02:27:22-03:00
created: 2026-12-07T02:27:22-03:00
author: calandria
agents: [calandria]
links:
  found-in: [vampires-dawn-portraits-do-not-slide-in]
---

Seen by Calandria on 2026-12-07, in the converter's log of Vampires
Dawn's release build (the-advocate `calandria-portraits`, `343e3535`; the
same line at `ed71788a`):

    map 27: WARNING, the pictures "Vampire3, vampir1, vampire2, bluttrane,
    menugesicht, Ende21, Ende22, ende23, ende24, ende25, ende26, ende27,
    ende28" aren't drawn here: the map uses 4 sprite palettes and the
    battle animation's box one and they need 5 more

Map 27 is `Introhaus`, the house where the old man tells his grandson the
story. Its pictures are small ones, so the portraits' fix —big pictures
sliding on BG1— does not reach them. Not looked at in an emulator: what
the scene shows in their place is not known, nor whether some of them are
meant to be big.

What there is to find out first: which of the thirteen are up at the same
time, and whether the ones that are fit in the palettes left —the map's
people and the battle box are on the same map, but maybe not at once—.
Related: [`a-map-s-small-pictures-go-in-all-or-none`](a-map-s-small-pictures-go-in-all-or-none.md),
which is the same all-or-nothing for tiles.

## Log

### 2026-12-07, Calandria: found

While checking which of the portraits' cases are big pictures: map 27's
are not, and they are left out for palettes.
