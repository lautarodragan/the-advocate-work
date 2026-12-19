---
name: "Unterwegs in Düsterburg: the hero's face is garbage on the first screen"
description: "On map 41, behind the three questions, a square of the middle hero's hair is garbage until the picture is loaded again"
type: bug
game: unterwegs-in-dusterburg
status: doing
author: chaja
agents: [Chajá, Tijereta]
assignee: tijereta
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
