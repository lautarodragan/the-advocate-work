---
name: "ABL's events.py keeps constants and a function nobody reads"
description: "Most of the command codes in ABL's tests/harness/events.py, and index_animations with its ANIMATIONS, have no reader since the event compiler went to Rust"
type: refactor
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-09T13:23:56-03:00
assignee: taro
author: huron
agents: [Hurón, Mulita]
---

Found by Hurón while moving the readers of `data/` to enum names
(`data-names-its-enums-again`), at the-advocate-ports' `huron-enums`
(c2dba5de).

In ABL's `tests/harness/events.py`, of the command codes it names
—`CONTROL_SWITCHES`, `TELEPORT`, `CHANGE_PARTY_MEMBERS`, `MOVE_EVENT`,
`CHANGE_EVENT_LOCATION`, `TRADE_EVENT_LOCATIONS`, `TILE_SUBSTITUTION`,
`SHAKE_SCREEN`, `SHOW_MESSAGE`, `SHOW_MESSAGE_2`, `FLASH_SPRITE`,
`WEATHER_EFFECTS`, `PLAY_SOUND`, `SHOW_BATTLE_ANIMATION`, `CHANGE_ITEMS`,
`SHOW_PICTURE`, `CONTROL_VARS`, `OPEN_SHOP`, `TIMER_OPERATION`,
`CALL_EVENT`, `COND_BRANCH`, `COND_ELSE`, `COND_END`, `CHANGE_SKILLS`,
`SHOW_HIDDEN_MONSTER`— only `ENEMY_ENCOUNTER` and `CHANGE_BATTLE_BG` are
read in the module, and of the rest only `CONTROL_SWITCHES` is imported
(by `test_debug_map.py`). `index_animations` and the `ANIMATIONS` it fills
have no caller in the ports. They were the Python compiler's until it moved
to `rm2k-snes-events`; several still carry a why that the comments next to
them keep, some cited from `runtime/`.

How to see it: `grep -rnw <NAME> --include=*.py` from the ports' root, for
each name.

What to do: remove what nobody reads, keeping the comments that `runtime/`
or the crate cite (or moving them where the citation points). No change to
what is seen or heard.

## Log

### 2026-12-09, Hurón: opened

While renaming the codes to liblcf's names, which these got too so that
none is left a number.

### 2026-12-09, Hornero: promoted to todo

Promoted by Hornero: verified by grep in the draft, code debt, nothing seen or heard changes, and the task says what to do.

### 2026-12-09, Hornero: queued

Queued by Hornero at taro's ask. It waits for Hurón's enums (data-names-its-enums-again) to land on the ports' main —merged, its chain running—, since that change rewrote the same events.py; then an agent takes it from that main.

### 2026-12-09, Mulita: the dead names go

On the ports' branch `mulita-deadcodes` (ee1c74c5, from main 7282e937).
Each name grepped as a word across the ports, the-advocate and the
installed `rm2k_snes_harness`:

* **Gone**: `TELEPORT`, `CHANGE_PARTY_MEMBERS`, `MOVE_EVENT`,
  `CHANGE_EVENT_LOCATION`, `TRADE_EVENT_LOCATIONS`, `TILE_SUBSTITUTION`,
  `SHAKE_SCREEN`, `SHOW_MESSAGE`, `SHOW_MESSAGE_2`, `FLASH_SPRITE`,
  `WEATHER_EFFECTS`, `PLAY_SOUND`, `SHOW_BATTLE_ANIMATION`,
  `CHANGE_ITEMS`, `SHOW_PICTURE`, `CONTROL_VARS`, `OPEN_SHOP`,
  `TIMER_OPERATION`, `CALL_EVENT`, `COND_BRANCH`/`COND_ELSE`/`COND_END`
  with their comment, `CHANGE_SKILLS`, `SHOW_HIDDEN_MONSTER` with its
  line, `ANIMATIONS` and `index_animations`. The other hits are
  same-named constants of their own (Rust crates, `playthrough.py`'s
  `TELEPORT` from `rm2k_snes_harness.rm2k`, local copies in tests).
  `index_animations` lost its last caller in 44e66b6c.
* **Stay**: `CONTROL_SWITCHES` (imported by `test_debug_map.py`),
  `ENEMY_ENCOUNTER` and `CHANGE_BATTLE_BG` (read by `command_backdrops`).
* **Citations**: none of the 30-odd "see X in events.py" in `runtime/`
  and the crates names a removed constant; the one next to a removal,
  OP_ANIMATION (`interpreter_effects.s`), keeps its comment where it was.
  `database()`'s docstring no longer speaks of "the `index_*`s".

### 2026-12-09, Mulita: verified, to testing

Ran from `abl/` of the worktree, with the global tools: `just build` and
`just tests` — 665 passed, 2 skipped. The first build failed in
`runtime/debug_switches.s` (`DBG_MAP_LABEL`) because it ran while Hornero
was reinstalling `advocate` after Carpintero's merge: the runtime was
already new and the binary not; after the reinstall it built. Nothing
outside `abl/` touched, so no `just boot`. Ports main had not moved past
7282e937: nothing to merge. Branch `mulita-deadcodes` at ee1c74c5.

Nothing seen or heard changes: only Python of the tests, and the ROMs
come from the converter.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
