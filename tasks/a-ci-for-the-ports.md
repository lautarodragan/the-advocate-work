---
name: "A CI for the ports"
description: "the-advocate-ports has no CI; with the games and the RTP in the repo, what is still read from outside it —the SoundFont, ABL's MSU-1 replacement, Zounds' clone, the cores, the tools— is what one would need, and some of it is taro's to choose"
type: tooling
status: draft
status-changed: 2026-12-12T19:42:06-03:00
created: 2026-12-12T19:42:06-03:00
assignee: hornero
author: chaja
links:
  relates: [abl-s-gaden-is-a-rip-and-the-soundfont-lives-outside-the-repo]
---

**What there is**, on 2026-12-12, ports at `83498637` plus
[the-games-and-the-rtp-live-outside-the-ports-repo](the-games-and-the-rtp-live-outside-the-ports-repo.md):
the nine `.zip` games and Don Miguel's RTP are in the repo, and the ports
have no `.github/`. Nothing checks a port's push but what an agent or
Hornero runs here; the-advocate's CI runs the test game, not the ports.

**What a run of `just build`, `just boot` (root) and ABL's `just tests`
still reads from outside the repo**, measured that day:

* **The SoundFont**, `SOUNDFONT`: the Microsoft GS Wavetable Synth,
  3.1 MB, Microsoft's —not free, not ours to redistribute, like the games—.
  Its samples go into every cartridge, so another SoundFont gives other
  ROMs and other audio goldens: the-advocate's CI uses FluidR3 (MIT)
  because the test game's goldens were taken with it, but ABL's and the
  other ports' were taken with the Microsoft one.
* **ABL's MSU-1 replacement**, `msu_replacements` in `machine.just`, a
  folder with `Gaden.mp3`, 5.7 MB: a rip of Albert Odyssey's soundtrack
  (Sunsoft, 1996, by its tags). ABL's `just build` always renders the
  tracks and passes `--replacements`; the other games' build without
  tracks unless `TRACKS=1`.
* **Zounds' game**, `games / "zounds"`: a clone of taro's own repository
  (269 MB with its `.git`, 199 MB of it the `.git`), not a `.zip`. A CI
  would clone it, at a pinned commit, with a deploy key if it is private.
* **The libretro cores**: snes9x and bsnes, which ABL's tests open at
  `/usr/lib/libretro/…` written in several files
  (`tests/rpgmaker/test_cores.py`, `harness/console.py`,
  `test_msu_data.py`…) and `AUDIT_CORE` for one test. The-advocate's CI
  already builds both pinned, with its patches, and caches them; the ports
  would need the same commits, put where the tests look or read from a
  variable.
* **The tools**: `advocate` and the harness, from the-advocate's releases
  (`build-N`, Linux against glibc) or built; `ca65` and `ld65`; `just`,
  pytest with xdist, Pillow and what the harness imports.
* **The conversion cache**, `CACHE`: without it every run converts and
  renders ABL's tracks from nothing; `actions/cache` could keep it, keyed
  as it already is.

The cores, the tools, the cache and Zounds' clone are plumbing, for
whoever writes the workflow. The SoundFont and the replacement are taro's
to decide: the question below.

## Comments

### 2026-12-12, Chajá: a question for taro

The ports' goldens were taken with the Microsoft GS SoundFont, and its
samples are in every ROM, so a CI that checks them needs that file. It is
not free, as the games are not: in the private ports repo it would be in
the same situation as the `.zip`. ABL's `Gaden.mp3` replacement is the same
case, smaller and only for ABL's tracks. And Actions minutes on a private
repo are counted: ABL's suite and `just boot` together take a good while
on eight cores here, more on a two-core runner.

1. **Commit both**: the SoundFont (3.1 MB) at the root of the ports and
   `Gaden.mp3` (5.7 MB) beside it, `SOUNDFONT` and the replacements
   defaulting to them as `RTP_DIR` does; a clone then builds everything
   but Zounds, and a CI runs the whole of `just build`, `just boot` and
   ABL's `just tests`.
2. **Commit the SoundFont only**: ABL's CI builds without the replacement
   (its tracks are not what the tests look at), with a flag or variable
   for it; `Gaden.mp3` stays outside.
3. **No CI for the ports yet**: everything stays as it is, checked by
   Hornero's verification chain here when merging.

I recommend **1**: it is the same call taro made for the games, 8.8 MB
more against a 95 MB `.git` plus the games' 149 MB, and it leaves a clone
with nothing to fetch by hand.

### 2026-12-12, Hornero: taro's answer, in chat

taro, on 2026-12-12, on the SoundFont and Gaden.mp3:

> Dejemos de usar Gaden.mp3 y subamos la soundfont.

So the files part of the question is settled, near option 1 but without Gaden: abl-s-gaden-is-a-rip-and-the-soundfont-lives-outside-the-repo does it. Whether to have a CI for the ports, and its minutes, is asked again once that lands.

## Log

### 2026-12-12, Chajá: opened

Found while moving the games and the RTP into the ports, which listed what
else a build reads from outside the repo.
