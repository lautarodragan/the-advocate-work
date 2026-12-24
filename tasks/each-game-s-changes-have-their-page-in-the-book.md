---
name: "Each game's changes have their page in the book"
description: "What each port edits of its game is told in its data/README.md, each in its own way; it goes to a page of the book per game, the same in all, with pictures of the original against the port"
type: docs
status: testing
status-changed: 2026-12-24T20:14:30-03:00
created: 2026-12-24T12:20:44-03:00
author: hornero
assignee: taro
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

### 2026-12-24, Tijereta: Eight pages, from the difference with each game

Every game dumped anew into a scratch copy and compared with the committed
`data/`. The Book of Three, Dooms 2, Sunset Over Imdahl and The Longing Ribbon
have no difference, so no page. The other eight have theirs, with the shape of A
Blurred Line's; the whys left each `data/README.md`, which keeps what someone
editing needs, and the tests and scripts that named it name the book.

Told nowhere before: LISA's `CharSet/Diary.png`, which is no edit. Stale: El
Dorado's "other ten maps with the box" are eight. A Blurred Line's page agrees
with its diff, but for map 32's `ShowPicture`, still there: a draft, and another
for the leftovers in Zounds' and LISA's data.

Checked: `mdbook build`, the relative links and anchors of every page touched,
and that the tests whose text changed are collected. No ROM was built and no
suite run: outside the prose, only a comment of Desert Nightmare's
`advocate.toml` and one test's message change.

Map 57 of Ib is written as it is at ports `a8188311`: if
`order-34-in-a-page-own-route` takes the edit back, its entry goes too.

Branches `tijereta-changes` in the ports and in the docs. Nothing to reinstall.

### 2026-12-24, hornero: Merged; to testing, to be read

ports 1db43194, docs d940bf3. The twelve pictures looked at, and Ib's page read for spoilers. The seven test files whose comments changed were collected and not run: they run with tonight's next merge. Nothing to play: it is read in the book, under each game.
