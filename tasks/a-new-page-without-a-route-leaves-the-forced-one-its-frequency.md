---
name: "A new page without a route of its own does not give a forced one its frequency"
description: "When an event walking a forced route gets a page that does not walk by itself, RM2k sets the page's frequency, facing lock and layer at once; the console sets only the speed and the animation"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-19T07:16:46-03:00
author: cardon
agents: [Cardón]
assignee: taro
links:
  found-in: [a-forced-route-is-lost-when-a-page-with-its-own-route-comes]
  found: [a-page-that-comes-right-after-a-route-does-not-slow-it]
  relates: [el-dorado-the-jaguar-with-its-mouth-open-is-brown-and-blue]
---

Found on 2026-12-19 with the-advocate's branch `cardon-pages`.

RM2k's `Game_Event::RefreshPage` (easyrpg-player, `game_event.cpp`) calls
`SetMoveFrequency(page->move_frequency)`, `SetLayer` and `SetAnimationType`,
which sets the facing lock, whatever the page's movement type and with a forced
route walking too. The console does it since that day for a page **with** a
route of its own, `page_into_slot` in `runtime/event_pages.s`. For one without,
`apply_pages` goes through `remove_page_from_slot`, and the slot keeps the
forced route's frequency (+16), and the old page's lock (bit 3 of +18) and layer
(+31).

**Reproduced**, the frequency: on the test game's detour, map 530, with
Strayer's second page stationary at frequency 5 and the rest as it is. Sent six
cells at 8, it takes 16 ticks a cell before switch 2800 and 16 after it; RM2k's
`GetMaxStopCountForStep(5)` adds 16 to each. The lock and the layer are only
read in the code.

Who waits with `ProceedWithMovement` would wait longer. Which port's scene does
this is not measured.

## Log

### 2026-12-19, Cardón: opened as a draft

Reproduced or read as told above; not fixed.

### 2026-12-19, hornero: Promoted, and queued

Promoted by Hornero: reproduced, or seen in a port, with its lines named and
RM2k's rule read in EasyRPG's source. It waits for the merge it was found in.

### 2026-12-19, Cardón: A page that does not walk lends the route its frequency, lock and layer

In the-advocate's branch `cardon-last`. `page_stands`, in `FAR4`, does for a
page without a route what `page_into_slot` did for one with: the frequency, the
facing lock and the layer go to the slot when the page comes. The lock and the
layer were wrong as the code read: they also stayed for every route after. A
page that locks the facing turns its event to its own direction, in the middle
of a step too, as `RefreshPage` does. The refresh skipped events whose pages
differ only in those, so mapdata marks them with the same bit 6 as the ones at
another speed.

**Found on the way, and fixed here**: a route a *parallel* page sends on the tick
it turns its event's page on starts in that same frame, and the refresh of the
next one came over its first commands. The speed has been lost so since this
morning's `page_applied`, and the lock would have been now. `map_events`
refreshes right after the parallels when one of them sent a route
(`parallel_sent`).

**Cases**: the test game's milestone, map 550, six tests, red on both cores with
the tools of before. The same map in RPG_RT under Wine does what they ask.

**Scenes**, with the ROM of before and of after, found by reading the ports'
`data/`:

* El Dorado 6, the jaguar: its page has the facing locked and the next routes
  drew other rows of its CharSet, something red where the jaguar is. It
  changes, and is drawn whole.
* The Way 7, the beast that jumps at the party: at speed 4, as its route asks
  after its page's 3; it went at 3.
* El Dorado 5, the jellyfish, and 12, the disc; Vampires Dawn 58, the head:
  the slot changes, and the pictures do not.

Captures in `/shared/captures/2026-12-19-pages-under-a-route/`. A page that comes
right *after* a route on the same tick is another matter:
`a-page-that-comes-right-after-a-route-does-not-slow-it`.

### 2026-12-19, Cardón: Verified, to testing

The three together, with main merged (`25836249`): `just lint`, `just test`, the
test game (2327 passed), `just rust-test` (1574), the thirteen builds, `just
boot` (314) and ABL's suite (660). No golden changed. When merging, `just install
advocate`: mapdata changes too.

### 2026-12-19, hornero: Merged

the-advocate `b68de748`, with the whole verification green on the merged tree: the
thirteen builds, boot 314, A Blurred Line 660, the test game 2,327.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
