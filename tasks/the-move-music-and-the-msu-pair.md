---
name: "The move: music and the MSU-1 pair"
description: "ABL's music tests move to the test game with public domain MIDIs from the Mutopia Project, and test-msu and test-msu-rom become two test game cartridges"
type: test
game: test-game
status: done
status-changed: 2026-12-07T02:28:54-03:00
created: 2026-11-29T21:13:55-03:00
assignee: taro
agents: [cardon]
author: hornero
links:
  part-of: [abl-s-test-cartridges-become-test-game-cases]
  found: [the-boot-turns-the-screen-on-mid-frame]
  relates: [abl-s-step-to-3-becomes-a-test-game-case]
---

**What moves**: the music group of the classification —a bandstand: a map with its own theme and volume, a musician who plays one—, with the public domain MIDIs Hornero fetched (`~/assets/mutopia-vivaldi/`, its `SOURCES.txt`: Op. 3 and RV 540, public domain; the Four Seasons are CC BY-SA 3.0 and are not used); and `test-msu`/`test-msu-rom` (`--msu-everything`) as two test game cartridges.

taro, on 2026-11-29, for the whole move:

> Continuá con toda la mudanza en el orden y paralelismo que puedas, hasta que solo queden los `release` de los juegos que no son el test game.

The rule is the parent's —[`abl-s-test-cartridges-become-test-game-cases`](abl-s-test-cartridges-become-test-game-cases.md), Carpintero's classification in its comments—: a case in the test game is a real situation reached by playing, not a test page; ABL's case, test and goldens go in the same change; B and C tests stay in ABL.

## Comments

### 2026-11-29, Cardón: a question for taro

One case of A Blurred Line's `test_music_package.py` did not move, and what to do with it is yours: `test_going_from_2_to_3_does_not_upload_what_was_there_again`, with its test page `step-to-3` in ABL's `release`.

**What it tests**: a song from outside the map's package, asked for right after arriving with another song still up. If that song and the package's songs do not fit even in an empty ARAM, the ROM must not lay the ARAM out again: it uploads the new song into the gaps and leaves what is up where it is (`PKG_COMPACT` at 2, in `runtime/audio_package.s`). Before 2026-09-30 it laid it all out again, and the picture stayed frozen twice as long.

**Why it did not move**: the song has to be bigger than "the free ARAM minus the package's songs" and smaller than "the free ARAM minus what of those songs went up beside the playing one". With FluidR3, on the shed, that is between 24.0 and 30.9 KB. The test game's three themes weigh 19.7, 23.4 and 40.4 KB, so none lands there. I tried it with the musicians' theme: it fit in the empty ARAM, so the ROM rightly laid the ARAM out again.

**Options**:

- **(a) It stays in A Blurred Line** with its test page, next to the three title cases, which wait for the test game's `release` to have a title.
- **(b) A fourth theme in the test game**, tuned to land in that range. Its size depends on the SoundFont and on the converter's rates, so a change to either can leave it outside. The test would then say "the case looks at nothing" rather than pass, but someone would have to tune it again.
- **(c) Drop the test.** The path would only be covered by reading the code.

**I recommend (a) for now.** A Blurred Line's case is tied to its own songs in the same way, and it has held since 2026-09-30. Once the title cases move, (b) can be tried with one task for both.

### 2026-11-30, taro: step-to-3

> Vamos con (a) para no bloquear el merge, pero cuando terminemos con toda esta etapa, arranquemos con (b)

### 2026-11-30, hornero: step-to-3, answered

Recorded from the chat. (a) now: `step-to-3` stays in ABL. (b), the fourth theme, is its own task, [`abl-s-step-to-3-becomes-a-test-game-case`](abl-s-step-to-3-becomes-a-test-game-case.md), blocked by the whole move.

## Log

### 2026-11-29, Cardón: started

From the-advocate `fc1845ae`, the ports `876295f0`, this repo `789423cf`;
branches `cardon-move` in both code repos. Maps 41, 42 and, past the
handed-out range, 44 and 45 (the next free after Aguará's 43).

The test game had no music and no sounds. It gets a `Music/` with two of
Mutopia's public domain Vivaldi sequences, the shortest that use disjoint
instruments —Op. 3 No. 4's `score-2.mid` (strings: violin, viola, cello,
bass; 24 s) as `Estro4-2`, and RV 540's `score-1.mid` (no program change,
so piano; 98 s) as `Rv540-1`—, and a `Sound/` with EasyRPG's RTP's
`Decision2.wav` (CC0, 0.26 s: shorter than the twenty ticks between the
fade test's effects). Built with FluidR3_GM, as CI and Hornero's runs do:
both songs' five samples fill the bandstand's package, at ~17 kHz each.

#### Found: a game that boots on a silent map plays its effects mute

ABL's `test_song_fade.py`, moved to the meadow, was red on its first
effect: peak 0. The DSP is set up —FLG without the SPC700's boot mute, the
master volume, the directory— only by the start of a stream, or by the
MSU-1 path; `music_boot` on a map with no song starts none, so until the
first `PlayBGM` every `PlaySound` went to a mute DSP. ABL never saw it
because its `release` passes through the title, whose song sets the DSP
up. Fixed in `runtime/music.s`: the MSU-1 path's setup loop is
`dsp_set_up`, and `music_boot_done` calls it when it starts silent.

### 2026-11-29, Cardón: the bandstand and the package cases

#### What the package cases need

A Blurred Line's package cases each ask first that something does not fit
beside something else, or they exercise nothing. The converter limits every
sample by its worst package, so a package with two themes fills the ARAM
by construction —whatever the SoundFont—, and that is what the bandstand's
rooms are built on: a third theme, `Estro5-1` (Op. 3 No. 5's `score-1.mid`
with its violins turned to a harpsichord and its violas to a nylon guitar,
so it shares no sample with the other two), plays in the hall, and three
effects —`Knock`, `Bell`, `Chime1`, CC0, the RTP's— on the shed, so that
the shed's package does not fit beside the hall's theme. FluidR3_GM's
sizes, from `audio.json`: piano 19.7 KB, strings 40.4 KB, harpsichord and
guitar 23.4 KB, the effects capped at ~2.5 KB each, 64.4 KB free.

* the map's song, with its samples and at 80; the same song into the lawn,
  not restarted; into the shed, which leaves it to an event; the hall's at
  70; the level through a save —`test_bandstand.py`—;
* the fiddler's half volume, faster, softer and fade-in, and the singer's
  same song twice —`test_bandstand.py`—;
* `effect-after-fade`, a tester case on the meadow —`test_song_fade.py`—;
* whole after jumps with the music silenced; the shed's package, arriving
  from the hall with its theme, incomplete, and completed by the
  bell-ringer's `PlayBGM`; the shed's north door's exit song, alone; the
  lawn's apart song (`apart_themes`), with the knock; the effects' shared
  places —4 effects, 3 places—; the knock not sounding with another
  effect noted in its place —`test_music_package.py`—.

#### What stays in A Blurred Line, and why

* `test_the_title_song_has_its_samples_in_aram`,
  `test_the_title_song_plays_at_its_level` and
  `test_entering_the_game_brings_back_the_map_songs_samples`: the test
  game's `release` has no title —only `lint` carries one—, and Calandria is
  moving the title. Once `release` has one, they are three cases on it
  with `title_music` in `db/system.json`.
* `test_going_from_2_to_3_does_not_upload_what_was_there_again`: the path
  of `PKG_COMPACT` at 2, a song from outside the map's package that, with
  the package's songs, does not fit even in an empty ARAM, and still fits
  in the gaps beside what is up. Tried in the test game with a tester case
  —the hall's theme, a jump into the shed, the musicians' theme—: the
  musicians' theme and the shed's songs fit in the empty ARAM (60.1 of
  64.4 KB; the effects wait, and `wanted_fits` does not count them), so the
  ROM rightly laid the ARAM out again and moved what was up. To get there
  the song has to weigh between "free minus the package's songs" and "free
  minus what of them went up beside the playing song" —between 24.0 and
  30.9 KB with FluidR3— and be in no package of the shed's: a fourth theme
  tuned to one SoundFont. Left for taro to decide whether that is worth it.

### 2026-11-29, Cardón: the test-msu pair

`test-msu` and `test-msu-rom` are the test game's: the meadow, the plain,
the terrace, the forest, the anvil and the bandstand. `test_msu_required.py`
and `test_msu_twins.py` came as they were, with the tester's
`revived-conditions` as the battle and the bandstand as the music;
`test_msu_load.py` is the `.msu` half of A Blurred Line's
`test_decompressed_load.py`, which keeps its other half over `release`.

The boot twins differed in one frame, the one the screen comes on in: the
boot writes `INIDISP` as soon as the map is loaded, mid-frame, and the
`.msu`'s load ends further down that frame. A Blurred Line's first map is
black, so it never showed. The test compares every other frame and asks
that both come on in the same one; the torn frame is the draft
[`the-boot-turns-the-screen-on-mid-frame`](the-boot-turns-the-screen-on-mid-frame.md).

### 2026-11-29, Cardón: verified, to testing

**Branches**: `cardon-move` in the-advocate (`9575e59b` the runtime's fix,
`ecea0096` the music, `c00a3040` the pair, `86e707a1` its golden), in the
ports (`4dab1c05` the music out, `64c89223` the pair out) and in the docs
(`73e513a`). When merging, reinstall `advocate` (the runtime changed);
nothing else of Rust.

**Ran**, with that checkout's `advocate`: the test game's `just test`,
297 passed and 8 skipped; ABL's `just tests`, 1572 passed and one red,
`test_index.py`, which the README's wording caused and is fixed (3
passed); `just test` in the-advocate, 31 passed; `just lint`, green over
the test game's five cartridges. ABL's `abl.sfc` from that tree:
`7c1c32624d281b2b`.

**Not moved**, and why: the title's three package cases and the step from
2 to 3 (see above, and the question in the comments);
`test_drum_kit_sounds.py` and `test_music_writes.py`, D, over ABL's songs
—the test game's twins were not cheap: Vivaldi has no drum kit, and its
three themes exercise few of the stream's shapes (no CC11, no pitch bend,
no panning per note)—. No switch or variable was used.

**For taro**: the three themes as the cartridge plays them, in
`/shared/audio/2026-11-29-move-music/`; the new golden beside ABL's and
the draft's captures in `/shared/captures/2026-11-29-move-music/`.

### 2026-11-30, Cardón: the merged tree's red, the boot twins

On the merged tree `test_msu_twins.py::test_the_boot_looks_the_same` was
red on both cores: test-msu's screen came on at frame 15 and its twin's
at 14.

**The frame is legitimate, and the test was wrong.** Measured frame by
frame on both cores: `test-msu-rom` lights about a third of frame 14 —its
load ends two thirds down it—, and `test-msu` about two thirds of frame
15 —its load ends a third down that one—; from frame 16 on the two are
equal, which is what `BOOT_FRAMES` promises. The `.msu`'s load is slower
by most of a frame, as on 2026-11-29 (then the ROM's ended a quarter down
frame 11 and the `.msu`'s at the bottom of the same one): `lz2_msu` reads
byte by byte. What changed is the phase: the merge's boot loads more —the
title, the db, the maps—, and the ROM's load now ends late enough in its
frame that the `.msu`'s crosses into the next. So the frame the screen
comes on in was never a property of the `.msu`, and what I wrote in the
test on 2026-11-29 —that a frame later would be the difference it looks
for— did not hold.

The test now skips the frames from the ROM's screen-on to the `.msu`'s,
asks that the `.msu`'s not be the earlier one, and compares the rest.
Waiting for the vblank before turning the screen on, the draft
[`the-boot-turns-the-screen-on-mid-frame`](the-boot-turns-the-screen-on-mid-frame.md),
would not make them come on in the same frame either.

#### The bandstand's saved game, which is Calandria's

`test_bandstand.py::test_the_level_travels_in_the_saved_game[snes9x]`
does not hang: since the merge `release` has a title (`TITLE_TILES` in its
symbols), so the reset after saving stops on the title screen, which has
no ticks, instead of loading the save on its own as a cartridge without a
title does. The test, and its comment on bsnes, assume the latter. Left to
Calandria with the other save reds.

#### Ran, and to testing

`cardon-reds` in the-advocate, `0bf54148`, from `5817c4d2`: only
`test-game/tests/test_msu_twins.py`; no Rust, nothing to reinstall.
`test_msu_twins.py` alone, 5 passed. The whole test game with the global
tools: 743 passed, 35 skipped, 1 xfailed and 27 failed, none of this
group's —the bandstand's saved game above, the battle screens, the
encounters, the gallery, the items past 255, the long book, the routes,
the save slots, the title and the System in the save—, which are the
other groups' reds.

### 2026-12-02, Hornero: to testing

Its last entry says "to testing", but the reds' round asked to leave the
tasks in `doing`, and nobody moved it after. Noticed by taro.

### 2026-12-07, Hornero: its captures moved

At taro's word, every capture folder of the move of ABL's tests into the
test game is now under `/shared/captures/test-migration/`, with the same
folder names.

### 2026-12-07, Hornero: done

Closed by taro, who looked at the move's goldens and captures: what
matters is that the tests were moved. The capture folders went with it.
