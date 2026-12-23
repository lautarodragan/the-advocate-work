---
name: "The pitch-versions test sees pitches past 14 bits on bsnes"
description: "test_the_pitch_is_the_bank_s_times_the_version_s_factor[bsnes] fails about one run in five with a pitch no voice can hold (17896, 40594, 63539): flaky, on main, not on snes9x so far"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-07T07:43:06-03:00
author: hornero
assignee: taro
agents: [Aguará]
links:
  relates: [the-pitch-of-a-sample-version-by-shifts-is-not-tested]
  found: [a-sound-effect-s-voice-gets-garbage-registers-back]
---

CI went red on the-advocate `bd3c98af` (run 47792585214), only on
`test-game/tests/test_msu_versions.py::test_the_pitch_is_the_bank_s_times_the_version_s_factor[bsnes]`:

    entry 5, version 1 (factor 4911/4096): pitches [17896] that are not
    the bank's [1432, 1804, 1911, 2145] times it

Run alone ten times on the same main, from `test-game/` with `pytest
"tests/test_msu_versions.py::…[bsnes]"`: 2 failed —entry 4 with 63539,
entry 5 with 40594—, 8 passed. Locally the whole suite had passed on the
same tree a few hours before. The merge it went red on touched nothing of
`runtime/`, `test-game/` or the audio crates (`git diff --stat c4f19082
bd3c98af`), so it is older than that.

Every bad value is past `0x3FFF`, which a voice's pitch register cannot
hold: garbage, not a wrong factor. The test (`_pitches`) reads
`MUS_SHADOW` once a frame, 16 bytes per voice, pitch at +2/+3 and SRCN at
+4. Two readings to tell apart: the shadow holds uninitialised WRAM for a
voice (bsnes starts WRAM with garbage, snes9x with zeros —AGENTS.md, "The
rule that holds everything up"—), or the frame ends between the two
bytes' writes. `git blame` first: the test came with `5e6839bf`.

## Log

### 2026-12-07, Hornero: opened in todo

A flaky test with a clear fix to find: nothing seen or heard changes.

### 2026-12-07, Hornero: seen again in CI

CI run 47946458210 on the-advocate 9e3ccbec (Mulita's flight merge) went red only on `test_the_pitch_is_the_bank_s_times_the_version_s_factor[bsnes]`: entry 2, version 0, pitch 64532 (0xFC14, above 14 bits again). The same merged tree passed locally. Nothing else in the run was red.

### 2026-12-08, Hornero: two in three, run alone

On the merged tree of Calandria's object layer (the-advocate 916dfa94), the bsnes case failed in the full test-game run, and then in 2 of 3 runs of the test alone. It seems more frequent than before, but the change does not touch the MSU, and CI already saw it on 9e3ccbec, before the merge. Not bisected.

### 2026-12-08, Hornero: seen again

Red again in the full test-game run on the merged tree of Calandria's letters (the-advocate d5f62523).

### 2026-12-08, Hornero: red in CI again; taken

CI run 48015834205 on d5f62523 red only on this case (entry 1, version 0, pitch 39185). It now fails on most runs, locally and in CI, so it hides real reds: taken now.

### 2026-12-08, Aguará: the garbage is a silent voice's shadow, read by the test

Worktree `~/scratch/aguara/pitch/the-advocate`, branch `aguara-pitch` from
d5f62523; test game built there with the global tools (same commit).

`git blame`: `_pitches` is as `5e6839bf` wrote it, reading all eight voices
of `MUS_SHADOW` every frame. `MUS_SHADOW` is never zeroed, on purpose:
`music_clear` zeroes from `MUS_WAIT` on, and `mus_write` writes a voice's
first note "without looking" (V set by `first_note`) because "the cache
starts with whatever was left". `MUS_VIEWS` says which voices have had a
note since the song started; `voices_refresh` and `test_bandstand.py`'s
volume checks already filter by it.

#### The RAM at the failing frame

A probe (a throwaway copy of the case, bsnes, six boots) dumped, for every
frame and voice whose pitch was not expected, the voice, `MUS_VIEWS` and
its ten shadow bytes. Two of six boots had them, every frame of the 600:

    voice 4, SRCN 4, pitch 57949, MUS_VIEWS 3 (voices 0 and 1), not viewed
    voice 7, SRCN 7, pitch 45213, MUS_VIEWS 3, not viewed

Every bad pitch was on a voice the bandstand's song never played: garbage
WRAM whose SRCN byte happened to be an entry the bandstand plays. The
other four boots' garbage SRCNs were not, so they passed. Same garbage
in the bank's boot went into `expected`, which only widened it.

#### Not a torn read

Filtering by `MUS_VIEWS`, 20 boots (10 per core, 600 frames each): no
unexpected pitch, and every (SRCN, pitch) pair of a viewed voice also held
on the frame before it, so not one was seen only once —what a frame ending
between a note's PITCH and SRCN writes would leave—. The sets are the same
on both cores and every boot: SRCN 3, 4, 5, 6 with 8, 5, 4, 4 pitches, all
four with a version of their own.

#### Not a ROM bug

The silent voices' shadow is never sent while the music owns them:
`voices_refresh` skips them, the first note rewrites all five registers.
The one place that sends it is `se_extras_before` (msu_effects.s), which
gives a voice back its eight registers from the shadow when a sound effect
on it ends, without looking at `MUS_VIEWS`: on a voice the song never
played that writes garbage to a keyed-off voice, inaudible. Left as a
draft, `a-sound-effect-s-voice-gets-garbage-registers-back`.

#### Red before

The case alone, 10 runs on bsnes at d5f62523: 9 passed, 1 failed (entry 1,
version 0, pitch 56566).

### 2026-12-08, Aguará: the test reads only the voices the song played: 20 of 20 green

the-advocate `dcc70de8` on `aguara-pitch`: `_pitches` in
`test-game/tests/test_msu_versions.py` skips the voices not in
`MUS_VIEWS`, read the same frame as the shadow. Only the test changes;
nothing to install when merging.

- The case alone, 20 runs on bsnes: 20 passed (before, 9 of 10).
- Still catches a wrong factor: a throwaway test that monkeypatched
  `_factor` to give 64/4096 more for every entry with a version failed on
  both cores, "entry 3, version 1 (factor 4990/4096): pitches [1027, 1088,
  1294, 1453] that are not the bank's [854, 905, 1016, 1076] times it".
- It is also tighter than before: the bank's boot no longer adds its own
  garbage pitches to what is expected.

What it does not cover: a frame ending between a note's PITCH and SRCN
writes would pair a new pitch with the old SRCN. Not seen in 20 boots
(every played voice's pair held two frames), and the IRQ is on line 112,
so it needs a music frame a hundred lines long; if it ever shows, the
answer is requiring each pair on two consecutive frames, which here drops
nothing.

A draft for the one place the runtime sends a silent voice's shadow to the
DSP: [`a-sound-effect-s-voice-gets-garbage-registers-back`](a-sound-effect-s-voice-gets-garbage-registers-back.md).

### 2026-12-08, Aguará: the chain green; to testing

On the-advocate `dcc70de8` (main had not moved from d5f62523, so no merge):

- `just test`: green.
- `SOUNDFONT=…/FluidR3_GM.sf2 just lint`: green, with this worktree's
  `just install-local .local-tools advocate` (the lint refuses the global
  tools from another checkout; the runtime is d5f62523's).
- `just test-game`: 1610 passed, 52 skipped, 1 xfailed.
- No crate and no `runtime/` touched: no `crate-test`, no ports' build,
  boot or ABL suite. Nothing to install when merging.

### 2026-12-08, Hornero: merged and verified

Merged in the-advocate as the merge of aguara-pitch on d5f62523. Verified on the merged tree: just test, and just test-game 1610 passed with no red, the bsnes case included. Only a test changed: nothing to rebuild or deliver.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
