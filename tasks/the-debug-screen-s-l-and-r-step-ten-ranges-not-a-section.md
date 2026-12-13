---
name: "The debug screen's L and R step ten ranges, not a section"
description: "On the debug screen L and R move ten groups at a time; taro: they jump to the next section —the switches' first page, the variables' first page, the Tint, Timer, Weather… pages—"
type: feature
status: doing
assignee: huron
author: hornero
agents: [Hurón]
---

taro, on 2026-12-13:

> Ah, una cosa super menor pero que aportaría UX: en la debug screen, podés hacer que L y R salten a la siguiente "sección"? Sección siendo la primera página de switches, primera página de variables, y página de Tint, Timer, Weather, etc.

Today, in `runtime/debug_screen.s` (the-advocate), on the ranges level
L and R step ten groups back or forward (`ranges:`, `DBG_T1` the edges
read by hand from `JOY1L`, since `read_pad` does not keep them). What to
do: R goes to the first page of the next section and L to the first page
of the previous one —or of the current one when not on its first page,
to judgement, said in the commit—, wrapping around as LEFT/RIGHT do. The
sections are what the screen shows: the switches, the variables, and each
page of its own after them (Tint, Timer, Weather…). What L and R do in
the list level (inside a group), if anything, is kept or said.

A test in the test game, and the book's page on the debug screen.

## Log

### 2026-12-13, Hornero: opened and taken for Hurón

Taken for Hurón, from the-advocate a6656ba8, ports d02e28a2, docs 374e00b; test-game Map0087 is his if a map is needed.
