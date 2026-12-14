---
name: "Vampires Dawn: two faces are missing from the menu"
description: "With Valnar, Asgar and Alaine in the party, the main menu draws only Asgar's face; Valnar's and Alaine's slots are empty"
type: bug
status: doing
author: hornero
agents: [Hornero, Calandria, Hurón]
assignee: huron
---

Reported by taro on 2026-12-13, playing Vampires Dawn from the build of
the-advocate dc713653 and ports 7d717e32, with a screenshot in
`/shared/captures/2026-12-13-vd-menu-faces/`:

> las caras de dos de los personajes no se renderizan. asumo que no hay
> VRAM o paletas suficientes, pero tal vez es simplemente algún bug.

The main menu (Item, Skill, Equipment, Save, End Game) with three in the
party: Valnar L1, Asgar L5, Alaine L1. Only Asgar's face, the middle one,
is drawn; the first and third slots are blank. Whether it is room (VRAM,
palettes) or a bug is the first thing to find out.

## Comments

### 2026-12-13, Calandria: a question for taro

Vampires Dawn's slot screen and pause menu hold one face for each of the
ten characters that can ever join, and they do not fit: three faces have
to go (see the log). Today the converter drops the last actors' first,
which here are the story's Valnar, the boy and Alaine, and keeps the four
summons that join for a few seconds. Which rule should decide who loses
their face?

1. **The ones that join least**: the converter counts how often each
   actor is added to the party in the game's events and drops the rarest
   first, the summons when only common events add them. In Vampires Dawn
   two or three of the summons (Skeleton, Demon, Golem) would show without
   a face, briefly, if the menu is opened while they are out. Automatic for
   every game, but a heuristic: in Dooms 2 the Junes are added twice
   and Will (9) and Jonathan (7) once, so those two would lose theirs
   instead, unless only common-event joins count as rare.
2. **Each game says it**: a list in the game's project file of the actors
   whose faces go first —in Vampires Dawn the summons 7 to 10—, with
   today's rule after it. Explicit and cheap; a game's choice each time.
3. **Only the faces on screen go to VRAM**: the menu uploads the party's
   four faces when it opens, the slot screen those of the saves it shows,
   so no face is lost. Runtime work in `menu.s` and `slots.s` (the bank
   stops holding faces), ROM and some opening time; the biggest change
   and the only one where nobody loses anything.

Recommendation: **2** now, with the summons first in Vampires Dawn
—the story's characters get their faces back and nothing in other games
moves—, and 3 as a draft for when another game hits the same wall.

### 2026-12-14, taro: an answer: (3)

> (3)

### 2026-12-14, Hornero: noted

Option 3, then: only the faces on screen go to VRAM, so no face is left out. The menu and the slot screen load each face when it is shown (`menu.s`, `slots.s` in the-advocate) instead of keeping one per possible member in the shared 448-tile bank; it costs ROM and some time when they open, which the agent measures. The rule that drops the last actors' faces goes with it. Moved to todo; launched when taro asks.

## Log

### 2026-12-13, Hornero: Opened and taken by Calandria

Opened from taro's report; launched Calandria from the-advocate dc713653 and ports 7d717e32.

### 2026-12-13, Calandria: The cause: the menu's bank leaves the story's faces out

Not VRAM at run time nor the palettes, and not a bug in the runtime: the
converter left those faces out on purpose. Line 8277 of
`vampires-dawn/build/release/converter.log` (the build taro played,
the-advocate dc713653, ports 7d717e32):

    WARNING, the slot screen and the menu have no room for every face: the
    ones of Valnar (11), Boy (12), Alaine (13) are left out, and in the menu
    and the saves those actors show without one

It is `faces-left-out` in `degradations.json` too. The rule is
`slots_with_room` in `rm2k-snes/screens/src/convert.rs`, mine
([`dooms-2-slots-and-menu-dont-fit-in-their-bank`](dooms-2-slots-and-menu-dont-fit-in-their-bank.md),
2026-10-16): the slot screen and the pause menu share one bank of 448
tiles (`SLOT_TILES_MAX`, `layout.rs`) that holds a face, about 36 tiles,
for **every actor that can ever join** —`possible_members` in
`rm2k-snes/convert/src/scan.rs`—, and when it does not fit the faces go
**the last actor's first**, because in Dooms 2 the last actors were the
alternates. In Vampires Dawn it is the other way round:

| actor | name | joins (`ChangePartyMembers` adds) | face |
|---|---|---|---|
| 1 | Valnar (the prologue's) | 5, maps | kept |
| 2 | Asgar | 19, maps | kept |
| 4 | Vincent | 2, map 27 | kept |
| 7, 9 | Skeleton | 2 each, common events only | kept |
| 8 | Demon | 1, a common event | kept |
| 10 | Golem | 1, a common event | kept |
| 11 | **Valnar (the story's)** | 18, maps | **left out** |
| 12 | **Boy** | 38, maps | **left out** |
| 13 | **Alaine** | 11, maps | **left out** |

7 to 10 are Valnar's and Asgar's summons (common events 1, 2…): they join
for a few seconds and leave. The menu in taro's capture is 11, 2, 13: the
Valnar there is 11 (1's face is in the bank and would be drawn). The bank
ends at 407 tiles of 448 with the seven faces, "each screen's text
apart", and the composed names ask for 94 of the 112 the menu leaves.

Dooms 2 is the other game that loses faces today, the two Junes (10, 11),
the alternates of the character choice, as the rule intended.

What to do is a choice of what is lost, so it goes to taro as a question;
nothing in the tools was changed. The book's Vampires Dawn "Known issues"
gets the line (docs branch `calandria-faces`).

### 2026-12-14, Hornero: To todo

taro chose option 3 (faces loaded when shown). To todo.

### 2026-12-14, Hornero: Taken by Hurón

taro: start it as soon as possible. Launched Hurón from the-advocate 52e16ee9, ports c4eff242.
