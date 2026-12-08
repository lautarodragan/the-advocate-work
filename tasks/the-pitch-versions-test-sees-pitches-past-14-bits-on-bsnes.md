---
name: "The pitch-versions test sees pitches past 14 bits on bsnes"
description: "test_the_pitch_is_the_bank_s_times_the_version_s_factor[bsnes] fails about one run in five with a pitch no voice can hold (17896, 40594, 63539): flaky, on main, not on snes9x so far"
type: bug
status: doing
author: hornero
assignee: aguara
agents: [Aguará]
links:
  relates: [the-pitch-of-a-sample-version-by-shifts-is-not-tested]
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
