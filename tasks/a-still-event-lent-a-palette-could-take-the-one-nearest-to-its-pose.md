---
name: "A still event lent a palette could take the one nearest to its pose"
description: "A character with no palette of its own is lent the one nearest to its twelve poses; a still event shows one, and on Düsterburg's map 310 18 of the 41 tree pieces would be drawn nearer to their colours with another"
type: improvement
game: unterwegs-in-dusterburg
status: todo
status-changed: 2026-12-26T15:27:06-03:00
created: 2026-12-26T14:25:53-03:00
author: calandria
---

Found by Calandria on 2026-12-26 at the-advocate `5f5ec9c22` while doing [`a-door-far-from-the-hero-waits-for-a-slot-behind-a-tree-s-pieces`](a-door-far-from-the-hero-waits-for-a-slot-behind-a-tree-s-pieces.md).

The split gives a palette to each character, a CharSet and an index, and a character it has none for is lent the one that draws its poses best, all of them together. A still event shows one pose.

**Measured** on map 310 by day, over the 41 different poses of `1-baeume-tag` its events show, each pixel with the nearest colour of the palette: with the palette each has now, a mean squared distance in CIE Lab of 36.2; with the nearest of the eight for each pose, 24.8. 18 of the 41 change palette.

**Where it would go**: a row of a cache of slots carries its palette, so two events of one character can have two; the pose bank is by character, and would need the pose twice, or a character made for it, as `join_stills` in Wally's `map.rs` makes for the objects of several events, which already choose so. Not written, and not measured on the other maps nor in bytes.

## Log

### 2026-12-26, hornero: To do

Promoted by Hornero: measured, towards the game's colours, with nothing to choose. Its bytes in the cartridge are measured first, and on every port.
