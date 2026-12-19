---
name: "MemorizeBGM in silence keeps the last song that played"
description: "MemorizeBGM reads song_current, which a stopped song leaves behind: memorized after a battle on a silent map, PlayMemorizedBGM puts the battle's song on, where RM2k memorizes (OFF) and goes silent"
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

**What is heard**: on a map where nothing plays, after a battle, a page
memorizes the song, plays another, and plays the memorized one: the battle's
song starts. In RM2k, by easyrpg-player, `current_music` is `(OFF)` by then,
and playing it is `BgmStop`: silence. The same with the MSU-1 and without it.

**Where**: `remembered_song` (`runtime/remembered_place_and_song.s`) notes
`song_current`, and only its high byte says "none". Nobody writes it when
`battle_bgm` or `inn_tick` silence the music: `music_off` does. The other
half is in its comment: playing with nothing memorized does nothing, where
RM2k would silence, because no page did that when it was written.

**Reproduced**: on snes9x, with and without the MSU-1, a tester's case of a
battle with the Wisp on the meadow, `MemorizeBGM`, `PlayBGM` `Estro4-2`,
`Wait` 30 and `PlayMemorizedBGM`: `song_current` ends at the battle's
`Rv540-1`, and it plays.

**Not to be broken**: a song a `FadeOutBGM` cut is memorized with its name in
RM2k, and today here too: Ib's map 140 fades, memorizes and plays `(OFF)`,
and its map 150 plays the memorized one.

**Which game shows it**: none known. ABL, Ib and Zounds use `MemorizeBGM`;
none was found to do it in silence, and it was not looked for beyond the
pages that name it.

## Log

### 2026-12-17, calandria: written

Not fixed with the battle's silence: it is the same without the MSU-1, and
the cause is what `song_current` says in silence.

### 2026-12-18, Hornero: Promoted to todo

Promoted by Hornero: reproduced, and RM2k silences. In no game known, so after the rest.
