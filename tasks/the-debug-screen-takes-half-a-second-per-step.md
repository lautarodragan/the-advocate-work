---
name: "The debug screen takes half a second per step"
description: "Each step that changes the debug screen's list shows whole some 30 to 42 frames after the press, measured in the suite's snes9x, and taro feels the lag on every input; in Mednafen and on the FX Pak each letter its font cache misses is also a seek in the .msu, not measured"
type: perf
status: doing
author: hornero
assignee: Mulita
agents: [Mulita]
---

> Pregunta random: hay chance de que el debug menu sea más rápido? Tiene
> bastante lag en respuesta a cada input. Puede que ya esté optimizado al
> máximo (está componiendo texto en alta resolución horizontal), pero si
> pudiera ser algo más rápido sin introducir demasiada complejidad o
> sacrificar cosas (sobre todo, no sacrificaría nada del juego "normal"),
> lo consideraría.

taro, 2026-11-28, in the chat.

**What is known**, read in `runtime/debug_screen.s` and `text_layer.s` of
the-advocate at `7e13f372`, nothing measured anew:

* Every input that moves something goes to `changed`: `range_set`,
  `compose`, which clears the text layer and writes the whole screen's
  records again. The layer typesets only the rows whose record changed
  (`tl_split` keeps the ranges' head), so a step in the list —only the
  bar moves— costs little, but **a step in the ranges or a page flip
  changes the list's ten rows**, and those are typeset letter by letter
  in the frames' idle time, up to `TL_LAST_LINE`.
* Measured on 2026-10-20 (`the-debug-screen-redraws-and-goes-wide`): such
  a step settles **30 to 42 frames** after the press, in two goes,
  because a page of the list takes some 140 quads and the pool switches
  halfway. The suite's `SETTLE` is 60 for that reason.
* The font comes from the `.msu` since 2026-11-16
  (`the-debug-screen-in-the-msu`): a letter and phase the cache
  (`DBG_CSLOTS`, in `LZ2_BUFFER`) does not hold is a seek of the MSU-1.
  The suite's cores seek at once; that task wrote down **Mednafen, where
  each seek is one or two frames**, and the FX Pak, where it is an SD
  read, as not measured. If taro plays the screen in Mednafen, the misses
  may weigh more than the typesetting.

**What could make it faster**, none tried, each to be measured first and
none touching what the game does outside the screen:

1. The whole font into WRAM when the screen opens, one read, instead of a
   cache that seeks per letter, if it fits where the cache lives
   (`LZ2_BUFFER` up to `ANIM_DRAWINGS_END`, rebuilt when the menu closes).
2. The names precomposed by `rm2k-snes-screens` as tiles in the `.msu`,
   one strip per name, read and DMA'd instead of typeset: the converter
   does the work and the `.msu` grows; the ROM, nothing.
3. Typesetting's own cost per letter in the wide mode, profiled: where
   the 30 frames go between `tl_step`, the composer and the DMAs.

## Comments

### 2026-11-28, Hornero: a question for taro

What to decide: whether it is worth an agent's measurement, and then
whether to change it.

* **(a) Measure first** (recommended): one agent, no code change —the
  frames a range step and a page flip take in snes9x and in Mednafen, how
  many of them are cache misses, and on the FX Pak if taro says when it
  can be booted—, and hand back with the options above priced: frames
  won, bytes of `.msu`, lines of runtime. Then taro picks.
* **(b) Go straight to 1** (the whole font in WRAM), the cheapest guess,
  which only helps if the misses are the lag.
* **(c) Leave it**: the screen is a test tool and RPG_RT's own is not
  instant either.

### 2026-11-28, taro: (a), measure every idea

> Genial! Vamos con (a).
>
> Midamos todas tus ideas.
>
> Si esto sale bien, me gustaría considerar este modo gráfico para otras
> cosas, también. La pantalla de debug se ve MUY bien.

In the chat.

### 2026-11-28, Hornero: Mulita measures the three

(a), to Mulita: the frames of a range step and a page flip in snes9x and
in Mednafen, how many are font-cache misses, and each of the three ideas
measured —a prototype is fine where the measurement needs one— with its
price in frames, bytes of `.msu` and lines of runtime. No FX Pak until
taro says when it can be booted. taro's wish to use the 512-wide mode
elsewhere is noted: the report says, of each option, whether it is the
debug screen's alone or serves any 512-wide text.

## Log

### 2026-11-28, Hornero: opened from taro's question in the chat

### 2026-11-28, Hornero: to doing, Mulita measures

taro chose (a) and asked for every idea measured.
