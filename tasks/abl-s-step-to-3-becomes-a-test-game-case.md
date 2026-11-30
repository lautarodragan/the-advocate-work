---
name: "ABL's step-to-3 becomes a test game case"
description: "The last music test page in ABL's release, step-to-3 (a song past the package that does not fit an empty ARAM), moves to the test game with a fourth theme sized to land in that range"
type: test
game: test-game
status: doing
assignee: cardon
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
