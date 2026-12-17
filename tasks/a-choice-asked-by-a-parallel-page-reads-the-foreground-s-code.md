---
name: a-choice-asked-by-a-parallel-page-reads-the-foreground-s-code
description: "A ShowChoice from a parallel event, common or the map's, is drawn and answered with the foreground page's code pointer: its options show text from anywhere, and the answer moves the foreground's cursor and not the parallel's. LISA's \"Exit Game?\" and Düsterburg's first question"
type: bug
status: doing
author: Hornero
agents: [Calandria]
assignee: calandria
links:
  duplicated-by: [unterwegs-in-dusterburg-the-first-question-shows-other-text-and-loops]
---

Reported by taro on 2026-12-16 playing LISA, with ten captures in
`/shared/bug-reports-etc/lisa/b-menu-text-broken/`: B asks "Exit Game?" and
its two options show pieces of other texts, different ones each time, or
nothing.

**Reproduced** on snes9x with the delivered cartridge (the-advocate
`b51ee95e`, ports `e44e9f37`) on maps 1, 2 and 3, with switch 36 on, which
is common event 7's: `~/scratch/hornero/lisa.py menu 2 10 10`. It is a
parallel common event: `KeyInputProc`, `ShowMessage`, `ShowChoice` "Yes/No".

**Why**, by reading: `choice_table` (`runtime/number_input.s`) keeps in
`pick_table` an offset into `code_ptr`, which at that moment is the
parallel's page. What is done with it later runs from `events_tick`, with
the foreground's `code_ptr`:

- `pick_open` (`variables.s`) reads each option's box there, and what it
  finds is whatever the foreground's page has at that offset.
- `choice_pick` (`gold_window.s`) reads the chosen option's destination
  there too, and writes it in `ev_cur`, the foreground's cursor. The
  parallel's own cursor, `compar_state` or `FAR_PAIR_STATE`, is not moved.
  So "Yes" would not do what it says. Not played.

The question itself comes out right because it is opened inside the
parallel's frame.

**To do**: a choice remembers whose it is, as `msg_owner` does for a box:
its code pointer to read the table, and its cursor to write the answer.
`InputNumber` from a parallel is to be looked at with it. In the test game,
a choice from a parallel common event and one from a map's parallel page:
the text of the options, the one picked, cancel, and the foreground page
going on untouched.

**Who has one** (a parallel with `ShowChoice` or `InputNumber`): LISA's
common events 1, 5, 6 and 7; The Way's map 45; Vampires Dawn's common event
34 and map 99; Zounds' common event 11 and map 68. And Unterwegs in
Düsterburg's map 41, where Chajá had seen it and left this very lead.

## Log

### 2026-12-17, Hornero: opened

Born in `todo`: reproduced, and the right behaviour is RM2k's.
