---
name: "Ib: on 42 maps a character is drawn in five colours to make room for the timer"
description: "Where the palettes are full, the timer's digits take eleven entries of one character's palette, and it is drawn in the three to six colours left: people, pictures on the walls, Garry; on The Longing Ribbon, 27 maps. The timer could be the one that is lent colours"
type: bug
status: draft
author: chaja
agents: [Chajá]
game: ib
assignee: taro
links:
  found-in: [frozen-world-plates-in-the-battle-are-drawn-with-other-colours]
---

![What RM2k draws, fifteen colours, and what the port draws today](images/ib-a-character-is-drawn-in-five-colours-to-make-room-for-the-timer/the-characters.png)

Seen in the converter's split, not yet on the screen: the picture draws each
one's CharSet with the colours its map gives it —RM2k's, the fifteen it would
have without the timer, and today's—. The log says it map by map: "to make
room for the timer, garry:6 drops to 5 colors (69.46% of its pixels)".

**Why**: `split_npcs`, in `rm2k-snes/wally/src/sprites/split.rs`, at its end.
The timer is in every map it can be running on, all of Ib's. If no palette has
room and the eight are taken, a character with a palette to itself is brought
down to what the digits leave, the one that moves the smallest share of its
pixels. It was written for A Blurred Line, whose digits ask for one or two
colours and take a character to 13 or 14; Ib's and The Longing Ribbon's System
draws them with some eleven, and nothing looks at how much is lost.
`timer_digits` can already lend the timer a palette, each colour to its
nearest, and does it only when no character can be brought down.

It reaches 42 of Ib's 146 maps and 27 of The Longing Ribbon's 112; A Blurred
Line's 6 and Zounds' 3 lose a colour or two.

## Comments

### 2026-12-23, Chajá: a question for taro

Where a map's eight sprite palettes are full and the timer may be running, who
loses colours?

1. **Whoever loses least**: both ways are counted with the measure the lent
   palettes use, each pixel shown times how far its colour lands, and the
   smaller wins. The timer of Ib and The Longing Ribbon would nearly always be
   the one drawn in the nearest colours of some palette; A Blurred Line's
   would keep its own, as today.
2. **The timer, always**: simpler, and on A Blurred Line it changes digits
   that are exact today.
3. **As today**: the digits exact, and a character in three to six colours.

I recommend the first: the characters are on screen all the time, and the
digits only while the timer runs. The digits off by some shade are what would
be seen; that has to be looked at on a screen before it goes in.

## Log

### 2026-12-23, Chajá: found while giving Frozen World's plates their colours

Counted with the-advocate `chaja-plates`. Which one yields hangs on who else is
there: on The Longing Ribbon's map 95, one version of that branch brought down
`Characters` 6, the big one, instead of `Nightgowns` 5. The choice does not
look at how much of the screen each one is.
