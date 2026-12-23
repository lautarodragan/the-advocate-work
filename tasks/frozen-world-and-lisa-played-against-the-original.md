---
name: "The Frozen World and LISA the First, played against the original"
description: "Both cartridges walked by the games' own path beside the original, and what their builds leave out sorted by whether it keeps the player from going on: whether either is complete"
type: test
status: doing
author: taro
assignee: chaja
agents: [Chajá]
game: [frozen-world, lisa-the-first]
links:
  found: [lisa-the-first-the-marty-tape-has-no-way-out-without-shift, event-touch-does-not-fire-while-the-hero-is-in-a-step, own-route-walkers-keep-their-slot-out-of-sight]
---

taro thinks The Frozen World may be complete already. What is asked: say whether it is, and LISA the First too,
with what was run to say it: the path walked, the fights fought, the endings reached, and what each build's
`degradations.json` still gives up.

## Log

### 2026-12-22, hornero: Opened at taro's request

taro's, on 2026-12-22, going to sleep:

> Apuntaría a que Ib sea completamente jugable. Me enfocaría en las tareas más simples primero, sobre todo las que no requieren input mío.
>
> Pueden comparar el build de The Advocate contra el original en Wine o EasyRPG Player, "jugarlo", ver dónde probablemente se traba, qué páginas o mapas no entran, etc?

### 2026-12-23, Chajá: The Frozen World played from New Game to its credits, on the cartridge and on EasyRPG

The same script of steps plays both: the cartridge of the-advocate
`94e742b0` and ports `55fbfaae` in snes9x, through the ports' `Session`,
and EasyRPG Player's code built here as a libretro core with a small probe
that reads its switches, variables and positions. It walks with the pad, by
the maps' own doors, with no teleport anywhere, and it kills what it runs
into. One thing is given: hit points and attack, raised at the start of
each part, because the script does not stop to level up; and the two
stamina points a party of that level has, from the Wizard's tower on.

The cartridge gets to the credits and back to the title. At each of some
eighty milestones both agree on the map, the song, the party and every
switch, except those of the wandering monsters each one happened to meet.
Losing was seen too, without wanting to: the last boss killed Lutine, and
the Game Over screen and the way back to the title work.
