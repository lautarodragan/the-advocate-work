---
name: "Of several pictures under one number the map keeps one, and loses the rest"
description: "The rule that draws still pictures into the map keeps the one shown most under each number; the others, and a scene's, have their commands accepted without being done, and the build does not say so"
type: bug
status: doing
assignee: tijereta
author: taro
agents: [Hornero, Tijereta]
links:
  found-in: [desert-nightmare-the-shadow-at-the-warehouse-window-does-not-walk]
  relates: [desert-nightmare-the-locks-pictures-are-drawn-into-their-rooms]
---

taro, 2026-12-18, in chat:

> Me parece buena idea decidir mostrarlas como sprites si son chicas, pero por lo que analizaste, hay un bug en el análisis estático que tenemos que arreglar, de una u otra. El algoritmo tiene que poder entender si hay varios ShowPicture's haciendo referencia al mismo número de imagen con distintos parámetros — si cambia el x, y, opacidad, o nombre de archivo, entonces no podemos hornearlo; al menos no en un solo lugar. tendríamos que pre-hornear distintas versiones si no hay movimiento, lo cual tiene cierta complejidad pero no es una locura (la sombra quieta en el medio de la ventana podríamos hornearla para mostrarla y esconderla, usando el nombre de archivo además del número de picture como clave, o lo que haga falta)

**What happens**, in `decide` of `rm2k-snes/convert/src/map_pictures.rs`: of the
shows of a number on a map, told apart by name and corner, the one shown most is
drawn into the map. The rest are lost, and so are the ones their page erases,
which are a scene's and are not drawn at all. Only two cases are spared:
drawings of one place that differ in a part (`Parts`), and what a `ChangePBG`
brings with it.

**How many**, counting for each map the numbers shown with the map and whether
every show has the same name, place and transparency, over the two ports that
set `map_pictures`:

| port | one way | several ways | maps with several |
|---|--:|--:|--:|
| Desert Nightmare | 171 | 10 | 7 |
| Sunset Over Imdahl | 84 | 50 | 19 |

Not told apart yet: the ones never seen together, one per branch or per state
of the game, and the ones a page swaps before the player's eyes.

**And nothing says it**: none of Lagerhaus' three pictures is in the build's
`degradations.json`.

## What to do

1. **The analysis**: a number whose shows change name, place or transparency is
   not one still picture. Each show is known by its number, name and parameters.
2. **Each one goes the best way it can**, in this order:
   * small ones, as objects, where the map has room;
   * ones that stay still and are too big for that, in versions drawn into the
     map beforehand, shown and hidden by their commands: only the cells that
     differ. **To research first**: tiles, the cells' upload in a vblank, and
     what exists already for `ChangePBG`;
   * and what fits neither way stays as today, one drawn. A light over a whole
     room that changes with a door, as this same scene's `Lichteffekt_Lager1_1`
     to `_2`, may be one: losing it altogether would be worse than keeping one.
3. **What is lost is listed** in `degradations.json`, with its map and why.

## Log
