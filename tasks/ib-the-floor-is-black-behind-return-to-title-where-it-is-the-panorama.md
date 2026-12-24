---
name: "Ib: the floor is black behind \"Return to title?\" where it is the panorama"
description: "On the maps whose panorama is seen, 32 of Ib's, a message without its window leaves its lines black from side to side where the ground is the panorama; since the map is seen dark behind \"Return to title?\", the band is seen on the gallery's main hall, map 5"
type: bug
game: ib
status: doing
status-changed: 2026-12-23T22:11:14-03:00
created: 2026-12-23T20:19:17-03:00
author: huron
assignee: huron
agents: [Hurón]
links:
  found-in: [ib-a-dimmed-map-is-a-black-one]
  relates: [the-letters-of-a-bare-message-go-on-black-over-a-panorama]
---

On map 5, the gallery's hall, the floor is the panorama. "Return to title?" has no window, and on its four lines the
floor is black from edge to edge, with the ropes and the people on top.

![The band behind the question, on map 5](images/ib-the-floor-is-black-behind-return-to-title-where-it-is-the-panorama/map-5.png)

It is not the darkness: with `DIM_NUM` at 0 and the box up, the map comes back whole and the band stays. Until
2026-12-23 everything was black behind the question and it was not seen.

**Why**: the panorama is BG2 in mode 3, and on a box's lines BG2 is the window's.
[`a-panorama-is-black-behind-a-message-without-its-background`](a-panorama-is-black-behind-a-message-without-its-background.md)
carries the panorama's cells beside the letters, and not here. Read, not measured: that one leaves out the games whose
boxes type colours, and the choices; the question is a choice, and Ib types colours. With it done, the cells of the
letters would still be black, which is
[`the-letters-of-a-bare-message-go-on-black-over-a-panorama`](the-letters-of-a-bare-message-go-on-black-over-a-panorama.md).

**Where**: 32 maps of Ib have the panorama in mode 3, by the converter's log. Looked at: 5, and eight without one, 1, 4,
6, 9, 12, 20, 41 and 62, where the question is right.

**To see it**: the-advocate `f12b9752`, ports `39b240ed`; map 5 from cell (9, 16), switch 2 on, Select.

## Log

### 2026-12-23, hornero: promoted by Hornero

Towards RM2k with nothing to choose, and it is seen at once now that the question shows the map: the hall is the first room. Given to Hurón with the door's colours, which is the same layer.
