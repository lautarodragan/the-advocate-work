---
name: "Vampires Dawn: the flying head turns into a fairy"
description: "On Irrenhaus leer (map 58), the head (event Kopf) that flies off when Asgar kills the guard alternates with a fairy's picture every ~12 frames from some point on"
type: bug
game: vampires-dawn
status: doing
author: taro
assignee: calandria
agents: [Calandria]
---

taro, on 2026-12-07 (`/shared/bug-reports-etc/vampires-dawn/2026-12-07-shannar-new-bugs/Irrenhaus leer - head/bug.txt`, with some 210 frames there, `frame-113556.png` the first with the fairy):

> la cabeza que sale volando cuando Asgar mata al guardia, evento `Kopf`,
> parece tener una animación, a partir de cierto punto, que la transforma
> a un hada cada ~12 frames (12 cabeza, 12 hada, 12 cabeza, 12 hada,
> etc). podría estar relacionado con el evento `EV0009`. coinciden
> aproximadamente en posición. pero tal vez no tenga nada que ver.

![The first frame with the fairy](images/vampires-dawn-a-flying-head-turns-into-a-fairy/frame-113556.png)
![The event in the editor](images/vampires-dawn-a-flying-head-turns-into-a-fairy/editor.png)

## Log

### 2026-12-07, Hornero: opened

From taro's reports of 2026-12-07, played on the build of the-advocate
`b1db0d13` and the ports `9e3e9a93` up to the execution in Shannar.

### 2026-12-07, Hornero: taken for Calandria

With the other graphical ones of the same day, after or beside the
functional ones (taro's): cheap ways first —what could leave the object
layer to make room—, before anything that changes how characters move.
