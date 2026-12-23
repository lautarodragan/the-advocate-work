---
name: "GROUND_LOST_MAX counts a still pixel once per animation frame"
description: "Wally counts the ground's merged pixels over every frame of the ChipSet's animation at once, so on a map with three frames a still pixel counts three times, and GROUND_LOST_MAX (1,024) is in practice a third of that on screen"
type: bug
status: done
status-changed: 2026-12-03T01:14:32-03:00
created: 2026-12-02T16:33:24-03:00
assignee: hornero
agents: [aguara, carpintero]
author: hornero
links:
  found-in: [vampires-dawn-the-hero-s-legs-vanish-on-a-crowded-night-map]
---

Found by Aguará on 2026-12-02, baking Klennar's blood (Vampires Dawn's map
6): the converter's log tallied the ground's merged pixels as 363 where
the background diff showed 121. `convert` in
`rm2k-snes/wally/src/background/layers.rs` counts colours over the
animation's frames all at once (`all = base + variants`), and Klennar's
ChipSet has three, so each still pixel of ground counts once per frame:
363 = 3 x 121. `GROUND_LOST_MAX` (1,024) is compared against that
multiplied count, so on an animated map the real limit on screen is lower
than it reads.

Not measured: the animation frames of Klennar were not counted (it is the
arithmetic and the code), and which other maps sit near the limit because
of it. What to decide: whether the limit counts what is seen (one frame,
or the frames' union) or stays as it is and its comment says so.

## Comments

### 2026-12-02, Hornero: a question for taro: the limit's number

Carpintero's measure is in the log. With the average, **no decision
changes in any port and no ROM moves**: only five comparisons reach the
count today (Klennar, three maps of Desert Nightmare, the test game's
vigil), all far under the limit, and every pixel lost is a still one.
Built with `decorative_events = true` (which Vampires Dawn does not set),
three maps would change: map 95, Weg, whose translucent river goes from
dithered to blended (1578 today, 526 averaged), and two house interiors
(283, 400) whose decorations go into the background. Captures:
`/shared/captures/2026-12-02-ground-lost-recount/`.

The catch: `GROUND_LOST_MAX` (1,024) was calibrated in today's units,
on that very river (Calandria, 2026-10-06: opaque costs the ground 204,
blended 1557, so it goes opaque). With the average and 1,024 kept, the
river Calandria meant to reject would pass.

Options:

* **(a) The average, and the limit rescaled to 341** (1,024 / 3, the
  river's three frames): the limit keeps rejecting what it was set to
  reject, now in pixels seen on screen. Nothing moves today.
* **(b) The average, and 1,024 kept**: a looser limit; nothing moves
  today, but Weg's river would blend if the game ever turns decorations
  on.

**Recommendation: (a)**, and only `ground_lost` changes —Adeleine's
`Merge::pixels`, which the versioned patches carry, stays as it is—, with
the limit's comment saying what it counts and why 341.

### 2026-12-03, Hornero: (a), built by Hornero

taro, the next day, to "two small changes in Wally" —the average, and the
limit at 341—:

> Oki. Estamos al 95% del uso semanal. Se resetea en ~23hs. Si es realmente
> chico el cambio, lanzalo y ya.

So (a), written by Hornero in the-advocate's `2e683d85`.

## Log

### 2026-12-02, Hornero: opened

From Aguará's report; left a draft: the fix depends on what the limit is
meant to bound.

### 2026-12-02, Hornero: the count taro prefers, and the measure first; to Carpintero

Hornero to taro, the same day: a still pixel counted once per frame
measures nothing real —it is seen wrong all the time, once—, so the limit
reads differently on a map that happens to have an animated autotile
elsewhere; an animated pixel is arguable. The coherent count is **the
pixels seen wrong on screen on average**: summed per frame and divided by
the frames —a still pixel 1 on any map, an animated pixel wrong in every
frame 1, one wrong in a single frame of three ⅓—; the other coherent one
is the pixels wrong in some frame. taro:

> Oki. Me parece buena idea, la tuya. Podrías lanzar esa medición ahora?

So, before changing the limit: measure, over every game's maps, which
ones change their decision (a merge rejected today that would pass, or
the other way) with the average count, and by how much. To Carpintero.

### 2026-12-02, Carpintero: where the count is used, and the sweep over every game

Started from the-advocate `08e716c2`, the ports `db5d5798`. Nothing of it
is committed outside this log: the instrumented Wally lives uncommitted
in a scratch worktree of the-advocate, branch `carpintero-recount`.

#### Where the count is compared

`git blame -C --diff-algorithm=histogram` on `rm2k-snes/wally/src/map.rs`:

* **`GROUND_LOST_MAX`** (`4 * 16 * 16`) and **`ground_lost`** were born in
  `89cae297` (2026-10-06, Calandria), with the decorative events. Its
  calibration, from that commit: Vampires Dawn's map 95 (Weg), the river
  opaque costs its ground 204 pixels, blended 1557, "so it does not go
  blended". Both numbers are today's count, over every drawing.
* **`same_split(…, decor)`**, the decorations' ladder —all of them, the
  translucent ones dithered, then by CharSet—: a decoration goes into the
  background only if the reference merges nothing and the ground loses at
  most `GROUND_LOST_MAX` pixels to the decoration's colours. From
  `89cae297` too. Reached only by games with `decorative_events = true`:
  **Desert Nightmare alone**.
* **`group_events`**, the still events drawn into the background as a
  group: kept only if they fit, keep the rest of the split and lose at
  most `GROUND_LOST_MAX` of the ground. From `e0c6edc9` (2026-12-02,
  Aguará, Klennar). Reached by the maps with `baked_events` (ABL and
  Zounds all of them, Vampires Dawn 6, The Frozen World 128, the test
  game's six); it acts only where a group exists.
* The log line `ground-merged-for-a-group` prints the same sum; nothing
  else compares against it. `ABOVE_LOST_MAX`, the other "four cells", is
  fed by `raise_above` over the layer above, which is drawn at step 0
  only: it has no frames, and is not this count.
* `Merge::pixels` itself is Adeleine's weight (`counts` over every
  drawing) and travels to the answer and to `patches/auto/` as each
  merge's pixels (`convert/src/maps.rs`, `patches/src/lib.rs`). **A fix
  that rewrote `pixels` would make every animated map's merges in
  `patches/auto/` stale**, in every game; a fix in `ground_lost` alone
  touches none.

`layers.rs`' `all = base + variants`: `variants` holds, per family, its
drawings but 0, the other family at 0 (`rm2k-render`'s `render_on`), so
a map with water and animated tiles draws 6 pictures, and a still pixel
counts 6 times; with water alone 3, animated alone 4.

#### How it was counted

`background/recount.rs` (new, measurement only) gives each merge, from
the grids before merging, four numbers: today's (every drawing once,
equal to `pixels` on every map but one: Vampires Dawn's 400 with
decorations, 2548 against 2552, a merge whose pixels Adeleine counts
with another's, not followed), **the average** (taro's: per place, the
drawings of the family that animates it, each 1/n —still places count 1,
water 1/3 each, animated 1/4 each—), the average **as the console shows
it** (water goes 0, 1, 2, 1, `runtime/chipset_animation.s`, so 1/4, 1/2,
1/4) and **the union** (a pixel counted once if any drawing has the lost
colour). The same for mode 1 and veiled maps, by place. Both comparison
sites log the four and the verdict of each; `WALLY_RECOUNT` picks which
decides. Logged only where the count decides —past `fits` and
`same_but_the_background`, and for decorations with a reference that
merges nothing—; the rejections before it are logged apart.

Each game's `release`, `--without-tracks --force`, every port and the
test game, a fresh cache per mode. Today's mode gives `abl.sfc`
`925008ed…` and Vampires Dawn `5bae5f7a…`, the same as the ports'
checkout at `db5d5798`.

#### What reaches the count, today

| game | map | site | today | average | seen | union | limit |
|---|---|---|---|---|---|---|---|
| Vampires Dawn | 6 (Klennar) | group, 72 members | 363 | 121 | 121 | 121 | 1,024 |
| Desert Nightmare | 112 | decor, 1 | 0 | 0 | 0 | 0 | 1,024 |
| Desert Nightmare | 168 | decor, 3 | 0 | 0 | 0 | 0 | 1,024 |
| Desert Nightmare | 182 | decor, 2 | 0 | 0 | 0 | 0 | 1,024 |
| test game | 69 | group, 6 | 0 | 0 | 0 | 0 | 1,024 |

That is every comparison of every map of the nine ports and the test
game. **No decision changes with any count**, and none is within 25 % of
the limit (768) with any. Desert Nightmare's other ten maps with
decorations (47, 48, 102, 103, 105, 106, 178, 179, 180, 181) never reach
the count: 48 moves the rest of the split, and the other nine have a
reference that already merges 2 to 80 colours, which the ladder refuses
whatever the count. Their log line says "moved the background's CGRAM
split" for both reasons.

**No ROM moves**: with the average deciding, the release ROMs of the
nine ports and the test game come out byte for byte those of today's
mode. Every count is at or below today's, and today nothing is rejected
by the count, so the union and the console's average cannot move one
either (not built: implied).

All four alternatives agree on every map measured: the lost pixels are
all still ones, so each is today's divided by the drawings (3 with
water, 4 with animated tiles). They would part only where a lost colour
sits in an animated cell, and no map measured has one.

### 2026-12-02, Carpintero: the same, with decorations on in Vampires Dawn

Since the ports only reach the count on five maps, Vampires Dawn was
built once more with `decorative_events = true` —which its
`advocate.toml` does not set—, the case `GROUND_LOST_MAX` was calibrated
on, once with each count deciding (fresh caches). 35 maps reach the
count; these change their decision:

| map | what | today | average | seen | union | limit | today decides | average decides |
|---|---|---|---|---|---|---|---|---|
| 95 (Weg) | 57 translucent decorations, the river | 1,578 blended; 195 dithered | 526; 65 | 526; 65 | 526; 65 | 1,024 | dithered | blended |
| 283 | 2 decorations, a house's interior (Town01) | 1,480 | 370 | 370 | 370 | 1,024 | objects | in the background |
| 400 | 3 decorations, a house's interior (Town01) | 2,548 | 637 | 637 | 637 | 1,024 | objects | in the background |

Within 25 % of the limit (768–1,280): today only map 249 (792); with the
average, none (the highest is 400's 637). The release ROMs differ, as
they must (`499f4105…` average, `c408fc3d…` today).

**The average flips the very case the limit was set on**: map 95's
blended river cost 1557 on 2026-10-06 and was rejected for it; on
average it is 526, half the limit. So the limit was calibrated in today's
units: changing the count without dividing the limit (by ~3 for water)
loosens it for every animated map. With the ports as they are nothing
moves either way; with decorations on in Vampires Dawn, the average lets
a blended river and two houses' furniture into the background.

Captures, today | average | difference of the background as Adeleine
leaves it: `/shared/captures/2026-12-02-ground-lost-recount/`. Map 95:
the river blended over its ground where today it is dithered. Map 400
(and 283): two paintings and a shelf's colours go into the background,
and the ground's walls, books and chairs shift a shade where their
colours merged. Not seen in an emulator nor played: Adeleine's picture
only.

#### Not measured

* Mode 1 and veiled maps get the recount by place, but no map that
  reaches the count is one, so that path ran on no case.
* "Seen" weights a water drawing as the console cycles it (0, 1, 2, 1);
  it does not know that on map 95 29 of 71 water tiles stand still on
  drawing 0 for lack of WRAM, where today's count and the average both
  count frames the console never shows.
* Desert Nightmare's log says "moved the background's CGRAM split" also
  for nine maps refused because their reference already merges colours:
  a wording, not filed.

#### Recommendation

Change `ground_lost` alone to the average (taro's count), **not**
`Merge::pixels` —that would make `patches/auto/` stale for every
animated map—, and say in `GROUND_LOST_MAX`'s comment what it counts.
It moves no ROM of any port today. Whether to keep 1,024 or rescale it
(~341 keeps Weg's blended river out) is taro's: with the average, the
2026-10-06 calibration no longer holds.

### 2026-12-03, Hornero: built, done

the-advocate `2e683d85`: `ground_lost` divides by the map's drawings
(`Background::drawings`, new), `GROUND_LOST_MAX` is a third of what it was,
and the groups' warning gives the same count. A unit test pins a still
pixel at 1 and Weg's river on the limit's two sides. `Merge::pixels` stays.

Verified with `advocate` and `wally` reinstalled: the nine ports'
`release` byte for byte the last delivery's; `just test` 31, `just lint`
green, the test game 1555 passed / 50 skipped / 1 xfailed, the ports'
`just boot` 228, ABL's `just tests` 666 passed / 2 skipped, the
workspace's Rust 1307 on a second run (the first stopped at three flaky
fxpak pty tests). Not covered: no map that reaches this count is mode 1 or
veiled, so their `drawings` is only compiled. Nothing to deliver.
