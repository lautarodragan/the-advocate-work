---
name: "The move: events and commands"
description: "ABL's events and commands tests —commands, talk, branches, transitions and the rest of the group— move to the test game in batches by command family, with test-special's --hero-above and release's test_graphics gone"
type: test
game: test-game
status: done
status-changed: 2026-12-07T02:28:54-03:00
created: 2026-11-29T21:13:55-03:00
assignee: taro
agents: [tijereta]
author: hornero
links:
  part-of: [abl-s-test-cartridges-become-test-game-cases]
  found: [a-page-that-jumped-names-the-new-map-s-events-by-the-old-map-s-ids, an-actor-with-no-parameter-curves-boots-at-0-hp, a-skill-learned-again-at-or-below-the-starting-level-has-no-name]
---

**What moves**: the events and commands group of the classification, in three or four batches by command family, each its own commit; `test-special`'s `--hero-above` and `test_above` (already covered by `test_above_the_hero_by_its_page.py`), and `release`'s `test_graphics` (Future1, nobodyhere, Crown7, order 34) as an event's own pages.

taro, on 2026-11-29, for the whole move:

> Continuá con toda la mudanza en el orden y paralelismo que puedas, hasta que solo queden los `release` de los juegos que no son el test game.

The rule is the parent's —[`abl-s-test-cartridges-become-test-game-cases`](abl-s-test-cartridges-become-test-game-cases.md), Carpintero's classification in its comments—: a case in the test game is a real situation reached by playing, not a test page; ABL's case, test and goldens go in the same change; B and C tests stay in ABL.

## Log

### 2026-11-29, Tijereta: started

Worktrees at the brief's commits: the-advocate `fc1845ae`, the ports
`876295f0`, the docs `7fc76d7`, branch `tijereta-move` in each. My numbers:
maps 24-28, switches and variables 2200-2399, common events 13-20, items
21-30, actors 13-14, skills 2-5, animations 2-3.

The plan, by batch, each its own commit on both sides:

1. text, key and variables (`test_commands_golden`'s `test_key`,
   `test_text`, `test_vars`);
2. flash, tint, shake, pan and animation;
3. timer, wait and window;
4. branches on items, skills and equipment, and transitions;

and then the rest of the row, file by file, as far as it goes.

`test_teleport_to_a_missing_map` is in this row and in Carpintero's
cartridges table (`test-teleport-missing`, already covered by the test
game's `test_missing_teleport.py`): it is Carpintero's, as the "small
cartridges"; I leave it.

### 2026-11-29, Tijereta: the workshop, and batches 1 and 2

The stage is a new map, the **workshop** (map 24): 40x30 of the meadow's
grass, a Mover and his Twin (People1 1), a Still (People1 4) who says two
boxes, a chest (Object1 7, from EasyRPG's RTP) and a **Director**, an
event with no graphic whose autostart pages variable 2210 chooses. The
cases are a new tester group, "Commands"; the guide has "Workshop".

Two things found on the way, both worked around and not fixed:

* **A page that jumped to another map names that map's events by the ids
  of its own** —`MapEvents::after_jump` in the event compiler says so, "no
  page of the game that compiles today does it"—. A tester case that
  teleports to the workshop and then moves "event 1" moved the meadow's
  numbering's event 1 on the workshop, the Still and not the Mover. So
  what names an event is the Director's, as a map's own cutscene. A
  draft: `a-page-that-jumped-names-the-new-map-s-events-by-the-old-map-s-ids`.
* **The ROM's switch table holds 2048**, and the brief's numbers are 2200
  and up: the build stops at switch 2211. The Director is chosen by a
  variable, and the cases end on the existing 1401. Every group from
  2048 up (all but Aguará's) will hit it with a switch.

And a third, a cost: a `ShowBattleAnimation` in a page of the meadow's
shelf makes the meadow carry the animation's box, and the tester's
`pictures` loses five pictures for its palette (the converter's warning).
The animations go through the Director too.

#### Batch 1: text, key and variables

* `key-wait`, `key-dir`: already the test game's `test_key.py`; deleted.
* `text` → `test_chained_boxes.py`, the Still's two boxes (two goldens).
* `chest`, `chest-no`, `chest-key` → `test_chest.py` (three goldens).
* `place-var`, `var-hero-x`, `var-event-and` → two tests in
  `test_variables.py`, read from RAM.
* Left: `text-crosses`, `text-far` (the `push` across the bank, a
  layout), and `vars` went with the timer in batch 3.

the-advocate `03637fda`; the ports `d65e191b`.

#### Batch 2: flash, tint, shake, pan and animation

* `flash`, `flash-shared`, `flashes-overlapping` → `test_flash.py`.
* `saturate`, `saturate-grey`, `saturate-brightness`, `lightning` →
  `test_tint.py`.
* `pan`, `pan-returns`, `pan-zero`, `pan-rain` → `test_pan.py`.
* `shake`, `shake-strong`, `shake-edge`, `shake-rain` → `test_shake.py`.
* `animation`, `animation-drawing`, `animation-event` →
  `test_battle_animation.py`, with animations 2 (Flare) and 3 (Blow) and
  `Battle/Blow.png`.
* ABL keeps the cases `pan` (`test_pan_axes.py`), `lightning`
  (`test_rain.py`, `test_msu_effects.py`) and `animation-drawing`
  (`test_animation_frames.py`): other groups' tests use them.

the-advocate `c621efc2`.

#### Batch 3: timer, wait and window

* `timer`, `timer-zero`, `vars` → `test_timer.py` (`timer_sec`, and the
  digits' goldens).
* `close`, `close-right`, `auto-close`, `auto-close-3`, `waits`, `wait` →
  `test_box_waits.py`: the pauses and waits measured in ticks.
* `window`, `window-1`, `window-6`, `window-269`, `window-348`: deleted
  with no twin, one box on five of ABL's maps; the test game draws boxes
  on several of its own.
* `test_cores.py` loses `close` and `waits`.
* Left: `counter` (common event 9 as an `[events] counters`, with two
  digit pictures): the test game has no counter common event.

the-advocate `f1de4a2f`; the ports `482bb7f6`.

#### Batch 4: branches and transitions

* The six `branch-*` → one case, `branches`, and
  `test_branch_on_items.py`; actor 13 Wren, skills 2 Spark and 3 Ember.
* The six `transition-*` → `test_transitions.py`; `test_cores.py` loses
  `transition`. The book's divergence "The teleport transitions" says so.

the-advocate `a10e7cf6`.

Hornero, mid-task: switches past 2047 do not exist, my switch range is
1200-1299. I used none of 2200-2399 as a switch: only variables, and the
existing 1401 as the cases' end.

#### Batch 5: the party and the direction branches, and `--hero-above`

* `test_party_branch.py` (`branch-party`, `branch-party-no`) → two more
  branches of `branches`, in `test_branch_on_items.py`.
* `test_conditional_by_direction.py` (`direction-300`) →
  `test_branch_on_direction.py`, the Director's page 8.
* `test-special`'s `--hero-above` and `test_walk_golden.py`'s
  `test_above` and its golden `above` go: `test_above_the_hero_by_its_page.py`
  covers an "above" sprite on an event, the path the flag reached. It
  does not cover the hero's own sprite at priority 2 split by an upper
  layer, which no game asks for. The converter keeps the flag, now with no
  cartridge that passes it.

the-advocate `3f8cb1f7`.

### 2026-11-29, Tijereta: what is left, case by case

The test game's stage for all of it is the workshop (map 24) and its
Director: a new case is a page of the Director chosen by variable 2210
(the next is 9) when it names an event, or a tester case of "Commands"
when it does not. My numbers still free: maps 25-28, variables 2200, 2208-2209,
2211-2219, 2224-2229, 2234-2239, 2248-2249, 2266-2399, switches 1200-1299, common
events 13-20, items 22-30, actor 14, skills 4-5.

In `test_commands_golden.py`:

* `text-crosses`, `text-far`: the `push` case of `test-special`, a box
  across the bank boundary. Needs a test game text block long enough
  that one box crosses —"a library", measured as the ABL test measures
  it—; no flag.
* `counter`: common event 9 declared in `[events] counters`, with two
  digit pictures, on map 95. The test game needs a counter common event
  (it has the Digit pictures) and its project key.

The rest of the row, untouched: `test_talk_golden.py` (13 talks, four
sides of the turn, Arden's cache map —several are ABL's scenes: the
tram, the fire, the cars of map 9, which are C and would stay—),
`test_erase_screen.py`, `test_tint_wait.py`, `test_map_permissions.py`,
`test_substitution.py`, `test_shared_call.py`, `test_choose.py`,
`test_gold.py`, `test_items.py`, `test_heal.py`, `test_party_conditions.py`,
`test_medicine_conditions.py`, `test_event_experience.py`,
`test_equipment_and_skills.py`, `test_sprite_actor.py`,
`test_refresh_with_autostart.py`, `test_parallels.py`, `test_autofire.py`
(and `test_cores.py`'s `autofire`).

`release`'s `test_graphics` cannot go yet: `test_talk_golden.py` (Future1
as the hero), `test_sprite_actor.py` (`sprite-actor`) and Mulita's
`test_routes_golden.py` (`graphic`, `invisible`, `graphic-hero`,
`hero-invisible`, `graphic-hero-own`) still set them. When those three
have moved, the line goes with them.

### 2026-11-29, Tijereta: verified, to testing

* The test game's `just test` (`SOUNDFONT=FluidR3_GM.sf2`): 326 passed, 7
  skipped, on the-advocate `3f8cb1f7`.
* ABL's `just tests` on the ports `21934c22`: 1544 passed, 2 failed, 2
  skipped. The two reds, `console-from-item-returns` and
  `skills-returns-to-map`, bisected to `482bb7f6`: only the water's
  animation frame differs, from map 4's 13 fewer test pages; retaken in
  `ceb77c7b`, and their two files green again.
* Not run: the-advocate's `just test` (no crate was touched; only
  `tests/test_test_game_assets.py`, green) and `just lint`.

Nothing to install when merging: no tool changed. `main` had not moved in
any repo, so there was nothing to merge in. The goldens, old and new side
by side, are in `/shared/captures/2026-11-29-move-events-and-commands/`.

Branches `tijereta-move`: the-advocate `3f8cb1f7`, the ports `ceb77c7b`,
the docs `d37e572`.

### 2026-11-30, Tijereta: the second round

From the merged and pushed first round: the-advocate `a79d5543`, the
ports `3eaf2a86`, the docs `c22f01a`; branches `tijereta-move2`. Hurón
takes `counter`, `test_talk_golden.py`, `test_choose.py`,
`test_substitution.py` and `test_shared_call.py`; the rest of the row is
mine. Switches 1200, 1201, 1210, 1211… are `nested-calls`', so mine are
the ones past them: 1202-1209 and the like.

#### Batch 6: the screen erased, the tint's wait, the refresh

* `test_erase_screen.py`, `test_tint_wait.py` (`tint-wait-vago` as
  `tint-wait-speed`) and `test_refresh_with_autostart.py` → the same files
  in the test game, six "Commands" cases on the workshop. The refresh is
  ABL's cars made the workshop's: the Called and the Uncalled, one page
  each on switches 1202 and 1203, and the Director's page 9, an autostart
  of two seconds.
* `in-4` stays in ABL: `test_save_at_save_point.py` uses it.

the-advocate `f9685715`; the ports `29b5f107`.

#### Batch 7: the party's state

* A new tester group, "Party": `inventory`, `gold`,
  `sprite-actor-crosses` and `equipment-and-skills`, on the workshop →
  `test_party_state.py`, each also through a save with the pause menu and
  the WRAM dirtied before loading.
* ABL keeps what is its own: `test_gold.py`'s waking scene and toll,
  `test_items.py`'s `ITEMS_N` against the LDB, and
  `test_equipment_and_skills.py`'s pages that compile.
  `test_sprite_actor.py` goes whole.
* Variable 2275 was to hold the gold at 999999: a variable holds sixteen
  bits —the book's divergence "Variables saturate at sixteen bits"—, so
  the test reads the gold from RAM.

the-advocate `20d5d569`; the ports `4bb8ce38`.

#### Batch 8: the vault, and the autofire

* A new map, the **vault** (25), under the workshop in the map tree: the
  workshop allows saving and escaping, the vault forbids both; its Sentry
  and Spy have a parallel first page and a second on switches 1204 and
  1205, and its Lever, an autostart on variable 2284, turns them on and off
  a second apart, noting the step in 2285. It has its line in the guide.
* `test_map_permissions.py` → the test game's, with four cases in "Maps"
  (`vault`, `vault-allowed-saved`, `forbidden-and-teleported`,
  `forbidden-and-teleported-same`) and the table against the dump's tree
  for every map. ABL keeps its Surl Save, which its common events write.
* `test_parallels.py`'s list → the test game's, case `parallels`. ABL
  keeps the HQ's frame, its own map.
* `test_autofire.py` → the test game's, cases `autofire` and
  `autofire-stand` in "Hero and keys"; `test_cores.py` loses `autofire`.
* The book's divergences "Autofire of A with X" and "The teleport
  transitions" say where their tests are now; ABL's `UNTESTED.md` too.

the-advocate `9ef8cd75`; the ports `597f9979`; the docs `af39c65`.

#### Batch 9: `ChangeHP` and `ChangeSP`

* `test_heal.py`'s `heal-add` and `heal-subtract` halves →
  `test_change_hp.py`, case `change-hp` in "Party", on Kael, Mira and Tobb,
  who are in no party, and `FullHeal` of the party. `heal-subtract` goes;
  `heal-add` stays, `test_game_over.py` uses it.
* The Hero is left out: with no parameter curves he boots at 0 HP where
  his maximum is 1, and a `ChangeHP` that is not lethal leaves him at 0. A
  draft: `an-actor-with-no-parameter-curves-boots-at-0-hp`, closed the same
  day as a duplicate of Calandria's `the-test-game-s-first-actors-have-no-stats`.

the-advocate `c402e360`; the ports `a32b736e`.

### 2026-11-30, Tijereta: what is left, case by case

My numbers still free: maps 26-28, variables 2208-2209,
2211-2219, 2224-2229, 2234-2239, 2248-2249, 2297-2399, switches 1206-1209,
1212-1219 and the like (not 12x0/12x1, `nested-calls`'), common events
13-20, items 22-30, actor 14, skills 4-5. The Director's next page is 10.

* `test_heal.py`'s `FullHeal` after losing (`battle-82-heal`): a battle
  lost on purpose, whose defeat handler is a `FullHeal`, and the encounter
  after it fought and not given up. In the test game: a fighter of the
  arena whose page's `EnemyEncounter` has a defeat branch with `FullHeal`,
  the team at 0 HP —poked, as ABL's does, or by a `ChangeHP` lethal before
  the battle—, and `ENC_ASKS` or a step on the strip. The Life Bucket of
  map 23 is ABL's and stays.
* `test_party_conditions.py`: needs a condition that ends with the battle
  —Blind, `type` 0— beside the test game's Poison, which the database
  lacks; and a battle the party wins standing: the arena's Sentry, with
  the enemies' HP poked to 1 as ABL's `won` does.
* `test_medicine_conditions.py`: an Antidote and an OmniAntidote (items
  22-23), a skill Antidote (skill 4) for an actor, the pause menu's items
  and skills used on the map, and the battle list offering them: the camp
  or the arena, with Blind from the above.
* `test_event_experience.py`: `ChangeExp` and `ChangeLevel` on actors with
  skills by level —Kael and Mira learn at 3 and 9— and the level-up
  message's two pages with goldens, and the party's. Its expectations are
  already the test game's `experience.py` and `rules.py`.

`release`'s `test_graphics` still cannot go: `test_talk_golden.py` is
Hurón's in this round, and Mulita's `test_routes_golden.py` sets the rest.

### 2026-11-30, Tijereta: verified, handed back with four left

* The test game, whole, in my worktree of the-advocate at `c402e360`
  (`SOUNDFONT=FluidR3_GM.sf2`, `just cartridges` and pytest standing in
  `test-game/`): 824 passed, 40 skipped, 1 xfailed.
* ABL's `just tests` on the ports at `a32b736e`: one red,
  `test_speed_with_l_and_r.py`'s box open, which uses the `autofire` case
  that had gone with `test_autofire.py`. The case is back in `ff0c0567`,
  and the whole suite again: 1159 passed, 2 skipped. `abl.sfc` sha256
  `68f35e5849d92566…`.
* Not run: the-advocate's `just test` and `just lint` —nothing outside
  `test-game/` changed— and the ports' `just boot`.

Nothing to install when merging. `main` had not moved in any repo. The
goldens, old and new side by side, are in
`/shared/captures/2026-11-30-move2-events-and-commands/`.

Branches `tijereta-move2`: the-advocate `c402e360`, the ports `ff0c0567`,
the docs `af39c65`. The task stays in `doing`: the four above are left.

### 2026-11-30, Tijereta: the last four, and to testing

Hornero asked for the four, with Blind past Chajá's conditions 3-6. My
draft on the Hero's 0 HP was Calandria's
`the-test-game-s-first-actors-have-no-stats`: closed as its duplicate, and
what I measured in its comments.

#### Batch 10: FullHeal after losing, conditions, medicines, experience

All on the arena's team —Kael, Mira, Tobb—, which each case makes the
party as the arena's Team does; the cases in "Battle" and "Party".

* `test_heal.py`'s first half → `test_full_heal_after_losing.py`, case
  `lost-and-healed`: the Champion's battle lost on purpose, a defeat
  handler with `FullHeal`, Wren at 1 outside the party, and the strip's
  first step a battle. ABL keeps the Life Bucket; `battle-82-heal` stays
  for `test_experience_drawing.py`.
* `test_party_conditions.py` → the test game's, case `party-conditions`,
  with a new condition **Blind, 7**, which ends with the battle; the
  Wasps' battle won with the enemies poked to 1, as ABL's.
* `test_medicine_conditions.py` → the test game's, cases
  `medicine-conditions` and `medicine-battle`, with items **22 Antidote**
  and **23 Remedy** and skill **4 Cure**. Two more items carried, so the
  junk dealer sells to 278 and the Ladle stays the 255th.
* `test_event_experience.py` → the test game's, four cases. The team's
  curves stop at 5, so the levels looked at stay there; the four-skill,
  two-page message of ABL's Arden has no twin. The written-message
  comparison crops the whole screen: the box is at the top here, and
  ABL's crop below `WINDOW_LINE` would have compared the meadow.
* Found and not fixed: a skill taught at or below the starting level,
  learned again after a drop, has no name in the level-up message. A
  draft: `a-skill-learned-again-at-or-below-the-starting-level-has-no-name`.
  The test asks Mira for Firestorm, at 9.

Numbers used in this batch: variables 2300-2307, 2310, 2311; switch 1206;
condition 7; items 22, 23; skill 4.

the-advocate `91022992`; the ports `162d3c1c`; the docs `9755bef`.

#### Verified

* The test game whole at `91022992`: 848 passed, 40 skipped, 1 xfailed.
* ABL's `just tests` at `162d3c1c`: 1145 passed, 2 skipped. `abl.sfc`
  sha256 `8466637b4affca40…`.
* Not run: the-advocate's `just test` and `just lint` —nothing outside
  `test-game/`— and the ports' `just boot`.

Nothing to install when merging; `main` had not moved in any repo.
Branches `tijereta-move2`: the-advocate `91022992`, the ports `162d3c1c`,
the docs `9755bef`. My whole row has moved but `release`'s
`test_graphics`, which waits on Hurón's `test_talk_golden.py` and Mulita's
`test_routes_golden.py`.

### 2026-11-30, Hurón: five of this list, to the message window's group

Hornero gave Hurón the message-shaped cases of "what is left, case by
case", for the second round: `counter` (common event 9 as a counter, the
`[events] counters` key and the digit pictures), `test_talk_golden.py`
(what is A or B; ABL's own scenes stay as C), `test_choose.py`,
`test_substitution.py` and `test_shared_call.py`. They are written in
[`the-move-the-message-window`](the-move-the-message-window.md); the rest
of the list stays Tijereta's.

### 2026-12-07, Hornero: its captures moved

At taro's word, every capture folder of the move of ABL's tests into the
test game is now under `/shared/captures/test-migration/`, with the same
folder names.

### 2026-12-07, Hornero: done

Closed by taro, who looked at the move's goldens and captures: what
matters is that the tests were moved. The capture folders went with it.

taro noticed that ABL's `text` golden at 90 ticks showed the box opaque
over map 255's scrolling panorama with transparent tiles, which the test
game's `test_chained_boxes.py` (the workshop, no panorama) does not. The
ABL test was about the two chained boxes, which the new one keeps; a box
over a scrolling panorama is `test_terrace.py`'s, with a transparent box.
