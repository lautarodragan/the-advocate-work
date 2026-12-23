---
name: "screen-letters-name catches the message's arrow on bsnes"
description: "The test game's test_a_name_in_a_box_and_the_items_screen fails on bsnes now and then: the capture has the message window's 'more' arrow, which the golden does not"
type: test
status: todo
status-changed: 2026-12-16T11:20:07-03:00
created: 2026-12-16T11:19:32-03:00
author: tijereta
agents: [Tijereta]
links:
  found-in: [the-battle-s-item-list-leaves-out-what-it-cannot-use]
  duplicated-by: [the-name-box-and-items-screen-test-is-flaky-in-bsnes]
---

Seen by Tijereta on 2026-12-16, running the battle series' targeted tests
on `tijereta-fixes`. `test_screen_letters.py::test_a_name_in_a_box_and_the_items_screen[bsnes]`
failed once in a run of 513 ("'screen-letters-name' on bsnes differs from
its golden in 28 of 57344 pixels"), and alone it failed 2 runs of 3. The 28
pixels are the message window's arrow under "Zoë Peña is here.": the
capture has it, the golden not. snes9x never failed.

With the runtime of the-advocate's local main `d037a8b3` swapped in (the
rest the branch's: its converter and its test game data), it failed 1 run
of 6: the series' runtime is not what makes it happen, though it may make
it more frequent. A difference between the cores, so likely something read
before it is written (AGENTS.md: bsnes starts WRAM with garbage), or the
capture landing on the arrow's blink by timing. Not bisected further.

## Log

### 2026-12-16, Hornero: Promoted to todo

Reproduced: it failed in two full test-game runs of 2026-12-16 (Cardón's and Hornero's merge chain) and in Tijereta's, and passes alone. A flaky test is fixed without asking.
