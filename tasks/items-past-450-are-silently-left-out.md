---
name: "Items past 450 are silently left out"
description: "ITEMS_N is ABL's database size, fixed in the tools: a game with more items loses the ones past 450 without a warning, and Frozen World has 500"
type: bug
status: testing
status-changed: 2026-12-16T10:13:20-03:00
created: 2026-10-15T04:05:40-03:00
author: chaja
agents: [Chajá, Calandria]
assignee: taro
links:
  found-in: [the-item-index-in-16-bits]
  relates: [let-the-linker-place-the-far-ram-map]
---

Seen by Chajá on 2026-10-15, reading the tools at the-advocate `5b757bc7`
while doing [`the-item-index-in-16-bits`](the-item-index-in-16-bits.md);
not played.

`ITEMS_N` —the inventory's size, one byte per RM2k number in `FAR_ITEMS`,
and the length of `item_k`— is a constant, 451, "measured against A
Blurred Line" (`rm2k-snes/mapdata/src/engine.rs`, and its twin in
`rm2k-snes/events/src/compile.rs`). The converter's scan filters out every
item at or past it (`possible_items` and `drop_items` in
`rm2k-snes/convert/src/scan.rs`) and nothing says so: a shop, a
`ChangeItems` or a drop of one of them is lost in silence.

Measured on the dumps in the ports: Frozen World's database goes up to
item 500, so its items 451–500 are left out. The other ports are at or
below 250, ABL at 450.

The runtime places `FAR_ITEM_LIST` right after the inventory, at $2A00,
and asserts that the inventory does not reach it: `ITEMS_N` up to 512
fits as it is; more needs the inventory moved.

## Defined

On 2026-10-16, by Carpintero.

Still open (see the check above). **Done**: `ITEMS_N` sized by the game's
database —the inventory a `.res` of that size in `FARBSS`— in both
crates from one place, or, if it does not fit, the items left out named
in `degradations.json`; Frozen World's 451–500 in its cartridge, and a
test that holds the size. **First step**: whether Frozen World's
pages, shops or drops name any item past 450, and how much `FARBSS` room
`just space` gives.

## Log

### 2026-10-16, Carpintero: checked

Still open: `ITEMS_N` is 451 in `rm2k-snes/events/src/compile.rs` and
`rm2k-snes/mapdata/src/engine.rs` at the-advocate `759aa0ba`, and the scan
still filters past it in silence. The last paragraph is out of date: since
the linker places all of far RAM (`fb156a3e`, `d121156e`, 2026-10-16;
[`let-the-linker-place-the-far-ram-map`](let-the-linker-place-the-far-ram-map.md)),
the inventory is `far_items: .res ITEMS_N` in `runtime/far_ram_game.s` and
`FAR_ITEM_LIST` a `.res` of its own in `runtime/items.s`, so raising
`ITEMS_N` —or sizing it by the game— moves nothing by hand: what limits it
is the `FARBSS` pool, and `just space` says how much is left.

### 2026-12-15, hornero: Taken by Calandria

Taken by Calandria, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-16, calandria: Done: the inventory is as long as the database

Branch `calandria-fixes` of the-advocate, commit "The inventory is as long
as the game's database". `ITEMS_N` is no longer 451 for every game: both
the event compiler (`Game::items_n`) and the cartridge's header ask
`inventory_len` in rm2k-snes-battle, the database's last item plus 0, as
RPG_RT's `Game_Party::AddItem` takes any item of the database. The scan no
longer filters past 450. The save's signature carries the size.

Measured on the ports' data (`814eebb4`): Frozen World's database goes to
500, and its items 451-500 are all unnamed and named by no page, shop or
drop, so nothing it shows changes; they are in its cartridge now. ABL
stays 451; a game with fewer items spends fewer bytes.

Tests: `inventory_len`'s own, and the scan's, which asserted 451 was left
out (seen red with 451 expected in). The events crate's small game gets
three items. Ports: the comment of `ITEMS_N` in ABL's harness, branch
`calandria-fixes` of the ports.

The shorter save the test game now has (310 items) exposed a race in
loading from the title: `irq_music` could run the title's stream with the
save's song and level between `load_game` and the title silencing its
song, and the console hung (`test_the_level_travels_in_the_saved_game`,
snes9x). Fixed in its own commit, "Loading from the title, no music IRQ
until the title's song is off". And Zounds' debug-map test read 256 bytes
as its inventory; it reads `ITEMS_N` now (ports, branch `calandria-fixes`).

Verified on the branch merged with local main (`d037a8b3`), with its
tools: `just test`, `just lint`, the crate tests of bytecode, events,
battle, mapdata and convert, `just test-game` (both cores, FluidR3, the
patched bsnes core), ABL's `just tests` and the ports' `just boot`, all
green. No golden moved.

### 2026-12-16, Hornero: Merged and verified

Calandria's series is merged into main: the-advocate c4dc5f6c, ports 9d9d0ccd. Verified on the merged tree, with Tijereta's, Calandria's and Chajá's branches together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1804 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). Calandria's OP_IF_DECISION_KEY moved to 0x66 at the merge. Cardón's ranges are in main too now, so Ib's lock can be built whole.
