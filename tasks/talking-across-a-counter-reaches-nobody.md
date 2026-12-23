---
name: "Talking across a counter reaches nobody"
description: "RM2k lets the action key reach an event up to three counter tiles away —the innkeeper behind the bar—; the runtime only asks the cell in front, so in Vampires Dawn's inn at Klennar Valnar cannot talk to Aysha"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-10T22:53:31-03:00
created: 2026-12-09T21:28:27-03:00
assignee: taro
author: hornero
agents: [Hornero, Mulita]
---

taro, on 2026-12-09, playing Vampires Dawn in the build of the-advocate
83a9a55b and the ports b6b5ee71, left three pictures in
`/shared/bug-reports-etc/vampires-dawn/klennar-inn-counter-tileset-setting/`:
`rpgmaker-game.png`, RM2k with Valnar below the inn's bar at Klennar
talking to Aysha, who stands behind it ("Valnar: Aysha ..."); `snes.png`,
ours in the same place, with no message; and `rpgmaker-tileset.png`, the
editor's Database, Tilesets, Upper Layer, with its **Counter** button: the
bar's tiles carry that flag.

RM2k's rule, from `Game_Player::CheckActionEvent` in EasyRPG's
`src/game_player.cpp`: after the cell in front, while no action event
answered and that cell's **upper-layer** tile is a counter
(`Game_Map::IsCounter`, the flag `Passable::Counter`, `0x40`, of the
tileset's upper passages, through the map's tile substitutions), the search
steps one more cell in the same direction, **at most three times**, asking
only for `action` pages.

The runtime does not do it: `runtime/action_key.s` in the-advocate says so
at its top —"What is not here yet is the loop of up to three counters"—
since a4fd1514. Nothing in the converter carries the counter flag yet.

What to do: carry the counter flag of each upper tile to the console, and
the loop in the action key, with a case in the test game —a counter of one
and of three tiles, and one of four that does not reach—. It changes what
is seen towards RM2k with nothing to choose.

## Log

### 2026-12-09, Hornero: opened

taro reported it with the pictures in /shared/bug-reports-etc/vampires-dawn/klennar-inn-counter-tileset-setting/. RM2k's counter loop, which the action key never had; against what RM2k does, with nothing to choose, so todo without asking.

### 2026-12-09, Hornero: taken for Mulita

taro asked for it on 2026-12-09; taken for Mulita.

### 2026-12-09, Mulita: started: the bit in the block, the loop in the action key

Worktrees `~/scratch/mulita/counter/{the-advocate,ports,docs}` on `mulita-counter`, from the-advocate 83a9a55b, the ports b6b5ee71 and the book ec82d1d.

The plan, from reading the code:

- **The flag rides in the byte the sides already take.** The console's passability is one byte per block (`block-passability.bin`, read by `pass_of_ptr` in `runtime/hero.s`), of which only the four side bits were used. RM2k's counter bit, `0x40` of the upper passages, goes into that byte as is, from `blocks::passability` in Wally —the sides of `rm2k_rules::passability::cell` plus `COUNTER` when `counter(flags, upper)`—, both where the map is cut into blocks and where `TileSubstitution` builds the blocks it needs. So the substitution carries it as RM2k does: `IsCounter` reads `map_info.upper_tiles`, the tile the substitution leaves. `cell` itself keeps answering only the sides: its other readers (where the hero starts, `open_ones`) count open cells.
- **The loop** in `try_action`: after the front cell's action pages, while nothing queued and the cell is a counter (`counter_cell`: on the map and `PASS_COUNTER`), one more cell the same way (`step_ahead`, the old tail of `front_cell`), up to three.
- **Not done**: folding across a looping map's seam, which `front_cell` does not do either.

Switches for the test map, chosen: 2770 to 2779 (map 77).

### 2026-12-09, Mulita: the loop, the test game's counters, red before and green after

the-advocate `mulita-counter`: c4a5b3a2 (the bit in the block, Wally and `rm2k_rules`), a6c5f12a (the loop in `try_action`), 5ae581b1 (the test game).

- **The test game**: map 77, the counters; cases `counter`, `counter-away`, `counter-in`; `tests/test_counter_reach.py`, seven tests on both cores. Switches 1870-1879 (the ROM's table holds 2048: 2770 was refused by the build). Exterior's upper tiles 90-93 are counters now, and 111/112 a plank above the hero, 111 a counter. **A counter drawn below the hero cannot be substituted on the console**: its upper tile is baked into BG1, and `Substitutions::create` refuses it —the page does not compile—; that is not new, it is how every substitution of a baked upper tile already was. So the substitution case uses a plank drawn above.
- **What RM2k reads after a substitution**: `IsCounter` looks at `map_info.upper_tiles`, the tile the substitution leaves, so the new tile's flag. Here the substitution swaps blocks, and the block built for the new tile carries the new tile's bit (`a_built_block_carries_its_upper_tiles_counter` in Wally).
- **Red** with the tools of 83a9a55b on the same test game: 10 failed, 4 passed (the four negatives —behind four, the plank that is not a counter, swapped away—, which pass either way). **Green** with the branch: 14 passed.
- `just crate-test rules` and `just crate-test wally`: green, with `only_an_upper_tile_with_its_bit_is_a_counter` in the rules.
- **Cost, test game**: 62 bytes of bank 0 on each of its eleven cartridges (release 2,055 → 1,993 B left; the tightest, lint, 1,968 → 1,906); banks 1 and the far banks unchanged. RAM: none.

### 2026-12-09, Mulita: the cost on every cartridge, and the inn

**Cost**, every cartridge built with the tools of 83a9a55b and then with the branch, same data, `build/advocate.json` (`space.json`):

| cartridge | bank 0 left, before → after | data gaps |
| --- | --- | --- |
| ABL release | 2,646 → 2,584 | = |
| The Book of Three | 2,825 → 2,763 | = |
| Desert Nightmare | 2,704 → 2,642 | 17,996 → 17,923 |
| Dooms2 | 2,833 → 2,771 | 24,333 → 24,331 |
| El Dorado | 2,886 → 2,824 | = |
| Frozen World | 2,795 → 2,733 | = |
| Sunset over Imdahl | 2,639 → 2,577 | = |
| Vampires Dawn | 2,056 → 1,994 | 1,211 → 1,183 |
| Zounds | 2,615 → 2,553 | = |
| test game, 11 cartridges | each −62; the tightest, `lint`, 1,968 → 1,906 | release −3 |

So 62 bytes of bank 0 everywhere (the loop, `counter_cell`; `step_ahead` is `front_cell`'s old tail), and a few bytes of data where a map's counters split a block or change how its grid compresses: at most 73 B, in Desert Nightmare. Free data banks, bank 1, the far banks, BSS and the zero page: unchanged on every cartridge. No RAM: the loop's count rides on the stack. The tightest bank 0 is the test game's `lint` (1,906 B); among the ports', Vampires Dawn (1,994 B).

**The inn**: `tests/test_vampires_dawn_klennar_inn_counter.py` in the ports (e05e5850): map 79, below the bar at (21, 9), facing it, A, a box opens. Red with the tools of 83a9a55b, green with the branch's. On a new game the one behind the bar is the young man; Aysha is the same event, `EV0003`, on a later page. Captures in `/shared/captures/2026-12-09-talking-across-a-counter/`.

Ran so far, with the branch's tools: `just test` in the-advocate (31 passed), `just crate-test rules` and `wally`, the test game's `just lint` (Goombario green on its eleven cartridges), the test game's action and substitution tests (`test_two_events_on_a_cell`, `test_own_action`, `test_talk`, `test_touch_in_front`, `test_substitution`, `test_hub`: 192 passed), ABL's `just tests` (665 passed, 2 skipped).

### 2026-12-09, Mulita: verified: the four suites green; to testing

With the branch's tools (`just install-local .local-tools advocate` in the-advocate's worktree), on the branches as they stand —main had not moved in any of the three repos, so the merge is a no-op—:

- the test game, `just test -n 8`: 1,643 passed, 52 skipped, 1 xfailed; `just lint`, green;
- ABL, `just tests`: 665 passed, 2 skipped; `abl.sfc` sha256 `2fe1ba5a6c93b444…`;
- the ports, `just boot` (every game, with the new Vampires Dawn test): 254 passed;
- the-advocate, `just test`: 31 passed; `just crate-test rules` and `wally`, green.

**What to install when merging**: `advocate` (the runtime and Wally both change). Branches: `mulita-counter` in the-advocate (c4a5b3a2, a6c5f12a, 5ae581b1), the ports (e05e5850) and the book (6d45073).

**Not covered by any test**: the loop on a looping map at a seam —it does not fold there, as `front_cell` does not; the wrap task left the action key across a seam out—, and a counter under a cartridge whose grid stays in the cartridge (`rom_grids`, `cell_ptr`'s other path): `counter_cell` goes through `cell_ptr`, which takes it, but no test stands at a counter on such a map. A counter drawn below the hero cannot be swapped by `TileSubstitution` on the console, as no baked upper tile can; that is the old limit, not this change's.

### 2026-12-09, Hornero: merged

Merged on the-advocate 801ccf5b, ports 15739ec3, docs bd430a4, together with the other's branch. Verified on the merged tree: just test 31, crate-test rules and wally, just lint, test game 1653 passed 52 skipped 1 xfailed, ports build and boot 254, ABL 665 passed 2 skipped. The test game's hub conflict (maps 76 and 77) resolved keeping both, Map0001 regenerated; rules' test reformatted by rustfmt, which lint-rust asked for.

### 2026-12-10, Hornero: delivered

Delivered with Carpintero's merge, the-advocate 59ff4aba, ports 5e855b09: every game and ABL in /shared/builds/.

### 2026-12-10, Hornero: done, by taro

taro closed it on 2026-12-10.
