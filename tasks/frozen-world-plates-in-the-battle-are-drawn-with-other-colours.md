---
name: "Frozen World: plates in the battle are drawn with other colours"
description: "On the battle screen, map 1, thirteen of the plates —Fire's among them— are drawn with another graphic's palette: on the cursor after picking them in the grid, and on the battle's events that show them; Fire's flame comes out grey instead of orange"
type: bug
status: doing
author: carpintero
agents: [Carpintero, cardon, Chajá]
assignee: chaja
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
