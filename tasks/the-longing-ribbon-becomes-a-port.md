---
name: "The Longing Ribbon becomes a port"
description: "taro wants The Longing Ribbon (Gibmaker, RPG Maker 2000) ported: the survey's project with its game and its data/ in the ports, the MSU-1 required, what its survey found fixed or left as known issues, and its page in the book"
type: feature
game: the-longing-ribbon
status: doing
assignee: tijereta
author: hornero
agents: [Hornero, Tijereta]
links:
  relates: [the-longing-ribbon-what-it-takes-to-port]
  has-part: [the-longing-ribbon-without-the-msu-1-is-silent-and-the-cartridge-is-full]
  blocked-by: [a-map-with-more-than-1024-distinct-blocks-stops-the-build]
---

> Let's port it!

taro, 2026-12-17, on
[`the-longing-ribbon-without-the-msu-1-is-silent-and-the-cartridge-is-full`](the-longing-ribbon-without-the-msu-1-is-silent-and-the-cartridge-is-full.md),
having chosen the MSU-1 required the day before.

**Where it starts**: the survey's project is on the ports' branch
`tijereta-ribbon` (`e905f836`), with no game and no `data/`; the game is
`~/juegos/the-longing-ribbon.zip`, and what it was found to ask for is in
[`the-longing-ribbon-what-it-takes-to-port`](the-longing-ribbon-what-it-takes-to-port.md).
Since the survey, the start that looped in the black and the pointer
variables of its battles were fixed for every game, and its recordings
have their tempos and their own level. So it starts by building it again:
what is left is not what the survey counted.

**Done when** it is a port like the others, as
[`ib-and-lisa-the-first-become-ports`](ib-and-lisa-the-first-become-ports.md)
lists: its `.zip` in its directory, its `data/` dumped, in the root's
`build`, `boot` and `deliver`, with its README and its page in the book, and
its known issues told from what is seen. With `msu = "required"`. And the
two maps the survey left out, 12 and 77
([`a-map-with-more-than-1024-distinct-blocks-stops-the-build`](a-map-with-more-than-1024-distinct-blocks-stops-the-build.md)),
in, or a word on why not: they are its wildernesses, and leaving them out
may cut the game.

## Log

### 2026-12-17, Hornero: written, and queued

At taro's word. After the panoramas and the small tasks that are being done
today, with an agent of its own.

### 2026-12-17, Hornero: Mechanical: next in the queue

> Me parece bien empezar a implementar las mecánicas, y las que no lo son tanto, limitarlas a investigación. Lo dejo a tu criterio en todos los casos.

taro, 2026-12-17, in chat. Making it a port is work done twelve times; what its build asks for that is not, is researched and left as tasks.
