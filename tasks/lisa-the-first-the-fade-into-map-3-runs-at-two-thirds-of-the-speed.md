---
name: lisa-the-first-the-fade-into-map-3-runs-at-two-thirds-of-the-speed
description: "The door from LISA's map 2 to map 3 starts a tint fade of 5.3 s back to neutral, and while it lasts the map runs at some 1.55 frames a tick, 39 fps; then at 1"
type: bug
status: testing
status-changed: 2026-12-17T03:55:58-03:00
created: 2026-12-17T00:35:31-03:00
author: Hornero
agents: [Hurón]
game: lisa-the-first
assignee: taro
links:
  relates: [a-tint-asked-for-again-every-frame-costs-three-frames, apply-tint-takes-three-to-five-frames-on-some-abl-maps]
  found: [a-saturated-tint-in-battle-works-out-each-colour-with-the-multiplier]
---

Reported by taro on 2026-12-16, in chat:

> al entrar al Mapa 3, hay un tint, que también laggea mucho. si apago el tint por debug menu, el lag se va

Map 2's events 4 and 5 teleport to map 3 and then ask for `TintScreen
[100, 100, 100, 100, 53]`, from map 2's own (70, 70, 40, 80).

**Measured** on snes9x, the delivered cartridge (the-advocate `b51ee95e`,
ports `e44e9f37`), walking through the door (`~/scratch/hornero/lisa.py tint
2 10 left`): 1.25 frames a tick in the first 60 ticks, 1.55 to 1.6 until the
fade ends, and 1.0 from then on. Map 3 without the fade: 1.0.

It is not `a-tint-asked-for-again-every-frame-costs-three-frames`, whose fix
is in this build: here the tint does change, and each change has
`apply_tint` rebuild the palettes, in two halves on two ticks
(`tint_fade_tick`, `event_tint`). Each of the three channels and the
saturation changes 20 to 60 times over the 318 ticks.

**To do**: profile the fade (`just profile` starts from a jump, so it needs
the door or a fade asked for from outside), and make a half fit in what a
tick of this map has left. What is cheaper is open: fewer colours per tick,
the tables only of the channels that changed, or fewer steps where the
15-bit colour does not change. What is seen must stay RM2k's.

## Log

### 2026-12-17, Hornero: opened

Born in `todo`: measured.

### 2026-12-17, Hornero: Queued

taro said to launch it. It waits for one of the three agents running to finish: three at a time is the limit.

### 2026-12-17, Hurón: The fade's profile, and what to do

Worktrees in `~/scratch/huron/fade/`, branches `huron-fade`, from the-advocate `406db83c` and the ports `08d4c3dd`.

On Mesen2's core, LISA's map 3 with the same fade written from outside, (70, 70, 40, 80) to neutral in 318 ticks, and the line profiler over it (`~/scratch/huron/fade/prof.py`, in the units of `just profile`: 262 lines a frame):

    map 3 without the fade     84 lines of work a tick, 90 at most
    the fade                   495 frames for 318 ticks, 1.557 a tick
    first half of a step       696 lines: 113 colours —96 of the background, the backdrop, 16 of the layer above— and the tables, 21
    second half                289 lines: 47 colours —32 of the sprites, the leader's 15—
    a colour with saturation   some 6 lines, of which `saturate_color` 4.8
    a colour without           0.73 (`neutral_colors`)

**The whole cost is `saturate_color`**: three 24-bit products for the gray and a product and a division per channel, colour by colour. `TintScreen` from (100, 100, 100, 100) to (0, 0, 100, 100) on the same kind of map loses nothing.

**Steps that change nothing**: the values move on 61 of the fade's 159 steps, and 58 of the 61 change at least one 15-bit colour of the map. So skipping the steps that change no colour saves three of 61, and rebuilding only the tables of the channels that changed saves part of 21 lines of 985: neither is the fix.

**ABL's maps** of `apply-tint-takes-three-to-five-frames-on-some-abl-maps`, the same two fades in 120 ticks, frames a tick neutral / with saturation: 54, 1.01 / 2.60; 87, 1.00 / 2.48; 88, 1.00 / 1.98; 89, 1.01 / 2.53; 90, 1.01 / 2.26; 91, 1.00 / 2.05; 175, 1.00 / 2.97. **It is the same cost**: nearly every map of that list is one whose own pages tint with a saturation that is not 100.

#### The choice

Cheaper saturation, with the same result to the bit: the gray from two tables indexed by the colour's two bytes, and what each channel becomes from a 63-entry table per step, indexed by its distance to the gray. And the layer above in the lighter half of the step, where it is. No frame differs from what is drawn today but in arriving on time.

The test, red on both cores, is the-advocate's case `tint-fade-saturated`: 318 ticks take 495 frames, with every colour right.

### 2026-12-17, Hurón: The fade at full speed, and ABL's maps with it

the-advocate, branch `huron-fade`:

- the test, case `tint-fade-saturated` on the showcase (map 3; variable 2340): 318 ticks took 495 frames on both cores, with every colour right;
- the saturation in tables, `runtime/tint_saturated.s`: the gray from two tables indexed by the colour's two bytes, exact on the 32,768 colours (`light.rs` in `rm2k-snes-mapdata`, with a test over every one), and one table of 63 distances to the gray for the three channels. And the layer above in the half of the step with fewer colours;
- `channel_table` builds a brightening table in one walk and not in three passes: 19 lines for the three against 37. Without it a fade past neutral, (100, 100, 100, 100) to (60, 130, 110, 200), still went two lines over the frame on LISA's map 3.

#### LISA's map 3, the same profile

    the fade to neutral       495 frames -> 318, for 318 ticks
    a step's two halves       696 and 289 lines -> 140 and 88
    work a tick, at most      786 lines -> 230, of 262
    a fade to (60, 130, 110, 200) in 120 ticks   355 frames -> 120

Through the door itself, `lisa.py tint 2 10 left`, tick by tick on snes9x: the only tick of more than a frame is the map's load, of 4; before, two in six while the fade lasted.

Every tinted entry compared on every step with RM2k's arithmetic, before and after: the same, and the nine of the layer's text copies, which are untinted, the same before and after.

#### ABL's maps of the other task

Their own pages, untouched, the first 240 ticks after a jump to (10, 10), in frames on snes9x, before and after:

    54   273 -> 247     91   303 -> 240     230  311 -> 240
    87   330 -> 240     175  360 -> 240     265  348 -> 241
    88   300 -> 240     209  249 -> 241     266  285 -> 240
    89   330 -> 240     229  308 -> 246     267  301 -> 241
    90   300 -> 240

And the fade from (70, 70, 40, 80) to neutral in 120 ticks, frames a tick on Mesen2's core: 54, 2.60 -> 1.48; 87, 2.48 -> 1.00; 88, 1.98 -> 1.00; 89, 2.53 -> 1.03; 90, 2.26 -> 1.03; 91, 2.05 -> 1.00; 175, 2.97 -> 1.00; 209, 2.48 -> 1.01; 229, 2.36 -> 1.00; 230, 2.48 -> 1.00; 266, 2.53 -> 1.00; 267, 2.26 -> 1.23.

54 and 267 do not fit because of the rest of their tick: 54 does 162 lines without a tint, 207 at most, and 267 some 108 to 152 plus a page's pictures, with 128 sprite colours in one half. Neither asks for that fade: 54's own is six frames. Map 41 could not be stood on: its page takes the hero to map 40 at once.

### 2026-12-17, Hurón: Verified, to testing

Over the branches with `main` merged (the-advocate `41949962`, ports `04c7ab02`), with this branch's tools, one at a time:

- `just test`, 36 passed; `just crate-test mapdata`; `just lint`, rustfmt, clippy and Goombario over every cartridge;
- the ports' `just build`, without tracks, and `just boot`: 277 passed;
- ABL's `just tests`: 660 passed, 2 skipped; `abl.sfc` sha256 `264d37116807848a…`;
- `just test-game -n 4` with FluidR3_GM: 1860 passed, 55 skipped, 1 xfailed.

After that only `main`'s CI commit for ffmpeg was merged. No golden moved.

**Bytes**, the same in the eleven ports compared —Vampires Dawn has no figure from before—: bank 0 gains 184 and `BSS` 33; `FAR4` gives 1344, 768 of them the gray's tables, and the one with least left keeps 8763 (Vampires Dawn). `FAR3` and the other banks do not change.

**What no test covers**: the fade's speed on ABL's maps and on LISA's door, measured by hand; the panorama's, the veil's and the sandstorm's paths with a saturated tint; and the real console, where the fade has not been seen.

When merging: `just install advocate` (the converter writes the gray's tables). The same branch name in the-advocate, the ports —merges only— and the book.

Found and not fixed: [`a-saturated-tint-in-battle-works-out-each-colour-with-the-multiplier`](a-saturated-tint-in-battle-works-out-each-colour-with-the-multiplier.md), a draft.

### 2026-12-17, Hornero: Merged and verified

Merged into main: the-advocate 84ceecdd, docs 0711b72f; the ports have no change. Each merged tree is the same as Hurón's branch, which had main merged, so the runs of the report hold for it: just test, the mapdata crate's tests, just lint, just test-game with FluidR3 (1860 passed), the ports' just build and just boot (277 passed) and ABL's suite (660 passed). No golden moved.
