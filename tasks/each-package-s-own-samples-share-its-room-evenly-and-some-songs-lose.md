---
name: "Each package's own samples share its room evenly, and some songs lose against the bank"
description: "With samples_per_package_in_msu, a package's music is allocated alone by progressive filling, which shares the room evenly among its samples; today's bank gives its spare room in two rounds of copies to the samples that lose the most, so 127 of ABL's 899 (song, entry) go down in their worst package —brcklayr in package 217, 23.3 to 13.3 kHz on one sample—"
type: improvement
status: doing
assignee: chaja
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
