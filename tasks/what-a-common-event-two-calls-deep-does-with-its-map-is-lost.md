---
name: "What a common event two calls deep does with its map is lost"
description: "A page calls a common event that calls another one that moves an event of the map, or sounds an effect's other sample: the second one runs compiled without a map, and that part is not done; The Way's battle is the one seen"
type: research
status: todo
status-changed: 2026-12-19T03:56:04-03:00
created: 2026-12-19T03:55:17-03:00
author: calandria
agents: [Calandria]
links:
  found-in: [a-picture-two-calls-deep-from-a-page-is-not-shown]
---

Found by Calandria on 2026-12-19, with the-advocate's branch
`calandria-calls` (`539e9a62`).

It is the rest of
[`a-picture-two-calls-deep-from-a-page-is-not-shown`](a-picture-two-calls-deep-from-a-page-is-not-shown.md):
a page pastes a common event's body, instead of calling the cartridge's
shared one, when what the map changes in it makes it another. Of the bodies
that one calls, only their pictures are asked for —`shows_the_maps_pictures`
in `rm2k-snes/events/src/compile.rs`—. What else a map gives a body is still
lost from the second call on: a route or a place of one of its events, a
flash on one, an effect that sounds with another sample there. A body that
needs it compiles to nothing without a map, and its call is skipped.

**Seen in The Way**, by its code and not by playing: its battle, called from
a page on maps 16, 38 and 46 and on its test map, 12. Common event 35 calls
43, `EnemyDrawsSword`, which moves the map's events; 18 calls 21, the
animation before a plunge, and 30 calls 40, the injuries; 36 calls 9, the
damage shown, which reads where event 3 is.

**Measured: asking for everything the map changes**, over the thirteen
ports at `d9ce0f58`, by pasting as it is done for the pictures:

| | changes |
|---|---|
| The Way | 33,976 bytes more, from 64 free data banks to 63; `call-skipped` from 358 to 466, since the pasted bodies reach `CALL_MAX` on map 12 |
| | maps 16 and 38 hear the battle's effects, and no longer hold their songs whole: `songs-uploaded-on-play` and `sound-effects-left-out` from 1 to 3 each |
| Frozen World | one byte |
| Vampires Dawn | the order of its effects |
| the other ten | nothing |

Not measured, and what could cost less: one copy of each body per map, called
as a page of the map is, `OP_CALL_PAGE`, instead of pasted at each call. It
would not stop at `CALL_MAX` either.

To reproduce: `shares`, with `same_without_the_map` asked of every body it
reaches, without the face the page starts with.

## Comments

### 2026-12-19, Calandria: a question for taro

A common event that a page reaches by two calls does nothing that needs the
map: in The Way's battle the enemy does not draw its sword, and the damage is
not placed. Is it worth what it costs?

1. **One copy per map, called**: each body that needs a map is compiled once for it and called, not pasted. To be investigated first: it should cost The Way much less than 34 KB, but its battle's effects would still go into the audio of maps 16 and 38, whose songs would load when they play.
2. **Pasted, as the pictures**: it is written and measured: The Way goes from 64 free banks to 63, and the same with its audio.
3. **As today**: those parts are skipped, and the build's report says which.

I recommend 1, when The Way is worked on: nothing else in the ports has it.

### 2026-12-19, hornero: (1), by Hornero's judgement: research first

> Me parece bien empezar a implementar las mecánicas, y las que no lo son tanto, limitarlas a investigación. Lo dejo a tu criterio en todos los casos.

taro, 2026-12-17, in chat. With that: (1), as research. What one copy per map costs in ROM and in the audio of maps 16 and 38 is measured first, and it is only a question for taro if those songs have to pay for it.

## Log
