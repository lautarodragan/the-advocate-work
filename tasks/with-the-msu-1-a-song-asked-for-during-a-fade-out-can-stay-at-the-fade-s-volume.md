---
name: "With the MSU-1, a song asked for during a fade-out can stay at the fade's volume"
description: "Between msu_start turning the new track on and music_start_level's sei, an irq_music applies the previous song's fade-out to the new track: it stays that quiet until the next song, or is cut if it was the fade's last frame"
type: bug
status: doing
author: calandria
agents: [Calandria]
game: test-game
assignee: calandria
links:
  relates: [loading-a-save-can-hang-in-the-title-s-finished-song]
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
