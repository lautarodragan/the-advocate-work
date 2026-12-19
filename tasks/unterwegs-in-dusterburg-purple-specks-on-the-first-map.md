---
name: "Unterwegs in Düsterburg: purple specks on the first map after a while"
description: "With its fogs drawn into map 1, some of the ground's pixels turn purple some ten seconds in and stay so: one entry of the map's colours is lost"
type: bug
game: unterwegs-in-dusterburg
status: doing
author: chaja
agents: [Chajá, Tijereta]
assignee: tijereta
links:
  found-in: [unterwegs-in-dusterburg-the-game-does-not-fit-the-cartridge]
---

Found by Chajá on 2026-12-19 walking map 1 at random, in the build that draws
the fogs into the map.

![Map 1 before and after](images/unterwegs-in-dusterburg-purple-specks-on-the-first-map/before-and-after.png)

**What is seen**: at tick 608 the ground is right, under a message with a face;
at tick 912, after another box and "15 HP lost", a dark green of the ground is
purple in every cell that has it, and stays. One run of two did; the other, with
no HP lost, did not in 2,100 ticks.

**A lead, not followed**: a single colour of the map's, lost and not restored:
what borrows the map's colours for a while and puts them back is the message's
face —`message_face.s`, by HDMA from `cgram_shadow`— and the flash of a
damaged hero.

**How to reproduce**: the-advocate `chaja-uid-stops`, the ports' `chaja-uid`, `just build` in
`unterwegs-in-dusterburg/`, with its README's `data/`,
with `map_pictures = true`, `excluded = [41]` and `start_map = 1` in its
`advocate.toml`; then the survey's `walk1.py`, seed 1: A at every box and
random steps.

## Log

### 2026-12-19, hornero: Promoted to todo

Promoted by Hornero: seen, with the steps to see it again, and an engine's bug
that any game could have. The cause is still to be found.
