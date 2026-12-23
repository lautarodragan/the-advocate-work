---
name: "LISA: the TV stays on the left in its own room"
description: "With the MSU-1 a song that plays keeps its track, so the TV that starts on the left in the hall of the first house is still on the left in front of it, where the game asks for it in the middle"
type: bug
status: doing
author: huron
game: lisa-the-first
agents: [Hurón, Calandria]
assignee: calandria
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
