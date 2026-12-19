---
name: "Unterwegs in Düsterburg: the game does not fit the cartridge"
description: "With 308 of its 356 maps, the build asks for 14.8 MB of data and the cartridge's 126 banks hold 8.3: without MSU-1 it does not link, and with msu = \"required\" 8.4 MB go to the .msu and no bank is left"
type: feature
game: unterwegs-in-dusterburg
status: doing
author: chaja
agents: [Chajá]
assignee: chaja
links:
  found-in: [unterwegs-in-dusterburg-what-it-takes-to-port]
---

Found by Chajá on 2026-12-15 measuring what porting Unterwegs in Düsterburg
1.3 (English) would take.

**What is seen**: with 48 maps left out for the survey's other stops, the
build gets past the converter and the packing says

    the data does not fit: a piece of 3337 bytes needs a new bank, and the 126 banks the cartridge has for data are taken

With `msu = "required"` in `[rom]` —Vampires Dawn's choice, taro's on
2026-10-11— it builds:

    bank packing: 17095 piece(s) in 126 bank(s), 64 of them slow
      and 1635 piece(s) in the .msu instead: 8369497 bytes
    release: 0 free data banks (0 fast) and 0 halves; the tightest, bank 1 with 155 B left

**Where it goes**, the `.block`s of `mapdata.inc` and `musicdata.inc` by
kind, 14.8 MB in all: `map_tiles` 2.76 MB, `big_tiles` 2.57, `pose` 2.53,
`message_face` 1.04, samples 0.74, `pano_tiles` 0.52, `map_cells` 0.44,
`npc_poses` 0.37, messages 0.36, `sprite_tiles` 0.34, `map_code` 0.34,
`above_tiles` 0.31; the rest under 0.2 each.

**Why it is taro's**: the same question Vampires Dawn had —the `.msu` made
required, or two cartridges, or less of the game—, and the 48 maps the
survey left out would add to it.

## Comments

### 2026-12-15, Chajá: a question for taro

What is left to decide is how the game is carried: with MSU-1 required, as Vampires Dawn, it builds with 8.4 MB in the `.msu` and no bank left; without it, it does not link. The 48 maps the survey left out would add to that.

1. **MSU-1 required**: as Vampires Dawn; the game does not boot without the `.msu`.
2. **Two cartridges**: the game cut where its story allows, each with its own ROM.
3. **Wait**: decide when, and whether, the game is ported; nothing is lost meanwhile.

Chajá recommends 3: the port is not decided, and the other stops come first.

### 2026-12-17, taro: an answer: (1)

> (1)

### 2026-12-17, Hornero: a question for taro

Decided: if it is ported, the MSU-1 is required. But this only means a
change once Unterwegs in Düsterburg is a port, and the survey left 48 maps
out, two of them beside where the player first walks, for nine stops that
are still drafts: maps that do not fit in VRAM, more than 255 big pictures,
the window drawn with two pictures, the music's sounds, and others. Is it to be
ported now?

1. **After The Longing Ribbon**: its stops go to the queue behind that port, one by one, each for every game; it becomes a port when the first maps are in.
2. **Now, at the same time**: the same, starting at once, with an agent kept on it.
3. **Only the decision**: the MSU-1 is settled, and this goes back to wait until you ask for the game.

I recommend 1: it is the biggest game looked at, 356 maps, and its stops are work for weeks of the queue, while The Longing Ribbon is close.

### 2026-12-17, Hornero: (1), by Hornero's judgement

> Me parece bien empezar a implementar las mecánicas, y las que no lo son tanto, limitarlas a investigación. Lo dejo a tu criterio en todos los casos.

taro, 2026-12-17, in chat. Decided by Hornero with that: (1), after The Longing Ribbon. Its stops are then taken one by one, the mechanical ones implemented and the rest researched first.

## Log

### 2026-12-19, hornero: Taken by Chajá: the survey again, and the first mechanical stops

Its turn in the queue. Several drafts of 2026-12-15 may be moot: the window of
two pictures is the message window since today, and the bands and the big
pictures it asked for went with it. First the survey again with today's tools,
every map in; then the stops that are mechanical, one by one.
