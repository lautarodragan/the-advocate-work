---
name: "A project with a debug map needs no cases"
description: "ABL's release carries no test page, but the tools still require [paths] cases, [cases] real_game and debug_map_entry, cases = \"all\" and a case JSON for page 0 and for the debug map's door; the tools could build the door from [debug] debug_map and start the real game with no page"
type: refactor
status: doing
assignee: carpintero
agents: [carpintero]
author: hornero
links:
  found-in: [abl-s-release-test-pages-leave]
---

Found by Carpintero on 2026-12-01, closing
[`abl-s-release-test-pages-leave`](abl-s-release-test-pages-leave.md):
ABL's `release` ends with no test page, but `advocate.toml` still has to
carry what `rm2k-snes/cartridge/src/cartridges.rs` (the-advocate
`74ed7cb0`) asks for —`[paths] cases` (line 248), `[cases] real_game` and
`[cases] debug_map_entry` (260-261), `cases = "all"` with
`excluded_cases` on `[cartridges.release]` (295)— and `tests/cases/` two
JSON files: `debug-map.json`, the door "Begin the Story" goes through
(taro's, 2026-09-27), and `nothing.json`, page 0, which the clean delivery
(`debug_map = false`) builds with. Measured: without `debug-map.json`,
`just cartridges` stops with "No such file or directory".

What to do: the tools build the debug map's door themselves from
`[debug] debug_map` and its arrival cell, and start the real game with no
page, so a project with no cases needs none of those keys; ABL's two JSON
files and its `[cases]` go in the same change. Every other game already
carries no cases: check that nothing of theirs changes byte for byte.

## Log

### 2026-12-01, Hornero: opened, straight to todo

From Carpintero's report. Promoted by Hornero: the tools' lines are named,
the fix is not in doubt (what a project without cases needs is nothing),
and nothing seen or heard changes.

### 2026-12-02, Hornero: taken, to Carpintero

taro, the same day:

> Genial! Podes encarar esa tarea? Es simplemente eliminar esa restricción
> innecesaria?

Not only that: the door is ABL's content —`debug-map.json` is page 0's
`Teleport [1000, 13, 9]` and two `ChangePartyMembers` (actor 10 out, 14
in)—, so it needs a home first. The plan: with `[debug] debug_map` on, the
tools set the game's start position (RM2k's own, in the map tree) to the
debug map's arrival cell instead of a page 0 that teleports; the party
change goes to an autostart page of map 1000 itself, in ABL's patch, run
once on arrival; then `[paths] cases`, `[cases]` and `excluded_cases` are
optional for a project with no cases, and ABL drops them and its two JSON
files. To Carpintero, who found it.
