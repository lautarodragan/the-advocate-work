---
name: "The Hover-Tram scene, played by its script"
description: "A golden of the warehouse's scene in ABL as the game plays it —the agents and trams arriving outside Sector 27's warehouse, then the terrace under the Hover-Tram— reached from the debug map: from the back alleys' door through the Rat Tracks if it is cheap, or from a new door after the Rat Tracks"
type: test
game: abl
status: doing
assignee: mulita
agents: [mulita]
author: taro
links:
  relates: [the-b-twins-pictures-panoramas-and-talk, hover-tram-on-the-terrace, abl-the-back-alleys-and-the-rat-tracks-played-with-a-strategy]
  found: [a-shield-equipped-by-an-event-does-not-compile]
---

taro, on 2026-12-01, after ABL's `test_hover_tram.py` came back (it puts
the hero under the tram and beside it, with no cinematic):

> Me gustaría agregar una golden de esa escena, pero jugada con su script.
> Se me ocurre, si queremos minimizar el estado armado por el juego, como ya
> tenemos el mapa de debug, podemos aprovechar eso. Tenemos una puerta que
> te deja justo después de que le disparan al director, en los back alleys.
> Si pasar por todo rat tracks y back alleys suma mucho tiempo de ejecución,
> podemos agregar una nueva que te deje después de los rat tracks, que
> permitiría probar toda esta escena (la llegada de los agentes y trams
> fuera del depósito, y luego en la terraza).

The maps on the way, from ABL's `data/maps.json`: 20 Sector 30 Back
Alleys, 21/22/25/26/27 the Rat Tracks, 28 Sector 27 Back Alleys, 32
Sector 27 Warehouse. The debug map's back alleys door is
`test_the_back_alleys_door` in `tests/abl/test_debug_map.py`.

## Log
