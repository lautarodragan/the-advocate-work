---
name: "A big picture's wave may be turned on past the vblank's end"
description: "With no box up, flush_video writes HDMAEN after asking HVBJOY and not the line, as the message window did until 2026-12-19: read in the code, not seen"
type: bug
status: draft
status-changed: 2026-12-24T15:50:42-03:00
created: 2026-12-24T15:50:42-03:00
author: tijereta
---

**Read, not reproduced**, by Tijereta on 2026-12-24 (the-advocate `d90eee36`),
looking for siblings of
[the box after the shop](on-ci-a-box-after-the-shop-opened-with-something-in-it-on-bsnes.md).

With no box, no band and no game's window up, `flush_video` —`no_window`, in
`runtime/vblank.s`— asks `bit HVBJOY` and, a few instructions later, writes
`HDMAEN` with the big picture's wave if `BIG_WAVE_ON`. `HVBJOY` still says
vblank in line 261's last cycles. A wave that starts in a vblank that ends
right there would run its first frame from wherever its table was left. That is
the hole `hdma_on` closed for the window (`unterwegs-in-dusterburg-purple-specks-on-the-first-map`).
It would be one frame of BG1's scroll, not a colour that stays.

What would show it: the probe's `VBLANK_EDGE`, in `test-vblank`, on this path
too, with a wave starting. If it shows, `hdma_on` serves here as well, but
turning the channels **off** also has the registers written after it to take
into account.
