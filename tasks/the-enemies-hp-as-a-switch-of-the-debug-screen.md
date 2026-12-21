---
name: "The enemies' HP as a switch of the debug screen"
description: "--enemy-hp still works: the target window shows each enemy's HP. taro would put it on the debug screen beside the tint and the weather, but the State page has had no free row since 2026-12-14"
type: feature
status: doing
assignee: tijereta
author: aguara
agents: [Aguará, Tijereta]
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
