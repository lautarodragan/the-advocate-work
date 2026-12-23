---
name: "Desert Nightmare: the town map has no cursor"
description: "The custom menu's town map (common event 14, Menü 5 aktiv) shows Karte1 but never the Kartencursor that marks where the hero is, not even on the streets its table lists"
type: bug
status: done
status-changed: 2026-12-15T02:04:20-03:00
created: 2026-12-14T02:34:31-03:00
assignee: taro
author: hornero
agents: [Hornero, Calandria]
links:
  relates: [a-picture-cannot-share-a-palette-with-the-map-s-characters, desert-nightmare-the-map-cursor-is-shared-on-ten-maps]
---

Reported by taro on 2026-12-14, playing the build of the-advocate
291930a2 / ports c4eff242, on map 2 (Dusty Creek) at (3, 9) and inside the
motel (map 16):

> Esto es lo que veo, tanto dentro del hotel, como fuera del hotel. Es
> cierto que se ve el mapa, pero no veo cursor.

How the game does it, read from `data/db/commonevents.json`: common event
14 sets variable 19 to the hero's map id (`ControlVars` operand 6, event
10001, map id), then a table of `ConditionalBranch` on variable 19 sets
variables 23 and 24 to the cursor's place on the town map —map 2, "Vor
Motel", is (49, 120)—, and if variable 23 ≥ 1 it shows picture 18
`Kartencursor` (7×4 pixels) at variables (23, 24) over picture 17, the
map. On map 2 the cursor should show; inside the motel (16) the table has
no entry and RPG_RT shows none. The map picture itself draws.

To find: which link of that chain breaks —the map id into a variable, the
branch, a picture positioned by variables, the picture's palette or
priority over picture 17—, `git blame` first; fix it with a case in the
test game.

## Comments

### 2026-12-14, Calandria: a question for taro

The cursor is shown, but under the town map: the map is a big picture, and while a big picture is up the console turns the sprites off and loads its tiles over theirs. That is a divergence written down since October ("What large pictures do not model": the small pictures are not seen while a big one is up), except over a map's panorama, with 512 tiles or fewer —Zounds' skill screen—. `Karte1` takes 705 tiles; the four town maps, between about 660 and 740. So there is no bug to fix, only a gap to fill, and the way to fill it has a cost. It also bites other games: A Blurred Line's tutorial (`SkillSelect`, 331 tiles), Sunset's menu, Desert Nightmare's map 151, and, past any of these options, Vampires Dawn's level-up screen, The Way's menus and Zounds' notes (full-screen photos of 832 to 896 tiles). The log above has the measurements.

1. **Up to 512 tiles**: every big picture of 512 tiles or fewer keeps the sprites, not only one over a panorama: a rule in the converter, the runtime as it is. Draws A Blurred Line's tutorial cursor, Sunset's menu and map 151 here, but not the town map's cursor.
2. **Up to 768, the small ones uploaded again**: 1, and a big picture of 513 to 768 tiles is loaded from VRAM word `$1000`, leaving the first 256 sprite tiles alone; a small picture shown over it is uploaded there from the cartridge, as the common events' pictures are, and drawn with the characters still hidden. Draws the cursor on all four town maps. Costs runtime in bank 1 —an estimate of 150 to 300 bytes; Desert Nightmare has 749 left, and the tightest cartridge decides— and a test-game case for each of the two.
3. **The town maps in 512 tiles**: 1, and Adeleine draws the four maps in 512 tiles: `Karte1` loses about 190 of its 705, each replaced by the closest one —the parchment's grain, maybe a letter of a label—. A matter of looks, to be seen.
4. **Leave it**: no cursor on any map; the Known issues line says so, and this task is closed.

I recommend **2**, done in two commits: 1 alone first, which is mechanical and helps three games, then the 768 path for the town maps. It is the only one that draws the cursor without touching the maps' looks, and its cost is runtime nobody pays unless a picture is shown over a big one.

### 2026-12-14, taro: an answer: (2)

> Dale, lanzalo.
>
> Para las notas de Zounds la solución es el sistema de ventanas custom, de una u otra. El level up de VD y los menús de TW aún no los vi, así que no sé en qué caso caen.

(In chat, after option 2 was explained: the sprites kept under big pictures of up to 768 tiles, loaded after the object tiles.)

### 2026-12-14, Hornero: noted

Option 2, then, in two commits: first the sprites kept under any big picture of up to 512 tiles, alone; then up to 768, loading the big picture from `$1000` and the small pictures over it. Zounds' notes go by the custom window system ([`a-window-system-for-rm`](a-window-system-for-rm.md)), not this; VD's level-up and The Way's menus, over 768, are left as they are until taro sees them. Launched Calandria.

## Log

### 2026-12-14, Hornero: Opened and taken by Calandria

Opened from taro's report; launched Calandria from the-advocate 52e16ee9, ports c4eff242.

### 2026-12-14, Calandria: Started

From the-advocate 52e16ee9 and ports c4eff242, branches `calandria-cursor`. First reading: the golden `desert-nightmare-menu-map-dusty-creek` of `test_desert_nightmare_menu.py`, taken on map 26 —which common 14's table covers with its "21 to 28" range, (182, 78)— has no cursor either: the bug was baked into that golden when it was born (2026-11-20).

### 2026-12-14, Calandria: The link that breaks: a big picture hides the sprites

Played on the build of the-advocate 52e16ee9 / ports c4eff242 with a throwaway pytest probe on the harness, in snes9x: the bulb picked up, the menu opened in the warehouse's room 4 (map 26, which the table's "21 to 28" range covers), the variables of the notes and maps filled as `test_desert_nightmare_menu.py` does, Maps, A.

**Every link of the chain up to the picture works**: variable 19 = 26 (the map id), 23 = 182 and 24 = 78 (the table's entry), and slot 0 holds `Kartencursor` (image 0, the copy's own picture) placed by variables (`PIC_BY_VARIABLE`), its corner set. Nothing in the event compiler or in `pic_show` is wrong.

**What hides it is the big picture under it**: `Karte1` (picture 17) is 320x240 and goes to BG1 as a big picture (`BIG_FLAGS` = `BIG_ON`). `big_load` in `runtime/big_picture.s` loads its tiles from VRAM word 0 —over the whole sprite bank— and turns the sprites off (`TM` = `$03`), unless the layer `BIG_KEEPS`, which `keep_objects` in rm2k-snes-convert's `pictures.rs` gives only to a layer drawn over a map's still panorama with 512 tiles or fewer (Zounds' skill screen, 2026-10-20, task `small-pictures-under-a-big-one-are-hidden`). That is on purpose and written down as a divergence: the book's `divergences/what-large-pictures-do-not-model.md`, "The map is not visible while it is there: not its layers, not the characters, not the timer, not the small pictures"; the research `2026-10-16-more-pictures-at-once.md` weighed it as its option 4, "Expensive". So there is no broken line to `git blame`: a gap by design. The converter's "Kartencursor" on every map is true —it is in the maps' tables and it is shown— but never seen under the map.

Hence on map 2 and everywhere else: no cursor. The golden `desert-nightmare-menu-map-dusty-creek` (map 26) was born without it on 2026-11-20 and defends its absence. The book's Known issues line ("on some maps ... has no room for it") undersells it: it is every map.

**What room there is, measured**: `Karte1` as built names 705 distinct BG1 tiles (read from VRAM's tilemap at `$4000` with it up). Counted on the files —distinct 8x8 cells with flips, of the 256x224 the screen shows, before Adeleine merges any— `Karte1` 740, `Karte2` 675, `Karte3` 694, `Karte4` 662: all past the 512 `BIG_KEEPS` leaves room for, all under 768, the most BG1 holds from word `$1000` up to the tilemap at `$4000`, which would leave words 0 to `$0FFF` —object tiles 0 to 255— alone.

**Who else it bites**, scanned on the ports' `data/` (a small picture shown under a higher number than a big one still up, in the same command list): Desert Nightmare's common 14 and map 151 (`Frau` over `Schwarz`, a one-tile black); Vampires Dawn's map 94, the level-up screen, 63 pages of icons over `Levelhinter`; The Way's commons 170, 189, 212 and 214 and map 47 (cursors and numbers over its menu screens); Zounds' common 29 (its notes); Sunset's common 5 (its menu over `GrayScreen`, one tile); A Blurred Line's common 39 (`SkillSelect` over `AG717Tutorial1`, 331 tiles). By the same count `Levelhinter` and The Way's four screens are 896 tiles —full photos— and `Zounds_Notas_Fondo` 832: past 768 too.

So the fix is a choice of mechanism and its cost, not a bug: a question for taro in the comments. Nothing committed in the-advocate or the ports.

### 2026-12-14, Calandria: The book's Known issues line

the-advocate-docs, branch `calandria-cursor`, 912f06b: the Known issues line of Desert Nightmare says the mark is missing on every map, under the town map, linking this task and the divergence. No branch in the-advocate or the ports: nothing to change there until taro chooses. The worktrees were removed.

### 2026-12-14, Hornero: Taken by Calandria

Launched Calandria on option 2 from the-advocate 52e16ee9, ports c4eff242.

### 2026-12-14, Calandria: Started option 2

From the-advocate 52e16ee9 and ports c4eff242, branches `calandria-big-sprites` in the-advocate, the ports and the book.

**What limited it, by `git blame`**: `keep_objects` in rm2k-snes-convert's `pictures.rs` and `BIG_KEEPS` in the runtime are mine, 66d602ec (2026-10-20). The panorama was not a technical requirement of keeping the sprites: it was the one case asked for then, Zounds' skill screen. What the runtime needs of a layer that keeps them is only that its tiles leave the sprite bank alone —from word $2000, 512 tiles at most— and that it has no mode 7 texture, which takes VRAM's lower half (the emission already refuses that). What the panorama rule did hide, and a general rule must not: the small pictures RM2k draws **under** the big one's number were drawn over it, which the commit's message already admitted for map 190. So the first commit also gives each small picture's entry its RM2k number, and the runtime draws over a big picture only the higher ones.

Test-game cases (no new map needed: tester cases on the meadow): `small-over-big` —`Digit1` as 1, `Curtain` as 2, `Digit2` as 3— and `small-over-big-768` —a new `Picture/Chart.png`, parchment noise over a flat tan, with `Digit2` over it—, in `tests/test_small_over_big.py`. Both red with the tools of 52e16ee9, on both cores: no digit over the curtain, none over the chart.

### 2026-12-14, Calandria: Done on calandria-big-sprites: the cursor on 89 of 115 maps

Corrections to the entry above: the case `small-over-big` ended up as `Digit1` as 1, `Curtain` as 2 and `Digit3` as 3, at the places the case `pictures` shows them (the meadow's sprite palettes take no more); and its red was shown on main 3ed06671, after that rework. The 768 case's red with the final `Chart.png` was shown later, below.

**The three commits in the-advocate**, branch `calandria-big-sprites`:

* a125fa81 + golden 5119b158: every layer of up to 512 tiles without a texture keeps the small pictures (from $2000). Each small picture's entry carries its RM2k number (byte 14) and `pic_covered` hides those at or under the layer's; a layer over a panorama, `BIG_LOWER_SEEN`, still shows them, which Zounds' skill list needs. Only a layer over a panorama stays still in `big_slide` now (the cable car's golden caught it).
* e6e92872 + golden 0559f19b: 513 to 768 tiles, `BIG_LOW`, from $1000. `big_move_pictures` moves the 256 tiles from the map's first picture's (rounded to a row of 16) down to object tile 0 through LZ2_BUFFER, and `pic_moved` / `pic_fits` draw them BIG_SHIFT lower and leave out what was not moved. Red on main with the final chart: no 2 over it.
* c5d8f16c: after a layer that took the bank, one that keeps it uploads the map's sprite bank again, `big_reload_sprites`. **This is what DN needed**: the menu shows the town maps over its burning face, `Introauswahl`, a layer of more than 768 tiles; with only the first two commits `BIG_SPRITES` was LOST and the town map drew nothing. Test-game case `small-over-big-after` (`Picture/Parchment.png`, 897 tiles, then the chart): red with e6e92872, green after.

**Bank 1** (`advocate.json` of every cartridge, before → after): 9 B less on each, the calls into FAR4. The test game's lint 49 → 40, test-msu 231 → 190 (41 of them Aguará's tint, merged from main), Vampires Dawn 87 → 78, ABL 714 → 705, the rest 738–893 → 729–884. No move to FAR needed.

**DN**: the cursor now shows on the 89 maps of the 115 common 14 marks where it is the map's own picture: the bar's street (map 3), room 26 (the warehouse, at the console's (145, 72)), the motel inside (16, by the converter log; not played: the harness gets no control there). Not on 26 others, maps 2 (the motel's street, where taro looked) and 4 among them: there the cursor is the common events' set, which does not fit beside the map's own pictures. That is the draft desert-nightmare-the-map-cursor-is-shared-on-ten-maps, unblocked now.

Ports `calandria-big-sprites`: cfdfface, a test from the bar's street on both cores; da762bfc, the goldens: `desert-nightmare-menu-map-dusty-creek` with the cursor (9 pixels), and the new `-bar`. Book `calandria-big-sprites` 69a716a: `internals/vram.md`, the divergence, DN's Known issues line.

**Big pictures past 768 that still hide them**, from every game's converter log: Vampires Dawn 3 (781, 928, 897), The Way 1 (897), DN 2 (926, 861, the burning face among them), Book of Three 1, Dooms 2 2, Frozen World 1, ABL 4 (897 each). Zounds' notes are 681 and 767: they keep them now. Kept: ABL 11, Sunset 14, DN 54, Zounds 7, The Way 9, Book of Three 6, Frozen World 3, Dooms 2 2, El Dorado 2. Every port's golden but DN's map stayed the same.

Run, with the branch's tools: the test game whole on the final tree (1718 passed, both cores) and `just lint`; `just crate-test` of mapdata and convert; `just lint-runtime`; the ports' `just build` and their whole suite, boot included (264 passed); ABL's `just tests` (659 passed; `abl.sfc` sha256 5fcd0143…8757). Captures in `/shared/captures/2026-12-14-sprites-under-big-pictures/`.

Not covered by any test: a small picture past the 256 moved (none in the test game; DN's own maps keep their cursor within them); the common events' set under a layer after it was uploaded again (not drawn until the map comes back, by `picc_base`).
Nor seen in any golden: A Blurred Line's tutorial cursor over `AG717Tutorial1`, Sunset's menu over `GrayScreen`, DN's map 151, Zounds' notes, which now keep their small pictures too; for taro to look at when playing.

### 2026-12-14, Hornero: Merged and verified

Merged as the-advocate 8533cbe1, ports 9fda0c69; main was in the branches and the merged trees are theirs byte for byte (checked), so Calandria's run stands: test game 1718 passed, lint, ports build and boot 264, ABL 659. Looked at DN's town map from the bar's street with the cursor. Delivered.
