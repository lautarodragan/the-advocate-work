---
name: "ChangeActorFace changes the face the menu and the slots show"
description: "ChangeActorFace runs and changes nothing, a debt declared when the menu baked every face; now that faces are uploaded when shown, the actor's face can follow it: The Frozen World shows its progress as Lutine's face"
type: feature
status: done
status-changed: 2026-12-15T02:04:20-03:00
created: 2026-12-14T11:48:15-03:00
assignee: taro
author: hornero
agents: [Hornero, Hurón]
links:
  relates: [changeactorface-is-not-compiled, vampires-dawn-two-faces-are-missing-from-the-menu]
---

Reported by taro on 2026-12-14, playing The Frozen World from the build of
the-advocate 03be4d07 / ports 53a045ae, with Borto already in the party:

> en The Frozen World, veo que la cara que se usa en el savestate es Ludine
> con un %.
>
> El faceset tiene opciones con varios %. Creo que no está cambiando la cara
> del héroe cuando debería. Imagino que el juego muestra el % de progreso
> así.
>
> _Creo_ que, donde estoy, debería estar la de 20%. Y nunca pasé por la de
> 10%.

The slot screen shows Lutine (actor 11) with `TFWFaces` 3, the database's
"3%", on every save. The game marks its progress with `ChangeActorFace` on
actor 11 (13 uses: maps 1, 72, 76, 82, 120), which `compile.rs` compiles to
nothing on purpose —"actor-face-not-changed"—: a debt from
[`changeactorface-is-not-compiled`](changeactorface-is-not-compiled.md)
(2026-10-15), when the menu and the slot screen baked each actor's database
face into their bank. Since
[`vampires-dawn-two-faces-are-missing-from-the-menu`](vampires-dawn-two-faces-are-missing-from-the-menu.md)
they upload the faces they show when they show them, so the face can be
the actor's current one: kept in the actor's state (and so in the save),
set by `ChangeActorFace`, read by the menu and the slot screen. Vampires
Dawn uses it 5 times and Dooms 2 once.

## Log

### 2026-12-14, Hornero: Opened and taken by Hurón

Opened from taro's report; launched Hurón from the-advocate 03be4d07, ports 53a045ae.

### 2026-12-14, Hurón: The actor's face as state, and the case that shows it red

Worktrees ~/scratch/huron/actor-face/<repo>, branches huron-actor-face, from the-advocate 03be4d07, ports 53a045ae and the book's main.

The design mirrors `ChangeHeroName`'s (`actor_names.s`): the event compiler collects every (actor, FaceSet, index) a `ChangeActorFace` gives, `actor_faces` in its indices, and `OP_ACTOR_FACE` (0x5F, the next after `OP_PARAMETERS`) writes the face's number, from one, into one far-RAM byte per actor whose face some command changes, `ACTOR_FACE`, which travels in the save right before the names. The screens stage draws those faces into `face_art` with the database's (a face already there is not added twice), and `actor_face_art` says where each is. `face_show` asks `actor_face_now`; the slot screen asks `actor_face_saved`, which reads the slot's SRAM, as the saved leader's name does. A cartridge with no `ChangeActorFace` carries no byte, no table and no handler in bank 0.

The test game's case `face-changed` (tester's Faces group, the last): Ada and Bo, `ChangeActorFace` gives Ada `Actor1` 12 —a face no actor has in the database—, saves into slot 1 and opens the slot screen again; the test then opens the menu, loads the save after a reset and opens the menu again. Seen red with the global tools (03be4d07): the slot screen shows Ada with her database face, 0.

### 2026-12-14, Hurón: Done, verified, and what it costs

Branches: the-advocate `huron-actor-face` (5940a5d8 the case, 17e55d0c the change, e4ecbc1b the goldens), the book `huron-actor-face` (fc9a704). The ports need nothing: their branch has no commits. `main` had not moved in any of the three when handing back. To install when merging: `advocate`.

#### What ran, with the branch's tools

- `just rust-test` and `just lint-rust`, green; `just test` (the Python), green.
- The test game, `just test`: 1722 passed, 55 skipped, 1 xfailed. `just lint` (Goombario over every cartridge), green.
- The ports: `just build` (every game), and `just boot`, 265 passed.
- ABL's `just tests`: 659 passed, 2 skipped; `abl.sfc` b42ab167be67.

#### Cost, from `just space` against the ports' main checkout's builds (03be4d07)

- Every cartridge: bank 0 −2 B (the dispatch's entry for 0x5F), FAR3 −20 B.
- The three that change a face —Frozen World, Vampires Dawn, Dooms 2—: bank 0 −9 B (the entry and `op_actor_face`), bank 1 −4 B (the `save_table` line), FAR3 −131 B, far RAM −1 B (one actor each), BSS 0. Vampires Dawn's bank 1 is 74 B now, Dooms 2's 857, Frozen World's 832. The faces go in data banks: Frozen World's thirteen new ones take 15 KB of its gaps, Vampires Dawn's one 1.2 KB (its gaps are 319 B now), Dooms 2's one 1.2 KB.
- The save grows one byte per actor whose face changes, right before the names: a game's older saves stop loading, as any change of `SAVE_BYTES`.

#### What each game asks for

Frozen World: actor 11, 13 different `TFWFaces`; Vampires Dawn: actor 11, `Vampire Faces` 8 (already a database face, shared) and `VDFaces2` 13; Dooms 2: actor 6, `xenogears_d` 8. The converter's warning "a page uses ChangeActorFace and the ROM doesn't do it" is gone from all three. Frozen World's build now says `slot-faces-short` (16 different faces, 7 slots): see the draft `the-slot-screen-shows-at-most-seven-faces`, where it is logged.

#### Captures

`/shared/captures/2026-12-14-actor-face/`: the test game's slot screen before and after, with the difference, the menu, and Frozen World's slot screen with Lutine at "20%" and the `.srm` of that save. Frozen World's is not played to the page that changes the face: the byte `OP_ACTOR_FACE` writes was written in RAM on the beach, and the save made with the debug screen's Save now.

#### What is not covered

- The new test runs in snes9x only, as every test that saves: bsnes keeps the SRAM between tests.
- No game is played to one of its `ChangeActorFace` pages: Frozen World's capture writes the byte by hand, and Vampires Dawn's and Dooms 2's are only seen compiled, with their tables in the ROM.
- A `ChangeActorFace` with an empty FaceSet —the actor left without a face— compiles and gives $FF, but no case runs it.
- A `ChangeActorFace` on a troop page is still left out, as before: it is not among the troop's commands, and no game has one there.

### 2026-12-14, Hornero: Merged and verified

Merged as the-advocate 8f60d94b, after Cardón's Open menu. Chain on the merged tree green: fmt, `just test`, crate tests, lint, test game 1725 passed, ports build and boot 265, ABL 659. Delivered.
