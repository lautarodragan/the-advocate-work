---
name: "Vampires Dawn: Grab's scene does not run on the second visit"
description: "Map 61, event 1's second autostart page (switch 78 \"Asgar trans\" on) does not run when the party comes back with Asgar and Valnar: the player walks free and cannot leave"
type: bug
status: doing
assignee: cardon
author: hornero
agents: [Cardón]
---

taro, on 2026-12-13:

> Map 0061 "Grab", event 0001 "EV0001" at (7, 6)
>
> La segunda página de este evento no parece disparar al entrar a este mapa por segunda vez, con Asgar y Valnar en la party. `0078: Asgar trans` está `ON`.
>
> Lo que ocurre: tengo el control de Asgar. Puedo caminar libremente. Pero no se puede salir de ese mapa caminando — el evento tiene que ejecutar la escena y terminar en un Teleport.
>
> Tal vez estamos droppeando esa página porque no tenemos implementado alguno de los comandos que usa? ChangeEquipment?

What was seen in `data/maps/Map0061.json`: event 1 has two `auto_start`
pages, page 1 with no condition and page 2 on switch 78. Page 2 uses
`ChangeEquipment`, `ChangeSystemGraphics`, `ConditionalBranch`,
`FlashSprite`, `ShowBattleAnimation`, `PlayBGM`, `PlaySound`, `TintScreen`,
`Teleport` among others. The converter's log for `release` says "map 61:
10 automatic event page(s), 9 runnable" (`has_code` in `convert.rs`):
which page is the one without code, and why, is the first thing to know.
Also in the log: `bladrunr` is uploaded on its `PlayBGM` with a pause, and
`Flash3` and `Cold5` do not play there.

What to do: reproduce (the debug screen sets switch 78 and the party; or
the state taro describes), find why page 2 does not run, fix it toward
what RM2k does, and a test that holds it —in the test game if it is the
engine's, with its next free map—.

## Log

### 2026-12-13, Hornero: opened and taken for Cardón

Taken for Cardón, from the-advocate a6656ba8, ports d02e28a2; test-game Map0088 is his if needed.
