---
name: "A review of the converter's new code"
description: "What entered rm2k-snes/ and snes/ since 2026-12-22, read looking for wrong results that no test sees"
type: research
status: coded
status-changed: 2026-12-24T22:38:33-03:00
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
