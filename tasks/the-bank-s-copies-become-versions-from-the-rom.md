---
name: "The bank's copies become versions from the ROM"
description: "Replace the sample copies —each its own SRCN entry, which is why a game has to choose effect_slots_of_first_copies— with per-package versions kept in the ROM, the same mechanism the .msu's versions use: one system for the three tiers, chosen by ROM bytes instead of directory entries, and no per-game N. A win even with no gain in sound, as long as nothing sounds worse"
type: improvement
status: todo
status-changed: 2026-12-06T15:57:28-03:00
created: 2026-12-06T15:57:28-03:00
author: hornero
agents: [Hornero]
links:
  relates: [abl-s-first-copies-could-stop-being-frozen-at-92, every-audio-package-at-its-own-quality-in-the-msu, each-package-s-own-samples-share-its-room-evenly-and-some-songs-lose]
---

Opened by Hornero on 2026-12-06, at taro's request, at the-advocate
`ecc54b43` and the ports `bbfb62b3`.

taro, on 2026-12-06, in the chat, after
[`every-audio-package-at-its-own-quality-in-the-msu`](every-audio-package-at-its-own-quality-in-the-msu.md)
was merged:

> Creo que lo siguiente sería re-pensar el sistema que tenemos que te
> permite elegir el N, no?

and, to the proposal below:

> Dale. Incluso si no lleva a una mejora, mientras no empeore, si nos
> permite eliminar una necesidad de decisión individual por juego, o la
> hace más intuitiva y amigable, igual es un win.

**Why there is an N today**: the SPC700's sample directory is one for the
whole game, 255 entries. A **copy** —the same sample at another rate, for
a group of songs— is an entry of its own (`copies` in `bank.rs`,
`compile.rs` around the `usual` of rm2k-snes-audio), so copies and the
effects compete for entries, and `[music] effect_slots_of_first_copies`
is how a game says how many to leave the effects in the first round. ABL
has 92, frozen by ear; the rest 0. Far RAM is a second limit: 3 bytes per
sample in `runtime/audio_package.s`, which is why ABL cannot go below 36.

**What changed**: the `.msu`'s versions (`samples_per_package_in_msu`)
keep the bank's entry number and record in `FAR_VID` which version of each
entry is in ARAM; the IRQ rescales the pitch. A version takes no directory
entry.

**The proposal**: the copies become versions too, kept in the ROM, read
when there is no `.msu` with versions. Then the three tiers share one
system:

* `.sfc` alone: versions from the ROM, limited by its free banks;
* `.sfc` + `.msu`: versions from the `.msu`, as today with the key;
* with tracks: none needed.

What is chosen is then **which versions to keep with the ROM's bytes**,
the ones heard most first, versions of the same rate shared among
packages —what a copy is today—. The effects keep their directory entries
without anyone reserving them, and the N goes. The same choosing by what
is heard could replace the even filling of the `.msu`'s versions
(`each-package-s-own-samples-share-its-room-evenly-and-some-songs-lose`).

**What makes it a win** (taro's): it is done even if nothing sounds
better, as long as nothing sounds worse than today's bank on the `.sfc`
alone, and a per-game key goes away —or becomes one a person understands,
such as a ROM budget—.

**First, measure**, before implementing: how many bytes the ROM has for
versions in every port —the tightest cartridge rules, and ABL lost its
last free data bank with the `.msu`'s versions on, so see first what took
it—, and what today's copies cost in ROM bytes against the versions that
would replace them. If the ROM holds fewer versions than the copies give
today, say where it breaks before choosing.

## Log

- 2026-12-06, Hornero: opened in `todo` at taro's word, with the
  measurement as the first step.
