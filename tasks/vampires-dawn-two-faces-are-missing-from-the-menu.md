---
name: "Vampires Dawn: two faces are missing from the menu"
description: "With Valnar, Asgar and Alaine in the party, the main menu draws only Asgar's face; Valnar's and Alaine's slots are empty"
type: bug
status: done
status-changed: 2026-12-15T02:04:20-03:00
created: 2026-12-13T22:00:48-03:00
author: hornero
agents: [Hornero, Calandria, Hurón]
assignee: taro
links:
  found: [the-slot-screen-shows-at-most-seven-faces]
  relates: [changeactorface-changes-the-face-the-menu-and-slots-show, the-menu-s-faces-and-rows-are-off-by-a-few-pixels]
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

### 2026-12-14, Hurón: a question for taro

With the faces uploaded when shown, ABL's `test_stack.py` goes red on one
path, `items` (the item screen, then the actor choice): the stack went
down **65 bytes, and the threshold is 64**, half of the 128 that `STACK`
reserves. Nothing is overwritten —65 is far from 128—, but the test is
the warning that there is a decision to make, and it is yours because
every way out costs something.

What I measured, on ABL, with the press sequence delayed 0 to 38 frames
(20 runs each): before the change the deepest was 52 to 61 bytes; after,
54 to 65. The deepest bytes are not the faces' code: they are the music
IRQ with the NMI landing in its prologue, on top of the main loop waiting
for the vblank. With `face_show` returning at once (no upload at all) it
still measures 65, so what moved is when the interrupts land, not what the
menu pushes. The same nesting can happen before the change; that run just
did not hit it.

1. **Raise `STACK`**: 8 or 16 more bytes in the cartridge library's memory
   map, taken from the BSS. On every cartridge; Vampires Dawn, the tightest,
   has 25 B of BSS left today, so 16 would leave it 9.
2. **Make the IRQ push less**: `irq_music` saves A, X, Y, B and D on the
   stack (9 bytes) before the music runs; saving some in far RAM instead
   costs cycles in every IRQ, and it is the music's code, not the faces'.
3. **Leave the threshold red for now**: the menu works and 65 < 128; a
   draft keeps the finding. The suite would stay red until 1 or 2.

My recommendation is 1, with 8 bytes: it buys the margin the test asks for
at the smallest cost, and the threshold moves to 68.

### 2026-12-14, taro: an answer: (1)

> Vamos con tu recomendación para los 64/65/128 bytes, subir el stack, y dejemos como deuda lo de las 7 caras, que es un poco edge case.

(In chat.)

### 2026-12-14, Hornero: noted

Option 1: `STACK` 8 bytes more, the threshold to 68. Hurón adds it on his branch; then the merge and the chain.

### 2026-12-14, taro: VD's faces work

> ahora puedo confirmar que las caras en VD andan bien. No lo probé en ABL ni Dooms 2 — no tengo forma fácil de llegar rápidamente a probar eso, en este momento, pero asumamos que anda bien. Si veo algún error, levantaré un ticket de bug y ya.

(In chat.)

### 2026-12-14, Hornero: noted

Noted: confirmed in Vampires Dawn; ABL and Dooms 2 assumed good until a bug says otherwise. Closing is yours from the page.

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

### 2026-12-14, Hurón: The faces go up when shown

Branches `huron-faces` in the-advocate (from 52e16ee9), the ports (from
c4eff242) and the book.

The faces left the menu's bank. The converter now carries each different
face once —its palette and its 36 tiles, one block (`face_art_*`), with
`actor_face` naming each actor's— and the screens upload what they show
to **face slots** at the bank's top when they open, with the screen off
(`face_show` in `runtime/slots.s`): the pause menu and the actor choice
four, one per party row, in palettes 2 to 5, their names stopping under
them (`MENU_FACES_FLOOR`); the slot screen as many as its text and names
leave room for, one per different face and up to seven (palettes 2 to 7
and 1). A slot holds a face, not an actor: Vampires Dawn's two Valnars
share one. `slots_with_room` no longer drops faces; it picks the bank
order that gives the slot screen most slots. The palette lending is gone
with it (each face has its own palette now).

What remains: the slot screen shows four saves of up to three faces, twelve
at most, and has a slot per palette at most —seven, fewer when its text
leaves less room—. With more different faces among the saves than slots,
the ones past them show without a face. The converter says it as
`slot-faces-short` whenever a game has more different faces than slots.

### 2026-12-14, Hurón: Measured and verified; a question on the stack

What ran, on the branches with main merged (the-advocate `huron-faces`
8b50deaf, ports `huron-faces` 584eeb2a, book `huron-faces` 9323068), with
the branch's tools (`.local-tools`):

* The test game, `just -f test-game/justfile test`: green (1721 passed). Ada to Jo walk
  with the hero's sprite: with their own, as possible leaders, they took
  sprite colours from the garden and the showcase. The new
  `test_menu_faces.py` (snes9x): the menu with Gil, Hal, Ivy and Jo, and
  scrolled; the slot screen with three saves and six different faces.
  Before the change the converter left Eli to Jo out and those captures
  had no faces.
* ABL, `just tests`: the six goldens with Sern's, Emily's and Royal Dalia's
  faces changed (ports `d321429b`): until now ABL's bank drew them with
  another face's palette, and the new captures have only colours of each
  face's picture, at 15 bits. `test_stack.py`'s `items` is red, 65 bytes
  against a threshold of 64: the question above.
* The ports, `just boot` (before merging main): 264 passed.
* `just lint-runtime` (Goombario): green.
* `cargo test --workspace` (fxpak aside, whose pty tests fail here and
  are not touched) and `just lint-rust`: green.

**The cost**, `just space` before (tools 52e16ee9, ports c4eff242) and
after, on every cartridge, in what is left: bank 1 the same in ABL,
Dooms 2, The Way and Vampires Dawn (whose 87 B are still the tightest),
23 B less in the other five; bank $C1 181 to 205 B less; far RAM 8 to
11 B less. **ABL loses its one free bank** —107 of 126 data
banks used before, 108 after; its gaps go from 4.7 KB to 58 KB—: its 15
different faces take 17,760 B (1,184 each, palette and tiles), against
the 145 tiles (4,640 B) the bank no longer carries. Vampires Dawn had no
free bank before either; its gaps go from 2,813 to 1,522 B. The free
banks of the rest do not change.

**Where the faces live**: each different face is one block, `face_art_k`
—32 bytes of palette and 1,152 of tiles—, placed by the packer like any
other piece of RODATA, with `face_art_lo/hi/bk` pointing to it.

**Opening time**, first frame with the screen as it stays, snes9x: ABL's
pause menu with Talan, Sern, Emily and Kersh, 5 frames from B before and
after. The test game's `faces-everyone` after (no before measured): the
menu at frame 8, the slot screen from it at frame 2.

**Not covered**: the slot screen's test runs on snes9x only; a slot screen
with more different faces than slots (it draws them blank:
[`the-slot-screen-shows-at-most-seven-faces`](the-slot-screen-shows-at-most-seven-faces.md),
a draft); bsnes for the slot screen's test; `ChangeActorFace` was not looked at, and with the faces
uploaded when shown the menu could follow it cheaply.

Actors 18 to 27 of the test game were chosen as the next free ones without
being handed out.

Captures, before and after: `/shared/captures/2026-12-14-menu-faces/`.

### 2026-12-14, Hurón: taro's answers applied; to testing

With taro's answers: `STACK` is 136 bytes, 8 more (the-advocate
`huron-faces`, "The stack gets 136 bytes"), and `test_stack.py`'s
threshold stays `STACK // 2`, now 68. ABL's `just tests` on it: 659
passed, `items` included. The slot screen's seven faces are known debt:
one line in Vampires Dawn's and Dooms 2's "Known issues", linking
[`the-slot-screen-shows-at-most-seven-faces`](the-slot-screen-shows-at-most-seven-faces.md).

BSS left after it, `just space`: ABL 21 B, Book of Three 21, Desert
Nightmare 20, Dooms 2 21, El Dorado 21, Frozen World 21, Sunset 19, The
Way 19, Vampires Dawn 10, Zounds 18. Each is 15 B under the earlier
measurement, which was taken before main was merged: 8 are the stack's
(the RAM area is `$1F00 - STACK`); the other 7 were not separated, and
came either with main or with this branch's merge of it.

### 2026-12-14, Hornero: Merged and verified

Merged as the-advocate 03be4d07, ports 53a045ae, with the stack at 136. Chain on the merged tree green: fmt, `just test` 31, crate tests (convert, wally, events), lint, test game 1721 passed, ports build and boot 265, ABL 659 (stack's `items` included). Delivered.
