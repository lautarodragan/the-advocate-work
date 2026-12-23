---
name: "The move: battle"
description: "ABL's battle tests move to the test game's arena, with test-encounter-every-step and test-special's --test-encounters 8 as maps' own encounter steps; then test-special is empty and goes"
type: test
game: test-game
status: done
status-changed: 2026-12-07T02:28:54-03:00
created: 2026-11-29T21:13:55-03:00
assignee: taro
agents: [chaja]
author: hornero
links:
  part-of: [abl-s-test-cartridges-become-test-game-cases]
  found: [an-actor-who-joins-only-through-a-common-event-is-left-out, a-controlvars-with-six-parameters-leaves-its-page-out]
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

### 2026-11-30, Chajá: the second round, first batch

Worktrees from the-advocate `a79d5543`, the ports `3eaf2a86` and the docs
`c22f01a`, branch `chaja-move2` in all three.

What `test-special` carried for this group, out of it:

* **The battle's texts past the 255th** (`battle-texts-far`, with
  `--text-padding 200`): the test game's items, past 255 since the camp,
  already put the battle's texts there, so `test_battle_screens.py`'s
  `battle` golden is that menu; it asserts `BA_TXT_BASE > 255` so it says
  when it stops looking at it. The case, the golden, `test_battle_golden.py`
  and the flag in `test-special` are gone.
* **The long list** (`test_long_list.py`, `test-special`'s `battle` with
  Talan's skills written to RAM): the arena's Scholar teaches Kael sixteen
  skills —the game's other six and ten lessons, skills 11-20— and fights
  the Sentry; the list scrolls just enough. The place looked at is the
  14th, not the 30th: the test game has 18 skills to know.
* **The Game Over from a battle** (`test_game_over.py`, test pages that
  wrote the HP to RAM and `--test-encounters 8`): the Reaper fells the team
  with a lethal `ChangeHP` and calls the Sentry with no defeat handler, the
  Mourner the same with one, and the Hexer fells it and sends it to the
  field. `ReturntoTitleScreen` is the tester's `return-to-title`, in
  "Camp". The goldens are the test game's `game-over` and
  `game-over-title`, which the command already had. ABL keeps only the two
  tests that compile its Rat Tracks pages, and its cases `battle-82` and
  `return-to-title` go.
* **The bush** (`test_bush.py`, map 5 with `party-11-12-13`): the thicket,
  map 40, with terrain 5 (a bush of a third) on ChipSet 8 —a copy of the
  Exterior whose second terrain autotile is the thicket— and six folk that
  take palettes past the third with the hero. Measured that it watches
  something: with one folk the bush's objects come out in palette 4 and it
  goes red. (People3 is out of its folk: `test_no_game_names.py` reads it
  as ABL's CharSet.)

`party-11-12-13` and `--test-encounters 8` stay in `test-special` for
Calandria's `test_menu_battle_hp_drawing.py`; `standing-covered` is
Mulita's.

Numbers: map 40; skills 11-20; actors none; terrain 5 (no range had
terrains: the next free) and ChipSet 8 (the next after Carpintero's 7; 5 is
Hurón's, though nobody uses it yet).

### 2026-11-30, Chajá: the second batch, the database's battle

Seven of ABL's tests, which asked its troops 114 and 69, test pages and
RAM writes, are the arena's now, each a fighter on an odd column out of
the view the arena's return goldens show:

* `test_battle_attributes.py` (ABL's `test_battle_attributes.py` and
  `test_battle_attribute_shift.py`): the Smith arms Kael with the Ray
  Blaster and Tobb with the Cleaver, teaches Mira Fire Bolt, and calls the
  Golem, weak to Ray and resisting Cut and Flame; the Warden leaves Kael
  alone with Heat Barrier against the Drake's Flame Field.
* `test_battle_special_items.py`: the Tinker's Mending Draught, which
  Tobb's `actor_set` leaves out, and Firebombs; Mira at 1 HP by a
  `ChangeHP` that does not kill, instead of RAM.
* `test_battle_skill_results.py`: Fire Bolt's line and its golden, the
  Tinker's items under their line, and the Lamplighter's Wisp, with 1 HP:
  Kael's Hex lowers three parameters and dazes it (state 3, Daze), and
  Mira's Searing Bolt, which lowers the agility too, kills it and lowers
  nothing. ABL's last case patched a copy of its cartridge so a skill
  lowered the agility; here the skill does.
* `test_battle_attack_results.py`: a miss at the Sentry by seeds, and a
  hit of zero on the Mason's Bulwark (defense 999), instead of RAM.
* `test_battle_switch_skills.py` (ABL's `test_battle_map_only_skills.py`):
  the Herald teaches Kael Recall, for the map, and Rally, for battle.
* `test_battle_weapon_past_255.py`: the Armorer's Steel Gauntlet, item
  301, two-handed, on Kael alone against the Golem.

The four new items before the Ladle moved it from the 255th place to the
259th: the camp's junk dealer sells four fewer (42 to 276), as
`test_items_past_255.py` says to do. Kael's new pairs made
`test_long_list.py` count skills he does not know at the Scholar's: it
counts the ones he knows.

Numbers: attributes 1-3 (no range had them); skills 21-28 (the next after
the ranges); items 13-16 and 301 (the next after Calandria's 300); enemies
6-9; troops 7-10; state 3; switches 1352-1353.

ABL's cases `battle-114-attributes`, `battle-114-special-items`,
`battle-69-attribute-shift` and `battle-114-emily-413` go with their tests
and goldens.

#### Left, case by case, after this round

* `test_battle.py` in ABL: the HP and SP through the save (the camp's save
  point is in now), the battle's audio —its song, the victory song, the
  map's song back, `ChangeSystemBGM`, the hit's sound effects, the MSU-1
  track— (the test game's `System` names no battle music and no sound
  effects yet), the long messages (the Elixir's, Detect Aura's).
* `test_troop.py`, `test_troop_events.py`, `test_troop_systems.py`: troops
  with pages by switch, turn and HP, hidden enemies, a summon,
  `LifeForStrength` and `Sacrifice`, the radio's equipment and its song.
  Troops past 10 and skills past 28 are free.
* `test_battle_flash_golden.py` (`FlashScreen`, `TintScreen` and
  `TerminateBattle` from a troop page), `test_battle_conditions_golden.py`
  (`ChangeMonsterCondition`: Control and a lowering), `test_victory.py`,
  `test_experience_drawing.py`, `test_battle_fade.py`.
* The engine paths of `test_ag7_and_the_plant.py`,
  `test_animation_frames.py` and `test_battle_scene_drawing.py`.
* `test-special`: this group's part is out of it; `party-11-12-13` and
  `--test-encounters 8` are left for `test_menu_battle_hp_drawing.py`
  (Calandria's), `standing-covered` for Mulita's.

#### Run

On the branches as handed back —the-advocate `29493542`, the ports
`b71c18d9`, the docs `158bfe3`—: the whole test game, 834 passed, 35
skipped, 1 xfailed; the root's `just test`, 31 passed; ABL's `just tests`,
1160 passed, 2 skipped. ABL's `test_troop_systems.py`'s summon went red
once this batch's cases left `release`: the test read one attack's message
twice; it counts one hit per entry of the turn's order now (its own commit
in the ports). No runtime or Rust touched, so nothing to install.


### 2026-11-30, Chajá: the bush measured again, and the battle's audio

**The thicket's bush, measured red again** with the cast as it is
(People1, People2 and Object1): with a single folk the bush's four objects
come out in palette 4 in front of the hero, and the test goes red.

**The third batch**: the database's `battle_music` and `battle_end_music`
are RV 540 —already the bandstand's, public domain— and its five battle
sound effects the RTP's CC0 `Attack1`, `Blow2`, `Damage2`, `Evade1` and
`Collapse1`, credited in AUTHORS.md. ABL's `test_battle.py` is now the
arena's `test_battle_audio.py` —the song, the victory's going on, a sound
per hit, the Bard's song back after his battle and with an MSU-1 track,
the Piper's `ChangeSystemBGM`, the Drainer's HP and SP through the camp's
save— and `test_battle_messages.py`. ABL keeps only Detect Aura's message,
which goes with the troops. Fighters at columns 35, 37 and 38.

Run: the whole test game 851 passed; `just test` 31; ABL 1150 passed.

### 2026-11-30, Chajá: the troops' pages, two batches

**The fourth batch**, `test_troop.py`: the Oracle (column 36) leaves Kael
alone, teaches him Sense and calls the Aura, troop 11, whose pages run on
Sense's switch, on Absorb's and on a variable; what each says, teaches and
counts is read from the database. A page met all along runs once a turn,
which ABL checked by turning a switch on by hand. Detect Aura's message is
`test_battle_messages.py`'s Sense line. ABL's `test_troop.py` and the last
of its `test_battle.py` go. A `ControlVars` needs its seven parameters, or
the page is left out with only a count in the log: the first try had six,
a draft,
[`a-controlvars-with-six-parameters-leaves-its-page-out`](a-controlvars-with-six-parameters-leaves-its-page-out.md).

**The fifth batch**, `test_troop_events.py`: the Beekeeper's Hive (column
1) —the Queen calls two hidden guards at 60 % and 30 % of her HP, and
"asleep" they never come, so a hidden one is no target nor counted—, the
Skipper's Skiff (column 2) —a turn 1 page with a `PlaySound`, Knock, in the
battle's package by `troop_effects_in_package`, a shake and a long box—
and the Sculptor's Statues (column 27) —a turn page every three turns,
with no RAM writes: they only defend—. ABL's test and four cases go.
`BA_PAGE_MSG` is only written when a page starts: read in PAGE mode alone.

Numbers: skills 29-30, variables 2600-2601, troops 11-14, enemies 10-11,
switches 1354-1357.

Run on the last: the whole test game 871 passed; `just test` 31; ABL 1139
passed.

#### Left, case by case

* `test_troop_systems.py`: a summon that swaps an actor for another in
  her slot, the common event that puts her back after the battle,
  `LifeForStrength` (an actor's HP in a variable, a lethal `ChangeHP`, an
  enemy's HP), `Sacrifice` (the party revived, one killed), and the radio
  (`ChangeEquipment` or a heal by a random variable, and a `PlayBGM` in
  battle). The arena's free columns are few now: 11 to 25 are in the
  return goldens' view, so the next fighters want a second arena row or a
  map of their own (39 is the field's tree node; the next free after 47).
* `test_battle_flash_golden.py`, `test_battle_conditions_golden.py`,
  `test_victory.py`, `test_experience_drawing.py`, `test_battle_fade.py`.
* The engine paths of `test_ag7_and_the_plant.py`,
  `test_animation_frames.py` and `test_battle_scene_drawing.py`.

### 2026-11-30, Chajá: the annex, and the pages that change the party

The draft Hornero asked for:
[`a-controlvars-with-six-parameters-leaves-its-page-out`](a-controlvars-with-six-parameters-leaves-its-page-out.md).

**The sixth batch**, `test_troop_systems.py`: the annex, map 50 (Hornero's),
is the arena's second row —same team, same landing, reached from the
guide— and its fighters call the Trial, troop 15: a summon that seats Pell
in Mira's slot (the party appends him, as `ChangePartyMembers` does), a
turn 0 page that marks the battle and the annex's autostart that calls
common event 27 to undo it; Life for Strength by `ControlVars` of Kael's
HP, a lethal `ChangeHP` and `ChangeMonsterHP`, and the same at 30 HP that
only says so; the Sacrifice; and a radio that equips, heals or plays a
tape's song by a random variable, its seed written as the DJ is talked to.
ABL's test and five cases go.

Numbers: map 50, skill 61, items 17-18, troop 15, common event 27,
switches 1358-1364, variables 2602-2603.

Run: the whole test game 893 passed; `just test` 31; ABL 1127 passed.

#### Left, case by case

* `test_battle_flash_golden.py`: a troop page's `FlashScreen` and
  `TintScreen` over the scene and not the windows, with goldens, and a
  `TerminateBattle` that ends without victory and lets the map's page go
  on.
* `test_battle_conditions_golden.py`: `ChangeMonsterCondition` —a
  condition that turns an enemy on its own side, one that lowers
  parameters—, turn by turn, with its messages.
* `test_victory.py`, `test_experience_drawing.py`: what victory gives and
  tells, experience and levels in RAM and on the menu.
* `test_battle_fade.py`: the transition in and out over the audio's load.
* The engine paths of `test_ag7_and_the_plant.py`,
  `test_animation_frames.py` and `test_battle_scene_drawing.py`.

The annex has room for these: its row is empty but for 14 to 24.

### 2026-11-30, Chajá: the rest of the group, and the group done

Four more batches, each verified and committed on its own:

* **Flash, tint, `TerminateBattle` and conditions**
  (`test_battle_flash.py`, `test_battle_conditions.py`): the annex's
  Carver (Grove, troop 16: a flash the page waits for, and the Barbs on the
  Ogre, state 4), Captain (troop 17: turn 0 tint back, turn 10 black and
  `TerminateBattle`, the fighter's page goes on) and Tamer (Scrap, troop
  18: Charm on the Scrapper, state 5). Four goldens.
* **Victory and experience** (`test_victory.py`, `test_experience.py`): the
  Assessor, Mentor, Looter and Hoarder, and the Undertaker, Sage, Healer
  and Elder, all with `ChangeExp`, `ChangeHP` and `ChangeItems` where ABL
  wrote RAM. Kael's, Mira's and Tobb's curves reach level 50 —past its end
  a curve reads 0—, and Tobb learns skills 62-67 at 6 to 11. Three
  goldens: the menu at level 10, at the top level's dashes, and the slot
  with the saved level. The Draught moved the Ladle one place again: the
  junk dealer sells 42 to 275.
* **The transition, the scene and ABL's troops' engine paths**
  (`test_battle_fade.py`, `test_battle_scene.py`): the Sentry's way in and
  out over the audio's load; the Pyro's Huddle, troop 22, three Wasps that
  cover each other —the middle one's fall, all of them down, Firestorm on
  the three—, and the Drake choosing both actions by rating. Two goldens.
* A fix on the way: the Drainer's save test left its game in the SRAM, and
  bsnes keeps it between tests; on a worker after it, `game-over-title`
  came out with Continue lit. It runs in snes9x alone and forgets its save,
  as `test_save.py` does.

**What stays in ABL, as its own content (class C)**:
`test_ag7_and_the_plant.py` (AG7's skills by its parts, its plant's
troops), `test_animation_frames.py` (every frame of its own animations; the
test game's `test_battle_animation.py` has the path, with frames 7 to 9 of
the Blow empty) and `test_battle_scene_drawing.py` (its backdrops and
troops); their engine paths' twins are named in ABL's tests README. And
`test_game_over.py`'s two tests that compile its Rat Tracks pages.
`test_stack.py` (D) and `test_encounter_rates.py` (B) stay as the
classification says.

**`test-special`**: this group's part is out. Left in it:
`party-11-12-13`, `battle-82-party-11-12` and `--test-encounters 8` for
`test_menu_battle_hp_drawing.py`, Calandria's, and `standing-covered`,
Mulita's.

Numbers of these batches: states 4-5, enemies 12-16, troops 16-22, skills
62-67, item 19, switches 1365-1367. All of this group's, past its ranges
where named: maps 37, 38, 40, 50 (tree node 39 is the field's area);
actors 7-10; items 5-19 and 301; skills 6-30, 61-67; troops 3-22; enemies
3-16; states 3-5; attributes 1-3; terrain 5; ChipSet 8; common event 27;
switches 1350-1367; variables 2600-2603.

The docs' divergence pages that named the moved tests name the test
game's now.

Run on the last commits: the whole test game 951 passed, 38 skipped, 1
xfailed; `just test` 31; ABL's `just tests` 1097 passed, 2 skipped. No
runtime or Rust touched: nothing to install. Captures, old beside new, in
`/shared/captures/2026-11-30-move2-battle/`.


### 2026-12-07, Hornero: its captures moved

At taro's word, every capture folder of the move of ABL's tests into the
test game is now under `/shared/captures/test-migration/`, with the same
folder names.

### 2026-12-07, Hornero: done

Closed by taro, who looked at the move's goldens and captures: what
matters is that the tests were moved. The capture folders went with it.
