---
name: "An automatic common event's sound effect plays only where the map carries it"
description: "The shared body of an automatic common event without pictures is compiled without a map, and its PlaySounds go into no audio package; parallel ones got theirs on 2026-10-20"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-10-20T15:32:34-03:00
agents: [cardon, Hurón]
author: mulita
assignee: taro
---

Seen by Mulita on 2026-10-20, reading the event compiler at the-advocate
`9981a638` (branch `mulita-abl-rain`), while fixing
`parallel-common-events-sound-only-where-the-map-carries-it.md`. Not
heard in a ROM: as far as it was looked.

**What happens**: an automatic common event —trigger 3— is compiled once,
as a shared body without a map (`commons::compile`), and the effects of its
`PlaySound`s are numbered but noted in no map's audio package. The ROM
plays an effect only if the package of the map it is on carries the
sample, so those effects sound only on maps whose own pages ask for the
same effect. The ones with a `ShowPicture` are copied into the maps that
can turn their switch on and compiled with them (`common_pages.rs` in the
converter), so their effects do go in; the ones without pictures do not.

**Which**, by a throwaway count over each port's `data/` (automatic, with a
`PlaySound` of their own and no `ShowPicture`): Desert Nightmare's
`Menü 1 aktiv`, `Menü 2 aktiv` and `Menü 3 aktiv` (6, 8, 10: `Beep_3`,
`Button`, `Cansel1`), and Vampires Dawn's `Blutkonzentration`, `Zuflucht`
and `Zuflucht2` (7, 32, 51: `Annihilation1`, `Annihilation2`, `Cold10`).
Not counted: the effects of the common events these call, which are shared
bodies too.

**How it could go**: what parallel ones got on 2026-10-20 —`Songs::loose`
collects a body's effects, and `commons::turned_on` says on which maps its
switch can be on—, applied to each automatic root and the bodies it calls.
What it costs in ARAM has to be measured per game, as the parallel ones'
was (Vampires Dawn's music moved there).

**How to see it**: in Desert Nightmare, open one of those menus on a map
whose pages play no `Beep_3`, and listen to its cursor; in RM2k it beeps.

## Log

### 2026-11-24, Cardón: to todo

Still so at the-advocate `8b069fc2`: the effects of shared common bodies
go into packages only for parallel ones
(`rm2k-snes/events/src/lib.rs:1284-1306`, `parallel_switches` filters
`COMMON_PARALLEL`). Towards RM2k, nothing to choose, and the way is the
one already taken for parallel ones on 2026-10-20 (`commons::turned_on`,
`Songs::loose`); the ARAM it costs is measured per game in the task, as
then. If a game's music has to move for it, that game is asked.

### 2026-12-15, hornero: Taken by Hurón

Taken by Hurón, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, Hurón: The automatic ones' effects go where their switch can be on

Branch `huron-fixes` of the-advocate, as the task proposed: what the
parallel ones got on 2026-10-20. `commons::compile` collects each body's
effects with `Songs::loose`, and for each automatic root unions its own
with those of every body it calls, transitively, into `Shared::sounds`,
`(switch, names)`; `compile_pass` asks `turned_on` for the automatic
ones' switches too and notes those names in the packages of the maps
where the switch can be on, last, as the parallel ones'.

Test: `an_automatic_common_event_gives_back_its_effects_and_its_callees`
in rm2k-snes-events (an automatic one with `Beep_3` that calls a body
with `Button`), red before the change. **Not heard in a ROM**, and no
test game case: what it costs in ARAM per game is what the ports' builds
of this branch say; none failed to fit.

### 2026-12-16, Hornero: Merged and verified

Hurón's series is merged into main: the-advocate 8562ddcd, ports 7f375839. Verified on the merged tree, with Hurón's and Cardón's series together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1775 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). At the merge, Cardón's four opcodes moved up one, to 0x62-0x65, after Mulita's OP_EQUIP_HANDS.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
