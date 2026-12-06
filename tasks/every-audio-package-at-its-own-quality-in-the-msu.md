---
name: "Every audio package at its own quality in the .msu"
description: "A ROM with its .msu and without the .pcm tracks: the SPC700 plays the music, and each package —map, battle, scene— uploads from the .msu its own version of its music's samples, at the best rate its ARAM allows, instead of the cartridge's single bank with its copies and their two rounds. A research with an experiment, potentially mergeable"
type: research
game: abl
status: doing
assignee: Chajá
author: taro
agents: [Hornero, Chajá]
links:
  relates: [abl-s-first-copies-could-stop-being-frozen-at-92, msu-sound-effects-each-at-its-own-rate-and-only-those-that-coexist, vampires-dawn-loads-spend-seconds-on-effects-from-the-msu, maps-uncompressed-in-the-msu, msu-data-seek-does-not-forget-where-the-effects-left-the-port]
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
