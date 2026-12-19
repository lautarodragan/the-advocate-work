---
name: "Who talks to the hero turns back if its next page answers nobody"
description: "An event turned to the hero gets, with its page still running, one that draws the same and has no trigger or no commands: RM2k leaves it facing him until the page ends, and the console turns it back at once"
type: bug
status: doing
author: cardon
assignee: cardon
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
