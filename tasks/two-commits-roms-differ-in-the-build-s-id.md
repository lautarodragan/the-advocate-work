---
name: "Two commits' ROMs differ in the build's id"
description: "Since every ROM carries the commits it was built from, a mechanical change can no longer be shown harmless by building the ROM before and after it and comparing byte for byte: the 18 bytes of the id differ, and nothing lets a build of a port fix them"
type: tooling
status: draft
assignee: hornero
agents: [Carpintero]
author: carpintero
links:
  found-in: [a-build-does-not-say-which-it-is]
---

Seen by Carpintero on 2026-12-11, with the-advocate `carpintero-build-id`
and the ports `carpintero-build-id`, writing
[a-build-does-not-say-which-it-is](a-build-does-not-say-which-it-is.md).

Every ROM now carries the tools' commit and the game's (`runtime/build_id.s`
in the-advocate). That is the point of it, but it breaks one of the
workflow's checks: **a mass rename or reformat is shown harmless by building
before and after it and comparing the ROMs byte for byte**, as each entry of
`.git-blame-ignore-revs` says. Across two commits, the tools' half always
differs, and the game's half does too when the change is in the ports.
`NO_CACHE=1` against the cache, at the same commit, still compares equal.

The test game does not hit it: its `[rom] fixed_build_id` fixes both
halves. A port does: the tools' half comes from `advocate`'s own git, the
game's from `--game-commit`, and only the second can be overridden from
outside.

## What to do

Not decided. Two ways that come to mind:

1. **A flag or a variable that fixes the whole id for one build**, e.g.
   `ADVOCATE_BUILD_ID="x y"`, which the comparison sets on both sides.
2. **Compare the ROMs without the id**: the reader knows where it is
   (`advocate build-id` finds the magic `BUILD:`), so a `cmp` that masks
   those 18 bytes would do. Then the cartridge's checksum in the header
   differs too, and would have to be masked as well.

The first keeps the comparison a plain `cmp`.

## Log
