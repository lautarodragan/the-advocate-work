---
name: "Two messages in a row close the box between them"
description: "In RM2k two ShowMessage in a row keep the box open and only change the text; ours hides it and shows it again"
type: bug
status: doing
assignee: carpintero
author: hornero
agents: [Hornero, Carpintero]
---

taro, on 2026-12-09, playing Vampires Dawn in the build of the-advocate
83a9a55b and the ports b6b5ee71:

> en RPG Maker, por lo que vi, si hacés dos ShowMessage seguidos, no se oculta la caja de mensaje entre uno y otro — simplemente se mantiene abierta. Nosotros la escondemos y mostramos nuevamente.

What to do: find RPG_RT's rule —EasyRPG's `Window_Message` and
`Game_Interpreter` in `~/ref/easyrpg-player`: when the window closes and
when it stays for the next message, and what a face, a change of
`MessageOptions` or a command in between does to that—, `git blame` where
ours closes it, and keep it open where RM2k does, with a case in the test
game. It changes what is seen towards RM2k with nothing to choose.

## Log

### 2026-12-09, Hornero: taken for Carpintero

taro asked for it on 2026-12-09; taken for Carpintero.

### 2026-12-09, Hornero: opened

taro reported it on 2026-12-09, playing Vampires Dawn.
