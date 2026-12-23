---
name: "ControlVars: from an item count"
description: "A variable set from the number of an item held (operand kind 4) does not compile: Book of Three 5, Frozen World 13 (the use-item menu), Vampires Dawn 47"
type: feature
game: book-of-three
status: testing
status-changed: 2026-10-14T22:44:50-03:00
created: 2026-10-14T20:30:28-03:00
assignee: taro
author: calandria
agents: [Tijereta, Mulita]
links:
  relates: [book-of-three-reraise-and-eilonwy-dont-compile, changeitems-and-changemonsterhp-by-a-variable, controlvars-multiply-and-divide, vampires-dawn-summons-dont-compile, variables-in-a-choice-option-and-before-an-input-number]
---

Seen by Calandria on 2026-10-14, with the-advocate `14e200fc` and the ports
`f775b66`, measuring what The Book of Three and The Frozen World leave out
([research](https://lautarodragan.github.io/the-advocate-docs/progress/book-of-three-and-frozen-world.html)).

**What is seen** (not played):

* Book of Three: map 89, event 2, page 1 (sets a variable from the number of
  Denner's Tails, item 126), and common event 21, `Eilonwy's Upgrades`
  (parallel; it counts the Essences of Fire, Water, Thunder and Life, items
  128 to 130 and 237). The second is already in
  [`book-of-three-reraise-and-eilonwy-dont-compile`](book-of-three-reraise-and-eilonwy-dont-compile.md).
* Frozen World: map 14, "Use Menu", events 3 to 7: five pages that count the
  consumables ("have \V[0103]"). The map is part of the combat, which is not
  in the cartridge for other reasons.

**Where it stops**: `CONTROL_VARS` in `compile.rs` takes the operand kinds
constant, variable, random, "other" (gold and timer), an actor's HP and SP,
and a character's cell. Kind 4, "item count", falls to the last `else` and
does not compile. The inventory is `FAR_ITEMS`, one byte per item, so the
data is already there.

**Uses in the eight dumps**: Book of Three 5, Frozen World 13, Vampires Dawn
47 (its summons, see
[`vampires-dawn-summons-dont-compile`](vampires-dawn-summons-dont-compile.md)).

## Log

### 2026-10-14, Tijereta: done

From the-advocate `51f05d7c` and the ports `5272c1e`, branches
`tijereta-controlvars`.

* **The compiler** takes operand kind 4 with both of
  `ControlVariables::Item`'s counts: 0, carried (items 1 to ITEMS_N - 1, the
  ones the inventory holds; `FAR_ITEMS` is indexed by the RM2k number, so no
  id-to-index table is needed), and 1, equipped (any number; 0 counts the
  empty slots, the RPG_RT quirk easyrpg keeps). The eight dumps only use the
  first.
* **The ROM**: `var_item_count`, in `runtime/variable_arithmetic.s`: the
  inventory's byte, or the five equipment words of each party member.

**Tests**: `an_item_count_compiles` in the event compiler (red before);
ABL's `test_a_variable_from_an_item_count`, case `variables-item-count`:
carried, added to a variable, not carried but equipped, equipped, and the
empty slots, against the party's equipment read from RAM. Not compiling with
the old tools.

**`just culprits`**: see
[`controlvars-multiply-and-divide`](controlvars-multiply-and-divide.md).
Book of Three's `Eilonwy's Upgrades` (common 21) and map 89's page compile
now; Frozen World's use menu (map 14) no longer stops at ControlVars, but
still does at `InputNumber`, and is behind its combat anyway.

### 2026-11-22, Mulita: what to look at

![Eilonwy's Upgrades, with 90 Essences of Fire held: she masters Fire Blast](images/controlvars-from-an-item-count/eilonwy-masters-fire-blast.png) ![Morda's grave on map 89 with 50 Denner's Tails held: they begin to move](images/controlvars-from-an-item-count/denners-tails-begin-to-move.png) ![and the battle it starts, against Denner's Shadow](images/controlvars-from-an-item-count/denners-shadow-battle.png)

Both count an item held into a variable and then ask the variable:

* **Eilonwy's Upgrades** (common event 21, parallel): with 90 or more
  Essences of Fire, Water or Thunder, a message on whatever map says she
  masters the next spell of that element, and the essences are spent.
  Before, nothing happened however many she had.
* **Morda's grave** (map 89, Morda's Cottage, the grave at cell (2, 6)):
  with 50 Denner's Tails, after the inscription "Bring 50 of the lowliest",
  the tails begin to move and a battle starts; with fewer, only the
  inscription.

Shot in snes9x from the ports `22c7559` and the tools of the-advocate `1b8825d8`, the release cartridge: a jump to each map with the count written in RAM (90 Essences of
Fire; 50 Denner's Tails), and A on the grave.

**To get there in play**: the essences come from the Nexuses and Eilonwy's
Absorb Essence (see
[`changeitems-and-changemonsterhp-by-a-variable`](changeitems-and-changemonsterhp-by-a-variable.md));
90 of one element is a lot of play. Denner's Tails drop from Denners; Morda's
Cottage is an optional place, late. Both are far into the game.
