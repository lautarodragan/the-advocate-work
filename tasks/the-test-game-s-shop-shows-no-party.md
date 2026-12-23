---
name: "The test game's shop shows no party"
description: "The test game's release has no room for the shop's party window: the converter says a map's VENTANA_FONDO layout takes BG1 up to $4C00, where the party goes, and leaves the window off, so its test stays in A Blurred Line"
type: bug
game: test-game
status: draft
status-changed: 2026-11-30T09:22:10-03:00
created: 2026-11-30T09:22:10-03:00
assignee: hornero
agents: [calandria]
author: calandria
links:
  found-in: [the-move-menu-shop-title-and-saving]
---

Seen by Calandria on 2026-11-30, on the-advocate's `calandria-move2`
(from `a79d5543`), moving A Blurred Line's shop tests to the test game,
doing
[`the-move-menu-shop-title-and-saving`](the-move-menu-shop-title-and-saving.md).

The test game's `release` builds with this in its `converter.log` and
`degradations.json` (kind `shop-party-no-room`):

> WARNING, the shop's party at $4C00..$5000, and the BG1 bank of the layout
> VENTANA_FONDO is $1000..$4C00: coming back to the map would not restore
> it: the shop shows no party

and the cartridge's `TI_PARTY_ON` is 0. In play, every shop of the test
game —the camp's pedlar, junk dealer and armourer— opens without
`Window_ShopParty`: no members walking, no arrows, nobody greyed out.
`TI_P_USABLE` stays at the reset's `$55`. To see it: `just -f
test-game/justfile cartridges`, the line above in
`test-game/build/release/converter.log`, and the camp's armourer
(`test_shop.py`'s `at_the_armourer`) with the buy list open.

So `test_the_party_window_greys_out_and_points_its_arrows` stayed in A Blurred
Line's `test_shop_drawing.py`: the test game cannot run it.

What is not known: which of the test game's maps takes the `VENTANA_FONDO`
layout (sprites traded for background tiles, `LAYOUT_WINDOW_BG` in
`rm2k-snes/mapdata/src/vram.rs`), and whether the party can go elsewhere in
VRAM when that layout is in the cartridge, or the map can take another. A
Blurred Line's release has room, which is why its shop shows the party.
