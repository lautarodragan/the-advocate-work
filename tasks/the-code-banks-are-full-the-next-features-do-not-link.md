---
name: "The code banks are full: the next features do not link"
description: "With one night's branches together the test game's fullest cartridge went 349 bytes over in bank C1, and has 92 left in FF: the engine needs a sixth code bank, taken only by the cartridges that need it"
type: optimization
status: doing
status-changed: 2026-12-24T08:56:35-03:00
created: 2026-12-24T08:56:35-03:00
author: hornero
assignee: aguara
agents: [Aguará]
---

Measured by Hornero on 2026-12-24, joining the night's branches
(`hornero-night3`, the-advocate `d71834a4`).

* The test game's `lint`, which carries every feature, went 349 bytes over in
  `$C1` (`FAR3`), and `release` 16. Moving `screen_dim.s`, 853 bytes, to `$C0`
  made it link: `lint` is left with 799 bytes in `$C0`, 504 in `$C1` and **92
  in `$FF`** (`FAR4`).
* Two branches on top of an earlier merge are over in `$C1` again:
  `tijereta-turns` by 855 in `lint` and 522 in `release`, `chaja-rose` by 422
  and 89.
* Of the ports, at `18f58258`: Zounds has 784 left in `$C1` and 890 in `$FF`,
  Vampires Dawn 915 in `$FF`.

**What is in the way of just adding one**, as `FAR3` and `FAR4` were added:
Vampires Dawn and The Longing Ribbon have no free bank nor half (`just
space`), so a sixth bank in every cartridge would push 32 KB of their data
out.

**A way to look at first**: a sixth segment that is only the linker's.
Where a cartridge's code fits, it is loaded into the room one of the banks
there are has left; where it does not, it takes a half bank of its own. The
build knows which from the sizes, with nothing to tune. What can go in it
is what is entered only with `jsl` and calls nothing near, as in `$C1`.
