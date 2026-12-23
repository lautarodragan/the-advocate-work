---
name: "A name in a ShowWindow is cut to one letter"
description: "A line of RPG Maker 2000 PLUS's ShowWindow is as wide as the converter measured it, and a name the ROM writes measures as one letter, so what the name pushes past that is not drawn"
type: bug
status: draft
status-changed: 2026-12-23T04:40:31-03:00
created: 2026-12-23T04:40:31-03:00
author: aguara
agents: [Aguará]
links:
  found-in: [a-colour-code-inside-an-actor-s-name-shows-as-it-is-written]
---

Found by Aguará on 2026-12-23, at the-advocate `d379ae1e` (branch
`aguara-names`), with a window in the test game that said
`\N[1]\N[3]: \N[18]\N[19]`: it showed "Not Le", of "Not Learned: +20% Attack".

**Why.** `compile.rs` gives each line of a `@window` its cells, from
`ShowWindow::cells` in `rm2k-snes/events/src/windows.rs`, and the runtime packs
the lines' tiles one after another and cuts each at its own, `MSG_EDGE` in
`sw_compose`. The mark of a name, or of a variable, measures as a space there.
A box has the whole line's width, so it does not happen in one.

**No port writes a name in a `ShowWindow` today.**

**To reproduce**: `Map0835.json` of the test game, with a longer name.

What would fix it: measure a mark by the longest name it can be, which is known
when building, and a variable by its digits.

## Log

### 2026-12-23, Aguará: Found, and left as a draft
