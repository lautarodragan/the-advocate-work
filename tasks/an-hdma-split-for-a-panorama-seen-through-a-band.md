---
name: "An HDMA split for a panorama seen through a band"
description: "Six maps in mode 1 show their panorama only through a few RM2k rows: mode 1 on those screen lines and mode 3 on the rest, by HDMA on BGMODE, would give their ground 80 colours instead of 54-60, and Asgars Schloss its shades blended instead of dithered, at the cost of a layout, a converter that splits blocks and colours, and sprites wrong along the band's edge"
type: feature
status: cancelled
status-changed: 2026-12-07T02:09:22-03:00
created: 2026-12-04T17:13:22-03:00
author: chaja
agents: [Chajá]
links:
  found-in: [a-panorama-seen-only-through-a-band-of-the-map]
---

Found by Chajá on 2026-12-04, measuring
[`a-panorama-seen-only-through-a-band-of-the-map`](a-panorama-seen-only-through-a-band-of-the-map.md),
at the-advocate `28a430d7` and the ports `300d21d1`. The measurements,
the layout and the costs are in the book's
[A panorama seen only through a band of the map](https://lautarodragan.github.io/the-advocate-docs/research/2026-12-04-a-panorama-seen-only-through-a-band.html).

The maps: Vampires Dawn 28 (Asgars Schloss) and 128 (Oberflaeche), whose
sky shows over their first twelve RM2k rows, 77, 238 and 255, through
windows two or three rows tall, and A Blurred Line 3, through two rows.
Each goes in mode 1 for it today (`map N: its panorama goes mode1` in the
converter's log).

The measured gain, converting the Vampires Dawn five in mode 3 with the
entries a split would leave the 8-bit ground:

* colours kept on the ground: 54-60 in mode 1, 84 if the band's 4-bit
  palettes repeat no colour, 80 if they repeat four, 76 as today's
  conversion builds them (28 entries for Asgars Schloss' 20 band colours);
* Asgars Schloss' 181 translucent shades: dithered in mode 1, blended at
  84 and 80, dithered again at 76.

Asgars Schloss by its east tower, in mode 1 today and in mode 3 with 80
entries (a throwaway cartridge with no party, which is why the hero is
missing; the band at the top is black there):

![Asgars Schloss in mode 1, the shade by the tower dithered](images/an-hdma-split-for-a-panorama-seen-through-a-band/asgars-schloss-mode-1-today.png)
![Asgars Schloss in mode 3 with 80 entries, the shade blended](images/an-hdma-split-for-a-panorama-seen-through-a-band/asgars-schloss-mode-3-80-entries.png)

What it costs, measured or read:

* VRAM: fits on all six with one new layout; on Asgars Schloss its 8-bit
  ground leaves the sky 338 tiles of 2 bits, where it shows 517 today;
* one HDMA channel, 6, free on these maps, under 2 % of a frame at worst;
* a sprite that straddles the band's edge carries one priority for two
  orders of layers: cut off on one side or drawn over the layer above on
  the other;
* the converter: the band's rows as blocks of their own with 4-bit tiles,
  numbered after the 8-bit ones, and the band's palettes built out of the
  ground's colours.

The other way, the mode chosen by the camera, uploads 18 to 31 KB at each
crossing of the band's edge: five frames blanked or ten torn. The page
says why it is not the one.

### 2026-12-07, Hornero: cancelled

taro, on the captures: nothing seen at a glance between mode 1 and mode 3
justifies the split's complexity. What they do want —the shades right—
is [`vampires-dawn-lights-and-shadows-over-the-hero`](vampires-dawn-lights-and-shadows-over-the-hero.md)'s.
