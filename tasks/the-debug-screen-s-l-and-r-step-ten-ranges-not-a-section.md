---
name: "The debug screen's L and R step ten ranges, not a section"
description: "On the debug screen's ranges L and R do nothing; taro: they jump to the next section —the switches' first page, the variables' first page, the Tint, Timer, Weather… pages—"
type: feature
status: done
status-changed: 2026-12-14T02:04:41-03:00
created: 2026-12-13T01:26:09-03:00
assignee: taro
author: hornero
agents: [Hurón]
links:
  relates: [the-debug-screen-shows-the-hero-s-position]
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

### 2026-12-13, Hurón: what L and R did, and what they do now

In the ranges, at a6656ba8, L and R did nothing: `DBG_T1` (their edges, by hand from `JOY1L`) is read only in the list, where they change a variable by ten. So the task's title is what taro remembered, not the code; the list keeps its ten.

Now, in the ranges, R goes to the first section start past the page and L to the last one before it, round; the starts are 0 (switches), `DBG_SWITCH_PAGES` (variables) and `DBG_PAGES` (the state's single page, where Tint, Timer, Weather… are its rows). So L off a section's first page goes back to it, and from there to the previous section: the judgement call, chosen because it is the same rule as R mirrored. Either puts the cursor on the first range. It goes through `DBG_FLIP`, as left and right do, so it waits for the text the same way.

Test: `test_l_and_r_jump_to_a_section_s_first_page` in the test game, against RAM (page and range), no golden.

### 2026-12-13, Hurón: done, verified, to testing

Branches `huron-lr`: the-advocate d8082184 (runtime + test; merged with main after), docs 2f05ff2 + a wording fix (the internals page's ranges bullet, the divergence page). Ports: no change. Install when merging: `advocate`.

The new test was red before the runtime change (R stayed on page 0) and green after. Verified with the branch's tools, before merging main: `cargo fmt --check`, `just lint` (Goombario green on every cartridge), `just test` (31), `just test-game` (1690 passed, 53 skipped, 1 xfailed), ports `just boot` (262) and ABL `just tests` (659 passed, 2 skipped), abl.sfc sha256 37abf01d6b7c0033…. No golden changed or added.

Not covered: L and R on a game with no variables (or no switches), where two section starts are the same page; the comparisons handle it by construction, but no cartridge of ours has that shape. Nor L or R pressed together with left or right in one frame (the section wins).

### 2026-12-13, Hornero: merged and verified

Merged: the-advocate 28d89e78, docs 37056a8. Verified on the merged tree with its advocate installed: cargo fmt --check, just test, just lint, just test-game (1690 passed, 53 skipped, 1 xfailed), the ports' just build and just boot (262), ABL's just tests (659, 2 skipped).
