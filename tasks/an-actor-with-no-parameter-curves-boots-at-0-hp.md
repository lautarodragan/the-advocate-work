---
name: "An actor with no parameter curves boots at 0 HP"
description: "The test game's Hero, whose database entry has no parameter curves, starts the game at 0 HP where his maximum is 1: `FullHeal` gives him 1, and the battle rules say 1, but the reset leaves 0, and a ChangeHP that is not lethal leaves him at 0 instead of RM2k's 1"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-30T08:23:53-03:00
agents: [tijereta, Mulita]
author: tijereta
assignee: taro
links:
  found-in: [the-move-events-and-commands]
  relates: [the-test-game-s-first-actors-have-no-stats]
---

Seen by Tijereta on 2026-11-30, with the-advocate `tijereta-move2` (from
`a79d5543`), in the test game's `release`, in snes9x.

The test game's Hero, actor 1, has no `parameters` in
`test-game/src/db/actors.json`: no HP or SP curve. What was measured,
with a throwaway test reading `FAR_HP` through `battle.hp`:

* right after booting, through the title's "New Game", his HP are **0**;
* `rules.maxima(1)`, easyrpg's rules over the dump, says his maximum is
  **1**, and after a `FullHeal [0, 0]` the ROM gives him **1** too;
* a `ChangeHP [1, 1, 1, 0, 999, 0]` —999 off, not lethal— leaves him at
  **0**. RM2k's `Game_Battler::ChangeHp` leaves `max(1, hp - 999)`, 1,
  since a 0 that is not the Death condition is not dead.

So the reset's `hp_initial_set` (`runtime/level.s`), which copies
`actor_hpmax`, seems to get 0 for an actor whose curve is missing, where
the rest of the ROM and RM2k take 1. No RM2k editor writes an actor
without curves, so it is the test game's hand-written database that shows
it; a game converted from RPG_RT's files would not.

To reproduce: the test game's case `change-hp`, from the tester's "Party",
with a `ChangeHP` on the Hero added before the others, or `battle.hp(sess,
1)` right after `play.boot`. The test game's `test_change_hp.py` leaves
the Hero out for this reason, and says so.

## Log

### 2026-11-30, Tijereta: closed as a duplicate

It is [`the-test-game-s-first-actors-have-no-stats`](the-test-game-s-first-actors-have-no-stats.md),
Calandria's, from the day before: the same missing curves, seen in the
menu. What I measured went to its comments.

### 2026-12-04, Mulita: back to a draft, for the runtime

[`the-test-game-s-first-actors-have-no-stats`](the-test-game-s-first-actors-have-no-stats.md)
gave actors 1 to 3 their curves, which is the database's half; this
half, the ROM's, it left on purpose, so it is a draft again, no longer a
duplicate. Still there at the-advocate `28a430d7` with that change, in
the test game's `release`, snes9x: right after booting, **Fen**, actor
13, who still has no curves, has `FAR_HP` **0** where
`rules.maxima(13)` says **1** (a throwaway test reading `battle.hp(sess,
13)` after `play.boot`); Nobody, 14, the same. Where the 0 comes from:
`actor_hpmax`, which `rm2k-snes/mapdata/src/emit.rs` writes from the
missing curve as 0, and `hp_initial_set` copies. No case puts Fen or
Nobody through a `ChangeHP` today.


### 2026-12-04, Hornero: promoted to `todo`

Promoted by Hornero: reproduced by Mulita on the test game's Fen (actor 13, no curves: 0 HP of 1 at boot); a bug against RM2k, whose maximum and reset agree at 1, with nothing to choose and nothing seen in any port, whose actors all carry curves.

### 2026-12-15, hornero: Taken by Mulita

Taken by Mulita, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, mulita: Clamped to 1, as GetBaseMaxHp

the-advocate `bdc6e306` on `mulita-fixes` (from `26846bf1`).
`actor_hpmax` writes `max(1, maxhp)` for every actor the database has.
That is easyrpg's `Game_Actor::GetBaseMaxHp` clamp.

Test: `test_an_actor_without_curves_starts_with_one_hp`. Fen (13) and
Nobody (14) boot with 1 HP. It was red before this, with
`{13: 0, 14: 0}`.

### 2026-12-16, Hornero: Merged and verified

Mulita's series is merged into main: the-advocate d037a8b3, ports 138dd61b. Verified on the merged tree, together with Carpintero's series, with the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores, with Carpintero's patched bsnes core (1752 passed; one bsnes flake, the-name-box-and-items-screen-test-is-flaky-in-bsnes, which passed alone four times); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). The book's divergence on a 2003 game's battle commands now describes each actor's own list.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
