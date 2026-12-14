---
name: "The debug screen lets the game save anywhere"
description: "A toggle on the debug screen that opens saving at any place and moment, as if the game allowed it, so taro can hand over a .srm from right before a bug even where the game forbids saving"
type: feature
status: doing
author: hornero
agents: [Hornero, Hurón]
assignee: huron
links:
  relates: [the-debug-screen-shows-the-hero-s-position]
---

Asked by taro on 2026-12-13, after handing over a save from a save stone
for
[`vampires-dawn-the-morning-scene-in-valnar-s-room-does-not-start`](vampires-dawn-the-morning-scene-in-valnar-s-room-does-not-start.md):

> Otra idea para el debug menu: un toggle que permita activar save en
> cualquier lugar y momento, así en casos así te puedo pasar un .srm
> aunque el juego no permita guardar.

Bug reports go with a `.srm` from before the bug, not savestates, and
many games save only at save points or forbid it in scenes. What is
needed: a switch on the debug screen that overrides the game's "saving
forbidden" (RM2k's `ChangeSaveAccess`), and a way to reach the save
screen from wherever the hero stands, even inside an event if that can
be done safely. Measure what "any moment" can mean: a save in the middle
of a running event has to load back into the same event.

Like the rest of the debug screen, it yields ROM room to the game.

## Comments

### 2026-12-13, taro: the shape

> Ah, lo que yo tenía en mente es simplemente un toggle del save, pero seguir teniendo que usar el save normal, desde el menú.
>
> Es mucho más simple, pero, ahora que lo pienso, no sirve para juegos con menú custom, así que tu idea está mejor.
>
> Yo evitaría preocuparme por casos complejos y artificiales, aunque el rpg maker ya permite guardar en medio de un evento, y de hecho tuvimos que resolverlo para Vampires Dawn, así que tal vez no sea tan problemático.

### 2026-12-13, Hornero: noted

Taken as: the debug screen opens the save screen itself, so it works with custom menus, and also lifts the save ban. Saving inside an event reuses what Vampires Dawn already needed (RM2k's OpenSaveMenu from an event); no special effort goes into contrived cases.

### 2026-12-13, taro: what not to spend on

> Para aclarar a qué me refiero con no invertir esfuerzo en casos rebuscados: no me preocupa que un feature del debug menu pueda romper el juego. No quiero que ocurra por bug, pero si garantizar que el debug menu nunca te pueda dejar en un estado inválido cuesta complejidad o código de runtime que compite con cosas del release build, entonces no lo vale. Si yo o alguien guarda en un momento que normalmente sería imposible, entonces yo ya espero estar tomando ese riesgo.

### 2026-12-13, Hornero: noted

So: no guards against a save the game would not allow leaving an invalid state. Correct when it works, no extra runtime or complexity to make every moment safe; whoever uses it takes the risk. A bug in what it does is still a bug.

## Log

### 2026-12-13, hornero: Queued

Waits for Hurón's `the-debug-screen-shows-the-hero-s-position`, which
touches the same screen.

### 2026-12-13, Hornero: Taken by Hurón

Hurón's hero-position merge landed (the-advocate dc713653), so the screen is free. Launched Hurón from the-advocate dc713653 and ports 7d717e32.
