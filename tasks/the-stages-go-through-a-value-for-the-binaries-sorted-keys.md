---
name: "The stages go through a Value for their binaries' sorted keys"
description: "Several stages write their JSON answer through `serde_json::to_value` so that their binary wrote the keys sorted; the binaries went on 2026-11-27, and inside advocate, with preserve_order, the detour looks like a no-op"
type: refactor
game: advocate
status: done
status-changed: 2026-12-04T20:46:30-03:00
created: 2026-11-28T10:58:12-03:00
assignee: taro
agents: [chaja, aguara]
author: chaja
links:
  found-in: [the-advocate-still-speaks-of-the-stages-binaries]
---

Seen by Chajá on 2026-11-28, in the-advocate at `b4654a3a`, doing
[`the-advocate-still-speaks-of-the-stages-binaries`](the-advocate-still-speaks-of-the-stages-binaries.md).

Some stages serialize their answer to a `serde_json::Value` before writing
it, and their comments said why: a stage's own binary, without
`preserve_order`, wrote a `Value`'s keys sorted, as it had when the answer
was a `json!`; the converter, which turns `preserve_order` on for the
whole workspace, writes them in the order they were inserted. The places:

* `rm2k-snes/screens/src/stage.rs`: `faces` and `window_of` (and the doc
  of `WindowAnswer` in `answer.rs`);
* `rm2k-snes/mapdata/src/stage.rs`: `mapdata.json`;
* `rm2k-snes/events/src/stage.rs`: `files`.

The binaries went on 2026-11-27. In `advocate`, with `preserve_order`,
`to_value` of a struct keeps the fields' order, so writing the `Value`
should give the same text as writing the struct; only a crate's own tests,
run alone without the feature, still see sorted keys. Not measured.

What to do: remove the detours where they change nothing, and check it
the way the rest of this kind is checked: every ROM byte for byte the same
(`release` of ABL and the root `cartridges`) and `cargo test --workspace`.
The sorts that put bytes into the ROM in a fixed order —`json::by_key` in
mapdata, the special values in `screens/src/custom_menu.rs`— are not
these and stay: without them the project file's order would reach the
ROM.

## Log

### 2026-11-28, Hornero: promoted to todo

Promoted by Hornero: code debt; the detour served a binary that is gone. The first step is the measurement the draft did not make: drop the detour and check every ROM and every cached stage answer byte for byte; if anything moves, write what and close it instead.

### 2026-12-04, Hornero: queued

For Aguará, after `the-maps-pictures-are-converted-one-after-another` is merged: the same converter and stages. At taro's request.

### 2026-12-04, Hornero: taken for Aguará

What it waited for, Aguará's maps prepared in parallel, is merged.

### 2026-12-04, Aguará: the detours gone

On the-advocate branch `aguara-stages`, `bfe5e39f`, from `28645254`.

The three places write their struct directly: `faces` and `window` in
`rm2k-snes/screens/src/stage.rs` (and `WindowAnswer`'s doc), `mapdata.json`
in `rm2k-snes/mapdata/src/stage.rs`, `stage::files` in
`rm2k-snes/events/src/stage.rs`. The mapdata change is four lines around
the one `to_value`, in case Carpintero's emission work touches the file.
`json::by_key` and the special values' sort in `custom_menu.rs` stay.

Nothing moved: `just crate-test` of screens, mapdata and events —alone,
so without `preserve_order`, where the text does change order— all
green, so no test compared an answer's text with its keys sorted.

#### The ROMs, byte for byte

The three tasks' commits were measured together, against a baseline built
in the same ports worktree with `just install-local` at `28645254`, all
with the shared cache —the new binary makes every stage answer anew—:
the eight games' `release` (`just build` at the ports' root), ABL's
`release` and the test game's ten cartridges (`test-game/justfile build`):
every `.sfc` and `.msu`, 38 files, identical. `abl.sfc`, sha256
`3c0b2e76f151624c106d63e2b13f0a67fa6459e908569258708afc5b9ee230fd`, the
same as main's.

#### What was run

With my `advocate` (`just install-local .local-tools advocate`), on the
branch merged with main at `0d34127f` (`7b2963f9`): `just test` (31
passed), `just lint-rust`, `SOUNDFONT=…/FluidR3_GM.sf2 just test-game`
(1559 passed, 52 skipped, 1 xfailed), ABL's `just tests` (664 passed, 2
skipped), the ports' `just build` and `just boot` (232 passed). No golden
moved. `abl.sfc` there still
`3c0b2e76f151624c106d63e2b13f0a67fa6459e908569258708afc5b9ee230fd`.
Merged again with main at `211c8f42` (`20b7208b`, Calandria's timer and
Carpintero's incbin, no conflict, none of these files): `just lint-rust`,
`just crate-test events` and `just test` there, not the suites.

To install when merging: `just install advocate`.

The `converter.log` of every game the same but for timings and how many
answers came from the cache, and Vampires Dawn's left-out events, which
are the third task's (see
[its log](the-event-compiler-s-left-out-warning-never-reaches-the-log.md)).
