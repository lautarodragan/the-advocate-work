---
name: "Ib: the floor is black behind \"Return to title?\" where it is the panorama"
description: "On the maps whose panorama is seen, 32 of Ib's, a message without its window leaves its lines black from side to side where the ground is the panorama; since the map is seen dark behind \"Return to title?\", the band is seen on the gallery's main hall, map 5"
type: bug
game: ib
status: testing
status-changed: 2026-12-24T16:25:24-03:00
created: 2026-12-23T20:19:17-03:00
author: huron
assignee: taro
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

### 2026-12-24, Hurón: why the floor was black, measured, and a choice that carries it

**The cause, measured.** Two things kept the panorama out, either of them enough: Ib types colours, and a game that does
only carries what BG2 draws if its project asks, `layer_under_coloured_text`; and a choice carried nothing in any game,
for its bar, which covers its line and moves.

**A choice carries it now**, the panorama or the layer above, in the cells without letters. The bar's line is the
window's from end to end. While looking at the bar move, a bug of every game's choices: with the arrow held the bar
never showed on the third option nor the fourth, because every move drew the choice again from its first line. Now only
the two lines it moves between are drawn, two frames each.

**Ib asks for it `"exact"`**, which is new: with coloured text fourteen of a palette's fifteen entries are the text's,
and on map 20 the statues under the question came out orange and cyan, bright on a map at 20 %. Exact puts the letters
over the layer only where it loses no colour, and beside it otherwise.

| | The Longing Ribbon and Ib pay | every game pays |
|---|---|---|
| code | 2.8 KB of the fifth code bank | the bar's two lines: some 200 bytes of the fifth, 20 of bank 0 |
| far RAM | 257 bytes | 3 |

![The hall: before, now and the original, through NTSC and raw](images/ib-the-floor-is-black-behind-return-to-title-where-it-is-the-panorama/question.png)

**The cells of the letters stay black, and around the bar too**: Ib's System draws the bar with its first and last four
rows transparent. Through composite NTSC the floor at 20 % is a dark grey and the patches read as the text's own
shadow, a caption, not as a hole; the band from side to side is what was seen, and is gone. Doing them is
[`the-letters-of-a-bare-message-go-on-black-over-a-panorama`](the-letters-of-a-bare-message-go-on-black-over-a-panorama.md).

**Vampires Dawn's "Skip Intro ?" is still over black**: its boxes type colours too, and it has 224 bytes of far RAM and
915 of the fifth bank left. Zounds has no room either.

### 2026-12-24, Hurón: what was run, and what no test sees

Branch `huron-bare-panorama` in the-advocate, the ports and the book. It goes first; `huron-several-inks`, the door's, contains it.

Run on the tip of the second, with main of the afternoon of the 24th in it: the test game, 2796; the ports' build and
boot, 655; ABL's suite, 659; `just test`, `rust-test`, `lint-rust` and `lint-runtime`. The bidder on the easel and Ib's
hall, `test_ib_return_to_title.py`, were red with the tools before.

**What no test sees**: a choice over the layer above and not over a panorama, one with an escape in an option, and an
inn's with its "Yes" greyed; the camera moving under a choice; and the real console.

**Cardón's `cardon-bare-letters`** meets it in three places: `layer_text.rs`, where both change what `bake_all` arranges;
the easel's critic, a test of his that moves to another file, in the file where the bidder is; and what the two do of a
question over a panorama, which with his goes in a box and then carries nothing. On Ib that may put a box around
"Return to title?" in the hall.

To install when merging: `just install advocate goombario`.

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 2ee542dd, the ports 29488b18.
