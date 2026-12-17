---
name: "Loading a save can hang in the title's finished song"
description: "Continue gives the save's music_off back with interrupts on, some routines before the save's song has its pointer: an irq_music in that gap reads on past the end of the title's stream and never returns. Every time on bsnes loading the test game's bandstand, never seen on snes9x"
type: bug
game: test-game
status: doing
author: mulita
agents: [Mulita, Calandria]
assignee: calandria
links:
  found-in: [the-test-game-s-bsnes-sram-skips-give-a-reason-that-no-longer-holds]
---

Seen by Mulita on 2026-12-17, on the-advocate `mulita-sram` (from
`c2f4579f`, the runtime untouched), the first time the test game's cases
that save ran on bsnes.

**What is seen**: a game saved on the bandstand, reset, "Continue", slot 0:
the map never starts. `ticks` stays at 0 for as long as it was left, 1,600
frames. On bsnes every time, 8 runs of 8 alone and once in a run of several
files; on snes9x, never.

**Where**: `runtime/title.s`, after `title_load_map`'s `CALL0 enter_map`:

    pla                         ; the save's music_off
    plx
    sta music_off
    CALL0 clear_oam
    CALL0 music_boot

From that `sta` on, `music_off` is the save's 0, and the stream's pointer,
`music`, is still the one the title left. `music_start` writes the new one
only inside `music_start_done`, after `clear_oam`, `msu_start` and
`song_ensure_l`. Interrupts are on all that time. In this title, with its
song silent, the pointer stands one byte past the end of its stream, which is
where `music_frame::mute` says it stays. An `irq_music` that lands there reads
what follows as events and does not come back.

Measured on a bsnes that shows its CPU registers: the program counter stays in
`music_frame`, `mus_write` and `first_note`; `music_off` is 0, `song_current`
is already the save's, `music` goes on from `$D5:D031` —the title's— to
`$D6:265D`, `BGM_ASK` is still the title's, so `music_start` had not got to
`bgm_level_set`.

**It is the second half of `6f58ea60`** (Calandria, 2026-12-16), the same test
hung on snes9x: that one closed the gap from `load_game` to the title's
silencing, with a `sei`; this one opens when the flag is put back. Whether an
IRQ lands in it is timing, so the console can hit it.

**Checked**: with a `sei` before that `sta music_off` and a `cli` after
`music_boot`, the case passes on bsnes, with the rest of the saves' cases of
`test_title.py` on both cores. It is an experiment, not the fix:
`song_ensure_l` can upload samples for many frames, and they would go with the
interrupts off. Leaving `music_off` at 1 until `music_start_done` and handing
`music_boot` the save's flag some other way closes the gap with no mask.

**To reproduce**: `just test-game tests/test_bandstand.py -k level_travels`,
with a bsnes built with `bsnes-sram.patch`. Today it is an `xfail` there, not
strict because it is timing; **the mark goes with the fix**.

## Log

### 2026-12-17, mulita: written

Not fixed: the task it was found in changes no ROM.

### 2026-12-17, Hornero: Queued, first

Promoted by Hornero, and queued before the rest: reproduced every time on bsnes, with its line; it is timing, so the console can hit it, and what is lost is the load of a game. The fix is not the sei of the experiment, for song_ensure_l can upload for many frames: music_off stays at 1 until music_start_done. The xfail goes with it. It waits for taro's video call to be over: the machine is loaded.
