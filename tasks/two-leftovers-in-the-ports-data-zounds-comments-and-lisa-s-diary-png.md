---
name: "Two leftovers in the ports' data: Zounds' comments and LISA's Diary.png"
description: "Map 190's comments cite a README that is gone, and LISA's data has an image a fresh import does not bring"
type: chore
status: queued
status-changed: 2026-12-24T20:14:31-03:00
created: 2026-12-24T20:12:45-03:00
author: tijereta
assignee: hornero
---

Seen comparing each port's `data/` with its game dumped anew, at ports
`a8188311`:

* `zounds/data/maps/Map0190.json`: the four comments in place of picture 49 say
  `see patches/manual/README.md`, gone since 2026-12-12. The why is in the
  book's "What the port changes" of Zounds.
* `lisa-the-first/data/CharSet/Diary.png`: the game has `Diary.bmp` and
  `Diary.png`, and `advocate import` brings only the first, which is the one
  that counts. No map names either. The `.png` can go, and with it its paragraph
  in `lisa-the-first/data/README.md`.

## Log

### 2026-12-24, hornero: Promoted by Hornero, and queued

Verified, with one right fix and nothing seen that changes. It waits for tonight's next merge of the ports, whose suites it shares.
