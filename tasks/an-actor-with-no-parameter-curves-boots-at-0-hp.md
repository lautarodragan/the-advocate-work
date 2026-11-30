---
name: "An actor with no parameter curves boots at 0 HP"
description: "The test game's Hero, whose database entry has no parameter curves, starts the game at 0 HP where his maximum is 1: `FullHeal` gives him 1, and the battle rules say 1, but the reset leaves 0, and a ChangeHP that is not lethal leaves him at 0 instead of RM2k's 1"
type: bug
status: cancelled
assignee: taro
agents: [tijereta]
author: tijereta
links:
  found-in: [the-move-events-and-commands]
  duplicates: [the-test-game-s-first-actors-have-no-stats]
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
