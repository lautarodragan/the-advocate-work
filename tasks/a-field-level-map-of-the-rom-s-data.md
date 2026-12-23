---
name: "A map of the ROM's data by field"
description: "From an offset in the ROM to which field of what it is —the trigger of page 2 of event 12 of map 8—, written by the table writers in the same pass: so a red test or a pointer read from RAM says which piece of data it is. A wish, kept so it is not forgotten"
type: feature
status: wishlist
status-changed: 2026-12-06T00:30:33-03:00
created: 2026-12-06T00:30:33-03:00
author: taro
agents: [Hornero]
links:
  relates: [ca65-reads-the-cartridge-s-data-as-text]
---

taro, on 2026-12-06, after the review of
[`ca65-reads-the-cartridge-s-data-as-text`](ca65-reads-the-cartridge-s-data-as-text.md)
showed that moving the data to `.incbin` lost nothing —the labels stay,
the commented lines stay text— and that the map by field the book's
decision asked for had never existed: the decision was rewritten as where
such a map would be born, and the map itself kept here, "solo para no
olvidarlo, por si algún día lo queremos".

Where it would go: the block writers, `Inc` in
`rm2k-snes/mapdata/src/asm.rs` in the-advocate, which know at which
offset they write each field; a file beside the `.sym` from the same pass.
The book's decision: [A map of the data by field is born where the tables
are written](https://lautarodragan.github.io/the-advocate-docs/decisions/the-binary-emitter-ships-with-a-sourcemap.html).

## Log

### 2026-12-06, Hornero: opened, from taro's answer
