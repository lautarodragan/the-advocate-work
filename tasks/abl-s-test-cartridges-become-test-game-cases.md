---
name: "ABL's test cartridges become test game cases"
description: "ABL builds eleven cartridges, ten of them only for engine tests that need what A Blurred Line does not have —faces, ChangeSystemGraphics, twins, a missing teleport, a 4bpp title, the MSU-1 path, a vblank probe—, and its release carries 367 test pages besides the game; those are the engine's cases, and they move to the test game as real situations, without test pages that jump into a state"
type: test
game: test-game
status: done
status-changed: 2026-12-07T02:28:54-03:00
created: 2026-11-24T02:37:28-03:00
assignee: taro
agents: [carpintero]
author: taro
links:
  has-part: [abl-s-eraseevent-tests-leave-for-the-test-game, the-test-game-s-vblank-probe-as-heavy-as-abl-s-memory, the-test-game-lacks-content-abl-s-runtime-branches-need, the-move-the-small-cartridges, the-move-the-message-window, the-move-events-and-commands, the-move-walking-and-pictures, the-move-menu-shop-title-and-saving, the-move-battle, the-move-music-and-the-msu-pair, abl-s-release-test-pages-leave]
  blocked-by: [battle-tests-without-simulate, tests-without-the-stages-subcommands]
  part-of: [golden-game-and-two-repos]
  relates: [a-stage-s-cache-key-once-it-is-a-library, the-test-game-lacks-content-abl-s-runtime-branches-need]
  blocks: [abl-s-step-to-3-becomes-a-test-game-case]
---

**Why**: since 2026-10-02 the engine's ROM tests live in A Blurred Line,
"using ABL as a stage", until the test game existed
([`golden-game-and-two-repos`](golden-game-and-two-repos.md)). It exists and
runs in CI; meanwhile ABL keeps building, for every change, ten cartridges
that exist only for cases the game does not have, and its `release` carries
367 test pages besides the game. Each test cartridge's reason is in its
comment in `abl/advocate.toml` in the ports:

* `test-special`: actors 12 and 13's sprites, flags and text padding that
  would change every other case's images;
* `test-encounter-every-step`: one of `test-special`'s cases with another
  `--test-encounters`;
* `test-twins`: map 255, with 59 twins;
* `test-teleport-missing`: a `Teleport` to a map no cartridge carries;
* `test-msu` and `test-msu-rom`: the same content read from the `.msu` and
  from the ROM;
* `test-change-system`: `ChangeSystemGraphics`, which ABL never uses;
* `test-faces`: faces, which ABL never shows;
* `test-vblank`: a probe that costs every vblank a few lines;
* `test-title-4bpp`: the 4bpp title, which ABL does not need.

It matters more now: while the stage cache keys every answer by the
converter's binary
([`a-stage-s-cache-key-once-it-is-a-library`](a-stage-s-cache-key-once-it-is-a-library.md)),
every change to the converter rebuilds all eleven from cold.

> Yes! They should move to the test game as cases without mocks.

(taro, 2026-11-24)

**"Without mocks"** is the point: a case in the test game is a real
situation —a map made for it, reached by playing, with the assets that
show it—, not a test page that starts the ROM straight into a state, nor a
flag that only a test cartridge carries. It is the same rule as taro's of
2026-11-22, when a separate `play` cartridge was proposed to keep goldens
from moving: "mocking is a code smell". Where a case needs something a
build flag gives today (`--test-encounters`, the vblank probe,
`--title-4bpp`), the task says whether the game itself can ask for it or
why it has to stay a flag.

**What is asked**:

1. **The classification first**, shown to taro: of the 367 cases of
   `release` and the ten cartridges, which test the engine —and move—
   and which test A Blurred Line itself —its content, its maps, its
   story— and stay. The first move of this kind is already on its way:
   [`abl-s-eraseevent-tests-leave-for-the-test-game`](abl-s-eraseevent-tests-leave-for-the-test-game.md).
2. **Then the moves, one subsystem at a time**: the case made in the test
   game, its test there, its goldens looked at by taro before the merge,
   and ABL's case, test and goldens deleted in the same change.
3. **ABL's test cartridges go** as they empty; ABL ends up with
   `release` and the tests only real content finds.

The tests that move also follow
[`battle-tests-without-simulate`](battle-tests-without-simulate.md) and
[`tests-without-the-stages-subcommands`](tests-without-the-stages-subcommands.md):
a case is not moved still asking a stage what to expect.

## Comments

### 2026-11-29, Carpintero: a question for taro

Step 1 of "What is asked", the classification, for you to look at before any
move. Measured on the ports' `e1fba762` with
[`abl-s-eraseevent-tests-leave-for-the-test-game`](abl-s-eraseevent-tests-leave-for-the-test-game.md)
applied (branch `carpintero-erase-event-out`): `tests/cases/` has 384 cases,
and which test asks for each was read with a throwaway script over the
quoted names in `tests/`. 338 are asked for by the engine's tests
(`tests/rpgmaker/`), 29 only by A Blurred Line's (`tests/abl/`), 17 by both
—the `in-<map>` and `nothing` doors, mostly—; 18 more are reached by a name
built in code (`party-11-in-%d`, `standing-%s`, `auto-close-%d`, `push`,
`debug-map`).

#### The rule I used

Four kinds, not two, because the engine's tests are of two sorts:

* **A. Engine, through a test page** —a case that teleports into a state,
  gives a party, items or a troop, and runs the command looked at—: these
  are the mocks. **They move**, and they are almost all of the 338.
* **B. Engine, found on ABL's real content and reached by playing it** —no
  case, or an `in-<map>` door only to get there—: the Tasgarde door, the
  pipe of Lashe, the torches of 148, the portable console, the clearing of
  311, Delcentric's pumps, the farm's VRAM slots, DummyHero as leader.
  These are "the tests only real content finds", which the task says ABL
  ends up with. **I recommend they stay**, and that the test game gets a
  twin only where the engine path has no other test.
* **C. A Blurred Line itself** —the playthroughs, the scenes, the stones,
  the memory, the debug map's doors, the arrival on each map—: **stay**,
  with their cases (the 29) and the `in-<map>` doors.
* **D. Over the whole cartridge** —two cores, the stack, the display
  accesses, the vblank, the decompressed load, the linter, the banks—:
  they run over whatever content the cartridge has; so do
  `test_drum_kit_sounds` and `test_music_writes`, over ABL's songs. They exist on both
  sides already or should: **they stay in ABL as a check of real content,
  and the test game has its own** (it already has `test_terrace.py`'s
  vblank and display accesses, `test_retro.py`, and `just lint`).

#### A: what moves, by subsystem, and the situation in the test game

Each group's situation is a map reached from the meadow's guide or an
entry of its tester —the way the test game already plays its cases—, with
the assets that show it.

| Group | ABL's tests (cases) | In the test game |
|---|---|---|
| **The message window** | `test_message_window_golden` (10), `test_message_layer_above` (3), `test_arrow_and_bar_golden` (7, two of them `test-faces`'), `test_change_system_golden` (6, `test-change-system`'s), `test_variable_in_text`, `test_escapes_in_text`, `test_compositor` | A reading room: a sign at the top, the middle and the bottom of the screen, with and without background, one under a tree's crown (the layer above), a clerk who asks a choice with a face on each side, and a wardrobe that swaps the System for a second one and back. `test_faces.py`, `test_colours.py`, `test_escapes.py` and `test_close_on_its_own.py` are there already |
| **Events and commands** | `test_commands_golden` (54: text, key, variables, flash, tint, timer, pan, shake, animation, window, wait, branches on items, skills and equipment, transitions), `test_talk_golden` (16), `test_erase_screen` (3), `test_tint_wait` (3), `test_map_permissions` (6), `test_substitution` (4), `test_shared_call` (2), `test_party_branch`, `test_conditional_by_direction`, `test_choose`, `test_gold`, `test_items`, `test_heal` (4), `test_party_conditions`, `test_medicine_conditions` (3), `test_event_experience` (5), `test_equipment_and_skills` (3), `test_sprite_actor`, `test_refresh_with_autostart`, `test_parallels`, `test_autofire`, `test_teleport_to_a_missing_map` | Mostly tester entries on the meadow, as `variables`, `labels` and `key-*` are today, and a few places where what is looked at is the map: a chest and a key, a door whose tiles a lever substitutes, a timer, a hall whose map forbids saving and escaping under a parent that allows it. 122 cases: the biggest group, moved in batches by command family |
| **Walking, routes and jumps** | `test_routes_golden` (34), `test_route_turns_and_diagonals` (9), `test_walk_golden` (the `standing-*` and the walks; the arrival on ABL's maps stays, C), `test_routes_moving_away` (3), `test_locked_direction` (4), `test_blocked_jump` (4), `test_stuck_jump` (4), `test_jump_speed` (3), `test_jump_in_place` (2), `test_hidden_hero` (3), `test_empty_party` (2), `test_sound_in_route` (3), `test_route_transparency_golden`, `test_remembered_place` (5), `test_pan_axes` (4), `test_speed_with_l_and_r` (3), `test_teleport_against_rm2k` | A yard with a walker per movement type and a post per route a `MoveEvent` gives (the tester's entries drive the hero), a ledge and a fence to jump into, a floor that gives way (memorize and recall), and a ghost that fades. `test_speed.py`, `test_teleport_mid_step.py`, `test_wrap.py` and `test_camera.py` are there already |
| **Pictures** | `test_pictures_golden` (the six engine cases; `scene-81`, `scene-95`, `scene-311` are ABL's scenes, C), `test_big_pictures_golden` (the paths: the fade, the scroll, the tone, the zoom with music; `scene-49` and the photos of ABL's story stay, C) | A gallery: pictures of our own drawn by script, small and full-screen, moved, toned, scrolled and stuck to the map, and one left up across a battle and the menu. `test_pictures.py`, `test_big_fade_on.py` and `test_map_picture.py` are there already |
| **The pause menu and the shop** | `test_menu_golden` (5), `test_menu_drawing` (5), `test_menu_items_drawing` (3), `test_menu_equipment_drawing` (3), `test_menu_equipment_frames_drawing`, `test_menu_skills_drawing`, `test_menu_skills_golden`, `test_switch_skills`, `test_skills_weapons_drawing` (6), `test_healing_skills`, `test_menu_special_items`, `test_menu_heal_drawing`, `test_menu_conditions`, `test_materials`, `test_item_uses`, `test_menu_battle_hp_drawing`, `test_menu_party_scroll`, `test_end_game`, `test_shop_drawing`, `test_shop_branches`, `test_menu_custom_golden` (3), `test_menu_custom_ways_in`, `test_debug_screen_golden` | A camp: four actors who join by talking to them, a chest of items —medicines, a material, an item of several uses, a special item, a weapon past the 255th item—, a shop that sells and buys, and the test game's own custom menu in `[menus]` (ABL's console is ABL's content and stays with B). `test_shop_switch.py` and `test_screen_letters.py` are there already. The debug screen needs `--debug-screen`: it is a debugging flag, it stays a flag, and so does its cartridge |
| **The title and saving** | `test_save`, `test_save_golden`, `test_title_drawing`, `test_title_golden` (and `test-title-4bpp`), `test_repeat` | A save point on the meadow; the title is the test game's own `Title/`, which only `lint` carries today |
| **Music** | `test_music_package` (5), `test_map_song` (3), `test_song_already_playing` (2), `test_volume_and_tempo` (4), `test_song_fade` | A bandstand: a map with its own theme and volume, a musician who plays a theme at another volume, tempo and fade-in, the same theme twice, and a drum kit. Needs MIDIs of our own or in the public domain, which the test game does not carry yet: that is a choice of yours (below) |
| **Battle** | `test_battle` (8), `test_battle_golden` (5), `test_battle_attributes`, `test_battle_attribute_shift`, `test_battle_special_items`, `test_battle_weapon_past_255`, `test_battle_skill_results`, `test_battle_attack_results`, `test_battle_map_only_skills`, `test_long_list`, `test_troop`, `test_troop_events` (4), `test_troop_systems` (5), `test_battle_flash_golden`, `test_battle_conditions_golden`, `test_victory`, `test_game_over` (5), `test_experience_drawing`, `test_encounter_steps` (3), `test_encounter_every_step`, `test_bush`, `test_battle_fade` | An arena: a fighter per troop who starts its battle when talked to (`EnemyEncounter`, a real situation), troops with pages by turn and by HP, hidden enemies, a summon, attributes, conditions and special items in the database, a field with random encounters by terrain and a strip whose map says one step, and a bush terrain. Blocked by [`battle-tests-without-simulate`](battle-tests-without-simulate.md) —a case is not moved still asking a stage what to expect— |

`test_ag7_and_the_plant`, `test_animation_frames` and
`test_battle_scene_drawing`'s "each troop of `release`" are ABL's troops
and animations: C, they stay; their engine paths (an enemy choosing by its
parts, an animation's empty tiles, a composed battler) go to the arena.

#### B: engine paths found on ABL's content, which I would keep

`test_tile_door`, `test_action_with_route`, `test_touch_head_on`,
`test_still_animation_twins`, `test_turn`, `test_page_graphic`,
`test_auditorium_routes`, `test_erase_event` (311), `test_portable_console`,
`test_parallel_commons`, `test_jump_passes_through`, `test_terrain_damage`,
`test_timer_conditions` (Tangle on fire), `test_number` (Drust Camp),
`test_inn` and `test_inn_golden` (map 20), `test_encounter_rates` (CORE's
forest);
and in `tests/abl/`, `test_walkers`, `test_farm`, `test_paradise`,
`test_hover_tram`, `test_delcentric_pump_golden`, `test_factory_scene`,
`test_leader_without_graphic`, `test_rain`, `test_msu`, `test_msu_effects`,
`test_msu_data`. Each found a bug on a real map, and it is still the only
one that plays it. The ones whose path has no test anywhere else would also
get a twin in the test game: `test_parallel_commons` (a parallel common
event, `COMPAR_N > 0`), `test_delcentric_pump_golden` and
`test_factory_scene` (`posed_stills`, still events drawn into the
background), which are three of the branches
[`the-test-game-lacks-content-abl-s-runtime-branches-need`](the-test-game-lacks-content-abl-s-runtime-branches-need.md)
lists.

#### The cartridges and their flags

| Cartridge | Flag or reason | Can the game ask for it? |
|---|---|---|
| `test-teleport-missing` | a `Teleport` to a map no cartridge carries | **Already done**: the test game's `test_missing_teleport.py` asks the same (the box opens, the page goes on after it, the hero stays on the map) and more (over an erased screen). ABL's test, case and cartridge can go now, with no test game work |
| `test-faces` | ABL carries no face | Yes: the test game has Actor1's faces (`test_faces.py`); its `faces` case, or a new one, asks a choice with the face on each side |
| `test-change-system` | ABL uses one System | Yes, a `ChangeSystemGraphics` in a case. But `WINDOW_SYSTEMS` has code on both sides, so the test game keeps a cartridge with one System too: the content task above says so |
| `test-encounter-every-step` | `--test-encounters 1` | Yes: a map whose encounter steps are 1, which RM2k's map properties allow; the flag goes from it |
| `test-special`'s `--test-encounters 8` | the suite's battle on the eighth step | Yes: the arena's field with 8 steps in its properties. With battles started by talking to a fighter, most tests need no encounter at all |
| `test-twins` | `--test-events-max 16`: map 255's 61 boards past a cap of 16 | Yes, at a cost: a map with more events than the RAM holds (`EV_MAX`, 120 today), a bridge of 130 boards written by a script. It needs `EV_MAX` to stay where it is; if it rises, the map grows. My recommendation: the real map, and the flag goes from ABL; it can stay in the converter for the tools' own tests |
| Zounds's `test-exits` (added by Hornero, 2026-11-29) | `--test-events-max 12`: maps 47 and 51 as if the RAM held 12 events, so 47's east exits are left out and the box that says so is what the player finds (`test_an_exit_left_out_says_so` in the ports' `tests/test_zounds.py`) | Yes, with `test-twins`' map: past `EV_MAX` for real, with an exit among what is left out. Then Zounds keeps only `release` |
| `test-special`'s `--hero-above` | the hero at priority 2, which no RM2k game asks for | No game asks for it, and the path it tests is the one of an "above" event's sprite, which `test_above_the_hero_by_its_page.py` already covers on an event. The flag and `test_above` can go |
| `test-special`'s `--text-padding 200` | battle indices past 255 | Yes: a database with more than 255 items —written by a script, as the maps' tiles are—, which also gives the menu and the shop their "past the 255th" for real. The flag goes |
| `test-special`'s `push` case | a box across the bank boundary | Only by measuring, as now: a library whose books are long enough that one box crosses, with the same assertion before the golden that says when it stopped crossing. It stays a layout test, not a flag |
| `test-special`'s `--no-speed-keys` | a build without L and R | It is a port's choice, not a situation: it stays a flag, in whichever test game cartridge is left without it, or becomes a project key |
| `test-special`'s empty party | `party-empty`, `party-empty-enters` | Yes: a start with nobody, a cartridge whose `party` is empty, which is the database's choice and not a test page |
| `test-msu`, `test-msu-rom` | `--msu-everything` | No, cheaply: a game that needs MSU-1 is one too big for the ROM. It stays a flag, and the pair moves to the test game as two cartridges (`lint` already carries the flag). Vampires Dawn is the real one, and its port could carry the test instead |
| `test-vblank` | `--vblank-probe` | No: it is an instrument, not a situation, and the test game already has its own `test-vblank` with the terrace. ABL's measures A Blurred Line's memory, the heaviest vblank of a real game, which ran over on the console on 2026-11-15: I would keep it, as B |
| `test-title-4bpp` | `--title-4bpp` | Yes: a title picture that does not fit at 8 bits, drawn by script like the test game's other pictures. `lint` would keep the flag for the branch that forces it |
| `release`'s `test_graphics` | Future1, nobodyhere, Crown7 for `ChangeSpriteAssociation` and order 34 | Yes: in the test game the graphics are an event's own pages, and the flag goes from the cases that move |

When they empty, `test-special`, `test-faces`, `test-change-system`,
`test-encounter-every-step`, `test-twins`, `test-teleport-missing`,
`test-title-4bpp` and the MSU pair go: ABL is left with `release` and, if
you agree with B, `test-vblank`.

#### What is yours to decide

1. **B stays or moves.** (a) B stays: twenty-eight tests on ABL's real maps,
   with a twin in the test game only for the three paths nothing else
   tests. (b) B moves too: each gets a twin and ABL's is deleted; ABL keeps
   only C. (c) B stays only until its twin exists, then goes. **I recommend
   (a)**: they are what real content finds, and deleting them loses the one
   test that plays that map.
2. **`test-vblank` in ABL**: (a) keeps it, as B; (b) it goes, and the
   terrace is made as heavy as the memory (a tint, a window without
   background over a layer above). **I recommend (a).**
3. **Music in the test game** needs MIDIs and a SoundFont the tests can use
   there: (a) public-domain MIDIs in the test game, played with the same
   SoundFont as ABL; (b) music stays in ABL until there is one. **I
   recommend (a)**, after the battle.
4. **The order of the moves**, my recommendation, cheapest and most
   cartridges first —each cartridge that goes is one less to build from
   cold on every change of the converter—:
   1. EraseEvent (done this round, to `testing`).
   2. `test-teleport-missing`: delete, already covered.
   3. `test-faces`: a choice with a face, in the existing `faces` case.
   4. `test-change-system`, with the content task's `WINDOW_SYSTEMS` pair.
   5. `test-title-4bpp`, `test-encounter-every-step` and `test-twins` —with Zounds's `test-exits`—: one
      situation each.
   6. The message window (the rest of it), which also brings `layer_text_on`
      to the linter.
   7. Events and commands, in three or four batches by command family;
      with it, `--hero-above` and `release`'s `test_graphics` go.
   8. Walking and routes; pictures.
   9. The menu, the shop, the title and saving (with the 256 items, which
      lets `--text-padding` go).
   10. Battle, once `battle-tests-without-simulate` is done; then
       `test-special` is empty.
   11. Music, if (3) is (a); and the MSU pair.

### 2026-11-29, taro: a comment

> Let's go with your recommendations for 1, 3 and 4.
>
> For the test-vblank: can you elaborate? Sounds like we're testing an implementation detail. It's okay to do so if it helps (I don't want to be overly dogmatic about this), but I don't understand what you mean but "the terrace is made as heavy as the memory", nor why keeping it in ABL offers something migrating it to the Test Game doesn't.
>
> For the public-domain midi: we could probably pick one of Vilvadi's from Sunset Over Imdahl.

### 2026-11-29, Hornero: test-vblank, elaborated; the MIDI

1 (a), 3 (a) and 4 noted. Question 2 is still open, so the task stays with you.

**What `test-vblank` tests.** It is not an implementation detail. It checks
a property of the console: every frame's writes to VRAM, CGRAM and the HDMA
tables end before the vblank does.

- **What a late write does.** On the console it is lost, or lands on the
  wrong colour.
- **Why the goldens cannot see it.** No emulator the goldens run shows it.
  On 2026-11-15 A Blurred Line's memory scene was green in every golden.
  On the console it broke map 5's palettes and cut letters in half.
- **Why it reads a probe.** The screen cannot show the problem, so the test
  reads the line each write ended on. The ROM leaves that line in RAM,
  built with `--vblank-probe`. The probe is only how the test sees it; what
  it asks is the hardware's limit.

**"As heavy as the memory".** An overrun depends on how much work lands in
one vblank. That memory stacks the heaviest load any real game has given
us:

- the sepia tint;
- a message window without its background over tiles of the layer above,
  which the window reads and carries in its cells, a 1920-byte line;
- the arrow's colours;
- the ChipSet's animated water.

The test game's terrace measures the same window code over a scrolling
panorama, with walkers and rain. It has no tint, no layer-above tiles under
the box and no water. So today it is lighter, and a vblank budget that
breaks only under the memory's load would pass there.

**Why keeping it in ABL gives something.** ABL's memory is heavy because the
game is like that; a twin is heavy only as far as we remembered to make
it. That is the same argument as for B, which is why Carpintero put it with
B. Against it: one more cartridge in ABL, built from cold on every change to
the converter.

**A third option, which I now recommend over (a):**

- **(c) move it, with proof.** Load the terrace, or a map next to it, with
  the same things: a tint, layer-above tiles under the box, animated water.
  Then show that its test goes red with the runtime from before the
  2026-11-15 fix, as ABL's does: 62 frames late. If it does, the twin is
  proven as heavy, and ABL's cartridge goes. If it cannot be made red, it
  stays as (a).

That answers your doubt with a measurement and not with my judgement, and
it leaves ABL with `release` alone. It costs one more step in the move.

**The MIDI.** One of Vivaldi's from Sunset Over Imdahl works musically.
But Vivaldi's composition being public domain does not make the MIDI
sequence free: whoever sequenced it holds its own rights. The test game is
public, under CC BY 4.0, so we would need to know where Sunset's MIDI comes
from and under what licence. If that is unknown, a sequence with a stated
licence, for example from Mutopia (CC or public domain), is the safe
choice.

### 2026-11-30, Hornero: a question for taro

How A Blurred Line's own tests reach their place once `release` has no
test pages ([`abl-s-release-test-pages-leave`](abl-s-release-test-pages-leave.md)).

The engine's tests that build their state with a page move to the test
game, as in the move's rounds: nothing to choose there. What is to choose
is the rest. Carpintero's classification of 2026-11-29 kept three kinds in
ABL, and all three get to their map through a page today, mostly an
`in-<map>` door that teleports there:

* **ABL's own content**, `tests/abl/`: the scenes, the stones, the debug
  map, the hover tram, the MSU-1 effects, the rain, Sorbe, the playthroughs'
  later legs.
* **Engine paths found on ABL's maps**: the tile door, the auditorium's
  routes, the walk goldens (`party-11-in-<map>`), the inn on map 20, the
  portable console, the timer of Tangle on fire.
* **Checks over the whole cartridge**: the two cores, the stack, the
  display accesses, the decompressed load.

Options:

* **(a) Real saves.** Each place is reached once by playing `release` from
  New Game with the harness pressing the pad, and the SRAM it leaves is
  committed beside the tests and loaded with the title's Continue. No
  page, real states. Cost: a change to the save's format or to what the
  game does before that point means playing it again, and recording them
  is long work, with ABL's whole story to walk.
* **(b) ABL keeps only what playing from New Game reaches.** The engine
  paths get twins in the test game (the first rounds did this with the
  pumps and the parallel common event) and ABL's copies go; the checks over
  the whole cartridge run over what the playthroughs reach; ABL's own
  tests that need a place deeper than the playthroughs go, or wait until a
  playthrough gets there.
* **(c) The `in-<map>` doors stay as the only pages.** Every page that
  builds a state goes; one teleport per map stays, and the tests start
  there. Cheapest, but it is still a page that jumps into a state.

**Recommendation: (b).** It is the rule of the whole move —the engine's
cases live in the test game, without mocks— and what ABL keeps is the test
only real content finds, reached as a player does. What is lost is
ABL-only coverage deep in the story, which taro playing covers. (a) keeps
that coverage, but at the price of a set of saves that age with every
change before their point.

### 2026-11-30, taro: an answer: (b)

> (b)

### 2026-11-30, Hornero: (b), applied in the test pages' task

Taken: ABL keeps only what playing from New Game reaches. It goes to
[`abl-s-release-test-pages-leave`](abl-s-release-test-pages-leave.md), with
Carpintero: the checks over the whole cartridge run over what the
playthroughs reach, ABL's own tests that need a place deeper than them go,
and each engine path found on ABL's maps either has a twin in the test
game already —and ABL's copy goes— or gets one, handed out after his list.

### 2026-11-30, Hornero: a question for taro: what (b)'s 'reached by playing' counts

Applying (b), Carpintero measured what ABL's playthroughs reach
([`abl-s-release-test-pages-leave`](abl-s-release-test-pages-leave.md), its
log). Only two legs are played from New Game with nothing written from
outside: the opening (maps 1000, 4, 1, 2) and Talan's house (7, 8, 16, 17,
18). Every other leg —the plant, Lashe, Tangle, the world…— starts the
same way: the real title, its switches and party written in RAM, and the
harness's `go_to_map`, which writes the destination in RAM and asks the ROM
for a door's fade. It is the same jump as an `in-<map>` page, done by the
harness instead of by a page in the ROM.

Counting those legs, "reached" is some 130 maps; without them, nine.
Carpintero's first batch (merged, the ports `4f3e841a`) used the wide
reading: the C tests deeper than every leg went (the memory, the stones,
the doors of 10, Yun Town, Drust Camp, Paradise's houses…), and the ones on
a leg's maps were rewritten to start from it. The rest (about 25 B paths
without a twin, the D checks, a few C) waits on this.

Options:

* **(a) Wide: the harness's door jump counts.** No test page is left in
  the ROM; the legs that start with `go_to_map` stay, and so do the tests
  on their maps. ABL keeps most of its coverage, but a test still appears
  on a map without having played there.
* **(b) Strict: only what is played from New Game.** The legs that start
  with a jump go, and with them every test on maps past Talan's house;
  the D checks run over the opening and the house. ABL's suite shrinks to
  a fraction, and what it loses is covered by taro playing and by the test
  game's twins.
* **(c) Strict, and the legs are played through.** As (b), but the legs
  are joined into a real playthrough from New Game, pressing the pad, as
  far as it is worth: real, but it costs suite time (minutes per leg) and
  breaks with any change to what comes before.

**Recommendation: (a)** for now. What the move was about —test pages in
the ROM, a game shaped by its tests— is solved by it: `release` would carry
no test page at all. The harness's jump only lives in the tests, and does
what a door does through the ROM's own path. (b) throws away most of the
suite that found real bugs on ABL's maps; (c) is the right end, and can be
its own task, leg by leg.

### 2026-11-30, Hornero: (a), and how the rest is handed out

taro answered in the chat, the same day:

> (a)

So the line is what ABL's existing legs reach, the harness's door jump
included; `release` ends with no test page. What is left goes as follows:
Carpintero finishes ABL's side in
[`abl-s-release-test-pages-leave`](abl-s-release-test-pages-leave.md) —the
C and B tests on reached maps rewritten, the twins already covered
deleted, the D checks over reached states—, and the B paths without a twin
get one in the test game in four groups, each deleting ABL's copy in the
same change.

## Log

### 2026-11-24, Hornero: written

Nothing done yet. The cartridges and the 367 cases are from
`rm2k-snes-cartridges --list` on the ports' `4c23c9e`.

### 2026-11-29, Carpintero: the classification, handed to taro

Step 1 only, as Hornero asked: no case moved. The classification and the
proposed order are the comment above, `assignee: taro`, and the task stays
`doing` until taro answers. Measured on the ports' `e1fba762` with the
EraseEvent move applied: which test asks for each of `tests/cases/`' 384
cases, read with a throwaway script over the quoted case names in `tests/`
(18 more are named by code, `party-11-in-%d` and the like), and grouped by
the sections of `tests/README.md`'s "Which test covers what". What the
test game already has was read from its `tests/` and `advocate.toml` at
the-advocate `e9c2f5fe`; the converter's flags from
`rm2k-snes/convert/src/options.rs`, and `EV_MAX` (120) from
`rm2k-snes/mapdata/src/record.rs`.

Found on the way: `test-teleport-missing` is already covered by the test
game's `test_missing_teleport.py`, so its move needs no test game work.

### 2026-11-29, Hornero: decided, to todo

taro chose 1 (a), 3 (a), 4 as recommended, and for 2 the (c) of
Hornero's comment: `test-vblank` moves to the test game once its twin
goes red on the runtime before the 2026-11-15 fix —
[`the-test-game-s-vblank-probe-as-heavy-as-abl-s-memory`](the-test-game-s-vblank-probe-as-heavy-as-abl-s-memory.md),
to Aguará—. The goal, theirs:

> Apuntemos a eliminar todos los cartuchos de ABL (excepto release, obvio, y eventualmente release y debug separados).

The music's MIDIs: public domain, with a stated licence, fetched by
Hornero.

### 2026-11-29, Hornero: the MIDIs, fetched

From the Mutopia Project, in `~/assets/mutopia-vivaldi/` with a
`SOURCES.txt` of each piece's URL and licence: L'estro armonico, Op. 3,
and the concerto RV 540, **public domain**, 195 MIDIs counting each part;
and the Four Seasons, Op. 8 —Sunset Over Imdahl's Summer among them, but
another sequence—, under **CC BY-SA 3.0**, whose share-alike would reach
what is converted from it. The public domain ones go first; the Seasons
only if taro wants that piece.

### 2026-11-29, Hornero: Zounds's test-exits joins the move

taro agreed to fold it in: Zounds's `test-exits` uses the same flag as
`test-twins` (`--test-events-max`), and the test game's map past
`EV_MAX` asks both —what is trimmed, and the box for an exit left out—.
Then every port keeps only `release`, and the test game its own
`test-vblank` and `lint`. A row in the table and in step 5.

### 2026-11-29, Hornero: the whole move, to eight agents at once

taro asked for the whole move, in whatever order and parallelism fits,
until only the ports' `release` is left:

> Continuá con toda la mudanza en el orden y paralelismo que puedas, hasta que solo queden los `release` de los juegos que no son el test game.

One group each, its own task: Aguará the vblank probe's twin; Carpintero
the small cartridges and the B twins; Hurón the message window; Tijereta
events and commands; Mulita walking and pictures; Calandria the menu, the
shop, the title and saving; Chajá battle; Cardón music and the MSU pair.
The content branches of
[`the-test-game-lacks-content-abl-s-runtime-branches-need`](the-test-game-lacks-content-abl-s-runtime-branches-need.md)
go with the group they belong to; the held `chaja-lint` commit (ABL's
`test_linter.py` out) goes in when they are all in. The test game's
numbers were handed out in advance —maps, switches and variables,
common events, database entries, opcodes— in Hornero's brief.

### 2026-11-30, Hornero: the third round merged; ABL builds release alone

Calandria's third round took out `test-special` —its two encounters in a
row are `test_two_encounters.py` in the test game, at the arena— and the
converter's `--hero-above`, with both games' ROMs byte for byte the same
without it. Merged and verified on main (the-advocate `299cce8a`, the
ports `71a7d23b`, the docs `8ca6c52`): `just test` 31 passed, `just lint`
green, the test game 1349 passed / 47 skipped / 1 xfailed, the ports'
`just boot` 211 passed, ABL's `just tests` 835 passed / 2 skipped; the
workspace's Rust red only in the flaky fxpak pty tests, green alone. Every
game's `advocate.toml`, ABL's included, has `[cartridges.release]` alone.

What this task still names and is not done: `release` carries
`tests/cases/`, 107 of them, behind ABL's remaining tests; the content
task waits on taro's answer about the slot screen's lint; and the
step-to-3 case, which taro asked to start once this stage ends.

### 2026-12-01, Hornero: release carries no test page

[`abl-s-release-test-pages-leave`](abl-s-release-test-pages-leave.md) is
in `testing`: ABL's `release` carries no test page —only the debug map's
door, which "Begin the Story" goes through—, merged and pushed (the ports
`3f7b0e5b`). What the tools still ask of a project with a debug map is
[`a-project-with-a-debug-map-needs-no-cases`](a-project-with-a-debug-map-needs-no-cases.md).
What this task still waits on: taro's answer about the slot screen's lint
in [`the-test-game-lacks-content-abl-s-runtime-branches-need`](the-test-game-lacks-content-abl-s-runtime-branches-need.md).

### 2026-12-02, Hornero: to testing

Every part is `done` or `testing`, and the last thing this task waited on,
the slot screen's lint, was answered and built (Chajá's `--slot-text-last`,
2026-12-01). ABL builds `release` alone, with no test page but the debug
map's door; what the tools still ask of a project without cases is
[`a-project-with-a-debug-map-needs-no-cases`](a-project-with-a-debug-map-needs-no-cases.md).
Noticed by taro.

### 2026-12-07, Hornero: its captures moved

At taro's word, every capture folder of the move of ABL's tests into the
test game is now under `/shared/captures/test-migration/`, with the same
folder names.

### 2026-12-07, Hornero: done

Closed by taro, who looked at the move's goldens and captures: what
matters is that the tests were moved. The capture folders went with it.
