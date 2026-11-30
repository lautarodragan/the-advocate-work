---
name: "The move: battle"
description: "ABL's battle tests move to the test game's arena, with test-encounter-every-step and test-special's --test-encounters 8 as maps' own encounter steps; then test-special is empty and goes"
type: test
game: test-game
status: doing
assignee: chaja
agents: [chaja]
author: hornero
links:
  part-of: [abl-s-test-cartridges-become-test-game-cases]
  found: [an-actor-who-joins-only-through-a-common-event-is-left-out]
---

**What moves**: the battle group of the classification, on top of [`battle-tests-without-simulate`](battle-tests-without-simulate.md); `test-encounter-every-step` (a map whose encounter steps are 1) and `test-special`'s `--test-encounters 8` (the arena's field with 8); the engine paths of `test_ag7_and_the_plant`, `test_animation_frames` and `test_battle_scene_drawing` (ABL's troops stay, C). When the others' moves are in, `test-special` is empty and goes —Hornero says when—.

taro, on 2026-11-29, for the whole move:

> Continuá con toda la mudanza en el orden y paralelismo que puedas, hasta que solo queden los `release` de los juegos que no son el test game.

The rule is the parent's —[`abl-s-test-cartridges-become-test-game-cases`](abl-s-test-cartridges-become-test-game-cases.md), Carpintero's classification in its comments—: a case in the test game is a real situation reached by playing, not a test page; ABL's case, test and goldens go in the same change; B and C tests stay in ABL.

## Log

### 2026-11-29, Chajá: started; the arena, the strip and the encounters

Worktrees from the-advocate `fc1845ae` and the ports `876295f0`, branch
`chaja-move` in both. The first batch is the encounters:

* **The arena**, map 37: fighters in a row along the top —for now the
  drummer, whose choice is a `ChangeEncounterSteps` of 10 or of 0—, a
  fence, and below it **the field**, node 39, an area of the tree with the
  Wasps (troop 3) in a map whose `encounter_steps` are 8 and which has no
  troop of its own. Its node names a backdrop of our own,
  `Backdrop/Arena.png`, drawn by a script: EasyRPG's RTP has no
  backdrops, and only the Hornet for a battler.
* **The strip**, map 38: `encounter_steps` 1, the Wasps.
* **The arena's team**, actors 7 to 9 —Kael, Mira and Tobb—, the party on
  arriving at either map: an autostart page that changes the party and
  erases itself. With the Hero, who has no parameters, a random battle was
  lost before it opened and the game went back to the meadow.
* The battle terms only the battle shows, so its commands and messages
  say something. The test game's terms were all empty. HP, SP and Normal,
  which the pause menu shows too, are left empty so as not to move the
  menu's goldens, and so are Item and Skill: in RPG Maker 2000 the battle's
  commands and the pause menu's are the same two terms, and with them
  `test_leader_name.py`'s `renamed-menu` moved —its two commands, and the
  colour of "Death"—. The battle's Skill and Item rows are blank until
  the test game has its terms.

Found on the way:

* **A zero after a digit came out as a 1** in the text layer's numbers
  (`tl_number`'s `digit`, `runtime/text_layer.s`): 300 HP were drawn
  "310", 400 "410", in the battle's band and on the text screens. Fixed
  in the runtime, since every battle golden of the arena would have baked
  it in.
* **An actor who joins only through a common event has no name nor sprite
  in the cartridge**: `possible_members` and `possible_leaders` in the
  converter's `scan.rs` sweep the maps' pages and not the common events'.
  Kael led the team from common event 27 and walked undrawn, and the
  battle's band had no names. The team joins from the maps' pages
  instead; a draft,
  [`an-actor-who-joins-only-through-a-common-event-is-left-out`](an-actor-who-joins-only-through-a-common-event-is-left-out.md).

### 2026-11-29, Chajá: three batches in, and what is left

#### Done, each with ABL's side deleted in the same change

* **Encounters**: `test_encounter_every_step.py`, `test_encounter_steps.py`
  and `test_battle_golden.py`'s `encounter` and `encounter.before` are the
  test game's `test_encounters.py`. ABL's cartridge
  `test-encounter-every-step` and four cases are gone.
* **The core of `test_battle.py`**: 23 tests —HP and SP of the level, the
  books, the critical, the skills, the handlers, fleeing, the averages, the
  menu's order, an actor without skills— are the test game's
  `test_battle.py`, against the arena's Sentry, Runner, Brawler and Squire.
* **The battle screens**: `test_battle_golden.py`'s screens and return to
  the map are `test_battle_screens.py`, ten goldens; ABL's cases
  `battle-item` and `battle-droid` are gone.
* **The items in battle**: eight tests of `test_battle.py` are
  `test_battle_items.py`, with five fighters who hand out the items.

Numbers used: map 37 (the arena), 38 (the strip), tree node 39 (the field,
an area); actors 7-10, items 5-12, skills 6-10, troops 3-6, enemies 3-5;
switches 1350 and 1351. Common events, states, animations and variables:
none. The 2600s first used for switches do not exist (the table ends at
2047); Hornero moved this group's switches to 1350-1399.

#### Left, case by case

* `test_battle.py` in ABL: the HP and SP through the save (needs the test
  game's save point, Calandria's), the battle's audio —its song, the victory
  song, the map's song back, `ChangeSystemBGM`, the hit's sound effects,
  the MSU-1 track— (needs the test game's music, Cardón's MIDIs, and sound
  effects it does not carry), the long messages (the Elixir's, Detect
  Aura's).
* `test_battle_golden.py`'s `battle-texts-far`, with `test-special`'s
  `--text-padding`, which Hornero gave this group: it needs a test game
  with more than 255 texts, which Calandria's 256 items give once merged.
* `test_long_list.py`: an actor who knows more skills than the window
  shows; skills 11-20 are free for it.
* `test_battle_attributes.py`, `test_battle_attribute_shift.py`,
  `test_battle_special_items.py`, `test_battle_skill_results.py`,
  `test_battle_attack_results.py`, `test_battle_map_only_skills.py`:
  the database's attributes and special items in the arena.
  `test_battle_weapon_past_255.py` waits for Calandria's items past 255.
* `test_troop.py`, `test_troop_events.py`, `test_troop_systems.py`: troops
  with pages, hidden enemies, a summon.
* `test_battle_flash_golden.py`, `test_battle_conditions_golden.py`,
  `test_victory.py`, `test_experience_drawing.py`, `test_battle_fade.py`.
* `test_game_over.py`: it still uses `test-special`'s `--test-encounters 8`
  and `party-11-12-13` for a lost random battle; in the test game a map
  whose troop is the Champion, and EasyRPG's `GameOver/` picture.
* `test_bush.py`: a bush terrain on a map whose characters take seven
  palettes.
* The engine paths of `test_ag7_and_the_plant.py`,
  `test_animation_frames.py` and `test_battle_scene_drawing.py` (an enemy
  choosing by its parts, an animation's empty tiles, a composed battler).

#### What is left of `test-special` after this group's part

Its cases `standing-covered`, `party-11-12-13`, `party-11-in-255`,
`battle`, `battle-82-party-11-12`, `push`, `party-empty` and
`party-empty-enters`, and its flags `--hero-above`, `--test-encounters 8`,
`--text-padding 200` and `--no-speed-keys`. Of those, this group's are
`--test-encounters` and `party-11-12-13` (`test_game_over.py`,
`test_bush.py`), `battle` (`test_long_list.py`, `battle-texts-far`; also
`test_stack.py` and `scene.py`) and `--text-padding`.

#### Run

The test game's `just test`, 325 passed and 7 skipped before the items
batch, and its four battle files after it, 79 passed; ABL's whole suite
with this branch's tools once, 1606 passed and one red,
`test_volume_and_tempo.py`'s tempo 150, which is red with the global tools
on `fc1845ae`/`876295f0` too: not this branch's. The runtime's digit fix
moved no golden, in ABL nor in the test game.


### 2026-11-30, Chajá: the merged tree's reds

Worktrees from the-advocate `5817c4d2` and the ports `2ae3443c`, branch
`chaja-reds` in both.

* **The test game's battle goldens** —`battle`, `battle-white`,
  `battle-sentry`, `battle-item-white`, `battle-skill-white` and
  `encounter`— moved because `terms.json` now carries the camp's terms: the
  band shows the condition, HP and MP, and the command window Skill and
  Item, which were blank. Looked at side by side, that is all that
  changed, and bsnes agrees at 15 bits: retaken in their own commit.
* **`ARDEN = 15`** in the test game's `tests/battle.py`, with its comment,
  came over from ABL's helper and nothing used it: gone.
  `test_no_game_names.py` also flags `People3` in `test_routes.py`, which is
  Mulita's yard and EasyRPG's RTP's CharSet name, not ABL's: left to that
  group.
* **The Book of Three's `m-dathyl-battle`** golden had the text layer's
  zero bug baked in —414 for 404, 610 for 600—: this group's `tl_number`
  fix is what moved it. Retaken in the ports.

Side by side in `/shared/captures/2026-11-30-move-reds-battle/`.

#### Run

The test game's battle files, 34 passed after the retake; the ports'
`test_the_end`, passed on both cores. The whole test game on the branch:
753 passed, 35 skipped and 17 red, the same 17 the merged tree had outside
this group —bandstand, change-system, gallery, items past 255, long book,
MSU twins, routes, save slots, title—, none of them battle. `just test`:
only `People3`, Mulita's.
