---
name: "The runtime's code banks are nearly full"
description: "On the test game's `lint`, which turns every feature on, FAR2, FAR3 and FAR4 have a few hundred bytes left each and far RAM a few dozen: two branches that link alone may not link together"
type: chore
status: doing
author: hornero
agents: [Hornero, Carpintero]
assignee: carpintero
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
