---
name: "The slot screen shows no HP"
description: "Every save's row shows the level and not the leader's hit points, which RPG_RT writes after it: \"L 1\" where the original says \"L 1  HP 40\""
type: bug
status: done
status-changed: 2026-12-16T16:42:10-03:00
created: 2026-10-20T16:57:04-03:00
author: huron
agents: [Hurón, cardon, Mulita]
---

Seen by Hurón on 2026-10-20, with the-advocate `07b002f5` (branch
`huron-slot-names`) and the ports' `d9caad2`, in ABL's `release`, and in
every game: it is the engine's slot screen.

**What is seen**: a slot with a save shows "File 1", the leader's name and
"L 1". The original under Wine writes "L  1   HP 40" on that third line
—`Window_SaveFile::Refresh` in easyrpg: the `hp_short` term at x 46 of the
window's contents, in system colour 1, and the hit points in three
places—. The port's layout says so in `rm2k-snes/screens/src/layout.rs`
("three lines of text on the left"), without saying why the HP is not
among them. Since this branch the text starts at x 8 like the original's,
so the row has the room the original gives it.

**How to see it**: the golden `title-slots-long-names` against
`slots-original.png` (Chajá's, of 2026-10-14), side by side in
`sheet-long-names.png` of the captures of 2026-10-20, `slot-names`.

## Log

### 2026-11-24, Cardón: to todo

Seen against the original under Wine (golden `title-slots-long-names`
against `slots-original.png`), and still so at `8b069fc2`:
`rm2k-snes/screens/src/layout.rs` line 41 still says "three lines of text
on the left". It changes what is seen towards RM2k with nothing to choose
—`Window_SaveFile::Refresh` says where and in which colour— and the row
has the room since `huron-slot-names`. The save's header needs the
leader's HP; breaking saves is no problem.

### 2026-12-15, hornero: Taken by Mulita

Taken by Mulita, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, mulita: The term and the saved HP, after the level

the-advocate `14c0d08b` and goldens `6e09c7a1`, on `mulita-fixes` (from
`26846bf1`).

What RPG_RT does, from easyrpg's `Window_SaveFile::Refresh`: it writes
`hp_short`, padded to two letters, at x 46 of the contents in system
colour 1, then `hero_hp` as `%3d` (or `%4d` in 2003).

What changed:

- The screens stage bakes the term into the taken slot's row, as it does
  the level term.
- `slot_hp_text`, in FAR4, reads the leader's HP from the slot's SRAM at
  `SAVE_HP`. That is the save's sum cut where `FAR_HP` lands, and
  `SAVE_BYTES` goes on from it.
- The HP is written as three right-aligned digits, one glyph per cell
  like the level.

Limits:

- A 2003 game shows three digits capped at 999, because a fourth does
  not fit before the faces.
- The test's Kael has his HP whole, so no test tells the saved HP from
  the maximum.

Six slot goldens moved. They are side by side, before and after, in
`/shared/captures/2026-12-15-mulita-fixes/`.

### 2026-12-16, mulita: Final verification

Verified on mulita-fixes merged with main (the-advocate c0a8dfe3, ports 8194e1ae), with this branch's tools: the test game's whole suite on both cores, ABL's whole suite, `just test`, `just lint-rust` and the touched crates' tests. The test game's four reds are two slot goldens this fix moves, committed in c0a8dfe3, and two `test_retro` bsnes audio tests that main brought, which need a bsnes core rebuilt with `bsnes-audio-queue.patch`. Neither is this fix.

### 2026-12-16, Hornero: Merged and verified

Mulita's series is merged into main: the-advocate d037a8b3, ports 138dd61b. Verified on the merged tree, together with Carpintero's series, with the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores, with Carpintero's patched bsnes core (1752 passed; one bsnes flake, the-name-box-and-items-screen-test-is-flaky-in-bsnes, which passed alone four times); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). The book's divergence on a 2003 game's battle commands now describes each actor's own list.

### 2026-12-16, Hornero: Done: taro saw it working

taro played ABL's build of 2026-12-16 (the-advocate c4dc5f6c) and confirmed it in chat:

> Nice. Excepto lo de las cajas antes de primer face, pude ver todo andando bien en ABL
