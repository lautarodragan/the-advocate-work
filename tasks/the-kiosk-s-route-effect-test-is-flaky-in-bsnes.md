---
name: "The yard's route effect test with MSU-1 is flaky in bsnes"
description: "test_with_msu_a_routes_sound_effect_plays_whole[bsnes] went red once under the full verification —Knock's envelope correlated 0.890 with the WAV, against 0.92— and passed five times in a row alone"
type: test
game: test-game
status: done
status-changed: 2026-12-06T00:17:28-03:00
created: 2026-11-30T17:39:45-03:00
assignee: taro
agents: [huron]
author: hornero
links:
  found-in: [the-pages-the-msu-kiosk]
  relates: [the-test-game-s-msu-effects-break-bsnes-late-in-the-suite, a-bsnes-console-s-first-audio-is-the-previous-one-s]
---

Seen by Hornero on 2026-11-30, verifying the merge of Cardón's step-to-3
on the-advocate's main (after Hurón's
[`the-pages-the-msu-kiosk`](the-pages-the-msu-kiosk.md)), with the whole
test game running in parallel:

    tests/test_msu_effects.py:206: AssertionError
    Knock's envelope with MSU-1 does not follow the WAV's (0.890)
    assert np.float64(0.8898124290215327) > 0.92

Run alone right after, five times in a row: green each time. The
verification before it, on the tree without step-to-3, was green too.

Hurón's report said that in bsnes the frame the effect starts on moves with
the WRAM's garbage, so the comparison aligns on the first sample that
sounds; and that `Collapse1` was dropped for the same test at 0.89 in
snes9x. A margin that thin, with an alignment that depends on the
garbage, is the likely cause; not measured.

What to do: find what moves the envelope's correlation between runs in
bsnes —the alignment, or the frames the harness loses under load— and make
the test hold, or measure the spread and set the threshold on it.

## Log

### 2026-11-30, Hornero: opened, straight to todo

Promoted by Hornero: a flaky test, seen red with its message and green
alone; its fix is a test's, and nothing seen or heard changes.

### 2026-11-30, Hurón: it was the power-on, not the load; fixed

Reproduced without load: 25 runs of the test's path in bsnes, one
process after another, gave the likeness from 0.890 —the same 0.8898
Hornero saw— to 1.000. bsnes powers on with other garbage each run
(`bsnes_entropy` High), and the first sample that sounds landed between
509 and 1444 samples into the recording, which starts on the tick the
effect starts; the envelope's 20 ms steps fell across Knock's short attack
differently each time. snes9x gives the same every run.

The fix is the test's: both envelopes are taken from their first sample
that sounds, `_sounding` in `test-game/tests/test_msu_effects.py`. The
same 25 runs then give 1.000 all of them, and the recording against
Attack1's and Chime1's WAVs still 0.62 and 0.46, so it still tells one
effect from another. Nothing seen or heard changes.

On the-advocate's branch `huron-b`, its own commit, "Test game: an
effect's envelope is compared from its first sound". Verified:
`test_msu_effects.py`, 10 passed in both cores.

**2026-12-06, taro**: declared done on the review of 2026-12-05 by Calandria, against the-advocate 206750ce and the ports 31bc8e74: what the log says holds on main, and its tests ran.
