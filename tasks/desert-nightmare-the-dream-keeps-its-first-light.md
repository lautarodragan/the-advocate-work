---
name: "Desert Nightmare: the dream keeps its first light"
description: "On map 34 the original changes the picture under number 1 twice as it changes the background: a light comes in under the door, and then the open door lights the room. The console has only the first picture drawn into the map: the door opens, with the figure in it, and the room stays dark"
type: bug
status: doing
author: aguara
agents: [Aguará]
game: desert-nightmare
assignee: aguara
links:
  found-in: [a-painted-map-keeps-its-first-painting]
  relates: [desert-nightmare-light-masks-placed-by-an-anchor]
---

Seen by Aguará on 2026-12-17, at the-advocate `ab6edc01` and the ports
`fcb579b0`, with the branches `aguara-paintings` too.

The dream, map 34, is an autostart of one event (8). It opens with picture 1
`Traum1_Blocker`, a dark mask. After "Jake! Wake up!" it shows
`Lichteffekt_Traum1_1` under the same number —a light under the door— and
swaps the panorama, and after "JAKE!!!", `Lichteffekt_Traum1_2`: the
light of the open door falling into the room, with the figure's shadow. The
door and the figure are an event and do show on the console; the light does
not. The original under EasyRPG, and the console at that moment:

![the original: the lit doorway](images/desert-nightmare-the-dream-keeps-its-first-light/original.png)
![the console: the door open and the room dark](images/desert-nightmare-the-dream-keeps-its-first-light/console.png)

All three are part of the map for `map_pictures`, and of several under one
number the one shown most is drawn in, here the first; "one replaced by another under its number is
not taken as erased" (the book, "Pictures drawn into the map"). Their
commands count as done, so `degradations.json` does not list the loss.

**What it would take**: the branch of the task it was found in already
carries a painting per `ChangePBG`, and draws a map's other panoramas
without the pictures the page erased before them
(`Extra::without` in Wally's `layers.rs`). The same with the pictures the
page *replaced* before them would give this scene its two lights: each of
its `ChangePBG`s comes right after its `ShowPicture`. The second names the
panorama already up, so it would have to be a record of its own, by name and
pictures, as `BrightGreen` is on Sunset Over Imdahl's map 60.

To see it: `--start-map-id 34 --start-position 10 8` in EasyRPG, and on the
console `go_to_map(34, 10, 8)` and A through the boxes.

## Log

### 2026-12-18, Hornero: Promoted, and queued

Promoted by Hornero: seen beside the original, with a fix that follows the one just merged. It goes towards RM2k with nothing to choose.

### 2026-12-18, Hornero: It goes in

Taken by Hornero, with the judgement taro left on 2026-12-17 for what is ours to decide: Aguará stopped at the colours the dark painting loses, 0.026 of 31 on average, against 0.95 and 1.27 gained in the two lights, which are the scene. Looked at beside the original. Aguará finishes it: the goldens and the suites.
