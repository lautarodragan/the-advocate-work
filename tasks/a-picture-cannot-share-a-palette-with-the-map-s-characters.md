---
name: "A picture cannot share a palette with the map's characters"
description: "A picture drawn as objects only shares sprite palettes with other pictures, so on a map whose characters and battle-animation box take all eight, even a one-colour picture is not drawn: ABL's ABLrec on map 45"
type: feature
status: doing
assignee: calandria
author: hornero
agents: [Calandria]
---

ABL's map 45, "Security Footage", has a parallel page (event 10 at (0, 1))
that blinks a "REC" in the bottom-right corner: `ShowPicture 1 'ABLrec'`
at (250, 200), 50 %, with its transparent colour. ABL's `release` does not
draw it; the converter says, on 2026-12-12:

    map 45: WARNING, the pictures "ABLrec" aren't drawn here: the map uses 7 sprite palettes and the battle animation's box one and they need 1 more

`share_palettes` in `rm2k-snes/convert/src/pictures.rs` (the-advocate)
lets pictures share palettes among themselves —each in the first that
takes its colours, within `NEAR`—, but every palette it answers is a new
sprite palette from the top, so the characters have to leave one. Map 45
uses six `ShowBattleAnimation`, so the eighth goes to the animation's box.
And `Picture/ABLrec.png` is **one colour**, (128, 0, 0), over index 0: a
free entry, or a red within `NEAR`, in any of the seven character palettes
would hold it. Decided debt until now
([`several-pictures-in-sprites`](several-pictures-in-sprites.md), the
book's `divergences/what-pictures-as-sprites-do-not-model.md`).

taro asked what stops it now, and, to option 1 of the answer:

> Dale, y lanzala.

What to do:

1. **Measure first**: map 45's seven character palettes —how many entries
   each leaves free, and the nearest colour to (128, 0, 0) in each—; and
   across ABL and the other ports, which maps lose a picture to "need N
   more" today, and how many would get it back with this.
2. **A picture may go in a character palette** that has room for its
   colours, or holds them within `NEAR`, before a new palette is asked
   for, as pictures share now. What blocks it is said and kept: a picture
   whose number the map tones (it tones its palette, and the characters in
   it would take the tone), a character palette that is toned or flashed
   (`FlashSprite` on map 45), anything else measured.
3. ABL's map 45 draws "REC" blinking where RPG_RT does; a test in the
   test game for the general case (its next free map is Map0086).

## Log

### 2026-12-13, Hornero: opened and taken for Calandria

Taken for Calandria, from the-advocate a6656ba8, ports d02e28a2, docs 374e00b; test-game Map0086 is hers.
