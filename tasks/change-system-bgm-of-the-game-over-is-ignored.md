---
name: "ChangeSystemBGM of the Game Over is ignored"
description: "Dooms 2 gives the Game Over screen another song once; the port keeps the database's"
type: bug
status: testing
status-changed: 2026-12-16T07:03:27-03:00
created: 2026-10-19T10:36:58-03:00
author: carpintero
assignee: taro
agents: [Hurón]
---

Seen by Carpintero on 2026-10-19, counting `ChangeSystemBGM` over the nine
dumps, with the-advocate `carpintero-music` (from `9592b88b`) and the ports
`carpintero-music` (from `c420032`).

The battle's and the victory's slots are done since then; the others are
still `system-bgm-not-changed` in `degradations.json`. Of those, the only
one a port shows is **Dooms 2's Game Over** —slot 6, "Everlasting battle
with Jack", one command—: losing after it plays the database's Game Over
song. (Zounds changes a vehicle's once, and the port has no vehicles; no
game changes the inn's.)

**How to see it**: `degradations.json` of Dooms 2's `release`, kind
`system-bgm-not-changed`.

## Defined

On 2026-10-20, by Tijereta.

Checked against the-advocate `8f290c39` and the release builds of the
ports `68bf55b`: still so. `CHANGE_SYSTEM_BGM` in
`rm2k-snes/events/src/compile.rs` carries slots 0 and 1 as
`OP_SYSTEM_BGM` and loses the others with a comment that names the Game
Over; Dooms 2's `degradations.json` has its one `system-bgm-not-changed`.
It is one command in one game, but the battle's two slots left the way
paved: the state that travels in the save (`runtime/bgm_level.s`) and the
song carried apart. **Done**: slot 6 is carried like 0 and 1, the Game
Over screen plays the song the last `ChangeSystemBGM` gave it, and Dooms
2's build no longer lists the loss; a compiler test for the slot, and the
line in "Known issues" of Dooms 2's page in the book removed. **First
step**: where the Game Over screen picks its song in the runtime, and
whether that song's samples can go up there as the battle's extra one
does.

## Log

### 2026-12-15, hornero: Taken by Hurón

Taken by Hurón, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, Hurón: The Game Over's song is the third system slot

Branch `huron-fixes` of the-advocate, commit "ChangeSystemBGM of the Game
Over plays on its screen". Slot 6 is the ROM's third `SYS_SONGS` entry,
which travels in the save (7 bytes more); its songs go apart in the
screen's package, which uploads the one it plays alone with `PKG_EXTRA`,
as the battle does a `ChangeSystemBGM`'s; `game_over_audio`, in FAR4, does
it, so bank 1 keeps a `jsl` where it had the package and the song: **9
bytes back in bank 1** on every cartridge of the test game.

Tests: the tester's `game-over-song` in `test_game_over.py`, red with the
global tools of main (silence); `change_system_bgm_of_the_game_over_is_the_third_slot`
and `a_game_over_song_goes_apart_in_the_screens_package`. Slot 6 no longer
reaches the `system-bgm-not-changed` loss, so Dooms 2's `degradations.json`
should drop its one entry —read in the code, Dooms 2 not rebuilt—; its
"Known issues" line in the book goes when this merges (the book is not in
this branch).

### 2026-12-16, Hornero: Merged and verified

Hurón's series is merged into main: the-advocate 8562ddcd, ports 7f375839. Verified on the merged tree, with Hurón's and Cardón's series together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1775 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). At the merge, Cardón's four opcodes moved up one, to 0x62-0x65, after Mulita's OP_EQUIP_HANDS.
