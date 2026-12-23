---
name: "A map's song can let its first note out before its events run"
description: "song_hold holds the stream some instructions after music_start let it go: an irq_music in between plays the song's first frame, and the note rings through the whole pass in the black, where the map's event was about to ask for another song"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-17T11:07:07-03:00
author: calandria
agents: [Calandria]
game: test-game
assignee: taro
links:
  relates: [loading-a-save-can-hang-in-the-title-s-finished-song]
---

Found by Calandria on 2026-12-17, on the-advocate `42b91398`, reading every
place an `irq_music` can land in a half-written state.

A map with a song of its own whose event asks for another has to sound only
the event's: `song_hold` (`runtime/enter_map.s`) holds the map's stream from
its start until the pass in the black is over. But it is called **after**
`music_start`, which leaves with `music_off` at 0 and interrupts on:

    jsl f:bgm_level_here
    jsr music_start
    jsl f:song_hold

An IRQ between the two runs the first frame of the map's song, with its
notes keyed on, and then the stream is held with them sounding. On the test
game's overture the hold lasts 30 frames, half a second.

**Checked**: with an IRQ forced at the call to `song_hold` (`forced_irq.py`,
in the test game's tests, from `load_requested::on` to
`load_requested::made`), it finds `music_off` at 0, on snes9x and on bsnes.
In a run without forcing it did not happen: in `load_requested` the gap is a
few instructions, so it is timing. **Coming from the title it is wider**: the
whole `music_boot` goes with interrupts off, so if it uploads the song's
samples the IRQ is already waiting and comes in as soon as they go back on,
before `title_arrival`'s `song_hold`. That one is read, not seen.

With an MSU-1 track it is the same for an instant: the track starts in
`msu_start` and `song_hold` pauses it.

**The fix**: `SONG_HELD` at 1 before the start, and the track's pause after it
as now. `music_tick` already asks for it, and the previous song is silent by
then. It does not change what is meant to be heard.

**The test**: `test_the_maps_song_does_not_sound_while_its_events_run`, of
`test_pass_in_the_black.py`, with the IRQ forced there.

## Log

### 2026-12-17, calandria: written

Not fixed with the load that hung: the cause is another, a hold that comes
late, and what is lost is a note.

### 2026-12-17, Hornero: Promoted, and taken

Promoted by Hornero and taken at once: reproduced on both cores with the IRQ forced, the cause has its line and the fix is written, and nothing that is meant to be heard changes. By Calandria, who has just been in this code.

### 2026-12-17, Calandria: The test, red before, and the fix

`test_song_hold.py` forces the IRQ at each call of the way into the overture,
from another map and from the title, with the MSU-1 and without. Before the
fix the eight were red on the two cores, the title's gap too, which had only
been read: the IRQ at the call to `song_hold` found the song on and not held,
and with a track, the track playing.

`SONG_HELD` goes to 1 before the start, and **the track starts paused**, so
nothing of it is heard: `msu_track_on` writes `$2007` without the play bit
when the song is held, and `black_pass` gives it. On the boot and the title
the hold is `music_boot`'s own, which both go through.

**Who lets go**: `song_hold` is called in two places, and both end in
`black_pass`. A `Teleport` in it loads the next map and has its own pass, and
when there are no jumps left it lets go there; what would leave the map
—battle, shop, save, menus, Game Over— waits for the map to show
(`scene_waits`); and the boot clears it. No path keeps a map silent. The pass
lets the track go with interrupts off: a `FadeOutBGM` of the events that ended
right there would have had its track back.

**Nothing is lost**: the bandstand's track, which no event changes, is
compared with its `.pcm` from the first sample that sounds, one second. In
the source of the FX Pak's firmware (`src/msu1.c`) and of Mednafen, a paused
start waits at the track's start; neither was run.

### 2026-12-17, Calandria: Verified, ready to merge

Both fixes together, on the-advocate's `calandria-races` (`5be00756`, from
`e5461dfc`); the ports (`5721da40`) change nothing; the book has one line of
`internals/audio.md`, `e566607`. With its tools:

* `just test`: 38 passed. `just lint`: green.
* `just test-game` with FluidR3: 1972 passed, 7 skipped, 1 xfailed, the last
  two as before.
* `just build` of the eleven other ports without tracks, and `just boot`: 282
  passed.
* ABL's `just tests`: 660 passed, 2 skipped. No golden moved.

**The bytes**, the same on ABL and the eleven ports: bank 0 gains 12 free,
`$C1` (FAR3) 4 —Zounds goes from 21 to 25—, and FAR4 loses 19, where the
tightest has 8,408 left.

**Not verified**: nothing on the console, nor on Mednafen. The fade that ends
inside the pass, for which `black_pass` masks the IRQ, has no test.

To install when merging: `just install advocate`, for the runtime.

### 2026-12-17, Hornero: Merged and verified

Merged into main and pushed: the-advocate 42dbba16, docs a9844850; nothing in the ports. The merged tree is Calandria's branch's, so her runs hold: just test, just lint, just test-game with FluidR3 (1972 passed), the ports' build and just boot (282 passed) and ABL's suite (660 passed). Not tried on the console.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
