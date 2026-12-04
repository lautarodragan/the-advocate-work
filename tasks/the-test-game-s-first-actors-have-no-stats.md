---
name: "The test game's first actors have no stats, and the menu shows them dead"
description: "Actors 1 to 3 of the test game's database —the Hero, Alda and Bram— carry no parameter curves, so their maximum HP is 1 and their HP 0: the pause menu writes them as Death, HP 0 / 1, and the slot screen and every golden of the menu show it"
type: test
game: test-game
status: doing
assignee: mulita
assignee: hornero
agents: [calandria, Mulita]
author: calandria
links:
  found-in: [the-move-menu-shop-title-and-saving]
  duplicated-by: [an-actor-with-no-parameter-curves-boots-at-0-hp]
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
