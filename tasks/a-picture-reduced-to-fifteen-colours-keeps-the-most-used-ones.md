---
name: "A picture reduced to fifteen colours keeps the most used ones, and loses what is small"
description: "A ShowPicture in sprites is reduced with keep_most_used: black and the fourteen most used colours. On a portrait the eyes are a few pixels each, so they go: Mary's blue eyes and Ib's red ones turn dark. Adeleine's merge_least_visible, which the backdrops and battlers already use, keeps them"
type: bug
status: testing
status-changed: 2026-12-22T08:35:13-03:00
created: 2026-12-16T18:44:18-03:00
author: cardon
agents: [Cardón, Hornero, Hurón]
assignee: taro
links:
  found-in: [a-message-s-pictures-drawn-over-the-map]
  found: [battle-animations-keep-their-most-used-colours, the-msu-effects-test-asks-bsnes-for-the-same-sample-twice]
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

### 2026-12-22, huron: The palettes chosen together, by how many the map leaves

Branch `huron-pictures`, on top of `hornero-fifteen`. How it goes:

- `rm2k-snes-images`' new `together` takes a map's small pictures with every colour they have and
  answers **the ways of drawing them**, from the most palettes to the fewest: first each one down to
  its own fifteen with taro's rule, sharing only what fits as it is; then a palette fewer each time,
  down to one (and one for each number the map tones), which pictures share and which fifteen
  colours chosen over all of them from the file's, by Adeleine (`reduce_drawings`: `reduce_colors`
  with each drawing's own pixels), measured in CIE Lab.
- Wally gets them all in the request and takes the first that goes in (`picture_way`): as they
  asked; lending a character's palette, which loses no colour; the most palettes the map leaves;
  those lending; and only then the join of two characters' palettes, the titles alone, or none.
  A map whose pictures share says so: `pictures-share-colors`.
- `share_palettes` and its `NEAR` go: nothing is sent to a near colour while there is room, and where
  there is none the colours are chosen for that.

Tried first over five of Vampires Dawn's Valnar and six of Ib's portraits, mean distance in Lab of
each pixel from its original (a script over the crates, not the ROM):

| | `main` | each at its best | together, 2 palettes | together, 1 palette |
|---|--:|--:|--:|--:|
| Valnar1 to 5 | 13.4 | 6.9 | 6.4 | 6.4 |
| Ib's g1, g4, g9, m1, m3, ibm1 | 9.0 | 5.6 | 5.2 | 6.1 |

So the worst way, all in one palette, is nearer the original than `main`'s is with one each. With the
luma distance the same choice gives 7.3 and 8.5 in one palette, and Mary's skin goes to the hair's
hue: that is why it measures in Lab.

### 2026-12-22, huron: Measured on the thirteen ports: nothing stops being drawn

the-advocate `e9239003` against `main` at `43956659`, ports `3e90daa1`, by each cartridge's
`degradations.json`: **no map of any port loses a picture**, and none gains its own; what changes is why
some still lack them (Vampires Dawn 27 and 88, El Dorado 5, Ib 72, 104 and 128: tiles now, no longer
palettes). Pictures' colours are chosen together on 90 maps of Vampires Dawn, 6 of Ib, 1 of Zounds and
1 of The Longing Ribbon. The rule alone lost 34 of Vampires Dawn's.

The common events' pictures do gain maps: Ib's set 5 goes from 52 to 59, its set 6 from 31 to 47, Zounds'
40/42 from 110 to 111. One thing goes the other way: in Ib, the message's arrow has no palette of its
own on 66 maps, where it was 61, and stays in the window's.

Mean CIE Lab distance of each pixel from the file's, over the pictures drawn with more than fifteen
colours (a script over the crates, not the ROM):

| | `main` | the rule alone | together |
|---|--:|--:|--:|
| ABL | 10.03 | 4.51 | 4.51 |
| Book of Three | 3.23 | 0.88 | 0.88 |
| Desert Nightmare | 5.88 | 3.93 | 3.79 |
| El Dorado | 4.67 | 2.59 | 2.59 |
| Frozen World | 8.19 | 6.18 | 6.18 |
| Ib | 9.46 | 4.86 | 4.67 |
| LISA | 20.63 | 10.18 | 10.18 |
| Sunset | 6.02 | 4.78 | 4.78 |
| The Longing Ribbon | 9.11 | 5.55 | 5.55 |
| The Way | 8.58 | 4.04 | 4.04 |
| Vampires Dawn | 12.18 | 6.69 | 6.26 |
| Zounds | 8.18 | 4.52 | 4.52 |

Dooms 2 has none. "The rule alone" gives every picture a palette, also where there is none to give.
Eight pictures end further than on `main`: six by 0.2 at the most, and Vampires Dawn's `totenk`, a small
skull, on 321 and 356 (6.96 to 7.70 and 8.56), which shares one palette with the map's title. Looked
at on the console: it is still a red skull.

The colours to choose from are the ones each picture keeps by itself, not the whole file's: the result is
as near, and eighteen of Ib's portraits take some two seconds. (`8baf624b`'s message still says
"the ones in the file".)

Captures: `/shared/captures/2026-12-22-small-pictures-colours/`.

### 2026-12-22, huron: Finished: what moved, what was run and what is missing

**To merge**: branch `huron-pictures` in the-advocate, the ports and the book, with `main` merged on
2026-12-22 at 06:30. Install `advocate`. The other two binaries do not change.

**Newly drawn**: no map's own pictures; common events' ones on more maps —Ib's sets 5 and 6, Zounds' 40/42,
and `Rec` on the test game's meadow, for which the map's ten pictures share fewer palettes—.
**No longer drawn**: nothing.

**Goldens that moved**, each looked at: 38 of the test game's, five of ABL's (the two captions' glow), and
eight of the ports' —Zounds' skill screen, two; Ib's box with Garry; Desert Nightmare's start menu, three, and
its epilogue; Tranak's title—. All before and after in the captures' `goldens/`. The digits of the test game get
back the pink of their base; the worst is its bar, whose white cells are slightly cream on the meadow.

**A new test**, `test_vampires_dawn_valnar_s_bite.py`: the five faces of the bite, which are the pictures the
rule alone left out. It is red against `main`'s cartridge. The first one I wrote looked at Valnar's face beside
his text, which is the message's own, a FaceSet, and was green with either: thrown away.
`test_zounds.py`'s score board no longer takes `pictures-share-colors` for a number left out.

**What no suite looks at**: the pictures of 90 of Vampires Dawn's maps share palettes and only the bite is
compared on the console; the rest is the distances above. The lending of a character's palette after the
shared colours, and a common event's set that yields palettes, are only in Wally's and mapdata's unit tests.

**What was run, on which commit.** On the-advocate `8299fb26` and the ports with `main` merged at 06:30, all with
that commit's tools: the thirteen ports built, and compared again with `main`'s losses; `just tests` in `abl/`,
660 passed, 2 skipped; the ports' `just boot`, 335 passed; `just test`, 41 passed; `just lint`, clean; the tests of
adeleine, wally, images, convert and mapdata, all pass; `just test-game`, 2557 passed, 8 skipped, 1 xfailed and
**1 failed**, `test_msu_effects.py::test_with_another_builds_msu_the_effects_come_from_the_rom[bsnes]`. It is red
one run in two with this branch and never on `main`: the draft
[`the-msu-effects-test-asks-bsnes-for-the-same-sample-twice`](the-msu-effects-test-asks-bsnes-for-the-same-sample-twice.md)
says why, and it will be in the way when merging.

**Not run**: `huron-pictures` as it is now has one more merge of `main` on top (Calandria's and Cardón's, runtime
and `debug_start`), clean and with no file in common, on which nothing was run.

**With the ground at 4 bits**, `f42d6f94`, `huron-pictures` conflicts in `snes/adeleine/src/pack.rs`. The branch
`huron-pictures-with-4-bits` has it resolved: the crates' tests and clippy pass, no cartridge was built with it.

### 2026-12-22, hornero: In main

the-advocate `4d296312`, ports `45ac15e9`, with the merged tree checked whole: `just test` 41, lint, boot 337, A Blurred Line 660, the test game 2573 and the digit's two goldens after, crates adeleine, wally, images, convert and mapdata
