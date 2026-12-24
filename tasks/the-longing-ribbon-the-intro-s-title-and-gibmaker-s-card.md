---
name: "The Longing Ribbon: the intro's title and Gibmaker's card"
description: "The intro draws the house without the game's name and three of its four cards: the title and Gibmaker's fit only if 60 more of the road's tiles are drawn with another like them, a loss that is not seen in a trial"
type: feature
game: the-longing-ribbon
status: draft
status-changed: 2026-12-23T22:14:26-03:00
created: 2026-12-23T22:14:26-03:00
author: tijereta
assignee: taro
links:
  found-in: [the-longing-ribbon-its-credits-and-chapter-pictures-are-not-drawn]
---

Map 1's road leaves 128 tiles for pictures. Three of the four cards take turns
there; Gibmaker's, `Credits1`, takes 213 and the title 192, and they are named in
`[graphics] left_out_pictures` of the port's `advocate.toml`.

All six fit in 256, taking turns, in the layout whose sprite bank has 384 tiles
and whose ground has 384 instead of 448. Wally refuses it today, since it takes
pictures beside a fused ground only if they fuse no more of it
(`with_turns` and `convert_as_they_fit` in `rm2k-snes/wally/src/map.rs`). The
trial let map 1 through both, and had `fused_to_fit` ask for fewer tiles while
the pictures did not go in, since the count it aims at is not exact. To do it, the
project would say on which maps the pictures are worth more of the ground.

## Comments

### 2026-12-23, Tijereta: a question for taro

The three cards that lose nothing are drawn, and the house comes up over the
cream screen as in the original. What is left out is the game's title and
Gibmaker's card. Built as a trial, they fit if 60 more of the road's tiles are
drawn with another like them, 235 instead of 175. On the stretches compared
that moves 0.3 % of the road's pixels, and I do not see it.

![The original, today, and with the title and Gibmaker's card, in composite](images/the-longing-ribbon-the-intro-s-title-and-gibmaker-s-card/option-2.png)

What is not as in the original, in any case: the title does not grow, and it
fades in steps. The game also lays a second title over the first, a little
bigger and half transparent, as a shadow. The console draws it whole, and
"Ribbon" comes out smudged.

Is the road's loss worth them?

1. **Both, with one title**: Gibmaker's card, and the title without its second copy, which the port takes out of the game's data.
2. **Both, as the game has them**: the title smudged, as in the capture.
3. **Only Gibmaker's card**: the house stays without the game's name.
4. **Leave it**: neither.

I recommend **1**. The whole scene, every half second, is in
`/shared/captures/2026-12-23-longing-ribbon-title-and-gibmaker/`.
