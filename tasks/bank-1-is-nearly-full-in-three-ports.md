---
name: "Bank 1 is nearly full in three ports"
description: "Vampires Dawn has 76 bytes left in bank 1, LISA: The First 126 and The Longing Ribbon 129, and each runtime change takes a few: the next one may not link"
type: refactor
status: doing
assignee: tijereta
author: hornero
agents: [Tijereta]
links:
  relates: [bank-1-filled-up, a-small-picture-sent-back-to-where-it-was-shown-does-not-go]
---

Measured by Hornero on 2026-12-19 at the-advocate `8666ff23` and the ports
`f96d6c94`, from each build's `space.json`. The other ten have 660 bytes or
more. The three are the ones that require the MSU-1.

**What to do**: take out of bank 1 what does not have to be there, as was done
before, until those three have some 500 bytes at least. Routines that are cold,
or called from few places, first: a far call costs cycles, so nothing of every
frame or of the vblank. First thing to look at: what those three have in bank 1
that the others do not. Nothing seen or heard may change.

## Log

### 2026-12-19, hornero: Opened, and taken by Tijereta

Mechanical, and what would stop the queue if it waited.
