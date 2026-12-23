---
name: "With the MSU-1, the battle's song goes on over a silent map"
description: "battle_bgm's silence turns the SPC700's stream off and not the MSU-1's track: after a battle won on a map where nothing played, the battle's track plays on until the next song"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-17T12:47:11-03:00
author: calandria
agents: [Calandria]
game: test-game
assignee: taro
links:
  found-in: [with-the-msu-1-a-song-asked-for-during-a-fade-out-can-stay-at-the-fade-s-volume]
  found: [a-song-faded-out-before-a-battle-does-not-come-back-after-it, memorizebgm-in-silence-keeps-the-last-song, without-the-msu-1-a-song-the-map-and-the-battle-share-starts-over]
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

### 2026-12-17, calandria: the silence stops the track, and the load of the package does not

On the-advocate `calandria-silent`, from `ab6edc01`: the tests in `7f9d16e3`,
the fix in `06a4c562`.

**The fix written above is not right whole**: `mute` is also what
`battle_audio_load` calls before a package, and an `msu_stop` there cuts a
battle whose song is the map's, which with the MSU-1 goes on into the battle
and back, as `BgmPlay` does. Tried: the track is off for 79 frames on snes9x
and 78 on bsnes, and starts over. So the stop goes on the path of $FF alone,
and `battle_audio_load` calls the SPC700's half, `battle_bgm::mute`.
`map_song_mute`'s own `msu_stop` was one too many and is gone.

The stop is a plain zero in `$2007`, with no bit 2, so nothing is kept to
resume; a song that comes back goes through `msu_start`, which opens its own
track.

#### Each silence

RM2k by easyrpg-player's source, 0.8's `Game_System::BgmPlay`, `BgmStop`.
"Before" is with the MSU-1; without it every row was right already, but the
last three.

| Case | RM2k | MSU-1, before | Now, both | How it is known |
|---|---|---|---|---|
| Battle on a silent map: won, fled from, lost with a handler | silent again | the battle's goes on | silent | test |
| Battle at `(OFF)`, over a map with a song | the map's stops, and comes back from its start | the map's goes on through it | as RM2k | test |
| Victory at `(OFF)` | silent, then the map's | the battle's goes on | as RM2k | test |
| Game Over turned `(OFF)` by a `ChangeSystemBGM` | silent | the song before goes on | silent | test |
| Game Over `(OFF)` in the database | silent | silent: there it is an empty song, which starts | silent | test, after a battle |
| `PlayBGM` of `(OFF)` | silent | silent: an empty song too | silent | played once, no test kept |
| Map whose own song is `(OFF)` | silent | silent: the same | silent | read |
| Inn: its song over, on a silent map | silent | silent: `inn_tick` stops the track itself | silent | read |
| Song faded out before the battle | comes back | the battle's goes on | silent | played once; draft |
| `MemorizeBGM` in silence, then played | silent | the last song plays | the same | played once; draft |
| Battle whose song is the map's | goes on | goes on | goes on with the MSU-1; starts over without it | test; played once without it; draft |

#### The tests

`test_battle_silence.py`, on both cores, each case on the SPC700 and on
`release` with its tracks: 12 red before the fix, all with the MSU-1, and 18
green. Four cases more in the tester's "Music". None of the numbers of the
assignment was used.

#### To hear it

* **Vampires Dawn, map 57, "Shannar Hinrichtung"**: the map is `(OFF)` and
  the Executioner's battle plays `Laughter2`, which has to end with it. This
  game always runs with the MSU-1.
* **Book of Three, map 78, "The Final Showdown"**: the song fades out before
  the Horned King, and his, `celticimprov`, has to end with the battle and
  not go on over the epilogue, into Caer Dathyl.

### 2026-12-18, calandria: the suites, and to testing

The cases moved to the meadow's own song, `08da3abb`: with a second one in
its package every sample of both lost rate, and three cases of
`test_music_package.py` said they looked at nothing.

With the main of that morning merged, `72c601f6`, and the tools of this
branch, all green: `just test`, 38; `just lint`; the test game whole, with
FluidR3_GM, 2015 passed, 7 skipped, 1 expected to fail; the ports' `just
boot`, which builds every game without tracks, 284; ABL's `just tests`, 660
passed, 2 skipped. No golden moved. Main moved again after it, with the
painted maps: over that merge, `just test`, `just lint` and the eight files of
the test game that this reaches or that the merge touched.

**The bytes**: two more free in bank 0, on ABL (1,980 to 1,982) and on the
test game (1,338 to 1,340). Nothing else changes in `just space`.

**Not verified**: how it is heard, on the console or on an emulator, in any
port; the two maps above were found by reading their pages, not by playing.
RM2k's side is easyrpg-player's source, not RPG_RT. The inn on a silent map
with the MSU-1 and a map whose own song is `(OFF)` are read, not run.

**When merging**: `just install advocate` and the games built again, for the
runtime; no opcode, no RAM, no new song.

### 2026-12-18, Hornero: Merged and verified

Merged into main and pushed: the-advocate d7fe4e21, docs 32570072. Run whole on the merged tree, with The Longing Ribbon in: just lint, every game's build with its tracks, the ports' just boot (296 passed), ABL's suite (660 passed) and just test-game (2043 passed).

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
