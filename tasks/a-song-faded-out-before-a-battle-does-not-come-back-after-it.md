---
name: "A song faded out before a battle does not come back after it"
description: "RM2k keeps the name of a song a FadeOutBGM cut, and the way back from a battle plays it again from the start; the ROM notes silence and the map stays silent, and so does the inn"
type: bug
status: testing
status-changed: 2026-12-19T14:28:53-03:00
created: 2026-12-17T15:43:03-03:00
author: calandria
game: test-game
assignee: taro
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

### 2026-12-19, Hurón: RPG_RT plays it again

The 2000 `RPG_RT.exe` under Wine, on the test game with a page that runs the
cases one after the other, and a `Harmony.dll` that writes down each call and
passes it to the real one. What it asks for, with its seconds:

| case | what RPG_RT calls |
|---|---|
| a fade of 500 ms, 2 s, a battle | `PlayMusic` the battle's; on the way back, **`PlayMusic` the faded one**, at its volume |
| a fade of 3 s, the battle at once | the same |
| `(OFF)`, a battle | on the way back, `StopMusic` |
| a fade, 2 s, the inn | `StopMusic`, and **`PlayMusic` the faded one** |
| a fade, 2 s, a save; then the save loaded | **`PlayMusic` the faded one**: its name is in the `.lsd` |
| a fade, 2 s, `MemorizeBGM`, another, `PlayMemorizedBGM` | `PlayMusic` the faded one |
| a battle over silence, `MemorizeBGM`, another, `PlayMemorizedBGM` | `StopMusic` |
| `PlayMemorizedBGM` with nothing memorized | `StopMusic` |

So it is easyrpg-player's reading, and the save is one more that this task did
not name.

### 2026-12-19, Hurón: fixed, with the inn and the save

`song_current` keeps the name of the song that is on, whatever sounds, and its
high byte at $FF is `(OFF)`, which only what RM2k does with `BgmStop` writes.
`song_named` (`runtime/bgm_level.s`) asks it, for the battle, the inn and the
save. `saved_music_off` goes: **saves of before stop loading**.

On the test game's new map 600, the encore, with and without the MSU-1 and on
both cores (`test_song_named.py`): the battle, the night and the load are red
with the tools of before; the battle after `(OFF)`, green before and after.

**Where it is heard**, by the pages with a fade and then a battle with no
`PlayBGM` between, over the thirteen ports: Book of Three's map 78, The Way's
47, ABL's 132, and Vampires Dawn's 94 and 455 —Sir Esthir—, 207 and 413. An inn
after a fade: Book of Three's 53, 62, 63 and 80, where a `PlayBGM` comes right
after, so the song before is asked for and replaced in the same page. In any
game, a save made after a fade.

### 2026-12-19, Hurón: heard in a port

Book of Three's map 78 played from the race's last fight to the epilogue, in
snes9x: the fade on tick 9423, silence from 9542, and after the battle
`Caught_a_Lite_Sneeze_4_MS` starts again on 9753, with the tracks and without
them; with the tools of before nothing did. Before and after, in
`/shared/audio/2026-12-19-a-song-that-faded-out/`.

### 2026-12-19, Hurón: to testing

On the merged tree, the-advocate at main `4dd5b901` and the ports at `6d930cd5`:
`just lint`, `just test` (41), `just rust-test` (1584), `just test-game` (2423
passed, 7 skipped, 1 xfailed), the thirteen builds with `TRACKS=1`, `just boot`
(326) and ABL's suite (660 passed, 2 skipped), with no golden changed.
`advocate compare` says nothing here: the runtime changes in every cartridge.

**To install when merging**: `advocate`. Saves of before do not load.

### 2026-12-19, hornero: Merged

the-advocate `cfb7038f`, ports `69c98489`, with the whole verification
green on the merged tree: boot 326, A Blurred Line 660, the test game 26
2423.
Saves of before do not load. Not in the builds delivered on 2026-12-19.
