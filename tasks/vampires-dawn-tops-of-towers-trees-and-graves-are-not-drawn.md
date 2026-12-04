---
name: "Vampires Dawn: the tops of towers, trees and graves are not drawn"
description: "On several maps the upper part of towers, trees and graves —likely decorative events— is not drawn at all, neither as an object nor in the background"
type: bug
game: vampires-dawn
status: draft
author: hornero
agents: [Hornero]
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

## Log

### 2026-12-04, Hornero: opened as a draft

From taro's captures; maps and events not identified yet.
