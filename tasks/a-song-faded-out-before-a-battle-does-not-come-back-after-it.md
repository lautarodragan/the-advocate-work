---
name: "A song faded out before a battle does not come back after it"
description: "RM2k keeps the name of a song a FadeOutBGM cut, and the way back from a battle plays it again from the start; the ROM notes silence and the map stays silent, and so does the inn"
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

**What is heard**: a page fades the map's song out, waits for it to end and
starts a battle. Back on the map the port is silent. By easyrpg-player RM2k
plays the song again, from its start. The same with the MSU-1 and without it.

**Why**: `Game_System::BgmFade` sets `music_stopping` and leaves
`current_music` as it was, so `Scene_Battle`'s `SetBeforeBattleMusic` notes
the faded song, and `Game_Map::OnContinueFromBattle`'s `BgmPlay` starts it:
the battle's has another name. Only `BgmStop` —a `PlayBGM` of `(OFF)`, a map
whose song is `(OFF)`, the inn's end— writes `(OFF)`. The ROM asks "does
anything play" instead, `music_off` and `MSU_PLAYING`, in `battle_start`
(`runtime/interpreter_shop_and_battle.s`), and notes $FF. `inn_phase`
(`runtime/inn.s`) asks the same and its comment says the silence is meant;
`Scene_Map`'s inn puts back `current_music` too. A fade still under way is
right already: `music_off` is 0 and the song is noted.

**Reproduced**: on snes9x, with and without the MSU-1, a tester's case of
`PlayBGM` `Estro4-2`, `FadeOutBGM` of 500 ms, `Wait` 20 and a battle with the
Wisp: `BA_SONG_PREV` is $FF, and for 360 frames after the battle nothing
plays.

**Not checked**: RPG_RT itself. What is above is easyrpg-player's source.

**Where a game does it**, by its pages:

* Book of Three's map 78, "The Final Showdown": a fade of two seconds and
  two boxes before the Horned King. The epilogue that follows is silent in
  the port.
* The Way's map 47, the fight with Fligg: a fade of two seconds and a box.
* ABL's map 132, "Stage": a fade of two seconds and a box; there a common
  event, 35, is called right after the battle.

**The fix** would be to note the song a fade cut as RM2k does, apart from
silence proper: `song_current` keeps it, and what is missing is telling a
fade's `music_off` from a stop's.

## Log

### 2026-12-17, calandria: written

Not fixed with the battle's silence: the cause is another, it is the same
without the MSU-1, and it changes what is heard in three games.

### 2026-12-18, Hornero: Promoted to todo

Promoted by Hornero: reproduced, and it goes towards RM2k, in three games' scenes. First step: RPG_RT itself under Wine, since what is heard changes and only easyrpg-player's source was read.
