---
name: "ABL: the car crash stops for up to 46 frames, and shows half a fire"
description: "The scene with the big fire over the traffic: the game stands still for 18 to 46 frames at a time, and the fire's drawing is on screen without its lower part for two frames"
type: bug
game: abl
status: doing
status-changed: 2026-12-24T12:10:11-03:00
created: 2026-12-24T12:10:11-03:00
author: taro
assignee: carpintero
agents: [Carpintero]
---

Reported by taro on 2026-12-24, on the build of the-advocate `78fb867a` and the
ports `1911f9c2`. The frames and `runs.txt`: `/shared/bug-reports-etc/abl/car-crash-animation-lag`.

> exactamente eso. creo que antes no ocurría. debe ser causado por los cambios de anoche — animaciones grandes vs fluidas, etc. además, en los cuadros 222101, 222102 se ve el fuego incompleto — como que lo renderizamos sin que haya terminado de cargar. en 222103 se ve completo.

![frames 222101 and 222103: the fire without its lower part, and whole](images/abl-the-car-crash-stops-for-up-to-46-frames-and-shows-half-a-fire/222101-and-222103.png)

In `runs.txt` the screen is the same for 21 frames from 222071, 24 from
222103, 18 from 222147 and **46 from 222229**; the rest of the scene changes
every one or two frames. A row of an animation costs a turn or two, so stops
that long may be something else.
