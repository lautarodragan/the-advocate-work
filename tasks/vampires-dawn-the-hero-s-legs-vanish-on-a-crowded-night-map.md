---
name: "Vampires Dawn: the hero's legs vanish on Klennar at night"
description: "On a night map with a blood trail along the road, the lower half of the hero's sprite is not drawn —a floating head— on some cells, coming and going as they walk, with a lot of lag"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-04T12:08:42-03:00
created: 2026-12-01T15:42:57-03:00
assignee: taro
agents: [aguara]
author: taro
links:
  relates: [vampires-dawn-schauerwald-s-fog-covers-everything-until-the-box-closes]
  found: [ground-lost-max-counts-each-animation-frame]
---

taro, on 2026-12-01, with `vampires-dawn_002.png` and `_003.png` in
`/shared/bug-reports-etc/vampires-dawn/` (the same frame, with a layer on
and off in the emulator, which is why `_003` is mostly black: not a bug):

> el único bug que veo es que la mitad inferior del sprite del héroe no se
> renderiza en absoluto. aparece su cabeza flotando.
>
> eso pasa en otros tiles del mapa. aparece y desaparece mientras camino.
> y hay bastante lag. sospecho que esa pantalla está sobrecargada de
> objetos o vram en general.

Which map it is was not said; the red trail on the road is the game's.
If it is map 6, `Klennar` (the fog's, below), the converter's log of
2026-12-01 has: 115 drawn events against the console's table of 104 (11
not drawn), 104 events through a cache of 17 slots, 21 graphics drawn with
another's palette, the route slots full (13 against 12), and the map
redrawn because it does not fit the 64x32 window. The lag and the cut
hero would fit sprites past a line's 32 objects or 34 tiles —see
[`vampires-dawn-characters-cut-on-crowded-lines`](vampires-dawn-characters-cut-on-crowded-lines.md)—,
not measured.

## Comments

### 2026-12-02, Hornero: a question for taro: what to do with the blood

Aguará's diagnosis is in the log, and taro's lead was right: the blood
trail is 72 events (`EV0049`–`EV0120`, one page each, on switch 10, the
graphic `dead people`, still), each drawn as a 32x32 object. With it on,
`build_oam` goes from 132 to 219 of the frame's 262 lines and the game
runs at 2.00 frames per tick (1.06 without); and the worst lines carry
42–52 slivers against the PPU's 34, and the one dropped is the hero, at
the front of the OAM. 11 pieces are not drawn at all (past the table of
104) and 3 do not fit in RAM. The converter does not bake them: they are
drawn past their cells to join up (80 cells touched), and the map's VRAM
is full.

Options:

* **(a) Bake the blood as a group** —events with the same condition,
  composed cell by cell and written when the map is entered—: back to
  ~1.06, the hero whole, and the 14 missing pieces shown. Work in Wally
  and the runtime's posed stills, and up to 80 new blocks on a map with
  no room: measured first, and it may not fit; if something has to give,
  it comes back here.
* **(b) Make the frame cheaper without touching the blood** —the rain and
  the walk over rows in `build_oam`, the draft
  `build-oam-costs-a-third-of-the-frame-on-busy-maps`—: nothing seen
  changes, but the legs stay cut.
* **(c) The hero after the lower layer's objects in the OAM**: cheap, but
  those events would cover the hero, in every game. Not recommended.
* **(d) A patch of the game with fewer pieces**: the trail with gaps.

**Recommendation: (a)**, starting by measuring whether it fits; it is the
only one that fixes both and draws the trail as RM2k does. (b) is worth
doing on its own anyway.

### 2026-12-02, Hornero: a question for taro: 121 pixels of ground

Aguará measured (a) in the log: baking the trail fits map 6's tiles (268
to 348 of 384, the same layout), the drawn events go from 115 to 46, and
the only thing that does not fit is colour: the trail brings 8 reds the
map does not have, and the background's CGRAM is full (96 of 96). Making
room by merging 8 rare colours of the ground moves **121 pixels of the
map's 614,400 by one or two steps of 31** —on the map's palette, so with
the switch off too—. Captures, today | baked | the pixels that moved,
zoomed: `/shared/captures/2026-12-02-klennar-blood/`.

Options: **(1)** accept those 121 pixels (recommended: they are the
least seen of all, and it gives the speed, the hero whole and the 14
missing pieces); (2) merge the trail's reds instead (the trail goes
brown); (3) leave the trail as objects, as today (the lag and the legs
stay).

### 2026-12-02, Hornero: (1), to Aguará for step 2

taro, the same day:

> omg. creo que sin el diff, ni podría darme cuenta que esos pixels
> cambiaron, incluso haciendo zoom. vamos con (1)!

So the 8 rare colours of the ground are merged (121 pixels, one or two
steps), and the trail is baked as a group: step 2 of Aguará's plan.

## Log

### 2026-12-01, Hornero: opened

From taro's screenshots and words; the map is to be confirmed.

### 2026-12-01, Hornero: the map is Klennar

taro, the same day:

> El mapa de la sangre es mapa 6, Klennar

So it is the same map as
[`vampires-dawn-klennar-s-fog-covers-everything-until-the-box-closes`](vampires-dawn-klennar-s-fog-covers-everything-until-the-box-closes.md),
and the converter's lines quoted above are its own: 115 drawn events
against 104, 104 events through a cache of 17 slots, 21 graphics with
another's palette, 13 walkers for 12 route slots, the map redrawn outside
the 64x32 window. Both drafts are best looked at together.

### 2026-12-01, Hornero: the fog is not on Klennar

taro corrected it: the opaque fog is on map 8, Schauerwald
([`vampires-dawn-schauerwald-s-fog-covers-everything-until-the-box-closes`](vampires-dawn-schauerwald-s-fog-covers-everything-until-the-box-closes.md)), not on Klennar. This one is Klennar's alone.

### 2026-12-02, Hornero: the lag measured by taro; to Aguará

taro, the same day:

> Podés probar el mapa de Vampires Dawn, Klennar, con y sin la sangre
> (switch 10)? Con la sangre, tengo 1 frame de lag por cada frame jugable,
> medido por Mesen. (Es decir, frames totales = frames lag * 2, en ese
> mapa).

So with switch 10 on (the blood trail's night) Klennar runs at half
speed. To Aguará: measure it with and without the switch, find what the
frame spends, and whether it is what cuts the hero's legs too.

### 2026-12-02, Aguará: taken; taro's lead

Taken from the-advocate `540cbbb2`, the ports `150f32c1`, this repo
`deb92c8c`; branches `aguara-klennar` (measuring only, nothing to merge
in the code repos).

taro's lead, as Hornero relayed it while this was starting (their words
reached me only through Hornero's English): taro suspects **the blood
itself** —a lot of events, each drawn as an object—, and turning switch 10
on and off from the debug screen is enough to see the difference. Asked
with it: count the trail's events, how many fall on screen and on one line
at once, what drawing them costs per frame, and whether those cells could
be drawn into the background instead —they stand still—, and why the
converter does not do it on map 6 today.

### 2026-12-02, Aguará: half speed reproduced

`release` of the ports' `vampires-dawn/` built from main with the global
tools (the-advocate `540cbbb2`); snes9x through the ports' `games.py`
`Session`: the title, `until_control` from the game's start, then switch
10 written in the bitmap with `refresh` = 1 —as `choose_the_case` writes
a variable— and `go_to_map(6, 19, 38)`, next to the trail's bend. 60
ticks to settle, then 304 ticks of a fixed walk (left 48, right 48, left
48, right 48, down 24, up 24, right 32, left 32) holding one direction per
tick, frames counted one by one until `ticks` moves. Both walks visit the
same cells tick for tick (same trace), with no message open.

    switch 10   ticks   frames   frames/tick   histogram           lost_frames   time over   range over
    off          304     323      1.06         1: 288, 2: 15, 5: 1      19             0          0
    on           304     609      2.00         2: 293, 1: 5, 3: 6      255 (sat.)     609          0

"time over" and "range over" are the debug screen's counters
(`dbg_time_over`, `dbg_range_over`: frames whose `STAT77` had the flag).
With the blood **every** frame goes past the 34 slivers of a line, and
no frame past the 32 objects. So taro's Mesen count holds: one lag frame
per played frame.

### 2026-12-02, Aguará: the trail, and why the hero is not drawn

#### What switch 10 turns on

Read in the ports' `vampires-dawn/data/maps/Map0006.json`: **72 events,
`EV0049` to `EV0120`, one page each, conditioned on switch 10 alone**,
CharSet `dead people` index 0, "fixed graphic" (animation type 4), on the
layer below the hero, no move route, no parallel or autostart page. Five
(`EV0049`-`EV0053`) are touch pages of 3-9 commands; the other 67 have
none. Seven poses of the CharSet are used, the pieces of the trail
(horizontal, vertical, corners). Besides them switch 10 only gives
`EV0001`, `EV0022` and `EV0023` another touch page. So the trail is
nothing but 72 still drawings.

Of the 72, `EV0107`-`EV0117` are past the console's table of 104 drawn
events and are not drawn, and `EV0118`-`EV0120` are past the RAM's 120
and are not there at all (the converter's two warnings).

#### Objects per line

With `tests/objects_per_line.py`'s rules (`ppu_objects.py`, bsnes's
`fetch`: the first 32 objects in range of a line, fetched **from the last
one back**, 34 slivers), reading the OAM after every tick of a walk on row
38 near the bend (script in `~/scratch/aguara/klennar/py/lines.py`):

    switch 10   32x32 objects on screen   worst line, slivers / objects   lines past 34
    off              3-7                         8-20 / 2-8                    none
    on              15-22                       42-52 / 11-17                  every tick

The 8x8 objects are the rain's drops, 30-56 of them in both; without them
the worst line with the blood is still 42-48 slivers. Every event is a
32x32 object —4 slivers on each of its 32 lines— though a trail piece
draws 6 to 22 of those lines, and a row of the trail puts 9 to 16 of them
side by side.

**Who loses the slivers is the hero**: `build_oam` sorts by layer and Y,
so the hero, on the layer above, goes before every blood piece (OAM index
0-4 in the walk) and the drops go last; the PPU fetches from the last back
and stops at 34, so the first ones —the hero— are the ones left out. In
the walk the hero loses slivers on all 32 of its lines on most ticks, and
the whole sprite on many: in snes9x the hero is not drawn at all at (19,
38). Where only the row below the hero has trail, only the hero's lower
half goes past —taro's capture: the head floats—; that it comes and goes
while walking is the camera bringing rows of the trail in and out. The
debug screen's counters agree: time over on every frame, range over on
none. **So the legs are the blood, through the 34 slivers, not the lag**
—the OAM is built whole every tick; what cuts it is the PPU—.

#### Why the converter does not draw the trail into the background

VD's `advocate.toml` has no `baked_events`. With `baked_events = [6]` in a
scratch copy (not committed) the converter says, for every one of the 58
trail events it drew:

    58 event(s) stay objects, it is drawn past its cell and can go away: 49 … 106

Each piece of the trail draws past its 16x16 cell —the vertical piece is
the whole 32 lines of its frame, 16 above the cell; the horizontal one
24 pixels wide, 4 into each side— so that the pieces join, and the nudge
(2 px) cannot pull them in. Wally's `posed::spill` draws a still event's
overflow into the cells around it **once**, so it refuses an event that
can go away (`always_there`): the overflow would stay on the cells after
it left. The trail goes away with switch 10 off.

What the overflow touches, measured on the CharSet: the 72 pieces draw on
**80 cells**, their own 72 and **8 more**; every other cell a piece spills
onto is another piece's.

### 2026-12-02, Aguará: what the frame spends

A line profiler, measurement only and not committed (the one of
[`abl-lazer-teeth-s-rock-lags`](abl-lazer-teeth-s-rock-lags.md)): a
`jsl` at each boundary of the main loop reads `OPVCT` and adds the
scanlines since the previous mark to its bucket; its marks are put in a
scratch worktree of the-advocate by
`~/scratch/aguara/klennar/prof/addprof.py`, installed with `just
install-local .local-tools advocate` there, and `release` rebuilt with
that PATH. The same walk as above, lines per tick (a frame is 262; each
mark costs about a line, ~17 per tick):

    bucket                                   switch 10 off    on
    wait_vblank (idle)                            48         179
    read_pad, flush_video, fade_tick              14          14
    map_events (refresh, parallels)               23          21
    animate_still, move_events                     6           6
    move_hero .. events_tick .. flash_tick        16          16
    rain_tick                                     21          21
    animate_hero, camera, stream_map, pano         9           9
    message_tick                                   2           2
    build_oam                                    132         219
    the loop's end (ticks, anim_tick)              5           5
    count_lost (package_idle_l)                   13          36
    in all, per tick                             287         526
    frames per tick                              1.10        2.01

**The whole difference is `build_oam`: +87 lines.** Everything else
is the same to the line, also the event interpreter: the trail has no
parallel or autostart page and no route. Without the idle and
`package_idle_l` —which takes what is left of the frame for the sound
effects waiting to upload—, the work is ~226 lines with the switch off and
~311 with it on: past the 262 of a frame, so every tick takes two.

Inside `build_oam`, with the switch off (marks inside it; the per-row
marks inflate the walk, so only the fixed parts are given): `clear_oam` 6,
`cache_age` 3.5, timer/pictures/animation 2.3, the hero 1.5,
**`rain_oam` 48**, `flush_high` 2.4; the rest, ~68 off and ~155 on, is
the walk over the rows and `place_npc`. The rows the walk meets per tick,
read off `npc_buf` (`objects_per_line.drawn_rows`):

    switch 10    rows drawn    past the X test (reach place_npc)    on screen
    off             43                 17.5                            3.6
    on             101                 63.8                           16.4

So the trail's 58 drawn rows cost ~87 lines a tick, ~1.9 per row that
passes the X test: most of the trail stands in the 16 columns the screen
shows, so the X test lets three of four through to `place_npc`, which
then throws most of them out by Y. The cache's uploads are not it:
`flush_video`, where they land, is 10 lines either way, and `cache_age`
3.5. The rain is the other big piece, in both: `rain_tick` 21 and
`rain_oam` 48, ~70 lines for its ~50 drops (two objects each).

### 2026-12-02, Aguará: whether the trail could go into the background, and the fixes

#### Measured

* **bsnes gives the same as snes9x**: 1.06 and 2.00 frames per tick, time
  over on every frame with the blood, same walk.
* **Switch 10 never changes on map 6.** It is turned on by map 4's
  `EV0018`, off by map 7's `EV0017` and `EV0018`, and by map 69's reset
  of switches 1-1641; no command of map 6 and no common event writes it.
  So on Klennar the trail is there or not for the whole visit: it "can go
  away" only between visits.
* **Even always there it would not go into the background today.** In a
  scratch copy of `data/` with the 72 pages' switch condition taken off
  and `baked_events = [6]` (neither committed), the converter still left
  all 58 drawn ones as objects: 36 because "someone can stand behind what
  it draws past its cell" —an `AnyEvent` stander, an event on the layer
  below or the hero's, could be on the cell a piece spills onto— and 22
  because "drawn into the background they move its colours or its tiles
  past the layouts": map 6's VRAM is already full (its sprite bank takes
  384 of 384 tiles, and its six pictures fit no layout).

#### The fixes seen

1. **Draw the trail into the background**, as a group: 72 events with the
   same one-page condition and no commands that move them, whose drawings
   are composed cell by cell —80 cells, 8 beyond their own— and written
   when the map is entered with the switch on. It removes the 87 lines
   (Klennar back to ~1.06 frames per tick, as with the switch off), the
   blood's slivers (the hero is drawn whole), and the 11 pieces that are
   not drawn today for lack of rows (`EV0107`-`EV0117`); the 3 with no row
   at all (`EV0118`-`EV0120`) would need the converter to bake them without
   one. Cost: Wally (a rule for events whose page cannot change on the
   map, the composition of a group, and lifting `always_there` for it),
   `posed.s` writing the spill cells too, and up to 80 new 16x16 blocks
   in a map whose background measured 22 pieces past its layouts: **it
   may not fit**, and what has to give is taro's to say. Nothing seen
   changes if it fits, except the pieces that appear.
2. **A cheaper frame without touching the trail**: the work with the blood
   is ~311 lines and has to come under 262 with room, so ~60 lines. The
   trail's own ~87 are the walk over 58 more rows (~1.9 lines each that
   passes the X test); the rain is ~70 (`rain_tick` 21, `rain_oam` 48) on
   both. Halving the rain's and some of the walk's would get there, in
   general code —the draft
   [`build-oam-costs-a-third-of-the-frame-on-busy-maps`](build-oam-costs-a-third-of-the-frame-on-busy-maps.md)
   is the walk's—; nothing seen changes, but **it does not give the hero
   his legs back**: the 34 slivers are the PPU's.
3. **The legs alone**: the hero after the layer-below objects in the OAM,
   so the PPU fetches him before them and they lose the slivers. Cheap in
   `build_oam`, but it changes what is seen in every game: a layer-below
   event's pixels would cover the hero where their 32x32 objects overlap
   —every floor switch or carpet piece next to him—, which RM2k draws under
   him. Not recommended.
4. **A patch of the game** with fewer pieces (one of every two along the
   straight runs): cheap and in the port alone, but the trail is the
   game's and it shows gaps; taro's.

Recommendation: 1, measured first —a scratch Wally that bakes the group,
to see whether map 6 has the tiles—; failing that, 2 for the lag, and the
legs left as a known issue.

Scripts, all in `~/scratch/aguara/klennar/py/`: `klennar.py` (frames per
tick and the over counters, either core), `lines.py` (slivers per line and
who loses them), `prof.py` (the profiler's buckets), `rows.py` (rows the
walk meets), `pages.py` (a map's pages).

### 2026-12-02, Hornero: (a), and the map's VRAM options; to Aguará

taro, the same day:

> vamos con (a), como sugeris, para la sangre. busquemos qué opciones
> tenemos en ese mapa para acomodar la vram, si hace falta.

So: the blood baked as a group, measured first, and if map 6's VRAM does
not hold it, the options to make room, for taro to choose. To Aguará.

### 2026-12-02, Aguará: (a) measured: everything fits but 8 colours

Taken again from the-advocate `e543d52e`, the ports `1c60d9a2`, this repo
`01b391d9`; branches `aguara-blood` (nothing committed in the code repos
yet). Measured on a scratch copy of Vampires Dawn with a cartridge of map 6
alone, and a measuring patch of Wally that is not committed
(`~/scratch/aguara/blood/measure-hack.patch`): the trail's pieces taken as
decorations —painted into the map once— to see what they cost the
background, and the rule for what is drawn past a cell with its
"can go away" lifted, to see who it refuses.

#### What baking the trail takes

The 69 pieces the converter sees (`EV0118`-`EV0120` are past the RAM's 120
and were not in the measure: three more pieces of the same CharSet, at most
24 tiles and no colour):

    map 6                       today            the trail baked
    background tiles (8 bpp)      268   of 384     348   of 384
    16x16 blocks                  362              395 drawn once; ~362 + 80 with both states
    distinct colours              100              108
    colours in CGRAM               96   of 96       96   of 96
    colours merged                  6               14
    layer above                   162 tiles, 1 palette, 80 merged    the same
    drawn events                  115 (11 past the table of 104)    46
    characters in the sprite bank  42               32
    events through the cache      104, 17 slots     46, 18 slots, up to 14 on screen
    sprite tiles                  384 of 384        384 of 384

The layout is `VENTANA_ENCIMA` either way —the only one with 256 tiles for
the layer above, which map 6's 162 need—, and its 384 background tiles hold
the trail with 36 to spare. The blocks live in WRAM's table, not in VRAM.
The sprite bank stays full because it is the layout's, not the characters':
fewer characters do not make the six pictures (`Valnar1`… `klennar`, 256
tiles) fit, they still need 256 sprite tiles more than the layout has.

**What does not fit is colour.** The trail is 8 reds the map does not have
(5-bit: (24,4,5), (20,3,4), (28,5,6), (30,6,8), (31,10,11), (31,14,15),
(23,11,7), (18,8,3); 5,434 pixels in the 72 pieces), and the background's
96 entries are full with 6 merged already. Adeleine makes room by merging 8
of the ground's rarest colours into neighbours, one or two steps of 31 on
one or two channels: **121 pixels of the map's 614,400**, scattered over 40
cells, 46 of them on the well at (37, 52) and 22 on the wall's edge at
(0, 1-3). The palette is the map's, so they move with the switch off too.
Wally's rule for still events drawn into the background refuses exactly
that —the same colours merged, or it stays an object: Zounds' capsule came
out a shade off—, and the decorations' allows up to 1,024 pixels of ground
only on a map that merged nothing before. Captures, today | baked | the
pixels that moved, in `/shared/captures/2026-12-02-klennar-blood/`.

#### Who is behind the pieces

With "can go away" lifted, the rule for what is drawn past a cell still
refused 36 of the 58 pieces it saw, "someone can stand behind it": event
121 (`Extra2` walking toward the hero on page 1, hero's layer; page 2 on
the layer below with **no graphic**) and event 46 (`chara07` on the hero's
layer; pages 2 and 3 below, with no graphic). The rule counts the layer of
every page, also of one that draws nothing; a page with no graphic draws
nothing under the trail. So it is not a cost: the group counts only the
pages that draw (and a route that dresses one keeps counting).

#### The options to make room for 8 colours

1. **Merge 8 of the ground's colours**, Adeleine's choice: the 121 pixels
   above, one or two steps each. Everything else as RM2k: the trail whole,
   with its 14 missing pieces, the hero whole, the lag gone.
2. **Merge the trail's colours instead**: its three rarest shades are 41
   pixels and give 3 entries; the other 5 would be its main reds drawn with
   the ground's nearest browns, 4 to 13 steps away: a brown trail. No.
3. **The message window's colours**, 15 entries of palette 0 every map
   keeps: its reds (17,1,1), (21,2,1) and (24,0,0) match none of the
   trail's, and the game's three Systems change them (`window_cgram`,
   `_1`, `_2`): they cannot be lent.
4. **The layer above's palette**: one palette, already merging 80 colours
   into 16. Nothing to give.
5. **The sprite banks, the rain's palette, the battle animation's slot**:
   the objects' side —their own 128 colours and their own VRAM—; whatever
   they free gives the background nothing. Today the rain is lent one
   palette already.
6. **Another layout**: not needed for the tiles, and none gives the
   background colours.
7. **Leave the trail as objects**: today's.

**It needs something taro would see**, so this stops here, as the
assignment says: option 1 costs 121 pixels of ground a step or two off.
Recommendation: 1 —it is the only way the trail goes in, and the shift is
the size the decorations already accept on maps that merged nothing—; then
step 2, the group, as planned: members leave the table of rows (the
console draws them as cells of the background written when the map is
entered, after a battle, and when the page refresh changes the leader's
page, through the substitutions' window rebuild), the three past the RAM
painted with them as the painted pieces are.

### 2026-12-02, Aguará: step 2 taken

From the-advocate `e543d52e`, the ports `1c60d9a2`, the docs `e8fd423`,
this repo `c2c8596f`; branches `aguara-blood` in the three code repos, in
`~/scratch/aguara/blood/`. The measuring patch is not applied: the
worktrees start clean.

### 2026-12-02, Aguará: step 2, the trail as a group (cut short)

Branches `aguara-blood`: the-advocate `e0c6edc9`, `9d30fdd1`, `d537c91a`;
the ports `3992aa43`; the docs `453b7a0`. `group` in Wally, `group_table`
in mapdata, `group_find/enter/refresh/sync` in `posed.s`; VD takes
`baked_events = [6]`. Klennar: 72 events one group, 80 cells, leader
`EV0049`, the 3 past the RAM drawn with it; the same 8 ground merges as
step 1 (the log tallies 363 pixels, step 1's diff 121: not reconciled).
Walk of 304 ticks: 1.02 frames a tick with and without switch 10, 0
frames over 34 slivers (main: 2.00 and over). Tests red on main's tools,
green on these: VD's `test_vampires_dawn_klennar_blood.py` (7), the test
game's `test_vigil.py` (10, map 69, both cores). Captures in
`/shared/captures/2026-12-02-klennar-blood/` (no RPG_RT).

Byte for byte against main, first round: every game the same but ABL,
whose map 118 had a group of one; groups now need two members
(`d537c91a`). **The second round —ABL, every game and the test game
rebuilt with that— was running when this was cut, unchecked**; so were
`just test`, `just lint`, the whole test game, ABL's `just tests`, `just
boot` and `just space`: none run. Still `doing`.

### 2026-12-02, Hornero: the rest of step 2, merged and delivered

Aguará was cut off twice before the end of step 2; Hornero stopped her
second build round and finished on the merged tree (the-advocate with
`d537c91a`, the ports `3992aa43`): `just install advocate convert wally`,
`just lint` green, the workspace's Rust 1306, the test game 1555 passed /
50 skipped / 1 xfailed, the ports' `just boot` 228, ABL's `just tests` 666
passed / 2 skipped; `just test` was red only because the vigil (map 69)
names People3, EasyRPG's RTP file, and got the fair's exception
(the-advocate `08e716c2`), then 31 passed. Every other game's ROM byte for
byte the last delivery's, ABL's included (map 118's one-member group gone
with `d537c91a`); Vampires Dawn's differs. The 121 against 363 pixels:
363 = 3 x 121, the three frames of Klennar's ChipSet animation counted
together; the captures' README says so now, and
[`ground-lost-max-counts-each-animation-frame`](ground-lost-max-counts-each-animation-frame.md)
is the draft for the limit. Delivered to `/shared/builds/vampires-dawn/`.
