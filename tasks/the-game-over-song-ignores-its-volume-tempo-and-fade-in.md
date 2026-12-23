---
name: "The Game Over's song ignores its volume, tempo and fade-in"
description: "The database gives the Game Over's song a volume, a tempo and a fade-in like any other, and the screen plays it at 100, 100 and none: LISA's is at volume 70, tempo 150 and 3 s of fade-in, Ib's at 1 s of fade-in"
type: bug
status: draft
status-changed: 2026-12-17T00:02:07-03:00
created: 2026-12-17T00:02:07-03:00
author: tijereta
agents: [Tijereta]
links:
  found-in: [a-recording-s-msu-1-track-plays-at-tempo-100]
---

Found by Tijereta on 2026-12-16 while giving each song a track per tempo,
by reading, in the-advocate `b51ee95e`; not heard in either game.

**What happens**: `bgm_level_reset`, in `runtime/bgm_level.s`, starts the
battle's and the victory's slots of `SYS_SONGS` at the database's level
—`BA_SONG_GAINS` and the rest, which the converter writes— and the Game
Over's at constants: `$8080`, `$0100` and no fade-in, "as written, as the
screen always played it". So the screen plays `gameover_music` at volume
100, tempo 100 and without fade-in, until a `ChangeSystemBGM` gives it
another level.

**What RPG_RT does**: plays the `Music` whole, easyrpg's
`Scene_Gameover::Start` with `GetSystemBGM(BGM_GameOver)`.

**Who asks for it**, counted over every port's database: LISA: The First,
`se-torrent` at volume 70, tempo 150, 3000 ms of fade-in; and Ib, `doll`
with 1000 ms. Every other game's is at 100 and 100 with none.

**The fix**: the converter writes the song's level next to
`SONG_GAME_OVER` as it does for `BA_SONG`, and `bgm_level_reset` copies it.
And `other_asks`, in rm2k-snes-audio's `stage.rs`, stops counting the
song as asked for at 100 and takes its tempo, so its MSU-1 track is at
it: `se-torrent`'s would be at 150. It was left out of that task because it
also changes what is heard without the MSU-1.
