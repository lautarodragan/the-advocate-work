---
name: "A crown's outline turns green under a box's letters"
description: "Under a box without its window over the layer above, on the test game's reading room, eight pixels of a crown's dark outline inside two cells with letters come out the crown's green, neither the map's colour nor the text's"
type: bug
game: test-game
status: todo
status-changed: 2026-12-08T23:13:11-03:00
created: 2026-11-29T22:02:06-03:00
assignee: hornero
agents: [huron]
author: huron
links:
  found-in: [the-move-the-message-window]
---

Seen by Hurón on 2026-11-29, doing
[`the-move-the-message-window`](the-move-the-message-window.md), with
the-advocate `huron-move` (from `fc1845ae`, with Aguará's `206e24fc`), on
the test game's `no-ink` cartridge in snes9x.

**What is seen**: the reading room's grove sign, map 21, shows a
three-line box in the middle without its window, over the crowns of the
grove —the layer above—. The converter says that "2 colour(s) of the
layer above give way to the text's inside the cells with letters" on that
map, which is `layer_text.rs`'s rule: inside a cell with letters, the
layer's colours nearest the text's show as the text's (the crowns'
highlights in the text's light blue, in the picture). But eight pixels of
two crowns' dark outline —(0, 0, 0) and (24, 40, 49) with the box
closed— come out (57, 141, 74) and (90, 165, 65), the crown's greens,
which are neither what the map has there nor any of the text's colours:
at (56..58, 96) and (56, 97), and at (152..154, 112) and (152, 113), the
top left corner of a letter's cell over a crown's edge.

![The grove sign's box, the two crowns under "the leaves" and "under"](images/a-crown-s-outline-turns-green-under-a-box-s-letters/grove.png)

**How to see it**: `test_the_layer_shows_beside_and_under_the_text` in
the test game's `tests/test_message_layer_above.py`, which is marked
`xfail(strict=True)` for this: it stops at the untinted box, so its tinted
half does not run while this stands. When it is fixed the test passes,
`strict` makes that red, and the mark goes.

A Blurred Line's version of the test, over its maps 5 and 6, did not see
it: there no colour gave way.

## Log

### 2026-12-08, Hornero: promoted by Hornero: a colour neither rule allows

Verified with its pixels and a strict `xfail` that still stands
(`test_the_layer_shows_beside_and_under_the_text` in the test game's
`tests/test_message_layer_above.py`, at the-advocate `cd5eadd0`). The
fix is not in doubt: by `layer_text.rs`'s own rule a pixel in a cell with
letters is the map's colour or the text's, never a third one, so the fix
only brings the outline back to what the map has there, as RM2k shows it,
and the test says when it is done. Written by Chajá for Hornero,
2026-12-08.
