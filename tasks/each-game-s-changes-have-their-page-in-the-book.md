---
name: "Each game's changes have their page in the book"
description: "What each port edits of its game is told in its data/README.md, each in its own way; it goes to a page of the book per game, the same in all, with pictures of the original against the port"
type: docs
status: doing
status-changed: 2026-12-24T20:03:49-03:00
created: 2026-12-24T12:20:44-03:00
author: hornero
assignee: tijereta
agents: [Tijereta]
---

taro's, 2026-12-24, on where the list of what a port changes should live:

> prefiero consistencia y evitar enlaces entre el libro y docs lo más posible, porque pueden cambiar archivos y quedar viejos los links.
>
> creo que conviene que cada juego tenga su entrada en el libro, que nos da un poco más de libertad en formato, y podemos poner imágenes de original vs port

* `src/ports/<game>/changes.md` in the-advocate-docs, one per game that
  edits anything, and in `SUMMARY.md` under the game. One entry per change:
  where in the game, what it was, what it is now and why, with a picture of
  each side when it is something seen.
* The entries come from the real difference, `just dump` against the
  committed `data/`, and not only from what the READMEs say.
* The whys leave each `data/README.md`, so they are written once. Files of
  the other repos are named, not linked.
* Ib's says nothing of its story, and its pictures show none of it: taro has
  not finished it.

A Blurred Line's comes first, as the model, with
[`abl-two-talans-as-the-screen-goes-dark-before-the-vidcast`](abl-two-talans-as-the-screen-goes-dark-before-the-vidcast.md).

## Log

### 2026-12-24, hornero: What it waits for: A Blurred Line's page

Calandria writes it now; the other games' follow its shape.
