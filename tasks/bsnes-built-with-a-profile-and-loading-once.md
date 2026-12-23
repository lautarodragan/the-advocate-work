---
name: "bsnes, two thirds of the suites, could cost a seventh less"
description: "The bsnes the suites load is built with -O3 and no profile: with gcc's profile-guided optimization a frame costs 13 to 16% less undrawn, with the same screens and memory; and a third to a half of the 0.3 s each console takes to open is hashing the ROM two or three times"
type: optimization
status: queued
status-changed: 2026-12-21T22:22:09-03:00
created: 2026-12-18T17:15:05-03:00
author: carpintero
assignee: hornero
agents: [Carpintero]
links:
  found-in: [the-suites-take-considerably-less]
---

Measured by Carpintero on 2026-12-18, at the-advocate `2d53a4ba`, in
[`the-suites-take-considerably-less`](the-suites-take-considerably-less.md).
Emulating in bsnes is 67% of the test game's suite after that task's cuts
and 62% of the ports' boot, and opening bsnes consoles another 11% of the
first. It is the one part left where less CPU does not mean fewer cases.

**A profile.** bsnes-libretro's own Makefile has the two steps,
`PGO=instrument` and `PGO=optimize`. Built so from CI's pin with our
patches, trained on the test game's walk to the camp, a battle and the
library, best of five runs interleaved with the same source built as today:

| | undrawn frame | drawn frame |
|---|--:|--:|
| the test game | 2,200 → 1,851 µs | 3,401 → 3,107 µs |
| Vampires Dawn | 2,467 → 2,166 µs | 3,839 → 3,708 µs |
| Zounds | 2,210 → 1,846 µs | 3,555 → 3,018 µs |

With `bsnes_entropy=None` the screens and the whole WRAM are the same.
Not measured: a whole suite on it.

**Opening.** A console opens in some 300 ms of CPU. SHA-256 of an 8 MB ROM
with bsnes's `nall` takes 47 ms, and a load asks for it in
`heuristics/super-famicom.cpp`, in `target-libretro/program.cpp` and in
`sfc/cartridge/cartridge.cpp`, for a database of games ours are not in. It
would be one more patch.

**The cost**: the profile makes the core's build longer and depends on a
training run —in CI, a built cartridge before the core—, and the trained
core is a core only we have. The emulation's source does not change.

## Comments

### 2026-12-18, Carpintero: a question for taro

Whether the suites' bsnes is built with a profile, and loads the ROM hashing
it once. Both make the core's build longer or add a patch to it; neither
changes what it emulates, and the two would take some 12% off the test game's
suite and 9% off the boot, by the measures above, not by a whole run.

1. **The profile**: here and in CI, with a recipe that trains and builds it.
2. **The profile and the hash**: one more patch besides.
3. **Neither**: the core stays as CI builds it today.

Recommendation: 1. It is the larger part, and no line of the emulator changes.

### 2026-12-21, hornero: taro chose 1, in chat

taro, 2026-12-21: "dale". The profile, no patch. Waits for the suites running now: a core changed under them, or timed beside them, says nothing.

## Log

### 2026-12-22, hornero: What it waits for: the batch

Nothing technical holds it. It waits for taro to say the batch starts, in chat, 2026-12-22:

> No arranquemos nada aún. Quiero juntar pruebas y cositas, y luego podemos arrancar todo junto.
