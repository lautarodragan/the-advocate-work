---
name: "The pages: the camp's caster, pills, a scrolling save, the shop's party and the debug screen"
description: "ABL's potion-menu, potions-and-key, save-198, in-10 and the debug screen's party-11 become the camp's: who casts an item, a pill before a fight and before saving, a save point over a self-scrolling panorama, the shop's party window, and a test game cartridge with debug_screen"
type: test
game: test-game
status: doing
assignee: calandria
agents: [calandria]
author: hornero
links:
  part-of: [abl-s-release-test-pages-leave]
---

The A cases of [`abl-s-release-test-pages-leave`](abl-s-release-test-pages-leave.md) that need the camp: `potion-menu`, `potions-and-key`, `save-198`, `in-10` and `party-11` for `test_debug_screen_golden.py`. The debug screen is a debugging flag and keeps its cartridge, now the test game's (the parent's classification of 2026-11-29). The table there says what each page does.

## Log

### 2026-11-30, Calandria: the caster and the pill

From the-advocate `299cce8a` and the ports `c6031495`, branches
`calandria-pages`.

**`potion-menu`.** The camp's Cloudy Draught rolls, and the campers'
ranges overlap —measured with `rules.skill_range`: Bartholomew 23 to 28,
Pim 21 to 25, Wren and Ossie 20 to 24—, so neither one heal nor the mean
of five tells Bartholomew from Pim (the 3σ bound of five is 2.3, the means
2.5 apart). So a new special item, the Still Draught (item 304), casts
Still Mend (skill 71: power 20, spirit rate 10, **variance 0**): the heal
names the caster, Bartholomew 25, Pim 23, Wren and Ossie 22. A stillroom
shelf with no graphic at (5, 8), left of above the fire-eater, hands two
out. Two tests in `test_medicines.py`: Wren singed gets Bartholomew's 25
exactly, not the target's and leader's 22 nor Pim's 23; with Bartholomew
down, Ossie's 22 and not Pim's 23, whom the `actor_set` leaves out.
Items past 300 do not move the Ladle off the 255th place —measured: the
junk dealer shortened by one put it at 254—, so the dealer keeps its list.

**`potions-and-key`.** No content: the camp has the pills, the wasp nest
and the save point. Three tests in `test_medicines.py`: Wren's agility in
the nest's battle is RM2k's plus one and the others' RM2k's; Wren's battle
list carries no pill, and is inside `rules.items_usable_in_battle`; the
pill's +1 and the spent pill come back through the save point and
Continue (snes9x alone, as the camp's other save test).

ABL: `test_menu_special_items.py` and the cases go; `test_materials.py`
keeps `test_every_material_raises_what_the_dump_says` (C, no page).
`test_medicines.py` whole, both cores, and `test_items_past_255.py`:
green. ABL's suite not run yet.
