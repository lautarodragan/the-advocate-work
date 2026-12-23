---
name: "Unterwegs in Düsterburg: purple specks on the first map after a while"
description: "With its fogs drawn into map 1, some of the ground's pixels turn purple some ten seconds in and stay so: one entry of the map's colours is lost"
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

### 2026-12-19, Tijereta: the cause: the window's HDMA turned on an instant late

Chajá's walk 1, replayed, does it every time, at tick 840 in today's cartridge:
on the frame a box with a face opens, entry 85 goes from `$3A71` to `$5555`,
which is what snes9x fills the WRAM with. The damage has nothing to do with it.
Sixty walks of mine, some 1,200 boxes, did not do it once: what it takes is a
vblank that ends at the very moment the window opens.

`flush_video` asked `HVBJOY` whether the vblank lasted and then wrote `HDMAEN`,
some ten cycles after. When line 261 ends in between, the channels start
without the set-up of the frame's top, from where their table ended in the one
before: on that frame snes9x's channel 5, the face's, ends at `$4955`, and on
every other at `$494F`. Past the end of the table it takes the ROM's bytes for
lines and addresses, and what it finds there goes to CGRAM. Only the map's load
puts it back.

**Made in the test game**: the probe cartridge's `VBLANK_EDGE` turns the HDMA
on at so many turns of a loop into line 261, and `tests/test_edge.py` asks that
the box looks the same after. Red in snes9x from 18 or 19 turns on —the same
entry 85, the same `$5555`— and in bsnes, where it takes a hundred colours.

**The fix**: `hdma_on`, in `vblank.s`, asks the line and wants a whole one left;
late, the window opens a frame after, as it already did past the vblank. The
game's windows and the band's picture go through it too. Chajá's walks 1, 2 and
3 with it, up to 2,199 ticks: no colour lost.

### 2026-12-19, Tijereta: which ports could have it

**All thirteen could have the frame, and seven the colour that stays.** On the
frame itself every channel of the window runs from a stale table, not only the
face's: the whole screen comes out in stripes for a sixtieth of a second
—`specks-before-tick-840.png`, in
`/shared/captures/2026-12-19-dusterburg-face-and-specks/`—, and that needs no
face. What stays is the face's channel: Desert Nightmare, Dooms 2, Ib, The
Longing Ribbon, The Way, Vampires Dawn and Zounds, the games with faces
in their messages; in Vampires Dawn also a band's picture.

Looked at with the tools of before: the ports' tests of those seven, 216 of
them, with CGRAM read out of snes9x every few ticks while a face had been up and
compared with its shadow. None lost a colour. It is a matter of a vblank ending
in a few cycles out of a frame, so it proves only that it is rare there.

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
