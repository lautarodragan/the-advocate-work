---
name: "ca65 reads the cartridge's data as text"
description: "The converter writes the ROM's data into `mapdata.inc` as `.byte $xx,…` lines —33 MB of text for 7.3 MB of bytes in Vampires Dawn—, and `ca65`, which runs alone at the end of the build, spends about 33 of its 43 s parsing them; the same bytes through `.incbin` take a tenth of a second"
type: optimization
game: vampires-dawn
status: doing
assignee: carpintero
author: carpintero
agents: [Carpintero]
links:
  found-in: [where-a-cold-build-spends-its-time]
---

Measured by Carpintero on 2026-12-04, doing
[`where-a-cold-build-spends-its-time`](where-a-cold-build-spends-its-time.md),
on the-advocate `0b9a27d1` and the ports `300d21d1`.

**What is seen**: after the converter, `ca65` assembles the cartridge
(`rm2k-snes/cartridge/src/assemble.rs:374`) on one core: 43 s in a cold
build of Vampires Dawn on an idle machine. Its object is cached by the
content of what it reads, so a build whose `mapdata.inc` did not change
skips it; a cold one, or one where any map changed, does not.

Vampires Dawn's `mapdata.inc` is 574,031 lines and 39 MB; 464,306 of
the lines are literal bytes (`.byte $01,$01,…`, written by
`rm2k-snes/mapdata/`), 33.5 MB of text for 7,267,899 bytes.

**Measured**: those lines alone, as one `.s`, take `ca65` 33.2 s; the
same bytes as one `.incbin`, 0.09 s. That was while the machine was in
use (one or two cores busy, on a laptop), so the clean number is
somewhat lower; the ratio is the point.

**What it would take**: the blocks with no label inside them written as
binary files beside `mapdata.inc` and included with `.incbin`. The bank
packing (`banks::resolve`) and the ROM-data parsers
(`asm::numeric_bytes`) read the text today and count a piece's bytes
from it, so they would have to read the binary too.

### 2026-12-04, Hornero: promoted to `todo`

Promoted by Hornero when merging: measured (the ratio, if not the clean
seconds), the bytes are the same, and the ROM must come out byte for
byte the same.

### 2026-12-04, Hornero: taken for Carpintero

At taro's request, to shorten the build further.
