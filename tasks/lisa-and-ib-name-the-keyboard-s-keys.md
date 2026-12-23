---
name: "LISA and Ib name the keyboard's Escape and Enter"
description: "LISA's tapes say \"Press ESC for the inventory.\" and Ib's pamphlets \"Enter Key\" and \"Escape/X\", keys the console's pad does not have; beside them, SHIFT already names SELECT"
type: improvement
status: testing
status-changed: 2026-12-23T20:11:40-03:00
created: 2026-12-23T16:17:37-03:00
author: calandria
assignee: taro
agents: [Calandria, Hornero]
links:
  found-in: [select-is-shift-or-phasing-in-a-debug-build]
---

Seen on 2026-12-23, changing the texts that name Shift, with the-advocate
`72802873` and the ports' `079c902d`.

![LISA's line before a tape](images/lisa-and-ib-name-the-keyboard-s-keys/lisa-press-esc.png)

* **LISA**, map 5, events 4, 5 and 8, around the lobby's TV the first
  time: "Press ESC for the inventory.", and then "Press SELECT to return
  back to here."
* **Ib**, map 1, event 20, the pamphlets: "Enter Key - Talk, Check,
  Confirm" and "Escape/X - Check Inventory", and then "SELECT - Return to
  Title".

On the pad they are A and B. Swept in the ports' `data/` for "ESC",
"Escape", "Enter Key" and the like; nothing else was found, but a text
that names a key another way may be there.

## Comments

### 2026-12-23, Calandria: a question for taro

Four lines tell the player to press Escape or Enter, which the pad does not
have. Should they name the console's buttons?

1. **Name the buttons**: B for Escape and A for Enter, in the two ports'
   `data/`, as SELECT for Shift.
2. **Leave them**: they stay as their authors wrote them.

I recommend **1**: with SELECT right beside them, a line that says ESC looks
forgotten.

### 2026-12-23, taro: yes, in the chat: (1)

> dale

### 2026-12-23, hornero: done

taro's yes came by the chat and is done: the ports' `94774049`.

## Log

### 2026-12-23, hornero: Done

Four texts, in the ports' `94774049`: "A - Talk, Check, Confirm" and "B - Check Inventory" in Ib, "Press B for the inventory." on LISA's three events. Read on the console in both games; their tests, 235, pass.

### 2026-12-23, hornero: delivered

In the builds to play: the-advocate 18f58258, the ports 711a1546.
