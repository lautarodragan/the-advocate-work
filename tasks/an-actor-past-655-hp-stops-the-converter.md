---
name: "An actor past 655 HP stops the converter"
description: "The ROM's healing multiplies a rate by the maximum HP in sixteen bits, so the converter refuses any actor over 655 HP; Alter Aila's twelve start between 458 and 3,377 and reach 9,639, RPG Maker 2003's range"
type: feature
game: alter-aila
status: todo
status-changed: 2026-12-15T15:48:39-03:00
created: 2026-12-15T14:41:01-03:00
author: calandria
links:
  found-in: [alter-aila-what-it-takes-to-port]
---

Seen by Calandria on 2026-12-15, measuring Alter Aila
([`alter-aila-what-it-takes-to-port`](alter-aila-what-it-takes-to-port.md)),
with the-advocate `dc2d6352` plus `8b76e509` of the branch
`calandria-alter-aila`, and the ports `814eebb4`.

**What happens**: the build stops with

    rm2k-snes-mapdata: actor 1 has 736 HP and the ROM's healing computation is sized for 655

The check is in `rm2k-snes/mapdata/src/emit.rs`, beside the battle's
tables: "two products that have to fit in sixteen bits: the healing's
`recover_hp_rate * hp_max`" —see also the battle task's note that the
converter stops over 655 HP—. RPG Maker 2000's actors stop at 999 HP;
2003's at 9,999, and Alter Aila uses that range: its twelve actors start
at levels 10 to 40 with 458 to 3,377 HP, and their curves reach 3,782 to
9,639 at level 99. 1,847 entries of the curves pass 655.

**To reproduce**: the survey's project; the crutch that got past it cut
every `maxhp` entry of `data/db/actors.json` to 655, in the worktree only.

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: counted in Alter Aila with its pages and cases, what RPG_RT does and the console does not, the fix doing what RPG_RT does; engine-wide, whether or not Alter Aila is ported.
