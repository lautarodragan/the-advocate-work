---
name: "Wally stops on two maps of Vampires Dawn when its menus are copied into them"
description: "With common events 3, 25 and 50 copied into the maps, the converter asks Wally for a veil over mode 1 on maps 10 and 91 and Wally says they have none, so the cartridge does not build; no cartridge reaches it today"
type: bug
status: todo
status-changed: 2026-12-18T22:08:48-03:00
created: 2026-12-18T21:41:47-03:00
author: cardon
agents: [cardon, Hornero]
links:
  found-in: [common-picture-sets-the-cartridge-carries-for-nothing]
---

Found by Cardón on 2026-12-18, with the-advocate's branch `cardon-sets`
(from `38928622`) and the ports' `80fca466`, trying what that branch does
not do: counting the switch items something gives among what turns a common
event's switch on, in `CommonPages::decide`
(`rm2k-snes/convert/src/common_pages.rs`). Vampires Dawn's 3 (the
Savestone's), 25 (the Menu's) and 50 (the Save Crystal's) were then copied
into 426 of its 438 maps, and `release` did not build:

    wally: map 10: asked for its veil over mode 1, and it has no veil
    2 maps stop in all; the others:
    wally: map 91: asked for its veil over mode 1, and it has no veil

The message is `rm2k-snes/wally/src/layers.rs`'s. The cause was not looked
for: that the converter decides the veil with other pictures than the ones
Wally is given once the copy's are dropped is a guess.

To reproduce it: in `decide`, add to `everywhere` the switches of the
switch items, and build Vampires Dawn's `release`.

No cartridge reaches it today, and it is worth knowing for one whose
automatic common event is turned on by a command and shows small pictures
over a map with a veil.

## Log

### 2026-12-18, hornero: To do, low priority

Promoted by Hornero: reproduced, with how. Low priority: no cartridge reaches it.
