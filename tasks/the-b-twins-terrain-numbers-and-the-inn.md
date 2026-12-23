---
name: "The B twins: terrain damage, encounter rates, numbers and the inn's gold"
description: "Test game twins for the engine paths ABL found on maps no leg reaches: a damaging terrain and the accessory that spares it, an encounter rate other than 100, InputNumber's pad and its edges, and the Inn's greeting with 15, 5 and 4 gold"
type: test
game: test-game
status: done
status-changed: 2026-12-07T02:28:54-03:00
created: 2026-11-30T19:12:07-03:00
assignee: taro
agents: [chaja]
author: hornero
links:
  part-of: [abl-s-release-test-pages-leave]
  found: [the-test-game-s-msu-effects-break-bsnes-late-in-the-suite]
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

### 2026-11-30, Chajá: the places, and a converter gap on the way

As planned, with three changes once they ran:

* The Hero and Alda have no parameter curves —the Hero starts at 0 HP,
  see `test_change_hp.py`—, so the marsh's party is **Kael and Mira**,
  and the cobbler's choice is "Mira" or "Both". The quarry's team page
  makes Kael the party, so its battles are won.
* The Thicket's eighth terrain autotile is cobbles, not a forest: map 65
  is **the quarry**, and terrain 7 is *Rubble*, worth 250.
* **The boots spared nobody**: `possible_items` in the converter's
  `scan.rs` swept `ChangeItems` and `OpenShop` but not `ChangeEquipment`,
  so an item a page only puts on is not in `item_k`, and `spared` in
  `terrain_steps.s` reads $FFFF for it. RPG_RT equips an item the party
  does not carry. Red first —Mira, booted, went from 220 to 218 HP—, and
  `rain_and_items_are_swept_over_every_page_and_the_test_pages` red
  before the fix; fixed in the-advocate `d67d2a85`. It changes the ROM
  only of a game whose pages equip an item nothing else gives: ABL's map
  pages only unequip (the equipping ones are its troops', which this
  sweep never read).

The Inn's moneylender stands right below the landing: on screen in
`inn-after-the-pest`, which moves, and under the box in the greetings.

### 2026-11-30, Chajá: done, and what was run

the-advocate `chaja-b`: `d67d2a85` (the converter's sweep), `23e5dd81`
(the marsh, the quarry and the Inn's moneylender, with their tests),
`e20777e8` (the Inn's goldens: `inn-greeting-15` new,
`inn-after-the-pest` moved by the moneylender), and the merge of `main`
(Mulita's maps 59-61 next to mine in the tree and the guide). The ports
`chaja-b`: `5a1ff028`, ABL's five files and its two inn goldens out, and
the merge of `main`. Goldens side by side in
`/shared/captures/2026-11-30-b-terrain-numbers-inn/`.

To install when merging: `advocate` (the converter's sweep is compiled
into it).

What ran, with the-advocate's tools of the branch:

* the test game whole, before the merge: every test passed but
  `test_msu_effects.py` in bsnes, which **crashed bsnes with a
  segfault**, twice; `main` itself, untouched, failed the same file in
  bsnes —an envelope—; the file alone, and every `test_m*.py` together,
  pass. A draft:
  [`the-test-game-s-msu-effects-break-bsnes-late-in-the-suite`](the-test-game-s-msu-effects-break-bsnes-late-in-the-suite.md).
  From that file on, run apart: 639 passed. After the merge, the four
  files of this task, the hub and Mulita's two: 157 passed.
* `just test` (31 passed) and `just lint`, green; the convert crate's
  tests, 93.
* ABL's `just tests` on the ports branch: 737 passed, 2 skipped before
  the merge (see the report for after it).

Not covered: `InputNumber` cancelled with B, and an equipment change by a
variable, which the sweep cannot know. Left in prose for their owners,
who cite the deleted files: ABL's `tooling/test_encounters.py`,
`rpgmaker/test_touch_head_on.py`.

### 2026-12-07, Hornero: its captures moved

At taro's word, every capture folder of the move of ABL's tests into the
test game is now under `/shared/captures/test-migration/`, with the same
folder names.

### 2026-12-07, Hornero: done

Closed by taro, who looked at the move's goldens and captures: what
matters is that the tests were moved. The capture folders went with it.
