---
name: "Ib and LISA: The First become ports"
description: "Both surveys built a cartridge as the game comes; taro asked for builds to play, so each becomes a port in the-advocate-ports like the others: its .zip in its directory, its data/ dumped, in the root's build, boot tests and deliveries"
type: feature
status: doing
author: taro
agents: [Hornero, Mulita]
assignee: mulita
links:
  relates: [ib-what-it-takes-to-port, lisa-the-first-what-it-takes-to-port]
---

**Why**: Cardón's survey of Ib and Mulita's survey of LISA: The First
both built a cartridge the first time, with no crutches. They are the
only surveyed games that do. taro asked to play them, and the only way
a game reaches `/shared/builds/` is as a port.

**Where they start**:
- The survey projects are on the ports' branches `cardon-ib` (`d694fdd2`)
  and `mulita-lisa` (`97e4bff8`). Each one has no game and no `data/`.
- The games: `~/juegos/ib.zip` (also `~/scratch/hornero/ib/ibgame107.zip`)
  and `~/juegos/lisa.rar`. The ports keep each game as `<port>.zip` in its
  directory, so LISA's `.rar` has to be repacked as a zip. Extract it
  into an empty directory of its own and run nothing from it.

**Done when**: each one is a port like El Dorado or The Way.
- Its `.zip` sits in its directory, and the `justfile` points `GAME_DIR`
  at it.
- Its `data/` was dumped with `just dump`.
- It is in `tests/games.py` and in the root's `just build`, `just boot`
  and `just deliver`.
- It has a README.
- It has an entry in the book, under `src/ports/<game>/`.
- Its known issues are taken from its survey: what the survey found and
  what is seen.

## Log

### 2026-12-16, Hornero: Taken for Mulita

taro, in chat, when asked whether to add Ib and LISA: The First as ports and deliver their builds:

> Dale
