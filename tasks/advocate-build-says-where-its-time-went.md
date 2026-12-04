---
name: "advocate build says where its time went"
description: "`advocate build` prints no times; a line per phase of the converter and the dearest Wally maps, in `converter.log` and at the end, would have answered on its own why a cold build of Vampires Dawn takes 35 minutes"
type: tooling
status: doing
assignee: carpintero
author: carpintero
agents: [Carpintero]
links:
  found-in: [where-a-cold-build-spends-its-time]
---

Seen by Carpintero on 2026-12-04, doing
[`where-a-cold-build-spends-its-time`](where-a-cold-build-spends-its-time.md).

**What is missing**: a cold build gives no clue of where it spends its
time; only the music says it (`volume ceilings: … in 84.7 s`). Finding
out took timing spans patched into the-advocate and never committed
(a `timing.rs` in `rm2k-snes/project/`, and spans in the converter,
Wally, the cartridge and the music), because the machine allows neither
perf events nor `ptrace`.

**What would have been enough**: the converter's phases with their wall
time —preparing the maps, Wally's maps, compiling, the screens, the
music, the emission, `ca65`, `ld65`— and the five Wally requests that
took longest, in `converter.log` and as one line at the end of the
build. It is cheap: a few `Instant`s, nothing per call. The patch's
spans write a file only when `ADVOCATE_TIMINGS` names one; they were
for measuring, and are not the shape this should have.

### 2026-12-04, Hornero: promoted to `todo`

Promoted by Hornero when merging: taro's measuring task asked whether
this was worth keeping, and it is; it changes only what the build prints.

### 2026-12-04, Hornero: taken for Carpintero

At taro's request, alongside Cardón's lag work: the conflicts, if any,
should be small and mechanical.
