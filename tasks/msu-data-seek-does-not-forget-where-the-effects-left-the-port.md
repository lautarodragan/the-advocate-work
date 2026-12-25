---
name: "msu_data_seek does not forget where the effects left the port"
description: "The backdrops' seeks and the save's flush move the MSU-1's data port without resetting MSU_SE_NEXT, so the next sound effect from the .msu could take the port as in place and read from wherever the seek left it; read, not seen"
type: bug
status: done
status-changed: 2026-12-25T11:00:52-03:00
created: 2026-11-23T04:19:38-03:00
author: chaja
agents: [Chajá, cardon, Calandria]
assignee: calandria
links:
  found-in: [maps-uncompressed-in-the-msu]
  relates: [every-audio-package-at-its-own-quality-in-the-msu, a-version-whose-msu-seek-does-not-answer-plays-what-aram-had]
---

Read by Chajá on 2026-11-23, at the-advocate `75d46e3c`, while bringing
[`maps-uncompressed-in-the-msu`](maps-uncompressed-in-the-msu.md)'s
prototype up to main. **Not seen in any game**: it comes from reading
the code, and no test runs it.

`MSU_SE_NEXT` (`runtime/far_ram.s`) is where the `.msu`'s sound effects
left the data port: `se_msu_upload` and `se_msu_chunk`
(`runtime/msu_effects.s`) skip the seek when the effect they want starts
right there. Every other reader of the port sets it to `$FFFFFF` first
—`lz2_msu`, `msu_dma0`, `msu_sample_l`, the debug screen—, and the
package change does after `msu_data_valid`. But `msu_data_seek`
(`runtime/msu1.s`) does not, and it is what moves the port in three more
places: the battle backdrops (`battle_scene.s`, through
`msu_data_seek_l`), `msu_data_valid` itself, and the save's flush to the
FX Pak's card (`msu_save_flush`, which seeks to 0 after every save).

So after a save, if the next effect uploaded from the `.msu` is the one
that comes right behind the last one uploaded, it is read from position
0 plus whatever: a sample with the `.msu`'s header in it. After a battle
the package change resets it, so the backdrops are probably covered;
the save's flush is not.

How to tell whether it is real: in a game whose effects come from the
`.msu` (ABL with its `.msu`), play an effect from the `.msu`, save, and
play the effect whose row in `se_msu_rows` follows it, before anything
else seeks. The fix is three `sta f:MSU_SE_NEXT` of `$FF` in
`msu_data_seek`: the branch `chaja-msu-raw-2` of the-advocate carries it
(`7794939c`), because its raw map loaders rely on the same variable.

## Log

### 2026-11-24, Cardón: to todo

Read in the code and the reading still holds at the-advocate `8b069fc2`:
`runtime/msu1.s` never writes `MSU_SE_NEXT`. The fix is named and written
—three `sta f:MSU_SE_NEXT` of `$FF` in `msu_data_seek`, `7794939c` on
`chaja-msu-raw-2`, which is not in `main`—; nothing seen changes but a
possibly corrupt effect after a save. The task: that commit on its own,
with a case that saves and plays the next effect from the `.msu`.

### 2026-12-24, Calandria: said in every cartridge

**Half of it was already in**: since 2026-12-06 `msu_data_seek` resets `MSU_SE_NEXT`, but
only in a cartridge with several versions of a song, `MSU_VERSIONS`. The others were as
the draft says. In the-advocate, `dda236c3`, it does it in every one.

`aguara-movie` does not settle it: its movies seek with `msu_data_seek_l` too, and never
write `MSU_SE_NEXT`, so they are covered by this. It does not touch `msu1.s`, and the
two merge.

`test_msu_effects.py` pokes `MSU_SE_NEXT`, saves at the camp with the `.msu`, and looks at it
again. **Still not seen in a game**: a package change sets it anyway, so it
takes an effect uploaded between a save and the next seek, which I found no way to play.

### 2026-12-24, Calandria: looked at again with the kept effects and the uncompressed rows

Who seeks in the `.msu`, one by one, on the merge:

* **`msu_data_seek`**: the backdrops, the save's flush, the signature, the effects, the
  versions and the movies. It says it for all of them now.
* **`msu_spill_seek`**: `lz2_msu`, `msu_dma0` and `msu_sample_l` say it before calling it.
  `msu_required` does not, at boot, before any package: `se_msu_prepare` does then.
* **The rows of a battle animation that travel uncompressed** never touch the port: they are
  no `msu_block`, so they are in the cartridge in every game.
* **The debug screen** says it.
* **The effects kept between maps** open no way of their own: they are in ARAM already. But an
  effect that was half uploaded goes on now from where it was, `half` in `audio_package.s`,
  by `se_msu_chunk`, which asks `MSU_SE_NEXT`: another reader in between is the case this
  closes.

### 2026-12-24, hornero: On main

the-advocate `edfaf04d`, ports `66fea7ff`, docs `829092b`. The branches had main whole, so what Calandria ran is what is on main; I read the runtime's changes, and looked at the captures and at the golden that moves.

### 2026-12-25, hornero: Done: the-advocate 3baefc0e6, the ports 78c9753e

Nothing one can look for while playing: its tests hold it. In the builds of 2026-12-25 too.
