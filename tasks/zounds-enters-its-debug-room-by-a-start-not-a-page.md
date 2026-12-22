---
name: "Zounds enters its debug room by a page, not by a start"
description: "Zounds still goes into its debug room by page 0, a test case that teleports there and adds Uname and Kazar; ABL moved to a start position on 2026-12-02. Moving Zounds too changes its ROM, its harness and its room's data"
type: refactor
status: doing
assignee: aguara
author: aguara
agents: [Aguará]
---

Found while removing `[debug]` (the task
[`the-debug-section-goes-and-the-debug-cartridge-has-everything-on`](the-debug-section-goes-and-the-debug-cartridge-has-everything-on.md)),
at the-advocate `54ae503c` and the ports `e63a551d` of the branch `aguara-debug`.

Hornero asked, from taro's question about `nothing.json`, whether Zounds' way into its debug
room could be ABL's: `[maps] debug_start` (until 2026-12-20 `[debug] start`) instead of `[cases]
debug_map_entry = "debug-map"`. It is the same purpose, but not the same thing:

* **The page does more than land.** `zounds/cases/debug-map.json` is a `Teleport` to (10, 9) of
  map 1000 **and two `ChangePartyMembers`, Uname (1) and Kazar (4)**. A start position only puts
  the hero there; ABL's room adds Talan with an autostart page of `Map1000.json` guarded by a switch
  (1007). Zounds' room would need the same page, an edit to `zounds/data/maps/Map1000.json`.
* **The ports' harness chooses the real game by its case.** `Session` in `tests/games.py` picks
  `[cases] real_game` when the cartridge carries the room, so every Zounds test that plays from the
  title starts on map 1. With a start position the debug build boots in the room, and the harness
  would need ABL's way (`suite.real_game`: hold the arrival page off with its switch and jump where
  the test wants to go) or a jump to map 1, which ABL found moved every test that jumped after it.
  Every Zounds test that plays the intro would have to be looked at again.
* **Its ROM changes** —no test page 0, a boot on map 1000—, and with it the room's goldens in
  `tests/test_zounds_debug_map.py`.

What it buys: Zounds would need no `debug-map.json` and no `[cases] debug_map_entry`, the last
user of that key, which could then go from the tools.

## Comments

### 2026-12-20, aguara: a question for taro

Should Zounds enter its debug room as ABL does, by a start position?

1. **Move it**: an arrival page in Zounds' room for Uname and Kazar, `[maps] debug_start`, the
   ports' harness taught ABL's way to the real game, and `[cases] debug_map_entry` gone from the
   tools. Its ROM and the room's goldens change; every Zounds test that plays from the title has to
   be run again and looked at.
2. **Leave it**: Zounds keeps its page. One key and one case more, and nothing to re-verify.

Recommendation: 2, until Zounds' room is touched for something else: what it removes is one key,
and the cost is Zounds' harness and its goldens.

### 2026-12-21, hornero: taro chose 1, in chat

taro, 2026-12-21:

> el debug map quiero que sea consistente en todos los juegos, para reducir casos especiales o distintas formas de manejar lo mismo.

## Log

### 2026-12-21, hornero: Taken for Aguará
