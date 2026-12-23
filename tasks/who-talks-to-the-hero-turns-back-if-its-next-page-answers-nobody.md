---
name: "Who talks to the hero turns back if its next page answers nobody"
description: "An event turned to the hero gets, with its page still running, one that draws the same and has no trigger or no commands: RM2k leaves it facing him until the page ends, and the console turns it back at once"
type: bug
status: testing
status-changed: 2026-12-19T17:34:57-03:00
created: 2026-12-19T14:43:49-03:00
author: cardon
assignee: taro
agents: [Cardón]
links:
  found-in: [a-page-that-starts-to-fix-the-facing-does-not-turn-who-it-comes-to]
---

Found on 2026-12-19 in the test game's barracks, map 610, with the-advocate at
`4dd5b901`, on both cores; and in RPG_RT, under Wine, with the runtime of 2015.

*Private* faces down, and turns up to the hero who talks to him. Half a second
into his page a switch brings him another with the same character and pose, which
fixes nothing. RPG_RT leaves him facing the hero until the page ends. The console
does too if that second page answers to the action key and has commands; with
neither, it turns him down as the page comes.

**The cause**: `turn_check`, in `runtime/turn_toward_hero.s`, undoes the turn if
the new page "does not turn", bit 7 of its +31. That bit says two things at once:
that the page fixes the direction, where RM2k does turn it, and that it is not one
an action or a touch starts, where RM2k leaves it.

**To reproduce**: in `Map0610.json`, take the trigger and the commands from
*Private*'s second page: `test_who_talks_to_the_hero_faces_its_new_page` is red.

The ports were not searched for it.

## Log

### 2026-12-19, Cardón: opened as a draft

Found writing the barracks' case; not fixed.

### 2026-12-19, hornero: Promoted to todo

Promoted by Hornero: reproduced on the console and in RPG_RT, with its cause.

### 2026-12-19, Cardón: RPG_RT leaves him, whatever way he is drawn

**RPG_RT first**, under Wine, on a new map of the test game, the gatehouse, 630: four
around the hero who turn to him, and get in the middle of their page one that draws
the same and has neither trigger nor commands. Who stands still, who a route can
move and who steps in place go on facing him until the page ends. Who gets one that
fixes the direction turns back as it comes.

![RPG_RT: turned, with the new page, and after](images/who-talks-to-the-hero-turns-back-if-its-next-page-answers-nobody/gatehouse-rpg-rt.png)

In the-advocate, branch `cardon-items`. The page table says now what a page draws, its
+30 and +31, also if nobody turns on it; and one that faces its own way carries a pose
that matches none, $F. `turn_check` compares those and leaves bit 7 alone. No byte is
added to the ROM.

Red on both cores with the tools of before, but the one that fixes the direction,
which is the control.

**In the ports**, looking for events whose page the hero starts and that bring, with
something left to do, one that draws the same and has no commands: El Dorado's
astronaut, map 5, event 38, who turned his back for the half second before he is
sent on a route. The Longing Ribbon's gate on map 18 is sent on its route that same
tick, and its chair on map 33 has a route of its own: neither should change. Nobody
else, by a switch or a common event called from the page; what another event changes
meanwhile was not looked for.

![El Dorado's astronaut, before above and now below](images/who-talks-to-the-hero-turns-back-if-its-next-page-answers-nobody/el-dorado.png)

Every ten ticks from the A. Captures in `/shared/captures/2026-12-19-items-in-battle/`.

### 2026-12-19, Cardón: Verified with the other of the two, to testing

Both together, with main merged —the-advocate `f31deb27`, the ports `69c98489`—:
`just lint`, `just test` (41 passed), `just rust-test` (1588), the test game (2509),
the thirteen builds, `just boot` (326) and A Blurred Line's suite (660). No golden
changed. After the builds, `boot` and A Blurred Line only the test game and two
fixtures of `rm2k-snes-mapdata` changed.

**The room**: no port loses a bank. `FAR2` takes 39 bytes more, for the items; the
tightest there is A Blurred Line, with 1017. Banks 0 and 1 are the same.

Branch `cardon-items` in the-advocate, the ports and the book. When merging, `just
install advocate`. Captures in `/shared/captures/2026-12-19-items-in-battle/`.

### 2026-12-19, hornero: Merged

the-advocate `7df4affd`, ports `bb12af12`, with the whole verification
green on the merged tree: boot 326, A Blurred Line 660, the test game 2509.
Not in the builds delivered on 2026-12-19.
