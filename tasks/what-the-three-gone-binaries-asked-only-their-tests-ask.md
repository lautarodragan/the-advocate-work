---
name: "What the three gone binaries asked, only their tests ask"
description: "With rm2k-snes-battle's, wally's and rm2k-snes-events' binaries gone, the functions they were a main over —the battle's JSON questions, Wally's layers, bakeable and split, the culprits table— are reached only by their own crates' tests"
type: refactor
game: advocate
status: done
status-changed: 2026-12-06T00:17:28-03:00
created: 2026-11-27T19:35:16-03:00
assignee: taro
agents: [cardon, calandria]
author: cardon
links:
  found-in: [tests-without-the-stages-subcommands]
  found: [the-battle-model-is-played-only-by-its-tests]
---

Found by Cardón on 2026-11-27, doing step 7 of
[`tests-without-the-stages-subcommands`](tests-without-the-stages-subcommands.md)
on the-advocate's `cardon-battle` (`3f9a604d`, which removed the three
binaries).

**What is left**, by `grep` over the workspace, with no caller outside its
crate's `tests/`:

* `rm2k-snes-battle`: `stage::asked` and `model::read_request`, and the
  JSON questions they served —`model::simulate`, `lines`, `experience`,
  `field_skill`— with their `*_FILE` names. `simulate.rs` itself is not
  dead: the converter's `model` builds on its `Battle`, `Combatant` and
  `Rng`. The crate's tests ask the four (`tests/model.rs`,
  `tests/field.rs`, `tests/weapon_attributes.rs`).
* `wally`: `stage::layers_of`, `bakeable_of` and `split_of`, and the
  `stage::Command` type, asked only by `tests/layers_stage.rs` and
  `tests/whole_map.rs` (`layers_of` and `split_of` call functions the
  converter also uses, which are not dead).
* `rm2k-snes-events`: `culprits::table`, the per-kind table the binary
  printed —the converter writes `report`, `culprits.json`, and the ports'
  `culprits.py` prints its own table—, and `read_request`, which
  `Request::read` uses and only tests call.

It is the same shape as
[`the-screens-reference-drawing-has-no-caller`](the-screens-reference-drawing-has-no-caller.md):
whether to take them out with the tests that exercise them, or keep them
as the crates' way to be asked by hand, is a judgement left out of the
binaries' commit on purpose. Nothing a ROM carries depends on it.

## Log

### 2026-11-27, Hornero: promoted to `todo`

Promoted by Hornero: verified by grep, and the judgement has an answer
already —taro, the same day, on the screens' dead drawing: "if it is
plain dead code, we can delete it"—. What only the gone binaries reached
goes with the tests that exercise only it; a test that covers something
the converter still calls is retargeted. ROMs byte for byte.

### 2026-11-29, Calandria: deleted, and the tests that guard the converter retargeted

In the-advocate's `calandria-dead-code` (`e67a802f`), and the book's
`calandria-dead-code` (`9a297ac`, the tools page).

#### What went

* **battle**: `stage::asked`, `model::read_request`, `model::simulate`,
  `lines`, `experience` and `field_skill` with their `*_FILE` names, and
  `needs_troops`, which only `asked` used. With them, the tests that asked
  only those: `tests/model.rs`'s four hundred battles of `battles.json`
  (the file goes too) and its battle without a troop, `tests/field.rs`'s
  stage-against-function, and `tests/weapon_attributes.rs`'s grey sword
  heal from the menu, which was `field_skill`'s own composition of
  `weapons_allow` and `use_skill`; each of those two keeps its own tests.
* **wally**: `stage::layers_of`, `bakeable_of`, `split_of` and
  `stage::Command`, and what only they used: `layers::run`, `LayersAsked`,
  `Asked::partial` and the `inspect` module.
* **events**: `culprits::table`, which nothing called, not even a test,
  and `read_request` with `Request::read`.

#### What was retargeted

Wally's tests guard functions the converter calls, so they stay, asking
those functions instead: `tests/layers_stage.rs` composes
`draw_converted`, `blocks` and `files` as `layers::run` did, from the
same request files; and the two reports `tests/whole_map.rs` asks
(`bakeable`, `split`) moved, as they were, from `src/inspect.rs` to
`tests/inspect/mod.rs`: test code, which composes `bakeable` and
`drawable_npcs` as the map does. The events' `tests/culprits.rs` reads
its request with `Request::from_json`, as `small_game.rs` does; its
check that a missing request file is a wrong call goes, since the
converter never reads one.

#### What was not done, and why

`simulate.rs` and `field.rs` stay. The task said the converter's model
builds on them; it does not —`model::model` uses neither, only
`screen.rs` reads the constants `simulate.rs` declares—, so after this
they are reached only by the crate's tests too. That is the battle model
whole, some 2,700 lines with their tests, more than the task named, and
it is a draft of its own:
[`the-battle-model-is-played-only-by-its-tests`](the-battle-model-is-played-only-by-its-tests.md).

Verification, with the round's, in
[`mapdata-packs-tiles-with-its-own-copy-of-voodoo-s-code`](mapdata-packs-tiles-with-its-own-copy-of-voodoo-s-code.md).

**2026-12-06, taro**: declared done on the review of 2026-12-05 by Carpintero, against the-advocate 206750ce and the ports 31bc8e74: what the log says holds on main, and its tests ran.
