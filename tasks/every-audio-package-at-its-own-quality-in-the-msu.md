---
name: "Every audio package at its own quality in the .msu"
description: "A ROM with its .msu and without the .pcm tracks: the SPC700 plays the music, and each package —map, battle, scene— uploads from the .msu its own version of its music's samples, at the best rate its ARAM allows, instead of the cartridge's single bank with its copies and their two rounds. A research with an experiment, potentially mergeable"
type: research
game: abl
status: done
status-changed: 2026-12-06T23:48:31-03:00
created: 2026-12-06T04:54:27-03:00
assignee: taro
author: taro
agents: [Hornero, Chajá]
links:
  relates: [abl-s-first-copies-could-stop-being-frozen-at-92, msu-sound-effects-each-at-its-own-rate-and-only-those-that-coexist, vampires-dawn-loads-spend-seconds-on-effects-from-the-msu, maps-uncompressed-in-the-msu, msu-data-seek-does-not-forget-where-the-effects-left-the-port, the-bank-s-copies-become-versions-from-the-rom]
  found: [a-version-whose-msu-seek-does-not-answer-plays-what-aram-had, doors-with-each-package-s-own-samples-take-longer, each-package-s-own-samples-share-its-room-evenly-and-some-songs-lose, the-pitch-of-a-sample-version-by-shifts-is-not-tested]
---

taro, on 2026-12-06, in the chat, after the measurement of
[`abl-s-first-copies-could-stop-being-frozen-at-92`](abl-s-first-copies-could-stop-being-frozen-at-92.md):

> directamente quiero que implementen la version que guarda todos los
> paquetes en buena calidad en el msu. quiero escuchar si un rom con msu
> pero sin PCMs se puede escuchar bien, y eso ya nos obliga a resolver
> los índices dinámicos en la tabla de samples, sin tener que resolver
> cómo mejor optimizar los sonidos para reducir esos 33.5mb a .5mb o lo
> que sea que podamos meter en el ROM.
>
> Si el juego suena bien en ese caso, es una gran mejora porque podemos
> distribuir solo dos archivos, que no pesan tanto. En el caso de juegos
> que requieren el MSU sí o sí, tiene más sentido aún.
>
> Hace más opcionales a los PCM, que son lo que más pesa y lo más
> molesto de distribuir.
>
> Seguimos teniendo otros problemas como el límite de voces, pero me
> interesa experimentar esto.
>
> Es un research con experimento, y potencialmente mergeable.
>
> Cargar del MSU tiene otros desafíos. Puede que el teleport a otro mapa
> pase a tardar más tiempo. Vale la pena medirlo, pero lo mejor es que lo
> haga yo a ojo (y oído) en la SNES con el fxpak.

## What there is today

At the-advocate `1e15d00f` and the ports `e36e439c`.

* **The music's samples are one bank for the whole cartridge**
  (`rm2k-snes-audio`, `bank.rs`): each sample has one rate, the one the
  tightest package it is in allows, and the SPC700's directory numbers
  (SRCN, one byte, 255 entries) are global. The **copies** —the same
  key for one group's songs— and their two rounds, with ABL's `[music]
  effect_slots_of_first_copies = 92`, are what softens that.
* Measured by Hornero on ABL's `release` (`audio.json`, `bank`): 310
  packages, 560 constraints (song groups); the music's samples weigh
  0.47 MB stored once; **each package with its own version at today's
  rates, 12.7 MB; each filling its free ARAM, 33.5 MB**. The cartridge is
  8 MB, which is why this only fits in the `.msu`.
* **The sound effects already do this with MSU-1**: if the `.msu` is the
  cartridge's, each package's effects go up from it, whole, at the rate
  the package allows now that the music is not in ARAM, one version per
  package (`rates_per_package` in `effects.rs`, `runtime/msu_effects.s`;
  the book's `internals/audio.md`, "Effects with MSU-1", and
  `internals/the-msu-file.md`).
* With MSU-1 and a theme's track missing from the card, the package
  uploads that theme's samples and the SPC700 plays it (`song_per_msu`
  in `runtime/audio_package.s`): **a ROM with its `.msu` and no `.pcm`
  is already a path that plays**, with today's bank.
* `FAR_ARAM_OF` and `FAR_WANTS` in `runtime/audio_package.s` reserve 3
  bytes of far RAM per directory entry, and ABL's `release` had 65 bytes
  of far RAM free: 0 for the key above did not link by 19 bytes.

## What to do

1. **Per-package samples in the `.msu`**: each package's music samples,
   at the best rate its ARAM allows with its effects, written to the
   `.msu`, and uploaded from there when the package loads. The directory
   numbers become **per package**, not global: find how the song streams
   reach a sample (SRCN written by the stream, or a table) and make it
   resolve per package —the "dynamic indices" taro names—. The ROM
   without the `.msu`, or with another `.msu`, keeps today's bank, so
   playing without MSU-1 does not change.
2. **Measure** on ABL's `release`: the `.msu`'s size against today's; the
   mean and the floor of the kHz per (song, key) against today's; ROM and
   far RAM cost; and the load of a door in frames, in the emulator, on
   doors that change package —both with and without the same song—,
   against today's main. The seek and data-port costs on the FX Pak that
   are already known are in
   [`maps-uncompressed-in-the-msu`](maps-uncompressed-in-the-msu.md) and
   [`vampires-dawn-loads-spend-seconds-on-effects-from-the-msu`](vampires-dawn-loads-spend-seconds-on-effects-from-the-msu.md):
   start from those.
3. **A build for taro to hear and play on the FX Pak**: ABL with its
   `.msu` and **without `.pcm` tracks**, in its own folder
   `/shared/builds/abl-msu-samples/` —not `/shared/builds/abl/`, which is
   the build taro plays—, with a `README.md` and its frontmatter, saying
   which doors and songs to listen to. The timing on the console is
   taro's, by eye and ear.
4. **If it is to be mergeable**: behind a project key, off by default, so
   that every ROM and `.msu` with it off is byte for byte today's; the
   test game gets a case. Write where it breaks: voices, ARAM, load time,
   the `.msu`'s size.

## Log

- 2026-12-06, Hornero: opened from taro's words; taken for Chajá.

### 2026-12-06, Chajá: the design —the directory numbers stay, the version and the pitch move—

Branches `chaja-msu-samples` in the-advocate (from `1e15d00f`) and the
ports (from `e36e439c`).

**How a stream reaches a sample.** The stream writes no SRCN of its own:
each note is an index into the song's rows of `music_sounds`, six bytes
—pitch low and high, SRCN, ADSR1, ADSR2, release GAIN—, and the pitch is
`pitch_for(note, root, rate)` of the bank's version. A bend
(`ev_set_pitch`) writes a raw pitch from the stream, made with the same
rate. So "dynamic indices" are two things: which bytes are behind an
SRCN, and what pitch plays them.

**What was chosen: the SRCN stays the bank's, and what each entry holds
is a version.** Renumbering the directory per package would mean a sound
table and a stream per package —the streams are most of the ROM's
music—. Instead:

* the converter (`versions.rs` in rm2k-snes-audio) allocates each ROM
  package's music alone, with `bank::allocate` over its constraints —its
  songs with its sound effects, each exit song alone, each separate song
  with the sound effects—, and the budgets go by 24 steps per octave so
  that two packages near each other land on the same bytes and a door
  between them keeps the entry. A version equal to the bank's is the
  bank's (vid 0, from the ROM); the rest are numbered per entry.
* each package's versions go to the `.msu` together, in directory order,
  one entry of the `.msu` per package (so the signature covers them):
  one seek per package, and the gaps of what a door keeps are read
  through rather than sought over, up to 8 KB.
* the ROM keeps, per music entry, which version is in ARAM (`FAR_VID`, a
  byte, in the unused gap of `FAR_MUSIC`: far RAM had 65 bytes) and per
  version its rate over the bank's in 4.12 fixed point (`msv_factor`).
  `sample_row` gives the version's row of `sample_table`, so every length
  and loop the package code reads is the version's; and `note_sound` and
  `ev_set_pitch` multiply the pitch by the factor of the version in ARAM,
  inside the IRQ, with the PPU's multiplier —by shifts while a big
  picture zooms, as `mpym`—. A song that goes on through a door keeps
  its samples, its versions and so its pitch.
* `msv_prepare`, at the first package, turns it on only with this
  cartridge's `.msu` and track `MSV_PROBE` missing from the card; then
  `msu_start` and `song_per_msu` say no track, and the sound effects come
  from the ROM (`MSU_SE` 2): the `.msu`'s were made for an ARAM without
  music.
* behind `[music] samples_per_package_in_msu` (and `--msu-versions` per
  cartridge); everything under `.ifdef MSU_VERSIONS`.

First build of ABL `release` with the key on: 342 versions (837 KB
distinct); the `.msu` goes from 9,541,888 to 12,404,480 bytes; it links,
with one free data bank fewer. Pitch checked on map 26 against the same
ROM without the `.msu`: every pitch the shadow holds is the bank's times
the factor, and the chroma of 900 frames of `KSSMKEND` lines up at 0
semitones.

### 2026-12-06, Chajá: with the key off, every ROM and `.msu` is today's

Built before and after with the key off, the after with this branch's
tools (`just install-local .local-tools advocate`), the before with the
global ones (`1e15d00f`):

* ABL `release`: `abl.sfc` `db71a4f2…` and `abl.msu` `c627fe6c…`, both
  equal.
* the test game, all ten cartridges that were there (twenty files, `.sfc`
  and `.msu`): equal; the eleventh, `test-msu-versions`, is new.
* the ports' `just build`, the eight other games' `release` (sixteen
  files): equal.

Everything in the runtime is under `.ifdef MSU_VERSIONS`, which only
`musicdata.inc` defines and only with the key; the new file,
`runtime/msu_versions.s`, assembles to nothing without it.

A red found by its own test: `stepped` was not idempotent —the bytes of a
step are rounded down, so the logarithm of a step's bytes landed a hair
past it and stepping a stepped budget went one step lower—. Fixed by
walking back while the previous step fits (`step_of` in `versions.rs`).

### 2026-12-06, Chajá: measured on ABL, the test game's case, and the build to listen to

The branches, `chaja-msu-samples` in each repo, from the-advocate
`1e15d00f`, the ports `e36e439c` and the book `84d1145`:

* the-advocate: `e0c30083` the converter, `36da0dce` the runtime,
  `5e6839bf` the test game's `test-msu-versions` and its
  `tests/test_msu_versions.py`.
* the ports: `e09c0013` turns `samples_per_package_in_msu` on for ABL,
  `0e543524` turns it off again: the branch merges with ABL as it was.
* the book: `c3975c8`, `internals/audio.md`, `internals/the-msu-file.md`
  and the research
  [Each package at its own quality, in the `.msu`](https://lautarodragan.github.io/the-advocate-docs/research/2026-12-06-each-package-at-its-own-quality-in-the-msu.html),
  with every number.

**What it gave on ABL's `release`** (e09c0013): the `.msu` 9,541,888 →
12,404,992 B (341 versions, 831,276 B distinct); the last free data bank,
bank 0 −59 B, bank 1 −24 B, `FAR2` −875 B, far RAM nothing. Per (song,
entry), mean 15.9 kHz today against 19.7 in the worst package of each,
20.9 over every (package, song, entry); the floor 5.9 → 6.3. 432 go up,
340 stay, 127 go down. Doors 0 to 67 frames longer in snes9x, the boot
some 60. The 1056 (package, version) of the `.msu` read back as the
versions; the shadow's pitches are the bank's times the factors.

**The test game's case** goes red without the pitch scaling —the pitch
test, and the notes resemble the bank's by −0.01—; green with it, on
snes9x and bsnes. It compares notes, not the envelope: with the versions
the bandstand's envelopes resembled each other by 0.65 and their notes by
0.998, since every sample is at another rate. Two traps on the way: snes9x
mixes at 44100 with MSU-1 and at 32040 without, and the song may start a
second later with the versions.

**The build**: `/shared/builds/abl-msu-samples/`, `abl.sfc`, `abl.msu`,
`abl.sfc.dbg` and `runtime/`, **no tracks**; its README says which maps and
songs to listen to against `/shared/builds/abl/` without `.msu`.

**Mergeable**: yes, off by default; with it off every ROM and `.msu` is
today's (above). Whether ABL or another game turns it on is taro's: it
costs ABL its last data bank, gives nothing with tracks, and the FX Pak's
seeks are not measured.

Drafts: [`each-package-s-own-samples-share-its-room-evenly-and-some-songs-lose`](each-package-s-own-samples-share-its-room-evenly-and-some-songs-lose.md),
[`doors-with-each-package-s-own-samples-take-longer`](doors-with-each-package-s-own-samples-take-longer.md),
[`a-version-whose-msu-seek-does-not-answer-plays-what-aram-had`](a-version-whose-msu-seek-does-not-answer-plays-what-aram-had.md),
[`the-pitch-of-a-sample-version-by-shifts-is-not-tested`](the-pitch-of-a-sample-version-by-shifts-is-not-tested.md).
`msu_data_seek` now forgets where the effects left the port, but only under
the key: [`msu-data-seek-does-not-forget-where-the-effects-left-the-port`](msu-data-seek-does-not-forget-where-the-effects-left-the-port.md)
is still open for every other cartridge.

- 2026-12-06, Hornero: merged with the key off (the-advocate `ecc54b43`,
  ports `ac4328c6`, book `b1813a4`), after taro listened in Mesen2 and
  liked it. With the key on for ABL —`7a731dee`, branch
  `hornero-abl-msu-versions-on` in the ports, not on `main`— the chain on
  the merged tree was green but for ABL's suite: four cases of
  `test_msu_data.py` hang after `go_to_map` with the `.msu` beside the ROM,
  on both cores, and the index test counts no versions. Back to Chajá.

### 2026-12-06, Chajá: ABL's "hang" with the key on is the harness, twice; fixed there

Branch `chaja-msu-versions-hang` in the ports, from `ac4328c6` with
`hornero-abl-msu-versions-on` merged (`7a731dee`, the key on): `71f7d744`
the harness, `91e667f1` the index test. Nothing in the-advocate: the ROM
does not hang.

**The title.** On Mesen2's trace of ABL's `release` with its `.msu` and no
tracks, `title_screen` starts at frame 110 and `title_loop` at 201; with
the bank, 93 and 104. In between, the title's song uploads its versions
from the `.msu`: the boot's package has its own versions and the title's
song others, so they go up again. The harness pressed at `BOOT_FRAMES` +
30 = 120, inside that upload, and the press was lost: the game stayed on
the title, and `go_to_map` never saw a tick. Now the harness holds Y
through the headroom and presses once `pad` shows it (only `read_pad`
writes it, and the title does nothing with Y); with the bank the loop is
there within the headroom and the press lands on the same frame as before.

**The world's battle.** Then two more cases opened the world's battle on
(50, 37) instead of (71, 29): `go_to_map` wrote the cell while the new
game's `enter_map` of the first map was still uploading its versions,
before it reads where to put the hero; that load consumed the cell, and
the door used the record's. Now, when the ROM took the versions —`MSV_ON`
at 1—, the door waits for the loop to turn once. Waiting always moved
every door after a title by four frames, and nine goldens (five panorama
arrivals, three scenes) drew another frame of their animation: hence
only then.

**The index test** counts the packages' runs from the ROM's `msv_pkg`
(nonzero starts) and checks they are the index's last entries.

ABL's `just tests`: 664 passed with the key on; and with it off (built
locally, not committed) 664 passed, `abl.sfc` `db71a4f2…` and `abl.msu`
`c627fe6c…`, today's.

**Why not in a real game**: nobody writes the hero's cell from outside,
and a player presses after seeing the title. But what the first case
showed is real: with the versions, the title is on screen, silent and deaf
to the pad for some 90 frames (1.5 s) while its song goes up. A press
then is lost; the player presses again. That belongs with
[`doors-with-each-package-s-own-samples-take-longer`](doors-with-each-package-s-own-samples-take-longer.md).

- 2026-12-06, Hornero: merged Chajá's harness waits (ports `bbfb62b3`,
  with the key on for ABL). Verified on merged `main`: ABL's `just tests`
  with the key on, 664 passed, 2 skipped; the rest of the chain —crates,
  `just test`, lint, test game 1581, ports build and boot 234— ran on the
  same tools before, and this merge touched only ABL's harness, a test
  and its `advocate.toml`. To testing: taro listens on the FX Pak. Not
  covered by any test: the FX Pak's seeks, the pitch by shifts (todo),
  an unanswered seek (draft); the title's ~90 frames without music or pad
  with the versions are in the doors draft.

### 2026-12-06, Hornero: done

Closed by taro: they played ABL's build from main (the-advocate
`ed71788a`, the ports `e71f7c11`) with its `.msu` and without the `.pcm`
tracks up to the Rat Tracks, and consider it covered. Still open on their
own: the doors' time
([`doors-with-each-package-s-own-samples-take-longer`](doors-with-each-package-s-own-samples-take-longer.md)),
the pitch by shifts (todo) and an unanswered seek (draft).
