---
name: "The escape chance averages only the living"
description: "The console's ba_average, which InitEscapeChance's two averages come from, counts only the living of each side; easyrpg's GetAverageAgility counts every battler, the fallen too"
type: bug
game: advocate
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-15T07:55:27-03:00
agents: [Tijereta]
author: tijereta
assignee: taro
links:
  found-in: [the-battle-model-is-played-only-by-its-tests]
---

Seen by Tijereta on 2026-12-15, in the-advocate `80dda272`, rewriting the
comments that cited the battle's model in Rust while doing
[`the-battle-model-is-played-only-by-its-tests`](the-battle-model-is-played-only-by-its-tests.md).
Read in the source, not seen while playing.

**What is seen**: `ba_flee_chance`, in `runtime/battle_loop.s`, is
`Scene_Battle::InitEscapeChance` —`150 - round(100 * troop_agi /
party_agi)`—, and it takes each side's average from `ba_average`, which
counts **only the living** of the side, and everyone only when nobody is
alive. Its comment said that was what `average_agility` of
`rm2k-snes-battle` did; that was the model in Rust, `simulate.rs`, which
went with this task, and nothing else backs the rule.

easyrpg-player's `Game_Party_Base::GetAverageAgility`
(`src/game_party_base.cpp`, in `~/ref/easyrpg-player`) sums the agility of
`GetBattlers`, which is **every battler** —`GetBattlerCount`, no
`Exists()` check; `GetActiveBattlers` is the one that skips the dead and
the hidden— and divides by how many. `ba_flee_chance` runs once, when the
battle starts (`battle_run.s`, after `ba_next_actor`), so the two differ
when the battle starts with an actor of the party already fallen —at 0
HP, which it brings in from the map—: RM2k averages its agility in, the
console leaves it out. A hidden enemy counts on both sides: `ba_alive`,
in `battle.s`, asks only for the slot and the HP.

**How to reproduce**: a party with a fallen actor much faster or slower
than the rest, and the escape's odds on the first turn; or by hand, the two routines side by side. Not measured
against RPG_RT: easyrpg is the reference here as everywhere in the
battle.

**What to do**: count every battler of each side in `ba_average`, as
`GetBattlers` does, if RPG_RT agrees with easyrpg; the routine is used
only by `ba_flee_chance`.

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: read with its file and routine on both sides (ba_average against easyrpg's GetAverageAgility), a bug against what RM2k does by our reference for the battle, and the fix changes the odds only towards RM2k.

### 2026-12-15, hornero: Taken by Tijereta

Taken by Tijereta, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, Tijereta: ba_average counts every battler

`ba_average`, in `runtime/battle_loop.s` of the-advocate (branch
`tijereta-fixes`, from `26846bf1`), now sums every battler of the side in
one pass —the party's `BA_NACTORS`, the troop's `BA_KID`, the fallen and the
hidden too—, as easyrpg's `Game_Party_Base::GetAverageAgility` sums
`GetBattlers` (`src/game_party_base.cpp`, in `~/ref/easyrpg-player`; it
does not ask `Exists()`). The second pass "everyone, if nobody is alive"
went with it: there is only one pass.

The test, `test_a_fallen_actor_counts_in_the_escape_chance` in
`test-game/tests/test_battle.py`: Tobb at 0 HP written in far RAM before
talking to the Sentry, and `BA_ESCAPE` against `rules.escape_chance` of the
whole team. Red before the fix on both cores (64, the living's, against
75).

### 2026-12-16, tijereta: Verified on the merged tree; to testing

`tijereta-fixes` at `6174d23d`, with the-advocate's local main
`051ba587` merged (`73e4f912`). Run with the branch's tools: `just test`,
`just lint` (rustfmt, clippy, Goombario), the touched crates' tests, `just
test-game` on both cores —1784 passed—, ABL's `just tests` —659 passed—,
every port's `just build` one at a time and the ports' boot tests —269,
one needing `AUDIT_CORE` passed when given it—.

### 2026-12-16, Hornero: Merged and verified

Tijereta's series is merged into main: the-advocate c4dc5f6c, ports 9d9d0ccd. Verified on the merged tree, with Tijereta's, Calandria's and Chajá's branches together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1804 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed).

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
