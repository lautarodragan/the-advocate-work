---
name: "The test game's vblank probe, as heavy as ABL's memory"
description: "ABL's test-vblank measures the heaviest vblanks a real game gave —the memory's sepia, a window over the layer above, the arrow's colours, the water—; the test game's terrace measures the same window code lighter. A scene that stacks the same load, proven by going red on the runtime before the 2026-11-15 fix, lets ABL's cartridge go"
type: test
game: test-game
status: doing
assignee: aguara
agents: [aguara]
author: hornero
links:
  part-of: [abl-s-test-cartridges-become-test-game-cases]
  relates: [a-transparent-message-keeps-the-layer-above, the-test-game-a-transparent-box-over-a-scrolling-panorama]
---

ABL's `test-vblank` cartridge —`--vblank-probe`, case `vblank-memory`,
`tests/rpgmaker/test_vblank_budget.py` in the ports— walks A Blurred
Line's memory: map 4's sepia, then maps 5 and 6 with their message
windows without background over tiles of the layer above, the arrow's
colours and the ChipSet's water. On 2026-11-15 those vblanks ran past
their end on the console, green in every golden
([`a-transparent-message-keeps-the-layer-above`](a-transparent-message-keeps-the-layer-above.md)).

The test game's `test-vblank` —the terrace, map 9, `tests/test_terrace.py`
in the-advocate— measures the same window code over a scrolling panorama,
walkers and rain, but without a tint, without layer-above tiles under the
box and without animated water: lighter.

taro chose, on 2026-11-29, to move it with proof
([`abl-s-test-cartridges-become-test-game-cases`](abl-s-test-cartridges-become-test-game-cases.md)):

> Vamos con eso: creemos un test case que ponga a prueba todo eso, igual que el recuerdo de ABL, tal cual sugeriste. Apuntemos a eliminar todos los cartuchos de ABL (excepto release, obvio, y eventualmente release y debug separados).

**What to do**: a test game scene —the terrace loaded, or a map next to
it— that stacks the memory's load in one vblank: a tint, message windows
without background over layer-above tiles, the arrow's colours, animated
water; and a test that asks of the probe what ABL's asks (`MARGIN`). It is
proven as heavy if it goes **red on the runtime before the 2026-11-15 fix**,
as ABL's did (62 frames late). If it is, ABL's `test-vblank` cartridge, its
case and `test_vblank_budget.py` go. If it cannot be made red, that is
written here with what was tried, and ABL's stays.

## Log
