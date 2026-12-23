---
name: "A band past BG2's reach leaves its map out"
description: "When a map's place title fits the VRAM only where BG2 does not reach its tiles, the emission refuses it and the whole map is left out, instead of the map going in without the title. Read in the code; no port hits it today"
type: bug
status: todo
status-changed: 2026-12-22T05:45:51-03:00
created: 2026-12-21T20:56:32-03:00
author: cardon
assignee: hornero
links:
  relates: [a-title-band-with-no-background-palette-leaves-its-map-out]
---

The twin of
[`a-title-band-with-no-background-palette-leaves-its-map-out`](a-title-band-with-no-background-palette-leaves-its-map-out.md),
by the other refusal of `band_words` (`rm2k-snes/convert/src/pictures.rs`): "a band's tile …
is past BG2's reach in layout …", also a `Stop::unfit`, also the whole map out.

**Read, not reproduced**: Wally's `first_if_unreached` (`rm2k-snes/wally/src/map.rs`) puts the
pictures first in the bank when their bands end past the reach, and if that does not mend it
answers the map as it was, with the band out of reach. The titles alone and the fused ground do
ask `bands_reached`; a map whose pictures all fit does not. Seen at the-advocate `9c556f25`,
where no port has a map left out for it.

**The fix** would go beside the palette's, `bands_coloured` in the same file: without the
pictures. What to watch: `bands_reached` looks at where all the pictures end and not only the
bands, so on a map with both it would drop a title that is reached. It needs the bands' own last
tile, which the request does not carry.

## Log

### 2026-12-21, Cardón: Found while fixing the palette's

Not fixed there: no map hits it, and the check it needs asks the converter for one more number.

### 2026-12-22, hornero: promoted by Hornero

Its twin was fixed the same way and the fix is written here: without the title, never without the map. Low priority: no port hits it. It needs a made-up map that does, red first.
