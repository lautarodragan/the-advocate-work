---
name: "Vampires Dawn: the tops of towers, trees and graves are not drawn"
description: "On several maps the upper part of towers, trees and graves —likely decorative events— is not drawn at all, neither as an object nor in the background"
type: bug
game: vampires-dawn
status: doing
assignee: Cardón
author: hornero
agents: [Hornero, Cardón]
---

taro, on 2026-12-03, in `/shared/bug-reports-etc/vampires-dawn/wrong-layer-or-priority/`:

> otros parecen no renderizarse en absoluto, y sospecho que es por un
> límite del mapa, tal vez relacionado con el que lleva panorama.
> sospecho que son todos eventos decorativos que ni se muestran como
> objetos ni se hornean en capas.

The captures: `towers-missing-tops-1`, and the same with layers turned
off in the emulator (`-bg1-off`, `-bg2-off`, `-bg1-off-bg3-off`),
`flying-bat-missing-tower-tops`, `trees-missing-tops`,
`graveyard-missing-graves-tops`, `vampires-dawn_019`,
`vampires-dawn_036`.

What to look for first: the converter's log for those maps —an event
left out past a limit says so there— and whether the map has a
panorama. Possibly the same lead as
[`vampires-dawn-lights-and-shadows-over-the-hero`](vampires-dawn-lights-and-shadows-over-the-hero.md):
`decorative_events` is off for this game.

Not reproduced by Hornero: from taro's captures.

## Comments

### 2026-12-04, Hornero: decorative_events does not reach them

taro built with `[graphics] decorative_events = true` (ports `69fc00aa`
plus that line, not committed) and nothing changed on map 28. The
converter's log of that build says why:

* `map 28: WARNING, 299 events and the console's RAM holds 120: 179 are
  left out: 179 lose only their looks` —the missing tops are among
  them—, and `120 drawn events and the console's table holds 104`: 16
  more not drawn.
* 175 of map 28's 328 events are one page, a CharSet, translucent, on
  the layer **above** the hero; EV0212 and EV0217 are two pages and a
  ChipSet tile, above the hero. The book's "Baked decorative events"
  takes only one page with a CharSet, on the lower layer or the hero's:
  none of these qualify, so the setting leaves them as objects and the
  RAM leaves most of them out.

So the way is to bake what is above the hero too —into a layer above
it— and tile-graphic events, or whatever the measurement says; not the
setting alone.

## Log

### 2026-12-04, Hornero: opened as a draft

From taro's captures; maps and events not identified yet.

### 2026-12-04, taro: they are events

> con el chipset correcto, ahora puedo confirmar que las copas de los
> árboles que no aparecen son eventos (EV0217 y EV0212, por ejemplo).
> sospecho que eso aplica a todos los casos que vi de cosas que irían
> sobre el héroe y no se ven en absoluto.

EV0212 and EV0217 are on map 28, Asgars Schloss —100x120, panorama
`valley`, 328 events—, at (47,91) and (46,91): two pages each, a ChipSet
tile as graphic, on the layer above the hero, no commands.

### 2026-12-04, Hornero: to `todo`

At taro's request. First, taro tries `decorative_events = true` in the
game's `advocate.toml` by hand.
