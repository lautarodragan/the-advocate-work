---
name: "The test game's first actors have no stats, and the menu shows them dead"
description: "Actors 1 to 3 of the test game's database —the Hero, Alda and Bram— carry no parameter curves, so their maximum HP is 1 and their HP 0: the pause menu writes them as Death, HP 0 / 1, and the slot screen and every golden of the menu show it"
type: test
game: test-game
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-29T22:01:38-03:00
assignee: taro
agents: [calandria, Mulita]
author: calandria
links:
  found-in: [the-move-menu-shop-title-and-saving]
  relates: [an-actor-with-no-parameter-curves-boots-at-0-hp]
---

Seen by Calandria on 2026-11-29, doing
[`the-move-menu-shop-title-and-saving`](the-move-menu-shop-title-and-saving.md),
on the-advocate `calandria-move` (from `fc1845ae`), in the test game's
`release`, snes9x: boot, the pause menu on the meadow.

**What is seen**: the Hero's row says "Death", "HP 0 / 1", "MP 0 / 0"; with
Alda in the party, hers the same. Wren and Bartholomew, actors 11 and 12,
who carry curves, say "Normal" and their HP.

![The pause menu with Alda and the renamed Hero, both "Death", HP 0 / 1](images/the-test-game-s-first-actors-have-no-stats/menu.png)

**Why**: `src/db/actors.json` gives actors 1 to 3 no `parameters`, and a
Ditto exact dump leaves out what holds its default, so they have none:
RPG Maker's editor always writes the six curves. Zoë, Ivo and Una (4 to 6)
carry one value each, for level 1.

**What to do**: give actors 1 to 3 curves, as the editor would —fifty
values each—, and move the goldens that show the menu
(`screen-letters-menu`, `renamed-menu`, `journal-menu`,
`journal-back-to-the-menu`, the slot screens with the Hero's level) in
their own commit. Nothing reads their HP today; a battle with the Hero
would.

## Comments

### 2026-11-30, tijereta: what Tijereta measured

Measured by Tijereta on 2026-11-30, on the-advocate `tijereta-move2` (from `a79d5543`), in `release`, snes9x, while moving `test_heal.py`:

* right after the title's "New Game", `FAR_HP` of the Hero is 0, and `rules.maxima(1)` says 1; a `FullHeal [0, 0]` gives him 1;
* a `ChangeHP [1, 1, 1, 0, 999, 0]` —999 off, not lethal— leaves him at 0, where RM2k's `Game_Battler::ChangeHp` leaves `max(1, hp - 999)`, 1: a 0 that is not the Death condition is not dead. So `hp_initial_set` (`runtime/level.s`) copies a 0 from `actor_hpmax` for an actor with no curve, where `FullHeal` takes 1.

The test game's `test_change_hp.py` leaves the Hero out for this reason. With curves on actors 1 to 3 none of this is reachable; whether the ROM should take 1 for a missing curve, as RM2k does, only matters for a hand-written database.

### 2026-12-04, Hornero: promoted and taken for Mulita

Promoted by Hornero at taro's request: verified (Calandria's capture, Tijereta's
measure), the fix is the curves the editor always writes, and what it
changes is the test game's goldens, no port's look.

## Log

### 2026-12-04, Mulita: the curves

On the-advocate `mulita-tests`, from `28a430d7`, with the global tools.
Actors 1 to 3 of `test-game/src/db/actors.json` carry the six curves,
fifty values each, as the editor writes them; straight lines, each actor
its own shape:

| | max HP | max SP | attack | defense | spirit | agility |
|---|---|---|---|---|---|---|
| Hero | 40 +10 | 10 +3 | 10 +2 | 7 +2 | 4 +2 | 8 +2 |
| Alda | 30 +8 | 20 +5 | 6 +1 | 5 +1 | 12 +3 | 10 +2 |
| Bram | 60 +14 | 4 +2 | 12 +3 | 12 +3 | 5 +1 | 7 +2 |

(level 1, and what each level adds.) Fen and Nobody, 13 and 14, still
have none: the task names 1 to 3, and no case reads their stats.

Two tests read the Hero's numbers and moved with them:

* `test_actor_stats.py`: the case `actor-stats` read his parameters over
  curves of zeros —the Sword's 5, 7, 9 and 11 over the clamp to 1—; at
  level 3 his curves are 14, 11, 8 and 12, so with the Sword 19, 18, 17
  and 23, four different numbers, so a column read for another is red.
  What it no longer reaches is the ROM's clamp of a zero curve to 1: no
  case the tests read has an actor without curves.
* `test_change_hp.py` brings the Hero back: a `ChangeHP` of 15 off the
  party before the `FullHeal`, into variable 2297, which has to be his
  maximum less 15. Both pass, in both cores.

### 2026-12-04, Mulita: the goldens

The whole test game with the curves: the reds were only menu goldens, in
three rounds (a test stops at its first red golden). **17 moved**, all
looked at, and bsnes agrees with snes9x at 15 bits in every one:
`debug-screen-menu-option`, `debug-screen-back-to-menu`,
`items-tea-choice-0` and `-1`, `journal-menu`,
`journal-back-to-the-menu`, `menu-a-who`, `-2` and `-3`, `menu-cursor-0`,
`-2` and `-quit`, `menu-hp`, `menu-saved`, `menu-without-save`,
`picture-menu-open` and `renamed-menu`. In each, the Hero's block goes
from "Death, HP 0 / 1, MP 0 / 0" to "Normal, HP 40 / 40, MP 10 / 10";
in `renamed-menu` Alda's too (30 / 30, 20 / 20); in `menu-hp`, after the
fire-eater's 57, the Hero is at 1 / 40 —not lethal, RM2k's 1—, which
`test_pause_menu.py`'s `SINGED` now checks. Nothing else in any frame
moves. `screen-letters-menu` did not move (it shows Zoë) nor the slot
screens (the Hero's level is still 1).

Before, after and difference, with a contact sheet:
`/shared/captures/2026-12-04-test-game-actors-stats/`.

**`hp_initial_set`**: Tijereta's comment above, the ROM's 0 for an actor
with no curve where RM2k takes 1, is not fixed here. It is still there
with Fen and Nobody, 13 and 14, who have no curves: Fen boots at 0 HP with
a maximum of 1. Tijereta's draft for it,
[`an-actor-with-no-parameter-curves-boots-at-0-hp`](an-actor-with-no-parameter-curves-boots-at-0-hp.md),
closed as a duplicate of this one, is a draft again, its link now
`relates`.

### 2026-12-04, Mulita: to `testing`

Branches `mulita-tests` in the-advocate and in the ports. Nothing to
install when merging: the only change outside `test-game/` and the ports'
tests is comments, in `runtime/encounters.s` and
`rm2k-snes/events/src/compile.rs`. ABL's whole suite green; the test
game's whole suite once with every change, at the end.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
