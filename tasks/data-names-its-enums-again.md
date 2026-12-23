---
name: "data/ names its enums again"
description: "The resolved view writes every enum as the number the binary stores, so a page's trigger reads 4 and a command 11110 in every port's data/; Ditto already has the names, and the reason for dropping them is gone"
type: improvement
status: done
status-changed: 2026-12-15T02:45:05-03:00
created: 2026-12-09T11:35:30-03:00
assignee: ho
author: hornero
agents: [Hornero, Hurón]
---

taro looked in Vampires Dawn's `data/maps/Map0006.json` for the
`ShowPicture` of Klennar's title and could not find it: the page says
`"trigger": 4` and the command `"code": 11110`, with no table at hand to
read them (it is a parallel process, event 123 at (2, 32), the same in map
239). taro, on 2026-12-09:

> Creo que sería práctico que ditto guarde nombres en lugar de códigos, y tener un mapa.
>
> Tal vez podría implementarse como parte del serializer del enum, si los tenemos como enums.

We have them as enums. `rm2k/ditto/src/schema/description.rs` holds
liblcf's tables (`ENUMS`: `EventPageTrigger`, `EventCommandCode` with
`("ShowPicture", 11110)`, and the rest), and the generated enums in
`schema/mod.rs` each carry `json_name` and `from_json_name`. Which one is
written is chosen by `serialize_enum` in `rm2k/ditto/src/lcf.rs`: the exact
dump —`build/exact/`, not versioned— writes the name, and the resolved view
—`data/`— the number. That was the book's
`decisions/data-is-the-resolved-view.md`, of 2026-09-20, when the reader of
`data/` was Python and had no tables:

> Losing the names in `data/` is accepted: they come back the day the
> pipeline is Rust and Ditto is a library.

That day came: the converter reads `data/` through Ditto's types, whose
`Deserialize` (`EnumRepr`) already takes a number, a name or
`{"Other": n}`. The test game's own source, `test-game/src/`, is already
the exact view, with names.

How VD's page reads with names, from an exact dump written to
`~/scratch/hornero/vd-exact/exact/` with `advocate import --exact`:
`"trigger": "parallel"`, and the commands `"ShowPicture"`,
`"MovePicture"`, `"MovePicture"`, `"ErasePicture"`, `"ControlSwitches"`.
A command's `parameters` stay numbers: liblcf names none.

## What it would take

Measured by grep on 2026-12-09 (the-advocate 26d8ca1d, ports 8ffd8581),
the readers that compare `code` or `trigger` —or another enum field— as a
number:

* Python: 19 lines in the-advocate (the test game's `battle.py`,
  `test_troop_events.py`, `test_battle_conditions.py`, `test_troop.py`,
  `test_battle_flash.py`, `test_hub.py`) and 7 in the ports
  (`culprits.py`, `play_script.py`, ABL's `test_debug_map.py` and
  `test_fork_maps.py`, two of Zounds' chests). A grep finds the obvious
  ones only: whoever does it checks every reader of `data/`.
* Rust through `serde_json::Value` instead of Ditto's types: 5 places
  (`convert/src/convert.rs:80`, `rm2k-snes-audio/src/stage.rs:270`,
  `cartridge/src/cartridges.rs:674`, `events/src/culprits.rs`).
* Every port's `data/` regenerated: a huge diff, mechanical, in its own
  commit, with the ROMs byte for byte equal before and after as its proof.
* The book's decision rewritten, and `pipeline.md`'s description of the
  view.

## Comments

### 2026-12-09, Hornero: a question for taro

What to decide: whether `data/` writes enums by name.

* (a) **The resolved view keeps every field written, with its default, and
  writes enums by name** —`{"Other": n}` for a value liblcf does not
  name—, as the exact dump does. `serialize_enum` loses its `if
  resolved()` branch; the readers above change to names. Recommended: it
  is what taro asked for, and the one reason against it is gone.
* (b) Both: the name, and the number beside it (`"trigger":
  {"parallel": 4}` or a sibling field). Greppable by either, but a shape
  no other tool writes, and twice the noise in every command.
* (c) Leave `data/` as it is and add a lookup —`advocate codes`, or a page
  in the book with the tables—. Nothing to migrate; still not greppable by
  name.

### 2026-12-15, taro: an answer: (a)

> (a)

### 2026-12-15, Hornero: Already so

(a) is what Hurón already did on 2026-12-09: data/ writes enums by name, byte for byte the same ROMs. Nothing left to do; close it when you've looked.

## Log

### 2026-12-09, Hornero: opened

From taro's search for Klennar's title; the measure above is a grep, not
an audit.

### 2026-12-09, Hornero: taro chose (a); the Rust readers looked at

taro chose (a), on 2026-12-09, in the chat:

> Vamos con (a).

So the resolved view keeps every field and its default and writes enums by name, `{"Other": n}` for a value liblcf does not name.

The five Rust places of the measure, looked at one by one: only one reads `data/`. `convert/src/convert.rs:80` reads the hand-written test pages and already takes a name or a number; `cartridge/src/cartridges.rs:674` reads a case file, already by name (`"Teleport"`); the two in `events/src/culprits.rs` write a report and a test of it. The one that reads `data/` is `named_songs` in `rm2k-snes-audio/src/stage.rs`, as plain JSON on purpose —its comment says why, since 05f27b7b—, and it is the trap of this change: under (a) its `as_i64` finds no code, it collects no song, and nothing fails loudly. It goes to Ditto's types, or compares by name, in the same change; and every other reader is looked for the same way, by what it would silently stop finding, not only by what would crash.

### 2026-12-09, Hurón: started: the switch and the readers

Worktrees at the-advocate 26d8ca1d, ports 8ffd8581, docs 9f8e6a50, branches `huron-enums`, under `~/scratch/huron/enums/`.

`serialize_enum` lost its `if resolved()` branch; `EnumRepr` still reads a bare number (a page written by hand, a `data/` from before). Ditto's two tests of the view now require names —`library.rs`, corpus-free, with `{"Other": 9}`; `directory_dump.rs` over ABL's original—, both shown red on the old branch first.

`named_songs` in `rm2k-snes-audio`'s `stage.rs` keeps its plain-JSON walk but reads `code` through `EventCommandCode`'s `Deserialize`, so a name and a number both count; its new test, red on the old `as_i64` compare (it found only the numbered song). It was the only Rust reader of `data/` outside Ditto's types: the rest go through `Dump` and the schema (`tests/test_dump_readers.py` guards the layout), and `mapdata`'s `as_resolved` reads only the terms, strings.

The grep of the measure was short: the enum fields are every `enumeration` of `description.rs` —item and skill `type`, `scope`, an enemy action's `kind`/`basic`/`condition_type`, a state's `restriction`, the tree's `background_type`/`music_type`/`save`…—, and the test game's `rules.py`, `battle.py`, `test_map_permissions.py`, `test_parallel_commons.py` compared them as numbers too. A port's manual patches (`patches/manual/maps/`, `commonevents/`) are copies of `data/` with numbers, read by the same Python: they get the names too, so there is one shape to compare against.

### 2026-12-09, Hurón: the readers, the patches, the regenerated data

#### Python readers

Every reader of `data/` changed to names, in both repos: the test game's `rules.py` (item and skill types, scopes, an enemy action's `kind`/`basic`/`condition_type`), `battle.py` (`EnemyEncounter`, `ChangeBattleBG`, the tree's `specific`), `test_map_permissions.py` (the tree's `parent`/`forbid`), `test_parallel_commons.py`, `test_troop_events.py`, `test_battle_conditions.py`, `test_battle_flash.py`, `test_troop.py`; the harness's `rm2k.py` (`LAYER_*`, `TELEPORT`, and `page_graphic`, which did arithmetic on `character_direction` and `character_pattern`: it now looks them up in the sheet's row and column); in the ports, ABL's `events.py`, `playthrough.py`, `rules.py`, `lcf.py`, `scene.py`, `stretch_plant.py` and seven tests, and the root's `play_script.py` and four of Zounds'. Those that accepted either (`in ("special", 9)`) ask for the name now.

What would only have been silent, found this way and not by grep of `code`: `test_zounds_chests_colour.py` tested a pattern's truth (`cell[2]`), true for every name; `page_graphic`'s `direction * 3 + column`; the tree climbs in `lcf.TreeMap` (`kind != 0`).

#### Manual patches

A port's `patches/manual/` maps, common events and ChipSets are whole records in `data/`'s shape, with numbers, and the same Python reads them (`lcf.Map` through `fork.py`, `test_debug_map.py`, `test_fork_maps.py`). Converted with a throwaway script that walks each file with Ditto's `description.rs` —each object's struct, each field's enum— and rewrites only `"key": N` in the text, keeping the layout; each file is required to parse into exactly the walk's answer. ABL 10, Desert Nightmare 16, Frozen World 1, Zounds 2.

#### data/

`just dump` in every game with the branch's `advocate`. Checked by a second throwaway walk: each file of the old `data/` (git's `HEAD`), its numbers named through the description, equals the new file parsed — every JSON of the nine games, none differs; the `.tiles` and `ditto.json` do not change. No value liblcf does not name: no `{"Other": n}` in any game.

### 2026-12-09, Hurón: verified; byte for byte; to testing

#### The ROMs, byte for byte

Every game's `release` built twice with the branch's tools: from a worktree of the ports at 8ffd8581 (old `data/` and patches, numbers) and from `huron-enums` (names). The sha256 of all nine `.sfc` and nine `.msu` are equal; `abl.sfc` `debb680b5278e864…`. That covers `named_songs` too: a song it missed would renumber the tracks and change the `.msu`.

#### What was run, with the branch's tools

* `DITTO_CORPUS=~/juegos/abl-rm just crate-test ditto`, `SOUNDFONT=… just crate-test rm2k-snes-audio`: green.
* `just test`: 31 passed —after moving `named_songs`' test to unpack a real small game, since `test_dump_readers.py` rightly refused a test in `src/` that named the layout's files—.
* `SOUNDFONT=…/FluidR3_GM.sf2 just lint`, and `just test-game` (both cores): 1620 passed, 52 skipped, 1 xfailed.
* The ports: `just build` (all games), `just boot` (253 passed), ABL's `just tests` (665 passed, 2 skipped).

#### Commits

* the-advocate `huron-enums`: cce2535b, the switch, `named_songs`, the harness and the test game's readers, Ditto's tests and docs.
* the-advocate-ports `huron-enums`: 8bd38832, the readers; then one commit per game, `data/` and its manual patches, each saying its ROM's hash.
* the-advocate-docs `huron-enums`: b492f9f, the decision rewritten, `pipeline.md` and `tools.md`.

Merging needs `just install advocate` (the pipeline) and the harness comes with the checkout. Not covered by a test of its own: `page_graphic`'s new lookup is exercised only through ABL's playthrough tests; the ABL harness's `map_music`, by none that compares its answer (checked by hand: the tree reads `map`/`area`/`root`, `parent`/`terrain`/`specific`).

Found and not fixed: [abl-s-events-py-keeps-constants-nobody-reads](abl-s-events-py-keeps-constants-nobody-reads.md), a draft.
