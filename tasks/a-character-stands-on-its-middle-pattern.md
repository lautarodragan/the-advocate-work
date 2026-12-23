---
name: "A character stands on its middle pattern"
description: "RM2k draws an event on its page's pattern only with a fixed graphic or spinning; any other stands on the middle one, and the ROM draws the page's pattern: a step where RM2k shows feet together"
type: bug
status: done
status-changed: 2026-12-01T16:58:36-03:00
created: 2026-11-18T12:34:19-03:00
assignee: taro
agents: [cardon, tijereta]
author: cardon
links:
  found-in: [abl-the-hover-tram-s-crowd-is-cut]
---

Seen by Cardón on 2026-11-18, in
[`abl-the-hover-tram-s-crowd-is-cut`](abl-the-hover-tram-s-crowd-is-cut.md),
with the-advocate at `44e25d4f` and the ports at `45ed2bf`.

**What happens**: on ABL's Hover-Tram (map 13) five people of the standing
row —`EV0016` to `EV0020`, `Future3` 6— have pattern 2 on their page and
animation type 0. RPG_RT 2015 under Wine draws them on pattern 1, feet
together; the ROM draws pattern 2, mid-step (the golden `tram-trip-10`
before the Hover-Tram's fork). EasyRPG says the same as RPG_RT:
`Game_Event::SetupFromPage` sets the page's pattern only for
`AnimType_fixed_graphic` and `AnimType_spin`, and every other character
starts on `Frame_middle`.

**Where**: `page_graphic` in `rm2k-snes/convert/src/maps.rs` takes
`page.pattern` whatever the animation type; `git blame` gives the move of
the Python converter to Rust, not a decision.

**How much**: 78 pages of ABL, on 46 maps, have a pattern other than 1
with an animation type that is neither 4 nor 5 (counted over `data/maps/`).
Map 13's no longer count: its fork bakes those five on the middle pattern,
as RPG_RT draws them.

**How to see it**: map 13 at the start of the trip, in RPG_RT and in a ROM
built before the fork —the five backs at (3,9), (5,9), (11,9), (12,9) and
(15,9) step in the ROM—. Captures side by side in
`/shared/captures/2026-11-18-hover-tram-patch/`.

## Log

### 2026-11-24, Cardón: to todo

Still so at the-advocate `8b069fc2`: `page_graphic` in
`rm2k-snes/convert/src/maps.rs` (line 64) takes `page.pattern` whatever
the animation type; easyrpg's `Game_Event::SetupFromPage` and RPG_RT under
Wine (map 13, captures in that draft) both stand non-fixed, non-spinning
characters on the middle frame. It goes towards RM2k with nothing to
choose; ABL's goldens with those 78 pages move. `wally/src/events.rs`'s
`page_graphic` takes a `pose` already made, so the place is the
converter's. The book's ABL Known issues line goes with the fix.

### 2026-11-28, Tijereta: the rule in rm2k-rules, and three readers of it

Taken from the-advocate `8e98a581` and the ports `55e66777`, on branches
`tijereta-middle-pattern`.

The numbering, from liblcf's `rpg/eventpage.h`: `AnimType_fixed_graphic`
is 4 and `AnimType_spin` 5. easyrpg's `Game_Event::SetupFromPage` sets
the page's pattern only for those two, and `ResetAnimation` puts every
other one back on `Frame_middle` whenever it stops; the save's
`anim_frame` starts at 1.

`git blame` on `page_graphic` in `rm2k-snes/convert/src/maps.rs` gives
`97827508` (the move from the Python converter) and `cab6995d`: neither
chose it. The page's pattern reached the cartridge by three roads, and
all three take it now from one rule, `rm2k_rules::charset::standing_pattern`
and `page_pose`:

* the converter's `page_graphic`, the pose each page record carries —what
  the runtime applies when a page becomes active—;
* Wally's `events`, the `pose` of each page it reads: the baked events,
  the pieces it paints and the rows of the sprites;
* `rm2k_rules::event::page_graphic`, which nothing calls today but says
  what a page draws.

And `painted_piece` in the converter's `trim.rs` compares the pages'
looks by the pose they draw, not by the raw pattern. The spinning page's
pattern (`route.rs`, the `own.pattern` of the record) and a route's
graphic change, which keeps the walk where it was, already did what RPG_RT
does.

Shown red before the fix, green after: `a_character_stands_on_its_middle_pattern`
in `rm2k/rules/tests/rules.rs`, in Wally's `events.rs` and in the
converter's `maps.rs`, each over the seven animation types.

#### How many pages, per dump

A CharSet page with a column other than the middle one and an animation
type that is neither 4 nor 5 (tile pages draw no pose, and are left out),
counted over each game's `data/maps/` at the ports `55e66777`:

| game | pages | maps |
|---|---|---|
| ABL | 78 | 46 |
| The Book of Three | 60 | 16 |
| Desert Nightmare | 6 | 4 |
| Dooms 2 | 0 | 0 |
| El Dorado | 3 | 3 |
| The Frozen World | 75 | 19 |
| Sunset Over Imdahl | 5 | 4 |
| Vampires Dawn | 188 | 26 |
| Zounds | 11 | 5 |

### 2026-11-28, Tijereta: ABL's release stopped linking, and the packing's guard

Built with the fix, ABL's release did not link: `ld65: Range error in
module runtime/message_face.s, line 335`, `lda f:message_face_ptr + 2, x`.
ABL has no faces, so `message_face_ptr` is a one-byte table, and the new
maps left the packing ending with it on `$FF:FFFF` —in `BANKFF`, where
before it sat at `$E9FFFF`—: `+ 2` is past 24 bits. Making that table three
bytes only moved the failure to the next one, `share_data`, also one byte
and read at `+ 4` (`runtime/shared_poses.s`, line 64).

So the packing leaves the last 256 bytes of `$FF`, the end of the address
space, empty: `TOP_GUARD` in `rm2k-snes/cartridge/src/banks.rs`, with a
test red before and green after
(`nothing_ends_on_the_last_byte_of_the_address_space`). It is a commit of
its own, `cartridge: the packing leaves the last 256 bytes of $FF empty`;
it costs 256 bytes of one bank in every cartridge whose packing reaches
that far.

### 2026-11-28, Tijereta: the nine games built before and after

Each game's `release` built in the ports worktree with the global tools
(the-advocate `8e98a581`) and with this branch's (`advocate`, `wally`,
`convert` installed locally, the packing's guard included), and compared
map by map: each map's row of `map_table` and its entry of `map_code` with
every label they name replaced by the hash of its block, recursively
—so a block that only got another number or bank is not a change—, and
its images in `adeleine/`. `map_table` and `adeleine/` are what is drawn
on load; `map_code` alone is the page records and the bytecode, what a
page that becomes active later draws.

| game | maps moved | which |
|---|---|---|
| ABL | 47 | 1 3 8 9 13 20 21 23 26 28 32 37 38 40 47 48 57 59 68 69 74 83 94 95 99 114 121 130 152 159 160 165 166 178 199 203 205 206 207 235 245 246 261 271 278 300 310 |
| The Book of Three | 16 | 7 16 20 27 31 41 46 52 53 56 61 62 64 76 78 82 |
| Desert Nightmare | 13 | 18 27 33 48 57 71 82 83 84 87 126 132 170 |
| Dooms 2 | 0 | |
| El Dorado | 3 | 4 7 11 |
| The Frozen World | 19 | 1 10 22 37 38 39 44 45 53 58 95 101 114 115 120 131 133 140 147 |
| Sunset Over Imdahl | 4 | 39 46 50 57 |
| Vampires Dawn | 26 | 17 25 29 39 44 47 50 51 52 58 72 75 92 96 97 101 102 103 160 201 219 236 240 241 301 338 |
| Zounds | 7 | 13 17 21 85 96 110 184 |

Against the count, every counted map moved but two, and the maps that
moved without being counted are explained:

* **Tile pages** —an event drawn with a ChipSet tile, pattern not the
  middle one—: their record's pose byte moves, but the made-up sheet of a
  tile carries the same tile in its twelve poses (`tile_sheet` in
  `rm2k-render`), so nothing drawn changes. ABL 245; Desert Nightmare 18,
  27, 33, 57, 71, 82, 83, 84, 87, 126; Zounds 96, 110.
* **Vampires Dawn 58**: two events whose first page has no graphic and
  pattern 0, which a route dresses; their row's pose goes to the middle
  one, which is what RPG_RT shows for a dressed character
  (`SetSpriteGraphic` does not touch the frame).
* **Counted, not moved**: Desert Nightmare 117 —`Todesposen2` 2, whose
  columns 0 and 1 are the same drawing, so the pose block is the same—
  and Vampires Dawn 164 —`blacksmith` with animation 3, fixed and
  continuous: baked as decoration, whose phase starts on column 0
  whatever the page says (the divergence "Baked decorative events")—.
* **Page records only**: Desert Nightmare 132, El Dorado 4 and 7, Vampires
  Dawn 52 and 160: the page that changes is not the one active on load.

Map 13 moves in ABL, but not through EV0016-20: its EV0027, `BLPeople` 0
with animation 2 and pattern 0, is one of the 78.

### 2026-11-28, Tijereta: the goldens, the book, and what was run; to testing

#### The goldens

ABL's suite with the fix: twenty-two captures moved. Nineteen are a
character going from mid-step to feet together and nothing else —map 3's
EV0008 (`3-down-54/56/58/60`, `panorama-3-arrival`, `talan-200/400/700/1200`),
map 13's EV0027 (`panorama-13-arrival`, `tram-900`, `tram-trip-10/30/60`),
the fire scene's two (`fire-20/40`) and the corridor's under the flash
(`lightning-2/5/9`)—, committed in the ports, `ABL goldens: characters
stand on their middle pattern`. The Hover-Tram's EV0016-20 do not move:
the fork already bakes them on the middle pattern. And the root's
`book-of-three-m-race` (`just boot`): map 64's two `Monster1` 5, the same;
committed apart.

**Three held back, not committed, and red**: `panorama-94-a`,
`panorama-94-arrival` and `panorama-99-arrival`. The missiles of maps 94
and 99, `ShquaMissiles` 2 with pattern 2 and animation 1 (continuous):
what changes is the step of the flame's cycle, not a character standing.
RM2k starts a continuous character's cycle on the middle frame too
—`anim_frame` starts at 1 and `SetupFromPage` does not set it—, so the
after is RM2k's first frame, but the assignment said to stop at anything
that is not a character going to feet together. To bless them is to copy
the three captures of `abl/tests/snapshots/suite/` onto
`abl/tests/golden/suite/`.

Before, after, difference and contact sheets, with a README, in
`/shared/captures/2026-11-28-middle-pattern/`: `blessed/`,
`blessed-book-of-three/` and `held-back/`.

#### The book

The ABL Known issues line for this goes, in the-advocate-docs'
`tijereta-middle-pattern`. And "Baked decorative events" said RM2k starts
each one on its page's pattern: it starts them on the middle one. No other
port's Known issues named it.

#### What was run

With this branch's `advocate` installed in `.local-tools` (the only
binary that links `rm2k-rules`, Wally, the converter and the cartridge):

* the-advocate: `just lint` (`SOUNDFONT` FluidR3_GM) green; `just test`, 31
  passed; `env -u SOUNDFONT just rust-test`, 1,284 passed; `just
  test-game`, 235 passed and 6 skipped.
* the ports: `just boot`, 208 passed and the race golden red, then green
  with it (`--lf`); ABL's `just tests` with the new goldens, 1,620 passed,
  2 skipped and the three held back red.
* `abl.sfc` of the release, sha256 `8adb602f…7f47`.

What no test covers: a page that becomes active later with a side
pattern —the page records of Desert Nightmare 132, El Dorado 4 and 7 and
Vampires Dawn 52 and 160 move, and no golden shows them—; and the other
seven games' maps that moved, which are measured above but not looked
at, apart from the Book of Three's race.

When merging: `just install advocate`.

### 2026-11-28, Hornero: the three held back, taken

Looked at: on maps 94 and 99 only one missile's flame is on another frame, and RM2k starts that continuous cycle on the middle frame too. Towards RM2k with nothing to choose: blessed in their own ports commit, `ce9650a9`. The packing's guard also fixes `share-data-on-the-rom-s-last-byte-does-not-link`, closed.
