---
name: "A picture's fade jumps between opaque and half transparent"
description: "A small picture is opaque, half transparent or not shown, so a fade is two jumps; its palette, moved towards the map's average colour as it fades, could make them much softer"
type: feature
status: done
status-changed: 2026-12-20T00:01:11-03:00
created: 2026-12-18T22:00:35-03:00
author: taro
agents: [Hornero, Calandria]
game: desert-nightmare
assignee: taro
links:
  relates: [desert-nightmare-two-of-the-intro-s-titles-cover-the-road-with-black, copies-of-a-picture-past-a-line-s-slivers-lose-the-one-in-front, a-picture-s-partial-transparency-is-reported-by-the-build]
---

taro, 2026-12-18, on the titles of Desert Nightmare's intro, map 9:

> las imágenes saltan de semitransparente a opaco y luego nuevamente a semitransparente de forma abrupta. supongo que esto no es un bug, sino la limitación de la SNES, respecto a la cual no podemos hacer nada

It is the console's: its colour math gives an object half and half with what
is under it, or a plain sum, and nothing between. The book says it in "What
pictures as sprites do not model": not shown from 76 % of transparency,
half from 25 to 75, opaque below.

**An idea to try, not measured** (Hornero's): the palette can change every
frame, and nothing of the fade is done with it today. With P the picture's
colour, t its transparency and M the average colour of the map under it:

* **below half**, opaque, with each colour at `(1-t)P + tM`: the letters go
  towards the road's colour;
* **from half on**, blended, with each colour at `2(1-t)P + (2t-1)M`, which
  halved with the map is RM2k's result but for M standing for half of the map.

Where the two meet, at half, one shows `(P+M)/2` and the other `(P+B)/2`, B
being the map itself: nearly the same on an even ground like a road. At the end
the letters' place is left as the map at half its contrast, and goes.

## What to find out (1 is done: see the log)

1. A mockup of the five titles' fades, frame by frame, beside RM2k's and
   today's, for taro to look at before anything is written.
2. What it costs: one palette per picture a frame; pictures that share one
   palette, or with a character; several copies at different transparencies.
3. Where it looks worse: over a ground of very different colours.

## Comments

### 2026-12-18, hornero: a question for taro

The mockup is in the log and in `/shared/captures/2026-12-18-a-softer-fade/`. Is the fade by column worth having, and where?

1. **In the engine, measuring first**: the runtime moves a picture's palette towards a colour as it fades, and the converter chooses that colour for each piece of the picture from what the map has under it: the most common one, which leaves the plants out by itself. It would serve every game. To measure before writing it: each zone takes a palette of its own, only four of the eight sprite palettes can be blended, and the copies at other transparencies ask for theirs.
2. **In the game**: the pictures prepared by hand and the event showing one after the other. Nothing new in the engine, but each step is other tiles and another picture to fit beside the map's, only for this scene, and the steps are as many as fit.
3. **As today**: two jumps.

I recommend 1: what is special to this scene is only which colour, and the converter can find that out. If the palettes do not reach, the copies can keep today's fade and the titles have the new one.

### 2026-12-19, taro: a comment

> I’d love (1) but doesn’t that require analyzing every possible way in which a non-opaque picture can show over the map? The map can scroll, the picture can move, and the map itself could change due to events or even a ChangeTileset.
>
> I fear static analysis would land close to actually running the scene, but would have to lend itself to edge cases and hard-to-debug bugs, and the algorithm might grow in complexity.

### 2026-12-19, hornero: you are right, so not by static analysis

You're right, and I withdraw that part. For the converter to know what is under a picture it would have to follow the scroll, the picture's moves, the event's changes and `ChangeTileset`, which is nearly running the scene. Bounded to simple cases, it would fail silently in the rest.

**The console can look instead of the converter guessing.** When a picture is translucent, the runtime knows where it is, where the map has scrolled to and which tiles are there now, whoever put them there. The converter would only leave one colour per map tile, its most common one, which depends on nothing in the scene. The runtime reads the colour of the tiles under the picture and moves the palette towards it.

* Scroll, moves, changed tiles and `ChangeTileset` need no case of their own: it reads what is there.
* If the colour it picks is poor, the fade is a bit off in the middle. The picture still starts and ends as it does today, so there is no broken state to debug.

**What I don't know yet**, and would measure before writing any of it:

1. Whether two colours per picture are enough, and how to split its pieces between them. Nova Production needs two, road and sand, and they change as the sand's edge scrolls by.
2. Whether there are palettes for that: only four of the eight sprite palettes can be blended, and the characters use them too.
3. How much of a frame it takes, and whether reading only when the fade starts is enough.

If it takes more than that, I'd leave the fade as it is today rather than let the algorithm grow. I'm taking this as research only, with nothing for you to decide until there are numbers.

### 2026-12-19, taro: a comment

> Let’s keep it a game patch for DN for now, then. If this comes up again, we can try and generalize.
>
> What we can do right now, if we aren’t already, is to log cases in which we process ShowPicture/MovePicture with an opacity other than zero, one or .5; these are the candidates we could try and build on, in a second phase. And we don’t need to handle every case if we make it a separate tool, a subcommand of advocate that _helps_ with these cases, lowering the amount of manual work required.

### 2026-12-19, taro: a comment

> Just thought about this, but this subcommand could be part of the interactive/TUI version of the build (if we ever get to it)

### 2026-12-19, hornero: a patch for Desert Nightmare, and the list

Agreed: a patch in Desert Nightmare's `data/`, nothing in the engine, and the runtime idea stays here in case this comes up again.

**We don't log them today.** It's now `a-picture-s-partial-transparency-is-reported-by-the-build`, and goes in the report each build already leaves. One addition to your rule: it also lists the fades. This very title goes from 100 to 0 in one `MovePicture`, so with only "other than 0, 0.5 or 1" it wouldn't show up.

The subcommand that helps, and the interactive build as its place, are written there as the second phase.

### 2026-12-19, Calandria: a question for taro

The fade is done in Desert Nightmare's `data/`, in a branch, with the pictures' tone and not with steps: it is continuous, and needs no new tiles. Sheets in the log, videos in `/shared/captures/2026-12-19-the-titles-fade-by-their-tone/` (`intro.mp4`, and `intro-slow.mp4` four times slower): EasyRPG, today and the patch side by side. Does it go in?

1. **As it is in the branch**: the titles come and go without jumps, and each leaves opaque with one copy; of "Desert Nightmare", "Desert" goes up and "Nightmare" down. What is lost is the blur of three copies, which the console cannot draw whole anyway.
2. **The fade, without copies**: the same, and the titles only fade away. Cleaner, and further from the game.
3. **As today**: two jumps, with the copies cut.

I recommend 1. With it or with 2, this scene no longer depends on your answer in `copies-of-a-picture-past-a-line-s-slivers-lose-the-one-in-front`.

### 2026-12-19, taro: an answer: (1)

> (1)

### 2026-12-19, hornero: (1): it is in

It's in the port now: the five titles come and go without jumps. Checked again with today's runtime: each title comes on the tick it did, and the scene ends on the same one.

To see in the next build: New Game, the walk on the road.

## Log

### 2026-12-18, hornero: A mockup: by column it is nearly RM2k's

taro, 2026-12-18, in chat:

> en lugar del color promedio, que va a promediar el gris de la calle, el amarillo de la arnea y el verde de las plantas, podríamos hacerlo por columnas. El scroll es 100% vertical, y la calle también lo es, así que lo que cae sobre la calle siempre cae sobre gris, y lo que cae fuera de la calle es amarillo o verde. En este segundo caso, creo que lo haría contra el color promedio de la arena, ignorando el verde de las plantas.

Drawn by a script over the ground of taro's own frames, at fifteen colours a
title and five bits a channel, with the blend the console does. Videos and
sheets in `/shared/captures/2026-12-18-a-softer-fade/`.

![Nova Production fading in: RM2k, today, one average colour, one colour by column](images/a-picture-s-fade-jumps-between-opaque-and-half/nova-production.png)

![Desert Nightmare fading in, the same four ways](images/a-picture-s-fade-jumps-between-opaque-and-half/desert-nightmare.png)

* **The road is columns 80 to 191** of the screen, and no column of the rest is
  anything but sand with plants: the edge falls on the 8-pixel grid, so every
  8x8 piece of a title is over one or the other but for the sand's ragged edge.
* **By column**, the jump at 25 % goes and the one at 75 % is small; the steps
  that are left are hard to see. Where a plant passes under the letters it shows
  through as today from half on, and not below half.
* **One average colour** is better than today, and wrong on both sides: the
  letters go dark over the sand and light over the road.

Not in the mockup: the copies each title leaves with.

### 2026-12-19, hornero: Research: the colour read at run time

taro's doubt rules out choosing the colour by static analysis. What is left to
measure is the runtime reading it from the tiles under the picture: the three
points of the comment of today. No code for the engine until then.

### 2026-12-19, hornero: It is a patch of the game now

taro's decision of today. The fade is prepared in the port's `data/`: the
titles' pictures by hand, by column as in the mockup, and the event showing one
after the other. The research of the colour at run time is not done.

It waits for `desert-nightmare-two-of-the-intro-s-titles-cover-the-road-with-black`,
which changes how these same titles are drawn. First thing to measure: how many
steps fit beside the map's own tiles.

### 2026-12-19, hornero: Taken by Calandria: what fits, and a first version

The titles are drawn over the road since this morning, so what they leave free
on map 9 can be measured: first how many steps fit, and then a first version in
the port's `data/` for taro to look at.

### 2026-12-19, Calandria: the fade by tone: what it costs, and a first version

In the ports' branch `calandria-fade`, from `ea18dcb3`; built with the-advocate
`b279c860`. No engine work.

**What map 9 leaves**, measured on its build of today:

* **Tiles**: 320, of which the titles took 308. Cut in a half over the road and
  another over the sand, each from its best corner, they take from 270 to 317,
  the fewer tiles the more objects.
* **Palettes**: the characters take two of the eight, so six, of which **only four
  can be blended**.
* **A line**: 34 slivers; a title takes 11 to 17, so two of the wide ones.

**What a step drawn by hand would cost**: no tiles, since pictures with the same
shape and the same order of colours share them already, but **a palette each, and
two by column**. Four can be blended: two steps in all, with no copies. So 2, 3
and 4 steps were not drawn.

**A tone gives it without steps.** `MovePicture` tones a picture every frame, and
a tone takes a channel to black or to white by any amount, so the titles' orange
can be taken to the road's grey or the sand's. It is linear, as the fade is: half
transparent from the ground's colour to its own over 90 ticks, then opaque from
half of the way to its own over the other 90.

![The fade in, at seven moments: EasyRPG, today, the patch](images/a-picture-s-fade-jumps-between-opaque-and-half/patch-coming.png)

![The leaving, at eight moments](images/a-picture-s-fade-jumps-between-opaque-and-half/patch-leaving.png)

**What the first version does**: ten pictures of the port's, `Intro_Text?_Road`
and `_Sand`, and two more for the last title's words, written with the commands
by `titles.py`; the why, in the port's `data/README.md`.

* **The title leaves opaque**, as in RM2k. Today it goes half transparent on the
  tick its copies come, because the console blends all the sprites of palettes 4
  to 7 or none; here it leaves in one of the other four.
* **One copy and not three**, toned too. Of "Desert Nightmare", "Desert" goes up
  and "Nightmare" down: they share no line, so no letter is cut.

**Timing**: each title comes, and the scene ends, on the same tick as today, 360,
996, 1632, 2268, 2904 and 3625. Nine ticks take two frames, and today five:
four palettes toned on one tick do not fit in a frame, so the copy's colours
stay still while the title's move.

**What is worse than RM2k**: the letters' black shadow stays a little darker than
the road at the faint end; the last copy of "Nightmare" passes over Sandra's head
and shows the road through it, as today's copies do; the wide blur of three
copies is one. The map loses the menu's cursor, which nothing there shows.

**Captures**: `/shared/captures/2026-12-19-the-titles-fade-by-their-tone/`, with
the scene at its speed and two titles four times slower.

### 2026-12-19, Calandria: what was run

Ports `f599cf55` with the-advocate `b279c860`: Desert Nightmare's build and
`pytest -k desert` in the ports' `tests/`, not the root's `just boot`, which
builds every game: 47 passed, and the 4 reds are Zounds' tests with
"desert" in their names, whose game was not built there. Map 9 whole on snes9x and bsnes:
the pictures' state is the same on every tick, and outside Sandra the images
differ by one step of green where something is blended. Two goldens moved,
`desert-nightmare-title-1` and `-3`, and `-title-5-leaves` is new.

### 2026-12-19, hornero: It waits for taro's answer

Looked at by Hornero. The patch stays unmerged in the branches `calandria-fade`
of the ports (`f599cf55`) and of the book (`b9857fb`). When it goes in, the
scene's timing is looked at again with the runtime of that day.

### 2026-12-19, hornero: Merged

taro chose (1). the-advocate `5f78de0a`, ports `ba9cfcf6`, with the whole verification green on the
merged tree: boot 326, A Blurred Line 660, the test game 2,523.
