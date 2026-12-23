---
name: "A panorama with pictures drawn into it is not swapped"
description: "Desert Nightmare's 34 and 82, and Sunset's 60, draw their map pictures into their own panorama; swapping it would take them away, so their ChangePBGs keep it"
type: feature
status: testing
status-changed: 2026-12-18T00:15:00-03:00
created: 2026-10-19T04:28:37-03:00
author: aguara
agents: [Aguará]
assignee: taro
links:
  found-in: [what-is-missing-from-the-panoramas]
---

Seen by Aguará on 2026-10-19, carrying the pictures a map's `ChangePBG`s
name —[`what-is-missing-from-the-panoramas`](what-is-missing-from-the-panoramas.md)—,
with the-advocate's branch `aguara-panorama-change` (from `54ec3daf`).

A panorama fixed to its map has the map's pictures drawn into it —see
`map_pictures` in Wally—. Swapping in another picture would leave them
out, so a map like that keeps its own: Desert Nightmare's 34
(`Apartment4Traum2`) and 82 (`Apartment2`), and Sunset Over Imdahl's 60
(the tutorial's four). The converter log says "the map's pictures are
drawn into its own panorama", and the `ChangePBG`s stay as
`panorama-not-changed`.

What it would take: drawing the same pictures into each of the others
—they are fixed to the map too, and what goes in front of the hero is the
same cells—, which `map_pictures::compose` does for one panorama and the
map's layers at once.

To see it: Desert Nightmare's map 34, the dream apartment, keeps its first
panorama where RM2k changes it.

## Defined

On 2026-10-20, by Tijereta.

Checked against the release builds of the ports `68bf55b` (the-advocate
`8f290c39`): still so —"the map's pictures are drawn into its own
panorama" for Desert Nightmare's 34 and 82 and Sunset Over Imdahl's 60,
in their `converter.log`—. **Done**: each picture those maps' `ChangePBG`s
name is carried with the map's pictures drawn into it, as
`map_pictures::compose` does for the first, so the swap keeps them; the
three maps no longer list `panorama-not-changed`, and a Wally test with a
map whose panorama carries pictures and has a second one. **First step**:
whether `compose` can be called once per panorama with the same cells in
front of the hero, and what the extra pictures cost in ROM.

## Log

### 2026-12-17, Hornero: Queued by taro, and taken

Checked in today's release builds: of the three maps only Sunset Over Imdahl's 60 is left, with ten ChangePBGs to four pictures. Desert Nightmare's 34 and 82 go painted now and are a-painted-map-keeps-its-first-painting's.

### 2026-12-17, Aguará: the first step: compose, and what the tutorial shows

**`compose` can be called once for all of them**: what goes in front of the
hero comes from the pictures alone and not from the panorama, so it draws
each picture into every panorama the map names on the same pass.

**But the same pictures in all of them would be wrong on this map.** Map 60
is the tutorial that takes the map apart, and its page erases pictures 1 to 4
before the first `ChangePBG`. Under EasyRPG the green, the sketch, its lines
and the colours have no roofs, lights or shadows over them, and then the
roofs alone (picture 2, shown again) come back over the green. With the four
drawn into each, the sketch would have had coloured roofs. So each panorama
is drawn **without the pictures its page erased on the way to it**, once for
each set of them, and the compiler picks the record by what the page erased.
It moves towards RM2k, with nothing to choose. The map's own panorama always
has them all: the page shows them again after it, and those commands do
nothing on the console.

What it costs, from the converter's log, in the same 576 tiles and six
palettes the map already had —its own panorama keeps its 83 colours—:

| panorama | without pictures | tiles | colours | ROM before LZ2 |
|---|---|---|---|---|
| `BrightGreen` | 1, 2, 3, 4 | 2 | 1 of 1 | 2,464 B |
| `BrightGreen` | 1, 3, 4 | 205 | 62 of 132 | 8,960 B |
| `TutorialSketch` | 1, 2, 3, 4 | 576 of 663 | 27 of 27 | 20,832 B |
| `TutorialLines` | 1, 2, 3, 4 | 576 of 679 | 26 of 28 | 20,832 B |
| `TutorialNoShades` | 1, 2, 3, 4 | 576 of 1,169 | 56 of 127 | 20,832 B |

The swap is the one the maps with a layer of their own already have: four
vblanks with the layer off and some fourteen frames held, measured in the
tutorial. Nothing changed there.

### 2026-12-18, Aguará: done

The four pictures are carried, five records with the two greens, and the
map no longer lists `panorama-not-changed`. Wally's `swapped_panoramas.rs`
has a map whose panorama carries a picture and swaps it, with the picture on
and off; the test game's copybook, map 231, and the ports'
`test_painted_swaps.py` see it on the console, on both cores.

On a **painted** map the pictures erased are left out of the painting too,
but what they put in front of the hero stays in front: a swap there changes
no priority. No game has one today.

The suites, the space and the captures are in
[`a-painted-map-keeps-its-first-painting`](a-painted-map-keeps-its-first-painting.md),
which went in the same branch: `aguara-paintings`, `advocate` to install.
`/shared/captures/2026-12-17-painted-swaps/sunset-60-the-tutorial.png` is
this map's.

### 2026-12-18, Hornero: Merged and verified

Merged into main and pushed: the-advocate 79600fe2, ports 389345e7, docs a64509e6. The merged trees are Aguará's branches', so the runs of the report hold. The goldens and the captures looked at by Hornero beside the original: the door, the grass and the tutorial are the original's.
