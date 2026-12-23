---
name: "The runtime's code banks are nearly full"
description: "On the test game's `lint`, which turns every feature on, FAR2, FAR3 and FAR4 have a few hundred bytes left each and far RAM a few dozen: two branches that link alone may not link together"
type: chore
status: testing
status-changed: 2026-12-23T08:26:48-03:00
created: 2026-12-23T07:12:26-03:00
author: hornero
agents: [Hornero, Carpintero]
assignee: taro
---

On the night of 2026-12-22 five branches that linked, each on its own, did not together: `FAR4` went 143 bytes past
its end on `lint`. Two routines went to `FAR3`, called by `jsl` alone, and it linked; the night's later branches took
most of what that left. How much is left is said by `od65 --dump-segsize` over that cartridge's `.o` and by each
port's `just space`.

**It is mostly `lint`'s**: no game turns everything on. The fullest game's debug cartridge, Vampires Dawn's, has no
free data bank, so a sixth code bank, 32 KB of it, would not fit there; the others have room.

What there is to look at, none measured:

* `lint` as two cartridges, each with half of the features: it is only there to be assembled and read by Goombario;
* a sixth code bank only on the cartridges that need it, which the converter would have to know before linking;
* what in the four banks only one game uses and is linked for all.

## Log

### 2026-12-23, hornero: Opened

A draft: which way is not measured. It is the next obstacle for any branch that adds code.

### 2026-12-23, Carpintero: What is left, measured on every cartridge

From the-advocate `249556c3` and the ports `08d83f38`, on the builds of that night: bytes left, from each
cartridge's `space.json`. `far` is far RAM. The zero page is full in all of them, and always was: a new variable goes
in the BSS or in far RAM.

| cartridge | bank 0 | bank 1 | FAR2 | FAR3 | FAR4 | BSS | far | free data banks |
|---|--:|--:|--:|--:|--:|--:|--:|--:|
| test game, `lint` | 433 | 784 | 523 | **172** | **176** | 92 | **16** | 87 |
| test game, `release` | 524 | 1440 | 885 | **319** | 5682 | 93 | **82** | 76 |
| test game, the others, the least | 1682 | 951 | 1006 | 4237 | 4850 | 103 | 939 | 97 |
| A Blurred Line, debug | 1421 | 1489 | 856 | 7855 | 5968 | 109 | 166 | 0, 17 halves |
| The Book of Three, debug | 1640 | 1562 | 1782 | 8857 | 6935 | 109 | 2592 | 67 |
| Desert Nightmare, debug | 1496 | 1513 | 1586 | 2395 | 6549 | 108 | 2621 | 32 |
| Dooms 2, debug | 1939 | 1666 | 1782 | 7619 | 4710 | 109 | 2681 | 71 |
| El Dorado, debug | 1710 | 1661 | 1782 | 8884 | 9531 | 109 | 3749 | 93 |
| The Frozen World, debug | 1567 | 1624 | 1705 | 4781 | 4518 | 109 | 1196 | 48 |
| Ib, debug | 1406 | 1520 | 735 | 6966 | 6534 | 104 | 3321 | 20 |
| LISA the First, debug | 1514 | 934 | 1768 | 6788 | 6367 | 106 | 3853 | 97 |
| Sunset over Imdahl, debug | 1762 | 1552 | 1578 | 3725 | 9369 | 107 | 4055 | 32 |
| The Longing Ribbon, debug | 974 | 937 | 1476 | 5360 | 4174 | 107 | 3014 | 0 |
| The Way, debug | 1333 | 1538 | 1711 | 6067 | 7297 | 107 | 1377 | 64 |
| Vampires Dawn, debug | 831 | 849 | 1535 | 4735 | 2396 | 98 | **52** | 0 |
| Zounds, debug | 1218 | 1466 | 802 | **425** | 4039 | 105 | 1394 | 49 |

A clean build has more of every one of them: the debug screen alone is some five kilobytes of `FAR4`.

**So it was not only `lint`.** `lint` was the first to break, but behind it were three games' banks and one pool:
`FAR3` in the test game's `release` and in Zounds, `FAR2` in Ib, Zounds and A Blurred Line, and **far RAM in Vampires
Dawn**, 52 bytes, which no split of `lint` would have touched and which any branch with a variable meets. In no game
are the banks full together: the fullest, Vampires Dawn's debug, has more than ten kilobytes left between the five.
It is code in the wrong bank, and not too much code.

### 2026-12-23, Carpintero: Six changes, none of which costs a game anything

On the-advocate's branch `carpintero-banks`, one saving per commit:

1. **The battle's state out of the far pool**: the scene, the conditions and the victory's two words live only while
   a battle lasts, so they go in `BATTLETOP`, over the grid the battle borrows. 305 bytes of far RAM in every game.
   The shifted ranks stay: the skills screen clears one outside a battle. And `ba_st_change` asks whether it runs in a
   troop's page, since on the map it would now write over the grid.
2. **`painted.s` from `FAR3` to `FAR4`**, and
3. **`sandstorm.s`** the same: both are entered by `jsl` alone and call only their own.
4. **`message_beside.s`'s part in `FAR2` to `FAR3`**, the same way.
5. **`lint` is two cartridges**: `lint`, the whole game with the flags that change it, and `lint-debug`, the meadow and
   the arena with the debug screen and phasing. The test that fought on `lint` fights on `lint-debug`, with the same
   goldens. `tests/test_every_branch_is_assembled.py` reads every `.if` and `.ifdef` of the runtime and each
   cartridge's `.dbg`, and is red on an arm nobody assembles. Its first run found twelve besides the sandstorm's and
   the shadow's, all from before; it names them with why. Phasing was the only thing `lint` alone assembled.
6. **The custom menus only in a game that has one**: `custom_menu.s` was linked for all, over three kilobytes of
   `FAR2`, and only A Blurred Line of the ports declares one.

What is left after, where it was tightest; the ports' are the debug builds:

| cartridge | FAR2 | FAR3 | FAR4 | far |
|---|--:|--:|--:|--:|
| test game, `lint` | 523 → 1652 | 172 → 2109 | 176 → 2364 | 16 → 369 |
| test game, `lint-debug`, new | 1537 | 6978 | 3583 | 1176 |
| test game, `release` | 885 → 1662 | 319 → 2442 | 5682 → 2776 | 82 → 387 |
| Zounds | 802 → 5037 | 425 → 1310 | 4039 → 2371 | 1394 → 1699 |
| Ib | 735 → 4970 | 6966 → 6183 | 6534 | 3321 → 3626 |
| Vampires Dawn | 1535 → 4987 | 4735 | 2396 | 52 → 357 |
| Desert Nightmare | 1586 → 5038 | 2395 → 5301 | 6549 → 3643 | 2621 → 2926 |

**What is tightest now** is bank 0 on the test game's `release` and `lint`, some 500 bytes, and on Vampires Dawn, 831;
the BSS, some 100 bytes everywhere; and `FAR2` in A Blurred Line, 850, which has several kilobytes in `FAR3` and
`FAR4`.

#### A sixth code bank

Not asked of taro: there is no need for one now. What it would take, for when there is: a `FAR5` in `banks.rs` like
`FAR4`, the low half of another fast bank, 32 KB less for data in every cartridge. The debug cartridges of A Blurred
Line, The Longing Ribbon and Vampires Dawn have no whole bank free. The converter sends what does not fit in the ROM
to the `.msu`, so in those 32 KB more would go there and load slower. That is read off the builds' `space.json` and
logs, and not tried.

### 2026-12-23, Carpintero: Verified, and handed back

On the-advocate `carpintero-banks`, over `249556c3`; the ports without changes, at `08d83f38`.

* `just lint-runtime`, green on the seventeen cartridges; and Goombario by hand on Zounds', Ib's, Vampires Dawn's and
  Desert Nightmare's debug, which are the side with no custom menu: no finding.
* `just test-game` with FluidR3: 2665 passed, 8 skipped, 1 xfailed, on the first five commits. The sixth, the custom
  menus, leaves `release`, `lint`, `lint-debug` and `study` byte for byte as they were, with `advocate compare`.
* The ports' `just boot`, 641 passed, and A Blurred Line's `just tests`, 660 passed and 2 skipped, on the six. No
  golden changed.
* `just test`, 41 passed. No crate was touched, so their tests were not run.

**What no test executes**: `ChangeMonsterCondition` from a common event run on the map, which `ba_st_change` now
ignores. And the clean builds of the ports were not built: the same code with less in it.

To install when merging: `just install advocate`. No crate changes, but the runtime is read from the checkout. The
book's `carpintero-banks` has the page of the tools.

### 2026-12-23, hornero: In main

the-advocate `7dcdd9d5`, a fast-forward on the tree Carpintero ran. No sixth bank for now.
