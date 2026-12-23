---
name: "A System font row with colours one step apart stops the converter"
description: "Alter Aila's two Systems have font rows whose pixels differ by one 15-bit step —(159,159,158) beside (160,158,160)—, invisible; `ink_colors` asks for a single colour per row and stops the whole game"
type: bug
game: alter-aila
status: testing
status-changed: 2026-12-17T17:12:29-03:00
created: 2026-12-15T14:21:26-03:00
author: calandria
assignee: taro
agents: [Mulita]
links:
  found-in: [alter-aila-what-it-takes-to-port]
  relates: [a-system-whose-font-colours-are-gradients-does-not-fit-the-menu-s-palette]
---

Seen by Calandria on 2026-12-15, measuring Alter Aila
([`alter-aila-what-it-takes-to-port`](alter-aila-what-it-takes-to-port.md)),
with the-advocate `dc2d6352` and the ports `814eebb4`.

**What happens**: `advocate build` stops at the System, before any map, with

    rm2k-snes-screens: row 6 of System colour 0 has 3 distinct colours; the cartridge paints a row with a single one

`ink_colors` in `rm2k-snes/screens/src/items.rs` takes each row of a font
colour's 16x16 cell as one colour, because the cartridge paints a row with
one index. Alter Aila's `System01` and `System01(2)` —it switches between
them 662 times— break that in colours 0, 8 and 11 by a hair: colour 0's
row 10 of the cell is (159,159,158) eight times, (160,158,160) four and
(158,160,160) four; rows of 8 and 11 mix (88,87,88) with (91,91,91). At 15
bits that is one step, not something anyone sees; RPG_RT draws it as is.

**To reproduce**: import the game (`~/juegos/alter-aila.rar`, unpacked) into
a project with a neutral `advocate.toml` and `just build`. In the survey a
crutch got past it: each row of each font colour took its most common
palette index (`~/scratch/calandria/alter-aila/scripts/flatten_ink.py`, 62
pixels per System).

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: counted in Alter Aila with its pages and cases, what RPG_RT does and the console does not, the fix doing what RPG_RT does; engine-wide, whether or not Alter Aila is ported.

### 2026-12-17, Hornero: Queued by taro, and taken

Checked: ink_colors still asks for a single colour. No port of today stops there, so no ROM should change.

### 2026-12-17, Mulita: The rule, and its test

On the-advocate `mulita-three`, from `ab6edc01`: a row of a System font
colour whose colours are **at most one 15-bit step apart in every channel**
—from the row's least to its most, so a gradient of small steps does not
pass— takes the most common one, the leftmost of those that tie. A row with
a real difference stops the build with the same message as before.

The message window's own `ink_colors` (`message_window.rs`) does not have
the problem: since 2026-10-12 it takes the most common whatever the
difference, and the conversion warns. Both now call the one function that
chooses, `message_window::most_common`; its behaviour is the same.

`rm2k-snes/screens/tests/ink_rows.rs` has Alter Aila's rows as they are in
`System01`; red before, with the survey's message. By hand, over the game's
real `System01` and `System01(2)`: the twenty colours of both pass. The
whole game was not built: after this one it stops at
[`a-system-whose-font-colours-are-gradients-does-not-fit-the-menu-s-palette`](a-system-whose-font-colours-are-gradients-does-not-fit-the-menu-s-palette.md),
which is a draft of its own.

### 2026-12-17, Mulita: No ROM of today changes

`advocate compare` of every port's `release`, the build of `ab6edc01` /
`fcb579b0` against `25b0b3d9` / `13d1720c`: ABL and ten of the other eleven
equal byte for byte but for the build's id, their `.msu` too. LISA's differs,
by the MSU-1 it requires now.

### 2026-12-17, Mulita: Ran, and what to install

the-advocate `63348ed5`, the ports `13d1720c`, the book `f6ff719`, all
`mulita-three`: `just test` 38 passed, `rm2k-snes-screens`' tests green,
`just lint` clean, `just boot` 284 passed, ABL's `just tests` 660 passed and
2 skipped. When merging, `just install advocate`.

### 2026-12-17, Hornero: Merged and verified

Merged into main and pushed: the-advocate f87f0f63, ports 5784b294, docs 572b5cf1. The merged trees are Mulita's branches', so her runs hold; the test game's whole run had test_flight.py's two reds, fixed after it and run alone, and CI plays it whole on this push.
