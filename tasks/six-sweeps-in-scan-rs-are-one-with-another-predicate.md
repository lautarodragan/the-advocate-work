---
name: "Six sweeps in scan.rs are one with another predicate"
description: "has_rain, has_sandstorm, teleports_with_a_facing, transparent_messages, types_a_colour and window_slots each walk the maps, the common events and the test pages with their own copy of the loop, and convert.rs passes them the same three arguments six times"
type: refactor
game: advocate
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-23T19:02:25-03:00
author: calandria
agents: [cardon, Carpintero]
assignee: taro
links:
  found-in: [where-mapdata-and-convert-could-be-shorter]
---

Seen by Calandria on 2026-11-23, reading `rm2k-snes/convert` at the-advocate
`25b2418c` for
[`where-mapdata-and-convert-could-be-shorter`](where-mapdata-and-convert-could-be-shorter.md).

**Where**: `rm2k-snes/convert/src/scan.rs` 71-184, and their callers in
`convert.rs` (247, 449-466, 1957-1977).

**What the code does**: six public functions with the same signature
—`maps: impl IntoIterator<Item = &GameMap>, common_events:
&BTreeMap<i32, Vec<Command>>, extra: &[Command]`— and the same body:
`extra.iter().any(p) || common_events.values().flatten().any(p) ||
maps.into_iter().any(|m| m.all_commands().any(p))`, each with its own
predicate (`window_slots` collects instead of `any`). `has_rain` takes no
common events, and `has_sandstorm([], …)` is called once more with no maps
to ask whether a common event or a test page starts one. The callers
repeat `every_refs.iter().copied(), &game.db.common_events,
&file_commands` each time.

**The shorter form**, a sketch: the three sources once, and the questions
as predicates:

```rust
pub struct Commands<'a> { maps: Vec<&'a GameMap>, commons: &'a BTreeMap<i32, Vec<Command>>, extra: &'a [Command] }
impl<'a> Commands<'a> {
    pub fn all(&self) -> impl Iterator<Item = &'a Command> + '_ { … }
    pub fn without_maps(&self) -> impl Iterator<Item = &'a Command> + '_ { … }
}
let everything = Commands::of(&every_refs, &game.db.common_events, &file_commands);
request["teleport_facing"] = json!(everything.all().any(scan::faces));
```

with each predicate a named `fn(&Command) -> bool` beside its doc comment,
which is what the six comments explain and should stay.

**Estimated saving**: about 50 lines —30 in scan.rs, 20 in the callers—.

**What it risks**: one thing: whether rain should look at the common
events. `has_rain` does not today, unlike the other five; keeping that is
the mechanical change (`extra` and the maps only), and deciding it is
another one. `git blame` on it first.

**How to verify**: every port's ROM byte for byte equal before and after
(`NO_CACHE=1 just cartridges`, `cmp`); `just crate-test rm2k-snes-convert`,
whose scan tests cover rain and the sandstorm.

## Log

### 2026-11-24, Cardón: to todo

Still so at the-advocate `8b069fc2`: the six functions at `scan.rs` 71-161,
called from `convert.rs` 258, 460-469, 1968-1982. Code debt with the fix
written, verified by ROMs byte for byte; whether rain looks at the common
events stays out of it, as the draft says (that one would be a question).

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Carpintero

The small converter refactors batch, with Carpintero.

### 2026-12-15, Carpintero: One Commands, eight sweeps over it

There are eight now, not six: `window_lists` and `others_dressed` have the
same loop. `scan::Commands { maps, common_events, extra }`, `Copy`, built
once in `convert.rs` beside `every_refs`; `all()`, a private `pages()`
(test pages and maps) and `without_maps()`. Each sweep takes `Commands` and
keeps its doc comment.

Mechanical, as the task asked: `has_rain` still skips the common events
(`pages()`, `git blame`: so since `97827508`); whether it should is not
decided here. The second `has_sandstorm([] …)` is
`has_sandstorm(everything.without_maps())`. The walk's order changes (test
pages, maps, common events), which `any()` and the sets do not see. The
tests got a `sweep()` helper, and the sandstorm's test asks `without_maps`
both ways. `just crate-test convert` green, clippy clean.

### 2026-12-15, Carpintero: Rain and the common events already have their task

Whether rain should look at the common events is
[`rain-set-only-by-a-common-event-carries-no-drops`](rain-set-only-by-a-common-event-carries-no-drops.md),
`todo`: after this change its fix is `pages()` to `all()` in `has_rain`.

### 2026-12-15, Carpintero: Verified, and what to install

Branch `carpintero-refactor-batch` of the-advocate, from `a0e4df2f`, one
commit per task (`ecc28b50` grid, `a1d3753b` eviction, `7257de1a`
window_ids, `a6b3b3b2` cgram_word, `cf9da931` Bank, `83eeeeeb` requests,
`ed102964` scan, `290c8780` flags), then `5a5111b4` (request.rs's three
comments, for Tijereta's task) and main merged twice (`c0089953`,
`80dda272`), without conflicts. Nothing in the ports.

**No ROM changes, commit by commit**: `advocate compare` over the 15
ROMs —the test game's 14 cartridges and ABL's `release`, with their
`.msu`—, each built with `advocate` installed from that commit, against
the previous one's: `window_ids` (which carries grid and eviction, no
compiled code changed in those two), `cgram_word`, `Bank`, the requests,
`scan` and the flags, each "15 ROMs compared, 0 differ", and the last
against the start, `a0e4df2f`, too.

**On the merged tree** (`80dda272`, ports `8cbbbdba`), with its
`advocate`: `just test` 31 passed; `just crate-test` of ditto, project,
events, screens, mapdata, wally, convert and battle, all green; `just
lint` green (rustfmt, clippy, Goombario over every cartridge);
`just test-game` 1733 passed, 55 skipped, 1 xfailed (both cores); the
ports' `just boot`, which builds the nine games, 268 passed; ABL's `just
tests` 659 passed, 2 skipped.

**To install when merging: `advocate`.** Nothing seen or heard changes.

### 2026-12-16, Hornero: Merged and verified

Carpintero's series is merged into main: the-advocate d037a8b3, ports 138dd61b. Verified on the merged tree with the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores, run with Carpintero's patched bsnes core (1752 passed; one bsnes flake, the-name-box-and-items-screen-test-is-flaky-in-bsnes, which passed alone four times); the ports' just build and just boot (269 passed); and ABL's suite (659 passed).

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
