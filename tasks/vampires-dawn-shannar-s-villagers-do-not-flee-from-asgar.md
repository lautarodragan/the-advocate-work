---
name: "Vampires Dawn: Shannar's villagers do not flee from Asgar"
description: "Once Asgar is found out, the villagers should run from him —pages like EV0063's second, 'Move away from hero' at frequency 8— and they stand still"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-08T19:08:24-03:00
created: 2026-12-07T18:00:57-03:00
author: taro
assignee: taro
agents: [Mulita]
links:
  found: [vampires-dawn-shannar-hinrichtung-s-villagers-wait-for-a-sprite-slot]
---

taro, on 2026-12-07, in the chat:

> los personajes del pueblo, creo, deberían estar intentando escapar de
> Asgar, pero no se mueven. Eventos como el EV0063, en su segunda página,
> tienen "Move away from hero" con frequency 8. puede que nunca hayamos
> implementado ese feature, y puede que ya tenga tarea.

Movement types 1 to 5 were done in
[`events-that-walk-by-a-movement-type-stand-still`](events-that-walk-by-a-movement-type-stand-still.md),
so this is something else: which map —EV0063 of map 15 has no graphic at
(27, 0); taro may mean Shannar Hinrichtung (57) or another—, frequency 8,
the page's condition, or the event not being loaded. No capture.

## Log

### 2026-12-07, Hornero: opened

From taro's reports of 2026-12-07, played on the build of the-advocate
`b1db0d13` and the ports `9e3e9a93` up to the execution in Shannar.

### 2026-12-07, Hornero: taken

At taro's word on 2026-12-07: the functional ones first, what it takes to
go on in the game. From the-advocate `b1db0d13` and the ports `c84211b8`.

### 2026-12-07, Mulita: which map, and the suspect

From the-advocate `b1db0d13` and the ports `c84211b8`, branches
`mulita-flee` in both.

**The map is 57, Shannar Hinrichtung**, not 15: its EV0063 is a villager
at (19,28) whose page 2, on switch 56, is "Move away from hero" at
frequency 8 —and an action page: Asgar bites them one by one, variable 12
counts to ten—. Nine like it on 57: EV0038, 63, 78, 79, 80, 102, 117, 118
and 120, all page 2 on switch 56. Neither 15 nor 150 has a page that flees.

**The suspect, from reading**: map 57 has 31 events that walk by a type
—18 `Vampire1` random at frequency 8 and four animals, all with lower ids
than the villagers—, and `walk_may_take` (`runtime/walk_by_type.s`,
8c4bc9fa, Hurón's walkers) gives a walker a route slot only while four of
the twelve stay free: the first eight walkers in the map's order take the
eight, at the load, far from the square, and the villagers' page 2 finds
none when switch 56 turns it on. Measured over the dumps: 15 VD maps have
more than eight walkers (up to 55, Limm, 141), 218 walker events past the
eighth —9 of them pages that flee at frequency 8—; ABL's 285 (not in
`release`) 19, The Book of Three's 52 one, Zounds' 109 four.

### 2026-12-07, Mulita: the cause, confirmed, and the fix

**Confirmed in the ROM** (VD `release` with main's tools, switch 56 on, the
hero at (22,29) beside the scaffold, 600 frames): the eight walkers' slots
belong to events 5, 6 and 10 to 15 by the ROM's index —vampires out of
sight—, and none of the nine villagers moves. **Born with the walkers
themselves**, 8c4bc9fa (2026-10-14): `walk_may_take` and its reserve of
four were there from the start, and the divergence page already said "the
rest stand at their cell". Not frequency 8, not the page's condition, not
the window of events —map 57's 122 events are trimmed to 104 rows, the
villagers among them—.

**The fix** (the-advocate `mulita-flee`): while the walkers' share is
full, `walk_rotate` (`runtime/walk_by_type.s`, in `FAR4`: VD's `FAR` has
119 bytes left) looks at four events a frame, in turns; one whose page walks
by a type, with no slot and in sight —`in_sight`, the two-cell margin— is
handed a slot by `walk_handover` (bank 0): first one whose route ended
—`route_busy`'s test, below the cap: a bitten villager's dead page—, and if
none, that of a walker out of sight standing between two steps, which
stays where it is until it comes back into sight. `reclaim_slot` split into
itself and `release_slot`, and `apply_pages`' fresh slot into `take_slot`,
so both are shared. With it, the same 600 frames: all nine flee —eight at
once, the ninth when another ran out of sight—.

**The measured limit**: eight walkers in sight at once. A screen with its
margin holds up to 14 walkers' starting cells on VD's 15, Shannar (15: 13),
Limm (141: 14), 57 (13), 150 (12), 164 (13), 357 (14), 239 and 279 (9);
The Book of Three's pasture (52) 9. The bank 0 RAM for more slots is not
there: VD's BSS has 30 bytes left.

### 2026-12-07, Mulita: tests, frames, captures and a draft

#### Tests

* the-advocate, test game: **the flight**, map 72 (the next free one,
  taken without being handed out: Hornero, check it against the other
  branches), from the guide's "Flight": ten wanderers at random far east,
  first in the map's order, and three that flee at frequency 8 by the west
  end where the hero lands. `tests/test_flight.py`, both cores: the three
  get farther from the hero in 300 ticks; walked east along the bottom
  row, eight of the ten wanderers walk —the slots come back—. Red on both
  cores before the fix (the three at (7,5), (9,7), (7,9)), green after.
* ports, `tests/test_walkers.py::test_shannar_s_villagers_flee_from_asgar`:
  map 57, switch 56, the hero at (22,29); eight of the nine get farther in
  600 frames. Red with main's tools (none moved), green with the branch.

When each villager takes its first step, with the fix: frames 8, 16, 29,
57, 61, 69, 71, 125 and 292 —they start packed on the scaffold, a refused
step tries again, and the ninth waits for a slot—.

#### Frames

`just profile vampires-dawn` (Mesen2, 300 ticks), main's tools against the
branch:

| where | frames per tick | ticks over a frame | `walk_rotate` |
|---|---|---|---|
| 15 at (17,10) | 1.013 → 1.000 | 4 → 0 | 0.017 |
| 57 at (22,29), switch 56 | 1.100 → 1.037 | 29 → 10 | 0.018 |
| 150 at (17,10) | 1.013 → 1.003 | 4 → 1 | 0.014 |

`move_events` went down (0.264 → 0.188 on 15): not studied why. Space on
VD's `release`: bank 0 2,215 → 2,182 B, bank 1 (`FAR`) 123 → 119 B,
far RAM 650 → 647 B; the scan itself is in `FAR4` ($FF).

#### Captures

`/shared/captures/2026-12-07-vd-villagers-flee/`: map 57 on arrival and
40, 80 and 160 frames later, before and after, with `sheet.png`.

#### What no test covers

A walker that gives its slot while a forced `MoveEvent` route waits for
one; a handover on a map that loops (`in_sight` folds the seam, not
exercised); the finished-route branch of the handover (a bitten
villager's slot) is only reached by VD's map 57 when Asgar bites one, not
by either test.

#### A draft

Five of the nine villagers start on the scaffold right above Asgar and
are not drawn until others leave the screen, before and after this fix:
the converter says map 57's cache of sprite slots has 9 and up to 25
events start on screen at once.
[`vampires-dawn-shannar-hinrichtung-s-villagers-wait-for-a-sprite-slot`](vampires-dawn-shannar-hinrichtung-s-villagers-wait-for-a-sprite-slot.md),
and a line in the book's Known issues of Vampires Dawn.

### 2026-12-07, Mulita: verified, and to merge

Main had not moved in any of the four repos when handing back: the
branches are main plus these commits.

* the-advocate `mulita-flee`: `acd50a33` the fix (runtime only),
  `b7f2a8e5` the test game's flight (map 72, `test_flight.py`).
* the ports `mulita-flee`: `c914113b` the VD test, `f532165d` the one
  golden that moved —`vampires-dawn-hero-on-shannar-s-road`, two
  butterflies (EV0008, EV0012, random at frequency 8) in sight that now
  walk; looked at side by side, in the captures folder—.
* the book `mulita-flee`: `d647011` the divergence, the fixed tables'
  entry and `internals/events.md`; `d5d3d66` VD's known issue for the
  draft.

Run with the branch's tools (`just install-local .local-tools advocate`
in the-advocate's worktree): `just test` 31 passed; `SOUNDFONT=FluidR3_GM
just lint` green on every cartridge; `just test-game` 1592 passed, 52
skipped, 1 xfailed; the ports' `just build` and `just boot` —one red, the
road golden above, then green on both cores with the new golden—; ABL's
`just tests` 664 passed, 2 skipped. No crate touched, so no `crate-test`.
`test_msu_versions`' flaky did not show.

To install after merging: nothing —no Rust changed, and the global
`advocate` assembles the runtime of `~/the-advocate`, which the merge
brings—.

### 2026-12-07, Hornero: merged, verified and delivered

Merged in the-advocate 9e3ccbec, the ports 03245a17 and the book 45f76eb. Verified on the merged tree: just test, just lint with FluidR3, just test-game, the ports' just build and just boot, and ABL's just tests, all green. Delivered to /shared/builds/vampires-dawn/.

### 2026-12-08, Hornero: done, taro's

taro, on 2026-12-08, after playing the build in Mesen:

> podemos cerrar todas estas :D acabo de probar el juego en Mesen. está andando mucho mejor
