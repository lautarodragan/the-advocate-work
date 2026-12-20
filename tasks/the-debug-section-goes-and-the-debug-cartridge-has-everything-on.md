---
name: "The [debug] section goes, and the debug cartridge has everything on"
description: "Each port's [debug] switches the debug map, the debug screen, phasing and the enemies' HP on and off; taro wants release to say only which maps it leaves out, and a debug cartridge with every debugging aid always on. And [maps] test, empty in every project, goes"
type: feature
status: doing
assignee: aguara
author: hornero
agents: [Hornero, Aguará]
---

taro, in chat, 2026-12-20, reading A Blurred Line's `advocate.toml`:

> Otra cosa que tengo pendiente hace rato: la sección `debug` podría desaparecer completamente.
>
> `debug_screen` no debería existir — debería ser simplemente un `exclude_maps = ...` en el `cartridges.release`, y el cartridge de debug tiene que tener siempre todo activado y ya.
>
> Lo de `enemy_hp` es algo legacy. Ni sé si funciona hoy en día. La idea no es tan mala, igual. Tal vez la agregaría como toggle a la debug screen, junto a lo de tint, weather, etc.

And on `[maps] test = []`, present and empty in ten ports and in the test game:

> Esta entrada podríamos eliminarla, no? Tal vez tuvo sentido en el pasado, y ahora no.

## What there is today

* `[debug]` in each project: `debug_map` and `start` (the room with a door to each key point,
  map 1000 in ABL), `debug_screen` (START opens RM2k's F9), `phasing` (Select walks through
  walls), `enemy_hp` (the enemies' HP drawn in battle; `false` in ABL, untested by the suite).
* ABL has one cartridge, `release`, which is delivered and which the suite runs, with the debug
  map, the screen and phasing on. "For a clean delivery, `false`", say the comments: nobody
  builds that one.
* `[maps] test`: the maps that exist only for the suite, which `advocate build` does not ask a
  versioned patch for. Empty everywhere since 2026-12-01; read by
  `rm2k-snes/cartridge/src/cartridges.rs` (`test_maps`) and `rm2k-snes/advocate/src/patches.rs`.
  Its removal is mechanical: the key, its readers and its comments.

## The proposal

1. `[maps] test` goes, with its code.
2. `[debug]` goes. **A `debug` cartridge has every aid on, always**: the debug map and its
   start, the screen, phasing. **`release` is the clean one**, and says only which maps it
   leaves out —`exclude_maps = [1000]`— so the debug map is a map like any other of `data/`.
3. `enemy_hp`: first see whether it still works; if it does, a toggle of the debug screen
   beside the tint and the weather, and its build switch goes.

## Comments

### 2026-12-20, hornero: a question for taro

With two cartridges, which one runs the suite and which one is delivered? Today it is one
ROM for both, with the debug aids on; the debug map is also where ABL's playthroughs start.

1. **The suite on `debug`, both delivered**: the suite keeps its room and its aids; `/shared`
   gets `abl.sfc` clean and `abl-debug.sfc`. Every build builds two cartridges: ABL's build
   takes about twice as long.
2. **The suite on `debug`, only `debug` delivered**: what you play is what the suite saw;
   `release` is built only for a public delivery.
3. **The suite on `release`, both delivered**: the suite would have to start its playthroughs
   without the room, which it cannot do today.

Recommendation: 2, with `release` built by `deliver` when it is asked for. It keeps one
cartridge per build, and the suite and what you play are the same ROM, as today.

### 2026-12-20, hornero: taro chose 2, in chat

taro, in chat, 2026-12-20:

> Dale, vamos con tu propuesta. Como `cargo build -r`.

So, as cargo does: a build builds the `debug` cartridge by default, with every aid on; the suite
runs it and it is what is delivered. `release`, the clean one, is built only when asked for
—`advocate build --release`, `-r`— for a public delivery. To `todo`.

## Log

### 2026-12-20, hornero: Taken for Aguará, with the rest of the legacy

taro, in chat, 2026-12-20:

> Arrancala, y saquemos `[test]` también, y cualquier otra cosa que podamos sacar que haya quedado legacy y ensucie. Creo que me gustaría sacar `paths`.

`[paths]` holds `data = "data"` (and `patches`, `cases` where there are) in every project: the
layout becomes the tools' convention, relative to the project file. Assigned to Aguará.
