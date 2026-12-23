---
name: "Frozen World: plates in the battle are drawn with other colours"
description: "On the battle screen, map 1, thirteen of the plates —Fire's among them— are drawn with another graphic's palette: on the cursor after picking them in the grid, and on the battle's events that show them; Fire's flame comes out grey instead of orange"
type: bug
status: testing
status-changed: 2026-12-23T09:15:51-03:00
created: 2026-10-19T19:06:32-03:00
author: carpintero
agents: [Carpintero, cardon, Chajá]
assignee: taro
links:
  found-in: [frozen-world-the-cursor-keeps-the-wrong-graphic]
  found: [the-longing-ribbon-some-maps-draw-the-hero-s-looks-in-others-colours, ib-a-character-is-drawn-in-five-colours-to-make-room-for-the-timer]
---

Seen by Carpintero on 2026-10-19 in an emulator, with the-advocate
`carpintero-cursor-graphic` (on `52d564ca`) and the ports on `1869b99`,
while fixing
[`frozen-world-the-cursor-keeps-the-wrong-graphic`](frozen-world-the-cursor-keeps-the-wrong-graphic.md).
Not seen by taro yet: until that fix the cursor showed another graphic
altogether.

**What is seen**: in the battle's command grid (map 3), pick the Fire
plate (`Plates2 4`, the grid's slot with switch 92); the battle screen
(map 1) shows the cursor as the plate, but its flame is grey and tan where
the grid draws it orange and yellow. A side-by-side capture is in
`/shared/captures/2026-10-19-frozen-world-cursor/`.

**Why, from the build**: `converter.log` of The Frozen World's release
says map 1 has 37 graphics "without a palette of their own, drawn with
someone else's" —29 before the fix—, thirteen of them plates: `Plates1 5`
and `7`, `Plates2 3` to `7` and `Plates3 1` to `6`. Five of them were in
that list before, for map 1's own event pages (`Wyrm's Flame Breath`,
`Wizard1's FireSpell`…); the other eight came in with the plates the
grid's pages give the hero there. Not measured further: why they do not go
in the leaders' palette with colours of their own, like the graphics only
the hero shows.

**How to reproduce**: as `test_the_battle_shows_the_plate_picked` in the
ports' `tests/test_frozen_world_cursor.py` gets to the battle, with switch
92 instead of 6: switches 92 and 171 on, variable 30 at 99, jump to map 3
at (9,4) and press A.

## Log

### 2026-11-24, Cardón: to todo

A bug against the original with a capture (Fire's flame grey where the
grid draws it orange), still unexplained: no commit since 2026-10-19 names
Frozen World's plates or palettes (the-advocate's log). The task is
finding why those thirteen graphics do not get colours of their own on map
1 and giving them those; if it turns out map 1's palettes are full and
another graphic would lose colours instead, that trade is a question for
taro then.

### 2026-12-23, Chajá: why, and no palette is missing

Measured again on the-advocate `249556c3`: map 1 asks for the colours of some
sixty graphics with seven sprite palettes, and lends thirty-nine, fourteen
plates among them. Two reasons, neither a palette that is missing:

* **The cursor's plates had no slot.** A graphic only the hero shows goes in
  the leaders' slot, with colours of its own the console uploads. On this map
  every leader is an event too —Lutine, Borto and the wizard stand in the
  fight—, each with a palette of the map's, and there is no slot: the plates
  went last, among the map's, when the seven were full. But the wizard has
  five colours, and a plate three to nine: each one fits beside his.
* **Eight of them counted also as events' that nobody ever sees.** `Wyrm's
  Flame Breath`, `Wizard1'sFireSpell` and the rest wear a plate on their
  first page and have a second with no condition and no graphic, which always
  hides it. In RM2k the plate is a mark for the editor.

So nobody has to lose colours: a page that can never show draws nothing, and
the hero's looks go beside a leader that leaves room, or in a slot of their
own, only where nobody of the map pays. It is not this game's alone: The
Longing Ribbon lent the girl's nightgown and her other shapes on some forty
maps, and The Way the hero's poses. Branch `chaja-plates` in the-advocate, the
ports and the book.

### 2026-12-23, Chajá: every plate in its colours, and what it does to the rest

![Each plate in EasyRPG, before and after](images/frozen-world-plates-in-the-battle-are-drawn-with-other-colours/the-cursor-s-plates.png)

Four changes, in the-advocate's `chaja-plates`:

* **A page RM2k can never show looks like the page that hides it**
  (`looks_of`, in `rm2k/rules`): no row, slot, palette or pose bank for it.
  Two of the thirteen ports have such pages by the dozen, this game and The
  Longing Ribbon.
* **The hero's looks, where no leader's slot is free for them, go beside a
  leader that leaves room, or share a slot of their own** (`Looks` in Wally's
  split), if nobody of the map is drawn farther from its colours by more than
  is not seen, nobody is left out and no palette more is taken.
* **The entries the palettes leave free go to the colours the lent ones miss
  most** (`fill`), where no timer, rain, sand, picture or gold window may want
  them.
* **A leader that shares a palette with another uploads the two's colours**;
  no port has such a pair today.

Shown red first: the four tests of the split and of the events, and
`test_the_battle_shows_every_plate_in_its_colours` in the ports, thirteen
plates of thirteen wrong by 133 to 256 of 256 pixels. Now all are their
CharSet's, pixel for pixel. The golden of the Fight plate changed with it, in
its own commit.

**Map 1**: from thirty-nine graphics lent a palette to twenty-four, and most
of those closer to their own colours; none farther. The game gains a bank.

**The other ports**, built before and after: A Blurred Line, Vampires Dawn,
Sunset Over Imdahl, El Dorado, Dooms 2, Lisa the First and Zounds are byte for
byte the same. Ib loses a hidden event of map 41, and nothing else. On The
Way, Desert Nightmare —map 119 lends nobody a palette any more— and The Book
of Three nobody is farther from their CharSet by more than 0.4 of a unit of
CIE Lab, and many are closer. **The hidden pages do cost somebody on The
Longing Ribbon**, because the palettes are handed out in another order: maps
33, 80, 83 and 94 draw a piece of furniture 6 to 9 off, 33 a statue too, 94
and 95 the heroine's other looks 6 to 12, and 95 its big creature in four
colours, 16 off, which is the timer's doing and has its draft. Over the whole
game, by one unit or more, ninety-four graphics land closer and those fifteen
farther. In
exchange 54, 59, 65, 76, 86, 96 and 97 get back their battle animations, and
the maps that lend go from 50 to 31. On 54 the animation's box leaves six
slots for nine events.

Captures: `/shared/captures/2026-12-23-frozen-world-plates/`.

### 2026-12-23, Chajá: what was run

With the-advocate `chaja-plates` before merging main (`a209018c`) and the
ports `9e5b40d2`:

* the crates' tests, `just rust-test`: green;
* the test game: 2661 passed and 2 red, both cores of
  `test_a_hero_given_a_graphic_is_drawn`: the cartridge whose leader has no
  picture, where the king was lent a palette and now has his CharSet's reds
  and golds. It is the slot of the hero's looks on the screen; its golden
  changed in its own commit, and the test passes;
* A Blurred Line's suite: 660 passed;
* the ports' tests: Frozen World, The Longing Ribbon and The Way 84, Vampires
  Dawn 97, the rest 439; one of Zounds' asked for the audit core I had not
  given it, and passes with it.

After merging main, only what is said in the report was run again. No test
looks at The Longing Ribbon's looks on its own maps: they were looked at on
two of them, forced by hand (the captures).

### 2026-12-23, Chajá: nobody pays on The Longing Ribbon either

![The fifteen that got worse and the fifteen that improved most](images/frozen-world-plates-in-the-battle-are-drawn-with-other-colours/the-longing-ribbon-worse-and-better.png)

Hornero held the push for the fifteen graphics of The Longing Ribbon that got
worse. There was a generic way, and it is in (`e2289070`): the palettes go
first come first served, and dropping the hidden pages had moved the turns.

* A hidden page's graphic that a route gives somebody keeps the turn of its
  page. Thirteen of the fifteen.
* Where somebody is still drawn farther than with all of them in place, by
  more than `SEEN_PAID`, they keep it. Map 95.

Measured again on the converter's split of its 112 maps: **nobody farther by a
unit or more, and seventy-five closer**, instead of ninety-four; the seven maps
that got back their battle animations keep them, and so does map 54 its nine
events for six slots. The Frozen World is as it was: twenty-four lent on map 1,
and its cursor's tests pass.

Run after this change: Wally's tests, clippy, both games' builds, and
`test_frozen_world_cursor.py`. **Not run**: the suites, nor the builds of A
Blurred Line, Ib and Zounds, which have one hidden page with a graphic each.

### 2026-12-23, hornero: In main

the-advocate `3be13c2e`, ports `2c56772d`. On the merged tree: the test game, 2679; ABL's suite, 660; just test, rust-test and
lint; the ports' boot, 643. All green.

One cost, said by the build and not seen on the screen: The Longing Ribbon's map 54 gets its battle animations' box back,
and with it its cache has 6 slots for the up to 9 events that start on the screen: the furthest from the hero wait.
