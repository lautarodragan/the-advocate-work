---
name: "An ErasePicture on a map does not reach a common event's big picture"
description: "A map's page that erases a number only a common event shows as a big picture compiles to nothing, since the page only knows its own map's big pictures; in RM2k the number is the whole game's. Read in the code; no game was seen to need it"
type: bug
status: draft
status-changed: 2026-12-18T11:43:17-03:00
created: 2026-12-18T11:43:17-03:00
author: tijereta
agents: [Tijereta]
game: advocate
assignee: hornero
links:
  found-in: [ib-a-big-picture-with-pieces-over-it]
---

Found by Tijereta on 2026-12-18 **by reading**, at the-advocate `2a757517`,
and not reproduced in a ROM.

`compile_picture` in `rm2k-snes/events/src/compile.rs` takes an
`ErasePicture`'s big picture from the registry the page is compiled with. A
common event's has every big one the common events show, so Ib's common event
9 takes down the menu that 8 put up. A map page's has only its own map's: if
the number is one only an automatic or parallel common event shows, the
command compiles to nothing and the picture stays. The same goes for the
backdrop of a screen with pieces.

Counted in the ports' data, pages of a map that erase, without showing it, a
number an automatic or parallel common event shows full screen: Desert
Nightmare's maps 115 and 161, numbers 6 and 7, shown by common event 4.
Whether anything is seen wrong there was not looked at; in the other twelve,
none.

**What to do**: give the maps' pages the common events' big numbers for their
erases, as `other_sets` does for the small ones between bodies.

## Log

### 2026-12-18, hornero: To be reproduced first

Stays a draft: read in the code and not reproduced. First, on Desert Nightmare's maps 115 and 161, whether anything stays on the screen.

### 2026-12-23, Mulita: the same registry says what one left out takes down

Since `mulita-cards` (`aa0461d6`) a `ShowPicture` that is shown takes down what its number had whoever showed it, map or common event: the console asks when it runs. One the converter leaves out takes down the big one of its number by an `OP_PICTURE_ERASE` the compiler writes, from this same registry, so a map's page still does not reach a common event's. Whoever fixes the erase fixes both.
