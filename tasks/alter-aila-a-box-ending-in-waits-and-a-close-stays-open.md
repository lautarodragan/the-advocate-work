---
name: "Alter Aila: a box ending in waits and a close stays open"
description: "In the prologue's ability introductions on map 259, a box whose last line ends in `\\|\\|\\|\\|\\^` stops typing before its last letters and never closes, in snes9x and bsnes alike: the event waits forever"
type: bug
game: alter-aila
status: cancelled
status-changed: 2026-12-16T07:03:27-03:00
created: 2026-12-15T14:41:01-03:00
author: calandria
agents: [Hurón]
links:
  found-in: [alter-aila-what-it-takes-to-port]
---

Seen by Calandria on 2026-12-15, measuring Alter Aila
([`alter-aila-what-it-takes-to-port`](alter-aila-what-it-takes-to-port.md)),
with the-advocate `dc2d6352` plus `8b76e509` of the branch
`calandria-alter-aila`, and the ports `814eebb4`, on the survey's
`prologue` cartridge —map 14 with actors 1 to 3, since map 1's page does
not compile—.

**What is seen**: on map 259 the prologue introduces each actor with a
portrait picture and a box of three lines whose last one ends in
`\|\|\|\|\^` —four quarter-second waits and the close without a key—:

    \s[2]                      \c[3]\n[3]\c[0]
                 Ability: - \c[11]Siphon Shot\c[0] -
              Drains HP and PK from target.\|\|\|\|\^

The box stops typing before the line's last letter —"target" without its
period; in another run, Blue's "its stats and w"— and stays open:
`msg_open`, `ev_active` and `auto_n` hold at 1 for as long as A is
tapped, and the game never gets further. The same in snes9x and bsnes.
Which box hangs depends on when A falls: the boot test's way —A every 16
ticks while the player has no control— stopped at Blue's box, the third;
A every 16 ticks from the title on, at Indigo's, the first.

![The box stopped on map 259, in snes9x](images/alter-aila-a-box-ending-in-waits-and-a-close-stays-open/stuck-snes9x.png)
![The same moment in RPG_RT, Blue's box, under Wine](images/alter-aila-a-box-ending-in-waits-and-a-close-stays-open/rpg-rt.png)

**To reproduce**: the survey's `prologue` cartridge, and
`~/scratch/calandria/alter-aila/scripts/probe.py <ports>/tests 2000 out.png`
(`CORE=1` for bsnes): it taps A every 16 ticks from the title and prints
the flags after 2,000 ticks.

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: counted in Alter Aila with its pages and cases, what RPG_RT does and the console does not, the fix doing what RPG_RT does; engine-wide, whether or not Alter Aila is ported.

### 2026-12-15, hornero: Taken by Hurón

Taken by Hurón, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, Hurón: Not a hang: four one-second waits

Not reproduced with the-advocate 26846bf1 (main's tools) nor with
`huron-fixes`, on a copy of Calandria's `prologue` cartridge: the box does
not hang, it waits. `\|` is RPG_RT's one-second wait, 61 frames
(`Window_Message`, easyrpg-player), not a quarter second (that is `\.`),
so `\|\|\|\|\^` holds the full box 244 ticks before it closes, and the
probe's `after 40 … after 160` ended inside that wait. Measured, A every 16
ticks from the title, snes9x and bsnes: Indigo's box typed in full,
period included, at tick 1920, `FAR_MSG_PAUSE` 244 counting down, closed at
2164; the next boxes open and close on their own up to tick 9000 (opened at
2199, 2847, 3402, 3647, 4196, 5400; closed at 2753, 3367, 3553, 4161,
5185, 5457), the same with both tools.

The missing period of the task's capture was not seen; it may have been
the survey's earlier tools (dc2d6352 plus 8b76e509), which 26846bf1's
merge of `calandria-alter-aila` replaced. Nothing to fix: cancelled. A
test-game case of three such boxes (a lectern) passed on both tools and
was dropped from the series.
