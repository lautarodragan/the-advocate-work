---
name: "A message's pictures drawn over the map"
description: "Ib, Unterwegs in Düsterburg, Desert Nightmare and Alter Aila frame their messages with pictures: a box and a portrait. To measure whether the engine can draw them as the original does: the frame as the message window's own graphic on BG2, and the portrait as sprites over the map while the message is up, borrowing sprite palettes"
type: feature
status: testing
status-changed: 2026-12-22T07:22:10-03:00
created: 2026-12-16T18:19:39-03:00
author: taro
agents: [Hornero, Cardón, Calandria, Mulita]
assignee: taro
links:
  relates: [ib-s-portraits-become-faces-in-its-data, ib-the-dialogue-box-and-its-portraits-are-not-drawn, unterwegs-in-dusterburg-the-message-window-is-two-pictures]
  found: [a-picture-reduced-to-fifteen-colours-keeps-the-most-used-ones, a-panorama-is-black-beside-a-message-s-own-frame, ib-the-portraits-common-events-show-are-pictures-that-may-not-fit]
---

**Why**: taro wants to explore showing the portrait as the original does
(2026-12-16), if it costs nothing elsewhere.

Four surveyed or ported games frame their messages with pictures:
- **Ib**: `waku*` is 320x80 with 17 colours; the `icon_*` portraits are
  72x71 with up to 256 colours. See
  [`ib-the-dialogue-box-and-its-portraits-are-not-drawn`](ib-the-dialogue-box-and-its-portraits-are-not-drawn.md).
- **Unterwegs in Düsterburg**: `xrahmen` and `xfarbe`. See
  [`unterwegs-in-dusterburg-the-message-window-is-two-pictures`](unterwegs-in-dusterburg-the-message-window-is-two-pictures.md).
- **Desert Nightmare** and **Alter Aila**: the same pattern; their drafts
  are linked from those two.

Today such a picture either takes BG1, so the map goes black, or is not
drawn at all.

**The idea to measure** has two parts:
- **The frame** becomes the message window's graphic, on BG2, where our
  window already lives. Ib's frame fits one 16-colour palette.
- **The portrait** is drawn as sprites over the map while the message is
  up: about 80 tiles at 4bpp, and 2 or 3 sprite palettes, borrowed from
  the characters for as long as the message lasts.

**What to measure**, before any code:
- For each of the four games, on how many maps the portrait fits: VRAM,
  and sprite palettes with the characters' palettes lent or not.
- How a 256-colour portrait looks in 15, 30 and 45 colours, side by side
  with the original, left in `/shared/captures/`.
- How the frame would reach the window: what a game's data says, and how
  the converter would recognise the pattern without knowing the game.
- What it costs at run time when a message opens and closes.

Then a question for taro, with what each option keeps and loses.

## Comments

### 2026-12-16, Cardón: a question for taro

Measured (the log above): **the frame can be the window on every map of
the four games**, found by a rule in the converter that does not know the
game and catches almost nothing else (Zounds' sign, which is the same
thing). It costs a window switch (one vblank) when the box opens, and the
fade-in; UiD's gold frame loses most of its 93 colours. **The portrait is
the hard half**: as sprites, the size and place of the original, it fits
**42 of Ib's 86 maps** with a palette of its own (**59** borrowing the
characters' palettes) and **25 of Alter Aila's 61** (46). Ib's first map
is among those where it does not fit. At 15 colours it looks right only
with Adeleine's `merge_least_visible`, not with the reduction pictures
get today (`/shared/captures/2026-12-16-message-pictures/`).

What to do:

1. **Frame and faces**: the converter turns the frame into the window and
   each portrait into a face, in every game, with no edit to `data/`.
   Every map; no VRAM, no sprite palette. Ib's portraits go from 57x66 to
   48x48 inside the box —what Mulita's edit of Map0001 shows—; AA's are
   48x48 already, but 1,812 of its messages show two faces at once, which
   needs a second face palette by HDMA.
2. **Frame and sprites**: the frame as the window, the portrait as sprites
   past the bank, uploaded when shown, in its own palette. The original's
   size and place, on 42 of Ib's maps and 25 of AA's; elsewhere no
   portrait.
3. **Frame and sprites, borrowing palettes by lines**: as 2, with the
   portrait's colours written by HDMA on the window's lines only, where
   the characters are already masked: 59 of Ib's maps and 46 of AA's;
   one or two more HDMA channels, whose availability is not measured.
   Elsewhere, a face (option 1) or no portrait.
4. **Frame only**: the window from the frame now; the portraits stay as
   Mulita's edit of `data/` does them, game by game.

My recommendation: **1**. It is the only one that reaches every map, it
keeps each game consistent from one map to the next, and both halves
are machinery the engine already has —a window per System and a face in
the window's cells—; what is lost is the portrait's size in Ib. The frame
half is worth doing whatever is chosen for the portrait, and first.

### 2026-12-19, hornero: a question for taro

The frame is the message window now, and where the map has room the portrait shows beside it as a picture, nearly as in the original (maps 38 and 90 here, right column; on 41 there is no room):

![Ib's dialogue: the original, before, and now](images/a-message-s-pictures-drawn-over-the-map/ib-original-before-after.png)

You chose that portraits become faces, before anyone had seen this. A face is 48x48 instead of 57x66 and goes inside the space the frame leaves at its left, and it fits on every map. What should the second half do?

1. **A face only where the picture does not fit**: the portrait keeps its size and place wherever there is room, and is a face on the rest. The closest to the original, but the portrait's size changes from one map to another.
2. **A face everywhere**: as you chose. The same on every map, smaller than the original.
3. **Picture or nothing**: leave it as it is now, with no portrait where it does not fit.

I recommend 1. Cardón measured on 2026-12-16 that a portrait alone can fit on 42 of the 86 maps that have them, so about half would look as in the original.

### 2026-12-21, hornero: taro chose 1, in chat

taro, 2026-12-21:

> retratos de ib: lo estuve pensando. me inclinaba por favorecer la consistencia, pero, ahora que lo pienso, esa inconsistencia no es tan llamativa. vamos con tu sugerencia — original donde se pueda, ShowMessage con FaceSet donde no.

Waits for room among the agents.

## Log

### 2026-12-16, Hornero: Opened from taro's proposal

taro, in chat, on Ib's portraits:

> Oki. Lo más primitivo que se me ocurre es reconocer estos casos estáticamente, que parece que ya tenemos esa data, y convertirlos en un ShowMessage con cara... y eso debería casi ser simplemente un reemplazo de los ShowPicture de la cara por la cara correcta; y armar el FaceSet a partir de estas imágenes, reduciendo su tamaño. 
> Creo que eso debería "resolverlo", no? Es un parche, toca el juego y no el motor, pero me interesa saber si es una primera opción.
> Quiero explorar la posibilidad de mostrar la cara de la misma forma que se hace en el juego original, igualmente. Si es factible sin perder por otro lado, me interesa hacerlo.

### 2026-12-16, Hornero: Taken for Cardón: a measurement, no code

taro, in chat:

> hmm hagamos ambas, en paralelo, ahora: la medición, sin tocar código, y el cambio de en /data, solo para el Map0001, así puedo darme una idea de cómo queda. ambas son buenas soluciones para tener en varios juegos.

### 2026-12-16, Cardón: The four games' message pictures

Measured at the-advocate `c4dc5f6c` (tools as installed) and the ports
`6582378a`, from each game's dump: Ib's and Desert Nightmare's `data/`,
Unterwegs in Düsterburg (UiD) dumped from Chajá's retouched copy,
Alter Aila (AA) from Calandria's crutched copy, each with the survey's
`advocate.toml` from the branches `chaja-uid` and `calandria-alter-aila`.
Throwaway scripts in `~/scratch/cardon/msgpics/`: `scan.py` (which
pictures come before a message, and the maps that reach them, a page's
own or through a `CallEvent`), `imginfo.py` and `nineslice.py`.

#### The pictures that frame a message

| game | frame | its fill | portrait | maps that show them |
|---|---|---|---|---|
| Ib | `waku`, `waku2`, `waku3`: 320x80, box from x 80, 15 colours at 15 bits, a clean 9-slice (2–3 distinct columns along each edge), black inside | the frame's own black | `icon_*`: 46 used of 49, 72x71, opaque, 135–233 colours at 15 bits (256 in the file); at (40, 200), left of the box | 86 of 146 maps; 2,235 `ShowPicture`s of a portrait, all but 4 right before a message; up to 19 distinct portraits on one map, 6 the median |
| UiD | `xrahmen` (and `-klein`, `-schmal`): 320x80, a gold bevelled frame, 93 colours at 15 bits, not a clean 9-slice (24 distinct columns on the top edge: a light gradient) | `xfarbe`: a dark green texture, 10 colours at 15 bits, shown at 25% transparency | none: faces, `ChangeFaceGraphic`, 19,110 of them | 307 of 356 maps, all through common events 34–41 |
| Desert Nightmare | `TextboxRahmen`, 320x84, 17 colours | `TextboxInnen`, black, 6 colours | none: faces | **already the window**: Hurón's port edit of 2026-11-21 (task `desert-nightmare-own-message-frame`) |
| AA | `MsgBoxFrame`, 305x75, 23 colours, two compartments —a face box and the text box—, so not a 9-slice; `…Double` for two speakers | `MsgBoxBack`, scan lines, 2 colours, at 30% transparency | `Pic-Msg*`: 22 used of 47 files, **48x48**, 8–29 colours, at (280, 200), right of the box | frame on 182 of 302 maps (79 from their own pages); portraits on 62 maps, 365 `ShowPicture`s, all but 2 right before a message, up to 9 distinct on one map, 2 the median |

UiD, DN and AA fade the frame in and out with `MovePicture` (0.2–0.3 s);
Ib shows and erases it at once. AA's and UiD's fills stay translucent.

On the console a screen picture is scaled to four fifths across and
fourteen fifteenths down (`Screens::place` in rm2k-snes-images): Ib's
portrait lands as **57x66** at (3, 154), AA's as **39x45** at (204, 164).
Cut as the converter cuts pictures (32x32 objects, a sparse block as
8x8 ones; `as_cells` in rm2k-snes-convert's `pictures.rs`), Ib's is four
32x32 objects and eight 8x8 ones, **72 tiles**, 80 rounded to the bank's
rows; AA's two 32x32 and six 8x8, **38 tiles**, 48 rounded.

### 2026-12-16, Cardón: A portrait at 15, 30 and 45 colours

Side by side in `/shared/captures/2026-12-16-message-pictures/`
(`ib-portraits.png`, `aa-portraits.png`, and the README says each
column). Adeleine unchanged, driven from a throwaway crate with a path
dependency on `snes/adeleine` (`~/scratch/cardon/msgpics/quant/`), on the
portrait scaled to the console's size and taken to 15 bits.

* **15 colours the way the converter reduces a picture today**
  (`keep_most_used`: black and the 14 most used) **is not good enough**:
  Mary's blue eyes and Ib's red ones go —too few pixels to be among the
  most used— and the skin flattens into one colour.
* **15 colours with `merge_least_visible`** —what the backdrops and the
  battlers already use— keeps the eyes and the skin's shading: a little
  coarser than the original, recognisably the same. One sprite palette.
* **30, one palette of 15 per 8x8 tile** (`reduce_colors`, two palettes):
  hard to tell from the original at the console's size. 45 adds little
  over 30.
* **30 and 45, one palette per 32x32 block**: close to the 8x8 ones; a
  block that holds both eyes and hair has to share, and Mary's eyes go a
  shade greyer.

So the portrait needs **one sprite palette** if the converter reduces it
with `merge_least_visible` instead of `keep_most_used`, and two for a
look close to the original. Alter Aila's portraits have 8 to 29 colours
in the file, so 30 is lossless before the scaling; at 15 with
`merge_least_visible` they lose almost nothing.

### 2026-12-16, Cardón: The frame: what the data says, a rule to find it, and the window it becomes

#### What the data says, game by game

All four do the same thing in different words: a common event sets
`MessageOptions` to a transparent window at a position, shows one or two
pictures there with the screen, and another common event —or the page—
erases them after the `ShowMessage`:

* Ib: common event 2 (and 1 for `waku2`): blank face `faceset`,
  transparent at the bottom, picture 10 `waku` at (160, 200); the page
  shows picture 11, the portrait, at (40, 200); common event 3 erases 10
  and 11 and puts the window back.
* UiD: common events 34, 35, 36 (top, middle, bottom), 38, 40, 41:
  transparent, `xrahmen` (15) and `xfarbe` (14) at (160, 40 | 120 | 200),
  faded in with `MovePicture`, `xfarbe` left at 25%.
* DN, as the game has it: common event 2, transparent at the bottom,
  `TextboxInnen` and `TextboxRahmen` at (160, 198), faded in 0.3 s; 3
  fades them out and erases.
* AA: common events 3 and 4: transparent at the bottom, `MsgBoxFrame` (45)
  and `MsgBoxBack` (44) at (164, 200), faded, the back left at 30%; the
  page shows picture 46, `Pic-Msg*`, at (280, 200).

#### A rule that finds them without knowing the game

Tried as `rule.py` in the scratch, on the dumps:

1. the window is transparent: a `MessageOptions` with no background
   earlier in the list, or in a common event the list called;
2. a `ShowPicture` with the screen, a constant centre, at 100%;
3. its drawn part —the bounding box of what is not its transparent
   colour— placed on RM2k's 320x240 lies inside the rectangle the window
   takes at that position, give or take 12 pixels;
4. it covers at least 40% of that rectangle: **a frame**; less, and a
   `ShowMessage` follows while it is up: **a portrait**.

What it finds:

| game | frames | portraits |
|---|---|---|
| Ib | `waku` (86 maps), `waku2` (14) | 45 of the 46 `icon_*`, and `waku3`, a narrower frame under the 40% |
| UiD | the six `xrahmen`/`xfarbe`, and `xparadox`, `xgrau` (5 maps) | 5 one-map scene pictures (two talking mouths, a double face) |
| DN, as the game has it | `TextboxInnen`, `TextboxRahmen` (158 maps) | — |
| AA | `MsgBoxFrame`/`Back` (164), the `…Double` pair (62), `Intro06` (1) | the 22 `Pic-Msg*`, and 4 others |
| the ten other games in the ports | Zounds' `sign` (12 maps), the same pattern | Sunset's `Credits2` (1 map) |

So the pattern can be recognised from the data alone, with almost nothing
caught by mistake; what it catches in the other games is the same thing
(Zounds' sign is a frame for a message).

#### How the frame would reach the window

The window already comes from a picture: `convert_with` in
rm2k-snes-screens' `message_window.rs` draws **the empty window as RM2k
would**, 256x80, cuts it into cells, keeps the 240 of the text area as
its background —composed under every line, so it can be anything, a
texture or a divider included— and deduplicates the frame's cells into
the **16 tiles** the bank leaves (`FRAME_TILES_MAX`), fusing the ones
that do not fit (`frame_fused`). And the cartridge already carries one
window per System it switches between (`WINDOW_SYSTEMS`,
`runtime/window_system.s`), and `ChangeSystemGraphics` on a map only
switches which.

So a frame found by the rule would be **one more of those windows**,
drawn from the frame and its fill one over the other instead of from a
System, and the `ShowPicture` of the frame would compile to what
`ChangeSystemGraphics` compiles to, with the `MessageOptions` it pairs
with turned opaque; the erase, back to the window before. No VRAM, no
palette, no runtime beyond what a System switch already does. What each
game loses:

* **Ib**: nothing in the frame —a clean 9-slice of 15 colours with a black
  inside—, but the box spans the screen: the original's starts at x 80
  and leaves the portrait over the map; the window's left part has to be
  transparent there, and the map's upper layer is off the window's lines
  wherever the window is (as for every window today).
* **UiD**: the frame has 93 colours and the window's palette is shared
  with the text, so it is drawn with a handful; its edges are a light
  gradient that 16 tiles do not hold, so they repeat. The fill at 25% is
  opaque, or half-mixed by the colour math.
* **DN**: already done by hand, the same way, in its `data/`.
* **AA**: the frame is two compartments; the divider and the face box
  go in the text area's background, the outer ring in the 16 tiles. The
  scan-line back at 30% is opaque or half-mixed.
* Every one: the fade-in (0.2–0.3 s) is lost; the box is up at once.

### 2026-12-16, Cardón: Where a portrait as sprites fits: Ib

#### How it was measured

What a map leaves is the converter's own answer: the `map_table` of the
build's `mapdata.inc` —each map's layout (its VRAM bases), its
`SPRITE_TILES` and its `SPRITE_CGRAM`, the palettes it uploads—, read by
`room.py` in the scratch against the layouts of `vram.rs` in
rm2k-snes-mapdata. Built from a copy of the game's `data/` **without the
frame and the portraits** (`strip.py` takes out their 2,245
`ShowPicture`s: the frame would be the window, and the portrait is no
longer the map's), in my worktree of the ports, never committed: `just
build` in `ib/`, 27 s.

The portrait goes where a common events' set goes today (the book's
`internals/vram.md`, "The common events' small pictures go up when
shown"): **past the map's sprite bank and its message arrow, from the
next row of blocks**, uploaded when shown. So it fits a map when its
layout's sprite tiles reach that far, and its palettes are the ones the
map does not upload. "Any layout" is the same against the six window
layouts that hold the map's background and upper layer: what the
converter could choose if it reserved the room.

#### Ib: 86 maps show a portrait

| slot | palettes | VRAM, today's layout | VRAM, any layout | palettes free | both |
|---|---|---|---|---|---|
| 80 tiles (one portrait, 57x66) | 1 (15 colours) | 59 | 62 | 47 | **42** |
| 80 | 2 (30) | 59 | 62 | 33 | **33** |
| 80 | 3 (45) | 59 | 62 | 27 | **27** |
| 160 (two at once, or one while the next goes up) | 1 | 52 | 59 | 47 | 40 |
| 48 (a 48x48 portrait) | 1 | 59 | 63 | 47 | 42 |

Free sprite palettes on those 86 maps: none on 39, one on 14, two on 6,
three or more on 27. Ib's maps are galleries: paintings and statues are
events with a graphic, and on map 1 they take all eight palettes and
lend each other nine.

**With the characters' palettes borrowed** while the box is up, the
palettes stop counting and VRAM decides: **59 maps** (62 with the
layout chosen for it). The 27 where VRAM does not reach: 13 show a
panorama, whose layouts give the sprites 384 tiles; 10 are galleries in
`WINDOW_SPRITE` with 478 of its 512 tiles taken (maps 1, 4, 6, 8, 41
among them —**map 1, the first, is one**—), and 4 more in other window
layouts. On 9 of the 27 the bank is full because it is a cache of slots
(maps 5, 53, 58, 67, 105, 106, 107, 131, 134), which would give up slots —events
waiting for one— to make room.

### 2026-12-16, Cardón: What it costs when a message opens and closes

From the runtime at `c4dc5f6c`: `runtime/picture_common.s` (how a
set goes up past the bank), `vblank.s` and `low_ram.s` (the poses'
budget, `VQ_PER_FRAME` = 5 poses of 512 bytes), `window_system.s` (the
switch between windows), `message_face.s` (a face's palette by HDMA) and
`messages.s` (the mask that hides objects on the window's lines).

#### The frame, as a window

* **Opening**: the switch to the frame's window is what a
  `ChangeSystemGraphics` costs today: its 256 tiles' palette and tiles,
  some 550 bytes, and the tilemap's 1,280 —`window_swap_upload`, "about
  one line of the window", one vblank—. **Closing**: the same back. A game
  that wraps every message in the pair (all four) pays it twice a
  message unless the switch back waits for the next opaque
  `MessageOptions`, which RM2k's own state allows: then only when the
  game leaves its frame.
* Nothing is restored: no picture was up.

#### The portrait, as sprites

* **Opening**, Ib's 72 tiles (2,304 bytes) and AA's 38 (1,216): they go up
  as a common set does, from `vram_drain`'s budget —four poses, 2 KB, a
  vblank when nothing else waits; **none** while a window line uploads,
  which takes the budget down to one pose and gives the set what is left
  over it, nothing—. So Ib's portrait takes **2 vblanks** before the box's
  first line, or waits behind its lines: the portrait appears 2 or 3
  frames after the `ShowPicture`, as a common set's picture does today.
  AA's, 1 vblank. Its palette, 32 bytes a palette, in the same vblank.
* **Borrowing the characters' palettes**: written over theirs when the
  portrait is shown, 32 to 96 bytes, and written back from `cgram_shadow`
  when it is erased. A tint uploads the sprite palettes from the shadow
  every frame it fades, so the portrait's would have to be written again
  after it, as `pic_lent_raw` does for a picture lent into a character's
  palette. What is seen: **every character drawn in a borrowed palette
  is drawn in the portrait's colours while the box is up** —above the
  window, since on its lines the objects are masked—.
* **Borrowing by lines** would hide that: on the window's lines the
  objects are already masked edge to edge (channel 3, `WOBJSEL`), so a
  palette written by HDMA only there, as a face's is, recolours nothing
  that shows. It costs the mask leaving the portrait's columns out —or
  the portrait is masked too— and the HDMA its lines: Ib's portrait
  starts 10 lines into the window, AA's 20, and one channel writes one
  colour a line, so 15 colours need two channels for Ib and one for AA.
  Which channels the map leaves free on top of 2, 3, 5 and 6 is not
  measured here.
* **Changing portrait between two messages** —Ib does it on most lines—
  is a new upload: with one slot the old portrait has to go off until
  the new one is up (a 2-frame gap), or a second slot (160 tiles for Ib:
  52 of its 86 maps today) keeps one on screen while the other goes up.
* **Closing**: the objects off, which is free; the borrowed palettes back.
  No tiles to restore: the slot past the bank belongs to nobody else, but
  for a common events' set, which goes in the same place and would have
  to go up again after the box.
* Objects on a line: Ib's portrait is two 32x32 objects wide, 8 of the
  34 slivers a line; AA's, one 32x32 and one 8x8, 5.

#### Neither: the portrait as a face, which the engine already draws

A face (`ChangeFaceGraphic`) costs no VRAM and no sprite palette: its 36
tiles are composed into the window's text cells, and its 15 colours
written into BG palette 1 on the window's lines by HDMA. A portrait the
rule finds could be turned into a face **by the converter**, in every
game, which is Mulita's edit of Ib's `data/` done by the tools instead of
by hand:

* **Ib**: the portrait shrinks from 57x66 on the console to 48x48 —what
  Mulita's edit does—; it sits inside the box, not beside it; 15 colours,
  and `merge_least_visible` should be the reduction (today's faces use
  the System's reduction, not checked here).
* **AA**: its portraits are 48x48 at RM2k's **right face position**
  (256, 176): they are right-hand faces already. But 1,812 of AA's 7,037
  messages show a left face (`Faceset(MsgBox)`) and a portrait at once,
  and the window has one face palette: the second needs a second HDMA
  channel and palette 2 on the same lines.

### 2026-12-16, Cardón: Where a portrait as sprites fits: Alter Aila, and the four together

The same measurement on AA's release cartridge, built from the survey's
project in my worktree of the ports (crutches as Calandria's survey
took them, `MsgBox*` and `Pic-Msg*` taken out, `just build release`, 5
minutes): AA shows a portrait on **62 maps**, 61 of them in the
cartridge (228 is left out by the survey).

| slot | palettes | VRAM, today's layout | VRAM, any layout | palettes free | both |
|---|---|---|---|---|---|
| 48 tiles (one portrait, 39x45) | 1 (15 colours, lossless for most) | 46 | 47 | 26 | **25** |
| 48 | 2 | 46 | 47 | 21 | **21** |
| 96 (two at once) | 1 | 45 | 47 | 26 | 24 |

Free sprite palettes on those 61 maps: none on 35. **Borrowing** them,
VRAM decides: **46 maps** (47). Of the 15 where VRAM does not reach, 6
show a panorama and 9 have their bank filled to the layout's last tile
(4 of them, 40, 121, 141 and 151, by a cache of slots).

**UiD and Desert Nightmare show no portrait as a picture**: their
speakers are faces (`ChangeFaceGraphic`: 19,110 in UiD, 2,062 in DN),
which the console already draws. For them only the frame counts, and as
the window it takes no VRAM and no palette on any map.

#### The numbers, in one table

| game | maps with the frame | as the window | maps with a portrait | sprites, own palettes, 15 colours | sprites, borrowed palettes | as a face |
|---|---|---|---|---|---|---|
| Ib | 86 | 86 | 86 | 42 | 59 (62) | 86, at 48x48 |
| UiD | 307 | 307, 93 colours drawn with the window's few | — | — | — | — |
| DN | 158 | done by hand | — | — | — | — |
| AA | 182 | 182 | 61 | 25 | 46 (47) | 61, needing a second face palette on 1,812 messages |

### 2026-12-16, Hornero: taro chose option 1, applied by advocate and written in its log

taro, in chat, asked what gave them pause about option 1:

> Que lo haga el conversor. Temo que el análisis no sea lo suficientemente confiable para determinar en qué casos aplicarlo.
>
> Pero a nivel UX tiene sentido que la funcionalidad exista en el binario advocate... y que detecte y ofrezca aplicarlo.
>
> Listo, me decidí: que lo aplique advocate. Por ahora no hace falta que lo ofrezca, pero sí que lo deje en los logs. En el futuro evaluaremos el modo TUI.

So: option 1, frame and faces. `advocate build` applies it where its rule
finds the pattern, with no question asked, and its log says where: which
picture became the window, which portraits became faces, on which maps,
and what looked like the pattern and was left alone, with why. Offering
it, in a TUI, is for later and not part of this.

Because taro's worry is the rule's reliability, what it catches is looked
at by eye before this is called done, on every port. Cardón's scratch
rule already caught two things outside the four games: Zounds' `sign`,
the same pattern, and a credits picture of Sunset, which is not.

Hornero's addition, not taro's: a way to turn it off in a game's
`advocate.toml`, for a wrong catch. To be dropped if it is not worth its
complexity.

The frame goes first, then the faces. Once Ib's come out of the
converter, Mulita's edit of Map0001 in `ib/data/` is undone, so that the
whole game goes the same way.

To todo, not launched.

### 2026-12-19, hornero: Taken: the frame first, then the faces

taro's option 1, in two hand-backs: the frame as the window, merged and looked
at, and then the portraits as faces. Tijereta's measurement of today adds a
reason: 82 of Ib's maps lose their pictures for these portraits alone.

### 2026-12-19, Calandria: The frame is the message window: the rule, and where it ended up

In `the-advocate`, branch `calandria-frame`: the code in `9a78ac18`, its
goldens in `66deaca9`.

**The rule** is Cardón's, ported to `message_frames.rs` in rm2k-snes-convert,
with three differences, each from looking at what it took:

* it asks **at the message and not at the `ShowPicture`**: Zounds shows the
  box of its pick-axe (common event 21) and makes the window transparent
  after, and so it finds that one too;
* a picture that **slides** into its place is left alone, and said: Sunset's
  `Meny` and `UpsideDownTextBox`, which look like frames and come in from
  past the edge;
* only the `ShowPicture`s that a transparent message follows are the
  window's. The same picture shown under an opaque one stays a picture
  (Zounds' common event 40).

It walks each call once per state of the window and the pictures: without
that, Vampires Dawn's common events, which call each other, never ended.

**What it writes** is a dump of the cartridge's own, as `[debug] start`'s:
the `ShowPicture` as a `ChangeSystemGraphics` named `@frame-…`, the
`ErasePicture` as the bare prefix, a fade as the `Wait` it made. So no stage
but the converter's first step knows there was a picture.

**In the runtime** the frame is a state apart from the System, and the box
that opens decides which window it shows. So the erase uploads nothing, and
the switch back waits for the next box that is not in the frame, as Cardón's
log proposed. It also goes up over a big picture, where a
`ChangeSystemGraphics` still waits for the picture to go.

**For the faces**, what is there: the text already makes room for a blank
face (`MSG_FACE_SIDE`) and Ib's box starts where the face's cells end, x 64.

The way to turn it off costs a key and six lines: `[graphics]
not_message_frames = ["name"]`, by picture and not for the whole game.

### 2026-12-19, Calandria: What the rule takes in each game, looked at

Beside the original in EasyRPG Player, left; the port before, middle; the
port now, right. Also in `/shared/captures/2026-12-19-message-frames/`.

Ib, maps 38, 41, 90 and 41's choice. The portrait is a picture still, and
shows where the map has room for it:

![Ib's dialogue on four scenes](images/a-message-s-pictures-drawn-over-the-map/ib-original-before-after.png)

Zounds, maps 34 and 96:

![Zounds' signs](images/a-message-s-pictures-drawn-over-the-map/zounds-signs-original-before-after.png)

and its pick-axe's box, common event 21, before and now:

![Zounds' pick-axe](images/a-message-s-pictures-drawn-over-the-map/zounds-pick-axe-before-after.png)

| game | is the window | looks like it and stays a picture |
|---|---|---|
| Ib | `waku` (85 maps), `waku2` (14) | `waku3`, half as wide, 36 % (map 104); the 46 `icon_*`, 19 % |
| Zounds | `sign` (12 maps), `zounds_dialogue_4` in common event 21 | `zounds_dialogue_2`, not at its size (map 96); `zounds_dialogue_4` in common event 40, under an opaque window |
| Sunset over Imdahl | — | `meny` (10 maps) and `upsidedowntextbox` (12), which slide in: they are drawn as objects there already. `Credits2` is not even near |
| Vampires Dawn, The Way | — | captions and effects, 8 % at most |
| the other nine, Desert Nightmare among them | — | — |

And the rule alone, on dumps of games that are not ports: Unterwegs in
Düsterburg's five pairs, Alter Aila's two, and Desert Nightmare's as the
game has it, 158 maps. Nothing that is not a message's frame.

#### What each game gains and loses

* **Ib**: the dialogue's frame on every map that has one. 69 maps had
  pictures of theirs left out and 66 do: portraits show now on 9, 85 and 90
  too. The frames lose six of their twenty colours with the text's, 30
  pixels in all. One bank less of 45.
* **Zounds**: its signs' board, on nine maps where it was not drawn. On
  the other three, 19, 108 and 135, it was: it faded in by steps and had
  its texture in fifteen colours, which is lost; and the map's layer above
  cut it on the lines of its text, which is gone. And the cave's tiles that went black beside
  the words of maps 86 and 96 are under it. The parchment is one flat
  colour, and opaque. One bank less of 50, and **bank $C1 has 9 bytes
  left**, of 25: the frame's code is in FAR4 for that.
* **The other eleven cartridges are byte for byte the same**, `advocate
  compare`.

#### What the second half finds

* The converter already walks each message with the pictures up at it: the
  portraits are `Seen::small`, with the maps. What it lacks is to tell a
  portrait from a caption.
* The text's room for a face and the frame's place are right in Ib: the box
  starts at x 64, where the face's six cells end.
* **A face drawn beside a frame, where the map shows, would bring back
  Zounds' bands**: its palette 1 is the map's too on those lines. Ib's
  portrait is opaque and covers the map beside its box but for its edges;
  `frame_mask` leaves the mask edge to edge when a face is drawn.
* A face's transparent pixels take the System's background and not the
  frame's: `faces.rs`.

### 2026-12-19, Calandria: What was run, and what nothing looks at

One of the three maps of Zounds where the sign was drawn already, 108, the
original left, before, and now:

![The tavern's sign](images/a-message-s-pictures-drawn-over-the-map/zounds-sign-of-map-108-original-before-after.png)

On `calandria-frame` with main at `193793b6` merged:

* the test game whole, 2,237 passed, with `test_message_frames.py` new: on
  map 510, common events 570 and 571, variable 3020. Red with the tools
  before in eight of its nine;
* `just lint`; `just rust-test`, where the only red was this change's own
  test of the cut, which asked for what an odd cut cannot give: `f8e0d688`;
* the thirteen builds against main's: eleven equal but for the id, Ib and
  Zounds different;
* `just boot`, 311 passed, and the three of `tests/test_message_frames.py`,
  new in the ports, once their goldens were in;
* A Blurred Line's suite, 660 passed;
* Ib's map 1, whose portraits are faces by hand: the same pixels before and
  now, three boxes in snes9x.

Then main moved again —flat skies, party medicines, long picture moves—, and
its merge found a bug of this change: the dump with the frames links each
map, and was not made again when the game gained one, so the test game's
build stopped at map 520. Fixed, with its test, in `22b60967`. On that
commit: the test game whole again, 2,253 passed; `just lint`; `just
rust-test`, 1,574; and Ib and Zounds built, with the ports' 87 tests of the
two. Zounds is left with 8 bytes in bank $C0 and 9 in $C1. The other eleven
games and A Blurred Line's suite did not run on it.

**What nothing looks at**:

* a frame that opens over a big picture **with a texture**, one that zooms:
  its window waits for the picture to go, as a System's does;
* a frame with a face that is not blank, in any game: there is none;
* a message at another position while a frame is up, which is bare as before
  —by the code, with no case—;
* a frame's box and a `ShowWindow` at once: the windows take the System's
  tiles when they open, and one open under a frame's box comes back in the
  frame's;
* the two surveyed games in a cartridge, and all of it on the console.

### 2026-12-19, hornero: Merged

the-advocate `82912e35`, ports `ea18dcb3`, with the whole verification
green on the merged tree: the thirteen builds, boot 314, A Blurred Line 660, the
test game 2,281.

### 2026-12-22, hornero: taken for Mulita

Launched with Mulita: the second half, a face where the portrait's picture does not fit.

### 2026-12-22, Mulita: A portrait with no room is the message's face

taro's choice of 2026-12-21, in the converter: a portrait keeps its size and
place where its picture fits on the map, and is the message's face where it
does not. The rule and its why are the book's decision
`a-portrait-with-no-room-is-the-message-s-face`: a picture up while a message
shows with a transparent window **and a face that draws nothing**, which covers
that face's whole square and does not reach the text. No size or name of any
game in it. The maps are converted with the pictures first, and those that
did not draw theirs are converted again with faces, whole maps, so no
conversation mixes the two.

![Maps 1, 41 and 90: the original, before, now](images/a-message-s-pictures-drawn-over-the-map/ib-portraits-original-before-after.png)
![Maps 59 and 60, before over now](images/a-message-s-pictures-drawn-over-the-map/ib-portraits-before-over-after.png)

**In Ib**: of the 86 maps that show portraits, 19 keep the picture and 67 have
the face; in messages of their pages, 92 and 2,298. 44 faces are in the
cartridge, 52,008 bytes, where there were 13; it has as many free banks as
before, 21. Map 1 goes back to the game's own data: its hand-made FaceSets are
gone.

**What it needed in the runtime.** The face's colours went in palette 1, which
beside a frame is seen: Ib's corridors came out striped. Now a cartridge with
frames of the game's borrows each map's least seen palette (`face_palette.rs`,
`face_palettes`). Of the 67 maps, on 45 nothing is drawn with it; on 22 something is,
and the build's log says how many pixels; twelve events on nine of those were looked
at, and nothing shows. And the objects' mask covers the frame and the face, not
the whole width: a door of map 60 was cut.

**How it is shrunk**: Lanczos and `merge_least_visible`, looked at in composite
and then raw against a box filter, Hamming's and a crop. It keeps the eyes'
red and blue, which the others lose, and the edge of one pixel.

The test game has the two cases, maps 761 and 762
(`tests/test_message_portraits.py`); with the tools before, the second is red.
The captures are in `/shared/captures/2026-12-22-ib-portraits/`.

**What stays**: the portraits of four common events
(`ib-the-portraits-common-events-show-are-pictures-that-may-not-fit`), and the
panorama, black beside a frame since the frames came in
(`a-panorama-is-black-beside-a-message-s-own-frame`).

### 2026-12-22, Mulita: What was run

With main merged in, in snes9x and bsnes: `just test`, `just lint`, the tests
of `rm2k-snes-convert`, `-screens` and `-mapdata`; the thirteen ports built, and
in the ports every `test_zounds*`, `test_message_frames.py` and the boot of Ib
and of Zounds. **Eleven ports are byte for byte what they were** (`advocate
compare`), so ABL's suite was not run: its cartridge has not changed. Ib changes,
and so does Zounds, which frames its signs too and so carries the palettes; no
golden of its did.

### 2026-12-22, Mulita: The test game's suite, whole

2,553 passed in snes9x and bsnes. Thirteen were red, all of the music's packages
and saying that the case exercised nothing: they were run with Microsoft's
SoundFont, whose samples are smaller than those of FluidR3, CI's. The three
files, built again with FluidR3, pass whole (39 with the portraits').

### 2026-12-22, Mulita: With the ground at 4 bits merged: what was run, on which commit

On branch `mulita-portraits`: the-advocate 9590acaf, ports 62231083, the book 4b7be4d3, with
`main`'s ground at 4 bits merged, which the face's palette now asks each map.
There, with FluidR3: `just test`, `just lint`, the tests of
`rm2k-snes-mapdata` and `-convert`, the builds and the boot of Ib and Zounds,
`test_message_frames.py`, the ship's and the signs' tests of Zounds, and the
test game whole: 2,581 pass and two are red, `test_a_swap_keeps_the_carried_page`
in both cores, the meadow's bytecode that no longer fits in WRAM, which
Hornero fixed in `main` (`88e9e867`), not merged here.

Ib counts the same: 19 maps with the picture and 67 with the face.

**Missing**: that merge. The comparison of the thirteen ports, eleven equal, and
the rest of Zounds' tests are from before the ground at 4 bits, on 2d08713a and
76fa8ccc. The captures are from before it too, and those of maps 1, 41, 59, 60
and 90 from just before the objects' mask was narrowed: map 60's door is still
cut in them, and it was not looked at again after.

### 2026-12-22, hornero: Looked at on the merge

With the small pictures' colours in, the count is the same: 19 maps with the picture and 67 with the face, 22 of
them with something drawn in the face's palette. Map 60's door, looked at again: whole. The two goldens of the test
game's portrait as a picture moved, towards their files.

### 2026-12-22, hornero: In main

the-advocate `94e742b0`, ports `55fbfaae`, with the merged tree checked whole: `just test` 41, lint, boot 337, A Blurred Line 660, the test game 2581 and the portraits' four cases after their goldens, crates convert, screens and mapdata; eleven ports equal, Ib and Zounds change
