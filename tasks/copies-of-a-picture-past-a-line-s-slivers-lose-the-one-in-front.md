---
name: "Copies of a picture past a line's slivers lose the one in front"
description: "When \"Desert Nightmare\" leaves with six faint copies of itself, the console has no room for more than two on a line, and what it drops is the title and not the copies: it turns half transparent at once and loses letters"
type: bug
game: desert-nightmare
status: wishlist
status-changed: 2026-12-19T20:09:56-03:00
created: 2026-12-18T23:16:21-03:00
author: calandria
agents: [Calandria]
links:
  found-in: [desert-nightmare-two-of-the-intro-s-titles-cover-the-road-with-black]
  relates: [a-picture-s-fade-jumps-between-opaque-and-half]
---

Seen on map 9 of Desert Nightmare, with the-advocate `b0341441` and the ports
`b86b2001`; every game with several wide pictures on the same lines would do
the same.

**What is seen**: the last title, "Desert Nightmare", is whole and opaque, and
on the tick its copies come up it turns half transparent, though in RM2k it
stays opaque more than half a second more. As they slide, letters go missing, most
of all in the ones that go up.

**Why, measured on every tick**: the title is 17 slivers wide, and a line
holds 34, so two copies. It is shown under number 7, with three copies that
slide down under 1 to 3 and three that slide up under 4 to 6. The two at 75 %
are past what the console draws at all, so five are up: 85 slivers on 64
lines at the worst, and over 34 for some 80 ticks of the 96 the slide lasts.
**The console drops the ones in front first** —it fetches a line's objects
from the last to the first, and stops at 34—, and in front is the highest
number: the opaque title goes first, then the copies that go up, and the
faint ones that go down, at the back, are the ones drawn whole. It is not the
32 objects a line holds, which are passed only on the first three ticks.

Cutting the title otherwise does not help: its letters are 17 columns of 8
pixels wide however they are cut. In a band of BG2 it cannot go, since it
moves.

![The title leaving at four moments: as it is today, with the faintest copies left out whole, with the copies taking turns, and in EasyRPG](images/copies-of-a-picture-past-a-line-s-slivers-lose-the-one-in-front/the-three-ways.png)

The first column is the ROM; the second and the third are mockups made from
its frames, not the ROM; the last is EasyRPG. In motion, at its speed and four
times slower: `copies.mp4` and `copies-slow.mp4` in
`/shared/captures/2026-12-18-titles-over-the-map/`.

**Where it would go**: `pic_oam` in the runtime's `picture_far.s`, which would
choose which pictures to draw before drawing them, by how many slivers each
takes at its widest —a byte more per picture in the cartridge— and which
lines it is on; only on a map where the pictures of several numbers can pass
34.

## Comments

### 2026-12-18, Calandria: a question for taro

What should leave the screen when a title's copies do not all fit? No way
shows the five: two on a line is the console's limit.

1. **The faintest, whole**: the title stays opaque as in RM2k, and each copy is
   drawn whole or not at all, the least faint first. Steady, with no cut
   letters; but at the start only the copies that go up are seen, and the ones
   that go down appear once they are apart.
2. **Taking turns**: the same, but the copies change places every frame, so all
   of them are seen, each half of the time. The closest to RM2k's blur, and it
   flickers 30 times a second.
3. **As it is**: the title gives way to its copies, with cut letters, for a
   second and a half.

I recommend the first. If the fade by colour of
[`a-picture-s-fade-jumps-between-opaque-and-half`](a-picture-s-fade-jumps-between-opaque-and-half.md)
is done, or the scene is drawn by hand as images of its own, it is worth
choosing both together.

### 2026-12-19, hornero: the question still stands, with the fade now a patch

Since this was written, you chose to do the fade as a patch of Desert Nightmare. This question is about the engine, for any game that passes what a line holds, so it can be answered on its own. If the patch ends up drawing the title and its copies together in one picture, this scene stops depending on the answer.

### 2026-12-19, Calandria: a correction to the cause

I had part of this wrong. The title does not turn half transparent because the line is full: **the console blends every sprite of palettes 4 to 7 or none**, and the title is in one of them, so it blends as soon as a copy does. The full line is only what cuts letters. So options 1 and 2, as I described them, also need the opaque picture moved to a palette that does not blend, when the map has one free. That makes them more work than I said; the patch of the intro does it by hand, with other picture numbers.

### 2026-12-19, hornero: nothing to answer now

The scene this came from no longer depends on it: the patch is in. No other port is known to have it, so I'm putting it in the wishlist, with what was measured, for when one does.

## Log
