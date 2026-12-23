---
name: "LISA: the TV stays on the left in its own room"
description: "With the MSU-1 a song that plays keeps its track, so the TV that starts on the left in the hall of the first house is still on the left in front of it, where the game asks for it in the middle"
type: bug
status: testing
status-changed: 2026-12-23T09:15:00-03:00
created: 2026-12-19T13:56:55-03:00
author: huron
game: lisa-the-first
agents: [Hurón, Calandria]
assignee: taro
links:
  found-in: [with-the-msu-1-a-song-s-balance-is-ignored]
---

Found by Hurón on 2026-12-19, on the-advocate `1c160311`, the branch that gives
a song a track per balance. Before it the TV was in the middle everywhere.

**What is heard**: in the first house the TV is heard before it is seen. The
hall asks for `TV` at volume 50 and balance 10, the corridor at 80 and 10, and
stepping into its room at 100 and 50, on the same song, which goes on. In RM2k
it is on the left until that door and in the middle past it. With the MSU-1 the
volume follows, and the side does not: it is the track's, and the MSU-1 cannot
change tracks without starting over
([the divergence](https://lautarodragan.github.io/the-advocate-docs/divergences/a-song-that-plays-keeps-its-track-with-msu-1.html)).
On headphones the TV is in one ear for as long as one sits in front of it.

**Where**: map 1, events 1, 5, 6 and 8 at 10, and event 9, at (73, 57), at 50.
It is the only song of the thirteen ports asked for at more than one balance.
`TV` is an MP3: without the MSU-1 nothing plays.

**How to see it**: from the start, walk to the bedroom's door, the hall's and
the TV's room. The RMS of each side in each place is in the log of
[the balance's task](with-the-msu-1-a-song-s-balance-is-ignored.md).

## Comments

### 2026-12-19, Hurón: a question for taro

LISA's TV is on the left in the hall and the corridor, and the game puts it in
the middle as one walks into its room. With the MSU-1 the side is in the track,
and changing tracks starts the song over. What should it do at that door?

1. **Start over at the door**: the TV is on its side in the hall and in the
   middle in its room, as in RM2k, but the broadcast starts again each time
   that door is crossed, with the two seconds of fade-in the game asks for
   there. Only for the songs a project names; LISA would name `TV`.
2. **In the middle everywhere**: as it was until now. Right in the room, wrong
   in the hall and the corridor, and it never jumps. A project names the songs
   whose balance is left out.
3. **On the left everywhere**: what the branch does, with nothing more to
   write. Right in the hall and the corridor, wrong in the room.

I recommend 1: it is one door, the TV is a broadcast and not a tune, and the
scene is about walking towards it. You found starting over unlistenable on
Vampires Dawn's escape, but that was music, ten times in a row. If it bothers
here too, 2 before 3: the room is where one stays.

### 2026-12-19, taro: a comment

> You're right, this one is probably better overall with a restart and proper panning. Let's do (1).

### 2026-12-19, hornero: (1): it starts over at that door

Noted: at the door the track starts over, with the side the game asks for, and only for the songs a project names. LISA will name `TV`, so nobody else's music restarts.

It waits with the rest, since we're launching nothing new for now. Until then the port has it on the left in the room too.

## Log

### 2026-12-19, huron: written

Measured in the port, walking from the start of the game.

### 2026-12-19, hornero: Decided: start over, for the songs a project names

taro chose (1) on 2026-12-19. To todo; not started.

### 2026-12-23, Calandria: at the door it starts over in the middle

From the-advocate `249556c3` and the ports `08d83f38`; on `calandria-tv` in the
three repos.

**The key**: `[music] balance_starts_over`, a list of the game's songs. LISA
names `TV`. Asked for at another balance while its track plays, such a song
starts over on that side with the fade-in asked for, by a `PlayBGM` or as the
song of the map being entered; another volume or tempo alone starts nothing
over. A name nothing in the game plays stops the build; one played at a single
balance is a warning, and does nothing. Without the MSU-1 nothing changes.

**Where**: `song_playing`, in `runtime/bgm_level.s`, which every way of asking
for a song goes through. 40 bytes of `FAR4` and a byte per song in the data
banks, only in a cartridge that carries one of the songs: `.ifdef
SONGS_STARTING_OVER`. No opcode, no RAM. Of the other games, the eleven
besides A Blurred Line were compared, before merging `7dcdd9d5`: byte for byte
the ones of before, but for the build's id.

**LISA, walked from New Game in snes9x**, the RMS of each side over four
seconds:

| where | asked for | before, left and right | now |
|---|---|---|---|
| the hall | 50 at 10 | 864, 56 | 864, 56 |
| the corridor | 80 at 10 | 3196, 196 | 3196, 196 |
| the TV's room | 100 at 50 | 6947, 358 | 3406, 3430 |

The room's two are different moments of the broadcast. The walk, before and
after, to hear: `/shared/audio/2026-12-23-lisa-tv/`.

**The tests**, red before: the listening room and the den, maps 840 and 841 of
the test game, `test_msu_balance_starts_over.py`, on both cores; and
`tests/test_lisa_tv.py` in the ports, the walk with a tone for each track. The
test game names `Estro5-1`, which not every cartridge carries, so that the
runtime is assembled with this and without it. The red was seen with
`Estro6-1`, the song the maps played first.

### 2026-12-23, Calandria: to testing

On the-advocate `e9625b73`, with main at `7dcdd9d5`, and the ports `7749a2ca`:
`just test` (41), `just lint`, `just rust-test` (1694), `just test-game` (2679
passed, 8 skipped, 1 xfailed), the ports' `just build` and `just boot` (642)
and ABL's suite (660 passed, 2 skipped). No golden changed.

`lint` has 2,324 bytes of `FAR4` left with this in it.

**To install when merging**: `advocate`. LISA's tracks are the ones it had.
This adds no RAM; saves of before were not tried. Not heard: bsnes and the console play LISA's walk only
through the engine's tests; the walk is in snes9x.

### 2026-12-23, hornero: In main

the-advocate `e9625b73`, ports `7749a2ca`, fast-forwards on the trees Calandria ran whole.
