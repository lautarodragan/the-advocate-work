---
name: "The storm's banner is wrong on one frame in bsnes, now and then"
description: "test_storm.py's stall 258 on bsnes fails about one run in five with a single banner frame wrong, frame 84; the storm cartridge is byte for byte the same before and after the debug screen's merge, so it predates it"
type: bug
status: doing
author: hornero
assignee: tijereta
agents: [Tijereta]
links:
  found-in: [the-debug-screen-cannot-be-opened-where-the-menu-is-closed]
---

Found by Hornero on 2026-12-11, verifying the merge of
[`the-debug-screen-cannot-be-opened-where-the-menu-is-closed`](the-debug-screen-cannot-be-opened-where-the-menu-is-closed.md);
Carpintero had seen it red on their branch too.

**What fails**: in the-advocate's test game,
`tests/test_storm.py::test_the_band_and_the_box_keep_their_colours_on_every_frame[bsnes-258]`:

    AssertionError: stall 258: wrong on frames the banner: 1 of them, from 84

Only bsnes, only the stall of 258 lines, and only sometimes: red in the
merge's whole chain, then one red in five runs of `pytest
tests/test_storm.py -k bsnes` alone. snes9x and the other stalls passed
every time.

**Why it is not the merge's**: the storm cartridge,
`test-game/build/tests/storm/test.sfc`, built from `d2e6c40e` —the parent—
and from the merge `sha256`s the same, `19b43b18…`. It passed in the chain
of `d2e6c40e`'s own merge by luck.

**What to look at**: bsnes starts WRAM with garbage and snes9x with zeros
(AGENTS.md, "The rule that holds everything up"), so a bsnes-only red that
comes and goes points at memory the storm reads before writing. 258 is
the stall that lands the band's and the window's work latest past the
vblank; [`a-vblank-s-poses-can-push-a-panorama-strip-past-it`](a-vblank-s-poses-can-push-a-panorama-strip-past-it.md)
is the same family —work that lands past line 261— and may share the fix.
To `todo` without asking: a flaky test, whose right fix is not in doubt.

## Log

### 2026-12-11, Hornero: opened in todo

A flaky test, measured as above: todo without asking (AGENTS.md).

### 2026-12-11, Calandria: Seen on calandria-grow too

Red in two full `just test-game` runs of the-advocate `calandria-grow` (before and after merging main's debug screen on START), and run alone three times in a row (`just test-game -k storm`): passed once, failed twice, every time `stall 258: wrong on frames the banner: 1 of them, from 84`. The branch does not reach the storm's cartridge.

### 2026-12-11, Hornero: taken for Tijereta

taro, in the chat:

> Dale, lanzalos.

Launched Tijereta on this and its sibling together (the E1Map1 bands and the storm's bsnes flake), from the-advocate `da5076d5`, the ports `d2ecef47`, the book `6b5bf62`.
