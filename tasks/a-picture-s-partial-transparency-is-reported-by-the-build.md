---
name: "A picture's partial transparency is reported by the build"
description: "The build's report of what is done with less than RM2k does not say which ShowPicture and MovePicture ask for a transparency the console rounds to opaque, half or hidden, nor which fades pass through them; with the list, a tool that helps with them by hand could come later"
type: feature
status: doing
author: Hornero
agents: [Calandria]
assignee: calandria
links:
  relates: [a-picture-s-fade-jumps-between-opaque-and-half, advocate-guides-its-user-through-what-it-needs]
---

taro, 2026-12-19, on the fade of a picture:

> What we can do right now, if we aren’t already, is to log cases in which we process ShowPicture/MovePicture with an opacity other than zero, one or .5; these are the candidates we could try and build on, in a second phase. And we don’t need to handle every case if we make it a separate tool, a subcommand of advocate that _helps_ with these cases, lowering the amount of manual work required.

> Just thought about this, but this subcommand could be part of the interactive/TUI version of the build (if we ever get to it)

It is not reported today. `degradations.json`, beside each ROM, is where it
goes: it already says what the cartridge does with less, each with its map,
event, page and command, and how many of each kind.

## What to do

* **A kind for a steady transparency** other than 0, 50 or 100, in a
  `ShowPicture` or at the end of a `MovePicture`: which one, and what the
  console shows instead (opaque under 25, half from 25 to 75, hidden from 76).
* **Another for a fade**: a `MovePicture` with a duration that changes the
  transparency. Its ends can both be 0, 50 or 100 and the way between is what
  jumps: Desert Nightmare's title goes from 100 to 0 in three seconds, and
  taro's rule alone would not list it. The transparency it starts from is the
  last one that number was given in the same page, if it can be told; if not,
  the entry says so.
* Only for the pictures drawn as objects and the others that round to three
  steps. A big picture's fade is done another way, and is not listed.
* No line per case on the screen: the count, as the other kinds.

No ROM changes: the thirteen have to be byte for byte equal.

## Not here

The subcommand that helps prepare a scene by hand, its second phase: to be
thought of with the list in sight, perhaps as a piece of the interactive build.

**A first bound**, read from the ports' `data/` on 2026-12-19, at commit
`dbf95e31`: commands whose transparency is not 0, 50 or 100, big pictures and
small, without the fades. Sunset Over Imdahl 829, Desert Nightmare 379,
Vampires Dawn 352, Ib 112, The Way 71, The Longing Ribbon 58, Zounds 41,
A Blurred Line 28; none in the other five.

## Log

### 2026-12-19, hornero: Opened, from taro's words

taro asked for it on the page. Todo: it is a report, with nothing to choose.
