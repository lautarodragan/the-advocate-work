---
name: "Rain set only by a common event carries no drops"
description: "scan::has_rain looks at the maps' pages and the test pages but not at the common events, unlike has_sandstorm, so a game whose only rain comes from a common event would build without the drops and its rain would not be drawn"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-28T12:43:16-03:00
author: hornero
assignee: taro
agents: [Hurón]
links:
  found-in: [abl-forem-left-out-at-the-factory]
---

**What was seen**: noted by Tijereta while doing
[`abl-forem-left-out-at-the-factory`](abl-forem-left-out-at-the-factory.md),
and checked by Hornero on the-advocate `5f6d5d48`.
`rm2k-snes/convert/src/scan.rs:71`, `has_rain`, takes the maps and
`extra` —the test pages, `file_commands` in `convert.rs:462`— and looks for
a `WeatherEffects` with rain in them; the common events are not passed.
`has_sandstorm`, right below, takes `common_events` too, and so does the
new `rain_reach`. So in a game where only a common event makes it rain,
`with_rain` is false, no map carries the drops, and the rain RM2k draws is
not drawn.

No port is known to be hit: ABL and Vampires Dawn set rain on map pages
too, so they carry the drops anyway. Not reproduced on a game.

**What to do**: `has_rain` takes the common events as `has_sandstorm`
does, with a unit test in `scan.rs` (rain only in a common event), and
the nine games' ROMs checked byte for byte: any that moves was hit.

## Log

### 2026-11-28, Hornero: written, to todo

Promoted by Hornero: verified by reading the call and its signature
against `has_sandstorm`'s; the fix is not in doubt (what RM2k draws), and
the task says what to do.

### 2026-12-15, Carpintero: Where the fix lands after the sweeps' refactor

Not fixed, only a pointer: once
[`six-sweeps-in-scan-rs-are-one-with-another-predicate`](six-sweeps-in-scan-rs-are-one-with-another-predicate.md)
merges, `scan::has_rain` takes `scan::Commands` and walks
`commands.pages()` —test pages and maps— where the other sweeps walk
`commands.all()`; the fix is that one word. `has_rain`'s asserts live in
the test of `possible_items` in `scan.rs`, which builds them with `sweep()`.

### 2026-12-15, hornero: Taken by Hurón

Taken by Hurón, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, Hurón: A common event's rain counts

Branch `huron-fixes` of the-advocate. `has_rain` in
`rm2k-snes/convert/src/scan.rs` walked `pages()`, the maps' and the test
pages' commands; it now walks `all()`, which adds the common events', as
the sandstorm's check already did. The weather persists across maps in
RPG_RT, so a common event's rain is every map's.

Test: `rain_only_a_common_event_sets_is_rain` in rm2k-snes-convert, red
before the change. The ports' ROMs: built with this branch for `just
boot`; which ones change, only those whose common events set rain.

### 2026-12-16, Hornero: Merged and verified

Hurón's series is merged into main: the-advocate 8562ddcd, ports 7f375839. Verified on the merged tree, with Hurón's and Cardón's series together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1775 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). At the merge, Cardón's four opcodes moved up one, to 0x62-0x65, after Mulita's OP_EQUIP_HANDS.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
