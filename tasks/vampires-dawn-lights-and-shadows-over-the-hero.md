---
name: "Vampires Dawn: lights and shadows drawn opaque, over the hero"
description: "Decorative events that RPG_RT draws translucent —the torches' glow, the houses' shadows, and more— come out opaque in the port, and over the hero where they should not"
type: bug
game: vampires-dawn
status: doing
assignee: Cardón
author: hornero
agents: [Hornero, Cardón]
---

taro, on 2026-12-03, with a folder of captures,
`/shared/bug-reports-etc/vampires-dawn/wrong-layer-or-priority/`:

> un montón de capturas del emulador de distintos casos en los que algo
> se ve sobre el héroe pero no debería. muchos parecen ser eventos
> decorativos que tienen la transparencia activada en el original, y no
> la respetamos (luces, sombras).

The captures for this one: `light-1..3` against `light-rpg-rt-1..2`
(RPG_RT under Wine), `house-shadow-1..9`, `weird-shadow-maybe-1..5`,
`door-a-1..7`, `barrels_1..3`, `flying-bat-doors-1..6`, and the
torches of Gang links 2 (map 43, `/shared/bug-reports-etc/vampires-dawn/Gang links 2 - EV0008 EV0009 - *.png`).
Some of these may be another cause; sort them when looking.

A lead, not checked: Vampires Dawn does not set `[graphics]
decorative_events`, which is off when missing
(`rm2k-snes/convert/src/game.rs`), so its decorative events stay
objects and their translucency is not baked as the book's "Translucent
events end up opaque" and "Baked decorative events" describe. Turning it
on is the game's choice, and changes what is seen: taro's.

Not reproduced by Hornero: from taro's captures.

## Log

### 2026-12-04, Hornero: opened as a draft

From taro's captures; which events, and on which maps, is the first
thing to find.

### 2026-12-04, Hornero: to `todo`

At taro's request. First, taro tries `decorative_events = true` in the
game's `advocate.toml` by hand; map 28, Asgars Schloss, is one of the
maps with opaque shadows over the hero.
