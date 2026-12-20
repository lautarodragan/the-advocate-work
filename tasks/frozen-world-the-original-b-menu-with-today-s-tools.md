---
name: "The Frozen World: the original B menu with today's tools"
description: "Since 2026-10-19 the B menu is a ShowChoice because the original's pictures did not fit on 22 maps; with today's tools, does the original menu fit, how many colours does it lose, and could its pictures go centred and unscaled instead of the port's redrawn ones"
type: research
status: doing
assignee: calandria
author: hornero
agents: [Calandria]
game: frozen-world
links:
  relates: [frozen-world-the-b-menu-is-blind-on-the-maps-without-room]
---

taro, in chat, 2026-12-20:

> En el caso de The Frozen World tenemos `console_pictures`. Si hoy usamos el menú original del juego y no el ShowChoice que implementamos como quick-fix, sigue fallando / perdiendo demasiados colores? Y noté que el comentario dice que van escaladas las imágenes — por qué? Estas podrían ir centradas, sin escalar.

What there is: common event 15 is a `ShowChoice` in the port's `data/` (its `data/README.md`,
"Common event 15"); `[graphics] console_pictures` names the port's own three redrawn pictures,
`MenuEquipPlates`, `MenuItemManage` and `MenuPartyStats`, shown at their size and not scaled,
and not shown at all since the menu became a choice. The comment says the original's pictures,
scaled to four fifths, lost their text's strokes.
