---
name: "Vampires Dawn: clouds over a panorama still hide the map"
description: "Eight maps drift the same translucent clouds as Tradan over a panorama of their own; the veil cannot go there —the panorama takes its layer—, so the clouds stay a big picture and the map is not seen: only clouds, still"
type: bug
status: done
status-changed: 2026-12-02T00:10:27-03:00
created: 2026-11-29T00:57:28-03:00
assignee: taro
author: mulita
agents: [mulita]
game: vampires-dawn
links:
  found-in: [vampires-dawn-tradan-is-hidden-under-its-clouds]
  relates: [vampires-dawn-the-world-goes-black-under-its-night-clouds, a-veil-over-a-scrolling-panorama-in-mode-1, vampires-dawn-gebirge-shows-only-its-panorama]
  duplicated-by: [vampires-dawn-schauerwald-s-fog-covers-everything-until-the-box-closes]
  found: [the-canopy-s-veil-is-one-green-step-darker-in-bsnes]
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

### 2026-12-01, Mulita: a panorama that goes hidden keeps the veil

![Map 8: RPG_RT, ours left out, ours with the veil](images/vampires-dawn-clouds-over-a-panorama-still-hide-the-map/map-8-rpg-rt-left-out-veil.png)

#### Where each thing is decided, and the order

The panorama's way is Wally's: `convert_ways` in `layers.rs` picks
hidden only when `shows` finds no pixel of the map that lets it through
(or the project forces it), and the rest by budget —baked, painted, mode
3, flattened, mode 1, black—. The veil was the converter's, in `prepare`
(`maps.rs`), **before** Wally runs, from `has_panorama` alone. So the
converter could not ask the way without drawing the map itself. Solved by
moving the decision after Wally, not by guessing it before:

* `prepare` asks Wally for the veil on a map with its own panorama too,
  and takes the picture out of the map's lists either way (as before).
* Wally's `draw_converted`: if the map's own panorama comes out hidden
  and the request has a veil, the map is drawn again as one without a
  panorama, under the veil (`draw_with(…, own: false)`), keeping what
  the hidden panorama dropped and `unseen`. Any other way ignores the
  veil, as it did.
* `map_info` (after Wally) says the fate: `veil_fate(veil, OwnPanorama)`
  with `None`, `Hidden` (from `panorama_unseen`) and `Seen`; only `Seen`
  leaves it out, with the same line and `veil-left-out`. The left-out
  line moved from `prepare` to `map_info`.
* Wally's fusion took the roomier layout when the request *asked* a veil;
  now when one was *drawn*, so the seven maps that carry the veil in
  their request and leave it out fuse as before.

What each way does with the veil, said in `draw_converted`'s comment and
the book: mode 3 and flattened put the panorama in BG2; mode 1 and
painted put the map in mode 1's layers, and the veil is mode 3's BG2;
baked and black leave BG2 to the map's layer above, but the veil
flattens the map over black, and over a baked panorama, or on a map
whose panorama fits no layer, that would be a way of its own nobody has
built —no game asks for it—, so they leave it out.

#### What map 8 shows

The forest under `cloudsky` drifting at half (RM2k 60 %), as RPG_RT
shows it; converter: "its own panorama goes hidden, and leaves BG2 to
its veil", the veil drawn flattened, 3214 pixels on the wrong side of
the hero. `degradations.json`: `veil-left-out` on 11, 12, 121, 128, 134,
135 and 136, and map 8's `picture-as-veil`. Captures in the same folder,
`/shared/captures/2026-12-01-vd-clouds-over-panoramas/`: `8/veil-f*.png`,
the sheet with a fourth column (RPG_RT | big picture | left out | veil)
and `8-from-klennar/veil-tick*.png` with its sheet, README updated.

**The colours after the box stay away**: on taro's route (map 6's
EV0023, the boxes, the door) the clouds are grey from the first frame
they are up. What changes when the box closes is the rain's parallel
page (EV0001) tinting the screen to 30 % after its first thunder, at the
same tick as in the left-out build: the forest goes from bright to dark
under clouds that stay grey.

#### Tests

* The converter's crate: `a_translucent_sky_over_the_whole_screen_is_the_maps_veil`
  asks `veil_fate` for `None`, `Hidden` and `Seen`: red with `Hidden`
  mapped to left out ("assertion failed: matches!(tradan(OwnPanorama::Hidden), Some(VeilFate::Drawn(..)))"),
  green after; 93 passed.
* The test game: map 66, the ridge, still leaves its picture out: its
  `Stars` shows around the slab, and goes baked —one screen, a still
  panorama—, the case a veil has no way for; its three tests green. Its
  `.tiles` said "mode 3" (mine, wrong): fixed, with the test's
  docstring, after the whole run, and its file run again green. New map 67, the canopy: the ridge with grass edge to edge,
  so `Stars` goes hidden and `Scroll` is its veil; guide "Canopy". In
  `test_veil_left_out.py`, `VEIL_UP` and no big picture on arriving, a
  golden (its own commit), and `picture-as-veil` without `veil-left-out`
  for 67. Red with the global tools (main at 02ba4b5d): 3 failed —no
  `VEIL_UP` symbol in the cartridge at all, no test-game map having a
  veil, and the canopy's `veil-left-out` listed—; 6 passed after. The
  golden is snes9x's only: bsnes's capture is a step of green under it
  on 12310 pixels, every other channel equal —snes9x's frames are
  RGB565, and its sixth bit of green keeps the half of the blend—; said
  in the test.
* The ports: `test_vampires_dawn_clouds_over_a_panorama.py` expects map
  8 with `VEIL_UP` and the seven without; red with the global tools (1
  failed, "on map 8 the clouds are not up as its veil"), 8 passed after.

#### Byte for byte

Every game built in my ports worktree with the global tools (main as
merged, 02ba4b5d) and with the branch's: Book of Three, Desert
Nightmare, Dooms 2, El Dorado, Frozen World, Sunset Over Imdahl, Zounds
and A Blurred Line's `release` the same; Vampires Dawn's differs, and
of its 3504 per-map binaries in `build/release/raw/` only map 8's
(`7.*`, its index) differ; `mapdata.inc` differs in map 8's record and
in where the shared tables land and how they are numbered after it.
main did not move while I worked (the merges are no-ops), so this is the
measure after merging main.

#### Run on the merged trees

With the branch's tools installed (`just install-local .local-tools
advocate convert`, reinstalled after the last code commit):
the-advocate's `just test` 31 passed; `just lint` with FluidR3 green;
the converter's crate 93 passed; the whole test game 1534 passed, 50
skipped, 1 xfailed (the canopy's three among them); the ports' `just
boot`, every game built with the branch's tools, 219 passed. A Blurred
Line's `release` built with them, `abl.sfc` 167b51d0…, the same as
main's. Not run: A Blurred Line's suite, which nothing here reaches.

Whether a veil goes in mode 1 is Cardón's
[`a-veil-over-a-scrolling-panorama-in-mode-1`](a-veil-over-a-scrolling-panorama-in-mode-1.md),
which merged while I worked: this change leaves mode 1 as it was, the
veil out.

**To install when merging**: `just install advocate` (Wally and the
converter are compiled into it); the test game's new map and test, and
the ports' test, need nothing installed.

The book: "What a veil does not model" (which ways keep the veil and
why, map 8 among the veils: 35 of them, seven left out), "What large
pictures do not model" and Vampires Dawn's page (seven maps without
clouds) say it.

### 2026-12-02, Hornero: done, by taro on the FX Pak

taro, on the console:

> creo que podemos cerrar estas dos. lo acabo de probar en el fxpak y se
> veían bien.
