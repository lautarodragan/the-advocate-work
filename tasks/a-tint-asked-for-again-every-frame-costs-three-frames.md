---
name: "A tint asked for again every frame costs three frames"
description: "LISA: The First's map 1 has a parallel page whose only command is TintScreen (60, 60, 130, 120) with no wait, so it asks for the same tint on every tick; the console rebuilds every palette each time, and the room runs at 4 frames a tick, 15 fps, where RM2k does nothing"
type: bug
status: done
status-changed: 2026-12-17T01:47:39-03:00
created: 2026-12-16T18:32:51-03:00
author: hornero
agents: [Hornero, Hurón]
game: lisa-the-first
links:
  relates: [a-brightening-tint-lifts-the-black-where-the-map-draws-nothing, lisa-the-first-the-fade-into-map-3-runs-at-two-thirds-of-the-speed]
---

Seen by taro playing LISA's build of 2026-12-16 ("tiene muchísimo
lag"), and measured by Hornero the same day with the ports' `just
profile lisa-the-first 1:41:24` (Mesen2's core, the-advocate `c4dc5f6c`):

    4.000 frames/tick; work per tick 3.363 frames
    event_tint      3.156 frames/tick, 1 call
    tint_palette    2.959, 4 calls
    saturate_color  2.373, 134 calls

**Why**: event 30 of map 1, `EV0030`, is a parallel page whose only
command is `TintScreen [60, 60, 130, 120, 0, 0]`, with a duration of 0 and
no wait. RPG_RT runs it every frame, and a tint to the values already in
place changes nothing (easyrpg's `Game_Screen::TintScreen` sets the same
target). Here each one sets `tint_pending`, so `event_tint`
(`runtime/tint.s`) runs `apply_tint` on every tick and rebuilds every
palette.

**What it takes**: a tint to the values already in place, with no tint
fade under way, does nothing and costs nothing. That check can live in the
runtime, where the opcode sets `tint_pending`, or in the compiler, where
it cannot know the tint in place. Then the profile of the same spec should
show about one frame per tick.

**Not the same as**, but seen in the same room: the navy background where
the original is black, which is
[`a-brightening-tint-lifts-the-black-where-the-map-draws-nothing`](a-brightening-tint-lifts-the-black-where-the-map-draws-nothing.md),
with this tint's blue at 130.

## Log

### 2026-12-16, Hornero: Taken for Hurón

taro, in chat:

> Es cierto! Apagar el Tint con el debug menu remueve el lag completamente.
>
> Lanzá a-tint-asked-for-again-every-frame-costs-three-frames solo, que seguro tiene un arreglo trivial.

### 2026-12-16, Hurón: Started: the plan

Worktrees in `~/scratch/huron/tint/`, branch `huron-tint` in the-advocate (from `c4dc5f6c`) and the ports (from `6582378a`).

The plan: `tint_from_code` (`runtime/tint_fade.s`), on the at-once path, requests `tint_pending` only when the live tint changed —compared after `dbg_tint_given`, so a tint forced off by the debug screen counts as the neutral it shows— or when a fade was under way (`tint_fade_left` or `tint_half`), whose palettes may be a step behind. A pending request already set stays set. A test-game case, `tint-again`, re-tints the workshop every tick with a `Wait` of 0.0, and its test asks for 60 frames in 60 ticks.

### 2026-12-16, Hurón: The test, the fix and the profile

the-advocate, branch `huron-tint`:

- `f0529cdb`, the test: case `tint-again` in the test game (the workshop tinted at once, then the same `TintScreen [60, 60, 130, 120, 0, 0]` every tick with a `Wait` of 0.0) and `test_a_tint_asked_for_again_every_tick_costs_nothing` in `test-game/tests/test_tint.py`, which asks for 60 frames in 60 ticks. Red before the fix on both cores: 240 frames.
- `c4813d2c`, the fix, in `tint_from_code` (`runtime/tint_fade.s`): the at-once path keeps the live tint on the stack and requests `tint_pending` only if it changed —compared after `dbg_tint_given`, so forced off it is the neutral shown— or if a fade was under way (`tint_fade_left` or `tint_half`, read before this tint replaces them). A pending request is never cleared here. Green on both cores.

#### The profile, `PROCESSES=1 just profile lisa-the-first 1:41:24`

Built from `lisa-the-first/` of the ports worktree with this branch's tools; before, with `tint_fade.s` of `f0529cdb`:

    before: 4.000 frames/tick; work per tick 3.363; event_tint 3.156
    after:  1.000 frames/tick; work per tick 0.203; event_tint gone from the list

### 2026-12-16, Hurón: Verified, to testing

Run with this branch's tools (`just install-local .local-tools advocate`), one at a time:

- `just test` at the root: green.
- `just lint`: green, Goombario over every cartridge of the test game.
- `just test-game -n 4`: green but for 11 cases of `test_music_package.py` and `test_msu_versions.py`, which say the case does not exercise what they ask with the SoundFont they were built with (Microsoft GS); `--lf` with FluidR3_GM, CI's, 11 passed.
- ABL's `just tests`, `-n 4`: 659 passed, 2 skipped; `abl.sfc` sha256 `dede0a140dbe2fb1…`.

Nothing in the ports changed: its branch `huron-tint` has no commits, and served only to build LISA and ABL.

What the suite does not cover: a repeated equal tint while a fade is under way, or under the debug screen's tint forced off, or in battle. Those paths request the tint as before (a fade) or compare the neutral (forced off); no case exercises them with a repeated tint.

When merging: `just install advocate` (only the runtime changed).

### 2026-12-16, Hornero: Merged and verified

Merged into main: the-advocate b51ee95e, ports e44e9f37. Verified on the tree with both fixes of 2026-12-16 (the repeated tint and the cancel), with the merge's tools: cargo fmt; just test (36 passed); the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores (1808 passed); the ports' just build and just boot (277 passed); and ABL's suite (659 passed).

### 2026-12-17, Hornero: Closed

taro, in chat:

> La posible de Ib está bien. Y el lag del tint dentro de la casa también está resuelto. Las otras: no les presté atención, pero si con las capturas que te pasé alcanza, podemos cerrarlas.
