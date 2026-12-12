---
name: "The ports edit data/ instead of patching it"
description: "taro's direction, 2026-12-12: a change to a game's maps or events is made in data/, Ditto's output, tracked and diffed by git, instead of a patch beside it; reverting is importing again and reading the diff"
type: tooling
status: doing
author: hornero
assignee: cardon
agents: [Cardón]
links:
  relates: [el-dorado-the-timer-s-box-is-painted-on-the-map]
  blocks: [el-dorado-the-timer-s-box-is-painted-on-the-map]
---

taro's, 2026-12-12, in the chat, about
[`el-dorado-the-timer-s-box-is-painted-on-the-map`](el-dorado-the-timer-s-box-is-painted-on-the-map.md):

> creo que ahora le inclino por mi versión original para esto, y abandonar los parches como tales: editar directamente el output de ditto.
>
> git trackea esos cambios, y tanto los .tiles como los .json son fácilmente diffeables.
>
> si queremos revertir algo, podemos correr el import nuevamente, pisar los archivos, y ver el git diff.

**What there is today** (the ports `47ca6663`): `data/` is derived —`just
dump` (`advocate import`) redoes it whole, and its diff has to come out
empty if the game did not change— and the converter reads it. Beside it,
`patches/`:

* `manual/`, what a person decided: maps (ABL, Desert Nightmare), common
  events (Desert Nightmare, Frozen World), and files of RM2k's own folders
  replaced by name —`ChipSet/` (ABL), `System/` (Desert Nightmare),
  `Picture/` (Frozen World)—. Images are not in `data/`: the build reads
  them from the `.zip`.
* `auto/`, ABL's only, what the converter decided and writes back with
  `--write-patches`: merged colours, animation sizes, battlers' colours,
  windows, maps.

**What changes with taro's direction**: a map or a common event is edited
in `data/` and committed; `data/`'s diff against a fresh import *is* what
the port changed. `just dump` stays the way back, and after it the diff
shows the port's edits, to be kept or let go hunk by hunk. AGENTS.md's
"a change to a game goes through its patches" and `game.just`'s "its
diff has to come out empty" change with it.

## Comments

### 2026-12-12, Hornero: a question for taro

How far does it go?

1. **Maps and events only**: `manual/maps/` and `manual/commonevents/` go
   into `data/` and disappear; the replaced images (`ChipSet/`,
   `System/`, `Picture/`) stay in `patches/manual/`, since `data/` has no
   images; `auto/` stays, since a tool writes it and mixing it into
   `data/` is what the folder's rule forbids (someone regenerates without
   looking).
2. **1, and the images too**: `advocate import` also brings the game's
   images into `data/` —each port's repo grows by its pictures, ChipSets
   and so on, megabytes to tens of them—, the port's images are edited
   there, and `patches/manual/` disappears. `auto/` stays.
3. **Everything, `auto/` too**: what the converter decides is written into
   `data/`. Not recommended: a tool's output and a person's edits in the
   same files, which is the thing `patches/`'s README was built to avoid.

Recommendation: 1 now —it covers El Dorado's maps and every edit we have
made by hand to maps and events— and 2 when an image edit asks for it.

### 2026-12-12, taro: an answer: (2)

> Vamos con 2. Era mi idea original para todo.
>
> Simplifica el sistema en general. Soportar transformaciones simples en el .toml no es mala idea, pero es otra cosa más para aprender, y dificulta el mapa mental porque no podés ver cómo quedaría en el juego solo viendo las imágenes y, tal vez, leyendo los parámetros del ShowPicture o lo que sea — te agrega una tercera cosa para tener en cuenta, el toml.

### 2026-12-12, Hornero: Option 2

Option 2, then: `advocate import` brings the game's images into `data/` too, the port's edits to maps, events and images are made there and committed, and `patches/manual/` goes away —its maps, common events, ChipSets, System and Pictures folded into `data/`, each port's diff against a fresh import being what the port changed—. `auto/` stays, written by the converter. And no transformations in a project's `.toml` in its place: what the game shows is read from `data/` alone (taro's, above). To `todo`; El Dorado's timer box waits for it.

## Log

### 2026-12-12, Hornero: opened from taro's direction

The question is how far it reaches.

### 2026-12-12, Hornero: to todo: taro chose (2)

See the comments.

### 2026-12-12, Hornero: taken for Cardón

taro, in the chat:

> Dale, lanzalo. Creo que en ABL es donde más se va a notar — tenemos varias cosas custom, no?

Launched Cardón, from the-advocate `64dbc302`, the ports `47ca6663`, the book `3454d57`.
