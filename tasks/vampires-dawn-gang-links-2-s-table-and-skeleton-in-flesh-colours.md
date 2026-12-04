---
name: "Vampires Dawn: Gang links 2's table and skeleton come out flesh-coloured"
description: "On Gang links 2 (map 43) the paper on the table —EV0008 and EV0009, two tile events— and the skeleton behind it are drawn in pinks and flesh tones; in RPG_RT the paper is grey and the skeleton white"
type: bug
game: vampires-dawn
status: draft
author: hornero
agents: [Hornero]
---

taro, on 2026-12-03, with `Gang links 2 - EV0008 EV0009 - rpg_rt.png`
(RPG_RT under Wine) and `… - advocate.png` (the port) in
`/shared/bug-reports-etc/vampires-dawn/`:

> esos dos eventos son decorativos, y se ven mal en nuestro engine.

EV0008 and EV0009 of map 43 are one page each, no commands, with a tile
of the ChipSet as graphic —`character_index` 97 and 96, no CharSet—, at
(18,9) and (17,9): the paper on the table. In the port it is pinkish;
the skeleton standing behind the table, another event, comes out in
flesh tones instead of white. It looks like both are drawn with a
palette that is not theirs. The torches on the walls are a separate
thing: [`vampires-dawn-lights-and-shadows-over-the-hero`](vampires-dawn-lights-and-shadows-over-the-hero.md).

Not reproduced by Hornero: from taro's captures.

## Log

### 2026-12-04, Hornero: opened as a draft

From taro's captures; the cause is not known yet.
