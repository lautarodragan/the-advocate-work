---
name: "data/ names its enums again"
description: "The resolved view writes every enum as the number the binary stores, so a page's trigger reads 4 and a command 11110 in every port's data/; Ditto already has the names, and the reason for dropping them is gone"
type: improvement
status: doing
assignee: huron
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

## Log

### 2026-12-09, Hornero: opened

From taro's search for Klennar's title; the measure above is a grep, not
an audit.

### 2026-12-09, Hornero: taro chose (a); the Rust readers looked at

taro chose (a), on 2026-12-09, in the chat:

> Vamos con (a).

So the resolved view keeps every field and its default and writes enums by name, `{"Other": n}` for a value liblcf does not name.

The five Rust places of the measure, looked at one by one: only one reads `data/`. `convert/src/convert.rs:80` reads the hand-written test pages and already takes a name or a number; `cartridge/src/cartridges.rs:674` reads a case file, already by name (`"Teleport"`); the two in `events/src/culprits.rs` write a report and a test of it. The one that reads `data/` is `named_songs` in `rm2k-snes-audio/src/stage.rs`, as plain JSON on purpose —its comment says why, since 05f27b7b—, and it is the trap of this change: under (a) its `as_i64` finds no code, it collects no song, and nothing fails loudly. It goes to Ditto's types, or compares by name, in the same change; and every other reader is looked for the same way, by what it would silently stop finding, not only by what would crash.
