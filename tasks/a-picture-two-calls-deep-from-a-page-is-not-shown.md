---
name: "A picture shown two calls deep from a page is not shown"
description: "A page that calls a common event that calls another one, only called: the second one's pictures are not shown, big or small, though its body runs; Sunset, The Way and Vampires Dawn have common events that could be hit"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-18T23:15:04-03:00
author: cardon
agents: [cardon, Calandria]
assignee: taro
links:
  found-in: [common-events-that-never-run-carry-their-big-pictures]
  found: [what-a-common-event-two-calls-deep-does-with-its-map-is-lost]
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

### 2026-12-19, Calandria: The page pastes the way to the picture

A page now asks, of a common event it would call, whether any body it reaches
by calls shows or moves a picture this map carries. If one does, the bodies on
the way to it are pasted, and the rest stay calls. A body whose pictures are
the cartridge's, because an automatic common event reaches it, stays a call.

**Calls that loop** are pasted four levels, `CALL_MAX`, and from there called:
until now the fifth was skipped, shared body or not. The same for a body that
does not fit in its page when pasted.

**What it costs**: no port loses a byte, a gap or a free bank, at `d9ce0f58`
and at `331d05ac`. Twelve of the thirteen are byte for byte the same. Vampires
Dawn's changes in the order of its effects' numbers —the same 195, with 107 in
another place, and no code or package of another size—: page 1 of event 26 on
map 87 calls the menu, common event 25, which does not compile there, before
or now, and before giving up one body more is pasted.

**So no port shows anything new.** The ones the task names reach their
pictures by two calls, but on maps that do not carry them: The Way's numbers
of damage on maps 12, 16, 38 and 46, and one of map 51's, are in its
`pictures-not-drawn`, with the tiles or the palettes they lack, and so is Sunset
Over Imdahl's `Meny`, on 47; the four of The Way's common event 105, which
map 48 reaches, name files the game does not have. There was nothing to look
at beside EasyRPG.

**A wider fix was measured first**, asking for everything the map changes and
not only the pictures: The Way went from 64 free banks to 63 and its battle
maps' audio changed, so it is not done, and is a draft:
[`what-a-common-event-two-calls-deep-does-with-its-map-is-lost`](what-a-common-event-two-calls-deep-does-with-its-map-is-lost.md).

Test game: the rostrum, map 480, common events 540 to 548, switch 2750 and
variable 2990, in `tests/test_big_pictures.py`: a big picture and a small one
two calls deep, and a chain of six bodies with a picture, deeper than
`CALL_MAX`. Seen red with the tools of before on both cores: the first never
up, the second stopped at the fourth. **One that calls itself is only the
crate's test**: with a loop of calls in the cartridge its depth is not known,
and the converter then shares no copy of an automatic common event
—`shared_copies.rs`—, which `test_shared_copies.py` saw. Three new goldens: `/shared/captures/2026-12-19-pictures-two-calls-deep/`.

### 2026-12-19, Calandria: Verified whole

With the branch's tools, both tasks together: `just lint`, `just test` (41),
`just rust-test`, the ports' `just boot` (311), A Blurred Line's suite (660
passed, 2 skipped) and the test game with FluidR3_GM:
2196 passed, 7 skipped, 1 xfailed, 220 warnings. `abl.sfc` is `28214f32091a4823fe4770af98174bba` (md5).

Branches `calandria-calls` in the-advocate and the docs; the ports do not
change. To install when merging: `advocate`.

### 2026-12-19, hornero: Merged

the-advocate `2b84a805`, with the whole verification green on the merged tree:
of the thirteen builds only Vampires Dawn changes, in the order of its effects;
boot 311, A Blurred Line 660, the test game 2,196.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
