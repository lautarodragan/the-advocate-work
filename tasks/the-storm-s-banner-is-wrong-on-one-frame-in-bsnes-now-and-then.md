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

### 2026-12-11, Tijereta: Reproduced, and a timing edge rather than garbage read

From the-advocate `da5076d5`, `pytest tests/test_storm.py -k bsnes-258`
alone: 5 red of 8. `~/scratch/tijereta/vblank/storm/diag.py` replays the
test's frames and logs the band's and window's state per frame: on the
red runs frame 84 is the only wrong one, and its state —`msg_state` 2,
`msg_upload` 1, `msg_waited` 1, `VBLANK_END_LINE` 1, `VBLANK_UPLOAD_LINE`
258— is byte for byte the same as on the green runs. What differs is
where in the frame the work lands.

* Writing `VBLANK_WRITES_LINE` (a probe word, garbage on bsnes) to 0
  before every frame made it green 12 times in 12: the probe's
  `vblank_wrote` then takes its `sta` branch, a few cycles more.
* With a probe of the line and dot (temporary, not committed) at
  `band_vblank`'s steps, on stall-258 frames: it starts at line 260,
  `band_colours`' CGRAM DMA ends at 261, dot 227-288 of 340, the
  `share_vblank` gate passes on 261 and its writes end on line 0, and the
  `HDMAEN` gate reads line 1. The dot moves some 60 from frame to frame.
  With the probe in, it never went red (6 of 6).
* Gating `band_colours` on `vblank_line`: 20 green of 20. But the
  control —the same `vblank_line` call, without skipping— was 12 of 12
  green too: any few cycles moved it off the edge. So not proven yet
  which write crosses; a finer stall is being swept to find the edge.

So it is the same family as its sibling: `flush_video`'s work after the
stall runs across line 261 into line 0 —`band_vblank` takes `HVBJOY` and
none of its CGRAM and channel writes ask `vblank_line`—, and the cycles
bsnes's power-on state shifts decide on which side of the edge it lands.

### 2026-12-11, Tijereta: The face's table took channel 5 from the band: fixed

**The cause.** With `bsnes_entropy` at None (WRAM zeroed) the storm at
stall 258 is green every time; at High, red 5 of 6. Delta debugging a
red run's power-on WRAM, poked into a zeroed run, came down to two
bytes: the high byte of the probe's `VBLANK_WRITES_LINE` ($7E6E4B) and
`FAR_VID + $A4` ($7E48C4). A bsnes of the system's commit with every
write to channel 5's registers, every reload of its table and every
`CGADD`/`CGDATA` write logged (in `~/scratch/tijereta/vblank/core/`,
not committed) showed what they do:

* frame 83's vblank went into `WAIT_CEILING`'s forced blank, and the
  face's last step (`msg_face_vblank`), run from there on line 10,
  pointed channel 5 at the face's table —while the band had it,
  `SHARE_CH5`—;
* in frame 84's vblank `share_vblank` pointed it back at `SHARE_TABLE`,
  but at stall 258 those writes land on line 0, around the HDMA's read
  of the address: on the red runs it read the new `A1T5` low byte, the
  old high byte and the old bank, and so its table from $7E:48C4
  —`FAR_VID`, which nothing initialised—, and painted the banner with
  that; on the green ones it read a line count of 0 there and the
  channel just stopped for the frame;
* the probe byte only moved it a few cycles (its `bcc` skips a `sta`).

**The fix** (the-advocate `9280f8b9`, branch `tijereta-vblank`):
`face_channel` does nothing while `SHARE_CH5` is set —`share_vblank`
already carries the face's lines in `SHARE_TABLE` through `SHARE_KEY`,
and `share_off` gives the channel back through `face_channel_far`—, so
a late `share_vblank` writes what is already there and the HDMA reads
the same table whichever half it sees.

**The stall of 260 or 261**: every vblank's work runs into line 0, and
before the fix the box and the banner stayed in each other's colours
from frame 87 on, on both cores. Same cause; green with the fix.
`test_storm.py` gains stall 260, red on both cores without the fix and
green with it: the test now catches this every run, not one in a few.

**Runs**: the old runtime (`da5076d5`) with the fix, 40 of 40 green at
stall 258 on bsnes (before: 5 of 8 red); the same plus one unused
FARBSS word, which made it red 12 of 12, 12 of 12 green; stalls 260 and
261 green on both cores; `test_storm.py` whole, 10 of 10.
