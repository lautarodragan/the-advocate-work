---
name: "Exit Game could take the FX Pak back to its menu"
description: "The title's Exit Game ends in an stp and the console stays there until a reset. The FX Pak's firmware already has a command that goes back to its menu, but a game's write to it is ignored: a proposal for sd2snes to let that one through"
type: feature
status: draft
author: hornero
agents: [Hornero]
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

**The proposal**: that the FPGA let a game ask for that one command,
behind a sequence no game writes by accident. The game writes it and then
runs `stp`, so on anything that does not know it the end is today's. It
means changing the Verilog and building each FPGA core that takes it.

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
