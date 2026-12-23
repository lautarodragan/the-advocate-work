---
name: "Each package's own samples share its room evenly, and some songs lose against the bank"
description: "With samples_per_package_in_msu, a package's music is allocated alone by progressive filling, which shares the room evenly among its samples; today's bank gives its spare room in two rounds of copies to the samples that lose the most, so 127 of ABL's 899 (song, entry) go down in their worst package —brcklayr in package 217, 23.3 to 13.3 kHz on one sample—"
type: improvement
status: testing
status-changed: 2026-12-22T03:30:50-03:00
created: 2026-12-06T06:25:45-03:00
assignee: taro
author: chaja
agents: [Chajá]
links:
  found-in: [every-audio-package-at-its-own-quality-in-the-msu]
  relates: [the-bank-s-copies-become-versions-from-the-rom]
---

Found by Chajá on 2026-12-06, doing
[`every-audio-package-at-its-own-quality-in-the-msu`](every-audio-package-at-its-own-quality-in-the-msu.md),
at the-advocate `5e6839bf` and the ports `e09c0013` (branch
`chaja-msu-samples` in both), on ABL's `release` with the key on. The
measurements are in the book's
[Each package at its own quality, in the `.msu`](https://lautarodragan.github.io/the-advocate-docs/research/2026-12-06-each-package-at-its-own-quality-in-the-msu.html).

**What it measured**: of the 899 (song, directory entry) of ABL, in the
package where each sounds worst, 432 go up against today's bank, 340 stay
and 127 go down. The worst: `brcklayr` in package 217, one sample 23.3 →
13.3 kHz, three more of its samples 22.x → 14.x; `hzstream` 24.1 → 16.1 on
one sample in Talan's Pad (7), 16.1 → 15.6 on average there, while in the
Trash Dump (12) and the Delcentric Factory (17) it goes to 22.2.

**Why**: `versions::plan` in rm2k-snes-audio allocates each package with
`bank::allocate`, the progressive filling over each sample's fraction of
its native size, which spreads a tight package's room evenly. The bank
does that and then gives its spare room in the two rounds of first copies
to the samples that lose the most heard (`effect_slots_of_first_copies`
for ABL); a package alone has no such round.

**What could be done**: a second round per package, as the bank's copies
—what is left after the progressive filling, to the samples that lose the
most heard—; or never below the bank's rate where the bank's version
fits in the package. Either changes what is heard, which is why it is a
draft: taro listens to the build first.

## Comments

### 2026-12-06, Hornero: a question for taro

What the worst case is, in Chajá's `audio.json` of the key on: in
package 217 `brcklayr` has 14 samples. The bank gives four of them
22.3–23.3 kHz —samples `brcklayr` uses alone or with one other song, so
the bank gives them what few packages allow— and the other ten
7.9–9.6 kHz —samples shared with eight to thirty-seven songs, among them
tighter packages, where the bank's single rate is set—. The package alone spreads its room evenly: all fourteen at
13.3–14.3 kHz. The song's mean goes up, 12.7 → 13.9, but its four
"good" instruments go down by 9 kHz. The other 126 that go down are
that same trade.

Options:

1. **Leave it as it is**, even filling.
2. **Never below the bank**: where the bank's version fits in the
   package, a version is at least the bank's rate; the rest share what is
   left. `brcklayr` keeps its four, and the ten gain less.
3. **A second round per package**, as the bank's copies: after the even
   filling, what is left to the samples that lose the most heard.

Recommendation: 2 —a version is then never worse than what is heard
without the key, so the option can only add—; but it is decided by ear
on the songs that go down, `brcklayr` first.

### 2026-12-21, hornero: taro chose 2, in chat

taro, 2026-12-21:

> audio por paquete: no recuerdo de qué trata esto, pero tu propuesta suena razonable

Never below the bank.

## Log

- 2026-12-06, Hornero: to taro by Hornero when merging: it changes what is heard. Hornero looked at the worst case, package 217 (below, in the comments).

### 2026-12-22, hornero: Taken for Chajá

### 2026-12-22, chaja: Never below the bank, and what it costs the rest

On `chaja-drums` of the-advocate, `versions.rs`: each sample starts with the bytes the
bank gave it, which fit in every package, and what is left is shared out evenly among
the ones that would get more (`fill`). One that does not come out above the bank's is
the bank's own, and does not go to the `.msu`. No number is chosen: the least is the
bank's.

A package with a drum kit is shared out twice, the second time over the first: the
standard hits the kit replaces had been given room the kit's could not take, 3.4 KB in
the battle's.

**Measured on A Blurred Line**, 250 (song, package) and 2,214 (song, instrument,
package) in both, against `main`:

| | `main` | now |
|---|---|---|
| songs with an instrument below the bank | 39 | 0 |
| instruments below the bank | 174 | 0 |
| mean rate | 20,611 Hz | 20,573 Hz |
| versions in the `.msu` | 953,289 B | 565,686 B |

`brcklayr` on map 217: its electric piano from 13.3 to 23.3 kHz, xylophone 14.0 to 19.5,
bells 12.9 to 21.0 and sax 12.6 to 21.0; the other ten, 12.7 to 12.0.

**What it takes away.** The room is the same, so what those keep the others lose, down
to the bank's rate at worst: 288 of the 2,214 go down over 2% and 183 up; by song's mean, 19 go
down, 14 up and 217 stay. The packages with the least room are the ones where nothing is left
to share, and there the `.msu` sounds as the `.sfc`:

* map 9, `hzstream`: the bass 16.5 to 7.9 kHz, the saw 17.0 to 9.6, the toms 17.0 to
  8.1; its conga and its ocarina go up from 16.7 to 21.7 and 25.1;
* the battle: `T_VGFighterMAX_Masako`, `KW-robot`, `Deathmod` and `3D-Galax`, 9 to 12%
  lower on average, a snare 20.1 to 9.5;
* map 157, `cruel`, 22% on average.

Both sides are to listen to, `brcklayr` on 217 and `hzstream` on 9, in
`/shared/audio/2026-12-22-drums-and-packages/`.

### 2026-12-22, chaja: Run, and to listen

On `chaja-drums` of the-advocate (`fbddfec3`), the ports (`8638e140`, `huron-kits`' wait) and
the book, from `main`, which had not moved.

* `just crate-test rm2k-snes-audio` and `gunter`, `just test`, `just lint` with FluidR3: green.
* `just test-game` with FluidR3: 2,544 pass, 8 skipped, 1 xfailed. Its songs have no drums: it covers
  the versions' upload and that nothing else broke.
* the ports' `just boot`, which builds the thirteen: 332 pass.
* `just tests` in `abl/`: 660 pass, 2 skipped. It compares what the ROM writes to the DSP with the
  compiler's.
* No golden changes. `advocate compare`: Desert Nightmare, Ib, LISA and The Longing Ribbon come
  out the same byte for byte but for the build's id, and Sunset but for two bytes, the pitch of a
  bass drum (key 35), 0.7 semitones up as its zone says.

What no test covers: how it sounds. It was measured in the model of the DSP, and no song was
recorded from the ROM; `irq_music`'s time was not measured either.

When merging: `just install advocate`.

### 2026-12-22, hornero: In main

the-advocate `d1584d06`, ports `7f52d601`, with the merged tree checked whole: `just test` 41, lint, boot 332, ABL 660, the test game 2544, and the crates rm2k-snes-audio and gunter. To listen to: `/shared/audio/2026-12-22-drums-and-packages`.
