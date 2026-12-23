---
name: "The event's touch from another layer does not fire"
description: "A trigger-2 page on a layer other than the hero's fires when the hero steps onto it, but not when the event steps onto the hero, nor while he stands on it: Zounds' Kuak-Man (map 178), whose birds on the layer above chase the hero, never catches him; 44 such pages in Vampires Dawn, 1 in Desert Nightmare"
type: bug
game: zounds
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-10-14T01:35:28-03:00
author: aguara
assignee: taro
agents: [Hurón]
links:
  found-in: [abl-the-agents-on-the-road-to-paradise-do-not-come]
  relates: [zounds-kuak-man-loses-its-coins]
---

Seen by Aguará on 2026-10-14, reading the code while fixing
[`abl-the-agents-on-the-road-to-paradise-do-not-come`](abl-the-agents-on-the-road-to-paradise-do-not-come.md),
with the-advocate `a7f278e6` plus that task's branch. **Not seen in a
game**: no game's case was looked for.

**What the code does**: since that task the event's touch —trigger 2,
`Trigger_collision`— fires in three ways: like touch from the hero's
side (stopping on the cell, a bump, the action key) and when an event on
the **hero's layer** tries to step onto him and is refused —
`collide_with_hero` in `runtime/event_routes.s`, RM2k's
`Game_Event::CheckCollisonOnMoveFailure`—.

What RM2k also does and the ROM does not:

* `Game_Event::CheckEventCollision`: an event on **another** layer
  (below or above the hero) that ends a step on the hero's cell fires
  its trigger-2 page.
* `Game_Player::UpdateNextMovementAction` asks, on every frame the hero
  stands still without a page running, for the trigger-2 events on
  another layer at his own cell (`CheckEventTriggerHere({collision})`):
  the hero standing on top of one fires it again once the page ends.

**Where it would show**: trigger-2 pages with commands on another layer,
counted over each port's `data/` (the page's `layer`, 1 is the hero's):
none in ABL (64 pages, all on the hero's layer) nor in Frozen World
(92); 1 of 40 in Desert Nightmare; 44 of 152 in Vampires Dawn, 39 of
them below the hero.

## Defined

On 2026-10-16, by Carpintero.

No case seen in a game; the pages are in Vampires Dawn (44) and Desert
Nightmare (1). **Done**: RM2k's two behaviours —`CheckEventCollision`
and the per-frame check while the hero stands on one—, each with a test
page in the test game, red before. Becomes `todo` when a Vampires Dawn or
Desert Nightmare scene is seen stuck on one.

## Log

### 2026-11-17, Hornero: reviewed

Still unimplemented (`runtime/event_routes.s`: "What is not here is the
other half, CheckEventCollision"; `queue_by_action` fires only from the
hero's side). Recounted over the ports (trigger-2 pages with commands on
another layer): ABL 0, Frozen World 0, Desert Nightmare 1 (map 48, event
55), Vampires Dawn 44, Zounds 6. Zounds' map 178, Kuak-Man, is exactly
this case: four "Buddy Bird" events on the layer above walk toward the
hero and their touch page plays an animation, toggles switch 164 and
erases the bird; in RM2k a bird reaching a standing hero fires it, on the
console never. Today only one of the four survives the 120-event cap
([`zounds-kuak-man-loses-its-coins`](zounds-kuak-man-loses-its-coins.md)).
The condition to leave the wishlist —a scene seen stuck— is met: to todo.

### 2026-12-15, hornero: Taken by Hurón

Taken by Hurón, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, Hurón: collision_here, on the idle path

Branch `huron-fixes` of the-advocate, commit "The event's touch fires from
another layer, as RPG_RT's". `collision_here` (FAR4), from the idle path
of `events_tick`: every row on the hero's cell whose active page is the
event's touch on another layer, and that stands between two steps, is
queued —`CheckEventCollision` and the player's per-frame
`CheckEventTriggerHere({collision})`—; not with a page running, the hero
in a step or on a forced route. Only in a cartridge with such a page
(`COLLISION_ELSEWHERE`, from the converter): 6 bytes of bank 0 there,
none elsewhere; nothing in bank 1.

Test: the aviary, map 149, `test_touch_from_another_layer.py`: a rug below
the landing fires three times (once per page end), a bird above that flies
onto the hero once. Red with the global tools of main: both zero.

Not covered: the twins (never looked at: they do not walk), and Zounds'
Kuak-Man itself, which is not in a test.

### 2026-12-16, Hornero: Merged and verified

Hurón's series is merged into main: the-advocate 8562ddcd, ports 7f375839. Verified on the merged tree, with Hurón's and Cardón's series together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1775 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). At the merge, Cardón's four opcodes moved up one, to 0x62-0x65, after Mulita's OP_EQUIP_HANDS.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
