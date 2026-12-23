---
name: "ABL's menu bank has no tile left for names"
description: "ABL release's slot and menu bank leaves the menu 120 tiles for what it composes, and since the party's conditions the names ask for exactly 120: one more long name or one more condition that outlives a battle and the converter starts leaving faces out"
type: bug
status: cancelled
status-changed: 2026-12-08T02:10:15-03:00
created: 2026-11-02T02:31:21-03:00
assignee: hornero
agents: [cardon]
author: tijereta
links:
  found-in: [the-menu-shows-the-partys-conditions]
---

Seen by Tijereta on 2026-11-02, measuring
[`the-menu-shows-the-partys-conditions`](the-menu-shows-the-partys-conditions.md),
with the-advocate `f05ccf2b` and the ports `014974a`.

**What was seen**: the converter's log of ABL `release`
(`build/release/converter.log`) says

    menu bank: 404 tiles of 448, each screen's text apart; the composed
    names ask for 120 of the 120 the menu leaves and 72 of the 156 the
    slot screen does

The 120 are the four longest actor names, the longest medicine in the
actor choice and, since that task, the four longest condition names the
party can hold on the map (ABL's dead one and Poison, twenty tiles). With
none to spare, the next thing that grows any of them —an actor with a
longer name joining the cartridge, a condition that outlives a battle,
`[text] letter_spacing`— makes `slots_with_room` in `rm2k-snes-screens`
leave faces out, the last actor's first, and say so in that log.

How to see it: `just cartridges release` in `abl/` and the line above.

## Comments

### 2026-11-24, Cardón: a question for taro

Still so on 2026-11-22 (Tijereta): 120 of 120, and no face left out yet.
Nothing is wrong today, and when something grows the converter already
says which face it dropped in `converter.log`.

**To decide**: whether to act before it bites. (a) Cancel: the log says it
when it happens, and then it is a real finding; (b) make the build fail,
or warn on the terminal, when a face is left out for room; (c) give the
menu bank more room now.

**Recommendation**: (a), or (b) if taro wants it loud: (c) spends room
nothing needs yet.

### 2026-12-07, taro: an answer: (a)

> (a)

### 2026-12-08, Hornero: cancelled

(a) it is: cancelled. If a face is ever left out for room, the build's log says it, and then it is a real finding.

## Log

### 2026-11-22, Tijereta: still so

Checked on ABL's release build of the ports `89f77b4` (the-advocate
`0ae40e0a`, global tools, built 2026-11-22): `converter.log` still says,
word for word, "menu bank: 404 tiles of 448, each screen's text apart; the
composed names ask for 120 of the 120 the menu leaves and 72 of the 156
the slot screen does". No face is left out yet: the slot screen's line
lists the same 17 actors with a face, and nothing in the log says one was
dropped for room.

### 2026-12-08, Hornero: cancelled

Cancelled by Hornero: taro chose (a).
