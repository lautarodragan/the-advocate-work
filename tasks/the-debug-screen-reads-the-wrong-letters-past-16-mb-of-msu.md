---
name: "The debug screen reads the wrong letters, and may hang, when the .msu's pieces pass 16 MB"
description: "Its blocks of letters are found in units of 256 bytes added to a piece's unit, which is 512 once the region passes 16 MB: Unterwegs in Düsterburg's screen shows broken letters and then goes black, with the music cut"
type: bug
game: unterwegs-in-dusterburg
status: doing
status-changed: 2026-12-25T23:39:30-03:00
created: 2026-12-25T23:39:30-03:00
author: hornero
assignee: cardon
agents: [Cardón]
---

taro, 2026-12-25, in chat, on the build `7efd9a08a` / `2840877f`:

> encontré un bug en el debug menu. capturas en bug-reports-etc/uid/debug-menu/ (corré dedup primero). creo que crashea el juego. la música deja de sonar cuando la pantalla queda negra. imagino que está relacionado con la cantidad infinita de switches que tiene este juego, porque nunca me había pasado.
>
> si querés probarlo: lo único que hice fue pasar a la siguiente página, apretando →.

![Broken digits on the pages of 301 and 401, and the frame the screen goes black on, at 701](images/the-debug-screen-reads-the-wrong-letters-past-16-mb-of-msu/frames.png)

In the frames: from the page of 1 on, right, right…; at 301 some digits are broken and stay so until 501; past 701 the picture is cut
halfway down a frame, and is black from there.

**Why, by reading the code; not reproduced yet**: `pages` and the maps' records in rm2k-snes-screens' `debug_screen.rs` write where each range's block is
as units of `UNIT`, 256 bytes, from the piece's start, and `block_load` in `runtime/debug_screen.s` adds that to the piece's own unit, from `dbg_pages`.
The piece's unit is `256 << MSU_SPILL_SHIFT`, and since the poses went to the `.msu` this game's is the first cartridge with a shift, 1. So the sum is another
place of the file. The first word there is taken as how many letters the block has, and `block_take` gives twice it to a DMA into WRAM with no limit: a big
one goes round the WRAM, which would be the hang.

**It is not the number of switches**, and no other port has it: none passes 16 MB.

**No test covers a region past 16 MB**, as `test_every_branch_is_assembled.py` lists (`PAST_16_MB`).

## Log

### 2026-12-25, Cardón: reproduced, frame by frame

On the build taro played, in snes9x: START, down twice to the range of 21, and right. The digits break at 301, and after 701 the picture is black, as in the frames.
With the range of 1 it hangs at 201 already: which page depends on what the wrong place of the file has. The explanation above holds for the letters: at 301 the
screen takes 49344 for the number of letters of a block of 130, and at 801, where it goes black, 28784 instead of 72. For the hang, see the entry of the fix.

Another one found by reading `block_take`: with no slot of the cache left it asked for a DMA of 0 bytes, which is 64 KB. Fixed too.
