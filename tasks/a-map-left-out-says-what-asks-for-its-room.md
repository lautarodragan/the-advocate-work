---
name: "A map left out says what asks for its room, and what can be done"
description: "Today the build gives a map's tile totals and no more. It should name the events and sheets that take the room, the pages that kept an event from being painted, and the ways out, so that a person or an AI with only the build's output can fix it"
type: feature
status: queued
status-changed: 2026-12-25T18:32:44-03:00
created: 2026-12-25T18:32:44-03:00
author: hornero
assignee: hornero
---

taro, 2026-12-25, in chat, on Unterwegs in Düsterburg's maps that do not fit the VRAM:

> Una de las cosas más importantes es que `advocate` tire warnings para los casos, con la mayor cantidad de información posible, así, si no puede ofrecer un arreglo, que una IA pueda arreglarlo sin mucho drama. Si alguien pide "usá The Advocate (link al repo) para convertir este juego de rpg maker (ruta al .zip local)" y falla, la IA leerá el output del comando y podrá ofrecer soluciones, alternativas, etc.

**Today** a `map-left-out` says which limit was passed, and the tiles of each kind at most. That the ring of map 298 asks for a
scoreboard of faces, and that the town's trees are not painted because they have a page for the night, had to be found by reading `data/`.

**Done** is that, for a map left out, `advocate build` and `degradations.json` say:

* what was tried, and how much each layout lacked, of what;
* what asks for the room, the largest first: the sheet, its events, the tiles;
* for the events that only draw, why they were not painted into the map —a second page under switch N, a move of its own, a
  drawing that sticks out of its cell—, counted by reason;
* the ways out that apply, each with where it is explained: a key of the `.toml`, an edit of `data/`, `excluded`.

On the terminal a few lines a map, with the whole in the file and its path said. No game is named in the tools.

**How it is judged**: someone who knows nothing of the port, given only the build's output and the book, says for maps 298, 312 and 178
what is in the way and what they would do. The other warnings are not in this task: what this one teaches goes to them later.
