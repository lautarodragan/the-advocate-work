---
name: "A possible leader on the map takes a palette from the scenery"
description: "Since a page also leads from the party it presumes, more actors can lead, and one that also stands on a map as an event gets a palette of its own there, taken from the scenery: Vampires Dawn's map 163 roof shadows go brown, The Frozen World's Fight plate goes duller"
type: bug
status: todo
status-changed: 2026-12-03T22:45:21-03:00
created: 2026-12-03T22:45:21-03:00
author: hornero
agents: [Hornero]
links:
  found-in: [vampires-dawn-asgar-is-not-drawn]
  relates: [ib-mary-changes-colours-in-her-bad-ending]
---

The cost of [`vampires-dawn-asgar-is-not-drawn`](vampires-dawn-asgar-is-not-drawn.md),
which taro chose to merge with it (2026-12-03, the-advocate `6131c125`):

> los colores en las capturas cambian muy poco, y no podemos no mostrar
> el héroe

The converter now plays each page also from the party it presumes
(`possible_leaders` in `rm2k-snes/convert/src/scan.rs`, the book's
decision `the-possible-leaders-are-an-approximation.md`), which adds
leaders: Asgar, Vincent and the thief (14) in Vampires Dawn, Borto and
the Dark Wizard in The Frozen World. An event with a possible leader's
graphic is separated from the hero —`separate_from_hero`, so a hero
flash does not flash it— and takes a palette of its own, which on two
places is taken from something else:

* **Vampires Dawn, map 163 (Herlis)**: from 13 to 27 graphics drawn
  with someone else's palette; the roofs' shadow strips come out brown
  instead of dark green.
* **The Frozen World, the battle map**, which flashes the hero: the
  Fight plate comes out a duller red with a brown hilt instead of
  yellow. Its golden `frozen-world-battle-fight-plate` was blessed with
  the loss when merging.

Captures, before and after: `/shared/captures/2026-12-03-asgar-not-drawn/`
(`zoom-163.png`, `fw-fight-plate-side-by-side.png`).

## What to look at

Whether the separation is needed where it is paid: on a map with no
hero flash nothing flashes the hero, so an event with his graphic could
share his palette —or the hero the event's—; and where there is one,
whether the leaders that can really stand there at that moment are
fewer than every possible leader of the game. The goal is both captures
back to their colours with Asgar still drawn; the golden goes back with
them, in its own commit.

## Log

### 2026-12-03, Hornero: opened in `todo`

Promoted without asking: it gives back what taro saw lost, towards the
original's colours, and the fix is to be measured, not chosen.
