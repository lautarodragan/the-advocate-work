---
name: "Vampires Dawn: the fog at 2 bits, dithered"
description: "The veil in BG3 at 2 bits has three colours a cell plus the backdrop, about thirteen for the whole fog, so Schauerwald's fog comes out in bands. Dithering the veil's texture between its own levels, when Adeleine reduces it, would trade the bands for a fine grain at no cost on the console"
type: improvement
game: vampires-dawn
status: done
status-changed: 2026-12-07T03:29:10-03:00
created: 2026-12-06T23:40:54-03:00
author: taro
assignee: taro
agents: [Hornero, Cardón]
links:
  relates: [a-veil-over-mode-1-the-layer-above-in-bg2, big-pictures-and-panoramas-could-be-dithered]
---

taro, on 2026-12-06, after closing
[`a-veil-over-mode-1-the-layer-above-in-bg2`](a-veil-over-mode-1-the-layer-above-in-bg2.md):
the fog in Schauerwald shows colour banding. BG3 in mode 1 is 2 bits a
pixel on every mode of the console, so the levels are what they are; the
bands can be made less visible.

What is asked: **dither the veil's texture** —between the fog's own
colour levels, where a gradient falls between two of them— when its
colours are reduced, so a band's edge becomes a fine grain. **Not** a
checkerboard to fake transparency: the veil keeps blending at half as
`veil.s` does. Nothing changes at run time: no cycle, no VRAM, no
noticeable ROM.

Who decides colours is Adeleine (AGENTS.md, "`snes/voodoo/` does not
decide colours"), so the dithering goes where the veil's colours are
reduced, not in Voodoo.

Done means: captures of Schauerwald and the other veiled maps, before and
after, in motion, for taro to judge by eye; and, if they want it, per map
or for every veil, as taro chooses.

## Log

### 2026-12-06, Hornero: opened and given to Cardón

At taro's request ("Probemos el dithering. Lanzalo, directamente"), after
Hornero listed three ways to soften the bands: dithering, weighing the
gradients when grouping the veil's cells, and HDMA on its palettes.
Dithering first, as the cheapest and the only one that attacks the bands
themselves.

### 2026-12-06, Cardón: started

From the-advocate `ed71788a` and the ports `e71f7c11`, branches
`cardon-fog-dither` in both. The plan:

* **Adeleine** gets `dither`: a tile drawn with its palette's colours
  alone, dithered between them where its colours fell between two —an
  ordered (Bayer 8x8) and an error-diffusion (Floyd–Steinberg) way—, never
  across the tile's edge, so that the same tile dithers the same.
* **Wally** calls it for a veil in BG3 at 2 bits —`panorama::veil`, the
  `veiled` way, and `panorama::mode1` for a veil over mode 1,
  Schauerwald—, after the palettes are chosen and in place of sending
  each colour to the nearest kept one. Each cell is dithered the way of
  turning it that comes first, so mirrored cells stay one tile.
* **The project asks**: `[graphics] veil_dither = "off" | "ordered" |
  "diffused"`, off when missing, and the request carries it only when on.

### 2026-12-07, Cardón: the two ways built, and measured

the-advocate `28cdb2a1` (the dither, off unless the project asks) and
`37b576ca` (the diffused way kept to a pair, below), on `cardon-fog-dither`.

#### Which veils it reaches

The veils in BG3 at 2 bits, and only those: in Vampires Dawn, Schauerwald
(8 and 10, over mode 1) and the six `veiled` maps (11, 12, 121, 134, 135,
136, over their own panorama). The 26 other maps' `cloudsky` goes in BG2
at 4 bits, flattened, and is not touched; no other port has a veil in
BG3.

#### The numbers, Vampires Dawn

Tiles of the veil, of 927 distinct cells before grouping, and colours
kept, from `degradations.json` of each build (off is main, `ed71788a`,
the global tools):

| map | off | ordered | diffused |
|---|---|---|---|
| 8, 10 (over mode 1) | 825 | 892 | 887 |
| 11 | 797 | 859 | 861 |
| 12 | 811 | 878 | 880 |
| 121 | 824 | 895 | 898 |
| 134 | 797 | 859 | 861 |
| 135 | 804 | 870 | 872 |
| 136 | 740 | 802 | 802 |

Colours: 13 of 31 over mode 1, 12 of 31 veiled, the same three ways —the
palettes are chosen before the dither and not changed by it—. **No
grouping changed**: on every map the dithered count is still under the
budget (1024 over mode 1; what the map leaves of the shared region,
veiled), so no cell of the fog was drawn with another one's tile because
of the dither. What it costs is some 8 % more veil tiles, inside the
region the layout already reserves —the same layouts, no VRAM moved—,
uploaded once on entering the map; in ROM, the `.msu` grows 26 KB
(ordered) or 34 KB (diffused), the `.sfc` keeps its banks (0 free data
banks and bank 1's 150 B the three ways). No cycle at run time: the
runtime is not touched.

How near the source, on Schauerwald's veil reconstructed as Wally sees it
(the same 825/892/888 tiles), blurred 3x3 in linear light —how the eye
blends neighbours— and compared in Lab: mean error off 1.48 ΔE, ordered
0.97, diffused 0.77 when free among the palette, 0.86 kept to a pair;
pixels past 3 ΔE: 9.4 %, 4.8 %, 3.9 %, 4.5 %.

#### Where each breaks

* **Error diffusion across the cells' edges**, the textbook way: 1452
  distinct cells of Schauerwald's 1856 places, against the 1024 BG3's
  tilemap can name and the layout gives. It cannot fit; grouping them back
  would have to stay inside each palette and would undo the grain where
  the k-means merges. So both ways stay **inside each 8x8 cell**, which
  keeps the count to the cells the grouping already chose (927 at most).
* **Inside a cell**, the seams: each cell has its own palette, so where
  two neighbouring cells got different palettes the grain changes at the
  edge, a faint vertical or horizontal line here and there. It was there
  as a band edge before; now it is the only edge left.
* **Diffused, free among the palette**: the error a cell's last row could
  not pass on picked a far colour, single dark specks in light fog. Kept
  to the pair the colour falls between, as the ordered way, the specks go,
  at 0.09 ΔE of mean error.
* **Ordered**: Bayer's cross-hatch is regular, visible at 3x as a fine
  screen; at 1x under the half blend it reads as grain.
* **Where it would break in tiles**: a veil whose grouped cells pass the
  budget once dithered —not Vampires Dawn's; the closest is map 121, 898
  of what is left—. Then `fitted` groups tighter, as it does for any veil
  that does not fit: detail of the fog lost to the grouping, not to the
  dither.

#### What I chose, and why

**The tools: off by default.** `[graphics] veil_dither` missing is
`"off"`, and every request and ROM is the one it was: dithering is not
right for every veil —a drawn one with hard edges on purpose would turn
to grain—, so a project asks for it.

**Vampires Dawn: `"diffused"`**, in its own commit of the ports
(`a2a319b2`), apart from the tools' so that reverting it is the fog as it
was. Nearer the picture than ordered (0.86 against 0.97 ΔE) for the same
tiles, and without Bayer's regular cross-hatch, which at 3x reads as a
screen. Both take the bands away; the numbers alone do not make it
obvious enough to choose for taro, so it is taro's by eye, with off,
ordered and diffused side by side.

Captures, both ways and today's, in motion and still, with the veil alone
against its source picture, and the build with diffused, in
`/shared/captures/2026-12-06-fog-dithered/`. The original was not
captured: reaching Schauerwald under Wine is playing the intro by hand,
and the fog's reference is its picture, which is there.

### 2026-12-07, Cardón: verified, to testing

Branches `cardon-fog-dither`: the-advocate `c3522f02` (`28cdb2a1` the
dither, `37b576ca` the diffused way kept to a pair, `c3522f02` rustfmt),
the ports `a2a319b2` (Vampires Dawn asks for `"diffused"`, the judgement,
alone), the book `17e446f`. Main had not moved in any of the three
(the-advocate `ed71788a`, the ports `e71f7c11`, the book `845cd41`). To
install when merging: `advocate`.

Run with the branch's `.local-tools` (`advocate`, from `37b576ca`; the
last commit is formatting only):

* `just crate-test adeleine`, `wally`, `convert`: green. The new tests
  —Adeleine's four of `dither`, Wally's three of `panorama` and the two
  whole-map cases asking `veil_dither`— each seen red first: without the
  dither, without the turn of the cell, and with the request's field not
  reaching the conversion.
* `just test`: 31 passed. `just lint` with the SoundFont: green, after a
  rustfmt reflow (`c3522f02`), Goombario included.
* `just test-game` with the SoundFont: 1581 passed, 52 skipped, 1
  xfailed. No golden moved: the test game does not ask for the dither.
* ports `just build`: every game built; book-of-three, desert-nightmare,
  dooms2, el-dorado, frozen-world, sunset-over-imdahl and zounds byte for
  byte the `.sfc` and `.msu` of the main checkout's builds, and ABL's
  `abl.sfc` too (sha256 `3717098f…`); Vampires Dawn differs as asked, and
  its build with the key missing (the global tools) is byte for byte
  main's.
* ports `just boot`: 241 passed. ABL `just tests`: 664 passed, 2 skipped.

What no test covers: **the dither on a ROM**. No test-game case asks for
it, so no golden shows a dithered veil; what guards it is Wally's and
Adeleine's tests on the conversion, and Vampires Dawn's boot, which does
not look at the fog. Nothing at run time changed —the runtime is not
touched— so the risk is in what is seen, which is taro's to judge with the
captures and the build in `/shared/captures/2026-12-06-fog-dithered/`.

Not done: the 26 Vampires Dawn maps whose `cloudsky` goes in BG2 at 4
bits are not dithered —fifteen colours a cell, not asked—; the key
reaches only veils in BG3.

### 2026-12-07, Hornero: taro's verdict

taro played the branch's build in Mesen2 and on the FX Pak, on a TV:
"se ve espectacular". The diffused dither stays on for Vampires Dawn; the
ports' commit goes in with the merge. The captures folder
`/shared/captures/2026-12-06-fog-dithered/` was deleted at their word.

### 2026-12-07, Hornero: merged and verified: done

Merged: the-advocate `ffa74145` (in `c4f19082`), the ports `9128d6c0` with
the dither on for Vampires Dawn, the book `8724cc5`. Verified on the
merged tree with `advocate` installed: the crates adeleine, wally, events,
convert and mapdata, `just test`, lint, the test game 1583 passed, the
ports' build and boot 241 (again after the ports' commit), ABL's suite
664. No golden moved. Done at taro's word: seen on the FX Pak.
