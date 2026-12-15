---
name: "Zounds: the notebook window flickers, clashes with messages and leaves its cursor"
description: "The notebook as ShowWindow: blue System frames on opening and closing, a ShowMessage over it drawn without its box or half-transparent, the selection rectangle and sometimes the text left on the map after closing, and the whole menu feels laggy"
type: bug
status: doing
author: taro
assignee: aguara
agents: [Aguará]
links: {}
links:
  found-in: [zounds-the-notebook-is-a-window-of-our-own]
---

Reported by taro on 2026-12-15, playing the delivery of
[`zounds-the-notebook-is-a-window-of-our-own`](zounds-the-notebook-is-a-window-of-our-own.md)
(the-advocate ad2cd3c4, ports 8aaadae6). Their captures, deduplicated, with
`runs.txt` in each folder for how many frames each one lasted:
`/shared/bug-reports-etc/zounds/`.

> Tiene varios temas que revisar.

**1. The System switches late on opening and closing.** For several frames
the notebook's windows are drawn with Zounds' blue System, not
`Zounds_Notas`: 33239–33246, for example.

![33239](images/zounds-the-notebook-window-flickers-clashes-with-messages-and-leaves-its-cursor/frame-33239.png)

**2. A ShowMessage clashes with the ShowWindow** (reading the first note):

> En 33247-33257 se empieza a renderizar el texto del ShowMessage pero sin la ventana. de 33259 a 33282 tiene ventana, pero semitransparente. en 33283 se vuelve opaca, y deja de verse el texto. en 33431 vuelve a ser semitransparente. 33514: vuelve a verse el cuaderno.

![33247](images/zounds-the-notebook-window-flickers-clashes-with-messages-and-leaves-its-cursor/frame-33247.png)
![33259](images/zounds-the-notebook-window-flickers-clashes-with-messages-and-leaves-its-cursor/frame-33259.png)
![33283](images/zounds-the-notebook-window-flickers-clashes-with-messages-and-leaves-its-cursor/frame-33283.png)

**3. The selection rectangle stays on the map after closing**, fixed on the
screen while Unamë walks: opened at 54873, closed at 55093, and from 55094
on the map with the rectangle. Sometimes the text stays too; taro found no
pattern.

![55094](images/zounds-the-notebook-window-flickers-clashes-with-messages-and-leaves-its-cursor/frame-55094.png)
![text stays](images/zounds-the-notebook-window-flickers-clashes-with-messages-and-leaves-its-cursor/text-stays-too-sometimes.png)

**4. It feels laggy.**

> También vale la pena ver las mediciones de cuadros idénticos. El menú custom en general se siente super laggy.

The runs of identical frames in `runs.txt` measure it: e.g. 33055–33066,
12 frames; 33091–33148, 58.

## Log

### 2026-12-15, Hornero: Opened

From taro's report and captures in /shared/bug-reports-etc/zounds/. Taken for Aguará, who wrote the notebook window.
