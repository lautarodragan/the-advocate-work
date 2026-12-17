---
name: "With the MSU-1, the battle's song goes on over a silent map"
description: "battle_bgm's silence turns the SPC700's stream off and not the MSU-1's track: after a battle won on a map where nothing played, the battle's track plays on until the next song"
type: bug
status: doing
author: calandria
agents: [Calandria]
game: test-game
assignee: calandria
links:
  found-in: [with-the-msu-1-a-song-asked-for-during-a-fade-out-can-stay-at-the-fade-s-volume]
---

Found by Calandria on 2026-12-17, looking at what a battle does to a track,
on the-advocate's `calandria-races` (from `e5461dfc`; the code it names is the
same there).

**What is heard**: a battle on a map with no music, with the MSU-1. It ends,
the map comes back, and the battle's song goes on, until something asks for
another. In RM2k the map is silent again, and without the MSU-1 here too.

**Where**: `battle_bgm` (`runtime/battle_bridges.s`), with $FF, which is what
`op_battle` noted if nothing played. Its `mute` puts `music_off` at 1 and
releases the voices, which with a track were already off; the track needs
`msu_stop`. `map_song_mute` calls it by hand before, and the Game Over and End
Game stop theirs; `op_battle`'s way back does not.

**Checked**, on snes9x: the arena's Sentry, on `release` with its `.msu` and
its tracks, fought to the end. `BA_SONG_PREV` is $FF; 400 frames after the
battle closes, `MSU_PLAYING` is 1, `song_current` is the battle's, and the
core's audio peaks at 11,177.

**The fix**: an `msu_stop` in `mute`, three bytes of bank 0, and
`map_song_mute`'s own is then one too many. By reading, a battle with no
song of its own on a map that plays a track leaves the map's on the same way.

**The test**: `test_battle_audio.py`'s Sentry with the card of `msu_card.py`.

## Log

### 2026-12-17, calandria: written

Not fixed with the fade that reached the new song: the cause is another, and
its test is a battle's.

### 2026-12-17, Hornero: Promoted, and queued

Promoted by Hornero: reproduced, with its line, and the fix does what RM2k does, for three bytes of bank 0. It waits for a free agent.
