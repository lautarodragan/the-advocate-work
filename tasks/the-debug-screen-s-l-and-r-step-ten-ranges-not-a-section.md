---
name: "The debug screen's L and R step ten ranges, not a section"
description: "On the debug screen's ranges L and R do nothing; taro: they jump to the next section —the switches' first page, the variables' first page, the Tint, Timer, Weather… pages—"
type: feature
status: doing
assignee: huron
author: hornero
agents: [Hurón]
---

taro, on 2026-12-13:

> Ah, una cosa super menor pero que aportaría UX: en la debug screen, podés hacer que L y R salten a la siguiente "sección"? Sección siendo la primera página de switches, primera página de variables, y página de Tint, Timer, Weather, etc.

Today, in `runtime/debug_screen.s` (the-advocate), L and R do nothing
on the ranges: they only change a variable by ten in the list (the
header's "What it does not do like RPG_RT"; Hornero first told taro they
stepped ten ranges, wrongly). What to do: on the ranges, R goes to the
first page of the next section and L to the first page of the previous
one —or of the current one when not on its first page, to judgement, said
in the commit—, wrapping around as LEFT/RIGHT do. The sections are what
the screen shows: the switches, the variables, and each page of its own
after them (Tint, Timer, Weather…). L and R on a variable in the list
keep changing it by ten.

A test in the test game, and the book's page on the debug screen.

## Log

### 2026-12-13, Hornero: opened and taken for Hurón

Taken for Hurón, from the-advocate a6656ba8, ports d02e28a2, docs 374e00b; test-game Map0087 is his if a map is needed.
