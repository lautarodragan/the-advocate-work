---
name: "The pages: an MSU-1 kiosk"
description: "ABL's seven MSU-1 cases (effect-after-fade, effect-of-quality, song-hzstream, song-requested-two-times, song-that-low, three-effects, sound-in-route) become a test game place whose songs and effects have PCM tracks in its .msu"
type: test
game: test-game
status: done
status-changed: 2026-12-06T00:17:28-03:00
created: 2026-11-30T14:54:14-03:00
assignee: taro
agents: [huron]
author: hornero
links:
  part-of: [abl-s-release-test-pages-leave]
  found: [a-fresh-checkout-s-just-tests-asks-for-xdist, the-test-game-does-not-check-its-tracks-stay-out-of-the-core, the-kiosk-s-route-effect-test-is-flaky-in-bsnes]
---

The A cases of [`abl-s-release-test-pages-leave`](abl-s-release-test-pages-leave.md) of `test_msu.py` and `test_msu_effects.py`: `effect-after-fade`, `effect-of-quality`, `song-hzstream`, `song-requested-two-times`, `song-that-low`, `three-effects`, `sound-in-route`. The table there says what each page does.

## Log

### 2026-11-30, Hurón: started

From the-advocate `299cce8a`, the ports `c6031495`, the docs `8ca6c52`,
this repo `786fddb2`; branches `huron-pages` in the-advocate and the
ports, under `~/scratch/huron/pages/`. Map 55.

The plan: the test game's `release` builds with its MSU-1 tracks —it
built `--without-tracks`—, rendered by `advocate build` from the game's
own public domain MIDIs (Mutopia's Vivaldi) with the SoundFont the build is
given (FluidR3_GM, MIT, in CI): nothing third party is added, and the
tracks are not committed. The cases go where the test game already has
them on the SPC700, and the two that have no place get one, the kiosk:

* `effect-after-fade`: the tester's case of the same name, on the meadow;
* `song-requested-two-times` and `song-that-low`: the bandstand's singer
  and the fiddler's "Softer" —the same `PlayBGM`, `Wait 30`, `PlayBGM` at
  100 and at 50—;
* `song-hzstream`: the bandstand's own theme, `Estro4-2`, past its end;
* `sound-in-route`: the tester's case of the same name, on the yard, with
  `Knock`;
* `effect-of-quality` and `three-effects`: map 55, the kiosk, silent, with
  a speaker who plays `Collapse1` alone —trimmed and looped in the
  cartridge, whole in the `.msu`— and a jukebox that plays the musicians'
  theme and then `Knock`, `Blow2` and `Decision2` on the same frame.

### 2026-11-30, Hurón: the tests in the test game

`tests/test_msu_tracks.py` and `tests/test_msu_effects.py`, with
`tests/msu_card.py`: `release` copied to a directory of its own with its
`.msu` and links to its tracks, booted with `msu=True`. All ten tests run
in both cores; A Blurred Line's ran in snes9x alone.

#### What changed on the way

* **The speaker plays `Attack1`, not `Collapse1`.** `Collapse1`'s
  envelope is a noisy plateau, and its correlation with the WAV's was
  0.89 in snes9x, 0.97 in bsnes, against 0.92. `Attack1` decays cleanly;
  it is trimmed and looped in the cartridge, as `Success2` was in A
  Blurred Line, and in the kiosk's package the `.msu` has it whole at
  22,050 Hz (`effects.json`: `"55": {"Knock", "Blow2", "Decision2",
  "Attack1"}`, all at 22050).
* **Another build's `.msu` is compared from the first sample that
  sounds.** In bsnes the effect started 873 samples in one run and 1,110
  in the other: the frame moves with the WRAM's garbage.
* **`audio.playing` says None with a track**: it reads `music_off`, which
  a track sets. The tests read `song_current`.
* **Where each `PlayBGM` ran** is read off the RAM on its frame: the
  first, when `song_current` turns to the musicians' theme, with A
  pressed a frame at a time and the audio recorded from before; the
  second, when `ev_waiting` jumps with the `Wait 10` behind it.
* **The loop is listened to for as long as the track's `.pcm` lasts**,
  plus two seconds, not a written length.

#### That they can go red, by hand

Not in the suite: a scratch test, deleted.

* The singer: the window after a restarted track (the first `PlayBGM` of
  another run) correlates 1.00 with the first; the second, as it is, 0.05.
* The fiddler's 50 against the singer's 100: 0.25 of the amplitude.
* The bandstand's track with two seconds of zeros appended: a 2.0 s gap;
  the limit is 0.25 s.

#### Verified

The test game's whole suite, `just cartridges` first and then `pytest
tests -n 8`: 1369 passed, 47 skipped, 1 xfailed. No golden moved. The
effects' SRCN changed with the kiosk's package (Evade1 8 to 10 and so
on), and no test reads them as numbers.

#### Found

[`a-fresh-checkout-s-just-tests-asks-for-xdist`](a-fresh-checkout-s-just-tests-asks-for-xdist.md):
in a new ports worktree `just tests` stops blaming pytest-xdist, because
`_xdist` loads the conftest before `cartridges` builds.

### 2026-11-30, Hurón: verified, to testing

**Branches** `huron-pages`: the-advocate `189d2aef` (the move) and
`25be6d14` (main merged: the guide gets the inn and the kiosk, the meadow
written again by `tests/hub.py`); the ports `6885fd2d` (the seven pages,
their tests' A part and the README) and `978a3a9b`; the docs `965e032`
and `6d482f3`.

**On the merged trees**, with main at the-advocate `a774e392`, the ports
`9d5f1b07`, the docs `2730a49`:

* the test game, `just cartridges` and then `pytest tests -n 8`: 1389
  passed, 47 skipped, 1 xfailed; no golden moved;
* ABL's `just tests`: 818 passed, 2 skipped; `abl.sfc` `11ae1b85a6d10a25`
  (sha256's first bytes);
* the-advocate's `just test`: 31 passed (before the merge).

One ABL build failed in between, the audio not fitting in the ARAM: the
global `advocate` had been reinstalled halfway through it. Built again
with the same inputs, it built.

**When merging**: nothing of Rust or of the runtime changed, so nothing
to reinstall. CI's test game job now installs `fluidsynth`, and the test
game's `just cartridges` renders `release`'s three tracks (some 30 MB)
the first time; the cache keeps them.

**What the suite does not cover**: that the listening tests go red with
the bug in place was checked by hand once (above), not by the suite. The
`.msu`'s seek arriving late is still not covered, as before. A Blurred
Line's `test_releases_tracks_do_not_reach_the_core` has no twin in the
test game, whose `release` now carries tracks too: if `retro.Console`
stopped hiding them, the test game's SPC700 tests would listen to tracks
without failing.

**2026-12-06, taro**: declared done on the review of 2026-12-05 by Calandria, against the-advocate 206750ce and the ports 31bc8e74: what the log says holds on main, and its tests ran.
