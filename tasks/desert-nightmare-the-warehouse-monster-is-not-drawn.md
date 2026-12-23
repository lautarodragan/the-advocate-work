---
name: "Desert Nightmare: the silhouette coming down from the warehouse's cabinet is not drawn"
description: "On map 28, the warehouse's last room, the silhouette that comes down from the cabinet before the monster's battle is a small picture with no sprite tiles to spare, and the scene plays without it; map 21's shadow is drawn since 2026-11-21"
type: bug
status: done
status-changed: 2026-12-06T23:50:40-03:00
created: 2026-11-21T01:52:09-03:00
assignee: taro
author: aguara
agents: [Aguará]
game: desert-nightmare
links:
  found-in: [desert-nightmare-the-screen-goes-black-before-the-first-monster]
  relates: [a-map-s-small-pictures-go-in-all-or-none, desert-nightmare-interiors-painted-now-that-the-box-is-a-window]
  found: [desert-nightmare-the-warehouse-silhouette-lands-beside-the-skylight]
---

Seen by Aguará on 2026-11-21, closing
[`desert-nightmare-the-screen-goes-black-before-the-first-monster`](desert-nightmare-the-screen-goes-black-before-the-first-monster.md),
with the-advocate at `aguara-dn-black` (from `a537d967`) and the ports at
`aguara-dn-black` (from `d17237a`).

**What is seen**: in the warehouse's last room, map 28, after "None of the
doors lead out...", the room stays as it is for six seconds and then the
battle animation: RPG_RT shows over it a dark silhouette coming down from
the cabinet, a few pixels every half second (`LagerhausDach_Szene2` to `4`,
picture 1, at 50 %), and a piece of the cabinet (`LagerhausDach_Szene1`).
The same on the entrance, map 21: RPG_RT shows a shadow crossing the room
(`Lagerhaus_Szene2` and `3`, with the map). Until that task the screen
went black instead.

**Why**: they are small pictures now —a few objects each— and the maps
have no room in their sprites: map 28's sprite bank takes 256 of its 256
tiles with its characters, and not even the 4 tiles of the green marks
(`Interaktion`) fit. The converter's log says it as "WARNING, the pictures
'TextboxInnen, TextboxRahmen, Interaktion, …, LagerhausDach_Szene2, …'
aren't drawn here". `LagerhausDach_Szene1` and the cabinet's piece of map
21 are a scene's, and accepted without being done: see "whether it stays"
in `rm2k-snes/convert/src/map_pictures.rs`.

**What could make room**: a picture shown only while a page runs could
take the tiles of what that page hides or of a cache slot; or the map's
pictures could go in without the ones that never fit —see
[`a-map-s-small-pictures-go-in-all-or-none`](a-map-s-small-pictures-go-in-all-or-none.md)—,
though on map 28 that alone does not make room.

## Comments

### 2026-11-29, Aguará: a question for taro

Map 28's silhouette (and its three green marks) need a sprite palette of
their own, and the map's eight are taken: seven by its characters and one
by the battle animation's box. Every way I found loses something seen:

1. **Join two characters' palettes** (as the inn's gold window does): the
   glass, `Charakter2:0`, with the monster's and another's (`Charakter2:4`,
   `Charakter3:5`) —4 colours lost, 24 of their 2896 pixels (0.83 %) in
   another colour—. It needs two lossless changes in Wally too: slots or a
   cache tried before dropping the pictures, and the picture's 9 tiles
   packed beside the cache's blocks, so the cache keeps 10 slots, as many
   events as are ever in view. The silhouette and the marks come back; the
   characters lose a shade here and there.
2. **No battle animation on map 28**: the glass breaking ("Durch Glas") is
   not drawn, and its palette and 64 tiles go to the pictures —probably
   with the cache intact—. The silhouette and marks come back; the glass
   breaks with its sound only.
3. **Leave it**: the room stays still six seconds, as today.

My recommendation is 1: the colours lost are hard to see, and the two
Wally changes are worth having anyway. If 1, I would show the scene side
by side with the original before merging.

### 2026-11-29, taro: a comment

> > My recommendation is 1: the colours lost are hard to see, and the two Wally changes are worth having anyway. If 1, I would show the scene side by side with the original before merging.
>
> Let's do that.

### 2026-11-29, Hornero: 1, to todo

Option 1, then: join two characters' palettes, with the two lossless
Wally changes. Back to `todo` until an agent is launched for it; whoever
takes it shows the scene side by side with the original before merging.

### 2026-12-05, Aguará: a question for taro

Map 28's silhouette is drawn with option 1 (captures in
`/shared/captures/2026-12-04-dn-warehouse/`), and the palette join is
limited to pairs that move 1 % of their pixels or less, so that only map
28 changes. Without that limit, the same rule —join two characters'
palettes when a map's own pictures have none left— reached other games:

* Sunset Over Imdahl, maps 28, 34, 39 and 63: 3.5 to 12.5 % of the
  pair's pixels in another colour.
* El Dorado, map 5: three joins, 2.6 to 6.5 %.
* Zounds, map 2 (0.5 %, the record player's picture) and map 109 (5.6 and
  17 %).

Some of those still did not draw their pictures (Sunset's 28 and 34,
Zounds' 109: their log still says the pictures need a palette more, the
reason not measured), and the rule now refuses those. The options:

1. **Keep the 1 % limit**: only what you chose for map 28.
2. **Raise it** for some of those maps, after seeing each one side by side
   with the original: I would measure which actually draw their pictures
   and capture them.

My recommendation is 1 for now, and 2 only for a map where a missing
picture is noticed while playing. And a separate one: the silhouette lands
beside the skylight; that is its own draft,
`desert-nightmare-the-warehouse-silhouette-lands-beside-the-skylight`.

### 2026-12-05, taro: keep 1 %

> me parece bien

Answered in the chat, to keep the limit at 1 %.

### 2026-12-05, Hornero: 1 % stays

The join keeps its 1 % limit, as merged (the-advocate `1d57d396`); nothing changes.

## Log

### 2026-11-22, Hornero: map 21 draws its shadow, map 28 still not

At the ports `89f77b4` and the-advocate `0ae40e0a`, the release's
`converter.log`: map 21 now carries `Lagerhaus_Szene2` ("the pictures
'Lagerhaus_Szene2, Kartencursor', 4 objects in 4 tiles from 128"), but map
28 still warns "the pictures 'Interaktion, …, LagerhausDach_Szene2, …'
aren't drawn here: with their 9 tiles the map fits no VRAM layout". The
silhouette coming down from the cabinet is still missing.

### 2026-11-22, Hornero: to todo, retitled

taro: the monster shows now, so the title names what is still missing,
map 28's silhouette. To be taken up with Hurón's
[`desert-nightmare-interiors-painted-now-that-the-box-is-a-window`](desert-nightmare-interiors-painted-now-that-the-box-is-a-window.md),
which changes what map 28's sprites have to share.

### 2026-11-29, Aguará: measured; what is left loses something seen

At the-advocate `e9c2f5fe` plus my branch `aguara-dn-pictures` (nothing of
this in it: the trials below were a local patch, kept in my scratch
folder) and the ports `e1fba762`, with Hurón's interiors merged —map 28
is painted now—.

#### What map 28's sprites hold

The release's sprite bank, 256 tiles of 256, in 32x32 blocks of 16 tiles:
the hero's block, a cache of 11 slots (the converter gives it every block
left, `wanted` is 11: 7 still poses and 4 events of their own), and the
battle animation's box, 64 tiles from 192, for `ShowBattleAnimation` 3
("Durch Glas", the glass breaking, on event 22) in the same scene. By
where they start, at most 10 events are on screen at once. The pictures
—the silhouette `LagerhausDach_Szene2` to `4`, pure black at 50 %, and the
three green marks `Interaktion`, three greens— are 37 8x8 objects in 9
tiles, and one palette, which they need of their own: their transparency
tints their palette.

#### Two walls, one behind the other

1. **The tiles.** `convert_fitting` in Wally drops the pictures as soon as
   the map does not fit with them in plain mode, before trying slots taken
   in turns or a cache: an order from 2026-10-02, the day before the cache
   existed. Trying those first when nobody waits (a patch of a dozen
   lines) moves map 28 past the tiles... and onto the palettes: "the map
   uses 7 sprite palettes and the battle animation's box one and they need
   1 more". On its own it draws nothing more in Desert Nightmare (map 48's
   `Interaktion` stops at the same wall), so it is not committed.
2. **The palettes**: eight, seven the characters' and one the box's. With
   two characters' palettes joined into one (`join_two`, what the inn's
   gold window already does), the cheapest pair is `Charakter2:0` with
   `Charakter2:4` and `Charakter3:5`: **4 colours lost, 24 of their 2896
   shown pixels (0.83 %) drawn in another colour**. The palettes then fit,
   but the cache falls from 11 slots to 7, because the 9 tiles are put at
   tile 128 and spoil a whole band of four blocks; 7 slots for 10 events in
   view is three that wait for one. Putting the picture's tiles in the
   free columns of a band —four tiles a row beside three blocks, 16 tiles,
   enough for 9— would leave 10 slots, as many as are ever in view: that
   is Wally's packing to improve, and it loses nothing.

Measured on the same build, the palette join would also let the map cursor
(`Kartencursor`) in on maps 16, 20 and 180 (2 to 4 colours, 3 to 8 % of the
joined pixels): not part of this task, said for whoever takes the cursor's
draft.

### 2026-11-29, Hornero: to todo with option 1

taro chose option 1: join two characters' palettes and the two Wally
changes, the scene shown side by side with the original before merging.

### 2026-12-04, Hornero: queued

At taro's request; it waits for an agent free, and for no merge in
particular.

### 2026-12-04, Hornero: what it waits for

Aguará's `the-maps-pictures-are-converted-one-after-another`: the converter's pictures.

### 2026-12-04, Hornero: taken for Aguará

What it waited for is merged and pushed (the-advocate `f3247938`).

### 2026-12-05, Aguará: drawn, with option 1

At the-advocate `f3247938` and the ports `8ea6b97f`, on branches
`aguara-resources` of both (and of the book).

#### What changed, in two commits of the-advocate

1. **Lossless, `7441553b`**: Wally tries slots that lose nothing —shared
   slots, or a cache nobody waits for— before dropping a map's pictures
   (`slots_with_pictures`), only if the pictures do go in and the sprite
   bank comes out no longer than without them (`no_bigger`: past the bank
   go the common events' small pictures and the message arrow; without
   that check Zounds' map 60 drew its sign and lost the record player's
   pictures). And pictures of 8x8 objects alone, sixteen tiles or fewer,
   go four to a row beside the last row of blocks (`narrow`, which the
   converter applies to their objects' tiles when the answer says so).
2. **Looks, `29dcacf1`**: when a map comes out without its own pictures,
   Wally converts it once more joining two characters' palettes for them
   (`join_for_pictures`), and takes it only if they go in, each pair moves
   no more than 1 % of its pixels (`JOIN_FOR_PICTURES_PERCENT`), nothing
   else is lost and the bank is no longer. Never for the common events'
   copies.

Map 28 now: a cache of 10 slots for never more than 10 events in view,
the pictures' 9 tiles from 140 beside the blocks, `Charakter2:0` with
`Charakter2:4` and `Charakter3:5` in one palette (24 of their 2896 pixels
in another colour), the box at palette 6.

#### What else it changes, measured

Every port and ABL built before and after each commit, ROMs and
`converter.log` compared:

* Commit 1 changes only Desert Nightmare and ABL. Desert Nightmare: map
  27's green marks and the map cursor on maps 27, 36, 51, 78, 92 and 125
  are drawn, and the cursor goes narrow on 114 maps. On map 51 the
  cursor's palette is the one the message arrow took, so the arrow stays
  in the window's cells (its log line; map 47 gets its arrow's objects
  back). ABL: map 285 draws its "Ready" picture, its cache from 26 slots
  to 22 with never more than 13 events in view.
* Commit 2 changes only Desert Nightmare's map 28.

#### Seen

Side by side with RPG_RT (2015 runtime in Wine, start moved to map 28 in
a copy of the game), before and after, in
`/shared/captures/2026-12-04-dn-warehouse/`. The silhouette comes down at
50 %, as in RPG_RT, **but some twenty pixels left of and above the
skylight** RPG_RT shows it on: it is a screen picture, which the console
scales four fifths across, on a room of RM2k's one screen. A draft:
[`desert-nightmare-the-warehouse-silhouette-lands-beside-the-skylight`](desert-nightmare-the-warehouse-silhouette-lands-beside-the-skylight.md),
and the book's known issue says that instead of this task's.

#### The test

`test_the_silhouette_comes_down_from_the_cabinet` in the ports'
`tests/test_desert_nightmare_first_monster.py` (`8c4b1d05`): a picture
shown in the roof scene and the screen changed where it comes down. Red
with commit 1's cartridge, green with commit 2's.

### 2026-12-05, Aguará: to testing

With this branch's `advocate`: `just test`, `just lint` and `just
test-game` in the-advocate (SoundFont FluidR3), ABL's `just tests`, and
the ports' `just build` and `just boot` (the new test among them), all
green; the crate tests of `wally` and `rm2k-snes-convert` too. No golden
moved, ABL's included, with its map 285 drawing its "Ready" picture now.
Then main merged (Chajá's System change, `runtime/vblank.s` and the test
game) and `just test-game` run again on the merge: green but for
`test_msu_effects.py`, main's known bsnes crash; the rest passed
without it. ABL's and the ports' suites were not run again on the merge. What the suite
does not cover: the narrow pictures on any map but 28 —the map cursor on
Desert Nightmare's 114 maps, the green marks on map 27— and ABL's map
285's picture are checked by the converter's log only, not played. To
install when merging: `advocate`.

What taro has to look at: the side by side in
`/shared/captures/2026-12-04-dn-warehouse/`, and the question above on the
join's limit.

### 2026-12-05, Aguará: main merged again

Carpintero's emission and Mulita's export merged into the-advocate's
`aguara-resources` (`6d5ef3e4`; Carpintero's touches `wally/src/map.rs`
next to this change, without conflict): `wally` and `rm2k-snes-convert`
crate tests green, map 28 still joins and draws its pictures, the three
cases of `tests/test_desert_nightmare_first_monster.py` pass, and ABL's
`abl.sfc` is byte for byte the one before the merge. The full suites were
not run again on this merge.

### 2026-12-06, Hornero: done

Closed by taro: the warehouse monster's scene plays well. The silhouette
comes down offset left and up, which is
[`desert-nightmare-the-warehouse-silhouette-lands-beside-the-skylight`](desert-nightmare-the-warehouse-silhouette-lands-beside-the-skylight.md),
in todo.
