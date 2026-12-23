---
name: "A call counts as erasing a still event"
description: "posed_events keeps as an object every still event drawn past its cell whose pages call a common event, as if the call could erase it; in Desert Nightmare the pages call the message box and no common event erases: 194 events on 25 maps"
type: feature
status: done
status-changed: 2026-12-22T22:31:37-03:00
created: 2026-11-19T18:42:54-03:00
assignee: taro
author: cardon
game: desert-nightmare
agents: [Cardón, Carpintero]
links:
  found-in: [desert-nightmare-can-the-towns-be-baked]
  relates: [still-pieces-painted-into-a-painted-map]
  found: [a-call-counts-as-erasing-a-group-member]
---

Seen by Cardón on 2026-11-19, at the-advocate `62b6e5cb` and the ports
`1ea90bf`, for
[`desert-nightmare-can-the-towns-be-baked`](desert-nightmare-can-the-towns-be-baked.md).

**What was seen**: with `[graphics] baked_events = true`, Desert
Nightmare's converter log says "it is drawn past its cell and can go
away" for 194 events on 25 maps (map 4: 17). `always_there` in
`rm2k-snes/wally/src/posed.rs` takes any `CallEvent` in the event's pages
as one that may erase it. Those pages call common events 2 and 3 —the
message box's two pictures—, 1,635 and 1,667 times over the game, and no
common event of Desert Nightmare has an `EraseEvent`.

Not looked at: how many of A Blurred Line's or Zounds' still events the
same rule keeps as objects.

**To reproduce**: `baked_events = true` under `[graphics]` in
`desert-nightmare/advocate.toml`, `just cartridges`, and
`grep "can go away" build/release/converter.log`.

## Log

### 2026-11-19, Cardón: inside painted_events

[`still-pieces-painted-into-a-painted-map`](still-pieces-painted-into-a-painted-map.md) counts a `CallEvent` by what it reaches —the common event or the
map event's page, and theirs— for the still pieces it paints
(`reached` in `rm2k-snes/wally/src/pieces.rs`). `always_there` in
`posed.rs` is unchanged: applying it there changes which events every
game bakes, A Blurred Line's and Zounds' goldens among them, and that is
this draft.

### 2026-12-04, Hornero: queued

At taro's request; it waits for an agent free, and for no merge in
particular.

### 2026-12-04, Hornero: what it waits for

Carpintero's `ca65-reads-the-cartridge-s-data-as-text`: `posed_events` is in the emission he is changing.

### 2026-12-04, Hornero: taken for Carpintero

What it waited for is merged and pushed (the-advocate `f3247938`).

### 2026-12-05, Carpintero: a call counts by what it reaches

Branch `carpintero-emission` in the-advocate, commit `e4975dbe`.
`always_there` in `rm2k-snes/wally/src/posed.rs` follows the event's pages
through their calls with `reached` —the walk `pieces.rs` already used for
the painted pieces, now `pub(crate)`— and keeps the event an object only
when what is reached has an `EraseEvent`, or when a call goes by a
variable. `Stills` reads the common events once per game and hands them to
`posed::Wants`. A unit test in `posed.rs` covers the three cases —a call to
a common event that erases nothing, to one that erases, by a variable—,
shown red against the old rule ("always_there(&calling(vec![0, 2, 0]), …)"
failed).

#### Which maps change, in every port

**None.** Every port's `.sfc` and `.msu`, ABL's release and the test game's
20 cartridges have the same sha256 built with this commit's tools as with
the previous commit's (the two refactors, themselves equal to main's). Per
port, the converter logs' "can go away" lines before and after:

* **A Blurred Line**: 172 events on 47 maps, before and after. Of them 171
  have no call nor `EraseEvent` in any page —they are kept for the other
  conditions of `always_there`: a first page with conditions, a page with
  no graphic, not visible at load— and one calls a map event's page.
* **Zounds**: 23 on 12 maps before, 22 on 11 after. The one freed, map
  133's event 6, stays an object anyway: the line above it says the map's
  still events "move its colours or its tiles past the layouts" drawn into
  the background, and it joined that list.
* The rest bake no events past their cell (Frozen World's and Vampire's
  Dawn's `baked_events` maps have no such line), and Desert Nightmare has
  `baked_events` off.

**Desert Nightmare with `baked_events = true`**, as the draft measured it,
in a scratch build of my ports worktree (the project file put back after):
32 events on 6 maps before —not 194 on 25: its towns are painted since
then, and the painted pieces already counted calls this way—, 10 on 3
after (map 48: 15 to 3; 102, 103 and 182 freed whole; 105: 6 to 4; 106
unchanged). With the flag on, the cartridge does not link with either
tool: `FAR3` overflows `BANKC1` by 917 bytes. So it changes nothing that
is built today, and there are no captures to take: nothing drawn changed.

The same rule for a group's member, in `group.rs`, is left as it was:
draft [`a-call-counts-as-erasing-a-group-member`](a-call-counts-as-erasing-a-group-member.md).

### 2026-12-05, Carpintero: checked, on the branch merged with main

the-advocate `carpintero-emission` at `e34407b7` (this task, the two
emission refactors, main `31b82fff` merged and a fix to
`tests/test_no_game_names.py`, whose exception for the header's Lashe City
line the header refactor had left stale). With that tree's `advocate`
installed in `.local-tools`:

* `just crate-test` mapdata, cartridge and wally, `just test`, `just
  lint-rust`: green.
* `just test-game`: the whole run died in `test_msu_effects.py` with
  the bsnes segfault of
  [`the-test-game-s-msu-effects-break-bsnes-late-in-the-suite`](the-test-game-s-msu-effects-break-bsnes-late-in-the-suite.md),
  with every file before it green; the files after it, run on their own,
  686 passed and 35 skipped, and `test_msu_effects.py` alone 10 passed.
* The ports' `just build` and `just boot`: 232 passed. ABL's `just tests`:
  664 passed, 2 skipped. `abl.sfc` is
  `ca32c5e3…` (sha256), the same as main's at `f3247938`.

Not covered by any suite: a still event freed by this change and drawn
past its cell, since no port built today has one. Desert Nightmare with
`baked_events = true` would, and does not link.

### 2026-12-22, hornero: Closed by taro

taro, in chat:

> no sé cómo probarla, pero imagino que podemos cerrarla, también.

There is nothing to play: every port's cartridge came out the same with it. Its unit test in `posed.rs` was seen red with the old rule.
