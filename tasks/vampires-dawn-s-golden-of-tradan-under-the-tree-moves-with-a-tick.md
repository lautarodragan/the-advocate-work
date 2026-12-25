---
name: "Vampires Dawn's golden of Tradan under the tree moves with a tick"
description: "The capture counts frames from the arrival and the floor's flowers count ticks, so any change that makes the arrival a tick shorter or longer turns it red: three times on 2026-12-24"
type: test
game: vampires-dawn
status: done
status-changed: 2026-12-25T07:19:05-03:00
created: 2026-12-25T02:47:29-03:00
author: hornero
assignee: tijereta
agents: [Tijereta]
---

`test_tradan_shows_the_town_under_its_drifting_clouds`, in the ports'
`tests/test_vampires_dawn_tradan.py`: it runs 120 frames after arriving, and then
walks. A tick lost on the way moves the flowers' animation against the capture.
Calandria's own routes moved its golden one way, and Chajá's rose and Hurón's
bush each moved it back, with nothing else changed on the screen.

The capture has to wait for the same tick of the animation and not for a number
of frames, so that it says what it is for: the clouds, and the crown over the hero.

## Log

### 2026-12-25, Tijereta: the test arrives on the flowers' tick

Ports `tijereta-tradan`. The clouds, the hero and the walkers start with the arrival, and `anim_tick` goes by `ticks` less
`frozen_ticks`, since the console was turned on: they part when anything before takes a tick more. Waiting after arriving for
the flowers moves the clouds, and jumping from Tradan to Tradan again moves the draws of whoever walks at random there, who
came into the picture. So the test looks at where in the animation's cycle it arrived, and if it is not where the goldens
were taken, starts the game again and jumps as many ticks later. The goldens do not change.

**Shown** with every arrival made from 47 ticks shorter to 60 longer, one and one among them, by moving `frozen_ticks` as the
jump ends: green at all fourteen, where the test before was red at one more and at one less.

### 2026-12-25, hornero: On main: the-advocate 8018e7ac5, ports 15249b11, docs 8fbb97e

Every suite green on the merge: test game 2914, A Blurred Line 665, ports' boot 669, lint, just test and rust-test. Nothing to play.
