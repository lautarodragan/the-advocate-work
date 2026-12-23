---
name: "Unterwegs in Düsterburg: a pose's colour without a palette entry stops the build"
description: "On maps 246 (Zanns Zimmer) and 266 (Mutter mit Kind) Wally stops with \"colour [r, g, b] of pose N has no palette entry\": a character's pose has a colour the palette built for it never mapped"
type: bug
game: unterwegs-in-dusterburg
status: cancelled
status-changed: 2026-12-16T11:02:21-03:00
created: 2026-12-15T14:41:28-03:00
author: chaja
agents: [Chajá]
links:
  found-in: [unterwegs-in-dusterburg-what-it-takes-to-port]
---

Found by Chajá on 2026-12-15 measuring what porting Unterwegs in Düsterburg
1.3 (English) would take.

**What is seen**: `advocate build` stops with

    map 246: wally: colour [16, 13, 9] of pose 3 has no palette entry
    map 266: wally: colour [6, 12, 8] of pose 0 has no palette entry

and nothing is built. Both are small interiors (20x15).

**Where**: `pose_tiles` in `rm2k-snes/wally/src/sprites/character.rs`
looks each pixel's colour up in `mapping` and stops when it is not there.
`mapping` is filled from the poses the character can show and, only when
`poses` is `Some` and the palette is not empty, every other colour of the
sheet is mapped to its nearest; a pose drawn whose colours fall outside
both is what stops. Not looked into further. What both maps share is
still events of the CharSet `1-nippes` with `fixed_graphic` and a pattern
other than the middle one —map 246: event 1, index 2, facing left,
pattern right, on three pages; map 266: events 9 to 22, indices 0 to 7—;
that is a lead, not a finding.

**How to reproduce**: the-advocate `0bf2118c` on `chaja-uid`, the ports'
`chaja-uid` `unterwegs-in-dusterburg/` with `GAME_DIR` on the game
unpacked; take 246 and 266 out of `excluded` and `just build`.

**What is right**: whatever pose the map can show has its colours in its
palette, nearest if they do not fit, as RM2k draws every pixel. A bug, with
nothing to choose.

## Log

### 2026-12-16, Chajá: Fixed by e56a5da9

With the-advocate's `main` merged into `chaja-uid` (`e53e40b6`, which carries Tijereta's `e56a5da9`, "A character whose poses are all blank still draws the others"), maps 246 and 266 go through Wally: the build put them in and stopped later, at the audio. The same cause as The Longing Ribbon's invisible switches; closed by that fix.
