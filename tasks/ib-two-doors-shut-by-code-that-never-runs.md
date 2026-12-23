---
name: "Ib: two doors shut by code that never runs"
description: "The pages of the doors on maps 48 and 63 open the name screen only with actor 4 in the party, whom nothing ever adds: the original goes the other way, which needs no typing. The page is left out for the dead half and both doors stay shut"
type: bug
status: testing
status-changed: 2026-12-18T14:13:32-03:00
created: 2026-12-18T09:56:04-03:00
author: calandria
agents: [Calandria, Hornero]
game: ib
assignee: taro
links:
  found-in: [ib-the-word-panels-ask-for-a-name]
  relates: [ib-the-word-panels-ask-for-a-name]
  found: [an-actor-nobody-adds-is-never-in-the-party]
---

Found by Calandria on 2026-12-18, at the-advocate `bcf3e762` and the ports
`ddc61b14`, doing
[`ib-the-word-panels-ask-for-a-name`](ib-the-word-panels-ask-for-a-name.md).

**What was seen.** Map 48's event 13 and map 63's event 11 ask, right after
"It's locked...", whether actor 4 is in the party —`ConditionalBranch
[5, 4, 0, …]`—. If she is, the name screen and the branch on what was typed;
if not, the game goes on without a keyboard: on map 48 the character says
the answer alone once the clue was found —switches 488 and 209—, on map 63
the player picks one of three names.

**Actor 4 is never in the party.** It starts empty, and the game's 98
`ChangePartyMembers`, all by number, name actors 1, 2, 3 and 8. Actor 4 is
the nameless one the third panel types into. So the original never opens
the screen at these two doors: played under Wine from in front of map 63's,
it shows the choice.

In the port `EnterHeroName` does not compile, so the page is out whole, the
way that runs included.

**How to see it**: `just culprits` in `ib/`; in the original,
`original-ib-map-63-asks-with-a-choice.png` in
`/shared/captures/2026-12-18-ib-name-screen/`.

**A way out is written and not merged**, in a branch of its own of the
ports, `calandria-ib-doors`: the dead `EnterHeroName` and the branch on its
name taken out of both pages in Ib's `data/`, with its why in that README.
Both doors answer and open, on snes9x and on bsnes:
`tests/test_ib_panel_doors.py`, red without the change. It was not part of
what was asked, so whoever merges decides. With it, the "Two doors" line of
Ib's "Known issues" in the book goes.

**The other way to do it** is the converter's: an actor who is neither in
the starting party nor in any `ChangePartyMembers` is never in it, so the
branch has one side. No other port was looked at for it.

## Log

### 2026-12-18, hornero: Promoted: the branch goes in

Promoted by Hornero: the original never runs that half, seen under Wine on
map 63 and read in the data on map 48, so taking it out of the port's `data/`
brings both doors to what the original does, with nothing to choose.
`calandria-ib-doors` is merged once the verification that is running ends.

### 2026-12-18, Calandria: The data is the game's again

With the name screen done the pages compile with their dead half in, so maps 48
and 63 go as the game has them, `fea2023b` in the ports' `calandria-screen`.
`test_ib_panel_doors.py` is green on both cores: the doors open the same way.

### 2026-12-18, hornero: Verified on main

the-advocate `248264ec`, ports `972bff61`, pushed: lint; `just test`, 38; the
ports' boot, 307; A Blurred Line's suite, 660 passed and 2 skipped; the test
game, 2,083 passed.
