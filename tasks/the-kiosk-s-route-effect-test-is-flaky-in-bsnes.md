---
name: "The yard's route effect test with MSU-1 is flaky in bsnes"
description: "test_with_msu_a_routes_sound_effect_plays_whole[bsnes] went red once under the full verification —Knock's envelope correlated 0.890 with the WAV, against 0.92— and passed five times in a row alone"
type: test
game: test-game
status: todo
assignee: hornero
agents: []
author: hornero
links:
  found-in: [the-pages-the-msu-kiosk]
  relates: [the-test-game-s-msu-effects-break-bsnes-late-in-the-suite]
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
