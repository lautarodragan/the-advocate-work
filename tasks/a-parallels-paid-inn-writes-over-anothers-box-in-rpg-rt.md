---
name: "A parallel's paid inn writes over another's box in RPG_RT, and waits here"
description: "RPG_RT holds every other scene a parallel asks for while a box is open, but a paid inn's question replaces the box; the console makes it wait too"
type: research
status: cancelled
status-changed: 2026-12-19T15:20:23-03:00
created: 2026-12-19T14:43:49-03:00
author: cardon
links:
  found-in: [a-parallels-teleport-or-screen-does-not-wait-for-anothers-box]
---

Found on 2026-12-19 in the test game's reception, map 611, case
`under-a-box-inn-paid`, in RPG_RT under Wine with the runtime of 2015: the
Doorkeeper's "One at a time." gives way to the inn's question with its gold window,
unanswered. easyrpg-player has it written down as "Emulates RPG_RT behavior
(Bug?)", in `CommandShowInn`.

The console waits for the box to close, and always did for the question; it
loses nobody's message. No port was seen to do it, and they were not searched.

![RPG_RT: the third row](images/a-parallels-teleport-or-screen-does-not-wait-for-anothers-box/reception-rpg-rt.png)

## Log

### 2026-12-19, Cardón: opened as a draft

Found asking RPG_RT about the commands a parallel's box holds.

### 2026-12-19, hornero: Closed: left as it is

Decided by Hornero: RPG_RT loses a message nobody has read, which EasyRPG notes
as a bug of its own, and here nobody's is lost. No port is known to do it.
