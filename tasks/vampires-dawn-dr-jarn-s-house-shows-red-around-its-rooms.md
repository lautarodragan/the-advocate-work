---
name: "Vampires Dawn: Dr. Jarn's house shows red around its rooms"
description: "Inside Dr. Jarn's house (map 7), where the painkiller is given at the start, what lies between the rooms is drawn solid red, and a few columns cut the roofs black"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-02T00:10:27-03:00
created: 2026-12-01T15:42:57-03:00
assignee: taro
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

## Comments

### 2026-12-01, Hornero: a question for taro: which house.png

Aguará's diagnosis is in the log: the download's `.lzh` carries 19 files
twice, a 2000–2001 entry and a 2010-12-07 one; the installer extracts in
order, so on Windows the 2010 one wins, and our zip kept the old entry for
17 of them. `ChipSet/house.png` —ChipSet 14, `Hausinnen3`, maps 7, 82,
132, 258 and 259— is a town's exterior in the old entry and the wooden
interior of the playthroughs in the new one. Our dump and tools are fine.

The options, none applied:

* **(a) Rebuild `~/juegos/vampires-dawn.zip` from the download as the
  installer does** —the last entry of each name, case-insensitive— and
  re-dump. Fixes the 17 files at once, in the port and in RPG_RT and the
  editors. It replaces the copy of the game AGENTS.md says is never
  edited (taro's, 2026-10-11): yours to allow.
* **(b) The 17 new files as the port's own files** in
  `vampires-dawn/patches/manual/<Folder>/`, which replace the game's by
  name. Fixes only the port; RPG_RT and the editors keep the town; third
  party art goes into the ports' repo.
* **(c) Only `house.png`**, by either way: the only one seen broken so far.

**Recommendation: (a).** The zip we have is not the game as installed: it
is a wrong extraction of it, so rebuilding it is not modifying the game but
getting it right; the old zip is kept beside it until the new one is
checked, and the rule stays for everything else.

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

### 2026-12-01, Aguará: the copy we have kept the installer's older `house.png`

Read only: `~/juegos/vampires-dawn.zip` and its download,
`~/juegos/VampiresDawn1_English/`, were not touched; the extractions went to
`~/scratch/aguara/jarn/`.

#### What map 7 asks for

`maps/Map0007.json` in the ports, at `d28b17af`: `chipset_id` 14. In
`db/chipsets.json`, ChipSet 14 is named `Hausinnen3` ("house interior 3")
and its image is `house`. The zip has `ChipSet/house.png`, 29,264 bytes,
md5 `5f60971e…`: a **town's exterior** —roofs, windows, a "SHOP" sign,
cobbles, a tree— with red and green checkers in its autotile slots. That is
what both editors, RPG_RT and the port draw.

Map 7 is not the only one: ChipSet 14 is also maps 82 `Waffenladen`, 132
`Keller`, 258 `Haus2` and 259 `Level2`, all interiors by name, and all five
come out as a town with that image.

#### Where the interior is

The download, `VampiresDawn1_English.zip`, holds only RM2k's installer:
`Setup.exe`, `Setup.ini` (`ProjectName=Vampires Dawn - Reign of Blood`),
`UNLHA32.DLL` and `Vampires Dawn - Reign of Blood.lzh`. The game is inside
the `.lzh`, which our zip also carries unopened.

**The `.lzh` carries 19 paths twice** (by name without regard to case): an
older entry, dated 2000–2001, and much further on a newer one, all dated
2010-12-07. `ChipSet/house.png` is entry 272 (29,264 bytes, 2001-04-18) and
entry 788 (32,971 bytes, 2010-12-07, md5 `2941a85f…`). The newer one is a
**wooden interior** —planks, chests of drawers, a blue bed, a fireplace,
sconces, a painting—, and map 7's own tile ids drawn with it give the
house of both YouTube playthroughs, room for room
(`/shared/captures/2026-12-01-vd-dr-jarn-house/`). The other four maps on
ChipSet 14 come out as interiors too.

RM2k's installer extracts in archive order, so on Windows the 2010 entry
overwrites the 2001 one: what a player installs is the interior. **Our copy
kept the first entry** for 17 of the 19 —the two exceptions are
`CharSet/chara02.png` and `chara03.png`, which have the second—:

    ChipSet   house, bof22, chipset5, chipset8, outcastle (vs OutCastle),
              rs3, sompalace2
    CharSet   chara06, chara07, chara08, chara11, staroc1,
              object3 (vs Object3), torch (vs Torch)
    Monster   zombie2 (vs Zombie2)
    Music     Town4.mid, Town5.mid

Only `house.png` is a different picture; the other ChipSets look the same or are retouches
of it, by eye (`OutCastle`'s trees, `sompalace2`'s and `rs3`'s autotile
slots emptied). Everything else in the `.lzh` —every `.lmu`, `RPG_RT.ldb`,
`RPG_RT.lmt`— is byte for byte the same as in our zip.

How our copy came out that way is **not known**: `7z x -y` on the `.lzh`
gives the last entry of all 19, `7z x -aos` the first of all 19, and ours
is neither (chara02 and chara03). The loose folder and the zip both date
from 2026-10-05, the survey's day, and the zip also has `Setup.exe`'s PE
sections (`.rsrc/`, `.idata`…), the mark of a `7z x` run over the
installer too.

#### Our dump is not the cause

`advocate import --game-dir ~/juegos/vampires-dawn.zip`, into scratch
directories: "the exact dump packs back to the game byte for byte", and its
resolved view is identical (`diff -rq`) to the ports' `vampires-dawn/data/`
at `d28b17af`. The dump says what the zip says; the converter draws what
the zip's `house.png` holds. Nothing to `git blame` in the tools.

#### Which version this is

The unofficial English translation, "Vampires Dawn - Reign of Blood": the
`.lzh` was packed on 2012-11-25, `RPG_RT.ldb` dates 2012-11-17, the
translation's retouched files 2010-12-07. No readme, no version number, and
no German original in the zip or the download. Whether the 2001 entries
are the German release's files is a guess this copy cannot settle.

#### What would fix it, not applied

1. **Rebuild the game's copy from the download, the way the installer
   does**: extract the `.lzh` with the last entry winning, case-insensitively
   (one file per name, the 2010 one), and zip that as
   `~/juegos/vampires-dawn.zip`. It fixes RPG_RT and the editors too, and
   the 17 files at once. It is touching the game's copy, though not the
   game: the zip stops being what was extracted on 2026-10-05.
2. **The port's own files**: the 17 newer files in the ports'
   `vampires-dawn/patches/manual/<Folder>/`, which replace the game's by
   name (`rm2k-snes/project/src/own_files.rs` in the-advocate). Only the
   port is fixed; RPG_RT and the editors keep the town, and third parties'
   art goes into the ports repo.
3. Only `ChipSet/house.png`, either way: the one that is seen broken; the
   other 16 stay as they are.

There is no other ChipSet id or file in the zip with this interior: the
fix is the file, not map 7's `chipset_id`.

What was not verified: no build or RPG_RT run with the newer file —the
renders are a rough script of mine (autotiles as their centre tile,
animated tiles left out)—, and whether the other 16 files change something
visible in their maps.

### 2026-12-01, Hornero: (a), the zip rebuilt as the installer leaves it

taro, the same day:

> Wow. Qué particular. Good catch! Vamos con (a).
>
> Y me lo dejás en shared el .zip también? la copia que uso con EasyRPG
> también está mal.

So taro allows replacing `~/juegos/vampires-dawn.zip`, which AGENTS.md
says is never edited: it was a wrong extraction of the game, not the game.
The rule stands for everything else.

Built in `~/scratch/hornero/vd-zip/`: the old zip unpacked, and each of
the `.lzh`'s 19 duplicated files replaced by its **last** entry (as the
installer does) under **the name the old zip had** —four differ only in
case (`object3`/`Object3`, `torch`/`Torch`, `outcastle`/`OutCastle`,
`zombie2`/`Zombie2`), and the tools already resolve the old names—. 17
changed, the two others (`chara02`, `chara03`) were already the last
entry, which is Aguará's count. Same 2340 files, unpacking byte for byte
the fixed tree; `ChipSet/house.png` md5 `2941a85f…`, the interior. Zip md5
`efbff5ed…`.

For taro, in `/shared/otros-juegos/VampiresDawn1_English/`:
`vampires-dawn-as-installed.zip` and its README. It goes into `~/juegos/`
(the old one kept beside it) once Mulita's run on Vampires Dawn's clouds,
which builds from that zip, is over; then Vampires Dawn is rebuilt and
delivered and map 7 looked at.

### 2026-12-01, Hornero: the zip in place, built and delivered

`~/juegos/vampires-dawn.zip` is the rebuilt one (md5 `efbff5ed…`); the old
one is beside it as `vampires-dawn.zip.wrong-extraction`. The ports' `data/`
does not change: the `.lmu` and `RPG_RT.ldb` were the same in both
extractions (Aguará), and only images and songs moved. Verified on main
with it (the-advocate `02ba4b5d`, the ports `fa9a447f`): `just test` 31,
`just lint` green, the workspace's Rust 1292, the test game 1529 passed /
50 skipped / 1 xfailed, the ports' `just boot` 219, ABL's `just tests` 666
passed / 2 skipped; every other game's ROM byte for byte the last
delivery's, Vampires Dawn's not (this and the clouds). Delivered to
`/shared/builds/vampires-dawn/`. Map 7 not looked at in the port by
Hornero: that is taro's, playing it.

### 2026-12-02, Hornero: done, by taro on the FX Pak

taro, on the console:

> creo que podemos cerrar estas dos. lo acabo de probar en el fxpak y se
> veían bien.
