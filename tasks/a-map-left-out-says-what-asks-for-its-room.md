---
name: "A map left out says what asks for its room, and what can be done"
description: "Today the build gives a map's tile totals and no more. It should name the events and sheets that take the room, the pages that kept an event from being painted, and the ways out, so that a person or an AI with only the build's output can fix it"
type: feature
status: doing
status-changed: 2026-12-25T21:00:08-03:00
created: 2026-12-25T18:32:44-03:00
author: hornero
assignee: mulita
agents: [Mulita]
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

## Log

### 2026-12-25, hornero: The shape taro gave it

taro, in chat:

> Me encanta. Es como una lista de estrategias que, o se probaron y fallaron, o ni se probaron, por X razón.
>
> Map1234: failed to convert. 
> Stast:
> - 56 total events
> - 15 decorative events
> - 200x300 size
> - snes mode 3
> - has panorama 
> - etc
>
> Problem:
> - too many events
> - no vram
> - etc
>
> Strategies Tried:
> - x: failed because Y
>
> Strategies the map did not qualify for:
> - baked events (because x)

So each map's entry has those four parts: **stats, problem, strategies tried** with why each failed and by how much, and **strategies it did not qualify for**,
with why. The ways out go last. The same four are the fields in `degradations.json`. For the second list to be complete, each strategy the
converter has should answer for itself, "tried" or "does not apply, because", rather than a text written by hand apart, which would go stale when a strategy is added.

### 2026-12-25, hornero: The original's map, a command away

Each map's report can end with how to see it in the original, with EasyRPG Player as it comes:
`easyrpg-player --project-path <game> --new-game --start-map-id <map> --start-position <x> <y>`. To drive it from a script, setting switches and
keeping pictures, there is the `probe` branch of taro's fork, https://github.com/lautarodragan/EasyRPGPlayer/tree/probe, in `builds/libretro/probe/`.

### 2026-12-25, hornero: Events named as taro's editor names them

taro's fork of the EasyRPG editor copies references as text, and it is what they paste when they report a bug:
`Map 0028 "Asgars Schloss", event 0012 "Guard" at (14, 7)`, and `Common event 0002 "Skelette beleben"`
(`src/ui/event/event_text.cpp` of https://github.com/lautarodragan/EasyRPGEditor). The report names maps and events the same way, so that
one can be looked up in the other.

### 2026-12-25, Mulita: how it is made, and what it found on the way

**The design.** Every conversion of a map goes through one function, `convert_with` in Wally's `map.rs`. It now writes down in a journal the strategies it was asked
with, what the map took and the layouts it could have got; the strategies that take events out of the sprites say who they took and why not the rest; and
the conditions that skip a strategy say why. A map that does not fit gets a report out of that, `left-out.json` in Wally's answer, so it goes through the cache like
the rest. The converter puts it in `degradations.json` under `maps_left_out`, in its log as text, and `advocate build` ends with a few lines a map.

**Complete by construction** in two ways: `strategies_of` takes `MapRequest` apart field by field, so a new field does not compile until somebody says there whether it is a
strategy; and one declared in `strategies!` that never answers is red in `rm2k-snes/wally/tests/left_out.rs`.

**What the reports say that nobody knew**: 312 and 298 have no cache of slots because their still events show more than 128 drawings, and in this game
`baked_events` does nothing, on any map, for a common event nobody calls. Both are drafts:
[`a-map-with-more-than-128-still-drawings-has-no-cache`](a-map-with-more-than-128-still-drawings-has-no-cache.md) and
[`one-common-event-nobody-calls-turns-baked-events-off`](one-common-event-nobody-calls-turns-baked-events-off.md).

Branches: `mulita-left-out` in the-advocate and in the docs.
