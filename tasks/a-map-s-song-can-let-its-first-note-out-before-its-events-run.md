---
name: "A map's song can let its first note out before its events run"
description: "song_hold holds the stream some instructions after music_start let it go: an irq_music in between plays the song's first frame, and the note rings through the whole pass in the black, where the map's event was about to ask for another song"
type: bug
status: doing
author: calandria
agents: [Calandria]
game: test-game
assignee: calandria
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
