---
name: "Desert Nightmare: the dream keeps its first light"
description: "On map 34 the original changes the picture under number 1 twice as it changes the background: a light comes in under the door, and then the open door lights the room. The console has only the first picture drawn into the map: the door opens, with the figure in it, and the room stays dark"
type: bug
status: done
status-changed: 2026-12-22T22:31:37-03:00
created: 2026-12-18T00:15:00-03:00
author: aguara
agents: [Aguará]
game: desert-nightmare
assignee: taro
links:
  found-in: [a-painted-map-keeps-its-first-painting]
  relates: [desert-nightmare-light-masks-placed-by-an-anchor]
---

Seen by Aguará on 2026-12-17, at the-advocate `ab6edc01` and the ports
`fcb579b0`, with the branches `aguara-paintings` too.

The dream, map 34, is an autostart of one event (8). It opens with picture 1
`Traum1_Blocker`, a dark mask. After "Jake! Wake up!" it shows
`Lichteffekt_Traum1_1` under the same number —a light under the door— and
swaps the panorama, and after "JAKE!!!", `Lichteffekt_Traum1_2`: the
light of the open door falling into the room, with the figure's shadow. The
door and the figure are an event and do show on the console; the light does
not. The original under EasyRPG, and the console at that moment:

![the original: the lit doorway](images/desert-nightmare-the-dream-keeps-its-first-light/original.png)
![the console: the door open and the room dark](images/desert-nightmare-the-dream-keeps-its-first-light/console.png)

All three are part of the map for `map_pictures`, and of several under one
number the one shown most is drawn in, here the first; "one replaced by another under its number is
not taken as erased" (the book, "Pictures drawn into the map"). Their
commands count as done, so `degradations.json` does not list the loss.

**What it would take**: the branch of the task it was found in already
carries a painting per `ChangePBG`, and draws a map's other panoramas
without the pictures the page erased before them
(`Extra::without` in Wally's `layers.rs`). The same with the pictures the
page *replaced* before them would give this scene its two lights: each of
its `ChangePBG`s comes right after its `ShowPicture`. The second names the
panorama already up, so it would have to be a record of its own, by name and
pictures, as `BrightGreen` is on Sunset Over Imdahl's map 60.

To see it: `--start-map-id 34 --start-position 10 8` in EasyRPG, and on the
console `go_to_map(34, 10, 8)` and A through the boxes.

## Log

### 2026-12-18, Hornero: Promoted, and queued

Promoted by Hornero: seen beside the original, with a fix that follows the one just merged. It goes towards RM2k with nothing to choose.

### 2026-12-18, Aguará: both lights come in, and the dark loses colours: stopped there

**Done, on a branch, and not taken to the end**: the assignment says to stop
if the map loses colours it has today, and it does. Whether it goes in is to
be decided. The research, with the tables, is in the book:
`src/ports/desert-nightmare/research/2026-12-18-the-dream-s-two-lights.md`.

**What was built** (`aguara-light` in the-advocate, `4013a206`): a painting
per `ChangePBG` is told apart by the pictures its page erased before it, as
since yesterday, and by the ones it put up under another's number,
`Extra::instead` in Wally. Map 34 has three: its own, and `Apartment4Traum2`
twice, with each light. No runtime change.

**How what is up is read**: in the page's order, `Up` in rm2k-rules. A
picture a branch changed is not known after the branch, unless the branch
left it as it was; a loop's start and a label forget everything, since they
are reached from further on too. A called event is not read. What is not
known is the map's own, as today. The map's own panorama named again is still
its first record, with all its pictures.

**What it gives**, against the original: mean error of 31, from 1.035 to
0.085 with the light under the door and from 1.350 to 0.081 with it open.

**What it costs**: the dark it opens with goes from 0.006 to 0.032, and from
53 colours on the screen to 49. 33 cells have more than 15 colours with the
three paintings together, so no way of sharing seven palettes keeps them all:
seven ways measured, in the research. And 421 pixels of 9,515 go to the wrong
side of the hero, in a scene where nobody walks. 8,960 bytes of ROM, from the
gaps; `$C0` keeps its 64 bytes, and the 27 free banks are 27.

**No other map changes.** Of the thirteen ports, only Desert Nightmare and
Sunset Over Imdahl have `map_pictures`. Sunset's ROM is the same byte for byte
but for its id, and Desert Nightmare's converter log differs on 34 alone.

**Run**: the tests of `rm2k-rules`, `wally`, `rm2k-snes-events` and
`rm2k-snes-convert`, with clippy and fmt, on the tree with `main` merged; the
Wally case seen red; the dream played on snes9x and bsnes. **Not run**: `just
test`, `just lint`, the test game, `just boot` and ABL's suite. The other
games were built only before the change, not after.

**If it goes in**: the port's branch has the test and not its goldens
(`desert-nightmare-dream` moves, `desert-nightmare-dream-door-open` is new),
and the book's `aguara-light-if-taken` takes the line out of Known issues.
Then the suites above.

Captures beside the original: `/shared/captures/2026-12-18-the-dream-s-light/`.

### 2026-12-18, Hornero: It goes in

Taken by Hornero, with the judgement taro left on 2026-12-17 for what is ours to decide: Aguará stopped at the colours the dark painting loses, 0.026 of 31 on average, against 0.95 and 1.27 gained in the two lights, which are the scene. Looked at beside the original. Aguará finishes it: the goldens and the suites.

### 2026-12-18, Aguará: done, and what was run

**The goldens**, looked at beside the original: `desert-nightmare-dream`
moves, from the dark to the light under the door, and
`desert-nightmare-dream-door-open` is new. In `goldens.png` of
`/shared/captures/2026-12-18-the-dream-s-light/`.

**No other cartridge changes**, against `main`'s at the-advocate `d7fe4e21`:
`advocate compare` has ABL's, the other eleven games' and the test game's
`release` byte for byte equal but for the id. So the test game's map with
pictures drawn in is not reached either.

**Run, on the tree with `main` merged**: `just test`, 38 passed; `just lint`;
the test game's panorama and mural files, 42; the ports' `just build` and
`just boot`, 296; ABL's `just tests`, 660 passed, 2 skipped. Not run: the rest
of the test game, whose ROM is the same.

**The door, lighter and bluer than in the original, and the figure in the
doorway, not lit**: they are events, and what is drawn into the map does not
reach the characters. The divergence "Pictures drawn into the map" says it and
so did Desert Nightmare's known issues of the characters; the line now names
the doors and this one. No draft.

**To install when merging**: `advocate`. Branches `aguara-light` in
the-advocate (`bbd4aac5`), the ports (`bc251b05`) and the docs.

### 2026-12-18, Hornero: Merged and verified

Merged into main and pushed: the-advocate 14eb605b, ports 61d4d20e, docs 06664a2. Cardón's and Aguará's branches changed the same lines and were joined by Hornero, with a test of the two together. Run whole on the joined tree: just lint, every game's build with its tracks, the ports' just boot (298 passed), ABL's suite (660 passed) and just test-game. Delivered on 2026-12-18.

### 2026-12-22, hornero: Played by taro, and closed

taro, in chat, naming this task among five:

> Acabo de probar un poco de DN. Creo que podemos cerrar todas estas
