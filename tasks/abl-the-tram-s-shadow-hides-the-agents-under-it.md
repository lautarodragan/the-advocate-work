---
name: "ABL: the tram's shadow hides the agents under it"
description: "On map 311, Clearing, the hover tram's shadow is a picture at 50 % transparency, which RM2k draws over the events and through which they show darkened; the console mixes a picture's objects with the background layers only, so the agents under it are covered instead"
type: bug
status: done
status-changed: 2026-12-22T22:20:13-03:00
created: 2026-12-20T21:23:03-03:00
assignee: taro
author: taro
agents: [Hornero, Mulita]
game: abl
links:
  found: [a-shadow-has-no-case-in-the-test-game]
---

taro, 2026-12-20, with Mesen captures:

> Otro, de ABL, que vi recientemente. No sé si siempre estuvo o no. La sombra del hover tram aparece sobre los agentes. Tanto la sombra como los agentes están en la capa de objetos.

[The shadow over the agents](images/abl-the-tram-s-shadow-hides-the-agents-under-it/shadow-over-the-agents.png),
[the objects alone](images/abl-the-tram-s-shadow-hides-the-agents-under-it/objects-only.png),
[a frame without the shadow](images/abl-the-tram-s-shadow-hides-the-agents-under-it/without-the-shadow.png),
and [the three cropped, 3x](images/abl-the-tram-s-shadow-hides-the-agents-under-it/crops.png).

**What it is**, read in `abl/data/maps/Map0311.json`: the shadow is not an event but a picture,
`hovershadow`, number 17, with the map, at 55 % zoom, shown by events 1 and 4 at transparency 50
(event 1 fades it from 100 to 50). The agents are events. RM2k draws every picture over every
event, so in RPG_RT too the shadow is over the agents, but at 50 % they show through it,
darkened. Here a half-transparent picture turns the colour math on, and the console mixes an
object only with the background layers, never with another object: where an agent is under the
shadow, the shadow's pixel wins and the agent is lost. It is the case "only the map's two layers
show through" of the book's divergence "Translucent events end up opaque", here for a picture.
Not yet checked against RPG_RT under Wine, nor since when.

## Comments

### 2026-12-20, hornero: a question for taro

The console cannot show an object through another one. What should the agents do under it?

1. **Leave it**: as now, the shadow covers them; the case goes in the divergence's list.
2. **The agents over the shadow**: a translucent picture that goes with the map is put after the
   characters in OAM, so they are drawn whole over it, not darkened. Against RM2k in the order,
   nearer in what is seen. Applies to every port, to every such picture; to measure how many.
3. **Darken them in the bake**: not possible for walking characters; only listed so it is not
   asked again.

Recommendation: 2, after measuring which pictures in the ports it changes and checking RPG_RT
under Wine, which the next step would do first.

### 2026-12-20, hornero: taro's answer, in chat

taro, in chat, 2026-12-20:

> Dibujarlos sin oscurecer es mejor que no dibujarlos. En ningún caso puede color math afectar a un objeto? Es imposible dibujar una sombra sobre un NPC en SNES?

Hornero: it can, if the shadow is not an object: (a) the PPU's windows, shaped line by line by
HDMA, with the colour math subtracting a fixed colour inside them, which darkens the background
and the objects of palettes 4 to 7; or (b) the shadow on a background layer of the subscreen,
subtracted. taro:

> Sip. Por lo que veo, en ese mapa usamos BG1 (normal) y BG2 (copas de árboles, una de las cuales comparte línea horizontal con la sombra, y texto). Cualquier ajuste que hagamos va a ser muy específico a esta escena, pero me interesa probarlo. Luego vemos cómo podemos generalizarlo (distribuido entre cosas del conversor y cosas del .toml, tal vez).
>
> Cosas que se me ocurren:
> - en este mapa, BG2 lleva las copas de los árboles, que se podrían hornear. Justo en ese mapa nunca se camina libremente, así que el único caso que podría molestar por tener la copa debajo de los NPCs no ocurre. eso nos permitiría usar BG2 para la sombra exclusivamente.
> - la opción 1 me gusta. tendríamos una opción en el toml, algo así como `[pictures] archivo = "is_shadow"`, así tratamos a la imagen entera como una ventana, interpretando cada pixel como 1 bit, y aplicando una resta. la imagen es continua, así que una sola ventana alcanza. podemos tirar un warning en el log si detectamos que una imagen tendría más de una o dos ventanas por línea. en el caso de hovershadow, a simple vista, todas las líneas horizontales de la sombra empiezan y terminan, sin huecos.

So: first the characters drawn whole over a translucent picture that goes with the map (better
than lost, taro's), then the shadow as a window with the colour math subtracting, declared in the
`.toml`, tried on this scene.

## Log

### 2026-12-20, mulita: RPG_RT under Wine: the agents darken through the shadow

A scratch copy of the dump (`advocate export`) that starts on 311 at (10, 12), event 1's page
made automatic, its messages dropped and its battle replaced by a 60-second wait, run with the
2015 RPG_RT under Wine. The agents walk into the shadow and darken with the grass: a white shirt
outside it turns grey inside. Measured on the grass, the shadow leaves each pixel at 0.44-0.49 of
its colour, mean 0.47: `hovershadow.png` is black (and a few dark violet edge pixels) at 50 %, so
RPG_RT halves what is under it, events included. On the console that is exactly colour math
"half" against a fixed colour of black.

Captures in `/shared/captures/2026-12-20-tram-shadow/`: `rpgrt-one-agent-entering.png` (one
agent white above the shadow, the other grey entering it), `rpgrt-agents-under-the-shadow.png`
and `rpgrt-crop-3x.png`.

### 2026-12-20, mulita: Step 1: translucent pictures with the map go after the characters

the-advocate `0f5f59e4` on `mulita-shadow`: `pic_oam` draws the slots in two passes, and the ones
from `PIC_HALF` to `PIC_HIDDEN` with `PIC_MAP_FIXED` go after the characters, from `build_oam`
(`pic_oam_late`); the test, `pic_pass`, in FAR4. One with the screen stays in front.

What it changes over the 13 ports, measured on their scripts (every `ShowPicture`/`MovePicture`
with the map at 25 to 75 %) against which of those their release converter log draws as objects:
ABL's `hovershadow` (311, events 1 and 4) and Desert Nightmare's `Lagerhaus_Szene2` and
`Lagerhaus_Szene3` (21, event 8) and `LagerhausDach_Szene2` (28, event 24). The other 190 such
pictures (134 of Desert Nightmare's, 50 of Sunset's, 7 of The Way's, 2 of The Longing Ribbon's,
ABL's smoke on 207, not in the cartridge) are drawn into the map, as big pictures or not at all; no
common event shows one.

Captures in `/shared/captures/2026-12-20-tram-shadow/`: `before-agents-lost-under-the-shadow.png`
and `step1-agents-over-the-shadow.png`, tick 357 of the suite's `scene-311` start (the moment
before "There he is! Get him!"). `test_pictures_golden.py`'s `scene-311-250` is the same: no
agent is under the shadow at 250.

### 2026-12-20, mulita: Step 2: the shadow as a window of the PPU

the-advocate `b0b25d42` and `93ca1e46` on `mulita-shadow`; the ports `2714ca0d`; the book
`596827f`, all on `mulita-shadow`.

#### The key

`[graphics] shadow_pictures = ["hovershadow"]` in ABL's `advocate.toml`: a list of names,
case-insensitive, beside `console_pictures`, optional (no key, no shadows). Additive, so it
merges with Aguará's clean-up of the project files.

#### The converter

`shadow_spans` in `rm2k-snes/convert/src/pictures.rs`: the picture converted at its zoom, a pixel
drawn or not, one stretch a line (first and last drawn column, `[255, 0]` for an empty row). The
log says `the picture "hovershadow" is a shadow: 128 lines of a window, nothing drawn`, and warns
when a line has more than one stretch (the gaps are darkened too: one window, since window 1 is
the message mask's). Taller than 160 lines or wider than the screen, it stays a picture, with a
warning. The entry (`picture_tables` in rm2k-snes-mapdata) has no objects and no palette:
`PICTURE_SHADOW` ($80) in the palette byte, the spans where the objects would be, its rows in
byte 12. A map with a shadow and the inn's gold window stops the build (the tables live in
`GOLD_BUF`). `SHADOW_PICTURES` in the `.inc` only when some map has one: every other cartridge
assembles as before.

#### The characters in 4 to 7

Wally's `deal_high` moves a shadow's map's character palettes to 4-7 whole when they fit in four
and no object picture or gold window wants those; the battle animation's box, the timer and the
rain go to 0-3. Map 311: `its characters in sprite palettes 4 to 7, where its shadow darkens
them`, the box in palette 1. Otherwise the log warns that the shadow darkens the map alone.

#### The runtime

`runtime/shadow.s`: `shadow_frame`, from `pic_oam` every frame, finds the slot whose entry has
`PIC_SHADOW` and is under `PIC_HIDDEN`, and rebuilds the HDMA table only when its corner on the
screen, its rows or a framed message window's place changed, into the half of `GOLD_BUF` the HDMA
is not reading; the vblank swaps. HDMA channel 7, two registers (WH2, WH3), set again in every
vblank after `vram_drain` (which uses channel 7 for its zeros). The colour math: CGWSEL $10 (only
inside the math window, fixed colour black), CGADSUB $73 (BG1, BG2, objects 4-7, backdrop, added
and halved), which is RPG_RT's 50 % of black. WOBJSEL's math-window bit: by hand without a message;
with one, channel 3 points at a RAM copy of its ROM mask with $80 in. A framed window's lines are
left out of the table. A battle (`back_to_map`) invalidates the tables.

The transparency is the objects' cut: hidden from 76, half under it. taro's fade-in (100 to 50 over
ten frames) is not kept: it shows at once on the seventh frame. A step in between with the fixed
colour subtracted without halving was possible but not done.

#### Cost

ABL's release, `just space`, both steps against `0219b7e7`'s build: bank 0 1.927 to 1.903 B,
bank 1 1.558 to 1.511, FAR4 10.063 to 9.230, far RAM 265 to 232; banks unchanged (1 free, 18
halves).

#### Seen

`/shared/captures/2026-12-20-tram-shadow/step2-agents-darkened-under-the-shadow.png`, tick 357: the
agents darkened in the shadow as in RPG_RT. Against step 1 the background differs in 72 pixels,
the shadow's dark violet edge ones, which the window halves like the rest.

### 2026-12-20, mulita: Verified, and handed to taro

Branches, all `mulita-shadow`: the-advocate `197741ff` (step 1 `0f5f59e4`, step 2 `b0b25d42`,
clippy `93ca1e46`, then `main` merged), the ports `e9108158` (the `.toml` and the test
`2714ca0d`, the goldens `89be79f8`, then `main` merged, with Aguará's project clean-up: no
conflict, the key stays in `[graphics]`), the book `596827f` (a new divergence, "What a shadow
does not model"; a line in "What pictures as sprites do not model"; CGRAM and WRAM).

What ran, with the branch's tools (`just install-local .local-tools advocate`):

* the-advocate `just test`: 41 passed, before and after merging `main`.
* `just lint`: green (rustfmt, clippy, Goombario over the test game's cartridges). Goombario
  never sees `shadow.s` there —no test game cartridge has a shadow—; run by hand over ABL's
  release, green.
* `SOUNDFONT=…/FluidR3_GM.sf2 just test-game`: 2525 passed, 7 skipped, 1 xfailed (before
  merging `main`).
* Crate tests of rm2k-snes-mapdata, wally and the convert's new ones: green; three new tests
  (`a_shadow_is_a_stretch_a_line`, `the_shadows_are_found_without_minding_case`,
  `a_shadow_s_entry_points_at_its_spans`, `a_shadow_s_characters_go_from_four`).
* The ports' `just build` and `just boot`: every game built, 326 passed (Desert Nightmare's
  `test_desert_nightmare_shadow_at_the_window.py`, whose silhouette step 1 moves behind Sandra,
  among them).
* ABL's `just tests`: before merging, red only on `scene-311-250` (the shadow's edge, 320 pixels),
  blessed with the new `scene-311-357`; after merging `main`, 660 passed, 2 skipped, on
  `build/debug/abl.sfc` = build 1977 41ff / e910 8158.

Not covered by any suite: the shadow in the test game (draft
[a-shadow-has-no-case-in-the-test-game](a-shadow-has-no-case-in-the-test-game.md)); a shadow
under a message at the top, the camera scrolling under one, one coming back after a battle, a map
whose characters do not fit in 4 to 7. Step 1 is seen only through ABL's goldens and Desert
Nightmare's window test: no test game case has a translucent picture with the map over a
character. The fade-in is not kept (a cut at 76, as before).

To install when merging: `advocate` (the convert, Wally and mapdata crates, and the runtime).

### 2026-12-21, hornero: In main, verified

Merged and pushed with the whole verification green on the merged tree: `just test`, lint, the
thirteen ports build, `just boot` 326 passed, ABL 660 passed, the test game 2527-2528 passed.

### 2026-12-22, hornero: Played by taro, and closed

taro, in chat, playing A Blurred Line in Mesen from the debug map's "After the Director is shot" to Paradise:

> La sombra del Hover Tram está espectacular

Not yet seen on the TV. The case the test game lacks stays in its own draft, `a-shadow-has-no-case-in-the-test-game`.
