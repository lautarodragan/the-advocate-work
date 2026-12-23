---
name: "Vampires Dawn's transformations don't compile"
description: "The wolf and bat transformations (parallel common events 10, 11 and 18) stop at their ChangeSpriteAssociation: the CharSet is past the eight graphics every map reserves"
type: bug
status: done
status-changed: 2026-12-08T19:08:24-03:00
created: 2026-10-12T17:20:23-03:00
author: aguara
assignee: taro
agents: [Hurón]
links:
  relates: [vampires-dawn-summons-dont-compile, changemaptileset-is-not-done]
---

Seen by Aguará on 2026-10-12, with the-advocate `6ed7c4a0` and the ports
`0e1d9ba` (`parallel-common-events-dont-run.md`), in Vampires Dawn.

**What is seen**: since the ROM runs parallel common events, 22 of the
game's 35 do; `Wolfsverwandlung` (10), `Fledermausverwandlun` (11) and
`Wolfsverwandlung Asg` (18) are not among them —the converter's report
lists them under "do not compile"—, so turning into a wolf or a bat does
nothing.

**Where they stop**: at their `ChangeSpriteAssociation` —`rs3monst` 3 for
the wolves, `F04` 1 for the bat—. A body without a map can only name a
graphic that has a reserved slot in every map's table (`associations` in
the event compiler), and that table holds eight (`ROUTE_GFX_MAX`): the
game's map pages already name eleven pairs, and `rs3monst` 3 is not among
them. The `Loop`s these bodies have compile since `f0fd7e18`.

**How to see it**: `just cartridges release` in `vampires-dawn/`, and the
line "parallel common events" of `build/release/converter.log`.

## Defined

**2026-10-16, Hurón**, checked against the-advocate `f4709d0b` and the ports `66ed09c`.
Turning into a wolf or a bat is one of the game's mechanics, so todo.
**Done** is common events 10, 11 and 18 out of the "do not compile" line,
and a test game case where a `ChangeSpriteAssociation` from a common event,
to a graphic no map page names, shows it. Two ways are open and the agent
picks and measures: a bigger table (`ROUTE_GFX_MAX` is 8, two bytes a
graphic in bank 0, whose BSS is tight), or the graphics the common events
name reserved first in every map's table and the map's own after them. The
bat walking over water also needs `ChangeMapTileset`, which is
[`changemaptileset-is-not-done`](changemaptileset-is-not-done.md) and not
this. First step: count the distinct (CharSet, index) pairs the common
events and each map of the game name.

## Comments

### 2026-12-07, taro: the wolf: in, but not out

Said in the chat on 2026-12-07, on the build of the-advocate `b1db0d13`;
copied here by Hornero:

> respecto al modo lobo: tenemos una tarea sobre que las transformaciones
> no andan. sin embargo, aparentemente pude transformarme en lobo usando
> el skill `Nature of the Wolf` — no pasa nada visualmente, no hay
> indicador alguno de que el skill se haya ejecutado, pero el juego me
> permite matar a las personas, y luego me dice que no puedo cargar agua
> en la forma de lobo, así que el switch `0043: Asgarwolf` debe estar en
> `ON`.
>
> Lo que no pude hacer es des-transformarme, para llevar el balde de
> agua. Probé todos los skills que tengo. No sé si es algo que no entiendo
> del juego, o un bug, o una implementación que nos falta.
>
> es hora de encarar esas tareas, y lo que haga falta para poder avanzar
> en el juego.

![Can't carry in wolf form](images/vampires-dawn-transformations-dont-compile/cant-carry-wolf-form.png)

### 2026-12-07, Hornero: the way back works

Done by Hurón, and merged in the-advocate 1fab3fdc. The parallel common event that transforms Asgar did not compile, so switch 43 stayed on with nothing to turn it off. Now Retransform turns him back, and so does the wolf's time running out. It is in the build in /shared/builds/vampires-dawn/; the task is in testing.

## Log

### 2026-10-16, Mulita: a note

**Mulita, 2026-10-16**: once the bat compiles, it will still walk with the
ground's passability: the maps' parallel pages that open every cell for it
swap the ChipSet with `ChangeMapTileset`, which is dropped since that day.
See `changemaptileset-is-not-done.md`.

### 2026-10-19, Carpintero: the table is no longer eight

**Carpintero, 2026-10-19**: the table is no longer eight. Since
`carpintero-cursor-graphic` (the-advocate) `ROUTE_GFX_MAX` is the
compiler's cap, 255, and the console's table is sized by the cartridge's
map that asks for most, in far RAM; and a common event's body can number a
route's graphic (command 34) at the same index in every map that may run
it (`landings.rs`). Common events 10, 11 and 18 still do not compile:
their `ChangeSpriteAssociation`s name graphics `indices::associations`
does not gather —it walks the maps' pages, not the common events—, and a
parallel common event gets no landings. Measured on Vampires Dawn's
release with that branch: "parallel common events: 23 run, 12 do not
compile [1, 2, 5, 6, 8, 9, 10, 11, 18, 30, 48, 49]", the same as main.

### 2026-12-07, Hornero: taken

At taro's word on 2026-12-07: the functional ones first, what it takes to
go on in the game. From the-advocate `b1db0d13` and the ports `c84211b8`.

### 2026-12-07, Hurón: how the original turns back, and what was missing

From the-advocate `b1db0d13` and the ports `c84211b8`, reading
`vampires-dawn/data/` (common events 10, 11, 12, 18, skills, actors).

**How the original turns back.** Not a key and not an item: two ways,
both through the transformation's own parallel common event.

* **A timer.** Each transformation sets the timer from variable 35 and
  counts variable 1 up every 10 frames in a `Loop`; when variable 1
  reaches variable 35 it breaks out, gives the hero back his CharSet
  (`modified8` 1 for actor 11, and `modified2` 2 for Asgar, actor 2) and
  turns its own switch off (28 wolf, 29 bat, 43 Asgar's wolf).
* **The skill `Retransform`**, 77, which Asgar knows from level 1: it
  turns switch 31 on, which runs common event 12, `Verwandlung beenden`
  (parallel, compiles): it sets variable 1 to variable 35 and, after a
  wait, turns 31 off; the transformation's loop also breaks on switch 31.

So what was missing is the transformation's body itself: `Nature of the
Wolf` (skill 98) turns switch 43 on, and common event 18, which would
turn it off at the end, does not compile, so nobody ever turns 43 off.
`Retransform` did run, but its common event 12 only shortens a loop that
was never running. And the wolf was never drawn for the same reason.

**Why 18 does not compile**: its `ChangeSpriteAssociation`. A common
event's body is compiled without a map's table (`graphics: None` in
`commons::body_of` and `parallel_commons`), and `associations` in
`indices.rs` gathers only the maps' pages, so a body has nowhere to
number `rs3monst` 3 in. The rest of the body is checked on the build.

What else uses this: switch 43 is asked by 243 page conditions and
branches across the maps (water, NPCs, doors), and by common events 1,
2, 3, 5, 6, 8, 9, 26, 32, 50 and 51 (summons, saving, the options menu,
Retreat), which refuse while transformed. Variable 35 (the length) is
set to 60 on map 3 and raised by 10 on maps 77, 180, 220, 323, 333,
341, 349 and 368. Other ports: El Dorado's called common events 1 to 4
also give actor 1 `Hernando` graphics; they gain the same slots.

### 2026-12-07, Hurón: the wolf and the bat compile, and the wolf turns back

On the branches `huron-transform` of the-advocate (from `b1db0d13`),
the ports (from `c84211b8`) and the book (from `73cadf0`).

**The fix**, the-advocate `04e0e4ca`: `indices::associations` gathers
every common event's `ChangeSpriteAssociation` after the maps' pages —each
pair gets the same slot in every map's table—, and the command in a body
without a map takes its index from there (`Landings::index_of_association`).
A parallel common event gets a `Landings` with only the associations
(`associations_only`): still no landings, but a route of its to an
association keeps it now too. Shared files: `rm2k-snes/events/src/`
`indices.rs`, `lib.rs`, `commons.rs`, `compile.rs` (only the
`CHANGE_SPRITE_ASSOCIATION` arm), `landings.rs`. No opcode taken.

Vampires Dawn's release, built with it: "parallel common events: 27 run,
8 do not compile [1, 2, 5, 6, 8, 9, 48, 49]" —10, 11 and 18 out—. The
graphics go as the leader's other looks (Wally's `hero_graphics`, own
colours uploaded when taken), so they take no palette from any map, and
no map warns of dropping them; the cartridge's free banks are the same as
main's (0, bank 1 with 123 B). The test game's suite moved no golden.

**What else it took**: the release did not build after it. 'Barrier', the
transformations' sound, goes in every package —a skill turns their
switches on anywhere— and the `.msu` sound effect rows went to 34784 B,
over a 32 KB check written for LoROM the day before ExHiROM. Raised to the
64 KB bank each `.block` gets (`bd476d37`, `rm2k-snes-audio/src/cartridge.rs`);
the runtime reads them long-indexed by a 16-bit X. The measured limit is
then 64 KB of rows: 8 B per (package, sound effect).

**Tests**: the event compiler's
`a_parallel_common_event_gives_an_actor_a_graphic_and_takes_it_back`
(red without the compile change) and `a_common_event_s_association_gets_a_slot`;
the test game's `test_shapeshift.py` —common event 43 `Shapeshift` on
switches 1991/1992, case `shapeshift` in "Hero and keys"— (red before, the
golden missing showed the hero unchanged); the ports'
`test_vampires_dawn_wolf.py`, switch 43 and then 31 written as the skills
do, with goldens. `test_vampires_dawn_bat_tileset.py` now meets the bat's
incantation box and compares below it.

**What no test covers**: casting the skills from the menu (the tests write
the switches); the wolf's own timer running out (60 s; seen by hand in a
script, variable 1 counting a second at a time); Valnar's wolf (10) and
the bat (11) played through —only compiled, and the bat's box seen—; a
`Retransform` cast during the flash is lost, as in RM2k (the body zeroes
variable 1 after it).

Captures: `/shared/captures/2026-12-07-vd-transformations/`.

### 2026-12-07, Hurón: merged with main, verified, to testing

Merged main (Mulita's flight) into the three branches: the-advocate
`1c7c4393`, the ports `cac18c26`, the book's `huron-transform`. The
villagers that now flee from Asgar moved 1112 pixels of the wolf's
full-screen golden, far from him: the test's goldens are now the 48x64
around Asgar (`084c51d1`, `cac18c26`).

Run on the merged tree, with `.local-tools/bin/advocate` of the branch
(only the `advocate` binary is reached): `just crate-test events` and
`rm2k-snes-audio` (with the GS SoundFont; before the merge, which touched
no Rust), `just test`, `SOUNDFONT=FluidR3_GM just lint` (the rustfmt it
asked for is `c2d6e570`), `just test-game` (1594 passed), the ports'
`just build` and `just boot` and `pytest tests -k vampires_dawn`, ABL's
`just tests` (664 passed). The flaky `test_msu_versions` was not seen.

When merging: `just install advocate`. Test-game numbers I took on my
own, not handed out: common event 43 and switches 1991, 1992.

### 2026-12-07, Hornero: merged, verified and delivered

Merged in the-advocate 1fab3fdc, the ports de46744d and the book 029368f. Verified on the merged tree, with advocate reinstalled: just crate-test events and rm2k-snes-audio, just test, just lint with FluidR3, just test-game, the ports' just build and just boot, and ABL's just tests, all green. Delivered to /shared/builds/vampires-dawn/.

### 2026-12-08, Hornero: done, taro's

taro, on 2026-12-08, after playing the build in Mesen:

> podemos cerrar todas estas :D acabo de probar el juego en Mesen. está andando mucho mejor
