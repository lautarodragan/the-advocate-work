---
name: "A review of the converter's new code"
description: "What entered rm2k-snes/ and snes/ since 2026-12-22, read looking for wrong results that no test sees"
type: research
status: done
status-changed: 2026-12-25T07:19:05-03:00
created: 2026-12-24T22:17:31-03:00
author: hornero
assignee: tijereta
agents: [Tijereta]
---

taro, in chat, 2026-12-24, with the week's quota about to reset:

> si querés lanzar algo con fable, ahora es cuando

Twelve thousand lines of Rust entered in two days. Range: the-advocate `94e742b0..00b9c597`. Read, not run in whole suites: each
finding is a draft of its own, with its file and line and the case that shows it.

## Log

### 2026-12-24, Tijereta: rm2k-snes/ and snes/ read; one finding, a draft

The-advocate `94e742b0..00b9c597`, read at `00b9c597`, the files whole where the diff was the larger part of them. One
finding proven, by a unit test and by no game:
[`two-hidden-pictures-a-called-event-brings-back-are-taken-for-never-up-together`](two-hidden-pictures-a-called-event-brings-back-are-taken-for-never-up-together.md).

#### What was run

One test alone, `cargo test -p rm2k-snes-convert --lib` with a test added to `together.rs` in a worktree of its own,
since removed: red through a `CallEvent`, green with the same commands in the page. And scripts over the thirteen
games' `data/` in the ports, read only, to count the cases of each suspicion: `~/scratch/tijereta/review/`.

#### Read, and found right

* **The conversion cache.** Every stage call of `convert/src/stages.rs` and `images.rs` keys on the request it hands
  the stage, serialized, and on its flags: a new field is in the key by construction, and the two new environment
  reads were there before the range and are read by the caller, into the request. The movies have a key of their own,
  `movies/src/lib.rs`: the file, the size and rate, `ffmpeg` and the crate's and Adeleine's code; a movie's track,
  besides, the frames it is cut to. Wally's memo of a map's layers is keyed by the whole request, the new
  `PanoramaBudget` fields too.
* **What the emitter writes against what the runtime reads**, for what is new: the pictures that take turns
  (`Turns` in `mapdata/src/emit.rs` against `picture_turns.s`: eight bytes an entry, the overlap, the same drawing
  under two numbers), the battle animations' objects, rows, rooms and columns, the second name table and `OBSEL`
  (`record.rs`), the wrap byte's new bit, which `wrap.s` masks, the message frames' four bytes, the movie's row and
  its numbers, the picture move's pace bits against the mode's others, the screen flash's word.
* **`loose.rs`** and its callers in `assemble.rs`, `banks.rs` and `space.rs`: the order the segments are placed in is
  the one `ld65` lays them out in, the second packing starts from the files as they were, and a tie goes by name.
* **The lowering**: `compile.rs`'s diff whole —pictures after a jump, the picture left out that takes down the big
  one, a placement after a recall, the animation's end entry, shift, the counts of battles and saves—, `landings.rs`,
  `registry.rs`, `pages.rs`, `route.rs`, `trim.rs`, `scan.rs`.
* **The new project keys**: `[movie]`, `[text] inks`, `[pad] debug_select`, `[graphics] left_out_pictures`,
  `timer_min_colors`, `layer_under_coloured_text = "exact"`, `[music] balance_starts_over`: each refuses a value out
  of range, and a name that matches nothing is a warning or a stop.
* **The order of a HashMap or of threads**: the new ones are looked up and never walked, and the movie's threads are
  joined in order.
* `together.rs`, `bare_messages.rs`, `text_over.rs`, `movies/` whole, `convert/src/animations.rs`,
  `images/src/animation.rs`'s conversion, Goombario's `near`.

#### Not read, or only skimmed

`wally/src/sprites/split.rs` and `extras.rs` —the timer's digits and the palettes lent— but for their hash sets;
`wally/src/layers.rs` and `map.rs` past the panorama behind a message and the pictures' turns; `convert/src/pictures.rs`
past `in_turns` and its places —the big pictures fed row by row, the holes in the black, the dim—;
`images/src/background.rs`; `screens/` past the inks; `patches/`; the tests. The runtime only where a new table is read.

#### Suspicions, not proven

* `[graphics] whole_battle_animations` and `uncompressed_battle_animations` take any number: one that names no
  animation the cartridge shows is accepted without a word, where `left_out_pictures` warns. `convert.rs:2226`.
* `bare_messages::Walk::list` walks a list with a label or a loop twice, not until nothing new comes: a state that takes
  three turns to build —one branch of an `ElseBranch` in one turn, the other in the next— reaches the message only as
  what the page left, `inherited`. Sixteen lists of the thirteen games have a transparent `MessageOptions` and a label
  or a loop; none was looked at by hand.
* `together.rs` counts a `ShowMessage`, a choice or a battle as a tenth of a second gone by, whatever the compiler
  made of the command. With the runtime's `PICT_AWAY`, the worst is a picture gone a few frames early.

### 2026-12-25, Tijereta: the suspicions settled, and the rest read

The-advocate branch `tijereta-review`, from `cf7ba48e1`; ports branch `tijereta-tradan`, from `15ed96f3`.

#### The suspicions of the first entry

* **`whole_battle_animations` and `uncompressed_battle_animations`** stop the build at a number that is no animation of the
  game, `f2bb76b84`, as `[sound_effects] effects_uploaded_on_entry` does with a map: one past an `i32` was cut down to another's
  number. One this cartridge does not show is still accepted, since the list is every cartridge's.
* **`bare_messages::Walk::list`** goes round until a turn finds no state that was not there, `37075b7e7`. No bound is chosen:
  each turn but the last finds a state more and they are finite. A test needs a third turn and another a fourth, both red
  before. **Over the sixteen lists** —Ib 3, The Longing Ribbon 5, The Way 6, Vampires Dawn 2—, walked both ways by the same
  build: the answer changes in Ib, two boxes more on map 62, only as a page before leaves the window, and in The Way, 305 more
  on map 40; none less anywhere. The Longing Ribbon's is the same.
* The tenth of a second a message counts for in `together.rs` stays as it was: not looked at further.

#### Read now

`wally/src/sprites/split.rs` and `extras.rs` whole but their tests; `wally/src/map.rs` and `layers.rs` but their tests;
`convert/src/pictures.rs` but its tests. Five findings, each red in a test before its fix, none seen in a port:

1. [`a-leader-s-palette-may-join-a-translucent-palette-with-an-opaque-one`](a-leader-s-palette-may-join-a-translucent-palette-with-an-opaque-one.md)
2. [`a-map-with-rows-for-its-substitutions-loses-the-pictures-drawn-into-it`](a-map-with-rows-for-its-substitutions-loses-the-pictures-drawn-into-it.md)
3. [`a-picture-beside-a-shadow-is-drawn-black`](a-picture-beside-a-shadow-is-drawn-black.md)
4. [`still-events-drawn-over-a-panorama-forget-where-the-hero-can-be`](still-events-drawn-over-a-panorama-forget-where-the-hero-can-be.md)
5. [`a-map-s-still-pictures-go-with-the-common-events-where-the-hud-needs-the-room`](a-map-s-still-pictures-go-with-the-common-events-where-the-hud-needs-the-room.md)

#### Suspicions left, not proven

* On a map whose timer opens the battle animation's palette, `timer_opens`, the room for `hud` is counted without it, so the
  `hud` may be refused where joining a pair more would have made it. The log says it has no room.
* On a map with characters the console mixes, the split looks for the timer's room in the mixed palettes too, where the
  timer may not go: no character yields, and the digits are lent colours.

#### Not read

`images/src/background.rs` past `convert`, `screens/`, `patches/`, and the tests.

### 2026-12-25, Tijereta: no cartridge changes

Every port's cartridge and the test game's nineteen, 32 in all, built with the tools of `cf7ba48e1` and with those of
`51b7f2993`: `advocate compare` says all of them equal byte for byte, ROM and `.msu`. So no suite was run whole. Green: the
tests of `rm2k-snes-convert`, `wally` and `rm2k-snes-mapdata`, `just test`, `just lint` —Goombario's too—, and Tradan's two.
To reinstall when merging: `advocate`.

### 2026-12-25, hornero: On main: the-advocate 8018e7ac5, ports 15249b11, docs 8fbb97e

Every suite green on the merge: test game 2914, A Blurred Line 665, ports' boot 669, lint, just test and rust-test. Nothing to play.
