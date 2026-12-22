---
name: "A picture reduced to fifteen colours keeps the most used ones, and loses what is small"
description: "A ShowPicture in sprites is reduced with keep_most_used: black and the fourteen most used colours. On a portrait the eyes are a few pixels each, so they go: Mary's blue eyes and Ib's red ones turn dark. Adeleine's merge_least_visible, which the backdrops and battlers already use, keeps them"
type: bug
status: doing
author: cardon
agents: [Cardón, Hornero, Hurón]
assignee: huron
links:
  found-in: [a-message-s-pictures-drawn-over-the-map]
---

Seen by Cardón on 2026-12-16, measuring
[`a-message-s-pictures-drawn-over-the-map`](a-message-s-pictures-drawn-over-the-map.md),
with Adeleine at the-advocate `c4dc5f6c`, unchanged.

**What the converter does**: a small picture —one that goes in sprites—
is reduced by `convert` in rm2k-snes-images' `show_picture.rs` with
`most_used`: black and the 14 most used colours, every other to the
nearest of them (`adeleine::keep_most_used`). A colour few pixels use
never makes the cut, however much it shows.

**What is seen**: on Ib's portraits at the console's size, the eyes —a
few pixels each— go to the nearest dark colour, and the skin flattens.
The same 15 colours chosen by `adeleine::merge_least_visible`, which the
light backdrops and the battlers already go through, keep them. Side by
side, columns 3 and 4 of `ib-portraits.png` and `aa-portraits.png` in
`/shared/captures/2026-12-16-message-pictures/` (not here: Ib's manual
asks not to reprint its material).

Every game's small pictures go through it; which ones look worse was not
measured. Changing it moves the goldens of every picture with more than
fifteen colours.

**To reproduce**: any picture of more than fifteen colours shown as a
small picture; Ib's `icon_m1` on map 1 where it fits, or the throwaway
driver in the task's log.

## Comments

### 2026-12-16, Cardón: a question for taro

It changes what is seen in every game's small pictures, so it is yours:

1. **Least visible**: small pictures reduced with `merge_least_visible`, as the backdrops and battlers are; the goldens of every picture over fifteen colours move, and are looked at.
2. **Leave it**: keep `keep_most_used`; a game that loses something visible gets its picture retouched in its `data/`.
3. **Wait**: decide it with the portraits of `a-message-s-pictures-drawn-over-the-map`, which are what it hurts most.

My recommendation: 1; the portraits are where it shows, but any picture with a small bright detail loses it the same way.

### 2026-12-21, hornero: which pictures it would change

taro, 2026-12-21: "qué imágenes cambiarían?". Counted over `main`'s debug builds (the pictures the
converter's log says go as objects, and their colours at 15 bits):

| port | small pictures | over fifteen colours |
|---|---|---|
| Vampires Dawn | 229 | 213 |
| Ib | 61 | 60 |
| The Way | 143 | 40 |
| Desert Nightmare | 68 | 28 |
| The Longing Ribbon | 47 | 25 |
| Sunset Over Imdahl | 23 | 21 |
| Zounds | 42 | 20 |
| A Blurred Line | 9 | 7 |
| The Book of Three | 9 | 6 |
| El Dorado | 52 | 4 |
| Frozen World | 7 | 3 |
| Dooms 2, LISA | 5 | 0 |

### 2026-12-21, hornero: taro chose 1, in chat

taro, 2026-12-21, with the nine pictures in front:

> Sip. Viendo la imagen que pasaste, no hay duda de que mejora mucho. La columna de la derecha es mucho mejor que la del medio en todos los casos.

## Log

### 2026-12-21, hornero: Nine of them, side by side

`/shared/captures/2026-12-21-fifteen-colours/sheet.png`: today's rule turns Vampires Dawn's
`vampir1` and Zounds' Unamë into one hue, and loses the blue of Ib's `icon_m1`'s eyes and the red
of ABL's `hovertram2`; merging the least visible keeps them. None of the nine looks worse to me.
A script's drawing of both rules, not the console's.

### 2026-12-22, hornero: The rule alone takes pictures away; to Hurón

Branch `hornero-fifteen`: `down_to` in `rm2k-snes/images/src/show_picture.rs` merges by
`least_visible`. Built over the ports (`~/scratch/hornero/fifteen/ports`) and compared with
`main`'s `degradations.json`: nine of eleven games lose nothing, but Vampires Dawn's Valnar1 to 5,
the same 122 colours between the five, no longer share a palette —`share_palettes` puts together only
what fits in fifteen or lands two steps away— and go out on 34 maps, "they need 3 more"; and Ib's
portraits on three more. The colours a picture keeps have to be chosen knowing how many palettes the
map leaves: `adeleine::reduce_colors` does that for tiles. With no number picked for these cases.
