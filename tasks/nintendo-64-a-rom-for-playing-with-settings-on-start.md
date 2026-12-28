---
name: "Nintendo 64: a ROM for playing, with Settings on START"
description: "Games with no menu of their own had Settings only behind the debug menu. A release ROM opens them with START, and leaves the debug out"
type: feature
status: testing
status-changed: 2026-12-28T16:06:35-03:00
created: 2026-12-28T16:06:35-03:00
author: taro
assignee: taro
agents: [Hornero]
---

taro, 2026-12-28:

> Vengo pensando en los Settings en juegos que no tienen menú normal... […] Tal
> vez la solución simple es: en build release, Start abre los settings. Y volver
> a agregar una entrada en el debug menu […]

And, on what the release leaves out and on the game's own menu:

> Me agrada, pero dejaría las entradas en el menú normal, aunque estén
> duplicadas. […] Coincido

So: `-DRELEASE` has no debug menu, no numbers on Z and no walking through walls;
L, R and C down stay. START is Settings on the title, on the map and over a
message, not in a fight. The debug ROM has Settings second in its menu, and with
START on the title.

## Comments

## Log

### 2026-12-28, Hornero: done and delivered

the-advocate d52bb380b and d25d95832, the ports 3ea66ee8. Delivered to /shared/n64/<game>/ as 2026-12-28-1537, with -4mb and -release beside it. tests/release.sh and tests/save.sh pass on the fourteen, and the suites of the ports. The save test had been passing without saving, in Ib at least: mended.
