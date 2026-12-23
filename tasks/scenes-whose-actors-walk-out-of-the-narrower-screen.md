---
name: "Scenes whose actors walk out of the narrower screen"
description: "RM2k shows 20x15 tiles and the console 16x14, so a scene staged at the edge of RM2k's view plays partly off the console's screen: the agency's hover-trams in ABL, GangMember1 in Lashe City at (34, 35), the director talking to Kersh. Is there a rule that moves the camera for them, or does each need a hand-made patch?"
type: research
status: todo
status-changed: 2026-12-07T00:01:32-03:00
created: 2026-12-06T23:56:21-03:00
author: taro
agents: [Hornero]
links:
  relates: [desert-nightmare-the-warehouse-silhouette-lands-beside-the-skylight]
---

taro, on 2026-12-06, in the chat:

> algunas escenas dependen de movimientos de NPCs / eventos que, en la
> versión de SNES, quedan fuera de pantalla. Por ejemplo, en ABL: uno de
> los hover-trams de la agencia, GangMember1 en Lashe City - 34,35, creo
> que el director hablando con Kersh en alguna escena... nada terrible,
> tampoco. Lo único que se me ocurrió es aplicar parches manuales, y/o
> repensar cómo se mueve la cámara cuando eventos la mueven, teniendo en
> cuenta la diferencia de resolución y qué buscaba mostrar ese movimiento
> de cámara. Pero no sé si se puede "solucionar" universalmente sin input
> manual para cada caso.

RPG_RT's view is 20x15 tiles around the hero; the console's, 16x14. What
an author staged in the two columns on each side, or the row at the
bottom, is off the console's screen unless the camera moves.

## Comments

### 2026-12-06, Hornero: a question for taro

What is known: no rule can know what a scene "means to show", but the
runtime does know two things while a scene plays: which events are moving
by a route the scene gave them (`SetMoveRoute`), and whether the hero is
held (a message, a wait for the routes). That is the material for a rule
that needs no input per case.

Options:

1. **A scene camera in the runtime.** While the hero is held and an event
   moved by the scene is inside RPG_RT's 20x15 view but outside ours, the
   camera slides —smoothly, within the map's edges— the least that brings
   it in, and back when the scene lets go. Two actors that do not fit
   together: the one moving wins. `ScrollMap` the author wrote keeps its
   meaning, measured from where our camera is. For every game, off-able
   per project; what it does not catch, a patch.
2. **Patches only**, scene by scene, in each game's `patches/`: exact, but
   one per case, and finding the cases is playing.
3. **Leave it**, as a known issue of each port.

Recommended: **1, first as a measurement**: an agent finds the cases
mechanically —scenes in which a moved event leaves our view while staying
in RPG_RT's, in the eight games— and tries the rule on them, with
captures before and after (the three ABL cases above first). The count
says whether a rule pays or patches suffice.

### 2026-12-07, taro: option 1, as a measurement

> hmm dale. creo que algunas cosas sí se podrían resolver estáticamente, y
> me interesa la medición. vale la pena dejarlo como tarea.

### 2026-12-07, Hornero: noted

Noted: it stays in todo as a measurement, statically where it can be. Nobody is on it yet.

## Log

### 2026-12-06, Hornero: opened as a draft

From taro's words in the chat; the question above is theirs to answer.

### 2026-12-07, Hornero: to todo

At taro's answer: option 1, first as the measurement. They add that some
cases could be solved statically, at conversion; the measurement should
say, for each case it finds, whether the converter alone could have
placed the camera (positions and routes known from the event's commands)
or only the runtime can.
