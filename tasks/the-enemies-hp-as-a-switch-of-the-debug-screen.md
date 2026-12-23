---
name: "The enemies' HP as a switch of the debug screen"
description: "--enemy-hp still works: the target window shows each enemy's HP. taro would put it on the debug screen beside the tint and the weather, but the State page has had no free row since 2026-12-14"
type: feature
status: done
status-changed: 2026-12-22T22:24:17-03:00
created: 2026-12-20T22:08:12-03:00
assignee: taro
author: aguara
agents: [Aguará, Tijereta]
links:
  found: [four-ports-tests-read-build-release-which-the-debug-build-does-not-write]
---

From the task
[`the-debug-section-goes-and-the-debug-cartridge-has-everything-on`](the-debug-section-goes-and-the-debug-cartridge-has-everything-on.md).
taro, in chat, 2026-12-20:

> Lo de `enemy_hp` es algo legacy. Ni sé si funciona hoy en día. La idea no es tan mala, igual. Tal vez la agregaría como toggle a la debug screen, junto a lo de tint, weather, etc.

**It works.** Measured on 2026-12-20, at the-advocate `131c2d13` (branch `aguara-debug`): the test
game's `release` built `--into` a scratch folder with `-- --enemy-hp`, and the same battle on the
arena's field —two Wasps— on it and on the usual `release`, in snes9x. With it, the target window
writes `HP 20` after each Wasp's name; the party's band is the same (`ba_line` in
`runtime/battle.s`, behind `BA_HP_ENEMIES`). Left, without; right, with; top, the command menu;
bottom, the target window:

![Without and with --enemy-hp](images/the-enemies-hp-as-a-switch-of-the-debug-screen/without-and-with.png)

Since 2026-12-20 `[debug] enemy_hp` is gone (it was `false` in every project) and the debug build
does not turn it on: it stays the converter's `--enemy-hp`, which a cartridge's own `flags` can ask
for, as the test game's `lint` does. It is a build switch, a `.if` in `ba_line`; on the debug screen
it would be a byte the battle reads.

**What stops doing it straight away**: the switches taro names are the rows of the debug screen's
State page (`Tint`, `Timer`, `Weather`, then the two PPU counts, the build, the map and the hero),
and that page has had no free row since 2026-12-14 —that is why `Save now` and `Open menu` went
under `State` in the ranges' window, `the-debug-screen-opens-the-pause-menu` in the tasks—. Where it
goes is what changes what is seen.

## Comments

### 2026-12-20, aguara: a question for taro

Where does the enemies' HP switch go on the debug screen?

1. **An action under `State`**: beside `Save now` and `Open menu`, `Enemy HP`; A on it turns it on
   or off and leaves the screen, as the other two leave it. Nothing on the page moves; what it does
   not show is whether it is on, until a battle.
2. **A row of the State page**, `[ON]`/`[OFF]` like the tint's, with one of today's rows going: the
   hero's cell, or the build, moved somewhere else.
3. **Leave it a build switch**: `--enemy-hp` in a cartridge's `flags`, as today, and no switch.

Recommendation: 1, cheapest and with nothing to move; the runtime keeps a bit in `dbg_off`, which has
`$08` and `$10` free, and `ba_line` reads it instead of the `.if`.

### 2026-12-20, hornero: taro's answer, in chat

taro, in chat, 2026-12-20:

> enemy_hp: agreguemos una entrada "Settings" con Tint, Timer, Weather, Enemy HP; y renombremos State a Info

So the debug screen's left column gets a "Settings" entry holding the toggles —Tint, Timer,
Weather and Enemy HP—, and "State" becomes "Info", keeping the rest (the build, the map, the
hero's cell, the range and time counters). To `todo`; not started during the pause of
2026-12-20.

### 2026-12-20, hornero: taro: and Invincible; started

taro, in chat, 2026-12-20:

> Lanzá la tarea del debug menu. Estamos al 91% — solo un 1% más, así que venimos bien.
>
> Y le agregaría una opción más: un setting "Invincible" que haga que todos los ataques te saquen 0 o que siempre los esquives (lo que sea más fácil).

Settings: Tint, Timer, Weather, Enemy HP, Invincible. Assigned to Tijereta.

## Log

### 2026-12-20, tijereta: the plan

From the-advocate `b3c3f18e` and the ports `23c37a72` (branch `aguara-debug`), branches
`tijereta-settings` in both.

* The state's page keeps being the last; its ranges' window reads `Settings`, `Info`, `Save now`,
  `Open menu`. `Settings` lists Tint, Timer, Weather, Enemy HP and Invincible; `Info` the two PPU
  counts and, under them, the build, the map and the hero's cell. The actions show `Info`'s rows.
* Enemy HP and Invincible are two more bits of `dbg_off`, `$08` and `$10` —free—, but **on** while
  set, where the other three are forced **off** while set. A reset clears them as it clears the rest.
* Enemy HP: `ba_line` reads the bit under `.if ::DEBUG_SCREEN`; `--enemy-hp` and `BA_HP_ENEMIES`
  go —the `lint` cartridge has `--debug-screen`, so the branch is still assembled there—.
* Invincible: every attack and offensive skill aimed at a member of the party misses —the hit
  chance at 0 for an attack, the skill fails before its rolls—. Not damage set to 0: a miss also
  keeps the states an attack or a skill brings off the party.

### 2026-12-20, tijereta: built, the screen and the battle in the test game

Done as planned. The captures: `Settings` with the five rows, `Info` with the counts and, under
them, the build, the map and the hero; in the arena's battle with the Warden, the target window says
`Drake HP999` —its 2000 capped at three digits, as `ba_capped` already caps every HP—.

The new test, `test_enemy_hp_and_invincible_from_settings` in `tests/test_debug_screen.py`, runs on
the `lint` cartridge, the one with the debug screen and the whole game: A on `Enemy HP` and
`Invincible`, its golden and the bits, then the Warden's battle: the target window's golden, and
turns of the party defending, seed by seed until the Drake has both attacked and thrown Flame Field,
with every Drake attack a miss and the party's HP unmoved. It is red before by construction:
`DBG_ON_ENEMY_HP` and the rows did not exist.

**The clean build costs nothing**: every cartridge of the test game without `--debug-screen` —
`release` and the eleven others— is equal byte for byte to `b3c3f18e`'s, ROM and `.msu`, by
`advocate compare`; `debug`, `study` and `lint` differ, as they must.

Goldens that changed, the state's page's six: `debug-screen-state`, `-state-off`,
`-state-counts`, `-state-map`, `-state-map-cut`, `-state-another-build-s-save` —`Settings` and `Info`
in the ranges' window, and each list its own rows—; and two new, `debug-screen-settings-on` and
`battle-target-enemy-hp`. The seek test counts 4 into the page, on `Settings`, and 5 more down to
`Info` for the hero's cell, as before in total.

The ports' `tests/test_debug_screen_room.py` asserted the page's old shape: updated.

### 2026-12-20, tijereta: verified, to testing

Branches `tijereta-settings`: the-advocate `29731538` (`fd12ff91` the code, `6dc24816` the
goldens, then `main` merged —its tree was already `b3c3f18e`'s—), the ports `481727bd`
(`aef27597`, the debug screen room test), the book `dd17df2` (on Aguará's `fa91ea5`, which `main`
of the book did not have yet). To install when merging: `advocate`.

What ran, with this branch's tools (`.local-tools`):

* `just test`: 41 passed. `just lint` with `SOUNDFONT`: green, Rust and Goombario over every
  cartridge. `just crate-test` of `screens`, `mapdata` and `convert`: 311 passed.
* `SOUNDFONT=…/FluidR3_GM.sf2 just test-game`: 2528 passed, 8 skipped, 1 xfailed.
* The ports' `just boot`: 322 passed, 4 failed, all four `FileNotFoundError` on `build/release/`,
  which the debug build does not write: not this change, a draft,
  [`four-ports-tests-read-build-release-which-the-debug-build-does-not-write`](four-ports-tests-read-build-release-which-the-debug-build-does-not-write.md).
  `test_debug_screen_room.py`, the one this change reaches, passed on every game.
* `abl/` `just tests`: 660 passed, 2 skipped. `abl.sfc` (debug) sha256 `ae204b2c…`; `just space`:
  bank 1 1558 B, bank $C0 919 B left.
* The clean build: every test-game cartridge without the debug screen equal to `b3c3f18e`'s by
  `advocate compare`. ABL's `-r` was not built: the same `.if DEBUG_SCREEN` holds there.

Captures for taro in `/shared/captures/2026-12-20-debug-settings/`.

### 2026-12-20, tijereta: main merged again

`main` moved while this ran —Mulita's shadows, which touch `request.rs` and `emit.rs`, merged
without conflicts—: merged into the three branches, the-advocate `eb707914`, the ports `9cef3222`,
the book `56cc1f0`. Run again on the merged tree with its tools: `just test` 41 passed; the test
game's `test_debug_screen.py`, `test_battle_attack_results.py` and `test_battle_scene.py`, 46
passed; `abl/` `just tests`, 660 passed, 2 skipped. The whole test game and the ports' boot were not
run again after this merge.

### 2026-12-21, hornero: In main, verified

Merged and pushed with the whole verification green on the merged tree: `just test`, lint, the
thirteen ports build, `just boot` 326 passed, ABL 660 passed, the test game 2527-2528 passed.

### 2026-12-22, hornero: Invincible played by taro

taro, in chat, playing A Blurred Line in Mesen from the debug map's "After the Director is shot" to Paradise:

> El toggle de invencibilidad anda perfecto

Enemy HP, the other half, was not mentioned: it stays in testing.

### 2026-12-22, hornero: Enemy HP played by taro, and closed

taro, in chat, of Enemy HP in A Blurred Line on Mesen:

> Ah, sí! Eso también anda perfecto.
