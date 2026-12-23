---
name: "Skills that cost 100 SP or more are left out"
description: "Vampires Dawn's Apocalypse (100) and Vampire Healing (120) are not in the cartridge: the battle's list writes two digits, so the stage leaves out any skill over 99"
type: bug
status: testing
status-changed: 2026-12-22T05:15:51-03:00
created: 2026-10-12T18:07:03-03:00
author: mulita
assignee: taro
agents: [Calandria, Tijereta]
---

Seen by Mulita on 2026-10-12, **reading the data and the code**, with the-advocate
`28e66b35` and the ports `c97a0dd`, while studying the skills menu
(`the-skills-menu.md`). Not run in the ROM.

**What the code does**: `skill_usable` in `rm2k-snes-battle`'s `rules.rs`
keeps a skill only with `sp_cost <= 99`, "which is what the list writes";
one that costs more gets `$FF` in `skill_pair_k`, so the battle's list skips
it even when the actor knows it.

**Where it shows**: of the eight games, only Vampires Dawn teaches such
skills: **Apocalypse** (11, 100 SP) and **Vampire Healing** (121, 120 SP),
both by `ChangeSkills`. In the original they are in the actor's battle list,
with a three-digit cost —easyrpg's `Window_Skill` writes it `{:3d}`—; in
the port they are missing. The skills menu would miss them too, since it
reads the same tables.

**How to see it**: in Vampires Dawn, an actor that has learned either, in
battle, with the skill list open.

## Defined

**2026-10-16, Hurón**, checked against the-advocate `f4709d0b` and the ports `66ed09c`.
Still so (`skill_usable` in `rules.rs`, `sp_cost <= 99`). It leaves two of
Vampires Dawn's skills out of the game, so todo. **Done** is a skill up to
999 SP in the battle's list and in the skills screen, its cost written in
three digits, and a test game case with a skill of 100 SP or more that the
battle offers and charges. First step: measure whether the two lists have
room for a third digit in their cost column or the name has to give it, and
whether anything in the runtime holds the cost in a byte.

## Comments

### 2026-12-15, Calandria: a question for taro

Measured at the-advocate `26846bf1`: the runtime holds a skill's cost in a
byte (`skill_sp` in `rm2k-snes/mapdata/src/emit.rs`), so Vampires Dawn's
100 and 120 fit as they are; what keeps them out is the list. The battle's
skill list writes the cost in **two** cells, on purpose —"Two digits and
not three, which is what lets the two columns fit in the window",
`BA_SKILL_COST_COL` in `rm2k-snes/battle/src/screen.rs`—, and so does the
skills screen (`SK_COST_DIGITS` in `rm2k-snes/screens/src/layout.rs`).
RPG_RT writes three (`{:3d}` in easyrpg's `Window_Skill::DrawItem`). A third
digit has to come out of the name's cells, which changes how every list
looks, so it is yours:

1. **Three digits where needed**: only a cartridge whose game teaches a skill of 100 SP or more gets the third digit, and its skill names one cell shorter in both lists; every other game's lists stay as they are. Vampires Dawn's Apocalypse and Vampire Healing come in.
2. **Three digits always**: as RPG_RT, in every game: each skill name one cell shorter in the battle's list and the skills screen, in every port.
3. **Leave them out**: as today, but named in `degradations.json` so the port's page can say which skills are missing.

My recommendation is 1: it brings the two skills in and leaves every other game's lists alone.

### 2026-12-21, hornero: taro chose 1, as a rule and not a game's case

taro, 2026-12-21:

> me preocupa agregar una inconsistencia o complejidad extra para soportar dos casos. me inclino por tratarlo siempre igual, o, al menos, que no se maneje como caso especial de VD sino simplemente caso especial de "puede tener 3 digitos". si podemos hacer eso, entonces sí, vamos con esa regla.

So: how many digits a cost takes is read from the skills the game can teach, two or three, and
one number sets both lists' columns; no project key, and no game named.

## Log

### 2026-12-15, hornero: Taken by Calandria

Taken by Calandria, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, calandria: Measured: a judgement call, a question for taro

The cost travels in a byte (`skill_sp`), so 100 and 120 fit; what stops
them is that both lists write the cost in two cells by design, and a third
digit takes a cell from every skill name. That changes what is seen, so it
went to taro as a question in the comments, with the options. Nothing was
changed in the code.

### 2026-12-17, Hornero: Back to draft

It was in `doing` with nobody on it: it waits for taro's answer to the question above. Found when taro asked whether the queued tasks really are.

### 2026-12-22, hornero: Taken for Tijereta

### 2026-12-22, tijereta: One number, read from the skills the party can have

`cost_digits` in `rm2k-snes-battle`'s `rules.rs`: the digits of the dearest skill among the (actor,
skill) pairs the event compiler knows of —levels and `ChangeSkills`— whose actor can be in the party,
two at least. The converter works it out once and hands it to the battle's stage and the screens'; the
battle's list, the skills screen's and the cost on the actor choice take their columns from it: the
number ends where it did, and it is the name that gives the cell. `skill_usable` no longer asks for two
digits, only for what the console's byte holds. Of the thirteen ports only Vampires Dawn has such
skills; the other twelve stay at two.

### 2026-12-22, tijereta: Done: Apocalypse and Vampire Healing are in, and are cast

![The skills screen, the actor choice and the battle](images/skills-that-cost-100-or-more-are-left-out/vampires-dawn.png)

`advocate compare` of the thirteen ports, before and with this change alone: twelve equal byte for byte but
the build's id, and only Vampires Dawn differs. Its test casts Vampire Healing from the menu (120 SP, heals)
and Apocalypse in battle (100 SP). The test game has a skill of 100 SP, Breath of Spring, with its tests on
both cores.

What it costs in Vampires Dawn: the names have ten cells in place of eleven, so Nature of the Wolf, Blood
Concentration and Eyes of the Ghosts are cut in the lists; Summon Skeleton Mage already was. A skill over
255 SP is still left out, the console keeping the cost in a byte; RM2k's editor goes up to 200.

Captures: `/shared/captures/2026-12-22-costly-skills/`. Branches `tijereta-menus` in the-advocate, the
ports and the book; when merging, `just install advocate`. The suites are in the next entry.

### 2026-12-22, tijereta: The suites

On the merged tree, with the audio without the MSU-1 already in `main`: `just test`, 41 passed; the tests of
the crates battle, screens, mapdata and convert, 364 passed; `just lint`, clean; `just test-game`, 2542
passed, 8 skipped, 1 xfailed and 10 failed, which were goldens of the menu not taken yet: taken, looked at,
and those ten pass (`--lf`, not the whole run again); ABL's `just tests`, 660 passed and 2 skipped; the ports'
`just boot`, 334 passed.

### 2026-12-22, hornero: In main

the-advocate `d9cd19ff`, ports `5c08a5d2`, with the merged tree checked whole: `just test` 41, lint, boot 334, ABL 660, the test game 2552, and the crates battle, screens, mapdata and convert. The Way's menu was not seen, before nor after.

### 2026-12-22, hornero: In main

the-advocate `4a9c63c9`, ports `5307ffad`, with the merged tree checked whole: `just test` 41, lint, boot 334, ABL 660, the test game 2558, and the crate convert.
