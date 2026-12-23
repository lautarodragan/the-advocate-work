---
name: "A box that closes on its own without a pause is never seen"
description: "A ShowMessage whose tail is \\^ without any \\| closes before the composer finishes it, so the window never shows; RM2k types it out and then closes it"
type: bug
status: done
status-changed: 2026-11-15T17:18:16-03:00
created: 2026-10-12T15:00:45-03:00
assignee: taro
author: tijereta
agents: [Tijereta]
---

Seen by Tijereta on 2026-10-12, reading the code while doing
`waits-in-the-middle-of-a-box.md`; tools `e08f95c0` (branch
`tijereta-esperas`), not seen in an emulator.

**What happens**: `events_tick`, in `runtime/event_pages.s`, closes a box
with `\^` as soon as its `\|` pauses are over, and with no pause that is
the frame after the page asks for it: the comment there says it closes
"before it finishes composing", and stops the composer so the window does
not turn on afterwards. The text is never on screen. In RM2k `\^` closes
the box **at the end of the message** (easyrpg's `kill_page`, in
`Window_Message`), after typing it, so it is seen for as long as the
typing takes.

A box with waits in the middle no longer does it: since
`waits-in-the-middle-of-a-box.md` it holds its tail until its last
stretch is on screen. The plain ones still do.

**How many**: boxes whose tail has `\^` and no `\|`, in each game's
`data/` (pages and common events, repeated boxes counted each time): ABL
2, Dooms 2 9, Sunset Over Imdahl 13, the other five 0.

**To reproduce**: a test case with a `ShowMessage` ending in `\^` and a
`TintScreen` after it, like `auto-close-1` without its `\|`, captured
every frame from the page's start: the window never appears.

## Defined

Todo, on 2026-10-16, by Cardón, checked at the-advocate `f4709d0b`: `events_tick` in
`runtime/event_pages.s` still closes it "before it finishes composing".
Text that is never on screen, in ABL (2), Dooms 2 (9) and Sunset (13).

**Done** means a box whose tail is `\^` without `\|` is typed out whole and
then closes, as RM2k's `kill_page`, with the test case the draft describes
(`auto-close-1` without its `\|`, every frame) red before the fix.
**First step**: `git blame` that comment to see why it closes early, and
reuse what `waits-in-the-middle-of-a-box.md` did for the last stretch.

## Done (Tijereta, 2026-10-20)

Fixed by [`message-colours-and-speed`](message-colours-and-speed.md): the
boxes are typed at RM2k's pace, and `events_tick` holds the page while one
is typed —`msg_state` is not 0 until it is whole—, so its tail, `\|` and
`\^`, counts from its last letter, as RPG_RT reads it. A `\^` box is typed
to its end and then closes. Test: the test game's
`test_close_on_its_own.py`, case `close-on-its-own` —a line ending in `\^`
and a switch after it—, red with main's tools (the window never came up),
green in both cores; the-advocate `c8d13b8d`.

**2026-11-15, Hornero**: closed, its fix is [`message-colours-and-speed`](message-colours-and-speed.md), which taro played and closed.
