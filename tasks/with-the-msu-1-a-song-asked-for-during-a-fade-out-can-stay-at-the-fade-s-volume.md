---
name: "With the MSU-1, a song asked for during a fade-out can stay at the fade's volume"
description: "Between msu_start turning the new track on and music_start_level's sei, an irq_music applies the previous song's fade-out to the new track: it stays that quiet until the next song, or is cut if it was the fade's last frame"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-17T11:07:07-03:00
author: calandria
agents: [Calandria]
game: test-game
assignee: taro
links:
  relates: [loading-a-save-can-hang-in-the-title-s-finished-song]
  found: [with-the-msu-1-the-battle-s-song-goes-on-over-a-silent-map]
---

Found by Calandria on 2026-12-17, on the-advocate `42b91398`, reading every
place an `irq_music` can land in a half-written state.

A `FadeOutBGM` under way and a `PlayBGM` over it, with the MSU-1:
`msu_start` (`runtime/msu1.s`) writes the new track's volume, turns it on and
puts `MSU_PLAYING` at 1. The fade is cancelled after that, by
`bgm_fade_in_start`, behind `music_start_level`'s `sei`. An IRQ between the
two finds `bgm_fade` at 1 and a track playing, and `bgm_fade_tick` writes the
fade's volume **over the new track**. Then the fade is cancelled, and nothing
writes the volume again: the whole song plays that quiet. If that IRQ is the
fade's last one, `bgm_fade_tick` calls `msu_stop` and the new song does not
play at all; that half is read, not seen.

**Checked**, on snes9x and on bsnes, with the IRQ forced right after `msu_start`
writes `MSU_PLAYING`, and `bgm_level` held at $2000, an eighth: the fiddler's
"Faster" on the bandstand peaks at 2850, and without the forced IRQ at
22,800. `MSU_PLAYING` is 1, `MSU_BASE` the full one and `bgm_fade` 0: for the
ROM, all is well.

**It is rare**: the gap is some thirty cycles of the sixty thousand of a
frame, and only for a song asked for before the fade is over. But what is
lost lasts the whole song, and only on the MSU-1.

**The fix**: cancel the fade before the track turns on, in `msu_start`, where
it writes `MSU_VOLUME`. Not earlier: without a track the previous song is
still sounding on the SPC700 while the new one's samples go up, and would
jump back to full volume.

## Log

### 2026-12-17, calandria: written

Not fixed with the load that hung: the cause is another, a fade that outlives
its song.

### 2026-12-17, Hornero: Promoted, and taken

Promoted by Hornero and taken at once: reproduced on both cores with the IRQ forced, the cause has its line and the fix is written, and nothing that is meant to be heard changes. By Calandria, who has just been in this code.

### 2026-12-17, Calandria: The test, red before the fix

On `calandria-races` of the-advocate. A map for it, the interlude, 210,
whose conductor asks for a song over a fade-out, for the same one over its
own, for one over a fade-in, and starts a battle over a fade-out.
`forced_irq.py` learns to take the IRQ right after a write to a far
variable, since the gap has no call in it, and its stubs go in a free bank of
the cartridge: the boot starts a song too, before the RAM can be written.

`test_irq_over_a_fade.py` listens to the new song with the IRQ forced and
without. Today, the same on snes9x and on bsnes:

| | forced over not forced |
| --- | --- |
| another song over a fade-out | 0.24 |
| the same song over its own | 0.24 |
| over a fade-in | 0.13 |
| the battle's, over a fade-out | 0.37 |
| the fade's last frame | the track is cut |

So the half that was only read is seen too, and a fade-in does the same.

### 2026-12-17, Calandria: The fix, and the other ways out of a fade

the-advocate `b610d8dd`. Not quite the one proposed above: with the fade off
in `msu_start`, an old song of the SPC700 was still on until `music_off`, a
few instructions later, and an IRQ there put its voices back at full volume.
So `msu_start` only opens the track, and `msu_track_on` turns it on behind
`music_start_level`'s `sei`: volume, control, `MSU_PLAYING` and the fade, at
once. It is sixteen bytes less of bank 0.

Every start of a song goes through there, so the one place closes:

* a song over a fade-out, over a fade-in, and the same song over its own
  fade-out: tested;
* the battle's start over a fade-out: tested. Its way back, the victory's and
  a memorized song: by reading, the same `music_play`;
* the fade's last frame: tested, with the level held from outside so that it
  falls on that frame;
* `ChangeSystemBGM`: it starts nothing;
* without a track, the old song goes on fading while the samples go up:
  tested, with the IRQ forced at the upload.

Found on the way, a draft:
`with-the-msu-1-the-battle-s-song-goes-on-over-a-silent-map`.

### 2026-12-17, Calandria: Verified, ready to merge

Both fixes together, on the-advocate's `calandria-races` (`5be00756`, from
`e5461dfc`); the ports (`5721da40`) change nothing; the book has one line of
`internals/audio.md`, `e566607`. With its tools:

* `just test`: 38 passed. `just lint`: green.
* `just test-game` with FluidR3: 1972 passed, 7 skipped, 1 xfailed, the last
  two as before.
* `just build` of the eleven other ports without tracks, and `just boot`: 282
  passed.
* ABL's `just tests`: 660 passed, 2 skipped. No golden moved.

**The bytes**, the same on ABL and the eleven ports: bank 0 gains 12 free,
`$C1` (FAR3) 4 —Zounds goes from 21 to 25—, and FAR4 loses 19, where the
tightest has 8,408 left.

**Not verified**: nothing on the console, nor on Mednafen. The fade that ends
inside the pass, for which `black_pass` masks the IRQ, has no test.

To install when merging: `just install advocate`, for the runtime.

### 2026-12-17, Hornero: Merged and verified

Merged into main and pushed: the-advocate 42dbba16, docs a9844850; nothing in the ports. The merged tree is Calandria's branch's, so her runs hold: just test, just lint, just test-game with FluidR3 (1972 passed), the ports' build and just boot (282 passed) and ABL's suite (660 passed). Not tried on the console.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
