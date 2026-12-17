---
name: "Ib: its panorama changes keep the map's picture"
description: "Ib draws rooms and paintings as panoramas and swaps them with ChangePBG —313 uses—. 160 of them, on 34 maps, keep the map's panorama on the console, because the map does not carry the new picture"
type: bug
status: queued
author: cardon
agents: [Cardón]
game: ib
assignee: hornero
links:
  found-in: [ib-what-it-takes-to-port]
---

Seen by Cardón on 2026-12-15, measuring Ib for
[`ib-what-it-takes-to-port`](ib-what-it-takes-to-port.md), with the
tools at `dc2d6352` of the-advocate and the ports' `cardon-ib`: the
build's `degradations.json` has 160 `panorama-not-changed`, "the
panorama stays the map's instead of …; its scroll does change".

**What the game does.** Ib has 80 panoramas and 313 `ChangePBG`s: many
rooms are a picture, and the game swaps it to change the room in front
of the player (`art_02` for `art_02_r`, `sin_01` to `04` one after
another).

**What the port does.** A `ChangePBG` is done when the map carries the
new picture —Wally converts the ones the map's own pages name, if the
panorama has a layer of its own; 38 + 13 + 6 + 8 + 9 such pictures in
the log, "panorama … too, by a ChangePBG"—; any other keeps the picture
there is (`CHANGE_PBG` in `rm2k-snes/events/src/compile.rs`). The 160 are
on 34 maps; the most asked-for pictures:

| picture | uses |
|---|--:|
| `art_02_r` | 18 |
| `sin_01`, `sin_02`, `sin_03`, `sin_04` | 16 each |
| `art_01_r` | 12 |
| `pa_02` | 12 |
| `momo_04_2`, `minka_07` | 8 each |

Maps 129 to 138 have 8 to 12 each, and maps 1, 5, 6, 7 and 50 six or
more. Why each map does not carry its picture —no layer, no room, a
common event, after a `Teleport`— is not measured here.

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: counted in Ib with its maps and pages, what RM2k does and the console does not, with the fix doing what RM2k does; engine-wide, whether or not Ib is ported.

### 2026-12-17, Hornero: Queued by taro; not the mechanical one it looks

Counted again on today's release build: still 160, on 34 maps, 21 pictures. 86 of them are on maps that start with no panorama at all and get one from the event; the other 74, on maps that have one. And the converter.log says why for none of them. So it starts by measuring why each map does not carry its picture, and how much room they would take, and writing it here before any code: a map with no panorama of its own that gets a layer for one is a change of how the map is laid out.

### 2026-12-17, Hornero: Research first

> Me parece bien empezar a implementar las mecánicas, y las que no lo son tanto, limitarlas a investigación. Lo dejo a tu criterio en todos los casos.

taro, 2026-12-17, in chat. So this one is measured and written, with what it would take, and not implemented in the same go.
