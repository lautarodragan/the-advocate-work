---
name: "A big picture over a mode-3 panorama may show its own tilemap in BG2"
description: "In the 'panorama' VRAM layout BG2's base is $4000, where a big picture puts its tilemap; the emptied layer above points at BG2's tile 0, which would be that tilemap. Suspected by reading, not reproduced"
type: bug
status: cancelled
status-changed: 2026-12-04T22:29:46-03:00
created: 2026-10-12T14:26:33-03:00
author: huron
links:
  relates: [book-of-three-the-map-item-shows-nothing]
  duplicates: [vampires-dawn-alaine-s-picture-breaks-the-screen]
---

Seen by Hurón on 2026-10-12 reading the code while bringing the book's
`internals/vram.md` up to date ([`three-texts-that-went-stale`](three-texts-that-went-stale.md)),
at the-advocate `25d93f0a`. **Not run, not reproduced**: no game is known
to show a big picture on a map with that layout.

What the code says:

* `LAYOUT_PANORAMA_MODE3` ("panorama", `VENTANA_PANORAMA`) in
  `rm2k-snes/mapdata/src/vram.rs` puts BG2's base at `$4000`: the
  panorama's first stretch, with its tile 0 blank. It is the only layout
  whose BG2 base is below `$5000`.
* `runtime/big_picture.s` puts the picture's tilemap at `BIG_VRAM_MAP =
  $4000` in every layout, keeps BG2's base "where the map has them"
  (`M_BG12NBA_VALUE & $F0`), and empties the layer above's tilemap, so all
  of BG2 names tile 0 — "its tile 0 is blank in every map".
* In that layout BG2's tile 0 is then the first 16 words of the picture's
  tilemap, not a blank tile.

What would be seen: a pattern of one 8x8 tile repeated over the whole
picture, on a map whose panorama goes in mode 3 —and only in the first of
those layouts— when a `ShowPicture` big enough for BG1 is shown.

How to see it: a test page that shows a big picture on a map that
converts with the "panorama" layout (mode 3, background in 256 tiles).

The header of `big_picture.s` also says BG2's tiles are above `$5000` in
every layout, which this layout contradicts: see
[`stale-comments-on-the-vram-layouts`](stale-comments-on-the-vram-layouts.md).

## Defined

On 2026-10-16, by Carpintero.

Suspected by reading; no game is known to hit it. **Done**: a test page
—in the test game, which can make the map it needs— that shows a big
picture over a map converted with the "panorama" layout; if it shows
the pattern, the fix (a blank BG2 tile for that layout) with the test red
before. Becomes `todo` if a game shows it.

## Log

### 2026-10-16, Cardón: checked

**Checked on 2026-10-16** at the-advocate `759aa0ba`, by Cardón: the code
is as described and nothing has reproduced it. The last paragraph is
stale: `acf3153c` (2026-10-15) fixed the header of `big_picture.s`, which
now says BG2's base is at `$4000` in "panorama" and links this draft.

### 2026-10-19, Chajá: shown once, not seen

The Book of Three's map item —common event 23, which shows the big
`bo3map` on any map since the-advocate's branch `chaja-map-item`— was
shown with a throwaway case on its map 43, whose panorama goes in mode 3
in `VENTANA_PANORAMA` (the converter's log says so). The picture came out
whole, with no repeated tile over it; it differs from the same picture on
the world map (70) only in 75 pixels of its place names, which are the
picture's transparent colour and show the backdrop. So the pattern this
draft fears does not show there; why —what BG2's tile 0 holds then— was
not looked at. The capture, in
`/shared/captures/2026-10-19-book-of-three-map-item/map-item-on-map-43.png`.

### 2026-12-04, Cardón: seen in a game, fixed there

Vampires Dawn's Alaine on map 17 showed it to taro: the pattern this
draft feared, around a big picture that reaches the screen's top left
without covering it. The Book of Three's map item did not show it
because it covers the screen, and BG1 hides BG2. Fixed and tested in
[`vampires-dawn-alaine-s-picture-breaks-the-screen`](vampires-dawn-alaine-s-picture-breaks-the-screen.md),
for this layout and the veil's: cancelled as its duplicate.
