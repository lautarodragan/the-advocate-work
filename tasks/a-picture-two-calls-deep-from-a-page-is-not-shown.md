---
name: "A picture shown two calls deep from a page is not shown"
description: "A page that calls a common event that calls another one, only called: the second one's pictures are not shown, big or small, though its body runs; Sunset, The Way and Vampires Dawn have common events that could be hit"
type: bug
status: doing
author: cardon
agents: [cardon, Calandria]
assignee: calandria
links:
  found-in: [common-events-that-never-run-carry-their-big-pictures]
---

Found by Cardón on 2026-12-18, with the-advocate's branch `cardon-bigs`
(`f5e218fb`), and there before it.

A page that calls a common event that shows pictures pastes its body,
because with the map's pictures it compiles to something else than the
cartridge's shared one: `shares` in `rm2k-snes/events/src/compile.rs`. But
if the pictures are one call further —the page calls A, which shows
nothing, and A calls B, which shows them—, `shares` compiles A with its
calls as `OP_CALL`s, the same with the map and without it, so the page calls
the shared A, which calls the shared B. B is compiled without a map, and the
cartridge's common table has only the pictures of the automatic and parallel
common events: B runs, waits and all, and shows nothing.

**Seen** with the test game's case `notices`: its common event 503 calls
502, a big picture, and 504, a small one. With both automatic, as they are,
they are shown. With `"trigger": "call"` and no switch instead, in
`test-game/src/db/commonevents.json`, the big one never comes up, on both
cores:

    just test-game tests/test_big_pictures.py -k only_called

The small one was not reached by that run; by the code it is the same.

**Which ports could have it**: common events with a `ShowPicture`, two calls
or more from a page that is not parallel, and whose body loses one in
`degradations.json`. It is a bound, since a body can lose a picture for
another reason, and nobody looked at them being played: Sunset Over Imdahl's
1; The Way's 22, 28, 77, 79, 83, 85, 87, 88, 96, 105 and 206, most of its
battle's; Vampires Dawn's 3, 26, 27, 28, 43 and 44. None in the other ten.

## Log

### 2026-12-19, hornero: Promoted to todo

Promoted by Hornero: reproduced on both cores, the line that decides it is
named, and showing the picture is what RM2k does.
