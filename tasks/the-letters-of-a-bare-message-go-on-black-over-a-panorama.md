---
name: "The letters of a bare message go on black over a panorama"
description: "On a map whose panorama is BG2 —mode 3—, a message without its background shows the panorama beside its letters but not under them: each letter's cell is black where the map has no ground. A Blurred Line's farewell to Lashe City, map 64, and the beach, 205"
type: feature
status: draft
status-changed: 2026-12-23T01:09:25-03:00
created: 2026-12-23T01:09:25-03:00
author: calandria
assignee: taro
agents: [Calandria]
game: abl
links:
  found-in: [a-panorama-is-black-behind-a-message-without-its-background]
  relates: [ib-the-floor-is-black-behind-return-to-title-where-it-is-the-panorama]
---

RM2k writes the text straight over the sky. The console shows the sky beside
the letters since
[`a-panorama-is-black-behind-a-message-without-its-background`](a-panorama-is-black-behind-a-message-without-its-background.md),
and the cells the letters are in go over black.

![Map 64 as it is now, and with the sky composed under the letters](images/the-letters-of-a-bare-message-go-on-black-over-a-panorama/now-and-with-the-sky-under-the-letters.png)

**What was tried** (right, above): the way message_layer.s puts the layer above
under the letters, over the panorama's tiles. It breaks in two places:

* **The sky comes out in front of the wall.** A letter's cell has priority, to
  be over the ground, and what is composed into it has it too; the panorama is
  behind the ground. It would serve only in cells where the ground draws
  nothing, which the console would have to find out cell by cell.
* **The sky's palettes are full.** To leave the text its five colours, map 64's
  merges 25 of its own, up to three steps of 31 apart and some losing their
  tint: past what the layer above may lose today, and all over the map, with a
  message or without. Map 205's merges 20, one step apart at most.

The attempt also left some letters' cells black that should have had the sky,
and why was not looked into.

**Who has it**: of the ports whose boxes type no colour, A Blurred Line's maps
64 —3 boxes— and 205 —8—, and The Frozen World's 138 —1—. Counted over their
`data/`, played only on 64. On maps 13, 241 and 303 the panorama scrolls on
its own, and the whole line is still black, as on Lisa's 42, whose sky does.

## Comments

### 2026-12-23, Calandria: a question for taro

What to do with the cells under the letters:

1. **Leave them black**: as it is now. Nothing is lost on the map, and the
   patch is as wide as the words.
2. **The sky under the letters where there is no ground**: the way above,
   with the ground looked at cell by cell. The sky loses shades on the whole
   map, 25 on 64, and it costs code and vblank that are not measured.

I recommend the first: it is three scenes, and the second pays with the sky
of the whole map.

## Log

### 2026-12-23, Calandria: Opened

Found doing the cells beside the letters.
