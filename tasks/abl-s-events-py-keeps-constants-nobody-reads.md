---
name: "ABL's events.py keeps constants and a function nobody reads"
description: "Most of the command codes in ABL's tests/harness/events.py, and index_animations with its ANIMATIONS, have no reader since the event compiler went to Rust"
type: refactor
status: doing
assignee: mulita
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
