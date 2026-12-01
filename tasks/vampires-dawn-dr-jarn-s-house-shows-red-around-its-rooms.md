---
name: "Vampires Dawn: Dr. Jarn's house shows red around its rooms"
description: "Inside Dr. Jarn's house (map 7), where the painkiller is given at the start, what lies between the rooms is drawn solid red, and a few columns cut the roofs black"
type: bug
game: vampires-dawn
status: doing
assignee: aguara
agents: [aguara]
author: taro
---

taro, on 2026-12-01, with `vampires-dawn_000.png` and `_001.png` in
`/shared/bug-reports-etc/vampires-dawn/` (the same place, with and without
Dr. Jarn's box "Hm, this should help!"):

> 000 y 001 son _dentro_ de su casa. No sé cómo luce su casa por dentro
> normalmente. Nunca se vio bien en el port. Es la casa a donde vas a que
> te den un painkiller para el dolor de cabeza, al principio del juego.

What is seen: the cells between the rooms, which should be the house's
void, are solid red with tile-shaped edges; in `_001`, at the top left, a
few black columns cut the roofs.

The map is 7, `Dr. Jarns Haus` (ChipSet 14, 20x15, no panorama). The
converter's log on the ports' build of 2026-12-01 (`converter.log`) says,
for it: 117 colours for 96 CGRAM entries (21 merged); the pictures
"Valnar1…5" as 40 objects in 192 tiles, "1 palette(s) from the top"; 15
characters in 10 slots, 4 palettes; a route's graphic change ignored
because the ROM's table of 8 is full. None of that names the red: not
measured yet.

## Log

### 2026-12-01, Hornero: opened

From taro's screenshots and words.

### 2026-12-01, Hornero: the original shows it too; to Aguará

taro, the same day, with more screenshots in
`/shared/bug-reports-etc/vampires-dawn/`: `vampires-dawn-dr-house-easy-rpg-editor.png`
(EasyRPG's editor), `-rpgmaker-2000-english-release.png` and
`-rpgmaker-2000-english-release-play.png` (RM2k's editor and RPG_RT, with
the copy we have), `-youtube-german.jpg` and `-youtube-english.jpg` (two
playthroughs):

> Curiosamente, se ve igual de horrible en el Easy RPG Editor.

> Hmm en el editor y en el player originales también se ven mal. Wtf. Se
> nos habrá roto en algún momento? Juraría haberlo visto andar bien en el
> player.
>
> O tal vez la versión que descargué (la versión en inglés) está rota??

> Agregué también una captura de lo mismo, de otro video de youtube, este
> en inglés (porque el port en inglés no es oficial, y podría estar roto),
> pero anda bien.
>
> Hmm ahora estoy confundide. Tal vez no tenemos ningún bug en el runtime
> ni las herramientas...

What the screenshots show: in both playthroughs the house is a wooden
interior —planks, chests of drawers, a bed, a fireplace—; in both editors,
in RPG_RT and in the port, map 7 is drawn with a town's exterior tiles
—cobbles, windows, roofs— and red and green filler blocks. So map 7's
ChipSet (14) is not the interior in the copy we have: the data, not the
tools, is the first suspect. To Aguará, to find out.
