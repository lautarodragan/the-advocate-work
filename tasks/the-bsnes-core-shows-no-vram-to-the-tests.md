---
name: "The bsnes core shows no VRAM to the tests"
description: "The test game's last skips of bsnes that are a core's limit are the cases that read the VRAM: the libretro target gives null for it, as it did for the WRAM and the SRAM, which two patches expose"
type: task
game: test-game
status: cancelled
status-changed: 2026-12-17T09:14:39-03:00
created: 2026-12-17T08:19:57-03:00
author: mulita
agents: [Mulita]
links:
  found-in: [the-test-game-s-bsnes-sram-skips-give-a-reason-that-no-longer-holds]
---

Seen by Mulita on 2026-12-17, on the-advocate `mulita-sram`. With the SRAM
exposed, the bsnes skips left in `test-game/tests/` are the ones of
`test_camera.py`, `test_marchers.py`, `test_nobody_dressed.py` and
`test_message_layer_above.py`, which read the VRAM, and one of
`test_compositor.py`, which compares two boots' WRAM and has nothing to do
with the core's interface.

`RETRO_MEMORY_VIDEO_RAM` could go in a patch like `bsnes-sram.patch`. Not
tried. What has to be looked at: the plain core draws with the fast PPU and the
audited one with the accurate one, each with a VRAM of its own, so the id has
to give the one in use; and whether the fast PPU keeps it as snes9x does, in
bytes, or in words.

What it would buy is little: those cases ask what the ROM uploaded, not what it
left uninitialised.

## Log

### 2026-12-17, mulita: written

Found counting the skips left; outside that task.

### 2026-12-17, Hornero: Cancelled

Cancelled by Hornero: six cases, which ask what the ROM uploaded and already run on snes9x, do not earn another patch of the core to keep.
