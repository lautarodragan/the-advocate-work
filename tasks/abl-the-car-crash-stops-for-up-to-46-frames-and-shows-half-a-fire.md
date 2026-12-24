---
name: "ABL: the car crash stops for up to 46 frames, and shows half a fire"
description: "The race of Escape Lashe City: on a crash the game stands still for 18 to 24 frames, three times, and the fire's drawing is on screen without its lower part for two frames"
type: bug
game: abl
status: testing
status-changed: 2026-12-24T16:25:24-03:00
created: 2026-12-24T12:10:11-03:00
author: taro
assignee: taro
agents: [Carpintero]
---

Reported by taro on 2026-12-24, on the build of the-advocate `78fb867a` and the
ports `1911f9c2`. The frames and `runs.txt`: `/shared/bug-reports-etc/abl/car-crash-animation-lag`.

> exactamente eso. creo que antes no ocurría. debe ser causado por los cambios de anoche — animaciones grandes vs fluidas, etc. además, en los cuadros 222101, 222102 se ve el fuego incompleto — como que lo renderizamos sin que haya terminado de cargar. en 222103 se ve completo.

![frames 222101 and 222103: the fire without its lower part, and whole](images/abl-the-car-crash-stops-for-up-to-46-frames-and-shows-half-a-fire/222101-and-222103.png)

It is Escape Lashe City, maps 49, 52 and 54: a car on the hero's cell shows
animation 141, `Escape Lashe BOOM`, on the hero, waited, and jumps to map 50,
which sends back to the lap.

In `runs.txt` the screen is the same for 21 frames from 222071, 24 from
222103 and 18 from 222147: the fire is on, the cars and the camera do not
move, so those three are stops. The run of 46 from 222229 is not one: it is
black, the change to map 50, and the next thing on the screen is its text
box. The rest of the scene changes every one or two frames.

## Log

### 2026-12-24, Carpintero: What the stops are: three sound effects that go up late

Reproduced by the scene's own events, at the wheel's rest: the car goes straight along lane 26 into the one at (101, 26) of map 49, map 50 sends it back, and it crashes again. The second crash, with MSU-1 and the tracks, stops for **20, 24 and 18 console frames, on ticks 0, 8 and 22 of the animation: its frames 1, 5 and 12, the ones that play `Flame2`, `Thunder6` and `Flame3`**. taro's 21, 24 and 18.

A teleport's sound effects go up in the idle end of the ticks since 2026-11-22, and one asked for before its turn goes up whole in that tick, 14 to 18 KB each. On the race no tick leaves room: with 41 parallel pages it ends some nine lines past the line the uploads stop at. So after coming back from 50 the three still waited; on the first crash, after the messages, only `Thunder6` did.

**The name's 46 frames are not a stop**: 222229 to 222274 is black, the change to map 50. The file's name stays.

**And it was not born last night.** The build of the day before, the-advocate `18f58258` with the ports `711a1546`, gives the same count to the frame. Without the tracks there are no stops, in either.

| second crash, console frames | stops | the animation's first 37 ticks last |
|---|---|---|
| `18f58258` / `711a1546`, the day before | 20, 24, 18 | 114 |
| `78fb867a` / `1911f9c2`, what taro played | 20, 24, 18 | 114 |
| `8716e96e` / `457c4d65`, `main` | 20, 24, 18 | 113 |

On tick 37 another car is on the hero's cell and the animation starts over, as in RM2k. RPG_RT under Wine, the whole animation: 46 to 51 frames of 60 a second in two crashes, where its 24 frames are 48.

Without the stops it still took two console frames on half of its ticks: the ones that build a row of the fire, some 70 lines over a turn that already takes 226 of 262.

### 2026-12-24, Carpintero: The half fire: a drawing of two rows on a map with two

The path is `anim_frame_due`'s: when the new drawing did not fit whole beside the one shown, it went over it from the map's first row and showed each row as it came. That was thought of for two drawings of the same rows, where the old one's stay. With the old one shorter there is nothing under the new one's second row: frame 4 of 141, two rows after a drawing of one, on map 49's two rows, is half a fire until the second goes up, two console frames. The other way round, a row of the old one was hidden before the new one came. Not the camera, nor `global`, nor the second name table.

### 2026-12-24, Carpintero: At RM2k's speed, and no drawing in part

Branch `carpintero-crash` in the-advocate, the ports and the book, over `8716e96e` and `457c4d65`; the same counts at `bd27d7c5` and `4c8974d1`, with `main` merged.

| console frames | stops: first crash / second | its first 45 ticks last, first crash | its first 37, second crash | part of a drawing on the screen | rows of two drawings |
|---|---|---|---|---|---|
| `18f58258` / `711a1546` | 24 / 20, 24, 18 | 94 | 114 | 8 | 6 |
| `78fb867a` / `1911f9c2` | 24 / 20, 24, 18 | 94 | 114 | 8 | 6 |
| `8716e96e` / `457c4d65`, `main` | 24 / 20, 24, 18 | 93 | 113 | 8 | 6 |
| the branch | none | 47 | 39 | 0 | 0 |

(The last two columns, over the two crashes.) Beside RPG_RT under Wine, frame by frame, the fire, the cars and the fade to 50 now go together: `/shared/captures/2026-12-24-abl-car-crash/`.

What does it, each in its commit:

* **The effects a map leaves in ARAM stay there for the next** (`runtime/kept_effects.s`): 50's four are among 49's nine, in the same version, so a crash and back uploads nothing. With MSU-1 every load forgot them all, because nothing said which package's version was there; the length says it. It holds for every map and every game. An effect asked for half up goes on from there.
* **A drawing is shown with its last row**, which is the only one that may go over the old one; when more have to, the old one's rows stay under the new ones. Two drawings of two rows need three rows for that, so a map whose layout leaves fewer takes another that has them, if it fits: 9, 20, 49, 52 and 318.
* **141 travels uncompressed**: one half bank of the seven free.

62 on map 147 had 4 console frames with rows of two drawings and has none; 81, 82, 91 and 78 last the same.

**What is left**: maps 2, 95, 207 and 285 have one or two rows and no layout with more. There, with two rows, two drawings of two rows still change a row at a time, for a console frame, over each other and never with a hole; with one, there is nothing to change by parts. A map that plays an effect in its first ticks, with no time left in them, still stops for it the first time.

### 2026-12-24, Carpintero: What was run

the-advocate `bd27d7c5` and the ports `4c8974d1`, with `main` merged (`157bbe02`, `9baa8277`): `just test`; `just lint`; the test game whole, on both cores, 2804 passed; A Blurred Line's suite, 660 passed; every port built, and `just boot`, 653 passed; the tests of `rm2k-snes-mapdata` and `rm2k-snes-convert`, and every crate's before the merge.

New tests, red without the change: `tests/test_kept_effects.py` and `test_no_drawing_is_shown_in_part` in the test game, `tests/abl/test_race_crash.py` in A Blurred Line. Nine goldens of the test game changed: several had a burst cut in half. Three of A Blurred Line's are the same pixels under another name.

**Not covered by a test**: that a drawing of two rows on a map with only two never has a hole —the test game has no such map left, and A Blurred Line's 95 was not played—; laps 52 and 54, seen only by the race's playthrough; and the console: how long an upload takes there was not measured.

The far RAM is short in Vampires Dawn: with `main`'s pictures in turns and the first version of this, it was four bytes over; now 66 are left.

### 2026-12-24, Carpintero: And with Calandria's merge

the-advocate `95034106`, the ports `f596f88d`: A Blurred Line's suite, 661 passed; every port built; the test game's animations, kept effects and moved events. Not the whole test game nor the ports' boot again.

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 2ee542dd, the ports 29488b18.
