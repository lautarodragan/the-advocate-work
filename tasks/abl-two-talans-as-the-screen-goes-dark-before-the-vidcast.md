---
name: "ABL: two Talans as the screen goes dark before the vidcast"
description: "On map 44 the party's Talan appears under the event that is Talan while the screen is still going dark, for the last frames before the Teleport to map 45"
type: bug
game: abl
status: testing
status-changed: 2026-12-24T16:25:24-03:00
created: 2026-12-24T12:10:11-03:00
author: taro
assignee: taro
agents: [Calandria]
---

Reported by taro on 2026-12-24; it is not new. The frames:
`/shared/bug-reports-etc/abl/talan-appears-early-before-fadeout`.

> el cuadro importante es 204939. en ese aparecen dos Talans a la vez en pantalla. Referencias relevantes: `Map 0044 "Talan Stats", event 0004 "EV0004" at (19, 14)`, `Map 0044 "Talan Stats", event 0001 "Talan" at (10, 7)`, `Map 0040 "Boss Wick's Den", event 0007 "EV0007" at (42, 47)`. Creo que lo que ocurre es que el Talan (héroe) aparece mientras el Talan (NPC) se muestra. No sé si ocurre en el original o no. `Map 0044 "Talan Stats", event 0004 "EV0004" at (19, 14), page 1, line 87: Tint Screen: (R70,G60,B50,S0), 0.4s (Wait)` me hace sospechar que sí — ese tint no oscurece la pantalla completamente... si es así, arreglémoslo en los datos directamente

![frames 204938 and 204939, brightened: one Talan, then two](images/abl-two-talans-as-the-screen-goes-dark-before-the-vidcast/204938-and-204939.png)

Lines 88 to 90 of the page, right after the tint: DummyHero leaves the party,
Talan joins it, and the Teleport to map 45, whose fade-out is where he is
seen.

## Log

### 2026-12-24, Calandria: the game's own, and fixed in its data

**RPG_RT 2000 shows the second Talan too**, seen frame by frame under Wine from
line 83 on: one Talan while the tint of line 87 goes, two from the frame after it
ends and for the whole fade of the Teleport, some thirty frames, and map 45 fades
in with Talan already there.

**The edit**, `abl/data/maps/Map0044.json`: `EraseScreen` before the party's
change and `ShowScreen` after the Teleport, both with the transition the Teleport
would use. In RPG_RT the fades last the same and map 45 opens with Talan. Moving
only the party's change after the Teleport was tried first and is worse: on map 45
he is not there until the fade-in ends.

Map 45 expects Talan leading, alone, and gets it: its page moves the hero from the
first command and takes him out at the end.

**Map 40's event 7 does not have the fault.** Its page 1 only takes people out
before its Teleport to 42, and DummyHero joins after it; pages 3 to 5 do not
touch the party.

`tests/abl/test_the_vidcast.py`: from the page's own commands, Talan is in the
party on map 44 only with the screen black, and leads on 45. Red with the game's
page.

### 2026-12-24, Calandria: the list of what the port changes, in the book

![The fade before the vidcast, three times brighter: two Talans in the original, one in the port](images/abl-two-talans-as-the-screen-goes-dark-before-the-vidcast/original-and-port.png)

taro's: a page per game in the book. ABL's is `src/ports/abl/changes.md`,
"What the port changes", taken from the difference between what `just dump`
writes and the committed `data/`: maps 3, 13, 18, 32, 105 and 1000 and ChipSets
53 to 57 before this one, and all of them were already in `data/README.md`,
which now only says where the whys are. The other games' pages are for another
task.

### 2026-12-24, Calandria: coded

Branch `calandria-leader` in the-advocate (`152b3646`), the ports (`7b8f1bc4`) and
the docs, with `main` merged. Whole on that tree and green: the test game, ABL's
suite with no golden changed, the ports' build and boot, `just rust-test`, `just
test` and `just lint`. To install when merging: `just install advocate`.

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 2ee542dd, the ports 29488b18.
