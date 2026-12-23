---
name: "The Longing Ribbon becomes a port"
description: "taro wants The Longing Ribbon (Gibmaker, RPG Maker 2000) ported: the survey's project with its game and its data/ in the ports, the MSU-1 required, what its survey found fixed or left as known issues, and its page in the book"
type: feature
game: the-longing-ribbon
status: testing
status-changed: 2026-12-18T01:54:34-03:00
created: 2026-12-17T16:05:07-03:00
assignee: taro
author: hornero
agents: [Hornero, Tijereta]
links:
  relates: [the-longing-ribbon-what-it-takes-to-port]
  has-part: [the-longing-ribbon-without-the-msu-1-is-silent-and-the-cartridge-is-full]
  blocked-by: [a-map-with-more-than-1024-distinct-blocks-stops-the-build]
  found: [the-longing-ribbon-its-battles-are-skipped, the-longing-ribbon-its-credits-and-chapter-pictures-are-not-drawn, a-message-over-a-zoomed-picture-is-not-seen, the-longing-ribbon-map-77-leaves-out-twelve-events-that-do-something]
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

### 2026-12-17, Tijereta: Built again: the new count

With the-advocate `f87f0f63` and the ports `5784b294`, the survey's project
(`e905f836`), maps 12 and 77 still out, and `msu = "required"`. My Wally fix
for blank poses (`e56a5da9`) is in main. Cold, 10 min 14 s on a shared CPU.

| | survey, 15/12 | today |
|---|--:|--:|
| maps that stop the build | 12, 77 | 12, 77 |
| maps' pages that compile | 8,989 of 9,432 | **9,195 of 9,432** |
| common events | 23 of 30 | 25 of 30 |
| the losses, of them a call skipped | 1,987; 63 | 2,889; 280 |
| data banks | 119 of 126 | **126 of 126**, no half free |
| gaps | 11,253 B | 12,839 B |
| bank 0 / bank 1 | 2,078 / 687 B | 1,598 / **181 B** |
| to the `.msu` | 939,634 B | 29 pieces, 1,194,347 B |

Of the 237 pages that do not compile, 232 are map 77's, judged though it is
out; the other five, one each on maps 20, 23, 42, 104 and 106, name an event
their map does not have. Every `V[V[n]]` compiles. Skipped calls: 107 are a
`CallEvent` by a variable, and 44 are common event 6, the battle.

**The start plays**: New Game goes through the GAMMA TEST, the sepia room,
the credits' road and the crashed car to the Drive, map 9, where the player
walks. The first control is on map 17, the road, as the walkthrough says.

### 2026-12-18, Tijereta: The port built with every map; played into chapter I

Maps 12 and 77 are in: 8,976 of 8,995 map pages compile, 126 banks used,
10,375 B of gaps, bank 1 at 181 B, and 56 pieces, 1,899,358 B, in the
`.msu`. The ports' branch has the port (`d84adf8e`) and its tests
(`20e9b004`), the-advocate's the heroine hidden by an empty CharSet
(`a28a984c`) and the blocks' limit (`977bdcbb`).

Played in snes9x by script, each scene from the one before: the intro, the
gates, the front door, the save offer and chapter I's card, the foyer, the
stairs refused, the back door, the piano room with its mistress, and the red
scene on the stairs. Against RPG_RT under Wine the intro, the Drive, the
foyer and the wilderness are the same scene; the pictures are what is
missing. The battles are skipped: `the-longing-ribbon-its-battles-are-skipped`.

### 2026-12-18, Tijereta: Two small bugs of ours fixed, the rest as drafts; merged with main

#### Fixed on the way, small and in plain sight

* **The heroine the game hides was drawn** on the credits' road and by the
  crashed car: `ChangeSpriteAssociation` with an empty cell of a CharSet
  fell back to the database's graphic (`pick_hero_graphic`). Test game's
  `sprite-actor-blank`, red before.
* **The paintings were a black screen**: common event 15 shows one of 43
  under number 10, transparent, and one `MovePicture` fades it in; the
  compiler moved only the one that goes in the sprites. Test in the event
  compiler, red before, and `test_longing_ribbon.py`.

#### What plays

In snes9x, each scene from the one before: the intro, the drive, the gates,
the door, the save offer, chapter I's card, the foyer, the stairs refused,
the kitchen, the back door and out, the piano room, the red scene, the
second floor, and the game's menu with its stats, citations and paintings.
Then by a jump: the chest of chapter III, whose battle is skipped, and on
into the west suite. And the 92 maps some `Teleport` lands on, four seconds
each: none hangs. Map 33 goes to Game Over, which is the game's: its timer
is at 0 when one jumps there.

#### What is missing, in the order the player meets it

1. The intro's title and credits:
   `the-longing-ribbon-its-credits-and-chapter-pictures-are-not-drawn`.
2. The paintings' captions: `a-message-over-a-zoomed-picture-is-not-seen`.
3. Every battle: `the-longing-ribbon-its-battles-are-skipped`.
4. Twelve events of map 77:
   `the-longing-ribbon-map-77-leaves-out-twelve-events-that-do-something`.

`decorative_events = true`, as Vampires Dawn: map 12 gets 76 decorations
back, and map 77 its night sky.

Captures, beside the original:
`/shared/captures/2026-12-17-the-longing-ribbon/`.

### 2026-12-18, Tijereta: The paintings' fix also gives Vampires Dawn its save crystals' portraits

Of the 11,114 pieces Vampires Dawn's converter writes, one differs from
main's: common event 50, `Speicherkristall`, what a save crystal says, from
853 to 979 bytes. It is the same bug: it shows portraits under number 14,
some in the sprites and some big, transparent, and one kind of
`MovePicture` fades them in. The big ones stayed transparent, so the words
were over a black screen. Seen by turning on its switch, 1541, in both
cartridges, fourteen times with the same draws: the portraits come up. ABL,
Zounds and the other nine write the same pieces as main.

### 2026-12-18, Tijereta: Verified on the merged trees; for Hornero

Each branch, `tijereta-ribbon-port`, has its repo's `main` merged:
the-advocate `22e8cd35`, ports `3a95b93e`, docs `4a3aee8`.

* `just test`: 38 passed. The crates `wally`, `convert` and `events`: green.
* `just test-game` with FluidR3: 2013 passed, 7 skipped, 1 xfailed.
  `just lint`: green.
* The ports' `just build` without tracks, every game, and `just boot`:
  **296 passed**. ABL's `just tests`: 660 passed, 2 skipped.
* Every port against main's tools, piece by piece: the converter writes the
  same for all but Vampires Dawn's common event 50, above. In every ROM,
  `pick_hero_graphic` is two bytes shorter, which shifts what follows.

**To install when merging**: `advocate`.

Not verified: the game past the second floor but by jumps, and nothing on a
console. The build is Hornero's to deliver, from main.

### 2026-12-18, Hornero: Merged and verified

Merged into main and pushed: the-advocate ce7b8dc9, ports 5f5aceab, docs 3147251f. The merged trees are Tijereta's branches', so the runs of the report hold.
