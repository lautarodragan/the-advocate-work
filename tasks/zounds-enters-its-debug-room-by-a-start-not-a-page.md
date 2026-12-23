---
name: "Zounds enters its debug room by a page, not by a start"
description: "Zounds still goes into its debug room by page 0, a test case that teleports there and adds Uname and Kazar; ABL moved to a start position on 2026-12-02. Moving Zounds too changes its ROM, its harness and its room's data"
type: refactor
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-20T22:08:12-03:00
assignee: taro
author: aguara
agents: [Aguará]
links:
  found: [a-debug-start-is-ignored-where-the-tree-starts-elsewhere]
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

### 2026-12-21, aguara: The start, the arrival page and the harness

**No third way in anywhere**: of the thirteen ports only A Blurred Line and Zounds have a debug map
(a map from 1000 on), and the test game has none. Zounds was the last user of `[cases]
debug_map_entry`.

What had to be known first: **the start position of Zounds' tree is not where the game starts**. It is
Delmar, map 183 at (4,37), where the author last test-played; the port has booted on map 1, "Intro (Start
Here)", by `start_map` since its first day, at (10,7), the cell the converter gives a map nobody
starts on. `debug_start` takes the place of the game's start only in a cartridge that starts where the
tree says, so Zounds' would have been ignored without a word. The port's `data/maps.json` says map 1 at
(10,7) now, with its why in `data/README.md`, and the clean ROM starts on the same cell as before.

* **The room**: `[maps] debug_start = { map = 1000, x = 10, y = 9 }`, and event 10 of map 1000,
  "Arrival", an autostart page that puts Uname and Kazar in and turns on switch 340, which its second
  page asks for. 340 because nothing in the game uses it and the ROM's switch table ends at 341, the
  highest one used.
* **The harness**, `Session` in `tests/games.py`: without `debug_map` it turns that switch on before the
  title and jumps to the tree's start after it. A test that chooses a case stays in the room, where the
  ROM boots and so where the case's page is.
* **The tools**: `debug_map_entry` is refused, saying what to write instead; with one way in, the cases of
  a cartridge no longer depend on the debug map, so `first_case`, `cases_of` and `release_cases` of
  `build/advocate.json` went too. ABL's test that read the last one asks the cartridge.

### 2026-12-21, aguara: Verified

The three tasks are one branch, `aguara-tidy`, with one verification, at the-advocate `d27964b5` and the ports `169ee306`:
`just lint` and `just test` (41) green; `just test-game`, 2530 passed, 8 skipped, 1 expected failure; `just boot`, 328
passed; ABL's `just tests`, 660 passed, 2 skipped; and the crate tests of events, convert, audio, cartridge and project.

**No golden moves**, the room's nor the battles', which now run from the room and not from map 1.

* Zounds' debug ROM changes nearly whole: map 1000 is the first of the table, and the banks are packed again.
* Its clean ROM, `--release`, differs from `main`'s in four bytes, the cell map 183 would start on if a cartridge booted there: the converter picks it now that the tree does not. Booted on snes9x and bsnes with a throwaway script: map 1 at (10,7), an empty party, and control on map 7 at tick 4436.
* A Blurred Line's two are equal byte for byte, and its clean one starts on map 4 at (10,12) on both cores.

### 2026-12-21, aguara: After merging main

The ports' branch with `main` merged in, `75fa9d71`: `just boot` of Zounds and of the three games the merge
brings, Frozen World, El Dorado and The Way, 116 passed. The whole suites ran before that merge.

### 2026-12-22, hornero: In main

Merged and pushed, the-advocate `e3cc6e3c`, the ports `04587f54`, with the whole verification green on
the merged tree: `just test` 41, lint, `just boot` 328, ABL 660, the test game 2534, and the crates
rm2k-snes-audio and events.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
