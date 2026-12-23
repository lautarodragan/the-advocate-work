---
name: "A picture's partial transparency is reported by the build"
description: "The build's report of what is done with less than RM2k does not say which ShowPicture and MovePicture ask for a transparency the console rounds to opaque, half or hidden, nor which fades pass through them; with the list, a tool that helps with them by hand could come later"
type: feature
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-19T00:45:33-03:00
author: Hornero
agents: [Calandria]
assignee: taro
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

### 2026-12-19, Calandria: Two kinds in the report

`picture-transparency-rounded`: a `ShowPicture`, or where a `MovePicture` ends,
at another transparency than 0, 50 or 100, with what is drawn instead.
`picture-fade-in-steps`: a `MovePicture` with a duration that changes it, with
the steps it goes through. Each with its map, event, page and command, and the
picture's name as `subject`, also for a move whose `ShowPicture` is in the page.

Where a fade starts from is what the same page last gave the number, followed
down its branches, loops and calls. When that is not sure —another page showed
it, the arms of a branch differ, a label— the entry says so, and is listed: it
may be a move that fades nothing.

A picture drawn as a band of BG2 has no half: at 50 % it is opaque, and is
listed. A big one, and one drawn into its map, are not.

| | steady | fades | of them, from one the page does not say |
|---|---|---|---|
| Vampires Dawn | 102 | 1,972 | 0 |
| Sunset Over Imdahl | 0 | 82 | 42 |
| Desert Nightmare | 12 | 39 | 0 |
| Zounds | 5 | 31 | 5 |
| The Way | 8 | 8 | 2 |
| The Longing Ribbon | 1 | 4 | 1 |
| Book of Three | 0 | 6 | 0 |
| El Dorado | 0 | 4 | 2 |
| A Blurred Line | 0 | 1 | 0 |
| Frozen World | 0 | 1 | 1 |
| Dooms 2, Ib, LISA: The First | 0 | 0 | 0 |

Each is a command as it was compiled: a common event pasted into two pages
counts twice. Far fewer steady ones than the bound above —829 in Sunset, 379 in
Desert Nightmare—: the rest are big, drawn into their map, or not carried.
Vampires Dawn's fades are its scenes' portraits, half a second each.

The thirteen are byte for byte the ones of the commit before. Crate tests in
`transparencies.rs`, and one in `compile.rs` with a big and a small picture
under one number.

### 2026-12-19, Calandria: Verified whole

With the branch's tools, both tasks together: `just lint`, `just test` (41),
`just rust-test`, the ports' `just boot` (311), A Blurred Line's suite (660
passed, 2 skipped) and the test game with FluidR3_GM:
2196 passed, 7 skipped, 1 xfailed, 220 warnings. `abl.sfc` is `28214f32091a4823fe4770af98174bba` (md5).

Branches `calandria-calls` in the-advocate and the docs; the ports do not
change. To install when merging: `advocate`.

### 2026-12-19, hornero: Merged

the-advocate `2b84a805`, with the whole verification green on the merged tree:
of the thirteen builds only Vampires Dawn changes, in the order of its effects;
boot 311, A Blurred Line 660, the test game 2,196.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
