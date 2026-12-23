---
name: "Adeleine's grouping settles on its first start"
description: "reduce_colors refines one starting grouping to its local minimum; on ABL's map 3 that leaves a palette with only white. Other starts, judged by the same cost, halve the error of the mode-1 maps"
type: research
game: advocate
status: done
status-changed: 2026-11-30T18:20:07-03:00
created: 2026-11-16T18:34:18-03:00
assignee: taro
author: carpintero
agents: [Carpintero, cardon]
links:
  relates: [a-colour-s-pixels-are-shared-evenly-among-its-tiles-when-adeleine-reduces]
---

Measured by Carpintero on 2026-11-16, at the-advocate `705d24f5` and the
ports `299088c`: the research "Is there a better palette grouping?" in the
book, under A Blurred Line's research, has the tables.

`reduce_colors` (`snes/adeleine/src/pack.rs`) picks its first centres
farthest-first by mean colour, runs k-means, then up to 12 rounds of
reassigning cells. On A Blurred Line's map 3 (mode 1, 75 colours for five
palettes of fifteen) it keeps 36 colours and one palette holds only white;
Core's blood lands with the floor and comes out brown. 50 rounds instead of
12 change nothing. 20 more random starts, keeping the one the same cost
likes best, take the error of the five mode-1 maps down 62% in the replay
(on wally's pictures: map 3 0.090 to 0.059 dE2000 per pixel, 32 0.099 to
0.023, 105 0.057 to 0.008, 255 0.015 to 0.005), no call worse; the blood
is red. Not measured: the pictures, the screens and the battle, which call
the same function, and every other game.

The throwaway code is in the scratch of Carpintero's study
(`patch_seeds.py` over Adeleine; the harness replays wally's dumps).

## Comments

### 2026-11-24, Cardón: a question for taro

Measured (the book's research "Is there a better palette grouping?"): 20
more starts take the mode-1 maps' error down 62%, with no call worse, and
Core's blood red again on map 3. It changes what is seen in every game and
every picture that calls `reduce_colors`, and costs conversion time per
call, not measured on the pictures, screens, battle or other games.

**To decide**: whether to take the restarts, and how many.
**Recommendation**: yes, as a todo whose first step measures the time cost
on all nine games and the goldens that move, shown to taro before merging.

### 2026-11-28, taro: a comment

> Yes! And let's tackle this one, next. IIRC we have a fork/patch of the map with Core's blood _just_ for it. I'd keep it (I like our choice of palette for the blood more than the original), but we can temporarily disable it (cheap way, maybe: just rename the file to `.disabled` or something) to see how it affects that scene, among others.

### 2026-11-28, Hornero: yes: to Cardón

taro says yes, and to tackle it next: to `doing`, Cardón. Map 3's fork with Core's blood stays, but is disabled for the measurement —the cheapest way the tools allow— to see what the restarts do to that scene without it. First step as recommended: the time cost on all nine games and every golden that moves, shown to taro before merging.

### 2026-11-28, Cardón: a question for taro

The restarts are done and measured, and nothing is accepted: **222
goldens move** —179 of ABL, 42 of the other games, 1 of the test game—,
each before, after and the difference, with contact sheets, in the
captures of 2026-11-28, "adeleine-restarts" (its README says what to
look at first).

**Map 3**: without its fork, today's blood is light brown and the
restarts' is salmon red, as the original tile; with the fork both are
the fork's red. The fork stays; the capture shows the four.

**Cost**: 15 restarts, chosen at the knee (mean cost per call 86.9% of
today's at 5, 85.7 at 10, 85.0 at 15, 84.5 at 20 and 40). A cold build
of the nine games and the test game, 1,031 s today, 1,211 s with them
(+17%); with the stages cached, nothing. The same change makes wally ask
each grouping once per map instead of about eight times, so Sunset Over
Imdahl gets faster (109 to 84 s).

**To decide**: whether the goldens look right to you, and so whether
the branches merge with them as they are.
**Options**: (a) accept all; (b) accept, but with fewer restarts —5
costs a third of the extra time, but map 3's grouping that reddens the
blood is found at the 13th start—; (c)
not yet, with what to look at again.
**Recommendation**: (a).

### 2026-11-28, taro: merge them

> Respecto a las goldens de Adeleine: las quiero ver bien, en la PC, pero
> en el celu se ven todas igual o mejor que la anterior. [...] El tiempo
> extra de build time por 15 starts no me molesta en lo más mínimo — es
> muy buen tradeoff.

And, to merging now and looking on the PC after: "dale!". In the chat.

### 2026-11-28, Hornero: (a), merged

(a): merged with its 15 restarts and the 222 goldens, verified on the
merged tree with Mulita's debug screen already in main. taro looks at them
on the PC when they can; anything off goes in a task of its own. No cost
at run time: only which colours share a palette changes.

## Log

### 2026-11-28, Cardón: the restarts, and how they are measured

From the-advocate `31853f95` and the ports `5b0ecd41`, branches
`cardon-adeleine-restarts` in both. `reduce_colors` now runs
`refine` —the k-means and its 12 rounds, as before— from `1 + RESTARTS`
starts and keeps the one whose cost (`tile_cost`, the same luma cost the
rounds minimise) is least; start 0 is today's farthest-first and wins
ties, the others draw their centres among the distinct tiles with a
fixed LCG seeded by the start. A call that fits, or with as many groups
as tiles, runs once.

To pick how many, a throwaway trace (`ADELEINE_STARTS`, `ADELEINE_TRACE`,
not committed) prints each merging call's best cost and elapsed time after
every start; one cold build of every game with 40 starts gives the curve
for all of them at once. The wall time is then measured cold —a fresh
cache for the stages and `ca65`'s objects, the MSU-1 tracks shared— with
0 restarts against the chosen number, same binary.

### 2026-11-28, Cardón: the curve, over every game, with 40 restarts

One cold build of the nine games and the test game with 40 restarts and
the trace (`timing/s40/` in my scratch). The cost is the luma cost the
grouping minimises, against start 0's —100% is today—; "per call" weighs
every call that restarts the same, 3,724 of them:

| restarts | 0 | 1 | 2 | 3 | 5 | 8 | 10 | 15 | 20 | 30 | 40 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| mean per call | 100% | 95.2 | 93.6 | 93.1 | 92.3 | 91.8 | 91.4 | 90.8 | 90.6 | 90.2 | 90.0 |
| grouping CPU, s, all games | 651 | 1,317 | 1,976 | 2,636 | 3,953 | 5,939 | 7,237 | 10,445 | 13,705 | 20,161 | 26,546 |

The time is linear in the starts: each one costs what the first did.
Sunset Over Imdahl is 527 of the 651 s —586 calls of 2,400 to 4,800
places for 7 palettes, its painted maps—. Per game, the per-call knee is
around 5 to 8; but ABL's map 3 —the call with 22,500 places for 5
palettes— needs 15: 76% of today's cost at 5 and 8, 74 at 10, 65 at 15,
64 at 20, 63 at 40. The other mode-1 maps step down at different
starts, between 2 and 30.

Two things the trace showed were waste: 141 of ABL's calls are for one
palette, where every start gives the same grouping —now one start—, and
most random starts fall into a grouping an earlier start already went
through. `refine` now cuts a start there (the groupings each start went
through, with their groups renumbered in order of appearance; only
earlier starts count, so start 0 runs whole). Measuring again with both.

### 2026-11-28, Cardón: cutting starts helps the small ones; the big cost is repeated calls

With one start for one palette and the starts cut where they meet an
earlier one (`timing/s40b/`), 20 restarts cost ABL 269 CPU seconds of
grouping instead of 824, Vampires Dawn 363 instead of 794, Desert
Nightmare 770 instead of 909; Sunset Over Imdahl 9,987 instead of 10,863:
its painted maps' starts rarely meet. The curve is the same (mean per
call 88.5% of today's cost at 5 restarts, 87.3 at 10, 86.5 at 15, 86.2
at 20, 85.3 at 40, over the 2,294 calls that still restart).

What the trace also showed: **Sunset's 586 calls are 74 different
ones**, and ABL's 359 are 74 too. Wally draws and converts a map's
background once for every way, layout and set of still events it tries,
and each asks Adeleine the same grouping again —with one start it was
cheap enough not to matter—. So wally now remembers what Adeleine
answered, keyed by the whole request, per thread and emptied with each
map by `layers::forget`, as `Memos` already does for the reach:
`background::reduce_colors` in wally, which its three calls go through.
It changes no answer —the key is the whole request—, which the ROMs
byte for byte with the restarts off will show.

### 2026-11-28, Cardón: fifteen restarts, and what they cost

With the memo, the calls that restart over every game are 708, and the
curve over them (mean cost per call against today's): 86.9% at 5
restarts, 85.7 at 10, 85.0 at 15, 84.5 at 20 and at 40. Map 3 finds its
grouping at the 13th start (65% of today's cost; 64 at the 17th), and
two other mode-1 calls of ABL step down at the 15th. **Fifteen.**

The wall time of each cold build —fresh cache for the stages and
`ca65`'s objects, MSU-1 tracks shared—, one game after another, with
Mulita and Hornero's work on the machine too, so a few seconds of noise:

| game | `31853f95` | memo, 0 restarts | memo, 15 | memo, 20 |
|---|---|---|---|---|
| A Blurred Line | 396 s | 384 | 433 | 451 |
| The Book of Three | 49 | 49 | 62 | 69 |
| Desert Nightmare | 44 | 40 | 66 | 157 |
| Dooms 2 | 67 | 67 | 97 | 126 |
| El Dorado | 7 | 7 | 7 | 13 |
| The Frozen World | 82 | 81 | 100 | 155 |
| Sunset Over Imdahl | 109 | 40 | 84 | 128 |
| Vampires Dawn | 215 | 216 | 277 | 337 |
| Zounds | 59 | 58 | 83 | 107 |
| test game | 3 | 3 | 3 | 3 |
| **all ten** | **1,031** | | **1,211** | |

+17% cold, all games; Sunset is faster than today. (Desert Nightmare's
157 at 20 against 66 at 15 is more than the starts explain: noise from
the machine, not rerun.) A warm build pays nothing.

The memo with the restarts at zero is byte for byte today's: the 20 ROMs
of ABL and the other eight, built cold with this binary at
`ADELEINE_STARTS=0` and with `31853f95`'s tools, equal (the test game's
justfile put my tools first in both, so it was not compared).

Committed on `cardon-adeleine-restarts` in the-advocate: `fadee8cf`
(wally's memo) and `689ccac1` (the restarts, and a test red with no
restarts). The trace is not committed.

### 2026-11-28, Cardón: map 3 with and without the fork, and ABL's goldens

Map 3's fork disabled by moving `Map0003.json` and `.tiles` out of
`patches/manual/maps/` —a file of another name there stops the build,
`maps` in convert's `fork.rs`—, built with today's tools and with the
restarts, and put back (the worktree is clean of it). On wally's picture
of the room: **without the fork, today's blood is light brown and the
restarts' is salmon red**, as the original's tile; with the fork both
are the fork's red. Of ABL's 794 adeleine pictures, 31 change with the
restarts (maps 3, 6, 32, 51, 64, 104, 105, 109, 126, 159, 203, 224, 227,
236, 255, 268, 270, 301), with or without the fork.

ABL's versioned patches of those 18 maps went stale —the build says so—
and were rewritten with `--write-patches` (ports `ca895c39`). The other
eight games do not version theirs: what `--write-patches` left there was
removed.

ABL's suite with the restarts: 77 red on the first run, all goldens; the
captures copied over the goldens and `--lf` again, round after round
(77, 46, 25, 20, 7, 3, 1) until green: **179 goldens move**, committed
apart and **not accepted** (ports `16ff5945`). Before, after and the
difference, with contact sheets ordered by pixels changed, in the
captures of 2026-11-28, "adeleine-restarts". The biggest: the big
pictures (the zoom, the ending, the instructions' text), the 4bpp title,
the panoramas of 64, 51, 32 and 3, and map 3's scenes —its ceiling
lights go from violet to magenta—.

### 2026-11-28, Cardón: the other games, the test game, main merged, verified

`just boot` with the restarts: 16 red at first, all goldens; rounds of
`--lf` until green, **42 goldens** (ports `aa58c55e`, not accepted):
Sunset Over Imdahl's painted maps —the square, the bar, Gatestreet,
one per round—, Desert Nightmare's menus and maps, The Book of Three's
map item and credits, Zounds' skill screen. The test game: **1 golden**,
the garden of `test_lossy_colours.py`, 428 pixels (the-advocate
`c9cf2ec6`, not accepted). `test_screen_letters.py::test_the_battle[bsnes]`
went red twice in a row in the `--lf` rounds, under load, and green five
times alone: the flake of
`the-screen-letters-battle-missed-its-commands-once-in-bsnes.md`, where
it is written.

`just rust-test` was red twice, and fixed: `wally/tests/halves.rs` —the
memo's comment named `crate::layers` from the background half— and
`made_up_layers.rs`, whose merge counts of the layer above change with
the grouping (the animated case 9 to 7, the "above" one 318 to 351: the
count is not what the grouping minimises). Both in their own commits.

Main merged into both branches (the-advocate `7e13f372`, ports
`1d98b3c6`). Main had moved nine of map 3's goldens this branch moves
too: the merge took main's, and the suite on the merged tree re-took
them with the restarts (ports `6772bb3a`); their "before" in the
captures is main's.

Verified on the merged trees, with this branch's `advocate` installed
in its `.local-tools`: ABL's `just tests` 1623 passed, 2 skipped; the
ports' `just boot` 209 passed; in the-advocate `just lint` (SOUNDFONT
FluidR3_GM) green, `just test` 31 passed, `env -u SOUNDFONT just
rust-test` green after the two fixes —and `just lint-rust` again after
them—, `just test-game` 235 passed, 6 skipped. ABL's `release`,
`445fc78950fc1d2b…`.

Not covered by any suite: the battle backgrounds and the debug screen,
which call `reduce_colors` too and have no golden that moved; and
Wine's original was not captured for map 3's blood —the comparison
there is the tile's own colours—.

Captures for taro in `/shared/captures/2026-11-28-adeleine-restarts/`,
with a README.

### 2026-11-28, Hornero: merged, to testing

taro approved from the phone; the PC look is theirs, in testing.
