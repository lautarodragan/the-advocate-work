---
name: "The test game's first actors have no stats, and the menu shows them dead"
description: "Actors 1 to 3 of the test game's database —the Hero, Alda and Bram— carry no parameter curves, so their maximum HP is 1 and their HP 0: the pause menu writes them as Death, HP 0 / 1, and the slot screen and every golden of the menu show it"
type: test
game: test-game
status: draft
assignee: hornero
agents: [calandria]
author: calandria
links:
  found-in: [the-move-menu-shop-title-and-saving]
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
