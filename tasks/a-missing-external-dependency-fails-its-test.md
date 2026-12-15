---
name: "A missing external dependency fails its test"
description: "A test whose external dependency is not found —SOUNDFONT, DITTO_CORPUS, SuperFamiconv, ca65 and ld65— passes or skips today with a message nobody reads; taro's direction is that it fails, loudly, saying what is missing and how to give it, so nobody has to remember or document which test needs what"
type: refactor
status: doing
author: taro
agents: [Hornero, Carpintero]
assignee: carpintero
links:
  relates: [superfamiconv-as-an-oracle-for-palette-packing, advocate-guides-its-user-through-what-it-needs]
---

taro, on 2026-12-05, in the chat, after the review found that
`snes/adeleine/tests/superfamiconv.rs` passes without comparing anything
when SuperFamiconv is not on the PATH —which is CI's case—:

> Algo que vengo pensando, para todas las dependencias externas, es que
> falle ruidosamente si no se encuentran. […] Creo que esto, al menos, nos
> libera de tener que recordar y/o documentar estos casos.

Today's rule, in AGENTS.md ("Their tests do not depend on a game. What
needs one is skipped with a message without its variable"), is what this
replaces. In Rust a "skip" is an `eprintln` and a pass: the suite's
summary cannot tell it from a test that ran.

## What to do

* Find every test that skips or passes when an external dependency is
  missing: the Rust tests that print "skipped" (the SoundFont of
  `rm2k-snes-audio`, Ditto's corpus, SuperFamiconv, ca65/ld65 for
  Goombario), and the pytest skips for a missing variable or binary. Not
  the skips for what a core cannot do —bsnes's VRAM or SRAM—: those are
  not dependencies.
* Make each fail with a message that says what is missing and how to give
  it (the variable, the binary, where it is built from).
* CI either gives it —it already installs fluidsynth and a SoundFont, and
  builds cc65— or leaves the test out **by name**, in the workflow, with
  why (Ditto's corpus is the games: it cannot be there). A test left out
  is then a line someone wrote, not a silence.
* AGENTS.md's rule changes with it, in the same change.

## Log

### 2026-12-05, Hornero: opened, from taro's direction

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Carpintero

Taken for Carpintero.
