---
name: "The code banks are full: the next features do not link"
description: "With one night's branches together the test game's fullest cartridge went 349 bytes over in bank C1, and has 92 left in FF: the engine needs a sixth code bank, taken only by the cartridges that need it"
type: optimization
status: done
status-changed: 2026-12-24T10:36:51-03:00
created: 2026-12-24T08:56:35-03:00
author: hornero
assignee: aguara
agents: [Aguará]
---

Measured by Hornero on 2026-12-24, joining the night's branches
(`hornero-night3`, the-advocate `d71834a4`).

* The test game's `lint`, which carries every feature, went 349 bytes over in
  `$C1` (`FAR3`), and `release` 16. Moving `screen_dim.s`, 853 bytes, to `$C0`
  made it link: `lint` is left with 799 bytes in `$C0`, 504 in `$C1` and **92
  in `$FF`** (`FAR4`).
* Two branches on top of an earlier merge are over in `$C1` again:
  `tijereta-turns` by 855 in `lint` and 522 in `release`, `chaja-rose` by 422
  and 89.
* Of the ports, at `18f58258`: Zounds has 784 left in `$C1` and 890 in `$FF`,
  Vampires Dawn 915 in `$FF`.

**What is in the way of just adding one**, as `FAR3` and `FAR4` were added:
Vampires Dawn and The Longing Ribbon have no free bank nor half (`just
space`), so a sixth bank in every cartridge would push 32 KB of their data
out.

**A way to look at first**: a sixth segment that is only the linker's.
Where a cartridge's code fits, it is loaded into the room one of the banks
there are has left; where it does not, it takes a half bank of its own. The
build knows which from the sizes, with nothing to tune. What can go in it
is what is entered only with `jsl` and calls nothing near, as in `$C1`.

## Log

### 2026-12-24, Aguará: the build chooses the bank

The idea was right in what matters —a segment only the linker places— and
short in one thing: **a single sixth segment would stop at the first gap**.
What the three banks have left is in three pieces, and in Vampires Dawn's
debug build, with no free bank nor half, they are 4,987, 4,209 and 915
bytes. So it is not a segment but a kind of segment: any whose name starts
with `LOOSE_`, one per file, declared nowhere. The build reads their sizes
from `ca65`'s object and places them in `$C0`, `$C1` and `$FF`.

Where they do not fit, the code takes **the whole of `$FF`** and not any
half: the other free ones are in the slow 4 MB, and that one continues
`FAR4`. If the data was in it, the packing and `ca65` run again without it.
Where that does not fit either, the error names the segment, what each bank
has left and the bytes over.

* The code: `rm2k-snes/cartridge/src/loose.rs`, and Goombario's new check
  `near`: a near jump that leaves its segment.
* `space.json` has `loose_room`, and the build's last line and `just space`
  say it.
* Twelve files moved to loose segments, in their own commit. `near` found
  the thirteenth wrong: `audio_package.s` calls `msu_versions.s` near, only
  in the cartridge with an effect's tempos. It stays in `FAR2`.
* With the mechanism alone, before moving anything, every cartridge of the
  test game and every port's debug build is equal by `advocate compare`.

### 2026-12-24, Aguará: coded: what was run

the-advocate `aguara-sixth-bank` (three commits: Goombario's check, the
mechanism, the move), and the same branch in the-advocate-ports —`just
space` and ABL's `test_space`— and in the book. To install: `advocate` and
`goombario`.

* **Room.** The test game's `lint` had 799, 504 and 92 bytes in the three
  banks; now 18,918 bytes of its code are loose and a loose segment of
  33,314 still goes in. No port lost a bank or a half: Vampires Dawn's three
  banks go from 4,987, 4,203 and 507 to 3,707, 2,997 and 2,993.
* **The mechanism alone**, before the move: the test game's cartridges, the
  twelve ports' debug builds and ABL's are equal by `advocate compare`.
* The crates' tests of `cartridge`, `advocate`, `goombario` and `project`,
  `just lint`, `just test`.
* `just test-game`: 2,776 pass, 2 fail, both cores of
  `test_a_swap_keeps_the_carried_page`. `just boot`: 650 pass, 1 fails,
  `test_ib_s_box_of_four_lines`. The same three fail on `hornero-night3`
  without this. ABL's suite: 659 pass, 2 skipped.
* **The whole of `$FF`, which no cartridge needs today**, with a filler of
  9,000 bytes in a loose segment, not committed: the test game's `release`
  with its twelve files past `$FF:7000`, 365 cases of what they draw; and
  Desert Nightmare's debug build, whose data was in that half and is packed
  again, its 52 cases of the ports' boot. All green.
* **Not covered**: no case runs a cartridge with the whole of `$FF` until
  one needs it; what the build does then is tested in `cartridge`'s
  `tests/assemble.rs` on a toy program. And a `lda table, x` out of a loose
  segment that counts on another's bank is seen by ABL's
  `test_jumps_between_banks` only, not by Goombario.

### 2026-12-24, hornero: Merged and done

On main with the-advocate `78fb867a`, the whole of the suites green on it. Nothing of it is played, so it closes here.
