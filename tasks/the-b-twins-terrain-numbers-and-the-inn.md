---
name: "The B twins: terrain damage, encounter rates, numbers and the inn's gold"
description: "Test game twins for the engine paths ABL found on maps no leg reaches: a damaging terrain and the accessory that spares it, an encounter rate other than 100, InputNumber's pad and its edges, and the Inn's greeting with 15, 5 and 4 gold"
type: test
game: test-game
status: doing
assignee: chaja
agents: [chaja]
author: hornero
links:
  part-of: [abl-s-release-test-pages-leave]
---

ABL's `test_terrain_damage.py`, `test_encounter_rates.py`, `test_number.py`, `test_inn.py` and `test_inn_golden.py` (two of their tests already have twins in the Inn). The situations each needs are in the parent's log, "The B twins: none
of them deleted" (Carpintero, 2026-11-30).

## Log

### 2026-11-30, Chajá: the plan

From the-advocate `9014c749` and the ports `4f3e841a`, on branches
`chaja-b`. ABL's five files all start with a `go_to_map` to maps no leg
reaches (159, 5, 68, 20), so they all go; what each needs, in the test
game, with my numbers:

* **The marsh, map 64**, on the Thicket's ChipSet entry, 8 —only map 40
  uses it, and only its first two autotiles—: a band of its purple
  autotile, terrain 6, *Swamp*, `damage` 2; a cobbler who puts item 308,
  the *Wading Boots* (`no_terrain_damage`), on Alda or on both; a team
  page that makes the party the Hero and Alda. And at its west end a gate,
  a touch event: `InputNumber` of six digits into variable 2426, a branch
  on 35421 that sends the hero on to the wood, and a step back otherwise.
* **The wood, map 65**, the same entry: a row of grass and then a forest
  of terrain 7, *Forest*, `encounter_rate` 250, with `encounter_steps` 12
  and troop 25, the *Moth*s (enemy 18, one HP), so the walk west compares
  the ROM with the model step by step, through two battles.
* **The Inn**, map 52: a moneylender who lends 15, 5 or 4 and roughs the
  party up, so the innkeeper's greeting is met with that gold and with HP
  to heal.
