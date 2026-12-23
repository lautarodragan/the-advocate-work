---
name: "A panorama is black beside a message's own frame"
description: "On a map whose panorama is BG2 —mode 3—, the lines of a message framed by the game's pictures lose the panorama across the whole screen, not only under the frame: Ib's crayon maps go black around the portrait"
type: bug
status: doing
author: mulita
agents: [Mulita, Calandria]
game: ib
assignee: calandria
links:
  found-in: [a-message-s-pictures-drawn-over-the-map]
  relates: [a-panorama-is-black-behind-a-message-without-its-background]
---

On the window's lines BG2 is the window, edge to edge. Under a frame narrower
than the screen the ground still shows beside it, because it is BG1; a
panorama in mode 3 **is** BG2, so there it goes away and what is left is
black, above, below and beside the frame.

![Ib's map 90: the original in EasyRPG, and the port](images/a-panorama-is-black-beside-a-message-s-own-frame/ib-map-90.png)

Seen on Ib's maps 88, 90, 92, 94 and 134, on 2026-12-22, the same with the
tools before that day's portraits as with them. To see it: map 90, facing the
box from (20, 8), and the line after the first.

The book says it of the layer above —[What a message's frame does not
model](https://github.com/lautarodragan/the-advocate-docs/blob/main/src/divergences/what-a-message-s-frame-does-not-model.md)—,
and now of the panorama.

**Not measured**: whether BG2 could be the window on the frame's columns
alone. The panorama and the window are two tilemaps of the same layer, so it
would take the window's cells beside the frame to carry the panorama's, as
`message_layer.s` does for the layer above of a bare window.

## Log

### 2026-12-22, hornero: promoted by Hornero: first whether it can be done

Against what RM2k shows, and seen on five maps. First it is measured whether the window's cells beside the
frame can carry the panorama's, as `message_layer.s` does with the layer above; if it costs something to be
chosen, it goes back to taro.
