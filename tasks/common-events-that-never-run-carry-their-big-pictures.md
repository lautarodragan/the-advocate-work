---
name: "Common events that never run carry their big pictures"
description: "The small pictures of a common event nothing can start left the cartridge on 2026-12-18; the big ones stay: A Blurred Line carries 6 of its 19 for that, a whole bank of a cartridge with none free"
type: refactor
status: queued
author: cardon
agents: [cardon, Hornero]
assignee: hornero
links:
  found-in: [common-picture-sets-the-cartridge-carries-for-nothing]
---

Found by Cardón on 2026-12-18, with the-advocate's branch `cardon-sets`
(from `38928622`) and the ports' `80fca466`.

`common_bigs` in `rm2k-snes/convert/src/convert.rs` takes the big pictures
of every common event that runs without a map, and does not ask whether it
can run. `crate::switches::never_run`, in the same function since that
branch, has the answer, and the small pictures' sets already use it.

**Measured** on A Blurred Line's `release`, with one line at the top of the
loop over `scan_answer.commons_pictures`, `if never_run.contains(&n) {
continue; }`:

| | as it is | without them |
|---|---|---|
| big pictures in the cartridge | 19 | 13 |
| free data banks | 0 | 1 |
| banks used | 108 | 107 |

Nothing turns on switch 340, which its common event 16 waits for, but
commons 12 and 14, which nothing that runs calls; Chajá saw on 2026-10-19
that its big pictures were carried.

What is left to do: that line, the other twelve ports compared against
before, and a case in the test game: a big picture that only a common event
nothing starts shows.

## Log

### 2026-12-18, hornero: Queued

Promoted by Hornero: measured, mechanical, nothing seen changes, and it gives A Blurred Line a free data bank where it has none. It waits for the merge of `cardon-sets` to be verified.
