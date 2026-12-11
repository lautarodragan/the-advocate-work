---
name: "A build does not say which it is"
description: "The ROM carries the two commits it was built from —the-advocate's and the port's—, copies them to WRAM at boot so every savestate has them, writes them in each save's header so an .srm says which build wrote it, and the debug screen shows them"
type: feature
status: doing
author: hornero
assignee: carpintero
agents: [Carpintero]
---

taro's, 2026-12-11, in the chat:

> Cuando estaba probando builds distintos de Vampires Dawn, varias veces
> dudé si estaba probando el correcto, y en algunos casos saqué
> screenshots nuevamente para no arriesgarme a mandarte info incorrecta.
>
> Creo que aún así te debo haber pasado info incorrecta en alguna ocasión.
>
> Eso podríamos resolverlo teniendo una versión del juego que exista en
> runtime y la muestre el debug menu. Y, de paso, al existir en RAM,
> podría quedar en los srm y los savestates de los emus.

Today the two commits a build comes from are only in the `README.md`
that `just deliver` leaves beside it, which says nothing about the ROM an
emulator actually has open, nor about the `.srm` or the savestate taro
sends with a report.

## What to do

* **The build's id**: the-advocate's commit and the port's, short, with a
  mark when either tree had uncommitted changes in what goes into the ROM.
  **No date or anything else that changes between two builds of the same
  commits**: the ROMs have to stay byte for byte equal (`NO_CACHE=1`, the
  cache's key). The tools know no game and run no `git` of a port: the
  id comes in through a flag or a project key that the port's `justfile`
  fills, as `GAME_DIR` does; with none, a fixed placeholder.
* **In the ROM**, as a constant, **and copied to WRAM at boot**, in a
  `FARBSS` variable, so every emulator's savestate carries it.
* **In each save's header**, beside its length and signature
  (`save-carries-its-version`): the id of the build that wrote it. A save
  from another build still loads if its format matches; the id is to read,
  not to refuse.
* **The debug screen shows it**: the ROM's, and the loaded save's when it
  differs.
* **A tool reads it back** from a `.sfc`, an `.srm` or a savestate —a
  subcommand of `advocate`, or the harness—, so a report is matched to its
  commits without asking.

## What to watch for

* **Goldens**: the test game's debug-screen goldens would change on every
  commit. Its cartridges get the fixed placeholder, and one test checks
  that a given id lands in the ROM, WRAM, the save and the screen.
* The id's bytes in a save's header change the save format: old saves stop
  loading, which is fine (saves are never a problem to break).

## Log

### 2026-12-11, Hornero: opened from taro's idea

taro proposed it in the chat; written as todo, not launched.

### 2026-12-11, Hornero: taken for Carpintero

taro, in the chat:

> Dale! Vamos ahora. Puede que pague su costo rápidamente.

Launched Carpintero, from the-advocate 8efe7300, the ports 5dabb80b, the book d33b64e.
