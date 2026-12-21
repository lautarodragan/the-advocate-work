---
name: "ABL: the tram's shadow hides the agents under it"
description: "On map 311, Clearing, the hover tram's shadow is a picture at 50 % transparency, which RM2k draws over the events and through which they show darkened; the console mixes a picture's objects with the background layers only, so the agents under it are covered instead"
type: bug
status: draft
assignee: taro
author: taro
agents: [Hornero]
game: abl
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
