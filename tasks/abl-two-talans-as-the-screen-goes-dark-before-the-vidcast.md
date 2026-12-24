---
name: "ABL: two Talans as the screen goes dark before the vidcast"
description: "On map 44 the party's Talan appears under the event that is Talan while the screen is still going dark, for the last frames before the Teleport to map 45"
type: bug
game: abl
status: doing
status-changed: 2026-12-24T12:10:11-03:00
created: 2026-12-24T12:10:11-03:00
author: taro
assignee: calandria
agents: [Calandria]
---

Reported by taro on 2026-12-24; it is not new. The frames:
`/shared/bug-reports-etc/abl/talan-appears-early-before-fadeout`.

> el cuadro importante es 204939. en ese aparecen dos Talans a la vez en pantalla. Referencias relevantes: `Map 0044 "Talan Stats", event 0004 "EV0004" at (19, 14)`, `Map 0044 "Talan Stats", event 0001 "Talan" at (10, 7)`, `Map 0040 "Boss Wick's Den", event 0007 "EV0007" at (42, 47)`. Creo que lo que ocurre es que el Talan (héroe) aparece mientras el Talan (NPC) se muestra. No sé si ocurre en el original o no. `Map 0044 "Talan Stats", event 0004 "EV0004" at (19, 14), page 1, line 87: Tint Screen: (R70,G60,B50,S0), 0.4s (Wait)` me hace sospechar que sí — ese tint no oscurece la pantalla completamente... si es así, arreglémoslo en los datos directamente

![frames 204938 and 204939, brightened: one Talan, then two](images/abl-two-talans-as-the-screen-goes-dark-before-the-vidcast/204938-and-204939.png)

Lines 88 to 90 of the page, right after the tint: DummyHero leaves the party,
Talan joins it, and the Teleport to map 45, whose fade-out is where he is
seen.
