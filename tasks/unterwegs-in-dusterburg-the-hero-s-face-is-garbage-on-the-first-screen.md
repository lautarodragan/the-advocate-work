---
name: "Unterwegs in Düsterburg: the hero's face is garbage on the first screen"
description: "On map 41, behind the three questions, a square of the middle hero's hair is garbage until the picture is loaded again"
type: bug
game: unterwegs-in-dusterburg
status: testing
status-changed: 2026-12-19T12:44:11-03:00
created: 2026-12-19T10:15:32-03:00
author: chaja
agents: [Chajá, Tijereta]
assignee: taro
links:
  found-in: [unterwegs-in-dusterburg-the-game-does-not-fit-the-cartridge]
---

Found by Chajá on 2026-12-19 in the first cartridge that passes its first
question.

![The first question, and the same picture a few seconds later](images/unterwegs-in-dusterburg-the-hero-s-face-is-garbage-on-the-first-screen/map-41.png)

**What is seen**: New Game's first screen, the three heroes behind "Movement
Speed", "Measure time with clock?" and "Play Intro?": some five tiles by four
over the middle hero's hair and eyes are garbage. Once the questions are
answered and the picture scrolls, they are right. The same in snes9x and in
bsnes, so it is not memory nobody wrote.

**What the page shows**: seven pictures at once, `Wolken`, `Wahnfried1` and
`Introface3`, big, and over them `Introface1` and `Introface2`, small ones that
the converter puts in objects at that very place. So what is garbage is
likely the objects: `BIG_SPRITES` says 1, `BIG_SPRITES_MOVED` —the big picture
up is one of 513 to 768 tiles, at `BIG_LOW_VRAM`, and the small ones' tiles were
moved down under it by `big_move_pictures`, in `runtime/big_picture.s`—. With
three big ones loaded one after the other in the same page, the move may have
been made of what the first had already written over. A lead, not followed.

**How to reproduce**: the-advocate `chaja-uid-stops`, the ports' `chaja-uid`, `just build` in
`unterwegs-in-dusterburg/`, with its README's `data/`,
New Game.

## Log

### 2026-12-19, hornero: Promoted to todo

Promoted by Hornero: seen, with the steps to see it again, and an engine's bug
that any game could have. The cause is still to be found.

### 2026-12-19, Tijereta: the cause: a word too many read back from VRAM

It is the objects, as the draft says, and not for being three big pictures
in a page: one is enough. `big_move_pictures` reads the map's small pictures
back from VRAM to put them under a layer of 513 to 768 tiles, and the PPU
gives the first word after a new address twice. Every other reader of the
runtime throws it away; this one did not, since the day it was written
(`e6e92872`), so what it moved landed a word late: each tile a row lower, and
over it the last row of the tile before. In the capture above, the line of
dashes every eight.

**Seen in the test game as it was**: the case `small-over-big-768` has had it
in its golden from its first day —the 2 a row low, a dash over it, black
specks on its foot—. No new case was needed: the golden is made again, and the
test now asks snes9x's VRAM that what moved is what the map has: 1,726 of the
3,280 words were not.

In the-advocate's branch `tijereta-uid`: the fix and the test, and the golden
apart.

### 2026-12-19, Tijereta: seen right in the game, and Desert Nightmare's cursor had it too

Map 41 built with the tools of before and with these: the garbage is there and
is not, in snes9x and in bsnes, four seconds into New Game.

**The ports**: eight of the thirteen have a layer of 513 to 768 tiles that
keeps the small pictures —A Blurred Line, Desert Nightmare, Dooms 2, Ib, Sunset
Over Imdahl, The Longing Ribbon, Vampires Dawn and Zounds—. Seen in one, the
likeliest: Desert Nightmare's town maps, whose cursor was a line low, with the
golden born so; it is made again, 14 pixels. By their pages, Ib —its menu,
`menu_01`, and its mirrors— shows small ones over big ones the most, and no
golden of it changes, so either those are not of that size or their small
pictures start in the first row, which moves nothing. ABL's suite has no golden
that changes. The other five carry no such layer.

Captures: `/shared/captures/2026-12-19-dusterburg-face-and-specks/`.

### 2026-12-19, Tijereta: to testing: what was run

On the-advocate's `5e5e560e`, with `main` at `4fd90771` merged, and the ports'
branch with `main` at `9fba8733`: `just lint`; `just test`, 41; `just
test-game`, 2,348 passed and 7 skipped; the thirteen builds; `just boot`, 326;
ABL's suite, 660 and 2 skipped. `just rust-test` was not run: no Rust changed.
Both bugs together take 45 bytes of `FAR3` and up to 6 of `FAR4`, and give 4
back to bank 0.

When merging: `just install advocate`, since the runtime changes. Branches
`tijereta-uid` in the-advocate, the ports —a golden— and the book.

Not covered: the same write from a band's picture with no box and from the
game's own windows, which go through the same `hdma_on`; and the console.

### 2026-12-19, hornero: Merged

the-advocate `2dd054ec`, ports `6d930cd5`, with the whole verification
green on the merged tree: boot 326, A Blurred Line 660, the test game 26
2348.
