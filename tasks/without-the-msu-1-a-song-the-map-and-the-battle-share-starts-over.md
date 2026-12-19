---
name: "Without the MSU-1, a song the map and the battle share starts over"
description: "A battle whose song is the one the map plays goes on with it in RM2k, and here with the MSU-1; on the SPC700 the battle's package is uploaded in silence, so the song starts over on the way in and on the way back"
type: bug
status: queued
author: calandria
game: test-game
agents: [Hurón]
assignee: hornero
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

### 2026-12-19, Hurón: the research: the battle's effects fit around the song, everywhere

**They fit in the ten maps, on the way in and on the way back, so nothing
heard has to be paid.** Measured on the thirteen ports at their main
`6d930cd5`, with the-advocate `2dd054ec`.

**How**: the ROM's own placing —first fit from `ARAM_DATA`, around the samples
that do not move, `place_sample`— run outside the console over the tables of
each port's `release`. In the test game it gives the six addresses the ROM
gives, on both cores. Where a song's samples are depends on what played
before, so each map's package was laid out from empty, with the song first,
and after every song of every package of the game; then the battle's effects
around them, and the map's package around them on the way back.

| map | song | song, bytes in samples | the battle's effects | free with both | layouts | left out, way in | left out, way back |
|---|---|---|---|---|---|---|---|
| ABL 166 | `Illusion` | 21,384 in 13 | 30,987 | 11,264 | 84 | none | one sample, after one song |
| ABL 207 | `deathmod` | 3,645 in 2 | 30,987 | 29,003 | 79 | none | none |
| ABL 311 | `T_AVGFighter_KyaraSelect` | 25,308 in 23 | 30,987 | 7,340 | 85 | one effect, after one song | none |
| Book of Three 22 | `falls` | 32,823 in 12 | 14,832 | 16,292 | 49 | none | none |
| Book of Three 26 | `dowds` | 10,386 in 5 | 14,832 | 38,729 | 42 | none | none |
| Book of Three 31 | `talisn` | 11,709 in 5 | 14,832 | 37,406 | 43 | none | none |
| Book of Three 64 | `curs2` | 17,037 in 7 | 14,832 | 32,078 | 49 | none | none |
| Dooms 2 19 and 24 | `everlasting battle with jack` | 2,754 in 3 | 14,706 | 46,127 | 61 | none | none |
| Dooms 2 64 | `boss theme` | 20,061 in 8 | 14,706 | 28,820 | 66 | none | none |

The two that leave something out need a song of another part of the game
playing right before the scene's: `jackalstg2` of package 82 into ABL's 311,
`Escape_NewYork` of package 1 into its 166. From the map's own package, laid
from empty or with the song first, nothing is left out.

**The thirteen ports**: a page that fights with the song that plays was looked
for in all of them again, and they are these ten, and ABL's 105 perhaps
—`lf-st5`, if another of its pages put it on—, which fits too. Seven have no
battles. Of the 64 pairs of a map and a song its package shares with the
battle's, in the six that do, all fit, both ways.

**The fix, tried on the test game** and taken out: `battle_start` asks
`song_playing` of the song to come, before each of its two loads, and if it is
on skips the silence of `battle_audio_load`; `package_load` already keeps in
place what plays. In `battle-with-the-maps-song`, on both cores, the song is
never off and its stream never goes back, its sample stays where it was, and
the battle's six effects and the map's are all up. It is a dozen instructions in
bank 0.

**What it has to carry besides**: when the load leaves something out
—`PKG_PARTIAL`—, silence and load again as today, so that the two cases above
lose nothing: the song starts over there, as it does now in all. And
`song_playing` says no to a song fading out, which RM2k starts over too.

Left for whoever does it: it is mechanical, and there is nothing to ask taro.

### 2026-12-19, hornero: Queued: the fix

The research left nothing to ask: the effects fit, and the fix is tried and
described above. It waits for the same merge.
