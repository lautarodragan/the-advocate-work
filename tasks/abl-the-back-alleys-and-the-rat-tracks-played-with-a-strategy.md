---
name: "ABL: the back alleys and the Rat Tracks, played with a strategy"
description: "A test that plays ABL from the debug map's back alleys door to Sector 27 as a player does —chests, the best equipment, fights, the bum inn when HP runs low— with input that reacts to what happens, and asserts the game's numbers (that it arrives, in how many fights, at what level, how many inn visits) rather than pixels"
type: test
game: abl
status: todo
status-changed: 2026-12-01T14:25:07-03:00
created: 2026-12-01T14:25:07-03:00
assignee: hornero
agents: []
author: taro
links:
  relates: [the-hover-tram-scene-played-by-its-script]
---

taro, on 2026-12-01, on how they play it:

> al jugarlo normalmente, en los back alleys hay que levelaupear un poco.
> Lo que suelo hacer es caminar hacia la izquierda para agarrar el primer
> cofre, luego volver al bum-inn y recuperar HP. Luego caminar hacia abajo.
> Dependiendo de qué suerte tenga, tal vez tenga que volver al inn. Algunos
> oponentes son muy fuertes.
>
> Y siempre equipar el mejor equipo que tengo a mano. Hay varios cofres
> relevantes en los back alleys.
>
> No está demás que parte de la prueba mida la necesidad de equiparse
> cosas, subir de nivel, etc. La hace mucho más completa.

And on how:

> No lo haría con un guión fijo. El input tendría que reaccionar a lo que
> ocurre.

> hay algunos monstruos en el sector de los back alleys luego de los rat
> tracks, creo, lo cual puede hacer imposible una receta que simplemente
> aprete botones.

Agreed with Hornero the same day: it is a test of its own, apart from the
Hover-Tram scene's goldens
([`the-hover-tram-scene-played-by-its-script`](the-hover-tram-scene-played-by-its-script.md)),
so a red in one says which one broke.

What is asked:

* start from the debug map's back alleys door (right after the director is
  shot, map 20) and reach Sector 27's warehouse (32) through the Rat Tracks
  (21, 22, 25, 26, 27) and Sector 27's back alleys (28);
* a strategy, not a list of presses: open the chests on the way, equip the
  best at hand, fight what comes, go back to the bum inn when HP is low,
  and react to whatever starts —a battle, a message, a choice—;
* assert what the game says —that it arrives, how many fights, the level
  and the gold on arrival, how many inn visits— with bounds that would
  catch a broken damage or experience formula, and no goldens;
* mark it slow if it is, so it does not weigh on every run; its suite time
  is measured in the scene task's log first.

## Log

### 2026-12-01, Hornero: opened

From taro's words above, after the scene's test took the door after the
Rat Tracks instead.
