---
name: "A page that comes right after a route, on the same tick, does not give it its frequency"
description: "When a page sends an event on a route and on the same tick turns on the switch of its next page, RM2k walks the route at that page's frequency; the console keeps the route's"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-19T08:47:42-03:00
author: cardon
agents: [Cardón]
assignee: taro
links:
  found-in: [a-new-page-without-a-route-leaves-the-forced-one-its-frequency]
---

Found on 2026-12-19 with the-advocate's branch `cardon-last`.

RM2k refreshes before each command, so the order of the two counts: with the
switch first, the route goes at its own frequency; with the route first, the
page that comes after sets its own, `SetMoveFrequency` in
`Game_Event::RefreshPage`. The console refreshes at the start of the next frame
and sees both the same: a route that has given no command yet is taken for one
sent after the page (`same_tick` in `page_into_slot`, and `page_stands`, both in
`runtime/event_pages.s`).

**Reproduced**: the test game's milestone, map 550, without the `Wait` between
the Order's `MoveEvent`s and its switch 2820. Dawdler, whose new page is at
frequency 5, takes 16 ticks a cell on the console, and 32 in RM2k. In RPG_RT,
under Wine, he stays behind the two who set off with him:

![RPG_RT](images/a-page-that-comes-right-after-a-route-does-not-slow-it/rpg-rt.png)

**In the ports** it is the usual way to open a door, Vampires Dawn's: the route
that turns it and right after it the switch of a page that draws nothing. There
nothing is seen of it. Pages that are drawn and are sent so, by reading:
Dooms 2's maps 24, 75 and 79, Sunset over Imdahl's 3, 8, 46, 48 and 60, ABL's
114, Ib's 27, Desert Nightmare's 136, with routes of one or two commands; and
The Way's 47, of eight. None was played.

A way to do it: on sending the route, with a refresh owed, note which page the
event has then —only its own pages are looked at, as `own_page_gone` does—, and
on the refresh leave the route its frequency only if that is the page it finds.

## Log

### 2026-12-19, Cardón: opened as a draft

Reproduced on the console and seen in RPG_RT; not fixed.

### 2026-12-19, hornero: Promoted to todo

Promoted by Hornero: seen in RPG_RT itself, and the way to do it is named.

### 2026-12-19, Cardón: The sending notes the page, and the refresh compares it

In the-advocate's branch `cardon-jaguar`. `page_when_sent`, from `route_for_event`,
notes the page the event has as the route is sent, the one that meets its
conditions by then if a refresh is owed; and `sent_after_page`, in the refresh,
leaves the route its frequency only if that is the page that comes. A slot just
taken had looked for its page already; one that had a slot looks at its event's
pages, and only with a refresh owed.

It also covers a route that waits for a step to end, whose page comes ticks later.

**The case**: the test game's tollgate, map 571, four people sent twice, with new
slots and with the ones they had; red on both cores with the tools of before, 16
ticks a cell where RM2k takes 32.

### 2026-12-19, Cardón: Verified, to testing

**Played**: Vampires Dawn's map 141, the old man who hurries off, stops between
one cell and the next as his page says.

![Every 16 or 32 ticks, before and after](images/a-page-that-comes-right-after-a-route-does-not-slow-it/vampires-dawn-141-before-and-after.png)

**Its doors**, the one that turns and teleports, map 15, and the one that turns and
leaves a blank page with its switch, map 4: 260 ticks each, the same pictures and
the same frames as before.

The two tasks together, with main merged, in the-advocate's `44a41339`: `just lint`,
`just test`, the test game (2346 passed), `just rust-test` (1580), the thirteen
builds, `just boot` (326) and A Blurred Line's suite (660). No golden changed. The
other ports' scenes named above were not played. When merging, `just install
advocate`.

Captures in `/shared/captures/2026-12-19-a-page-right-after-a-route/`.

### 2026-12-19, hornero: Merged

the-advocate `4fd90771`, ports `9fba8733`, with the whole verification
green on the merged tree: boot 326, A Blurred Line 660, the test game 26
2346.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
