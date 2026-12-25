---
name: "Vampires Dawn's golden of Tradan under the tree moves with a tick"
description: "The capture counts frames from the arrival and the floor's flowers count ticks, so any change that makes the arrival a tick shorter or longer turns it red: three times on 2026-12-24"
type: test
game: vampires-dawn
status: todo
status-changed: 2026-12-25T02:47:29-03:00
created: 2026-12-25T02:47:29-03:00
author: hornero
assignee: hornero
---

`test_tradan_shows_the_town_under_its_drifting_clouds`, in the ports'
`tests/test_vampires_dawn_tradan.py`: it runs 120 frames after arriving, and then
walks. A tick lost on the way moves the flowers' animation against the capture.
Calandria's own routes moved its golden one way, and Chajá's rose and Hurón's
bush each moved it back, with nothing else changed on the screen.

The capture has to wait for the same tick of the animation and not for a number
of frames, so that it says what it is for: the clouds, and the crown over the hero.
