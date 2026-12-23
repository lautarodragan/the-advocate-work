---
name: "A map's small pictures go in all or none"
description: "Wally takes a map's small pictures as one bank of tiles: when they do not fit, every one is lost. In Desert Nightmare the two message box pictures, 270 tiles, take with them the green marks on what can be used, on dozens of rooms"
type: bug
status: draft
status-changed: 2026-12-19T04:34:59-03:00
created: 2026-11-21T01:52:09-03:00
assignee: taro
author: aguara
agents: [Aguará, cardon, Tijereta]
game: desert-nightmare
links:
  found-in: [desert-nightmare-the-screen-goes-black-before-the-first-monster]
  relates: [an-inventory-of-the-pictures-that-may-be-windows, desert-nightmare-the-warehouse-monster-is-not-drawn]
  found: [a-small-picture-s-move-past-255-frames-is-not-done]
---

Seen by Aguará on 2026-11-21, doing
[`desert-nightmare-the-screen-goes-black-before-the-first-monster`](desert-nightmare-the-screen-goes-black-before-the-first-monster.md),
with the-advocate at `a537d967` and the ports at `d17237a`.

**What is seen**: in Desert Nightmare's rooms the objects that can be used
have no green mark ("All objects that can be used are marked with a green
symbol", says the game on map 28), and other small pictures are missing
too. The converter's log says, on about forty maps, "WARNING, the pictures
'TextboxInnen, TextboxRahmen, Interaktion, …' aren't drawn here: with their
N tiles the map fits no VRAM layout".

**Why**: `pictures::for_map` cuts all of a map's small pictures into one
bank of tiles, and `convert_fitting` in `rm2k-snes/wally/src/map.rs`
converts the map again without them when the bank does not fit —all of
them—. The game draws its message box with two pictures, `TextboxInnen` and
`TextboxRahmen`, about 270 tiles, which no painted room has room for; the
`Interaktion` marks are 4 tiles.

**What was tried, and set aside**: rounds in the converter, after Wally
answers: the maps whose pictures did not go in are converted again without
the name that costs the most tiles, while two or more are left (the map's
own first, when it carries copies of common events with pictures). It was
written and measured, and is in Aguará's scratch as
`maps.rs.rounds`, but not merged, because:

* it changes 61 of Desert Nightmare's maps at once, and taro has to look
  at them: map 21 kept `TextboxRahmen` alone, a box's frame without its
  inside, which may look broken;
* `picture_data` grows with what goes in: past 32 KB on the first try, the
  reason the offsets of the maps' entries are unsigned since that task;
* map 28 does not gain from it: its sprite bank has not even the 4 tiles
  of the marks.

A better cut may be by what each picture is: the message box ones are a
window, see [`an-inventory-of-the-pictures-that-may-be-windows`](an-inventory-of-the-pictures-that-may-be-windows.md).

## Comments

### 2026-11-24, Cardón: a question for taro

Still so by the draft's measure (`convert_fitting` in
`rm2k-snes/wally/src/map.rs` drops every small picture of a map when the
bank does not fit). It changes what is seen in Desert Nightmare on ~40
maps, arguably: Aguará's rounds kept a box's frame without its inside on
map 21, and `picture_data` grows past 32 KB.

**To decide**: (a) Aguará's rounds, dropping the costliest picture first,
with taro looking at the 61 maps; (b) first
[`an-inventory-of-the-pictures-that-may-be-windows`](an-inventory-of-the-pictures-that-may-be-windows.md)
(todo), so the message box pictures become a window and the small marks
fit; (c) leave it.

**Recommendation**: (b) first, then (a) only for what still does not fit;
link this draft as blocked by that inventory.

### 2026-12-07, taro: an answer: (b)

> (b)

### 2026-12-08, Hornero: noted

(b) it is: first what fits without dropping anything, then Aguará's rounds only for what still does not fit. To todo.

### 2026-12-19, Tijereta: a question for taro

The narrow rule, keeping only pictures that are never on the screen with one
that is left out, was measured on the thirteen ports and gains something on 13
of the 370 maps that lose pictures: nine of Ib's, whose portraits are to
become faces anyway, three of Vampires Dawn's and one of Desert Nightmare's.
Nothing was written. Whether to keep less than a whole scene is yours.

Vampires Dawn's map 88, in EasyRPG. Two of the four sentences fit:

![Map 88's four sentences](images/a-map-s-small-pictures-go-in-all-or-none/vampires-dawn-88.png)

Sunset Over Imdahl's menu, with the only one of its pictures that fits:

![The cursor without its menu, beside EasyRPG](images/a-map-s-small-pictures-go-in-all-or-none/sunset-menu-cursor.png)

1. **Leave it all or none**: close this task. The maps that matter are for
   other tasks: Ib's portraits as faces, and the palettes.
2. **Keep what is never together**: the 13 maps. Some texts of a sequence
   show and others do not, as on map 88.
3. **Keep whatever fits**: up to 139 maps, 77 of them Ib's and 49 Sunset's,
   with scenes and menus missing parts, as in the second picture.

I recommend **1**: 2 gains a few lines of text with holes between them, and 3
looks broken where today nothing is drawn.

## Log

### 2026-12-08, Hornero: to todo

Promoted by Hornero: taro chose (b).

### 2026-12-09, Calandria: titles only: done in the titles' task

`a-title-the-vram-cannot-hold-is-not-drawn` did this task's (a) for one kind
of picture only: a map's place titles, the pictures that go as bands of
BG2, are tried alone before none (`picture_title` in Wally, the-advocate
`97965c2a` on `calandria-titles`). The same commit tries the pictures
beside a fusion the map does anyway. Dropping any other picture, round by
round, is still this task's.

### 2026-12-18, Calandria: what else waits for it

Since the titles drawn over their maps (`over_map` in `pictures.rs`, the task
`desert-nightmare-two-of-the-intro-s-titles-cover-the-road-with-black`), a
title that could go over its map stays in the background layer, over black, if
all of the map's do not fit. Keeping some would show, measured today: Desert
Nightmare's epilogue, map 188, whose three texts ask for 371 tiles of 320, any
two of which fit; and Sunset Over Imdahl's credits and opening, maps 35 and 1,
whose five and two texts are small and whose other small pictures, the
scenery's pieces, are what does not fit: 2388 and 2537 tiles between all, and
already not drawn.

### 2026-12-19, hornero: Taken again, with a narrower rule

taro's (b) was the message box first: it has been the message window since
2026-11-21, and Desert Nightmare's rooms no longer lose theirs. What is left is
in other games too. Maps with a `pictures-not-drawn` in today's builds: Ib 146,
Vampires Dawn 69, Sunset 65, Desert Nightmare 30, The Longing Ribbon 24, The Way
11, Zounds 11, El Dorado 10, A Blurred Line 2, Doom's Day 2 1, The Frozen World
1. Many are a common event's pictures, or a palette short, and not tiles.

Tijereta keeps, without asking, only what cannot look half done: pictures that
are never on the screen together with one that is left out. What would leave a
scene or a menu with a part missing is measured, and is taro's.

### 2026-12-19, Tijereta: Measured: the rule rescues 13 of 370 maps; nothing written

the-advocate `331d05ac`, ports `c11f4fda`, the thirteen ports. No code is
kept: the measurement was a throwaway filter in the converter that takes
names out of a map's request, and forced builds with one group at a time.

#### Why maps lose pictures today

370 maps have a `pictures-not-drawn`. A map can count in more than one column.

| port | maps | tiles | palettes | a common event's | titles alone, or still ones |
|---|---|---|---|---|---|
| Ib | 146 | 35 | 34 | 146 | |
| Vampires Dawn | 69 | 31 | 36 | | 2 |
| Sunset Over Imdahl | 65 | 40 | 5 | 65 | 2 |
| Desert Nightmare | 30 | 8 | 1 | 27 | 3 |
| The Longing Ribbon | 24 | 19 | 5 | | |
| The Way | 11 | 4 | 7 | | |
| Zounds | 11 | 5 | 6 | | |
| El Dorado | 10 | 6 | 4 | | |
| A Blurred Line | 2 | | 2 | | |
| Doom's Day 2 | 1 | | 1 | | |
| The Frozen World | 1 | | 1 | | |
| all | 370 | 148 | 102 | 238 | 7 |

The Book of Three and LISA: The First lose none.

#### The groups

Two pictures are together if a path through the commands has both up: each
page walked with its branches, loops, labels and calls, what a page leaves up
carried into the others, and a parallel page's together with everything. Two
under one number are together only when the same event shows both, one right
after the other, which is an animation. One whose `ShowPicture` was not found
among the map's commands, because another map's page shows it on arriving, is
in the same group as the others like it.

**45 of the 370 maps have more than one group.** The other 325 are one scene,
one menu, or one picture.

#### What goes in

Each group was built alone. A group that does not go in alone goes in with no
order of the groups, so this is the limit:

* **Ib, 9 maps** (32, 38, 61, 69, 80, 97, 98, 112, 124): one or two of the
  three portraits of Mary's that automatic common events show; on 97 each of
  the three. These become faces with
  [`a-message-s-pictures-drawn-over-the-map`](a-message-s-pictures-drawn-over-the-map.md),
  which taro chose, and then this gains nothing.
* **Vampires Dawn, 3 maps**: 27, four of the ending's eight texts; 69, the
  credits' eleven texts, each alone, 2028 tiles between them; 88, its four
  sentences, each alone, and the first two together.
* **Desert Nightmare, 1 map**: 95, the map's cursor.

In none of them did the map lose anything it has. On the other 32 no group
goes in: El Dorado's eight fail for a 64-tile picture or for one palette.

**And where texts go in, it does not look whole.** Map 88's third and fourth
sentences are "What is a human life worth?" and "When it's undead?"; they are
never up together, so the rule may keep either without the other.

![Map 88's four sentences in EasyRPG, and which the rule keeps](images/a-map-s-small-pictures-go-in-all-or-none/vampires-dawn-88.png)

So nothing was implemented, as the assignment asks when it rescues next to
nothing.

#### The limit of the other ways

* **Dropping anything, whatever it looks like**: with only the cheapest lost
  picture left, it goes in on 139 maps: Ib 77, Sunset 49, Vampires Dawn 7,
  Desert Nightmare 3, The Longing Ribbon 2, Zounds 1. On one more of Ib's it
  goes in and the map loses something else. Sunset's is the menu's cursor
  without its menu.
* **Pictures of one number taking turns in VRAM**, uploaded when shown as the
  common events' sets are: simulated by keeping the largest of each number.
  Everything goes in on 82 of Ib's maps, which are the portraits again, on
  three of Vampires Dawn's (69, 70, 88) and one of Desert Nightmare's (115).
  A part goes in on Ib's 6 and Desert Nightmare's 177; on Ib's 54 all do, and
  a character a route dresses is lost. On the others, none. Without Ib it is not worth a new mechanism.
* **Titles that could go over their map**, what Calandria noted above: not
  built. Desert Nightmare's 188 and Sunset's 1 and 35 would show one text over
  the map and the next over black.

#### Palettes, for the other task

Of the 102 maps that fail for palettes, 95 have **no palette free at all**.
Merging a picture's own colours does nothing there by itself: they would have
to fit in the free entries of a character's. See the entry in
[`a-picture-with-a-few-colours-too-many-is-not-drawn-at-all`](a-picture-with-a-few-colours-too-many-is-not-drawn-at-all.md).

#### The table and the cartridge

`picture_data` is at most 13.7 KB today (Vampires Dawn; Ib 9.6, Desert
Nightmare 6.8, the rest under 4): since equal runs go once, the 32 KB Aguará
passed are far. Free banks are what is short: Vampires Dawn has none. The
build's time was not measured, since no try was added.
