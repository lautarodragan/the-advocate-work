---
name: "Vampires Dawn: clouds over a panorama still hide the map"
description: "Eight maps drift the same translucent clouds as Tradan over a panorama of their own; the veil cannot go there —the panorama takes its layer—, so the clouds stay a big picture and the map is not seen: only clouds, still"
type: bug
status: doing
assignee: mulita
author: mulita
agents: [mulita]
game: vampires-dawn
links:
  found-in: [vampires-dawn-tradan-is-hidden-under-its-clouds]
  relates: [vampires-dawn-the-world-goes-black-under-its-night-clouds, a-veil-over-a-scrolling-panorama-in-mode-1]
  duplicated-by: [vampires-dawn-schauerwald-s-fog-covers-everything-until-the-box-closes]
---

Seen by Mulita on 2026-11-28, building the veil —see
[`vampires-dawn-tradan-is-hidden-under-its-clouds`](vampires-dawn-tradan-is-hidden-under-its-clouds.md)—,
on the-advocate's branch `mulita-tradan-clouds` and the ports' of the same
name, Vampires Dawn's `release` in snes9x against RPG_RT under Wine.

![Map 11, Gebirge: RPG_RT left, ours right](images/vampires-dawn-clouds-over-a-panorama-still-hide-the-map/map-11-original-and-ours.png)

**What is seen**: on maps 8 (Schauerwald), 11 (Gebirge), 12 (Gebirge2),
121 (Magiegebirge), 128 (Oberflaeche), 134 (Gebirge21), 135 (Gebirge22)
and 136 (Gebirgespitze) the screen shows only grey clouds, still, as
Tradan did. RM2k drifts `cloudsky` at transparency 40 over the map, as on
Tradan, and over the map's own panorama.

**Why**: the clouds pass as a veil —`veil_for_map` in `pictures.rs` of
rm2k-snes-convert—, but these maps show a panorama of their own, and in
mode 3 BG2 holds one or the other. The converter leaves such a map's
clouds as the big picture they always were (`has_panorama`), and the big
picture takes the map off the screen: see the book's "What large
pictures do not model". Thirty-four other maps of the game have the same
clouds as a veil.

**How to reproduce**: the release, `go_to_map(11, 10, 20)` after the
intro, and 240 frames; the original, a new game started there.

## Comments

### 2026-11-28, Mulita: a question for taro

**What to decide**: what these eight maps show instead of a map hidden by
its clouds.

**Options**: (a) leave the clouds out on a map whose panorama takes the
veil's layer —the map and its panorama, without clouds—, said in
`degradations.json`; (b) as it is, only clouds; (c) the veil over the
panorama: the panorama baked into the map where it can be (a map that
does not scroll it on its own), or dropped for the clouds, and the
clouds in BG2 —another feature, map by map—.

**Recommendation**: (a): the map is what the player needs to see, and the
clouds over a mountain are the least of it; it is one condition in the
converter. It changes what is seen, so it is yours.

### 2026-12-01, Hornero: (a), to Mulita

taro answered in the chat, 2026-12-01:

> Vamos con (a) por ahora. Podrías pasarme capturas de estos mapas en
> RPG_RT, para saber cómo deberían verse?

So: on a map whose panorama takes the veil's layer, the clouds are left
out —the map and its panorama, without clouds—, said in
`degradations.json`; and the eight maps captured in RPG_RT for taro, next
to ours. To Mulita, who found it.

## Log

### 2026-11-28, Mulita: found building the veil

Counted in the release built with the veil: 34 maps get a cloud veil,
these eight keep the big picture. Until the converter learnt to leave
them alone they lost the clouds altogether, which was a choice of what
is seen made by nobody: it went back to what they were.

### 2026-12-01, Hornero: taro met it playing

taro reported it on 2026-12-01 on maps 8 (Schauerwald, arriving from
Klennar's EV0023) and 12 (Gebirge2), with screenshots in
`/shared/bug-reports-etc/vampires-dawn/` (`_004`, `_005`, and `_006`
of map 10, where the veil plays), first as
[`vampires-dawn-schauerwald-s-fog-covers-everything-until-the-box-closes`](vampires-dawn-schauerwald-s-fog-covers-everything-until-the-box-closes.md), now its duplicate:

> no se ve nada más que la niebla.

> Si paso esa pantalla de texto, _algo_ cambia y, luego de unos segundos,
> la niebla toma su color correcto.

The question above (Mulita's, 2026-11-28) is still taro's to answer; the
second quote is new: after the box closes the clouds take their right
colours, which the big picture's path should explain when this is taken.

### 2026-12-01, Mulita: the RPG_RT captures, for taro

In `/shared/captures/2026-12-01-vd-clouds-over-panoramas/`: the eight
maps in RPG_RT under Wine —a new game started on each, at the cell its
door arrives at—, eight captures each while the clouds drift, next to
ours from main, with `sheet.png` (RPG_RT | before | after, the after
column when the change is built) and a README saying where each was
taken. In RPG_RT the map is seen under the clouds everywhere: faintly on
the five with rain and lightning (8, 11, 12, 134, 135), whose tint darkens
the map more than the clouds, clearly on 128 and 136. Ours shows only the
clouds, grey and still, on all eight. On 121 the game's own autostart
walks the party down and jumps to 122 within seconds.

### 2026-12-01, Mulita: (a), the clouds left out

![Maps 8, 11 and 135: RPG_RT, ours before, ours after](images/vampires-dawn-clouds-over-a-panorama-still-hide-the-map/maps-8-11-135-rpg-rt-before-after.png)

`git blame` first: the big picture on these maps was c370ca24, mine, on
purpose until taro chose. The rule is now `veil_fate` in `pictures.rs` of
rm2k-snes-convert: a picture `veil_for_map` takes on a map with a
panorama of its own (`has_panorama`) is left out —`prepare`, in
`maps.rs`, takes it out of the map's list and of its own list, so the
compiler is not given it and its shows and moves are accepted without
being done—. The converter's log says it per map, `WARNING, picture N
"cloudsky" is left out: RM2k shows it over the map at 60 %, and the map's
own panorama takes the layer a veil would go in; the map and its
panorama are seen without it`, and `degradations.json` lists it as
`veil-left-out`: exactly the eight maps, 8, 11, 12, 121, 128, 134, 135
and 136. The compiler also lists each left-out show as
`picture-not-shown`, with its event, as it does any picture it is not
given.

#### What each map shows now

All eight: the map and its panorama, no clouds, no big picture.
8 (the forest), 11, 12, 134 and 135 (the mountain paths) under the rain's
dark tint and its flashes, darker than RPG_RT, where the clouds at 60 %
lighten them; 11 and 12's panorama, `Night1`, is a black sky with small
sparse clouds, so their edges are black; 134, 135 and 136 show the
`valley` panorama; 121, the `mountainpan` landscape, until its own
autostart walks the party on to 122; 128 the sunny plateau. The captures,
after next to before and RPG_RT, are in the same folder,
`/shared/captures/2026-12-01-vd-clouds-over-panoramas/`.

**The colours after the box**: on map 8 reached as taro did —map 6's
EV0023 with switch 10 on, "Aysha, hold on!", the door, "Quite foggy out
here!"— before the change the clouds come up in the forest's greens and
browns while the box is up and stay so some seconds after it closes,
then turn grey around tick 840: what taro saw. After, the forest is seen
throughout, and nothing changes colour. Captures in `8-from-klennar/`
of the folder.

#### Tests

* The converter's crate: the case in
  `a_translucent_sky_over_the_whole_screen_is_the_maps_veil`, Tradan's
  sky drawn without a panorama and left out with one.
* The test game, map 66, the ridge: the lookout's slab in `Stars` with a
  parallel page that slides `Scroll` over it at 40. A still picture was
  my first try, and the test game's `map_pictures` drew it into the map
  instead, so it never reached the rule; sliding, it does. Its
  `test_veil_left_out.py` was red with the tools before the change (3
  failed: `BIG_ON` up in both cores, no `veil-left-out`), green after,
  with a golden of its own commit.
* The ports: no Vampires Dawn test looked at any of the eight;
  `tests/test_vampires_dawn_clouds_over_a_panorama.py` looks at all eight
  (no big picture, no veil), red on main's release on all eight, 8 passed
  after.

#### Byte for byte

Built with the change on the-advocate 74ed7cb0 and the ports e7b5aa16,
against the releases main's tools had built in the ports' checkout:
Book of Three, Desert Nightmare, Dooms 2, El Dorado, Frozen World,
Sunset Over Imdahl, Zounds and A Blurred Line's `release` the same;
Vampires Dawn's differs (main's release there is the one I built from
main myself, byte for byte). Not measured again after merging main.

#### Run on the merged trees

the-advocate's `just test` 31 passed; the converter crate 93 passed;
`just lint` with FluidR3 green; the whole test game 1529 passed, 50
skipped, 1 xfailed; the ports' `just boot`, every game's cartridges
built with the merged tools and the tests of `tests/`, 219 passed, the
eight new ones among them.

**To install when merging**: `just install advocate`, which the
converter is compiled into; the test game's new map and test, and the
ports' new test, need nothing installed.

The book: "What a veil does not model" and "What large pictures do not
model" say it, and Vampires Dawn's page trades its known issue, eight
maps of only clouds, for eight maps without their clouds.

### 2026-12-01, Hornero: map 8's panorama is hidden, so its clouds can be the veil

taro, the same day:

> En Schauerwald (mapa 8) hay panorama, pero creo que es imposible verlo,
> no? Ningún pixel del mapa permite ver el panorama?

Right: the converter's log says "map 8: its panorama goes hidden" —in
`panorama.rs` of Wally, "the layer behind the hero covers it everywhere,
so it is never seen and nothing is spent on it"—, so on map 8 BG2 is
free and `cloudsky` can be its veil, as on map 10. Of the eight, only 8
is hidden; 11, 12, 121, 134 and 135 go mode 3, 136 flattened (the
panorama in BG2) and 128 mode 1 (the map in BG1 and BG2): on those the
clouds stay left out. `veil_fate` asks `has_panorama`; it has to ask
whether the panorama takes the veil's layer. Back to Mulita.
