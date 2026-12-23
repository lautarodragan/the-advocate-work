---
name: "Loading a save can hang in the title's finished song"
description: "Continue gives the save's music_off back with interrupts on, some routines before the save's song has its pointer: an irq_music in that gap reads on past the end of the title's stream and never returns. Every time on bsnes loading the test game's bandstand, never seen on snes9x"
type: bug
game: test-game
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-17T08:19:57-03:00
author: mulita
agents: [Mulita, Calandria]
assignee: taro
links:
  found-in: [the-test-game-s-bsnes-sram-skips-give-a-reason-that-no-longer-holds]
  relates: [a-map-s-song-can-let-its-first-note-out-before-its-events-run, with-the-msu-1-a-song-asked-for-during-a-fade-out-can-stay-at-the-fade-s-volume]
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

### 2026-12-17, Calandria: Where the gap was, and the fix

**The gap is `clear_oam` and nothing more.** `music_boot` is a `sei` around
`music_boot_done`, so `song_ensure_l`'s upload already goes with interrupts
off on a load; the IRQ fits from `title.s`'s `sta music_off` to that `sei`.
`BGM_ASK` still being the title's, as Mulita measured, agrees. So the `sei` of
the experiment would not have masked anything new; the flag is still the
better fix, since with a mask it goes on saying that a stream plays when none
does.

**The fix**, the-advocate `1fff9ec9`: a saved game's flag is a variable of its
own, `saved_music_off`, in the same byte of the save. `load_game` no longer
writes `music_off`, `title.s` neither keeps nor gives it back, `music_boot`
reads the new one, and `save_game` stops putting `music_off` at 0 while it
copies, which is what it had its `sei` for. **`music_off` reaches zero only in
`music_start_done`**, which writes the pointer and `song_current` with
interrupts off.

**The pointer past the end stays**: of the two ways, the flag. Putting it back
on the `OP_END` costs some ten bytes of bank 0 —the bank has to come down with
it— and does not close the class: with an MSU-1 track the stream may never
have started, and `music` is then what the RAM came with.

**The tests**, red before:

* `test_irq_while_loading.py`, in the test game: each call of the title's way
  into the game goes through a stub that takes an `irq_music` there, only if
  interrupts are on. With the MSU-1 and without, on both cores: the four hung
  at `clear_oam`, snes9x too.
* `tests/test_music_off.py`, at the root: nothing but `music_start_done`
  writes a `music_off` that can be zero, and the save does not carry it. It
  named the three places, and `save_table`'s line.
* Mulita's `xfail` is gone.

### 2026-12-17, Calandria: The other places that write music_off, music or song_current

* **`music_start_level` with a track**: it wrote `song_current` two
  instructions before its `sei`, so an IRQ ran the previous stream with the new
  index. The same cause, fixed (`f52612e5`), at no cost: the same instructions
  in another order. No test lands an IRQ there; closed by reading.
* **The boot**, with a save and no title: interrupts are off until after
  `music_boot`. But `package_load` read a `music_off` nobody had written, or the
  save's, and pinned the samples of a song that was not playing. It is put at 1
  now, with a title or without.
* **"New Game"**: the same gap as the load, with the title's own flag; closed
  with it.
* **A load from the menu**: there is none. `load_game` is called by the boot
  and by the title.
* **`save_game`**: it was under a `sei`; it writes `music_off` no more.
* **The Game Over's and End Game's way back**: `jml reset`, which starts with
  `sei`, and the boot silences before the `cli`. `ending_fade` writes the fade
  under a `sei`. Clean.
* **The return from a battle**, `battle_bgm`, **the inn's end** and
  `song_ensure`: they silence under a `sei` and start through `music_play`.
  Clean.
* **A memorized song**: it only reads, and plays through `music_play`. Clean.
* **`ChangeSystemBGM`**: it writes `SYS_SONGS`, which no IRQ reads. Clean.
* **The end of a stream**, `music_frame`'s `lap`: inside the IRQ. Clean.
* **Any `PlayBGM`**: `bgm_level_set` leaves the new level some instructions
  before the new song, so the one going out can play a frame at the new one's
  volume and tempo. The stream and its index agree, so nothing is misread. Left
  as it is.
* **The pass in the black**: `song_hold` comes after the start, and the map's
  first note can get out. Another cause: the draft
  `a-map-s-song-can-let-its-first-note-out-before-its-events-run`.
* **A song asked for over a fade-out, with the MSU-1**: the fade can land on
  the new track. Another cause: the draft
  `with-the-msu-1-a-song-asked-for-during-a-fade-out-can-stay-at-the-fade-s-volume`.

### 2026-12-17, Calandria: Verified, ready to merge

On the-advocate's `calandria-load` (`12f30fad`), from `42b91398`; the ports
(`5721da40`) and the book need no change. With its tools:

* `just test`: 38 passed. `just lint`: green.
* `just test-game` with FluidR3: 1948 passed, 7 skipped, 1 xfailed.
* `just build` of the eleven other ports without tracks, and `just boot`: 282
  passed.
* ABL's `just tests`: 660 passed, 2 skipped. No golden moved.

**The bytes**, the same on ABL and the eleven ports against `5721da40`'s
builds: `$C1` (FAR3) gains 18 —Zounds goes from 3 free to 21—, `BSS` loses 1,
bank 0 does not change.

**Not verified**: nothing on the console. No test lands an IRQ between
`song_current` and the old `sei` of `music_start_level`.

To install when merging: `just install advocate`, for the runtime.

### 2026-12-17, Hornero: Merged and verified

Merged into main and pushed: the-advocate e5461dfc; nothing in the ports or the book. The merged tree is the same as Calandria's branch, so her runs hold: just test, just lint, just test-game with FluidR3 (1948 passed), the ports' just build and just boot (282 passed) and ABL's suite (660 passed). Not tried on the console. Not in the builds delivered on 2026-12-17, which are of eb11b58d.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
