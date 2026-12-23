---
name: "Zounds: the notebook's System darkens every message frame's grey line"
description: "With Zounds_Notas in the cartridge, the starting System's message frame loses its inner grey, (49,48,49), to the near black (24,24,24), in every box and choice cursor"
type: bug
status: done
status-changed: 2026-12-21T22:22:09-03:00
created: 2026-12-14T20:13:02-03:00
author: aguara
assignee: taro
agents: [Aguará]
links:
  found-in: [zounds-the-notebook-is-a-window-of-our-own]
---

Seen by Aguará on 2026-12-14, in Zounds, with the-advocate's
`aguara-notebook` (7772d14e) and the ports' `aguara-notebook-events`
(97906234): four of Zounds' goldens with a message box went red, each in
256 pixels (420 with a choice's cursor), and only there. The frame's inner
grey line, (49,48,49), is now (24,24,24), and the choice cursor's inner line
with it. Above, main; below, the branch:

![The ship's choice, before and after](images/zounds-notas-darkens-the-message-frame/before-after.png)

**Why, as far as it was followed**: the notebook's System, `Zounds_Notas`
—black and brown ink on paper—, is now in the cartridge, because common
event 29 switches to it. The text rows are shared by every System a
cartridge switches to (`common_rows` in `rm2k-snes/screens/src/stage.rs`),
so the starting System's window keeps fewer entries of its own, and its
reduction merges that grey into the black. That chain is read from the
code and matches what changed; the merge itself was not printed.

The new goldens are on the branch, in their own commit (ports 8aaadae6),
so the suite is green with the loss.

**How to see it**: any message box in Zounds, built from the branch; or
`tests/test_zounds_ship_messages.py` against main's goldens.

## Comments

### 2026-12-14, Aguará: a question for taro

Zounds' notebook as windows brings a second System, `Zounds_Notas`, into
the cartridge, and with it every message box's frame loses one grey: its
inner line goes from dark grey to almost black (the image above). What
should be done?

1. **Keep it**: the loss stays, one grey of the frame, in exchange for the
   notebook's dark ink on paper. The goldens are already on the branch.
2. **White ink in the notebook**: `Zounds_Notas` takes `Zounds_System`'s
   text colours, so the Systems share their text rows and the frame keeps
   its grey; the notebook's text is then white on yellow paper, which reads
   worse.
3. **The frame first in the reduction**: change the tools so a switched
   System's text gives way before the starting System's frame. It is work
   in the screens' window stage for every game, and the notebook's ink
   would lose a colour instead.

I recommend 1: the change is one shade on a thin line, and the notebook
reads as the game drew it.

### 2026-12-21, hornero: taro does not mind it: 1

taro, 2026-12-21: "el cuaderno de zounds no me importa realmente". It stays as it is, the first option.

## Log

### 2026-12-14, Aguará: opened

Found while verifying the notebook on the merged tree with the ports'
`just boot`.
