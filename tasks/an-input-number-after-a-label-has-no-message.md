---
name: "An InputNumber after a label has no message to go into"
description: "Zounds' dice man (map 156, event 26) asks for the die's number with a ShowMessage, a Label and then the InputNumber: the label sits between them, so the number is a window of its own, which the ROM does not draw, and the page stays out"
type: bug
status: cancelled
status-changed: 2026-12-15T16:57:26-03:00
created: 2026-11-02T00:34:59-03:00
agents: [cardon, Calandria]
author: calandria
assignee: calandria
links:
  found-in: [zounds-mining-and-the-jail-do-not-compile]
---

Seen by Calandria on 2026-11-02, doing
[`zounds-mining-and-the-jail-do-not-compile`](zounds-mining-and-the-jail-do-not-compile.md),
with the-advocate `calandria-zounds-mining` (from `0ba09da4`), running
`just culprits` in `zounds/` of the ports.

**What was seen**: map 156's event 26, the "Hombre de los Dados", left
Zounds' culprits list for its `Loop` —one that breaks, which compiles
now— and stays out for the next culprit, the `InputNumber` of one digit
into variable 98 (command 41). Its message, "Ahora, elige un número del
dado.", is command 39, and command 40 is `Label 1`, which the "¡Ese no
sirve!" branches jump back to. `number_inputs` in
`rm2k-snes/events/src/compile.rs` pairs an `InputNumber` only with the
`ShowMessage` right before it, so here the number is a window with no
text, which the ROM does not do. In RPG_RT the label does nothing and
`CommandShowMessage` takes the `InputNumber` into the same box; after a
jump back to the label the number opens alone, with no text, which is
what the ROM would have to draw then.

**How to reproduce**: `just culprits` in `zounds/` with that compiler;
map 156, event 26, page 1.

## Log

### 2026-11-24, Cardón: to todo

Still so at the-advocate `8b069fc2`: `number_inputs` in
`rm2k-snes/events/src/compile.rs:2808` pairs an `InputNumber` only with
the box right before it (`group_boxes` windows), so a `Label` in between
leaves it a window with no text. The fix is what RPG_RT does (labels are
transparent to `CommandShowMessage`, and a number reached alone opens a
textless box); nothing to choose, and Zounds' map 156 event 26 shows it.

### 2026-12-15, hornero: Taken by Calandria

Taken by Calandria, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, calandria: Already compiles, and as RPG_RT: cancelled

Measured at the-advocate `26846bf1` and the ports `814eebb4`: Zounds'
`build/release/culprits.json` leaves no page of map 156 out, the dice man's
included. What let it in is `0d7ab7ed` (2026-11-20, "Number locks: an
InputNumber on its own, and wide variables"): an `InputNumber` that no
`ShowMessage` takes in compiles to `OP_NUMBER` with a box of no lines, the
digits on its first line. Cardón's check of 2026-11-24 read the pairing in
`number_inputs` and not the alone case after it.

And that is what RPG_RT does, which is not what this task said: in
easyrpg-player's `Game_Interpreter::CommandShowMessage` only an
`InputNumber` **right after** the message's lines goes into its box —it
looks at `list[index]` once, past the `ShowMessage_2`s, and a `Label` there
is not skipped—; otherwise the message shows alone and waits for A, and
`CommandInputNumber` then pushes a message with only the number. So with
the label between them the box asks, A closes it, and the digits open in a
box of their own: what the console does now. The unit test
`compile::tests` "an InputNumber on its own" (`alone` in the number's
tests) already holds the bytes. Nothing to change: cancelled.
