---
name: "ABL's step-to-3 becomes a test game case"
description: "The last music test page in ABL's release, step-to-3 (a song past the package that does not fit an empty ARAM), moves to the test game with a fourth theme sized to land in that range"
type: test
game: test-game
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-30T05:38:32-03:00
assignee: taro
agents: [cardon]
author: hornero
links:
  blocked-by: [abl-s-test-cartridges-become-test-game-cases]
  relates: [the-move-music-and-the-msu-pair]
---

`test_going_from_2_to_3_does_not_upload_what_was_there_again`, in ABL's
`test_music_package.py`, still runs on a test page in ABL's `release`,
`step-to-3`. It covers `PKG_COMPACT` at 2 in `runtime/audio_package.s`:
a song from outside the map's package that, with the package's songs, does
not fit even an empty ARAM, so the ROM uploads it into the gaps instead of
laying the ARAM out again.

Cardón could not move it in
[`the-move-music-and-the-msu-pair`](the-move-music-and-the-msu-pair.md):
the song has to land between "free ARAM minus the package's songs" and
"free ARAM minus what of them went up beside the playing one" —24.0 to
30.9 KB with FluidR3 on the shed—, and none of the test game's three
themes does. The way taro chose is (b) of that task's question: a fourth
public domain theme in the test game, tuned to land in the range, with a
test that says "the case looks at nothing" rather than pass when a change
to the SoundFont or the converter's rates moves it out. ABL's test page and
case go in the same change.

taro, on 2026-11-30:

> Vamos con (a) para no bloquear el merge, pero cuando terminemos con toda esta etapa, arranquemos con (b)

So it starts once the whole move
([`abl-s-test-cartridges-become-test-game-cases`](abl-s-test-cartridges-become-test-game-cases.md))
is done.

## Log

### 2026-11-30, Hornero: opened

From taro's answer to Cardón's question.

### 2026-11-30, Hornero: started, to Cardón

taro, the same day:

> vamos con step-to-3, y las páginas de pruebas de abl release (pasarlos al test game)

### 2026-11-30, Cardón: the flautist in the shed

From the-advocate `299cce8a`, the ports `71a7d23b`, the docs `8ca6c52`;
branches `cardon-step3`. Switch 1806; common event 30 (no number was
handed out for common events: 30 is past the last, 27); no variable, no
map.

#### Where the range really is

The 24.0 to 30.9 KB of the parent task did not hold: arriving from the
hall, its theme is the shed's **exit** song, and `exit_q` keeps an exit
song that is already up, so the hall's theme stays beside the bandstand's
and the gap left is about 1 KB. Measured in the ROM, arriving instead
with the singer's theme (the musicians', `Rv540-1`, in no package of the
shed's): the bandstand's theme goes up whole, of the effects only the
knock, and the `PlayBGM` frees the musicians' piano. So with FluidR3_GM:

* the song has to weigh more than the free ARAM minus the shed's package,
  64,379 − 47,673 = **16,706 bytes** (`wanted_fits` counts the effects);
* and fit, sample by sample, in the gaps beside what stays: **19,710**
  (the piano's) and **2,054** at the end.

The width of the range is what of the package's effects did not go up.
Tried with the test (snes9x): oboe + clarinet, 9,396, red; flute alone,
16,929, green; flute + clarinet, 18,108, green; flute + harp, 24,912,
red; flute + alto sax, 25,074, red; flute + oboe, 28,665, red.

#### What went in

`Music/Estro6-1.mid`: Op. 3 No. 6's `6/score-1.mid`, Mutopia's, public
domain, with its violins turned to a flute and its violas to a clarinet
(the cello and bass channels play no note), 18,108 bytes: 1,402 above
the floor, 1,602 under the piano's gap. A flautist at (2, 13) of the shed
turns 1806 on; the automatic common event 30 turns it off and plays
`Estro6-1`, so the song is in no package, as A Blurred Line's
`TF3_1_awe` is. `test_a_song_that_cannot_fit_with_the_package_goes_into_the_gaps`
asks that the package arrived incomplete, that `PKG_COMPACT` is 2 after
the `PlayBGM` —if not, it fails saying the case looks at nothing, with
the song's weight, the floor and the gaps—, that nothing of the package
that was up moved, that the song has its samples, and a silence of at
most 60 frames. Shown red with flute + oboe before tuning it.

#### ABL's side

`test_going_from_2_to_3_does_not_upload_what_was_there_again`, its
`STEP_TO_3_CAP` and its page `tests/cases/step-to-3.json` went, with the
lines of the module's docstring and of `tests/README.md` that named them;
the case had no golden. The runtime's comment at `exit_q`, in
`audio_package.s`, now cites the test game's test.

### 2026-11-30, Cardón: verified, to testing

**Branches** `cardon-step3`: the-advocate `0e4a8dfd` (the flautist, the
song, the test, the runtime's comment) and the merge of main `4701e06f`;
the ports `5cf54348` (ABL's case out) and the merge `473f5d2d`; the docs
`2a3a58a` (the test game's progress page) and the merge `66cbe63`. When
merging, reinstall `advocate`: the runtime changed, only in a comment, so
the ROMs are the same but its fingerprint is not.

**Ran**, with that checkout's `advocate`, on the branches with main
merged: the test game's `just test`, 1371 passed, 47 skipped, 1 xfailed
(before the merge of main: 1351, 47, 1); ABL's `just tests`, 826 passed
and 2 skipped (before the merge: 834 and 2), `abl.sfc`
`ceabee92fe4b4f13`. Before the merge of main, which touched only
`test-game/`: `just test` in the-advocate, 31 passed, and `just lint`,
green over the test game's eight cartridges.

**Goldens**: none moved and none new. **For taro**: the shed with the
singer's theme and then the flautist's, in
`/shared/audio/2026-11-30-step-to-3/`.

**Found**: the first `just tests` of a new ports worktree stops in
`_xdist` saying xdist is missing. Already known and in `todo`:
[`the-xdist-check-hides-why-pytest-failed`](the-xdist-check-hides-why-pytest-failed.md).

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
