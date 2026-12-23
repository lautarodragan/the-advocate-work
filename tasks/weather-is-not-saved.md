---
name: "The weather is not saved"
description: "A game saved under the rain or a sandstorm loads dry, where RM2k's saved game carries the weather and its strength; a page that asked for it once does not ask again"
type: bug
status: doing
author: hornero
agents: [Hornero, Carpintero]
assignee: carpintero
links:
  relates: [weather]
---

`save_table` (`runtime/`, "What gets saved") has no `FAR_WEATHER`, and
[`weather`](weather.md) says so in passing: the weather does not travel in the save. RM2k's does: liblcf's
`SaveScreen` has `weather` and `weather_strength`, chunks 0x30 and 0x31, next to the tint and the flash.

The Longing Ribbon's map 7 asks for its rain once, in the scene on arrival, so a game saved there loads
without it. taro's save on that map, from 2026-12-22, loads with `FAR_WEATHER` at zero; whether they had the
rain on when saving is not known, since the debug screen can turn it off.

What has to go in is the kind and the strength; `weather_set` starts the drops. The debug screen's forced-off
weather is to be put back before saving, as `dbg_unforce` does with the tint and the timer. It changes the
save's format, and the old saves stop loading.

## Log

### 2026-12-22, hornero: Found while loading taro's save

Read, in the runtime and in liblcf, not yet played on RM2k. Towards RM2k and with nothing to choose: `todo`.
It waits for the batch.
