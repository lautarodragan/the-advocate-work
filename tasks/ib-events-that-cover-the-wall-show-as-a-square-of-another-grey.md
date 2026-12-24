---
name: "Ib: events that cover the wall show as a square of another grey"
description: "On map 4, 2F Above Entrance, nine events cover a drawing of the map with the plain wall's tile; as objects they lose colours, and a square of 48x48 is seen"
type: bug
game: ib
status: testing
status-changed: 2026-12-24T16:25:24-03:00
created: 2026-12-24T13:57:33-03:00
author: taro
assignee: taro
agents: [Hornero]
---

Reported by taro on 2026-12-24; it is not new. The captures:
`/shared/bug-reports-etc/ib`.

> Referencia: `Map 0004 "2F Above Entrance", event 0051 "EV0051" at (19, 24)` (este y sus 8 vecinos).
>
> _Creo_ que el problema es que el juego tiene un gráfico de rotura en la pared normalmente, y lo tapa con 9 eventos que usan el gráfico de pared "normal" para poder switchear entre pared normal y rota.
>
> En el port, mostramos esos eventos en la capa de objetos (lo cual tiene sentido), y deben estar perdiendo colores.
>
> La solución más simple que se me ocurre es poder hornear estos eventos. _Creo_ que ya manejamos estos casos, pero para switches, y estos eventos usan una variable, `0066: GalleryStrangeness >= 1`. La segunda página de los 9 eventos no tiene gráfico, mostrando la pared como está diseñada en la capa 1 de RM — con la rotura. En el port, podríamos tener dos versiones de esos tiles en BG1, directamente.

![the room today, and with its still events drawn into the background](images/ib-events-that-cover-the-wall-show-as-a-square-of-another-grey/before-and-after.png)

The tools already do what taro describes: `[graphics] baked_events` draws a
still event into BG1, one block per page, and the console writes the cell
again when the page changes, whatever the page asks for. A Blurred Line,
Zounds and Vampires Dawn have it on; Ib never had.

## Log

### 2026-12-24, hornero: Tried: the key turned on for the whole game

Built with the-advocate `157bbe02` and the ports `9baa8277`. The nine events
go in, and nineteen more of the map: the square is gone, and the picture on
the same wall has its green back. With variable 66 put to 1 the nine cells
show the map's own drawing, and put back to 0 the screen is the same as
before, pixel by pixel. In the whole game, 793 events of 89 maps.

### 2026-12-24, hornero: On, for the whole game

Ports `d48f8f29`. Ib's tests, 209 passed and one golden moved, looked at: eighteen pixels of a sign, closer to its own greys. Graphics in lent colours, 374 to 244, and more on no map.

### 2026-12-24, hornero: The rain, counted right

The commit says the rain is no longer a step off on eight maps: they are seven, 1, 4, 27, 33, 53, 64 and 103. The three where it is now are 30, 42 and 142.

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 2ee542dd, the ports 29488b18.
