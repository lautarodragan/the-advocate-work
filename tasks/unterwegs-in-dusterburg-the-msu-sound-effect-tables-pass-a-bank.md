---
name: "Unterwegs in Düsterburg: the .msu sound effect tables pass a bank"
description: "With main of 2026-12-16 merged, the build stops at \"the .msu sound effect tables go over a bank: 94546 B\"; with main of 2026-12-15 (73b4f5bd) the same maps built"
type: bug
game: unterwegs-in-dusterburg
status: testing
status-changed: 2026-12-19T09:57:02-03:00
created: 2026-12-16T11:02:21-03:00
author: chaja
agents: [Chajá]
assignee: taro
links:
  found-in: [unterwegs-in-dusterburg-what-it-takes-to-port]
---

Found by Chajá on 2026-12-16 measuring what porting Unterwegs in Düsterburg
1.3 (English) would take.

**What is seen**: the survey's build —308 maps, the MSU-1 required, the
retouched copy of the game— built with the-advocate `bf44ca63` (main
`73b4f5bd` plus the survey's fixes). With main `051ba587` merged in
(`e53e40b6` on `chaja-uid`), the same project, the same maps, stops in the
converter with

    rm2k-snes-audio: the .msu sound effect tables go over a bank: 94546 B

**Where**: `rm2k-snes/rm2k-snes-audio/src/cartridge.rs`, the check on
`rows` and `heights`: each table is a `.block` in one bank, read with a
16-bit X through `se_msu_pkg` and `se_msu_pitch_pkg`. It was 32 KB until
2026-12-07, when Vampires Dawn's rows reached 34,784 B.

**Not bisected**: one of the 52 commits between `73b4f5bd` and `051ba587`
makes this game's packages ask for more rows —more pages that compile
and play sounds, most likely, from the event compiler series—. Which one
is a build per step, a cold one each.

**What could be done**: the tables split by bank, as the songs' sounds
would be ([`unterwegs-in-dusterburg-the-music-s-sounds-pass-one-bank`](unterwegs-in-dusterburg-the-music-s-sounds-pass-one-bank.md)),
or rows shared between packages.

**How to reproduce**: the-advocate `e53e40b6` on `chaja-uid`, the ports'
`chaja-uid`, `just build` in `unterwegs-in-dusterburg/` with `GAME_DIR` on
the retouched copy its README describes.

## Log

### 2026-12-19, Chajá: Fixed: cut by columns

Fixed on the-advocate `chaja-uid-stops`, "The .msu's sound effects' rows and pitches in tables of a word". What passed the bank was the pitches' table, four bytes a pair; in two tables of a word one index reaches 32,768 of them, and the rows' three the same. With every map in but the seventeen without room, this game asks for 29,931 pitches and 7,495 rows: there is room for a tenth more, and no more. Seen red in `rm2k-snes-audio`'s tests.
