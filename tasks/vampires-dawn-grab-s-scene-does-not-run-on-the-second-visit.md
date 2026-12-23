---
name: "Vampires Dawn: Grab's scene does not run on the second visit"
description: "Map 61, event 1's second autostart page (switch 78 \"Asgar trans\" on) does not run when the party comes back with Asgar and Valnar: the player walks free and cannot leave"
type: bug
status: done
status-changed: 2026-12-14T02:04:41-03:00
created: 2026-12-13T01:45:15-03:00
assignee: taro
author: hornero
agents: [Cardón]
---

taro, on 2026-12-13:

> Map 0061 "Grab", event 0001 "EV0001" at (7, 6)
>
> La segunda página de este evento no parece disparar al entrar a este mapa por segunda vez, con Asgar y Valnar en la party. `0078: Asgar trans` está `ON`.
>
> Lo que ocurre: tengo el control de Asgar. Puedo caminar libremente. Pero no se puede salir de ese mapa caminando — el evento tiene que ejecutar la escena y terminar en un Teleport.
>
> Tal vez estamos droppeando esa página porque no tenemos implementado alguno de los comandos que usa? ChangeEquipment?

What was seen in `data/maps/Map0061.json`: event 1 has two `auto_start`
pages, page 1 with no condition and page 2 on switch 78. Page 2 uses
`ChangeEquipment`, `ChangeSystemGraphics`, `ConditionalBranch`,
`FlashSprite`, `ShowBattleAnimation`, `PlayBGM`, `PlaySound`, `TintScreen`,
`Teleport` among others. The converter's log for `release` says "map 61:
10 automatic event page(s), 9 runnable" (`has_code` in `convert.rs`):
which page is the one without code, and why, is the first thing to know.
Also in the log: `bladrunr` is uploaded on its `PlayBGM` with a pause, and
`Flash3` and `Cold5` do not play there.

What to do: reproduce (the debug screen sets switch 78 and the party; or
the state taro describes), find why page 2 does not run, fix it toward
what RM2k does, and a test that holds it —in the test game if it is the
engine's, with its next free map—.

## Log

### 2026-12-13, Hornero: opened and taken for Cardón

Taken for Cardón, from the-advocate a6656ba8, ports d02e28a2; test-game Map0088 is his if needed.

### 2026-12-13, Cardón: why page 2 has no code

The page without code is event 1's page 2 itself: in `raw/60.map_pages.bin` of the release build its pointer is zero, and `culprits.json` names its third command, `ChangeEquipment [1, 1, 1, 5, 0]` —actor 1, unequip, slot 5—. Slot 5 is "everything": easyrpg's `CommandChangeEquipment` turns it into slot 6 and `Game_Actor::RemoveWholeEquipment`, `ChangeEquipment(i, 0)` for the five slots. Our compiler refused it on purpose (cc001fbaa, 2026-09-29: "Unequipping everything does not compile: nobody uses it", true of ABL then). A page that does not compile has no code, so the console never starts it and the hero walks: taro's guess was right. The only other use in the ten ports is VD's map 63, `[0, 0, 1, 5, 0]`, on the party.

Fix planned: compile slot 5 as the five `OP_EQUIPMENT` of slots 0 to 4, which is what `RemoveWholeEquipment` does; no runtime change.

### 2026-12-13, Cardón: the fix and its tests

In the-advocate, branch `cardon-grab`: `CHANGE_EQUIPMENT` in `rm2k-snes/events/src/compile.rs` compiles slot 5 as the five `OP_EQUIPMENT` of slots 0 to 4, on an actor or on the party. Its unit test, in `what_the_characters_systems_do_to_the_party`, was red before the fix (slot 5 gave `None`).

In the test game, a tester case of the "Party" group, `unequip-everything` (no new map: it runs on the workshop, so Map0088 is not used): Fen gets a Quilted Coat and Wading Boots over his Sword and takes everything off at once; `test_unequip_everything` in `test_party_state.py` checks his ten bytes of `FAR_EQUIPMENT` are zero and the three items back in the inventory.

### 2026-12-13, Cardón: reproduced, and the scene now plays to its Teleport

In the ports, branch `cardon-grab`: `tests/test_vampires_dawn_grab.py` boots VD's release, passes the intro, writes the party (Valnar, Asgar) and switch 78, jumps to map 61 at (9, 7) —the cell map 60's door leaves— and taps A until the map changes.

- With main's tools (VD release built in my ports worktree): red, "the scene's page never started", the hero on map 61 with control, as taro saw it.
- With the branch's tools: the converter says "map 61: 10 automatic event page(s), 10 runnable" (9 before), and the scene plays through its boxes, the bite and the tint to the Teleport: map 27 at pixel (64, 144), cell (4, 9) as `Teleport [27, 4, 9]` says, after 5,213 ticks on snes9x and on bsnes. Green on both cores.

The test-game case was red with main's tools too (its page did not compile: "600 ticks and still not the page over").

### 2026-12-13, Cardón: advocate compare, the ten ports against main

Both branches merged with main (the-advocate bf871fc0, ports ac2e1928). Main's ROMs built with the global tools, which were main's (bf871fc0), in my ports worktree; the branch's with `.local-tools`. `advocate compare`, release of each:

- abl, book-of-three, desert-nightmare, dooms2, el-dorado, frozen-world, sunset-over-imdahl, the-way, zounds: equal byte for byte but for the id, `.msu` too. None uses slot 5.
- vampires-dawn: differs, as it has to: two pages that had no code now have it, map 61's scene and map 63's autostart (`[0, 0, 1, 5, 0]`, on the party). The converter's log says what moved: map 61 "10 runnable" (was 9) and map 63 "1 runnable" (was 0); 55 more text boxes (8025, 354,297 B); map 61's sprites go from 18 to 21 characters and 4 to 7 palettes, its battle animation's palette from 4 to 7; map_code +1.3 KB raw. And the audio: map 61's package now asks for 22 effects, not 18, and 6 do not fit next to its music —Rain2, Thunder, Cold10, Holy3 besides Flash3 and Cold5—; map 63 gets a package of its own with FinalUtopia uploaded on its PlayBGM and the same 6 left out. That is the existing ARAM limit, which the scene now reaches; not something this change breaks.

### 2026-12-13, Cardón: verified, to testing

On the merged branches (the-advocate `cardon-grab` 0d5f7141 over main bf871fc0, ports `cardon-grab` 4e9eab8a over main ac2e1928), with the branch's `advocate` in `.local-tools`:

- `cargo fmt --all --check`, `just lint` (rustfmt, clippy, Goombario over the test game's cartridges): green.
- `cargo test -p rm2k-snes-events`: green; `just test`: 31 passed.
- `just test-game`: 1691 passed, 53 skipped, 1 xfailed.
- Ports `just build` (the nine) and ABL's `just build`; `just boot`: 264 passed, `test_vampires_dawn_grab.py` among them; ABL `just tests`: 659 passed, 2 skipped. `abl.sfc` sha256 0118a5e49b07e5f2…, equal to main's but for the id.

Not covered: map 63's autostart, the other page slot 5 brought in, is not played by any test; its compiled bytes are the party form, which the unit test checks. Nor is what the scene looks or sounds like —its six effects left out of map 61's ARAM, the bite's animation—: that is for taro to play.

To install when merging: `advocate` (the events compiler).

### 2026-12-13, Hornero: merged and verified

Merged: the-advocate bcd8f97a, ports 5339e343. Verified on the merged tree with its advocate installed: cargo fmt --check, just test, just crate-test events, just lint, just test-game (1692 passed, 53 skipped, 1 xfailed), the ports' just build and just boot (264, the new Grab test among them), ABL's just tests (659, 2 skipped).
