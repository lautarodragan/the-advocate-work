---
name: "The move: the menu, the shop, the title and saving"
description: "ABL's pause menu, shop, title and saving tests move to the test game, with test-title-4bpp, test-special's --text-padding (a database past 255 items), the empty party, a custom menu and a game-over picture"
type: test
game: test-game
status: done
status-changed: 2026-12-07T02:28:54-03:00
created: 2026-11-29T21:13:55-03:00
assignee: taro
agents: [calandria]
author: hornero
links:
  part-of: [abl-s-test-cartridges-become-test-game-cases]
  found: [the-boot-without-a-title-loads-slot-0-untested, the-test-game-s-first-actors-have-no-stats, the-hub-s-graphicless-events-wander, the-test-game-s-shop-shows-no-party, a-heal-from-the-menu-rolls-on-uninitialised-ram, a-long-name-runs-into-the-skills-screen-s-level]
---

**What moves**: the pause menu and shop group and the title and saving group of the classification; `test-title-4bpp` (a title picture that does not fit at 8 bits); `test-special`'s `--text-padding 200` (a database with more than 255 items, written by a script); `test-special`'s empty party (`party-empty`, `party-empty-enters`: a start with nobody); and `CM_MENUS > 0` and `GAME_OVER_TILES > 0` of [`the-test-game-lacks-content-abl-s-runtime-branches-need`](the-test-game-lacks-content-abl-s-runtime-branches-need.md).

taro, on 2026-11-29, for the whole move:

> Continuá con toda la mudanza en el orden y paralelismo que puedas, hasta que solo queden los `release` de los juegos que no son el test game.

The rule is the parent's —[`abl-s-test-cartridges-become-test-game-cases`](abl-s-test-cartridges-become-test-game-cases.md), Carpintero's classification in its comments—: a case in the test game is a real situation reached by playing, not a test page; ABL's case, test and goldens go in the same change; B and C tests stay in ABL.

## Comments

### 2026-11-29, Calandria: a question for taro

**The title at 8 bits.** The test game's `release` now has its title, and
its picture does not fit at 8 bits, as Hornero's brief asked: the 4bpp path
is the game's own and ABL's `test-title-4bpp` cartridge is gone. That
leaves the **8-bit title** —A Blurred Line's, which fits— tested only by
ABL's `test_title_golden.py::test_title` (seven goldens on `release`, no
extra cartridge). A game has one title, so the test game cannot carry both.

* (a) **ABL keeps its 8-bit title goldens**, as real content (class B): it
  costs no cartridge, `release` has the title anyway.
* (b) They go too, and the 8-bit path is tested by no golden; only booted
  by the ports' `test_title_first.py` and `test_boot.py`.
* (c) The test game's title goes back to one that fits at 8 bits, and a
  test game cartridge with `--title-4bpp` (the flag `lint` already carries)
  tests the 4bpp path.

I recommend **(a)**, and left it so: nothing of ABL's 8-bit title was
deleted. What did go from ABL's title files is what the test game now asks
—the options, the slots, the torn and the foreign saves, the 4bpp half—;
also left in ABL: the song a save carries (the test game has no music yet)
and ABL's widest leaders on the slot screen.

### 2026-11-30, taro: the title at 8 bits

> Agreed

(on (a): ABL keeps its 8-bit title goldens as real content.)

### 2026-11-30, hornero: the title at 8 bits, answered

Recorded taro's answer from the chat: **(a)**, as Calandria left it. Nothing to change; ABL's `test_title_golden.py::test_title` stays as class B.

## Log

### 2026-11-29, Calandria: the plan, in batches

Started from the-advocate `fc1845ae`, the ports `876295f0`, the docs
`7fc76d7`, on branches `calandria-move` in `~/scratch/calandria/move/`.
The numbers: maps 33-36, switches and variables 2500-2599, common events
24-26, items 41-300, actors 11-12, opcode 0x67.

The batches, each a commit on both sides and verified before the next:

1. **The title and saving**: the test game's `release` gets its title
   —RM2k's games have one; `--no-title` goes from it— and a title picture
   that does not fit at 8 bits, so the 4bpp path is the game's own and
   ABL's `test-title-4bpp` goes; a save point on the meadow; ABL's
   `test_save`, `test_save_golden`, `test_title_drawing`,
   `test_title_golden`'s 4bpp half and `test_repeat`'s slot half move.
2. **A game-over picture**: `GAME_OVER_TILES > 0`, reached by a
   `GameOver` from the tester, which goes back to the title.
3. **A custom menu**: `CM_MENUS > 0`.
4. **The empty party**.
5. **The pause menu**, by screen.
6. **Items past the 255th, and the shop**.

### 2026-11-29, Calandria: the title, saving, the game over, the journal and the empty party

#### The test game

* **`release` has its title** —`--no-title` went—, and `play.py` passes it:
  `boot` chooses "New Game", `load` resets and chooses "Continue" and a
  slot, so the tests that loaded by resetting (`test_variables.py`,
  `test_speed.py`, `test_leader_name.py`, `test_save_slots.py`) load from
  the title. `Title/Title.png` is a dusk drawn by a script whose 896 tiles
  are all different, so the title goes at 4 bits on its own
  (`TITLE_BPP 4`); `lint` keeps `--title-4bpp`.
* **The camp, map 33**, from the guide: a save point —the ChipSet's
  crystal under an event with no graphic, as the hub's—, and Wren (actor
  11, face 1 of Actor1) and Bartholomew (12, face 4), who join when talked
  to. Not on the meadow, as the brief said: a tile there would move every
  golden of the meadow, the other groups' too.
* **Terms**: the database had none, so the pause menu had no labels and
  the slot screen no "File". The title's, the slot screen's and the menu's
  are in `terms.json` now —not the shop's nor the battle's, which are
  other groups' screens—; that moved five goldens already here
  (`screen-letters-menu`, `screen-letters-shop` —"Owned", "Equipped", "G"—,
  `renamed-menu`, `rename-slot`, `slot-damaged`), looked at side by side.
* **Switches**: the ROM's table ends at 2047 (`SWITCH_BYTES <= 256`, a byte
  index), so the brief's 2500-2599 cannot be switches; mine are
  **1750-1753**. Variables 2500-2502 are fine.
* `GameOver/GameOver.png` in the database, the tester's `game-over` in a
  new "Camp" group with `party-empty` and `party-empty-enters`; the journal,
  `menus/journal.toml`, with item 41 (the Journal) and common event 24.
* New tests: `test_title.py`, `test_save.py`, `test_repeat.py`,
  `test_game_over.py`, `test_custom_menu.py`, `test_empty_party.py`, and
  two more in `test_save_slots.py` (the torn slot from the title, a save
  from another build).

#### A Blurred Line

Deleted: `test_save.py`, `test_save_golden.py`, `test_repeat.py`,
`test_empty_party.py`; from `test_title_drawing.py` everything but the song
in the save and the widest leaders; from `test_title_golden.py` the 4bpp
half; the cartridge `test-title-4bpp`; the cases `party-empty` and
`party-empty-enters` (and their place in `test-special` and in `release`'s
exclusions); 18 goldens. The cases `save` and `save-198` stay: other tests
use them. Kept, and why: the 8-bit title (question above), the song a save
carries (the test game has no music), the widest leaders (ABL's names in
`release`'s bank), and ABL's portable console (its own content, B).

#### Not covered any more

* **The boot without a title loading slot 0**: only `test-vblank` and the
  ports' test cartridges boot without a title, and none saves. When ABL's
  test cartridges are gone, nothing runs that path.

### 2026-11-29, Calandria: items past the 255th

The database has items 42-300 now (41 is the Journal), written by a
throwaway script —`plain` names like "Acorn 300", and five with a type:
two medicines, the Ladle and the Apron for Bartholomew—. The cartridge
carries every item some page gives or some shop sells
(`possible_items` in `scan.rs`), so the camp got a junk dealer who sells
42-289 and a pedlar who sells 290-293, 299 and 300; the barrel below the
landing gives 290-300 and 500 G. That makes 264 carried: the Ladle is
place 255, the Apron 256, Acorn 300 the last. `test_items_past_255.py`
reads the places from `item_k` in the ROM, and looks at the items screen at
its end, the pedlar's buy, bought and sell screens, and Bartholomew
equipping the Ladle (attack 34 to 48).

Not one of each item in the inventory: the items screen lists 255 kinds
at most —`ITEM_LIST_MAX` in `runtime/items.s`, said there, from
`5b757bc7`— and the kinds past it are the last places, the ones asked
about. A first try gave the hero all 259 and Acorn 300 was not listed.

ABL's three tests of it went: `test_items_past_the_255th_are_listed_and_named`,
`test_a_shop_whose_items_are_past_the_255th` and
`test_an_item_past_the_255th_is_listed_and_equipped`, with five goldens.

**`--text-padding` cannot go yet**: what it pushes past 255 is the
battle's indices, for `test_battle_weapon_past_255.py` and
`test_battle_map_only_skills.py`, Chajá's group. The test game's database
gives those indices for real now; the flag goes with `test-special` when
the battle moves.

### 2026-11-29, Calandria: what is left, test by test

The pause menu and the shop did not move in this round; ABL keeps them,
whole, in `tests/rpgmaker/`. What the test game has for them now: the
camp, map 33, with four party members reachable (the Hero, and Wren and
Bartholomew who join; Alda by the tester's cases), faces on 11 and 12, the
menu's and the shop's terms, 264 items with two medicines, a weapon and an
armour past the 255th, 500 G from the barrel, a pedlar and a junk dealer,
and the journal. For each, what is missing:

* `test_menu_golden` (5), `test_menu_drawing` (5): the menu with a full
  party and gold —the camp has both—; needs Alda or a fourth camper.
* `test_menu_items_drawing` (3, minus the past-255 one): the camp's barrel
  is the inventory; the busiest list is ABL's measure of its own items, B.
* `test_menu_equipment_drawing` (3, minus the past-255 one),
  `test_menu_equipment_frames_drawing`: a shield, a helmet and an
  accessory for Wren or Bartholomew in the database.
* `test_menu_skills_drawing`, `test_menu_skills_golden`,
  `test_switch_skills`, `test_skills_weapons_drawing` (6),
  `test_healing_skills`: skills —Tijereta has 2-5, Chajá 6-20—; the camp
  needs a skill book or campers who start with skills, and a switch skill.
* `test_menu_special_items`, `test_item_uses`, `test_materials`,
  `test_menu_heal_drawing`, `test_menu_conditions`,
  `test_menu_battle_hp_drawing`: a special item (a skill), a material, the
  Tonic's three uses (in the database already), states (Chajá's 3-6) and
  HP lost —a battle (Chajá's arena) or `ChangeHP` on a camp event—.
* `test_menu_party_scroll`: a fifth and more party members; actors 11-12
  are mine, so a third camper needs another actor number.
* `test_end_game`: the menu's Quit, which the test game's title now makes
  testable: "Yes" goes back to the title.
* `test_shop_drawing`, `test_shop_branches`: the pedlar is a shop of type
  0 and message set 0; ABL's tests walk sets 1 and 2 and the branch on
  buying, which need two more shopkeepers and the terms of sets 2 and 3.
* `test_menu_custom_golden` (3), `test_menu_custom_ways_in`: ABL's console
  is ABL's content (B) and stays; the test game has the journal.
* `test_debug_screen_golden`: needs `--debug-screen`, a debugging flag; it
  stays a flag, and the test game's `lint` already assembles it.

### 2026-11-29, Calandria: handed back, half done

Left in `doing`: the title, saving, the Game Over, the custom menu, the
empty party and the items past 255 are moved and verified; the pause menu
and the shop are not (the entry above, test by test). `assignee: taro` for
the question on the 8-bit title.

Branches `calandria-move`, nothing of the tools touched, nothing to
install when merging:

* the-advocate: `15bf1a59` (title, camp, Game Over, journal, empty party),
  `f87babea` (items past 255);
* the ports: `0e7f82f7`, `36624a54`;
* the docs: `73c3c19`.

Run: the test game's whole suite on both cores, 306 passed and 31 skipped,
then `test_screen_letters.py` after its shop golden; ABL's whole suite,
1564 passed and 2 skipped, after the first batch, and the three files the
second touched, 20 passed. Goldens side by side in
`/shared/captures/2026-11-29-move-menu-title-saving/`. For Hornero at the
merge: the hub (`hub.toml`'s Camp guide entry and "Camp" tester group),
`maps.json`, and `terms.json`, which other groups may also fill —the
battle's terms are not in it—; and switches past 2047 do not compile.

### 2026-11-30, Calandria: the merged tree's reds

From the-advocate `5817c4d2`, the ports `2ae3443c`, on branches
`calandria-reds` in `~/scratch/calandria/reds/`. Three causes, all in the
test game, none in the runtime:

* **The camp's save point and barrel wandered** (`2e11e2b4`). A page with no
  `move_type` is RM2k's default, random —liblcf's default is 1, and the dump
  leaves defaults out—, so both, with no graphic, walked off their cells
  from the first ticks. The first save, right after landing, found the save
  point; the second, some hundred ticks later, talked to nothing. It held on
  `calandria-move` by the timing of the way to the camp, which the merge
  changed. That was `test_the_slot_screen_loads_the_chosen_one`, the torn
  slot and the three saves from another build. They say `stationary` now.
  The hub has the same default on its graphicless events, and three of them
  wander: the draft
  [`the-hub-s-graphicless-events-wander`](the-hub-s-graphicless-events-wander.md).
* **The bandstand's and the System's save tests loaded by resetting**
  (`37102987`): Cardón's `test_the_level_travels_in_the_saved_game` and
  Hurón's `test_the_system_travels_in_the_save` were written against a
  title-less `release`, which boots into slot 0; with my title the reset
  stops on it, where no tick runs, and the harness reads a hung ROM. They
  load with `play.load` now, through the title's Continue.
* **The Ladle was the 264th** (`dc4e6505`): the union brought Chajá's items
  5-12 and Tijereta's 21, nine more carried before it. The junk dealer is
  the slack: it sells 42 to 280 now, and the test's message says so when
  it happens again.

### 2026-11-30, Calandria: the second round, the pause menu and the shop's branches

From the-advocate `a79d5543`, the ports `3eaf2a86`, the docs `c22f01a`, on
branches `calandria-move2` in `~/scratch/calandria/move2/`. Numbers used:
variables 2503-2505; no new map, switch or item.

#### The pause menu and End Game

The camp has two more people: **the night watch** (17, 9), whose question
takes saving, the menu or running away off-limits —`ChangeSaveAccess`,
`ChangeMainMenuAccess`, `ChangeEscapeAccess`— or gives the three back; and
**the fire-eater** (6, 9), whose trick takes 57 HP from the party, leaving
Wren 7 of 64 and Bartholomew 155 of 212. Both are reached from below the
landing, where the barrel leaves the hero. The joined campers' empty pages
say `stationary` too.

The test game's `test_pause_menu.py`, with the three campers and the
barrel's 500 G: the menu's goldens with the cursor on 0, 2 and Quit —up
from the first wraps there; with the Journal the menu has six rows—, the
clock stopped and B not reopening it, the map after closing it; B halfway
through a step; the HP the fire-eater left and the control that its golden
differs from the whole party's; saving from the menu and back to it, and B
from the slot screen opened again; Save greyed and doing nothing, the menu
not opening, escaping its bit alone, and saving and escaping forbidden
travelling in a save made at the save point; End Game's two goldens, No and
B back to the menu on Quit, and Yes on the bandstand, fading its song, to
the title and a new game. ABL's `test_end_game.py` went, the menu half of
`test_menu_golden.py`, `test_menu_drawing.py` but one test, six cases and
nine goldens.

**Stays in ABL**: `test_the_menu_after_the_slot_screen_wrote_a_name`, the
slot screen composing a leader's name over the menu's text. That is the
bank's `Order::Apart`, which only ABL's whole leaders reach; the test game's
bank fits as it is drawn.

#### The shop's branches

**The tinker** (10, 10), left of the barrel, opens a shop twice in a row,
each `OpenShop` with `Transaction` and `NoTransaction` writing variable
2503 and 2504, and 2505 at the page's end. `test_shop_branches.py` leaves,
buys a Herb Tea and sells one. ABL's `test_shop_branches.py` and its case
went. The sell list starts with the Way Home, which the hero carries from
the start, and has no price.

#### Goldens

New: `menu-cursor-0`, `menu-cursor-2`, `menu-cursor-quit`, `menu-closed`,
`menu-hp`, `menu-saved`, `menu-without-save`, `end`, `end-no`. Retaken for
the new people on the camp: `save-returns`, `journal-back-to-the-map`, each
in its own commit. Side by side in
`/shared/captures/2026-11-30-move2-menu-shop-title-saving/`. They show the
Hero as "Death, HP 0 / 1": the draft
[`the-test-game-s-first-actors-have-no-stats`](the-test-game-s-first-actors-have-no-stats.md).

#### What is left, test by test

The entry of 2026-11-29 holds, but these are done now: `test_menu_golden`'s
menu and End Game, `test_menu_drawing` (but the `Order::Apart` one),
`test_end_game`, `test_shop_branches`. Still in ABL: `test_menu_golden`'s
items and equipment, `test_menu_items_drawing`,
`test_menu_equipment_drawing`, `test_menu_equipment_frames_drawing`, the
skills ones, `test_menu_special_items`, `test_item_uses`, `test_materials`,
`test_menu_heal_drawing`, `test_menu_conditions`,
`test_menu_battle_hp_drawing`, `test_menu_party_scroll`,
`test_shop_drawing`, `test_shop_frames_drawing`. A thought for the items
screen: a larder below the landing giving 13 Herb Teas makes the "one
repeated thirteen times" list with the barrel's, the Ladle as the grey
item and the Journal as the switch item; the hold-the-arrow and busiest
list tests write the inventory in RAM in ABL and would want a long list
the game gives, the junk dealer's wares bought.

### 2026-11-30, Calandria: the items, the equipment and the shop

Same branches. Numbers: items 281-286 turned from trinkets into Wren's
gear (no new number); no switch, variable, map or actor.

#### The camp

* **Wren** joins wearing a Leather Vest —her initial equipment— and hands
  over two Hunting Knives, a two-handed Boar Spear, a Pot Lid, a Straw Hat
  and a Scout's Cloak, all hers alone (items 281-286). They are carried
  now, six places before the Ladle, so the junk dealer sells 42 to 274.
* **The larder** (12, 10) gives twelve Herb Teas; **the heap** (13, 12)
  one each of trinkets 42-61. Neither has a graphic.
* **The armourer** (13, 6), People2's first, sells Wren's kind of gear with
  the shops' second set of words —terms `shop_*2`, a two-line
  re-greeting—.
* **The experience**: Wren's base 999 and Bartholomew's 100, so the menu
  shows 2797/5757 and 11588/14494 —four and five digits— beside the Hero's
  0/30, the widths A Blurred Line's menu looked at.

#### Moved

* `test_items_screen.py`: its goldens, the Way Home used and not used up,
  the grey Ladle, the Herb Tea's actor choice not spent on a whole
  Bartholomew, the list scrolling, frame by frame, an arrow held over the
  heap's 32 kinds, and the camp after. From ABL's `test_menu_golden`'s
  items and `test_menu_items_drawing`.
* `test_equipment.py`: who to equip, Wren's slots and lists, a knife, the
  spear removing the Pot Lid, the empty line, the colours, the save, the
  camp after, and every frame of each press with its cap —four measured a
  frame or two above Talan's—. From `test_menu_golden`'s equipment,
  `test_menu_equipment_drawing` and `test_menu_equipment_frames_drawing`.
* `test_shop.py`: the pedlar's modes, the armourer's set, the junk dealer's
  scroll, every switch frame by frame and the opening on a whole frame. The
  sell list's last is the acorn, which sells for nothing, so the zither
  before it is sold. Two caps measured above ABL's (main to sell 12, back
  5): the sell list is longer. From `test_shop_drawing` and
  `test_shop_frames_drawing`.
* `screens.py`, ABL's `settle` and `transition`; `close_the_boxes` and
  `step` in `play.py`.

#### Stays in ABL, and why

* The items screen's busiest list and Emily's weapons with it: the
  converter's measure of ABL's own items (B).
* The empty items list: the test game's hero always carries the Way Home.
* The shop's party window: the test game's cartridge has no room for it.
  Its converter says "the shop shows no party", because a map's layout
  (`VENTANA_FONDO`) takes the BG1 bank up to $4C00.

#### What is left, case by case

* **Needs numbers from Hornero**: `test_menu_skills_drawing`,
  `test_menu_skills_golden`, `test_switch_skills`,
  `test_skills_weapons_drawing`, `test_healing_skills` and
  `test_menu_special_items` (a skill item) need skills: the camp's actors
  have none and the move gave me no skill numbers; a list that scrolls
  needs some twenty. `test_menu_party_scroll` needs a fourth and fifth
  camper, actors past 12.
* **Doable with what there is**: `test_item_uses` (the Tonic, three uses,
  on Wren singed by the fire-eater); `test_menu_heal_drawing`,
  `test_materials` (a wine, an elixir, a medicine Bartholomew cannot take,
  a pill: trinkets 271-274 can become them, the junk dealer three shorter
  each time); `test_menu_conditions` (Chajá's states 3-6);
  `test_menu_battle_hp_drawing` (Chajá's arena). The fallen cases want an
  actor at zero HP that is not the Hero by accident: the Hero is "dead"
  only because of the draft
  [`the-test-game-s-first-actors-have-no-stats`](the-test-game-s-first-actors-have-no-stats.md),
  and a test leaning on it breaks the day it is fixed.

### 2026-11-30, Calandria: skills, medicines, the party panel

Hornero's numbers: skills 31-60, actors 15-16. Used: skills 31-55 and 57,
actors 15 and 16, switches 1755-1758, common event 25, items 269-273
(trinkets turned medicines, carried already). Free: skills 56, 58-60.

#### The camp

* **Ossie** (15) at (18, 7) joins worn out, SP 0 of 10, with Whistle Up
  (switch 1755, no cost; common event 25 asks for a tune) and Forage
  (switch 1756, four SP). **Pim** (16) at (5, 7), who knows none, takes the
  Hero's place: RM2k's party is four at most, and the Hero's 0 HP from the
  stats draft is out of the way. The party is Wren, Bartholomew, Ossie,
  Pim, and the menu's panel scrolls a row.
* **Wren** knows 31-50: Salve, Campfire Song (party), Second Wind
  (revives), Deep Salve (12 SP), and sixteen strikes; Volley's description
  takes two lines. **Bartholomew** knows Hearty Broth, Ladle Bash (a foe:
  grey on the map) and Taste Test (himself).
* **The fire-eater** asks which trick: the small one (57 off everyone),
  the big finish (Bartholomew knocked out, `ChangeHP` that can kill), the
  smoke (Poison on the party). A fallen one for real.
* **The medicine chest** (10, 6), beside the pedlar: Hardtack (30 HP; its
  `actor_set` leaves out Bartholomew), Mulled Wine (20 SP), Cloudy Draught
  (special: casts skill 57; leaves out Pim), Ember Feather (`ko_only`,
  revives), Agility Pill (material).
* Ossie and Pim wear People1's looks of the night watch and the
  fire-eater: with People2's, three characters borrowed palettes and the
  tinker lost his colours.

#### Moved

* `test_skills_menu.py`: `test_menu_skills_drawing`, `_golden`,
  `test_switch_skills`, `test_healing_skills`.
* `test_medicines.py`: `test_menu_heal_drawing`, `test_item_uses` (the
  Tonic, three sips), five of `test_menu_special_items`, two of
  `test_materials`.
* `test_party_panel.py`: `test_menu_party_scroll`, `test_menu_conditions`
  (its elixir case is the feather's in `test_medicines.py`).
* `test_menu_after_battle.py`: the menu after the arena's sentry, from
  `test_menu_battle_hp_drawing`.

#### Stays in ABL

* `test_menu_special_items`' caster told by the mean of five heals with
  Kersh at level 50: the camp has no actor whose range stands apart.
* `test_materials`' battle, save and every-material tests: the battle's
  half is Chajá's arena, and "every material of the database" is ABL's.
* `test_menu_battle_hp_drawing`'s two encounters in a row, on ABL's troops.
* `test_skills_weapons_drawing`: the test game's database has no
  attributes, and they were not handed out.

#### Found

* [`a-heal-from-the-menu-rolls-on-uninitialised-ram`](a-heal-from-the-menu-rolls-on-uninitialised-ram.md):
  `BA_SEED` is not cleared at power-on, so a menu heal rolls on garbage;
  the `-healed` goldens are compared on snes9x alone, saying so.
* [`the-test-game-s-shop-shows-no-party`](the-test-game-s-shop-shows-no-party.md).
* [`a-long-name-runs-into-the-skills-screen-s-level`](a-long-name-runs-into-the-skills-screen-s-level.md):
  in the skills screen's status line "Bartholomew" runs into "Lv12": the
  name is wider than its cell. Not looked into whether RM2k does the same.

#### What is left of the group

Nothing of the pause menu, the shop, the title or saving that the test
game can hold: what stays in ABL is listed above, each with its reason, and
in the entries before (the busiest lists, the empty items list, the shop's
party window, `Order::Apart`, the 8-bit title, the song in the save, the
widest leaders, ABL's console, the debug screen).

### 2026-11-30, Calandria: the group done, to testing

The test game's whole suite on `calandria-move2` (`909ffb62`): 941 passed,
39 skipped, 1 xfailed. ABL's whole suite on the ports' `calandria-move2`
(`3fa49c37`): 1078 passed, 2 skipped; `abl.sfc` `3ac7c212…`. Nothing of the
tools touched: nothing to install when merging. Captures in
`/shared/captures/2026-11-30-move2-menu-shop-title-saving/`.

For the merge: the test game's `skills.json` gains 31-55 and 57 after the
ones it had, and `actors.json` 15-16 after 13; Chajá's 11-30 and anything
else others add go in between by number. The camp's `Map0033.json` is mine
alone. Any item a group starts giving before the Ladle moves it off the
255th: the junk dealer's list is the slack, and the test says so.

### 2026-11-30, Calandria: the third round, A Blurred Line with `release` alone

From the-advocate `2956ea89`, the ports `bee2d775`, the docs `7b16ec3`, on
branches `calandria-move3` in `~/scratch/calandria/move3/`. Numbers: skill
56, event 16 of the camp; nothing else new.

#### `test-special` went

* Its last test, two random encounters in a row building their enemies
  whole, is the test game's `test_two_encounters.py`, on the arena's field
  with the arena's team, which beats the Wasps.
* `test_a_case_in_two_runs_in_the_one_with_all` went from
  `tests/tooling/test_cartridges.py`: with one cartridge no case is in two.
  The order rule is charged by the cartridge library's
  `where_a_case_runs_does_not_depend_on_the_order_of_the_file`
  (`rm2k-snes/cartridge/tests/cartridges.rs`), which builds two cartridges
  in both orders and asks `where_is` the same; the README says so.
* With it: `battle.with_encounters`, the cases `standing-covered` (no test
  used it) and `party-11-12-13`, the comments in the justfile,
  `test_linter.py` and `test_save_at_save_point.py`. Its maps
  `[74, 1, 2, 5, 21, 255]` are all `release`'s by the rule: none was there
  only for it. `release` keeps `excluded_cases = []`: `advocate build`
  asks for the key when `cases = "all"`.

#### `--hero-above` went

From `options.rs`, the converter's request, `emit.rs`'s `HERO_PRIORITY`
(always `OBJ_PRIORITY` now) and the two fixtures of `rm2k-snes/mapdata`.
A Blurred Line's `release` and the test game's are byte for byte the same
with the tools of the change as with main's: `abl.sfc` `0cf64f90…`,
`test-game.sfc` `5b498aba…`.

#### The weapon a skill asks for

Chajá's attributes serve: Cut is physical. Wren's Field Dressing (skill
56), a heal, carries Cut, and her Hunting Knife does now: grey without it,
white with it, in the menu —which A Blurred Line's skills could not show,
all aimed at enemies— and in the battle of a wasp nest at (15, 12), troop
3. `test_skills_weapons.py`; A Blurred Line's test, its four cases and two
goldens went.

#### Run, and to testing

With the tools of `calandria-move3` (`advocate` and `convert` installed
locally): the test game's whole suite, 1349 passed, 47 skipped, 1 xfailed;
`just test`, 31 passed; `just lint` green; ABL's whole suite on the ports'
`calandria-move3` (`573ec5f3`), 835 passed, 2 skipped, and `just space`;
`abl.sfc` `25144c9d…`. When merging, reinstall `advocate` (the converter
is compiled into it): the ROMs do not change. Captures in
`/shared/captures/2026-11-30-move3-menu-shop-title-saving/`.

### 2026-12-07, Hornero: its captures moved

At taro's word, every capture folder of the move of ABL's tests into the
test game is now under `/shared/captures/test-migration/`, with the same
folder names.

### 2026-12-07, Hornero: done

Closed by taro, who looked at the move's goldens and captures: what
matters is that the tests were moved. The capture folders went with it.
