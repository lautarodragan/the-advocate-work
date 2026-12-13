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

### 2026-12-13, Hurón: what L and R did, and what they do now

In the ranges, at a6656ba8, L and R did nothing: `DBG_T1` (their edges, by hand from `JOY1L`) is read only in the list, where they change a variable by ten. So the task's title is what taro remembered, not the code; the list keeps its ten.

Now, in the ranges, R goes to the first section start past the page and L to the last one before it, round; the starts are 0 (switches), `DBG_SWITCH_PAGES` (variables) and `DBG_PAGES` (the state's single page, where Tint, Timer, Weather… are its rows). So L off a section's first page goes back to it, and from there to the previous section: the judgement call, chosen because it is the same rule as R mirrored. Either puts the cursor on the first range. It goes through `DBG_FLIP`, as left and right do, so it waits for the text the same way.

Test: `test_l_and_r_jump_to_a_section_s_first_page` in the test game, against RAM (page and range), no golden.
