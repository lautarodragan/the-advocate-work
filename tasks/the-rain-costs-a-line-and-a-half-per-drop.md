---
name: "The rain costs a line and a half per drop"
description: "Strong rain, 75 drops, costs 0.44 frames a tick between rain_oam and rain_tick: on Vampires Dawn's Asgars Schloss it takes the tick from 0.63 frames of work to 1.08, and the map to 1.95 frames per tick"
type: optimization
game: vampires-dawn
status: done
status-changed: 2026-12-06T23:32:00-03:00
created: 2026-12-06T18:19:14-03:00
assignee: taro
author: cardon
agents: [Cardón]
links:
  found-in: [vampires-dawn-klennar-and-asgars-schloss-lag]
---

Seen by Cardón on 2026-12-06, measuring
[`vampires-dawn-klennar-and-asgars-schloss-lag`](vampires-dawn-klennar-and-asgars-schloss-lag.md),
with the-advocate `ecc54b43` and the ports `bbfb62b3`, Vampires Dawn's
`release` with `decorative_events = false`, on Mesen2's core with a
sampling profiler.

**What was seen**: on map 28 with the weather written as `weather_set`
leaves it for strong rain —the game's own when Regen's variable 5 is 3—
and switch 34 off:

| map 28 | frames per tick | work per tick | `rain_oam` | `rain_tick` |
|---|---|---|---|---|
| no rain | 1.00 | 0.63 | — | — |
| weak, 15 drops | 1.00 | 0.72 | 0.06 | 0.02 |
| strong, 75 drops | 1.95 | 1.08 | 0.32 | 0.12 |

That is about a line and a half per drop. `rain_oam`
(`runtime/rain.s`) draws two objects per live drop, and each pays the shade, the screen test, the
tile, four stores and its two high-table bits pushed one at a time, with
a `store_high` every fourth; the high bits of a drop are always zero and
its two tiles differ only by a row. `rain_tick` moves each drop with
three read-modify-writes of long addresses.

**Estimated gain**: map 28 needs 0.15–0.2 frames off its strong rain
for the p90 tick (1.15) to fit in one with some room: a third to a half
of the rain's 0.44. Map 15, at 1.32 without rain, does not get under a frame with this
alone.

**Where it breaks**: the drops are RM2k's —`Game_Screen::UpdateRain` and
`Weather::DrawRain`—, and they end where the OAM fills: what is drawn and
in which order has to stay.

**To reproduce**: map 28 with `FAR_WEATHER` written as `1, 2, 75` and
the seed.

## Log

- 2026-12-06, Hornero: promoted to `todo` when merging: measured, only cycles: the drops and their order stay RM2k's.

- 2026-12-06, Hornero: taken for Cardón, one of a chain of Vampires Dawn's lag cuts done one after the other, at taro's word (see `vampires-dawn-klennar-and-asgars-schloss-lag`).

### 2026-12-06, Cardón: two stores per object

the-advocate `17fe9bb1`, branch `cardon-vd-cuts`. In `rain_oam` a drop's
tile and attributes are one word —the palette's bits leave the tile's ninth
clear—, its X and Y another, and each half is two sixteen-bit stores; Y
keeps the OAM's place for the whole loop, and the two zero bits of the high
table are two `lsr high_acc`. The objects, their order and where the OAM
fills are the same. `rain_tick` is as it was (0.12 frames a tick).

Measured with `just profile vampires-dawn`, 28 with the strong rain (75
drops): 1.70 → **1.01** frames per tick, work 1.03 → 0.92, `rain_oam`
0.32 → 0.22. Map 6, whose parallel `EV0003` keeps a medium rain, 1.05 →
1.01 calm. A first try that only joined the tile and attributes gave 0.04;
keeping the OAM's place in Y and the two stores gave the rest.

This was done before taro's walker ideas, the sixth in Hornero's order: the
strong rain is measured on 28, where no event walks (no move route slot is
taken), so the two gains do not depend on each other.

### 2026-12-06, Cardón: to testing

What ran, on the stack of the six cuts (the-advocate `17fe9bb1`, ports
`ead1047d`, with `.local-tools/bin` of that worktree on the PATH): `just
test`; `SOUNDFONT=…/FluidR3_GM.sf2 just test-game`, 1581 passed; `just
lint` with the same SoundFont, Goombario clean; ABL's `just tests`, 664
passed; the ports' `just build` —every game links— and `just boot`, 241
passed. No golden moved. For taro to play:
`/shared/builds/vampires-dawn-cuts/` (sha1 `ba11cb82`), from the branch.
To install when merging: `advocate` (the event compiler and the runtime).

The test game's rain cases (`pan-rain`, `shake-rain`) and their goldens cover the drawing; the OAM filling up with drops is not a case.

### 2026-12-06, Hornero: done

Closed on taro's test: they played Vampires Dawn from main (the-advocate
`ed71788a`) on the FX Pak up to Asgar's castle, with and without rain, and
report it playable, with no lag that bothers and only the shadows as an
ugly visual bug. In Mesen2 Schauerwald's lag counter stayed at zero; the
thunder costs about one frame.
