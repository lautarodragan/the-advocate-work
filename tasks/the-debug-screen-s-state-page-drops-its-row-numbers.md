---
name: "The debug screen's state page drops its row numbers"
description: "The state page lists its rows as 0001: Tint … 0006: Save now and its range as D[0001-0006], numbers that are no id of anything; it shows the names alone, and the range becomes a word"
type: feature
status: doing
assignee: huron
author: hornero
agents: [Hornero, Hurón]
links:
  relates: [the-debug-screen-lets-the-game-save-anywhere]
---

taro asked on 2026-12-13, after `Save now` added the sixth row:

> Tiene sentido mantener los números de fila en esa pantalla?

On the switch and variable pages the `0001:` is the switch's or the
variable's id, as in RPG_RT's debug screen. The state page reuses that
list, so its rows carry numbers that name nothing but their position, and
its entry on the left reads `D[0001-0006]`. Hornero proposed, and taro
agreed ("dale"):

* the state page's rows show their names alone (`Tint`, `Timer`, …,
  `Save now`), the values where they are;
* its entry on the left reads a word, such as `State`, instead of
  `D[0001-0006]`;
* the switch and variable pages keep their numbers.

Like the rest of the debug screen it yields room to the game: the
exception in the list's drawing goes where the state page's code lives,
not in bank 0 or bank 1 if it can be avoided.

## Log

### 2026-12-13, Hornero: Opened and taken by Hurón

Opened from taro's question and answer in chat; launched Hurón from the-advocate 291930a2 and ports c4eff242.
