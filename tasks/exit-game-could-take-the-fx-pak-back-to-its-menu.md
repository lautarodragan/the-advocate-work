---
name: "Exit Game could take the FX Pak back to its menu"
description: "The title's Exit Game ends in an stp and the console stays there until a reset. The FX Pak's firmware already has a command that goes back to its menu, but a game's write to it is ignored: a proposal for sd2snes to let a ROM ask for it"
type: feature
status: testing
status-changed: 2026-12-17T03:11:36-03:00
created: 2026-12-17T02:55:01-03:00
author: hornero
agents: [Hornero]
assignee: taro
links:
  relates: [the-fx-pak-reaches-the-container-without-recreating-it]
---

From a conversation with taro on 2026-12-17. Read in the source, sd2snes
at `1.11.2` and the-advocate `41949962`; **nothing of this was tried on
the console**.

**Today**: the title's Exit Game fades the song and the screen and runs
`stp` (`exit_game` in `runtime/title.s`). The CPU stays stopped until a
reset. In the source of the firmware, snes9x, bsnes, Mesen2 and ares
nothing was found that takes an `stp` as "the game is over". With the
firmware's "Reset to menu" on, which is off by default, a short reset
then goes to its menu.

**What the FX Pak can do**: its microcontroller and its FPGA go on
running with the SNES's CPU stopped, and the firmware drives the
console's reset line (`snes_reset` in `src/snes.c`), which is what takes
a CPU out of an `stp`. So no code has to be injected. The in-game
button combinations do depend on a hook on the game's interrupts, so they
should stop working after an `stp`.

**What is already there**: while a game runs, the firmware's loop reads
`$2A00`, and `SNES_CMD_RESET_TO_MENU` (`$81`) in it resets the console,
saves the SRAM and goes back to the menu (`src/main.c`). But the FPGA
drops a game's write to that range unless it is unlocked
(`snescmd_unlock | feat_cmd_unlock | map_snescmd_wr_unlock_r`, in
`verilog/sd2snes_base/main.v`).

**The proposal**: that the firmware unlock that range for a ROM that asks
for it, by some mark it can read when loading (which one is theirs to
say). The game writes `$81` and then runs `stp`, so on anything that does
not know it the end is today's.

It looks like a change of the microcontroller's C alone, with the FPGA
cores as they are: the base core, the one for a game with no
special chip, already has the unlock, and the firmware turns it on by
writing 1 to `SNESCMD_MAP` (`$2BB2`), as `load_rom` in `src/memory.c` does
for "combo" ROMs. It opens the whole range to that game, not one command.
Letting only the one command through, or any game ask without a mark,
would need the Verilog.

**How to test it**: both parts are files in the SD card's `/sd2snes/`,
the firmware's and the cores', so a modified build is put there and the
official one put back after. Only taro does it: no agent writes in that
folder.

**Discarded**:

* **Detecting the `stp`**: the cartridge's bus does not tell an opcode
  from data, an `stp` run from WRAM does not go by it, and the silence
  after one looks like a long `wai`. A false positive resets someone's
  game.
* **Declaring the ROM a "combo"** (cartridge type `$CB`), for which the
  firmware unlocks that range: it also changes how the saves are handled,
  and it is not a standard type.

**What to do**: propose it to sd2snes, which is taro's to send, and only
if they take it, the write before our `stp`. Testing it needs the
console.

## Log

### 2026-12-17, Hornero: written as a draft

taro asked for it to be kept, to propose it to sd2snes some day. Nothing
was sent to them, and no code was changed.

### 2026-12-17, Hornero: The FPGA does not have to change

taro asked whether it needs the FPGA changed. Read again: the base core already has the unlock and the firmware's C turns it on for combo ROMs, so the first version of this draft, which said the Verilog had to change, was wrong.

### 2026-12-17, Hornero: taro's is an FX Pak Pro; how a firmware goes in and out

The Pro comes in two kinds, each with its own firmware file, both built
from this source: `firmware.im3` (`config-mk3`) and `firmware.stm`
(`config-mk3-stm32`, device name "FXPAK PRO STM32"). Which one taro has is
not known yet; `fxpak info` gives the name, and with both files on the
card it would not matter.

Read in `src/bootldr`, whose config and messages are the Mk.II's: the
Pro's own bootloader was not found in the repo, so this is expected of it
and not shown. At power-on a bootloader, separate from the firmware,
checks the file's header and CRC, flashes it **when its version differs**
from the one inside, and does not write over itself. So a test build needs
a version number of its own, and the official file put back is flashed
again by the same road.

To build it: `arm-none-eabi-gcc`, not installed here (some 2 GB), and
`fpga_mini.bi3`, which is not in the repo and would come from the official
release. Nothing was downloaded or built.

### 2026-12-17, Hornero: Taken: a test firmware

taro said to go on with a test: the ARM compiler installed, the official release downloaded, and for them a modified firmware, a small ROM and the official files to go back.

### 2026-12-17, Hornero: A test firmware, for taro

In `/shared/captures/2026-12-17-fx-pak-exit-to-menu/`, with the steps in
its README: the official 1.12.0, our firmware for both kinds of Pro, and
three ROMs. **Not run on a console.**

The change, on sd2snes `v1.12.0`, in `load_rom` of `src/memory.c`, as an
`else` of the combo's block: 1 to `SNESCMD_MAP` for a ROM with "MENU" at
`$FFB6`, the header's reserved bytes, and 0 for any other, since the FPGA
keeps the last game's value. Only C; no FPGA core is touched. The mark is
ours, to be agreed with sd2snes. The cores other than base and DSP do not
have the register.

The `fpga_mini` image the build asks for is not in the repo nor loose in
the release: it was taken out of the official `firmware.im3` and
`firmware.stm`, which carry the same one, packed.

Checked: both firmwares build, with the size and CRC of their headers
right, as in the official ones; the ROMs, in snes9x and bsnes, go blue, red
at a button, stay stopped, and start again with a reset. An unmodified
build differs from the official one, which some other compiler version
made.

For our ROMs, if it works: the mark in the header and the write before the
`stp` of `exit_game`.
