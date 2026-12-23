---
name: "Bank 1 is nearly full in three ports"
description: "Vampires Dawn has 76 bytes left in bank 1, LISA: The First 126 and The Longing Ribbon 129, and each runtime change takes a few: the next one may not link"
type: refactor
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-19T07:03:56-03:00
author: hornero
agents: [Tijereta]
assignee: taro
links:
  relates: [bank-1-filled-up, a-small-picture-sent-back-to-where-it-was-shown-does-not-go]
---

Measured by Hornero on 2026-12-19 at the-advocate `8666ff23` and the ports
`f96d6c94`, from each build's `space.json`. The other ten have 660 bytes or
more. The three are the ones that require the MSU-1.

**What to do**: take out of bank 1 what does not have to be there, as was done
before, until those three have some 500 bytes at least. Routines that are cold,
or called from few places, first: a far call costs cycles, so nothing of every
frame or of the vblank. First thing to look at: what those three have in bank 1
that the others do not. Nothing seen or heard may change.

## Log

### 2026-12-19, hornero: Opened, and taken by Tijereta

Mechanical, and what would stop the queue if it waited.

### 2026-12-19, Tijereta: Room in bank 1, and in Zounds' FAR2 and FAR3

In the-advocate, branch `tijereta-room`. Three commits that move code.

What the three have in bank 1 and the others do not is half a kilobyte of
`decompress.s` and 58 bytes of `msu1.s`, what reads a game that needs its `.msu`:
it stays. What left:

* `game_over.s` and `end_game.s`, 870 bytes, from bank 1 to `FAR4`. They pointed
  the data bank at their own for the registers, and $FF has none: now at 0.
* `menu_states.s`, 1,119 bytes, from `FAR3` to `FAR4`.
* the half of `show_window.s` that was in `FAR2`, 1,758 bytes in Zounds and
  1,721 in Desert Nightmare, the only ones that have it, to `FAR4`.

**No far call is added, so none costs a cycle more**: every door in was already a
`jsl` or a `jml`, and nothing left behind calls them with `jsr`. The windows' half
is entered from the vblank, with the same `jsl` and to a bank as fast.

**What looked full in Zounds was code**: 8 bytes free in `FAR2` and 9 in `FAR3`
with the messages' frames in. The packer puts no data in the code banks.

Free bytes, with main merged (Calandria's frames, Cardón's pages), before -> after:

| | bank 0 | bank 1 | FAR2 | FAR3 | FAR4 |
|---|---|---|---|---|---|
| A Blurred Line | 1990 | 704 -> 1574 | 1049 | 4853 -> 5972 | 12986 -> 10985 |
| The Book of Three | 2177 | 761 -> 1631 | 1971 | 5851 -> 6970 | 13088 -> 11087 |
| Desert Nightmare | 2039 | 712 -> 1582 | 50 -> 1775 | 1838 -> 2957 | 11791 -> 8065 |
| Dooms 2 | 2137 | 848 -> 1718 | 1971 | 4613 -> 5732 | 10846 -> 8845 |
| El Dorado | 2247 | 860 -> 1730 | 1971 | 8327 -> 9446 | 13052 -> 11051 |
| The Frozen World | 2139 | 831 -> 1701 | 1894 | 4569 -> 5688 | 13052 -> 11051 |
| Ib | 2031 | 736 -> 1606 | 1728 | 6780 -> 7899 | 10471 -> 8470 |
| LISA: The First | 2057 | 133 -> 1003 | 1957 | 3788 -> 4907 | 12520 -> 10519 |
| Sunset Over Imdahl | 1960 | 734 -> 1604 | 1767 | 3174 -> 4293 | 12873 -> 10872 |
| The Longing Ribbon | 1570 | 136 -> 1006 | 1687 | 5279 -> 6398 | 10546 -> 8545 |
| The Way | 1870 | 737 -> 1607 | 1900 | 5516 -> 6635 | 10818 -> 8817 |
| Vampires Dawn | 1380 | 83 -> 953 | 1728 | 4188 -> 5307 | 5977 -> 3976 |
| Zounds | 1807 | 665 -> 1535 | 8 -> 1774 | 9 -> 1128 | 9757 -> 5990 |

The test game's `lint` cartridge goes from 35 to 905 in bank 1.

**Frames**, `just profile`, 300 ticks, equal to the scanline before and after:
Vampires Dawn 28, 15 and 6: 1.000, 1.003 and 1.203 a tick; Zounds 70, 18 and 75:
1.000, 1.000 and 1.013. None of them has a window drawn as pictures up.

### 2026-12-19, Tijereta: to testing

On `tijereta-room` with main merged, the-advocate `b726691a` and the ports'
`ea18dcb3`: `just lint`, `just test` 41, `just test-game` 2287, `just rust-test`,
the thirteen builds, `just boot` 314 and A Blurred Line's suite 660, all green.
**When merging**: `just install advocate`.

### 2026-12-19, hornero: Merged

the-advocate `b279c860`, with the whole verification green on the merged tree: the
thirteen builds, boot 314, A Blurred Line 660, the test game 2,287.

### 2026-12-19, hornero: To testing

Nothing to look at: every port has 950 bytes or more in bank 1 now. Closing it
is taro's, as with the rest.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
