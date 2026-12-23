---
name: "A stage's cache key, once it is a library"
description: "When the stages live inside rm2k-snes-convert, the cache can no longer key a stage's answer by its own binary's hash; until a per-stage key as trustworthy exists, every answer is keyed by the converter's binary and any change throws them all away"
type: refactor
game: advocate
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-23T23:48:38-03:00
author: taro
assignee: taro
agents: [Carpintero]
links:
  relates: [abl-s-test-cartridges-become-test-game-cases, where-a-cold-build-spends-its-time]
  blocked-by: [the-stages-speak-json-nobody-types]
---

**Why**: since `be1f43a5` the stage cache keys each answer by the hash of
the stage's binary (`stage.rs` `key` in the-advocate), which invalidates by
construction and per stage: touching Wally keeps the event compiler's
answers. [`the-stages-speak-json-nobody-types`](the-stages-speak-json-nobody-types.md)
folds the stages into the converter as libraries, and keys every answer by
the converter's binary meanwhile: still safe, but any change to any stage
rebuilds everything —some ten minutes instead of one for a new worktree—.

> I think I prefer simplifying the architecture first, and solving the
> cache later.

(taro, 2026-11-23)

**What is asked**: a per-stage key that cannot go stale silently. The
candidates, none measured yet: a hash of each stage crate's sources and of
its path dependencies, computed at build time —the risk is a dependency
left out, which hands back an old answer and a wrong ROM without a
word—; or something Cargo already knows about each crate. Whatever it is,
it is verified the way the cache always was: `NO_CACHE=1`, and every ROM
byte for byte equal.

It goes after the stages are libraries.

## Log

### 2026-11-23, Hornero: written

Nothing done yet.

### 2026-12-18, Carpintero: done with the suites' time

Done in [`the-suites-take-considerably-less`](the-suites-take-considerably-less.md), the-advocate `ca4aca3e`: a hash of the sources of each stage crate and of every path dependency its manifests name, taken by the converter's build script, which stops the build on what it could not see. Every cartridge of the thirteen the same byte for byte, from nothing and from the cache; and an `advocate` compiled in another checkout found every answer of Vampires Dawn and Ib.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
