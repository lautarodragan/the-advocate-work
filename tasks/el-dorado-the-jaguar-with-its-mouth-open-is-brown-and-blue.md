---
name: "El Dorado: the jaguar with its mouth open is brown and blue"
description: "On map 6 the jaguar's pose with its mouth open is the right one since 2026-12-19, and its colours are not: the orange is brown and the black of its mouth dark blue"
type: bug
game: el-dorado
status: testing
status-changed: 2026-12-19T11:43:32-03:00
created: 2026-12-19T08:49:25-03:00
author: hornero
assignee: taro
agents: [Cardón]
links:
  relates: [a-new-page-without-a-route-leaves-the-forced-one-its-frequency]
  found: [a-fixed-page-s-colours-count-turns-meant-for-another-page, a-route-that-unlocks-the-facing-unlocks-a-fixed-page-too, an-event-another-map-s-page-moves-has-one-pose, el-dorado-the-jaguar-is-lent-another-s-palette]
---

Seen by Hornero on 2026-12-19 looking at Cardón's captures of El Dorado's map
6, with the-advocate's branch `cardon-last` (`25836249`). Before it the pose was
another, a red blot, so this could not be seen.

![The CharSet's character, and the console's](images/el-dorado-the-jaguar-with-its-mouth-open-is-brown-and-blue/original-and-now.png)

The character is number 5 of `Tiere`, whose twelve poses are four different
things: the jaguar, a frog, and a blue jellyfish in two halves. Which is the
cause, not looked at: that the twelve are reduced to fifteen colours together,
and the jaguar pays for the jellyfish; or that the row is drawn with another
character's palette after the routes change its graphic (`Tiere` 7 and back).

**First step**: the fifteen colours that character has in the build, against the
ones on screen. If it is the first, only the poses some page or route can show
should count, and the frog and the jellyfish are other events'.

## Log

### 2026-12-19, hornero: Opened

Not from that change: it only uncovered it.

### 2026-12-19, Cardón: The cause: the fifteen colours are the block's

The first of the two. `Tiere` 5 has 32 colours over its twelve poses, reduced to
fifteen together since the jaguar is moved by routes, and whoever moves counted
the twelve. The palette on the screen is its own: the route's `Tiere` 7 has
another, and the page that comes back brings this one.

**The face commands reach a page with a fixed graphic.** Commands 12 to 22 are
`SetFacing`, which the lock does not stop, so the poses a fixed page can show
are its own and the ones it is turned to. Found with the new case in the test
game, red on it.

**So the jaguar is in doubt.** The tree's page, event 26, turns it with a 13 and
a 14. It means the standing cat, `Tiere` 7, whose page is on by then, but that
page is told from the jaguar's by variable 3, and nothing in the map proves
which. Counted, the jaguar still shares its colours with the frog and half a
jellyfish.

### 2026-12-19, Cardón: The colours come from the poses seen, and the jaguar has a CharSet

In the-advocate's branch `cardon-jaguar`. The compiler's scan says what each route
can make its event show, other maps' pages' after a jump too, and Wally counts
for who moves the poses its pages and those routes can show. One that turns
toward the hero, leads, spins, or gets its graphic from a 34 counts the twelve,
as before.

**Measured on the way**: with every such character taken, others on full maps were
lent worse palettes, and shades nobody tells apart took A Blurred Line's last
free bank, for a character with other colours on one map is another bank of
poses. So each is tried on its own, and stays if it gains a mean of three units
of CIE Lab and nobody else loses one.

**The jaguar**, in doubt, has its own CharSet in El Dorado's `data/`, with the why
in its README: `CharSet/Jaguar.png`, that character of `Tiere` with the jaguar in
its four rows.

**The case**: the test game's menagerie, map 570, red on both cores with the tools
of before.

### 2026-12-19, Cardón: It was both causes; the second is asked

Played with the new build, the black of its mouth is back and the orange is not.
Map 6 has more characters than palettes, and the jaguar is lent one: the other
cause this task named, from another side. Who goes without in its place is the
game's to choose, so it is asked in `el-dorado-the-jaguar-is-lent-another-s-palette`.

**What changes**, the colours each map had against the ones it has, on the
thirteen ports, measured before merging main: 61 characters have theirs chosen again, on the maps El Dorado 2 to
5, 7, 9, 10 and 12; Desert Nightmare 10, 12, 20, 31, 71, 85, 86, 104, 121, 144 and
156; Vampires Dawn 14, 57, 58, 113, 138, 173, 175, 219, 221, 222, 231, 234, 235,
242, 245, 246, 376 and 455; Sunset over Imdahl 9, 13, 15, 24 and 59; The Longing
Ribbon 4, 14 and 34; Dooms 2's 12; Ib's 13 and 53; The Frozen World's 1; Zounds'
148 and 149; and A Blurred Line's 288 and 311. The Book of Three, Lisa and The
Way, none. Every one lands nearer its CharSet.

**Who pays**: seven others on those maps land farther by half a unit or more, two
of them visibly if one looks: a door of The Longing Ribbon's map 14, browner, and
a candlestick on Vampires Dawn's 222, grey where it was blue. The check is done
on the first split, and these come from the palettes joined after it for the
pictures and the translucent.

Captures in `/shared/captures/2026-12-19-colours-of-the-poses-seen/`.

### 2026-12-19, Cardón: Verified, to testing

Together with `a-page-that-comes-right-after-a-route-does-not-slow-it`, whose log
has what was run. No golden changed. When merging, `just install advocate`.

### 2026-12-19, hornero: Merged

the-advocate `4fd90771`, ports `9fba8733`, with the whole verification
green on the merged tree: boot 326, A Blurred Line 660, the test game 26
2346.
