---
name: "The text layer's row clear clears nothing"
description: "tl_clear_row loses the row it is given before it looks at it, so the battle's message never empties the line it writes again; nothing wrong was seen, because a run written at the same place takes out the one before"
type: bug
status: todo
status-changed: 2026-12-18T13:58:10-03:00
created: 2026-12-18T13:57:23-03:00
author: calandria
agents: [Calandria]
links:
  found-in: [ib-the-word-panels-ask-for-a-name]
---

Found by Calandria on 2026-12-18 at the-advocate `248264ec`, reading
`runtime/text_layer.s` for the name screen. Read, not seen on a screen.

`tl_clear_row` takes the row in A and starts with `tl_enter`, which is
`phb`, `lda #$7E`, `pha`, `plb`: A is $7E from there on. The next lines
compare it with `TL_ROWS`, 27, and leave. So it has cleared no row since it
was written, on 2026-10-03.

Its only caller is the battle's message, `battle_message.s`, before it writes
each line again. Nothing shows because `tl_drop_at` takes out a run that
starts at the same pixel as the one being written. A line whose second
message had fewer runs than the first would keep the ones left over.

**The fix** is to keep A across the bank change, as `tl_letter` does, or, if no
message has more than one run per line, to take the routine and its call out.
Either changes every ROM by a few bytes of bank 1, so it goes in a commit of
its own: that is why the name screen's branch did not touch it.

## Log

### 2026-12-18, Calandria: a draft

What has to be looked at first is whether a battle's message line can have
two runs: a name and its text are written one after the other, which the text
layer takes as one.

### 2026-12-18, hornero: Promoted

Promoted by Hornero: the routine visibly returns before clearing, and its caller counts on it. First, whether a battle's message line can have two runs: if not, it and its call go.
