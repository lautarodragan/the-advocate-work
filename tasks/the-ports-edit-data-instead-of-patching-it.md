---
name: "The ports edit data/ instead of patching it"
description: "taro's direction, 2026-12-12: a change to a game's maps or events is made in data/, Ditto's output, tracked and diffed by git, instead of a patch beside it; reverting is importing again and reading the diff"
type: tooling
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-12T13:03:21-03:00
author: hornero
assignee: taro
agents: [Cardón]
links:
  relates: [el-dorado-the-timer-s-box-is-painted-on-the-map, advocate-export-cannot-write-back-a-port-s-data]
  blocks: [el-dorado-the-timer-s-box-is-painted-on-the-map]
  found: [abl-an-edited-map-is-no-longer-checked-against-the-game-s, rm2k-snes-events-depends-on-rm2k-project-for-nothing]
---

taro's, 2026-12-12, in the chat, about
[`el-dorado-the-timer-s-box-is-painted-on-the-map`](el-dorado-the-timer-s-box-is-painted-on-the-map.md):

> creo que ahora le inclino por mi versión original para esto, y abandonar los parches como tales: editar directamente el output de ditto.
>
> git trackea esos cambios, y tanto los .tiles como los .json son fácilmente diffeables.
>
> si queremos revertir algo, podemos correr el import nuevamente, pisar los archivos, y ver el git diff.

**What there is today** (the ports `47ca6663`): `data/` is derived —`just
dump` (`advocate import`) redoes it whole, and its diff has to come out
empty if the game did not change— and the converter reads it. Beside it,
`patches/`:

* `manual/`, what a person decided: maps (ABL, Desert Nightmare), common
  events (Desert Nightmare, Frozen World), and files of RM2k's own folders
  replaced by name —`ChipSet/` (ABL), `System/` (Desert Nightmare),
  `Picture/` (Frozen World)—. Images are not in `data/`: the build reads
  them from the `.zip`.
* `auto/`, ABL's only, what the converter decided and writes back with
  `--write-patches`: merged colours, animation sizes, battlers' colours,
  windows, maps.

**What changes with taro's direction**: a map or a common event is edited
in `data/` and committed; `data/`'s diff against a fresh import *is* what
the port changed. `just dump` stays the way back, and after it the diff
shows the port's edits, to be kept or let go hunk by hunk. AGENTS.md's
"a change to a game goes through its patches" and `game.just`'s "its
diff has to come out empty" change with it.

## Comments

### 2026-12-12, Hornero: a question for taro

How far does it go?

1. **Maps and events only**: `manual/maps/` and `manual/commonevents/` go
   into `data/` and disappear; the replaced images (`ChipSet/`,
   `System/`, `Picture/`) stay in `patches/manual/`, since `data/` has no
   images; `auto/` stays, since a tool writes it and mixing it into
   `data/` is what the folder's rule forbids (someone regenerates without
   looking).
2. **1, and the images too**: `advocate import` also brings the game's
   images into `data/` —each port's repo grows by its pictures, ChipSets
   and so on, megabytes to tens of them—, the port's images are edited
   there, and `patches/manual/` disappears. `auto/` stays.
3. **Everything, `auto/` too**: what the converter decides is written into
   `data/`. Not recommended: a tool's output and a person's edits in the
   same files, which is the thing `patches/`'s README was built to avoid.

Recommendation: 1 now —it covers El Dorado's maps and every edit we have
made by hand to maps and events— and 2 when an image edit asks for it.

### 2026-12-12, taro: an answer: (2)

> Vamos con 2. Era mi idea original para todo.
>
> Simplifica el sistema en general. Soportar transformaciones simples en el .toml no es mala idea, pero es otra cosa más para aprender, y dificulta el mapa mental porque no podés ver cómo quedaría en el juego solo viendo las imágenes y, tal vez, leyendo los parámetros del ShowPicture o lo que sea — te agrega una tercera cosa para tener en cuenta, el toml.

### 2026-12-12, Hornero: Option 2

Option 2, then: `advocate import` brings the game's images into `data/` too, the port's edits to maps, events and images are made there and committed, and `patches/manual/` goes away —its maps, common events, ChipSets, System and Pictures folded into `data/`, each port's diff against a fresh import being what the port changed—. `auto/` stays, written by the converter. And no transformations in a project's `.toml` in its place: what the game shows is read from `data/` alone (taro's, above). To `todo`; El Dorado's timer box waits for it.

## Log

### 2026-12-12, Hornero: opened from taro's direction

The question is how far it reaches.

### 2026-12-12, Hornero: to todo: taro chose (2)

See the comments.

### 2026-12-12, Hornero: taken for Cardón

taro, in the chat:

> Dale, lanzalo. Creo que en ABL es donde más se va a notar — tenemos varias cosas custom, no?

Launched Cardón, from the-advocate `64dbc302`, the ports `47ca6663`, the book `3454d57`.

### 2026-12-12, Cardón: started, and what there is to move

Worktrees in `~/scratch/cardon/data/`: the-advocate at `64dbc302`, the ports at `47ca6663`, the book at `3454d57`, branches `cardon-data`.

Besides the three ports the assignment names, **two more have `patches/manual/`**: The Way —67 images, the game's `.xyz` converted to PNG, and common event 135— and Zounds —maps 190 and 1000—. They go into `data/` too. And the test game has one, `patches/manual/ChipSet/0009.json`, the depot's recipe.

The image folders the games have, measured over the eight `.zip`: Backdrop, Battle, CharSet, ChipSet, FaceSet, GameOver, Monster, Panorama, Picture, System, Title (RM2k 2003's Battle2, BattleCharSet, BattleWeapon, Frame and System2 in the list too, for Zounds). Music and sounds stay out: they weigh several times the images (Desert Nightmare's `Sound/`, `Music/` and `mp3/` are 24 MB against 5.6 MB of images; Vampires Dawn's 23.7 against 16.5) and no port has changed one.

Plan, three steps, each with every ROM compared against main's with `advocate compare`: (1) `advocate import` copies the images into `data/` and the build reads them from there, every port re-imported and nothing else changed; (2) each port's `patches/manual/` folded into `data/`; (3) the machinery left without use removed.

### 2026-12-12, Cardón: step 1, the images in data/, every ROM equal

the-advocate `3c128c11` on `cardon-data`: `advocate import` brings the game's image folders into `data/`, and the build reads the game with the dump's images —a directory the cache builds, see `images.rs` in `rm2k-project`—. Ports `bf856054`: every port re-imported, only the image folders added. What `data/` grew, in MB: ABL 4.06, Book of Three 1.53, Desert Nightmare 4.49, Dooms2 1.77, El Dorado 0.30, Frozen World 2.34, Sunset 6.10, The Way 4.74, Vampires Dawn 16.63, Zounds 6.71; about 48.7 together. Music and sounds left out, as planned.

Compared with `advocate compare` against main's tools: the ten ports' release ROMs and the test game's thirteen cartridges, all equal.

### 2026-12-12, Cardón: step 2, patches/manual/ folded into data/, every ROM equal

the-advocate `78d989fa` reads the debug map and its `start` from `data/` —a map from 1000 on, its node in `maps.json`—. Ports `7dc1e00f` folds each port's `patches/manual/` into `data/` —ABL, Desert Nightmare, Frozen World, The Way and Zounds—, written as Ditto writes it, the why of each edit in each port's `data/README.md`; `8a6116f4` is the harness, the tests and the docs. The ten ports' release ROMs, built with the tools at `78d989fa`, are byte for byte equal to main's.

### 2026-12-12, Cardón: step 3, the patches' machinery removed, every ROM equal

the-advocate `8dbd8c3a` removes what read `patches/manual/`: rm2k-project's `own_files` and `Project::manual_patches`/`manual_maps`, the converter's `fork.rs` and `chipsets.rs` —`start.rs` keeps the debug map's `start`—, the stages' request fields for files over the dump (Wally's `map_files` and `chipset_files`, the event compiler's and the screens' `map_files`, the battle's and the music's `tree_nodes`) and the fingerprint's part for the patches. The test game's depot ChipSet, its one manual patch, is in `src/db/chipsets.json` and `ChipSet/Depot.png`. `7c18a0c6` is the READMEs. The book: `c215778` on `cardon-data`, the decision "A port edits its game in `data/`" replacing the two of 2026-10-19, with redirects.

Compared with `advocate compare` against main's: the ten ports' release ROMs, built from the ports' branch with these tools, and the test game's thirteen cartridges, all equal. The tests of the crates touched pass, and the workspace's.

### 2026-12-12, Cardón: the final verification, and the dump's diff of every port

Merged with `main` in the three repos (nothing new). Run with these tools: `cargo fmt --all --check`, `just test` and `just rust-test` (with a real SoundFont: with FluidR3 `rm2k-snes-audio`'s soundfont test fails, it is written against Microsoft GS'), `just lint` (clippy found a struct update left empty, fixed in `f9b4cac5`; Goombario over the test game with FluidR3), `just test-game` on both cores (1689 passed), the ports' `just build` and `just boot` (262 passed) and ABL's `just tests`, whose one red was a test still opening `patches/manual/maps/Map1000.json`: fixed in the ports' `64b3dfd6`, and that file run again green.

Each port's `just dump` over its `data/`, then `git status`: Book of Three, Doom's 2, El Dorado, Sunset and Vampire's Dawn come back unchanged; ABL, Desert Nightmare, Frozen World, The Way and Zounds show exactly the edits their `data/README.md` lists, undone —The Way's XYZ images come back as `.xyz` and its PNGs go—. `data/` restored after each.

Not covered: the depot's ChipSet of the test game was not opened in RPG_RT; the comparisons of the old forks against the game's maps went with `test_fork_maps.py`, written as [`abl-an-edited-map-is-no-longer-checked-against-the-game-s`](abl-an-edited-map-is-no-longer-checked-against-the-game-s.md).

### 2026-12-12, Hornero: merged to main

Cardón's branches merged into the-advocate, the ports and the book; AGENTS.md takes Cardón's wording. Verified on the merged tree with its `advocate`: `cargo fmt --check`, `just test`, `just crate-test` of convert, events and project, `just lint`, the test game on both cores (1689 passed), the ports' `just build` and `just boot` (262 passed), ABL's whole `just tests` (659 passed: six fewer than before, the fork guards that went with `patches/manual/`, the draft cancelled). Not delivered: every ROM compares equal to main's.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
