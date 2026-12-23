---
name: "Without the MSU-1 some instruments are out of tune"
description: "The SoundFont's tuning correction is applied backwards, so the SPC700 plays an instrument twice as far out of tune as if it had none: up to 70 cents, two thirds of a semitone, and some sharp while others are flat"
type: bug
status: done
status-changed: 2026-12-20T00:01:11-03:00
created: 2026-12-19T19:36:04-03:00
author: huron
agents: [Hurón, Hornero]
assignee: taro
links:
  found-in: [without-the-msu-1-every-song-plays-the-standard-drum-kit]
---

Found by Hurón on 2026-12-19, reading how a zone is tuned for the drum kits;
the-advocate `f31deb27`.

**What is heard**: an oboe 61 cents flat under a voice 54 cents sharp, more than
a semitone between them. With the MSU-1 they are in tune.

**Why**: `build_voice`, in rm2k-snes-audio's `samples.rs`, stores the rate as
`rate * 2^(-tuning_cents / 1200)`. The correction is what has to be **added** to
the pitch on playback —a sample 19 cents sharp carries -19—, so the sign is the
other way round, and the error comes out doubled. It has been so since the first
version, in Python (`c56bcd7f`, 2026-09-15), and no comment says it is on
purpose.

**Measured** on Zounds' build, each sample played at its root key in the model
of the S-DSP with the rate the bank gives it, and its fundamental against equal
temperament:

| sample | program | correction | the SPC700 |
|---|---|---|---|
| `GLKN285` | 9, glockenspiel | -19 | +38 cents |
| `C_ORG66A` | 19, church organ | -25 | +50 |
| `R_ORG72` | 20, reed organ | +35 | -70 |
| `SYNVX70` | 54, synth voice | -27 | +54 |
| `A_SAX87` | 65, alto sax | -21 | +42 |
| `OBOE_69A` | 68, oboe | +30 | -61 |
| `FLUTE65A` | 73, flute | +23 | -47 |
| `OCARI72A` | 79, ocarina | +35 | -70 |
| `SITAR60` | 104, sitar | -35 | +62 |

fluidsynth, with the same SoundFont, plays programs 9, 13, 16 and 19 within one
cent. Of the SoundFont's zones at five keys of the 128 programs, more than half
have a correction of five cents or more, and one in ten of 35 or more.

**What would be done**: the sign, and a test that plays a sample with a
correction and looks at its pitch; the fixture's `PIANO72` has -4. It costs
nothing. It moves the pitch of nearly every song in every port, so the goldens
that keep the writes of a song to the DSP change with it.

## Log

### 2026-12-19, huron: written

Not fixed with the kits: it changes every song, and not only the ones with a
kit. The kits' hits, in the branch `huron-kits`, use the right sign.

### 2026-12-19, hornero: Promoted: the first of the music when work starts again

Promoted by Hornero: a sign the other way round, measured, and it costs nothing.
Before the questions on the drums are merged, or their samples are tuned twice.
Songs to listen to, before and after, go with it, since nearly all of them change.

### 2026-12-19, hornero: Fixed

taro, 2026-12-19, in chat, on hearing of it:

> Yo escuchaba algunos temas muy desafinados sin el MSU-1, y pensaba que estaba relacionado con la pérdida de calidad. El tema del recuerdo de CORE/MANTA en particular suena bastante horrible

It is A Blurred Line's `lufsorr`, with its long notes on the flute and the oboe, which
were the ones out of tune, over a bass and a harp that were not. The sign is the
right one since the-advocate `5f78de0a`.

| at its root, as it goes to the cartridge | before | now |
|---|--:|--:|
| oboe, key 69 | -60.3 cents | -0.3 |
| flute, key 65 | -46.4 | -0.4 |
| flute, key 79 | +94.0 | 0.0 |
| church organ, key 66 | +49.7 | -0.3 |
| reed organ, ocarina | -70.0 | 0.0 |

**Heard**: `lufsorr` recorded from the two ROMs playing the scene, and the track. Of
its partials, what lands within ten cents of a note went from 15 % to 97 %; the track,
96 %. In `/shared/audio/2026-12-19-the-instruments-in-tune/`.

**Run** on the merged tree: the whole verification, green, with no golden moved: the
thirteen builds —LISA's is the same, having no MIDI—, boot 326, A Blurred Line 660, the
test game 2,523. The new tests: the pitch of eleven samples of the real SoundFont, red
before, and the made-up one's correction, which CI runs. Not covered: the pitch in a
ROM, but for that song.

### 2026-12-19, hornero: taro heard it, in ABL

In chat, 2026-12-19, playing the delivered ABL without the MSU-1 in Mesen:

> la diferencia en la música es abismal. Efectivamente sonaba desafinado, no era mi imaginación T_T
