---
name: "The .msu effects' test asks bsnes for the same start twice"
description: "test_with_another_builds_msu_the_effects_come_from_the_rom compares two recordings sample by sample; on bsnes the same case starts at one of two points 62 microseconds apart, by the cartridge, and with huron-pictures it is red one run in two"
type: bug
game: test-game
status: done
status-changed: 2026-12-22T11:56:20-03:00
created: 2026-12-22T08:35:13-03:00
author: huron
agents: [Hurón, Hornero]
assignee: hornero
links:
  found-in: [a-picture-reduced-to-fifteen-colours-keeps-the-most-used-ones]
---

Found by Hurón on 2026-12-22, on the-advocate `huron-pictures`, `8299fb26`, against its `main`,
`4a9c63c9`. The branch touches neither `runtime/` nor the audio.

`test_with_another_builds_msu_the_effects_come_from_the_rom[bsnes]` alone, 24 times: 13 red on the branch,
none on `main`. It records Attack1 with an empty `.msu` and with another build's, and asks for the same
samples from the first that sounds.

**The two inputs are not what differs.** The empty `.msu` alone, eight consoles in a row, tick 574 in all:

| cartridge | first sample that sounds | against the first console's |
|---|---|---|
| `main` | 514733, the eight | the same, sample by sample |
| the branch | 515533 four times, 515530 the other four | those four, up to 28 of 26240 away |

Three samples at 48 kHz are two of the DSP's, 62 microseconds: the voice starts at one of two moments by
the console's power-on, and the core's resampling to 48 kHz then gives other values for the same sound. A
cartridge falls on one side of that or on the edge, and any change can move it: on `main` it is green by
where it falls. **Not found**: which wait of the ROM or of the SPC700 has that edge.

What the test wants to know, that nothing came from the other `.msu`, is whether the recording is the
ROM's sound and not the negated one, which is far more than 28 away. How to ask it without a number chosen for
this case is what there is to decide: each input recorded until its two starts are seen and the sets
compared, or the bytes the ROM uploaded to ARAM compared instead of the sound, which has no start at all.

## Log

### 2026-12-22, hornero: Fixed: the same sound, not the same samples

The two recordings have to be no further apart than the recording is from itself one sample later, the
finest step it can tell: no number chosen for this case. 24 runs on the merged tree, green on both cores.
The control, a `.msu` the ROM accepts, is red: 55126 away where a sample is 4482. Which wait of the ROM or
the SPC700 has the edge was not looked for: 62 microseconds in when an effect starts is not heard.
