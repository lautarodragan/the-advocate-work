---
name: "A veil over mode 1: the layer above in BG2"
description: "36 Vampires Dawn maps have a veil (fog, clouds) in BG2 and go flattened whatever it costs: 30 put more than ABOVE_LOST_MAX on the wrong side of the hero, up to 55,585 pixels, Schauerwald among them. A way with the ground in BG1 at 4 bits, the layer above in BG2 and the veil in BG3 —the veiled way's layout— would draw what goes above the hero to the pixel, at the cost of the ground's colours under the fog"
type: feature
game: vampires-dawn
status: done
status-changed: 2026-12-06T23:36:50-03:00
created: 2026-12-04T23:48:32-03:00
assignee: taro
author: cardon
agents: [Cardón, Hornero]
links:
  found-in: [what-a-map-does-when-its-planes-do-not-fit]
  relates: [masks-for-the-chipsets-tiles-above-the-hero, vampires-dawn-the-fog-at-2-bits-dithered]
---

Found by Cardón on 2026-12-04, weighing ideas for
[`what-a-map-does-when-its-planes-do-not-fit`](what-a-map-does-when-its-planes-do-not-fit.md)
at the-advocate `f3247938` and the ports `8ea6b97f`. The research:
[What a map does when its planes do not fit](https://lautarodragan.github.io/the-advocate-docs/research/2026-12-04-what-a-map-does-when-its-planes-do-not-fit.html).

**What is seen**: on Schauerwald (maps 8 and 10) and every map whose veil
is drawn in BG2 ("is its veil, drawn in BG2 at half over the map" in the
converter's log), what goes above the hero is flattened into BG1, each
8x8 cell wholly in front of the characters or behind them. A veil leaves
the layer above no layer, and mode 1 puts a panorama —the veil, here— in
BG3 behind everything, so the converter goes flattened however much it
loses. In the release build of that day, of the 36 such maps:

* over 10,000 pixels on the wrong side of the hero: 91, 166, 179, 181,
  347, 372, 373, 395;
* 2,000 to 10,000: 1, 8, 10, 62, 133, 161, 170, 247, 319, 381, 384, 456;
* 1,024 to 2,000: 184, 266, 267, 268, 269, 270, 352, 380, 383, 385.

**The way**: mode 1, the ground alone in BG1 at 4 bits, the layer above in
BG2 at 4 bits, the veil in BG3 at 2 bits, blended at half as `veil.s`
does for the `veiled` way. It is that way's layout, `panorama_veil` (the
book's `internals/vram.md`), with BG2's 576 tiles holding the layer above
instead of a panorama, and BG1 holding the ground alone, fewer tiles than
the flattened map the `veiled` way puts there.

**What it costs**: the ground's colours, at 4 bits —Vampires Dawn's maps
keep some 55 of 100-odd in mode 1—, under a fog at half that hides much
of it; the veil's at 2 bits, as on the six `veiled` maps today. That is
taro's to judge by eye, so a prototype on 8, 10 and 179 first. Whether
each map fits next to its veil is the converter's to say: their
flattened grounds have 144 to 485 distinct 8x8 cells.

## Comments

### 2026-12-05, Cardón: a question for taro

What there is to decide: whether the veil over mode 1 is worth taking further,
having seen it in `/shared/captures/2026-12-05-veil-over-mode-1/` (GIFs of the
hero walking 8, 10 and 179, today's build on the left, the prototype on the
right).

What it gains: the hero goes under the trees to the pixel, instead of the
8x8 cells flattened leaves above or below him.

What it costs, measured:

* **The fog.** At 2 bits the veil has four colours a tile: in the
  prototype it comes out in hard bands with dark outlines where today it
  is a soft cloud. It is what is seen first.
* **The ground's colours.** At 4 bits a tile, the screen shows about half
  the 15-bit colours it does today (map 8: 535 → 275 in the open, 204 →
  133 under the thick fog; map 10: 646 → 335, 227 → 169). Under the fog
  the difference is hard to see; in the open it shows as flatter grass.
* **Which maps.** 22 Vampires Dawn maps would take it. Five whose ground
  is too big at 4 bits beside a whole veil stay flattened, **179 among
  them** (322 units of ground against the 128 the layout leaves).

Options:

1. **Drop it.** The masks (`decorations-above-the-hero-as-masks-behind-bg1`)
   already put the opaque decorations over the hero to the pixel; what
   is left is the chipset's own upper layer, at 8x8 cells.
2. **Take it, with the veil at 2 bits as it is.**
3. **Take it only where the fog is thin**, keeping flattened where the
   veil is what is seen most.

Recommendation: **1**. The fog at 2 bits is a loss everyone sees at once,
on a map where the fog is the point, to fix something only seen when the
hero stands at the edge of a tree; and the masks already cover most of
what was wrong there. If taro still sees the trees cut on 8 or 10 after
the masks, option 3 is the one I would try next.

### 2026-12-05, Hornero: an opaque grey in the prototype's fog

taro, on 2026-12-05, looking at the captures: on 179 they see no difference
(expected: it stays flattened). On 8 and 10 the fog gets worse, and what is
worst is one tone of it that is not translucent: an opaque grey
(`#7b7b7b` in `after-map10-bsnes-000.png`, 3722 pixels of that frame,
along the bands' edges), almost black in the darker ticks (176, 220). The
rest of the fog looks right at a glance; the banding shows more when dark.

Not measured yet, a hypothesis from the prototype's code: BG3 alone is on
the main screen and the map on the subscreen, with CGADSUB add-and-halve
(`BG3_MATH = $44` in `runtime/veil.s`). Where the subscreen pixel is
transparent the console does not halve: it adds the fixed colour, and the
veil shows at full strength. A ground pixel at colour 0 of its 4-bit
palette would be that. If so, it is a bug of the prototype, not a cost of
the idea, and the fair comparison is with it fixed.

### 2026-12-05, Cardón: a question for taro

What there is to decide, again: whether the veil over mode 1 is worth taking
further, now with the opaque grey fixed. New captures, overwriting the first
ones, in `/shared/captures/2026-12-05-veil-over-mode-1/` (its README says
what changed): "before" is today's main, with the masks and TintScreen's fade.

The grey was a bug of the prototype, not a cost of the idea: the veil's most
drawn colour went to the screen's backdrop, which showed raw through the
veil's holes and took the tint. Now it blends at half like the rest and the
fix costs no colour, no VRAM, no cycle in the vblank (see the log).

What is left, measured:

* **The fog at 2 bits**: four colours a cell. In the open it looks close to
  today's; where it is thick (the dark ticks of 10) it shows in soft bands,
  without the outlines of the first round.
* **The ground's colours**: about half the 15-bit colours on screen (map 8
  535 → 294 in the open, 197 → 136 dark; map 10 646 → 357, 223 → 171).
* **Which maps**: 22 Vampires Dawn maps; 5 stay flattened, 179 among them.
* **What it gains**: the chipset's own upper layer to the pixel over the
  hero; the masks already do that for the opaque decorations.

Options:

1. **Drop it.** The masks cover most of what was wrong under the trees.
2. **Take it, with the veil at 2 bits as it is**, on the 22 maps.
3. **Take it only where the fog is thin**, keeping flattened where the veil
   is what is seen most.

Recommendation: now **2 or 1, by eye**, and I lean to **2** if the GIFs of 8
and 10 read as the same fog to taro: without the grey the open frames are
hard to tell from today's but for the trees, and the banding is only in the
thickest fog. If the bands of the dark ticks bother, 1: option 3 would split
the same map type two ways for little.

### 2026-12-05, Hornero: taro's answer: both ways, chosen per map

taro, on 2026-12-05, in the chat: the banding is clearly worse but not
terrible, and with an emulator's filter or a real TV likely acceptable.
Masks for the ChipSet's tiles would solve the same with better graphics,
limited by the objects' budget, so they want both: chosen per map in
`advocate.toml`, not by an algorithm —consistency matters: three maps of
one path should look alike—, with one of them the default so that not
every map is listed.

What follows, agreed with taro:

* The default is the masks (`masks-for-the-chipsets-tiles-above-the-hero`,
  to `todo`, built after this); the veil over mode 1 is opt-in, a list of
  maps in `[graphics]`, empty by default.
* With the list empty, every ROM byte for byte as today's `main`.
* A listed map that does not fit in mode 1 fails the build, saying so: no
  silent fallback to flattened.
* A test-game case with its golden, so the path is under the suite.
* Vampires Dawn lists Schauerwald, maps 8 and 10, for taro to play it.
* Merged first, as it works, so the masks build on it without conflicts.

## Log

### 2026-12-05, Hornero: promoted, queued for Cardón

taro chose it, as a prototype for them to judge by eye on maps 8, 10 and
179. It waits for the masks, which touch the same files in Wally.

### 2026-12-05, Cardón: started, a prototype on its own branch

From the-advocate `31b82fff` and the ports `8ea6b97f`, branches
`cardon-veil-mode1`, apart from the masks. The way:

* **Wally** (`veil_way` in `layers.rs`): a veil's map that flattened puts
  more than `ABOVE_LOST_MAX` on the wrong side of the hero, and whose veil
  has no holes, is converted in mode 1 as `Way::Mode1` converts a map with
  a panorama —the ground at 4 bits in BG1, the layer above at 4 bits in
  BG2—, with the veil as that panorama, at 2 bits in BG3. The layers come
  over black and not flattened, kept for it as `Drawn::veil_layers`. If no
  layout of mode 1 holds the ground, it stays flattened.
* **mapdata**: such a record is mode 1's with the veil's bit and a new bit
  6, "the veil is this panorama, in BG3"; it makes the cartridge assemble
  `veil.s`'s part for a veil in BG3, with an empty `veil3_table` if no map
  has a veil over a panorama.
* **runtime** (`veil.s`): bit 6 sets `VEIL_BG3` without a `veil3_table`
  record, so the veil is blended as a veil in BG3 is —BG3 alone on the
  main screen while it is up, the rest on the subscreen—, its colours stay
  out of the tint, and `veil3_load` skips it: its tiles and tilemap are the
  panorama's, which `pano.s` loads and scrolls in mode 1.

### 2026-12-05, Cardón: the prototype built, a question for taro

the-advocate `70aa422e` on `cardon-veil-mode1` (Wally, mapdata and
`veil.s`, all marked PROTOTYPE, no tests). A layout of its own,
`WINDOW_PANORAMA_M1_VEIL`, gives the layer above 256 tiles and the veil
1024 2-bit ones, which leaves the ground 128 units. Vampires Dawn: **22
maps** go over to it (8, 10, 62, 91, 133, 161, 166, 184, 247, 266, 267,
269, 319, 347, 352, 373, 380, 381, 383, 384, 385, 456), **5 stay
flattened** for lack of room (170, 179, 181, 372, 395). 179 is among them:
322 units of ground. Bank space unchanged.

Captures in motion and the colour counts in
`/shared/captures/2026-12-05-veil-over-mode-1/`; the question is in the
comments. The ports' branch has no commit: nothing in a port changes.

**2026-12-05, Hornero**: back to Cardón, to confirm and fix the opaque grey in the prototype and capture again; taro: banding alone is not enough to drop it.

### 2026-12-05, Cardón: the opaque grey is the panorama's backdrop

Not the hypothesis. The subscreen's transparency does work as it says
—fullsnes on `2131h` bit 6, and bsnes's `Screen::below` turns
`colorHalve` off when the subscreen is transparent and adds the fixed
colour—, but the ground has no transparent pixel to show it: Wally's
`mode1.rs` gives its colours entries `at + k + 1`, never 0, and the
ground comes over black, opaque everywhere. In
`build/release/adeleine/` of the prototype, `0008-fondo.png` and
`0010-fondo.png` have 0 pixels at colour 0 of their palette. And the grey
is one value whatever the ground: under its 3722 pixels on map 10 the
"before" frame shows greens and browns.

What it is: the prototype converts the veil as any mode-1 panorama,
`panorama::mode1`, which gives the colour it draws most to the screen's
backdrop —CGRAM 0, a fourth colour in every cell— and leaves those pixels
transparent in BG3. That trick assumes BG3 is behind the map; with the
veil alone on the main screen, its holes show the backdrop, and
`BG3_MATH = $44` leaves the math off for the backdrop (`2131h` bit 5),
so it comes out raw. The panoramas of 8 and 10 have 7606 and 7694 pixels
of 118,784 at colour 0, and their CGRAM 0 is (120,120,120) —15 at 5
bits, `#7b7b7b` on bsnes—. On the dark ticks the grey goes near black
because `pano_backdrop` has the tint take the backdrop as the
panorama's, while the rest of the veil stays out of it (`veil3_raw`).

The fix, two lines of the runtime: `BG3_MATH = $64`, the math on the
backdrop too, so a hole of the veil blends at half with the map as the
rest of it; and `apply_tint` copies the backdrop raw when the panorama is
that veil, as `veil3_raw` does with its other colours. The veil keeps its
four colours a cell.

### 2026-12-05, Cardón: fixed in the prototype, captured again

the-advocate `b8543dc2` on `cardon-veil-mode1`, with main (`206750ce`)
merged in at `3149faf3`; the ports' branch at main, `eba8e70a`, with no
commit. Captures overwritten in
`/shared/captures/2026-12-05-veil-over-mode-1/`, its README updated.
"before" is now `206750ce` and not `31b82fff`: main gained TintScreen's
fade since, and map 10 darkens from tick 144 —against the old build the
dark ticks differed by the fade, not by the veil—.

#### What it shows

The grey is gone: pixels at `#7b7b7b` on map 10 tick 0, 3722 → 0; the few
left on later frames (5 to 41) are where "before" shows the same grey, the
hero and the map. On the dark ticks the near-black outlines are gone too.
Brightness matches "before" once the fade ends (mean luma, map 10 tick
204+: 78.4 before, 78.6 after; in the open 108.7 / 108.9). Fifteen-bit
colours a frame, bsnes: map 8 535 → 294 in the open, 197 → 136 dark; map
10 646 → 357, 223 → 171. What is left of the first round's "hard bands"
is the 2-bit veil itself: four colours a cell, seen as banding where the
fog is thick.

#### What the fix costs

* Colours: none. The veil keeps its four a cell —the backdrop is the
  fourth—, the ground its 4-bit palettes.
* VRAM, units, layouts: none; the 22 maps and the 5 that stay flattened
  are the converter's, which the fix does not touch (not re-counted after
  the merge).
* Cycles: the math is a constant, so none in the vblank. `apply_tint`, on
  a map whose panorama is mode 1's, reads `VEIL_BG3` once (some 8 cycles
  more); on the veil's map it copies one colour instead of tinting it,
  fewer. Only on a cartridge with a veil in BG3.
* ROM: some twenty bytes of `tint.s`; bank 1 still 89 B free.

#### Where it breaks

* The math is on the backdrop while the veil is up, also on the window's
  lines, where the subscreen is empty and the fixed colour —black,
  `COLDATA` from `bank1.s`— is added without halving: nothing changes
  while it stays black. Something that leaves `COLDATA` not black with a
  veil up (only `battle_fade.s` writes it) would tint those lines.
* The veiled way's veil gets the same bit; it has no holes, so its
  backdrop never reaches the main screen. Not captured.
* `flash_backdrop` still flashes the backdrop with the rest; the veil's
  other colours are flashed too, so they stay together. Not captured.
* No test reaches any of it, as before.

### 2026-12-05, Cardón: opt-in per map, on its way to merge

From the-advocate `206750ce` (merged into `cardon-veil-mode1`, with the
grey's fix `b8543dc2` kept) and the ports `31bc8e74`. The plan, as built:

* **The choice lives in Wally's request**: `UnderTheVeil` in
  `request.rs`, `Flattened` by default or `Mode1`, a field of the
  panorama's budget —left out of the JSON when flattened, so an unasked
  request is the one it always was—. The ChipSet's masks join it as one
  more variant. No algorithm: the automatic choice by `ABOVE_LOST_MAX` of
  the prototype is gone.
* **The project asks**: `[graphics] veil_over_mode1 = [maps]` in
  `advocate.toml`, a list only, none when missing.
* **A listed map that cannot go so stops the build**: no veil, a veil with
  holes, or a ground or layer above past what the layout leaves.
* **Its layout is its alone**: `WINDOW_PANORAMA_M1_VEIL` is sent to Wally
  and chosen by mapdata only for such a map, and such a map gets no other
  mode-1 layout; otherwise a map that today goes another way could fit in
  it, and change.
* **The runtime assembles its part only on a cartridge that has one**:
  `veil_over_mode1_maps`, emitted by mapdata, gates bit 6, the math on the
  backdrop and the raw backdrop under the tint, so every other ROM is the
  one it was.
* The test game's case: **map 70, the fogwood** (the next free map), the
  canopy's mist over grass and six trees, the hero arriving under one.
  New test file `tests/test_veil_over_mode1.py`; no tuple index taken.

Main's ROMs for the byte-for-byte comparison built with the global tools
in `~/scratch/cardon/veil-ref/` (the ports at `31bc8e74`, every game and
ABL; the test game at `206750ce`).

### 2026-12-06, Cardón: with nothing listed, every ROM is main's

the-advocate `43074448` (the opt-in, nothing listed anywhere) against main
`206750ce` with the global tools, the ports at `31bc8e74` both sides: every
`.sfc` and `.msu` byte for byte equal, 38 of 38 —the nine games of the
ports' `just build` including Vampires Dawn, ABL's `release`, and the test
game's `release` and its nine test cartridges—. The comparison in
`~/scratch/cardon/veil-ref/compare-43074448.txt`.

After it, `0b32cf1d` changes only the converter's log and the
`picture-as-veil` text for a listed map; `126c213a` adds the test game's
fogwood, map 70. The guide first left the hero under the middle tree,
which hid him whole; now right below it, his head under its trunk.

### 2026-12-06, Cardón: the fogwood's goldens, and Schauerwald's own panorama

`a98da655`: the fogwood's four goldens, looked at —the hero right below
the middle tree, its trunk over the top of his head and not over his
body—; between the cores only snes9x's sixth bit of green. Seen red with
main's tools (the test game at `a98da655`, global `advocate`): no
`VEIL_SELF_FLAG` in the cartridge, and the build listing map 70's veil as
"in BG2 … the map flattened under it, 930 pixels on the wrong side of the
hero".

Vampires Dawn's first build with the list stopped: "wally: map 8: asked
for its veil over mode 1, and it has no veil". Schauerwald has a panorama
of its own that it covers everywhere, and Wally converts it first with
that panorama and only then, hidden, under the veil; the check sat where
the first pass reached it. `9aeae3a2` moves it to the end of
`draw_converted`, with a Wally case for it seen red first.

### 2026-12-06, Cardón: verified, ready to merge

The-advocate `cardon-veil-mode1` at `4c4ecdb7`, the ports' at `97557153`,
the book's `cardon-veil-mode1` at `653a719` (main merged); main had not
moved in the-advocate (`206750ce`) nor in the ports (`31bc8e74`). Run
with the branch's `.local-tools` (`advocate`):

* ports `just build`: every game built; against main's, every `.sfc` and
  `.msu` byte for byte equal but Vampires Dawn's, which lists 8 and 10
  —its log: both "its panorama goes mode1", `cloudsky` in
  `WINDOW_PANORAMA_M1_VEIL`, 825 tiles of 927 distinct, 13 colours of
  31; bank 1 still 89 B free—. ABL's `release` equal too.
* ports `just boot`: red once, `test_vampires_dawn_clouds_over_a_panorama`
  on map 8, which pinned the clouds as a veil in BG2; now BG3
  (`97557153`), and its file passes, 10 of 10. The rest, 233 passed.
  `test_leaving_a_veil_up_leaves_the_map_seen` leaves map 10 with its veil
  up, so it crosses from a veil over mode 1 now, and passes.
* ABL `just tests`: 664 passed, 2 skipped.
* `just test`: 31 passed. `just test-game`: 1575 passed, 52 skipped, 1
  xfailed, the fogwood's five included.
* `just lint`: rustfmt asked for four reflows, `c3dd2e39`; then clippy
  over the tests found Wally's request round trip without the new field,
  `4c4ecdb7` —a test-only line, which `crate-test wally --test whole_map`
  had not compiled—. Then green, Goombario included, over the test game's
  cartridges, `release` assembling the new runtime part. Wally's and the
  converter's whole crate tests pass. Both commits change no binary's
  behaviour, so the suites above, run at `9aeae3a2`'s `advocate`, hold.

What no test covers: the tint on a veil over mode 1 —the raw backdrop in
`apply_tint`— runs only where a map tints, which the fogwood does not;
Schauerwald's map 10 does (seen in the prototype's captures, not in a
test). `flash_backdrop` on such a map, and a message window over it,
neither.
- 2026-12-06, Hornero: merged into the four repos (the-advocate
  `4f121c77`, ports `9c7c1bca`, docs `8d3047f`). Verified on the merged
  tree with `advocate` installed from it: crates wally, convert and
  mapdata; `just test`; `just lint` and `just test-game` with the
  SoundFont (1575 passed, 52 skipped, 1 xfailed); ports `just build` and
  `just boot` (234 passed); ABL `just tests` (664 passed, 2 skipped).
  Delivered with `just deliver` to `/shared/builds/`: only Vampires Dawn
  was copied, every other game's ROM already there byte for byte. Not
  covered by any test, for taro to look at playing: the tint on map 10,
  a screen flash and a message window over those maps. To testing.

### 2026-12-06, Hornero: done

Closed by taro, after playing Vampires Dawn from main on the FX Pak up to
Asgar's castle, Schauerwald included. The banding of the fog at 2 bits is
what is left, and it is known.
