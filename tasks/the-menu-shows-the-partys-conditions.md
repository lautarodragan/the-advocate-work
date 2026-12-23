---
name: "The menu shows the party's conditions"
description: "Since the party holds conditions, the main menu's status line and the status screen still say Normal for a poisoned actor; RM2k shows the condition of highest priority, in its colour"
type: feature
game: abl
status: testing
status-changed: 2026-11-02T02:31:21-03:00
created: 2026-11-01T23:27:41-03:00
assignee: taro
author: hornero
agents: [Tijereta, Cardón]
links:
  found: [abl-s-menu-bank-has-no-tile-left-for-names]
  relates: [the-partys-conditions]
  blocked-by: [the-main-menu-scrolls-its-party-for-sp]
---

The follow-up [`the-partys-conditions`](the-partys-conditions.md) left on
purpose for after
[`the-main-menu-scrolls-its-party-for-sp`](the-main-menu-scrolls-its-party-for-sp.md):
the condition in the main menu's status line and in the status screen.
Mulita's map half keeps four conditions per actor in far RAM
(`runtime/party_states.s` in the-advocate); Tijereta's menu rows keep
"Normal" in the row's fixed block, on the level's line.

**Done**: in the main menu and the status screen —and the item and skill
target picker, if RM2k shows it there— a conditioned actor shows the name
of their condition of highest priority, in its colour, as RPG_RT
(`Window_Base::DrawActorState` in easyrpg); "Normal" when there is none.
With a ROM test in ABL, red before, over an actor poisoned on the map.
**First step**: how RPG_RT picks the condition shown and its colour, and
which of the menus' cells already hold "Normal".

## First step: what RPG_RT shows, and where

Tijereta, 2026-11-01, from the-advocate `0ba09da4`, the ports `31fb291`
and the book `a9aa2bd`, on branches `tijereta-menu-conditions`.

**Which condition.** `Window_Base::DrawActorState` draws
`Game_Battler::GetSignificantState`: the dead one if held —here, HP at
zero, since the dead one is not a place in `party_states.s`—; otherwise
the held one of highest `priority`, the later LDB number on a tie (`>=`
walking up), even at priority 0; `normal_status` in the default colour
when none. Its colour is the condition's `color`, a System colour, with its
gradient like any text.

**Where RPG_RT draws it, in a 2000 game**: `Window_MenuStatus` (the pause
menu's party), `Window_ActorTarget` (the actor choice of an item or a
skill) and `Window_SkillStatus` (the skills screen's status line). The
status screen, `Scene_Status`, is RPG Maker 2003's: a 2000 game's menu
has no such command, and the port has none.

**Where "Normal" is today**: baked in the party row's fixed block
(`Kind::MenuRow` in `slots.rs`), at `MENU_TEXT_X + MENU_STATUS_DX` = x 194
on the level's line, cells 24 to 31 of the row —the same cells on the menu
and on the actor choice, which share `menu_row_paint`—; and on the skills
screen, `BA_TXT_NORMAL` written by `sk_status` at `SK_STATE_COL`, five
cells.

## The plan

* **The party panel** (menu and actor choice): a conditioned actor's row
  blanks Normal's cells and composes the condition's name there with
  `tl_strip`, then recolours the stage and moves it one pixel right —the
  strip starts one pixel into its cell, Normal two— and uploads it again,
  in palette 1, the disabled commands', which has room in every game. The
  colour: one entry per condition colour in palette 1, the mean of the
  colour's rows as the message window's ink, and each glyph row to that
  entry or to the palette's nearest, whichever is nearer. The converter
  decides; the cartridge reads a table. A strip per distinct condition,
  kept while the screen is up: the converter counts the four longest of
  the ones the party can hold on the map —the dead one and the ones that
  outlive a battle— in the bank's names.
* **The actor choice after a use**: if a row's condition changes —a
  revival, a cure—, the screen is drawn again, as a material already does.
* **The skills screen**: the condition's name in its full gradient, in
  BG2's palette 4, which the text screens leave free.
* **Test** in ABL on the debug map's full party, a poisoned actor and a
  fallen one, against `render` and a golden; red before.

## Log

### Tijereta: done, as it went

The-advocate `fbb1a45f` on `tijereta-menu-conditions`: as planned.

* `StateInks` in `slots.rs` of `rm2k-snes-screens` decides the inks;
  `texts::shown_state` is `GetSignificantState` for the render, and
  `runtime/menu_states.s` the console's: `menu_state_of`,
  `menu_state_paint`, `menu_states_changed`, `menu_state_ink`. The table
  is mapdata's `state_names` —each name padded to `STATE_NAME_W`, at
  least the eight cells, so `tl_strip` cuts it by pixels and not by
  letters—, `state_ink`, `state_ink_rows`, `state_ink_attr` and
  `state_ink_cgram`.
* ABL's inks: nine colours and six free entries in palette 1, so the dead
  one, Poison and four more get one each and three take the nearest
  ones. ABL `release`'s menu bank: the names ask for 120 of the 120 tiles
  the menu leaves —the dead one's strip and Poison's are the twenty
  added—. **It fits with nothing to spare**: the next actor with a long
  name, or another condition that outlives a battle, and the converter
  starts leaving faces out (it says so in its log).
* Seen on the console, in ABL on the debug map's full party: Talan's
  Blind, Kersh's Poison and Core's dead one —"Normal", in colour 5, as
  ABL names its dead condition—; on the actor choice Arden's dead one
  turning into Normal after the elixir; Kersh's Poison on the skills
  screen with its gradient.

#### Tests and goldens

New in ABL, `tests/rpgmaker/test_menu_conditions.py`: on the debug map's
full party, Talan poisoned and blind, Kersh poisoned, Core at zero HP —
the menu against `render`, scrolled too, and the golden
`menu-conditions`—; Kersh poisoned on the skills screen; and the case
`heal-menu`'s actor choice, Arden fallen and then raised by the elixir,
which has to draw the window again with Normal. The harness reads and
writes an actor's places (`states`, `set_states`) and passes them to the
stage's render. `test_jumps_between_banks.py` is told menu_states.s's data
banks.

**Red before**: the golden; the comparisons are against the render of
the same tools, so with main's both sides say Normal. During the work
ABL's skills screen tests caught `menu_state_of`'s Z coming from its
`plb` —an empty name where Normal goes—, fixed in `3f2c7979`.

Goldens: ABL's new `menu-conditions`; the test game's `renamed-menu`,
whose two fallen actors now say Death, the test game's dead condition
(it said `normal_status`, which the test game leaves empty). The screens
crate's test game got three conditions; its answer's hash and a new
render hash, `menu-conditions`, are in `tests/python.rs`.

**Space** (`just space`, every game): bank 0 loses six bytes —the actor
choice's redraw check— (ABL `release` 327 → 321 B, Sunset 244 → 238 B);
bank 1 does not move (`test-msu` 856 B); the code is in FAR3, and the
skills screen's part left FAR2 when Sunset's overflowed by two bytes.
ABL `release`'s gaps 10,058 → 9,379 B, far RAM 276 B free.

#### Left

* The battle's status line still says Normal or the dead one: Mulita's
  battle half lists it, and the book's `what-the-battle-menu-does-not-model`.
* A battle-only condition a page gives on the map has no tiles counted:
  if the menu's bank has no room, its row shows nothing where Normal was.
* Not compared against the original under Wine.
* ABL `release`'s menu bank has no tile left for names: the draft
  [`abl-s-menu-bank-has-no-tile-left-for-names`](abl-s-menu-bank-has-no-tile-left-for-names.md).

#### What to install when merging

`just install screens mapdata cartridge` in the-advocate —the runtime
comes with the merge—.

#### Branches and what was run

Branches `tijereta-menu-conditions`: the-advocate `fbb1a45f` (the code),
`6f2e9743` (the test game's golden), `3f2c7979` (`menu_state_of`'s Z),
`f05ccf2b` (the skills screen's part to FAR3) —main had not moved from
`0ba09da4`—; the ports `995880c` (the tests) and `d68963d` (the golden),
main merged in `014974a`; the book `2c42a51`, main merged in `a8fb3fe`.

With `just install-local .local-tools screens mapdata cartridge`: ABL's
`just tests` on the final commits, 1614 passed and 2 skipped (`abl.sfc`
md5 `cec1ccad…`); the ports' `just boot`, 129 passed; `just space` on the
nine games; `just test` (29 passed), `just test-game` (63 passed, 1
skipped) and `cargo test` of `rm2k-snes-screens` and `rm2k-snes-mapdata`.
Red before, with main's tools: `test_menu_conditions.py` 1 failed (the
golden), 3 passed. Captures, side by side, in
`/shared/captures/2026-11-01-menu-conditions/`. Not run: `just lint`'s
clippy.

### Red after merging with the others, and fixed

Hornero's `hornero-integrate` (main `d950ccc5` + Mulita + this branch) had
ABL's bank check red on `test-faces`: `menu_state_ink` read its colours
as `lda f:state_ink_cgram & $FF0000, x` with the table's low word in X,
and with the table at `$CF0000` that instruction went to `$CE0000`. It
reads from the label now, indexed by the ink's offset: the-advocate
`88f7da42`, on `hornero-integrate` merged into `tijereta-menu-conditions`
(the ports got `hornero-integrate` too, `3ddd45c`).

Run with `install-local` of `adeleine wally images text battle events
screens mapdata convert cartridge rm2k-snes-audio project`: ABL's `just
tests` 1637 passed, 2 skipped (`abl.sfc` md5 `e1f1eb7d…`); the ports'
`just boot` 132 passed; `just space` on the nine games, every one builds
(ABL `release` bank 0 296 B, VD bank 1 668 B the tightest).

### 2026-11-22, Cardón: what to look at

![The pause menu: Talan Blind and Kersh Poison, each in its colour, Core at 0 HP with ABL's dead condition (which ABL names "Normal")](images/the-menu-shows-the-partys-conditions/menu.png)

![The skills screen's status line: Kersh's Poison, with its gradient](images/the-menu-shows-the-partys-conditions/skills-screen.png)

The first is today's golden `menu-conditions`, the second is Tijereta's
capture of 2026-11-01 (`/shared/captures/2026-11-01-menu-conditions/`,
which also has the actor choice of a fallen actor raised by the elixir).

**In play**: get a condition that outlives the battle. In ABL that is Poison,
from the Slime Coater (Drust Mines), the Vipers (Ill Marshes) or the Wall
Clinger (Sorbe Mountain). Open the menu: the row says Poison, in its
colour, where it said Normal. Also look at Tech Skill → that actor, and at
the actor choice of Use Item. After an Antidote it says Normal again.
