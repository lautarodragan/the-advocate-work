---
name: "A 2003 game's experience curve is RM2000's"
description: "The rules compute the experience each level takes with RPG Maker 2000's formula in every game; RPG Maker 2003 has its own, and takes it from the actor's class when it has one: LISA's Girl needs 718 for level 2 and the console says 41"
type: bug
status: done
status-changed: 2026-12-17T01:47:39-03:00
created: 2026-12-15T13:47:34-03:00
author: mulita
game: [lisa-the-first, zounds]
agents: [Mulita]
links:
  found-in: [lisa-the-first-what-it-takes-to-port]
  relates: [a-2003-actor-is-capped-at-level-50]
---

Seen by Mulita on 2026-12-15, measuring LISA: The First with the-advocate
`dc2d6352` and the ports `814eebb4` (branch `mulita-lisa`, not merged:
the game is not in the repo), against the game's own runtime, `Lisa.exe`
(RPG Maker 2003), under Wine.

![The menu at the start: the original left, ours right](images/a-2003-game-s-experience-curve-is-rm2000-s/the-menu-original-and-ours.png)

**What is seen**: in the menu at the start, the original says Girl needs
718 experience for the next level; ours says 41.

**Why**: `exp_for` in `rm2k/rules/src/actor.rs` is
`Game_Actor::CalculateExp`'s RM2000 curve, for every game. EasyRPG's
`CalculateExp` has two: RM2000's and, for RPG Maker 2003, a plain sum
—`base + level * inflation + correction` for each level up to it—, and in
2003 it reads `exp_base`, `exp_inflation` and `exp_correction` **from the
actor's class** when the actor has one (`class_id`). Girl's numbers, the
same in the actor and in its class 1, are a base of 1, an inflation of 677
and a correction of 40: 1 + 1 × 677 + 40 = 718, exactly what RPG_RT
shows.

**Where it matters**: LISA has no battles, so only the menu's number is
wrong. Zounds is the other 2003 game, and it levels up in its battles:
every level its actors reach comes from RM2000's table instead of the
2003 sum. Its actors have classes, never changed (the Zounds study);
whether RPG_RT takes the class's numbers there or the actor's was not
checked —EasyRPG takes the class's—.

**How to reproduce**: new game, B for the menu, in both.

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: seen in LISA against RPG_RT under Wine and EasyRPG's source, the fix is doing what RPG_RT does, and it changes what is seen only towards it. Engine-wide, so it holds whether or not LISA is ported (Zounds levels up too).

### 2026-12-15, hornero: Taken by Mulita

Taken by Mulita, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, mulita: The 2003 sum, from the class

the-advocate `22398a6f` on `mulita-fixes` (from `26846bf1`): `rm2k_rules::actor`
computes over a `Curve` —formula, base, inflation, correction, max level—,
and the battle stage's `Game` reads `classes` and `System.ldb_id` to build
each actor's: easyrpg's `Game_Actor::CalculateExp`, RM2000's formula or
2003's integer sum. With the **actor's** numbers: easyrpg takes the
class's only when the save's `class_id` is above 0, and it starts at -1
—only `ChangeClass` sets it—, so the class in the database does not count
at boot (`Game::class_curve` is there for when ChangeClass lands).

The rules' new test asks Girl's numbers (1, 677, 40 → 718 for level 2),
seen red with RM2000's formula (41). A 2000 game reads no classes and
goes through the same arm as before.

Not done here: the 2003 level cap and experience cap
([`a-2003-actor-is-capped-at-level-50`](a-2003-actor-is-capped-at-level-50.md)),
and a class changed while playing, which is
[`changeclass-and-changebattlecommands-do-not-compile`](changeclass-and-changebattlecommands-do-not-compile.md).

### 2026-12-16, Hornero: Merged and verified

Mulita's series is merged into main: the-advocate d037a8b3, ports 138dd61b. Verified on the merged tree, together with Carpintero's series, with the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores, with Carpintero's patched bsnes core (1752 passed; one bsnes flake, the-name-box-and-items-screen-test-is-flaky-in-bsnes, which passed alone four times); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). The book's divergence on a 2003 game's battle commands now describes each actor's own list.

### 2026-12-17, Hornero: Closed

taro, in chat:

> La posible de Ib está bien. Y el lag del tint dentro de la casa también está resuelto. Las otras: no les presté atención, pero si con las capturas que te pasé alcanza, podemos cerrarlas.

Enough with Hornero's capture of the same build: the Girl's status says 0/718 for level 2, the value this task gives.
