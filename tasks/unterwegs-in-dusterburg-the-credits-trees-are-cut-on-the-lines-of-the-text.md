---
name: "Unterwegs in Düsterburg: the credits' trees are cut on the lines of the text"
description: "Maps 17 and 37: while the camera moves, a box without its background takes the layer above the hero on its lines, so the ChipSet's treetops vanish there across the whole screen"
type: bug
game: unterwegs-in-dusterburg
status: draft
status-changed: 2026-12-26T19:19:54-03:00
created: 2026-12-26T19:19:54-03:00
author: carpintero
assignee: taro
---

Seen by Carpintero on 2026-12-26 in the captures of [the credits' events](unterwegs-in-dusterburg-the-credits-lose-their-events-as-the-camera-moves.md); it is the cut of taro's `frame-14700`, there. The-advocate `10c9d955b`, ports `6cdaca1c`.

![Map 37: original, delivered, and with the events' slots; the treetops end where the text does in both](images/unterwegs-in-dusterburg-the-credits-trees-are-cut-on-the-lines-of-the-text/map-37.png)

The treetops are tiles of the ChipSet that go above the hero, in BG2. A box without its background is drawn in BG2 too, and it carries what the map has there only with the camera still: the book's "The window without a background does not cover the characters". The credits are written over a camera that moves from the first line to the last, so each treetop that goes up the screen loses the lines it shares with the text: up to 48 of 224.

The events over the hero are objects, and stay. That is why the fix of the other task does not paint them there.

**To reproduce**: `go_to_map(37, 9, 5)`, and look at any frame with text.

**What would do it**: with nothing in BG2, nothing is lost. What goes above the hero could be drawn in the ground on a map where nobody passes under it; the converter does that by itself where it can prove it (`unreachable_above_below`), and here it cannot: the hero never moves, but the people of the map do.

## Comments

### 2026-12-26, Carpintero: a question for taro

On the credits' lines the treetops of the ChipSet disappear while the camera moves. What to do about it:

1. **Treetops in the ground, on map 37 only**: a key in the project that says nobody matters under them there. The trees stay whole. Its cost: the four violet flames that wander there pass over a treetop and not under it.
2. **On both maps**: the same on 17, whose villagers and wolves walk under the forest: they would be seen over it, which looks worse than the cut, of one line there most of the time.
3. **As it is**: nothing to add to the tools.

I recommend the first.
