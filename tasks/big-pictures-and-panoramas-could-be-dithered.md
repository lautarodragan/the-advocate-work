---
name: "Big pictures, panoramas and painted maps could be dithered"
description: "Where few colours fit, a picture comes out in flat 8x8 blocks. Adeleine already dithers towards the original, and only Vampires Dawn's fog uses it; on The Frozen World's bridge a mockup with today's palettes softens the clouds' blocks"
type: research
status: todo
status-changed: 2026-12-20T11:44:40-03:00
created: 2026-12-19T20:21:34-03:00
author: taro
agents: [Hornero]
assignee: hornero
links:
  relates: [a-colour-s-pixels-are-shared-evenly-among-its-tiles-when-adeleine-reduces, vampires-dawn-the-fog-at-2-bits-dithered, a-panorama-s-cells-do-not-know-the-backdrop-is-theirs-too]
  found: [a-palette-could-reach-the-next-cell-s-colour]
---

taro, 2026-12-19, in chat, after looking at Adeleine's captures:

> por lo general, en los panoramas o imágenes grandes, lo que más se nota son estos bloques. Tal vez podríamos hacer una pasada de dithering _después_ de reducir las paletas, o, de alguna forma, teniendo en cuenta la imagen original (si pensamos el dithering como un vector con direccion y longitud, tal vez tener la original en cuenta puede ayudar a elegir mejor la dirección y longitud). Eso tiene sus desafíos: puede implicar mayor cantidad de tiles distintos, y tal vez no sea factible; y puede no aportar nada en casos de cosas pequeñas como ChipSets que ya están bastante atados a la grilla de por sí, o CharSets.

**What there is**: `dither_tile`, in `snes/adeleine/src/dither.rs`, does that: for each
pixel, the pair of its palette's colours whose mix comes nearest the original, and how
much of each, by Bayer's matrix or by error diffusion, inside the cell. Only a veil at
2 bits asks for it, `[graphics] veil_dither`, and only Vampires Dawn.

**A mockup**, The Frozen World's map 140 with the palettes it has today, four of three
colours (Lab, a pixel; "from afar", both blurred by a 3x3 first; the jump is the one
across the cells' edges that the original does not have, beyond that inside them):

| | today | dithered |
|---|--:|--:|
| error | 12.2 | 12.1 |
| error from afar | 9.7 | 8.0 |
| extra jump at the edges | 1.9 | 1.2 |

![The original, today, and today's palettes dithered](images/big-pictures-and-panoramas-could-be-dithered/bridge.png)

The clouds gain; the bridge changes little; the hues the palettes do not have are not
brought back, and that is what some of taro's other cases were.

## What to find out, in this order

1. **Whether it looks better**, on some eight pictures of several games —panoramas at 2
   and 4 bits, painted maps, big pictures—, looked at by Hornero first: if it does not
   convince at a glance, it ends there. Ordered and diffused.
2. **What it costs in distinct cells**, which is VRAM, and bytes. Where nearly every
   cell is its own already, as in a painting, it should be little.
3. **Choosing the palettes knowing it will be mixed**: today they are the colours in the
   middle, since each pixel gets one; mixed, two ends reach all that is between them.
   It may give more than the dithering alone, and is the larger work.
4. Moving: a panorama that scrolls at another speed, a picture that fades or is toned,
   the colour math over it.

**Not for** ChipSets and CharSets: small drawings, tied to the grid, where a grain is
dirt.

## Comments

### 2026-12-20, hornero: a question for taro

Do the checkers go in as they are, on for every game? On a television:
`checkers-test`, beside the builds, nine panoramas as the original, today and checkered.
The goldens that move are in `/shared/captures/2026-12-20-panoramas-in-checkers/`.

1. **On for every game**, and a project turns it off with `panorama_dither = false`.
2. **Off**, and each project asks for it.
3. **It does not go in**: what it gains now is not worth the grain.

I recommend **1**: small, but always for the better on a tube.

### 2026-12-20, hornero: taro said yes in chat

"Dale!", 2026-12-20: option 1, on for every game.

## Log

### 2026-12-19, hornero: Opened, from taro's idea

Not started: nothing new is launched for now.

### 2026-12-19, hornero: The mockup through blargg's NTSC filter

taro's, in chat. In composite the grain blends in part and the clouds' blocks are softer
still; the checkerboard can be told at twice the size. The signal blurs along the line
and not from one to the next, so **a grain of thin vertical stripes would blend more
there than Bayer's**: to be tried among the ways of step 1, looked at in composite and
raw, since an emulator or an RGB cable shows it as it is drawn. The brown squares stay
in all of them: those cells got a palette with no lilac, which is step 3.

![The clouds, raw and in composite](images/big-pictures-and-panoramas-could-be-dithered/clouds-ntsc.png)

### 2026-12-19, hornero: What it is judged on: a CRT

taro, 2026-12-19, in chat, on the filtered mockups:

> no es mágico, pero mejora bastante. Mi preferencia personal es siempre jugar en una CRT real de ser posible, o con filtros que la simulen, sino. Seguramente haya personas que prefieran sin filtro, pero por ahora prefiero optimizar para mis gustos, y creo que con dithering se va a ver mejor que sin dithering en esos casos. Sin filtro, dudo un poco.

So the ways of step 1 are compared in composite first and raw beside it, and where the
two disagree the CRT decides. Turning it off is a project's setting, as the veil's.

### 2026-12-19, hornero: A ROM to compare them on a television

Asked for by taro, in chat. `/shared/builds/dithering-test/dithering-test.sfc`: the
original, today, the checkered mix and one in **vertical stripes**, full screen in mode
3, one at a time. Compared pixel by pixel with what they should be, in snes9x and in
bsnes: equal. Not tried on the console. Its source and `build.py` are in
`/shared/captures/2026-12-19-dithering-a-panorama/rom/`.

The stripes: the threshold goes by column first, odd or even, and by Bayer's matrix
inside each half, so that a half and half mix is one column of each. Raw, they are more
visible than the checkerboard:

![The bridge, mixed in stripes](images/big-pictures-and-panoramas-could-be-dithered/stripes.png)

What is seen on the television decides between the two, and whether to go on.

### 2026-12-19, hornero: The mockups lacked a colour: the backdrop

taro, in chat, looking at the ROM in Mesen, asked what the black pixels were, the same
ones in the four pictures. They were a mistake of the mockups': they came from captures
of the layer alone, black where it draws nothing. The port shows there **the screen's
backdrop**, a light lilac (176, 184, 192), the colour the picture draws most. And in
mode 1 it is a fourth colour of every cell, which the mockups' dithering did not use and
`dithered_palettes` does. So what this task said of cells with no lilac to mix was wrong.

Made again from the game's `skycity1.png` and the port's build of it, on the 256x224 of
the test ROM, which is replaced:

| | today | checkered | stripes |
|---|--:|--:|--:|
| error | 12.2 | 11.0 | 11.0 |
| error from afar | 9.6 | 6.9 | 7.0 |
| extra jump at the edges | 1.9 | 0.6 | 0.4 |
| distinct cells, of 896 | 738 | 860 | 865 |

![Original, today, checkered and in stripes](images/big-pictures-and-panoramas-could-be-dithered/with-the-backdrop.png)

The gain is larger than the first table's, and costs some 120 cells more of VRAM on this
screen. taro, of the first ROM, on a television in composite:

> en esta tele no vi ningún error llamativo en ninguno de los dos casos (cuadros/rayitas), y sí se ve mejor que sin dithering en ambos casos. voy a probar en la otra tele, que creo que esta tiene una calidad/definición inusualmente alta.

### 2026-12-19, hornero: After the backdrop's

[`a-panorama-s-cells-do-not-know-the-backdrop-is-theirs-too`](a-panorama-s-cells-do-not-know-the-backdrop-is-theirs-too.md) goes first: without any dithering it takes off a good part of the blocks,
and the dithering has to be judged over that, not over today's.

### 2026-12-19, hornero: taro chose the checkered one

In chat, 2026-12-19, with the second ROM, on two televisions and in emulators:

> bueno, después de ver el nuevo rom en las dos teles y emus, me quedo con el checkered

So of step 1 the way is decided, **Bayer's matrix**, `Dither::Ordered`, which Adeleine
already has; the stripes are dropped. What is left of it is the other pictures, over the
palettes that know of the backdrop.

### 2026-12-20, hornero: Taken: taro asked to go on with it

In chat, 2026-12-20: "Creo que podríamos avanzar con el dithering, no?". Over the palettes
that know of the backdrop, which are in main.

### 2026-12-20, hornero: The seventeen panoramas at 2 bits: the checkers, and what they need

Over the palettes in main. From afar, in CIEDE2000, the mean goes from 2.00 to 1.93, and
the jump at the cells' edges from 1.08 to 0.64; the tiles stay in each map's budget. A
smaller gain than the first mockup's, since the backdrop and Lab took much of it. Looked
at raw and in composite: the paintings are all better or the same. Two defects:

* **Loose specks**, where a cell's palette has nothing near and two far colours are
  mixed. A pair more than 30 of Lab apart is no longer mixed: they go, and the mean is
  1.955. In the picture: the original, flat, every pair, and the pairs up to 30 and 20.
* **Pixel art gets dirty**: The Longing Ribbon's model house. A picture of up to 24
  colours is left flat; those have from 6 to 17, the paintings from 31 up.

![The specks](images/big-pictures-and-panoramas-could-be-dithered/specks.png)

In branch `hornero-checkers`, being verified: `[graphics] panorama_dither`, on unless a
project turns it off. The veils keep their own option.

### 2026-12-20, hornero: Step 3 tried in a prototype: palettes chosen for mixing

Not better everywhere. In Python, with each cell's real pixels and no budget of tiles, so
its numbers are not the table's above: the bridge, 4.71 to 4.54, and it is much better to
see; A Blurred Line's 3, 3.87 to 3.54; but Vampires Dawn's valley loses its sky's texture
though its mean says better, 2.64 to 2.51. Left to right: flat, mixed, and mixed with the
palettes chosen for it.

![The bridge](images/big-pictures-and-panoramas-could-be-dithered/palettes-for-mixing-bridge.png)

![The valley](images/big-pictures-and-panoramas-could-be-dithered/palettes-for-mixing-valley.png)

What most shows now is the border between two cells of different palettes, which no
dithering inside a cell can soften. A cost that sees that border is what to try next.

### 2026-12-20, hornero: Verified on the merged tree, not pushed

`just test` 41, lint, the thirteen builds —The Frozen World, The Longing Ribbon, The Way,
Vampires Dawn, Zounds and A Blurred Line change; the other seven are equal—, the test
game 2523. Boot 325 and ABL 656: the five reds are goldens, of 91 to 485 pixels, all of
the panorama; looked at, and they are its grain. No ROM test sees a dithered panorama
but those: the rest is in Wally's tests.

### 2026-12-20, hornero: The panoramas at 2 bits are in main

the-advocate `f0b3e877`, ports `94e989be`, the book `a3ffbfd`. After the goldens: ABL 660, boot 326;
the test game's 2523 were green on the same merge. Not delivered yet.

**What is left of this task**: the panoramas at 4 bits, the painted maps and the big
pictures, which have fifteen colours a cell and gain less, to be looked at the same way.
What taro asked about two neighbouring cells is
[`a-palette-could-reach-the-next-cell-s-colour`](a-palette-could-reach-the-next-cell-s-colour.md).

### 2026-12-20, hornero: Delivered

The thirteen builds, with tracks and without, from the-advocate `f0b3e877`.
