---
name: "Two commits' ROMs differ in the build's id"
description: "Since every ROM carries the commits it was built from, a mechanical change can no longer be shown harmless by building the ROM before and after it and comparing byte for byte: the 18 bytes of the id differ, and nothing lets a build of a port fix them"
type: tooling
status: doing
assignee: aguara
agents: [Carpintero, Aguará]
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

Way 2, through the linker's symbols: see the log, taro's of 2026-12-11. The two ways first considered:

1. **A flag or a variable that fixes the whole id for one build**, e.g.
   `ADVOCATE_BUILD_ID="x y"`, which the comparison sets on both sides.
2. **Compare the ROMs without the id**: the reader knows where it is
   (`advocate build-id` finds the magic `BUILD:`), so a `cmp` that masks
   those 18 bytes would do. Then the cartridge's checksum in the header
   differs too, and would have to be masked as well.

The first keeps the comparison a plain `cmp`.

## Log

### 2026-12-11, Hornero: promoted by Hornero: way 1

Verified (the test game needs its own fixed_build_id for the same reason), the fix is tooling only and changes nothing seen or heard: an environment variable that fixes the whole id for one build, which the byte-for-byte comparison sets on both sides. Way 2 would also have to mask the header's checksum, and every reader of the ROM would need to know it.

### 2026-12-11, Hornero: taro chose way 2, with the linker's symbols

taro, in the chat, answering the promotion to way 1:

> Pensé que tal vez podríamos tener un pequeño script que compare ignorando esos bytes. Como los ubica el linker, tal vez podemos sacarlos de la tabla emitida?

So way 2, without the magic search: the comparison takes where the id lands from the `.dbg` that `ld65` leaves beside each ROM —the build id's symbol and its size—, on each side, and masks those bytes and the header's checksum and complement, which change with them; everything else compares byte for byte. Nothing in the build changes, and it also compares two ROMs already built, which way 1 could not. Whether it is a recipe of the-advocate's `justfile` or a subcommand of `advocate` is the implementer's call (it goes into a verification chain, so not a throwaway script); `.git-blame-ignore-revs`'s header and AGENTS.md's mention of the comparison point to it.

### 2026-12-11, Hornero: taken for Aguará

taro, in the chat:

> Joyi. Querés lanzar esa tarea para armar el script?

Launched Aguará, from the-advocate's local main with the build id merged (`da5076d5`).
