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
  relates: [vampires-dawn-the-world-goes-black-under-its-night-clouds]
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
