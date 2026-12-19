---
name: "Without the MSU-1, a song the map and the battle share starts over"
description: "A battle whose song is the one the map plays goes on with it in RM2k, and here with the MSU-1; on the SPC700 the battle's package is uploaded in silence, so the song starts over on the way in and on the way back"
type: bug
status: doing
author: calandria
game: test-game
assignee: huron
agents: [Hurón]
links:
  found-in: [with-the-msu-1-the-battle-s-song-goes-on-over-a-silent-map]
---

Found by Calandria on 2026-12-17, on the-advocate `06a4c562`.

**What is heard**: a scene plays a song, gives it to the battle too with a
`ChangeSystemBGM`, and fights. In RM2k the song goes on into the battle and
out of it: `Game_System::BgmPlay` with the name that plays changes only the
level. Here, without the MSU-1, it is silent while the battle's package goes
up and starts from its beginning, and again on the way back. With the MSU-1
the track goes on.

**Why**: `battle_audio_load` (`runtime/battle_bridges.s`) silences before it
loads, on purpose: `package_load` keeps in place the samples of the song that
plays, and those are the ones to evict. `music_play` then finds `music_off`
at 1 and starts the song.

**Reproduced**: the tester's `battle-with-the-maps-song`, on snes9x without
the MSU-1. `music_off` is 1 for 15 frames on the way in and 46 on the way
back, and each time the stream goes back to its start.

**Where a game does it**, by its pages: ABL's maps 166, 207 and 311; Book of
Three's 22, 26, 31 and 64; Dooms 2's 19, 24 and 64.

**The fix** would be not to silence when the song to come is the one that
plays, and let the load keep its samples where they are. What has to be
measured is whether the battle's effects still fit around them: the samples
pinned where the map's package left them split the ARAM.

## Log

### 2026-12-17, calandria: written

Not fixed with the battle's silence: the cause is another.

### 2026-12-18, Hornero: Promoted to todo

Promoted by Hornero, as research: reproduced and in ten maps, but whether the battle's effects fit around the song's samples has to be measured first.
