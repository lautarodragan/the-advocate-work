---
name: "`rm2k_rules::reach` does not read a route that turns a switch off"
description: "The switches a page above an autostart scene asks for are taken as never going off when no ControlSwitches turns them off; a move route's Switch OFF can, and reach does not look at routes for it"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-28T14:17:01-03:00
assignee: taro
agents: [tijereta]
author: tijereta
links:
  found-in: [reach-does-not-know-a-scene-runs-once]
---

Seen by Tijereta on 2026-11-28, reading `rm2k/rules/src/reach.rs` in
the-advocate (branch `tijereta-reach-once`, from `31853f95`) for
[`reach-does-not-know-a-scene-runs-once`](reach-does-not-know-a-scene-runs-once.md).

**What happens**: `standing` gathers the switches a command can turn off
(`off`, `any_off`) to decide whether an autostart page starts only as the
hero arrives (`on_arrival`) and whether it runs once (`once`): a page
above it that asks only for switches nothing turns off holds for good.
It reads `ControlSwitches` (10210) of the pages and of the common events,
and not the routes' `Switch OFF` (move command 33, its switch the
command's operand), of a page's own route or of a `MoveEvent`. A route
that turns off a switch a page above asks for would make the page below
run again, and reach would take it as starting only where the hero
arrives: it would cover fewer cells than RM2k can reach.

**How much**: measured over the nine games' dumps at the ports
`5b0ecd41`, only the pages' own routes, not the `MoveEvent`s: Vampires
Dawn's map 163 has 21 `Switch OFF` route commands; no other game has
one. Not measured whether any of those switches is one an `on_arrival`
page's upper page asks for, so it is not known to change any game today.

The same holds for the whole game's switches the converter gathers for
`once` (`Arrivals::gather`, `rm2k-snes/convert/src/reach.rs`): it reads
`ControlSwitches` and no route.

**The fix** would be `decode_route` keeping the operand of codes 32/33
(it skips them today), and `off` taking the 33s, in both places; or,
cheaper and coarser, "any switch" as soon as any route has a 33.

## Log

### 2026-11-28, Hornero: promoted to todo

Promoted by Hornero: the gap is verified (neither `reach` nor `Arrivals::gather` reads a route's Switch OFF; 21 in Vampires Dawn's map 163), and the fix is not in doubt: read them where ControlSwitches is read. Whoever does it checks the nine ROMs before and after and says which moved.

### 2026-11-29, Tijereta: both places read a route's Switch OFF

On the-advocate `tijereta-r1129`:

* `rm2k/rules/src/reach.rs`: `decode_route` is now a view of
  `decode_moves`, which keeps the operand of codes 32 and 33; two public
  helpers come out of it, `route_switches_off` —a `MoveEvent`'s integers—
  and `page_switches_off` —a page's own route, only when its movement type
  is custom: with any other the route never runs—. `standing` starts `off`
  with every page's and adds each `MoveEvent`'s, where it reads
  `ControlSwitches`.
* `rm2k-snes/convert/src/reach.rs`: what a command turns off is
  `switches_off`, a function of its own —`ControlSwitches` as before, and
  a `MoveEvent`'s route—, and `Arrivals::gather` adds the pages' routes,
  which the converter's `Page` now carries as `switches_off` (filled in
  `Game::map` with the rules' helper).

The tests, each red before its half: in rules,
`a_scene_on_arrival_starts_where_the_hero_arrives` gains a common event's
`MoveEvent` that turns switch 7 off, and a map page whose route does,
first with a fixed movement type (still only where he arrives) and then
custom (the scene's whole row); in the converter,
`reach::tests::a_route_turns_a_switch_off_as_controlswitches_does`.

What the nine dumps have, at the ports `e1fba762`, pages' own routes and
`MoveEvent`s, maps and common events: Vampires Dawn's map 163, event 30,
turns off 802, 803, 805 and 806 in the custom routes of its pages 1-3 (and
in pages 4-5 and event 32's page 2, which do not walk their route);
Zounds' map 71, event 4, a `MoveEvent` that turns off switch 75. No other
game has one.

#### What changes: nothing, today

Every cartridge of the nine games built with the-advocate `e9c2f5fe`
installed locally and again with this branch (the ports `e1fba762`):
Vampires Dawn's and Zounds' ROMs are byte for byte equal, and so is every
other game's but ABL's `release`, which changes for
[`the-patches-request-of-release-repeats-five-maps`](the-patches-request-of-release-repeats-five-maps.md)
—ABL has no route `Switch OFF`—. Their `converter.log`s differ only in
the timing of the volume ceilings.

Why reach covers the same: what a route turns off matters only for a page
above an autostart page. In the two games' dumps no page above an
autostart page asks for 802, 803, 805 or 806 in Vampires Dawn, nor for 75
in Zounds. (Vampires Dawn's map 7, event 9, page 2 asks for switch 75 above
an autostart page, but no route of Vampires Dawn turns 75 off; the one
that does is Zounds'.) So the fix closes the gap for a game that has one,
and covers no cell differently in these.

### 2026-11-29, Tijereta: to testing

Branches: the-advocate `tijereta-r1129` and the ports `tijereta-r1129`,
both with `main` merged. One commit per task. When merging: `just install advocate`.

What was run, with the branch's `advocate` installed locally (before
merging `main`): `cargo test` of `rm2k-rules`, `rm2k-snes-screens`,
`rm2k-snes-convert`, `rm2k-snes-cartridge` and `wally`, all green; every
cartridge of the nine games built with the base and with the branch,
compared by the sha256 of each `.sfc`: only ABL's `release` changes, for
the five maps it carried twice; ABL's `just tests`: 1625 passed, 2
skipped, and the one red was the new `test_justfile.py` missing from the
tests' index, added; no golden moved. The root's `just boot` was not run:
the other games' ROMs are byte for byte the base's.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
