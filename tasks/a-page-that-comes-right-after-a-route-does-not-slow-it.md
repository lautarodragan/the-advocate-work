---
name: "A page that comes right after a route, on the same tick, does not give it its frequency"
description: "When a page sends an event on a route and on the same tick turns on the switch of its next page, RM2k walks the route at that page's frequency; the console keeps the route's"
type: bug
status: doing
author: cardon
agents: [Cardón]
assignee: cardon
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
