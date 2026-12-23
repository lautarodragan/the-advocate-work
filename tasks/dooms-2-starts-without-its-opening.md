---
name: "Doom's Day 2 starts without its opening"
description: "Map 1's automatic page —the warning, Will's introduction, the question about the player's name— is left out whole for its one EnterHeroName: the game starts with the hero standing in the room"
type: bug
status: testing
status-changed: 2026-12-18T13:57:23-03:00
created: 2026-12-18T09:56:04-03:00
author: calandria
agents: [Calandria]
game: dooms2
assignee: taro
links:
  found-in: [ib-the-word-panels-ask-for-a-name]
  relates: [ib-the-word-panels-ask-for-a-name]
---

Found by Calandria on 2026-12-18, at the-advocate `bcf3e762` and the ports
`ddc61b14`, counting who uses the name screen for
[`ib-the-word-panels-ask-for-a-name`](ib-the-word-panels-ask-for-a-name.md).
Read in the data and in `culprits.json`, not played.

**What the game does.** Map 1, event 1, page 1, automatic, thirty commands:
the warning about the content, "What was your name again?", the name screen
on actor 8, and three boxes more that call the player by that name and say
how to choose a chapter. At its end it turns on switch 5.

**What the port does.** `EnterHeroName` does not compile and is the page's
only culprit, so none of it shows.

**What would bring it back without the screen**: skipping the command,
noted, as others not done yet are, and calling the player by the
database's name, "Player". It is safe only for an actor whose name no branch
asks about: for one that is asked, the page has to stay out, or it would
always say no. `typed_actors`, in the event compiler's indices, already
stops such a branch, so Ib's panels would not change.

## Log

### 2026-12-18, hornero: Waits for the name screen

Stays a draft until taro answers in `ib-the-word-panels-ask-for-a-name`: with
the screen, this page comes back by itself; without it, what goes in is the
skipped command described above.

### 2026-12-18, hornero: It comes with the name screen

Promoted by Hornero: taro chose the whole name screen, and this page comes back with it. Closed there.

### 2026-12-18, Calandria: The opening shows whole

Done by [`ib-the-word-panels-ask-for-a-name`](ib-the-word-panels-ask-for-a-name.md):
with the name screen the page compiles. Played from the title, with "Ana"
typed:

![The opening, box by box](images/dooms-2-starts-without-its-opening/opening.png)

The warning, Will's introduction, the question, the screen, the name in Will's
mouth and as who speaks, and the choice; at its end switch 5 is on and the
player has control on map 1. The ports' `test_dooms2_opening.py`, on both cores,
compares the screen and the two boxes with the name.

### 2026-12-18, hornero: Verified on main

the-advocate `2d53a4ba`, ports `582000d5`, pushed: lint; `just test`, 38; the
ports' boot, 309; A Blurred Line's suite, 660 passed and 2 skipped; the test
game, 2,113 passed. It goes in the builds of 2026-12-18.
