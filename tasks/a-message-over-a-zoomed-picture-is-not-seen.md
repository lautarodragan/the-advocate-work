---
name: "A message over a picture that zoomed is not seen"
description: "A big picture whose size a MovePicture changes ends in mode 7, which has no second layer for the message: The Longing Ribbon's 43 paintings lose the title and the painter's name under them"
type: feature
game: the-longing-ribbon
status: todo
status-changed: 2026-12-18T02:06:37-03:00
created: 2026-12-18T00:23:41-03:00
author: tijereta
agents: [Tijereta]
links:
  found-in: [the-longing-ribbon-becomes-a-port]
---

Found by Tijereta on 2026-12-18, at the-advocate `tijereta-ribbon-port`,
where the paintings are seen for the first time (until that branch they
stayed transparent).

**What is seen**: the paintings of the mansion, and "View Random
Painting/Citation" in the game's menu, common event 15, show the painting
growing from 80 % to 100 % in half a second, and then its title and its
painter in a message without a window at the bottom. In the cartridge the
painting grows and stays, without the text; A goes on as in the original.
The original also keeps the map around the painting, and the cartridge has
black there: that is a big picture's, "The transparency darkens" in the
book's `divergences/what-large-pictures-do-not-model.md`.

**Why** it is known and written: `runtime/big_picture_zoom.s`, "One that
ends at another size stays in mode 7, where there is no second layer: a
message there is not seen".

**What could be done**, not measured: a zoom that ends at the size the
still layer was drawn at —100 %, as here— could go back to mode 1, whose
layer is in the upper half of VRAM until the zoom starts; what took its
place, the window's pieces, `BIG_PIECES`, would go up after it. The layer
is drawn today at the size it was **shown** at, 80 %, so it would have to be
drawn at the size the move ends at.

**To reproduce**: B on any map, "View Random Painting/Citation", until it
gives a painting.

## Log

### 2026-12-18, Tijereta: Found, and left as a draft

### 2026-12-18, Hornero: Promoted to todo, as research

Promoted by Hornero, as research: seen or counted, and towards RM2k, but where the room comes from is a design.
