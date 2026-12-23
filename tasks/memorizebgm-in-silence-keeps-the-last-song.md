---
name: "MemorizeBGM in silence keeps the last song that played"
description: "MemorizeBGM reads song_current, which a stopped song leaves behind: memorized after a battle on a silent map, PlayMemorizedBGM puts the battle's song on, where RM2k memorizes (OFF) and goes silent"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-17T15:43:03-03:00
author: calandria
game: test-game
assignee: taro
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

### 2026-12-19, Hurón: RPG_RT, and the same state

RPG_RT itself does what easyrpg-player's source says, measured as told in
[the other task](a-song-faded-out-before-a-battle-does-not-come-back-after-it.md):
a silence is memorized as silence, a song a fade cut by its name, and playing
with **nothing memorized yet silences** too, which the ROM did not do either.

`remembered_song` asks `song_named` now, and `(OFF)` or nothing memorized goes
through `battle_bgm`'s silence. Since silence is an answer, the memorized song
has to be right after a load, so it travels in the save with its level, as
RM2k's `memorized_bgm`: Zounds memorizes on maps 2 and 156 and plays it on
178, and Ib on 140 and 150.

In the encore's cases (`test_song_named.py`), on both cores and with and
without the MSU-1: memorizing after a battle over silence, recalling with
nothing memorized, and recalling after a load are red with the tools of before.
The one that is Ib's 140 and 150 —fade, memorize, `(OFF)`, recall— is green
before and after.

**What a port shows of it**: almost nothing. Dooms 2's map 1, whose page 3 of
event 8 teleports to map 45 and plays the memorized song, is the only page with
nothing memorized anywhere in its game. Run in snes9x: the rest of the page
runs before the hero leaves, so what goes silent now is map 1's song during the
24 ticks of the way out, and map 45's `STAIRWAY` starts as before. Whether
RPG_RT runs that command before or after the arrival was not measured.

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

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
