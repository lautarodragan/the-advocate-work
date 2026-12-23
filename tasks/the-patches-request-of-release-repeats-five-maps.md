---
name: "The patches request of release repeats five maps"
description: "The request the converter hands the patches stage for ABL's release carries maps 121, 133, 261, 269 and 348 twice, with identical entries; until A8 the binary wrote and counted those five files twice, and the converter.log said 313 maps where there are 308"
type: bug
game: advocate
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-24T07:55:01-03:00
assignee: taro
agents: [tijereta]
author: tijereta
links:
  found-in: [the-stages-speak-json-nobody-types]
  relates: [merge-release-and-test-main]
---

Seen by Tijereta on 2026-11-24, doing A8 of
[`the-stages-speak-json-nobody-types`](the-stages-speak-json-nobody-types.md):
capturing the request the global `rm2k-snes-patches` received for ABL's
`release`, maps 121, 133, 261, 269 and 348 —the ones `--check` marks as
"only of the suite", see
[`merge-release-and-test-main`](merge-release-and-test-main.md)— come twice,
with identical entries. The binary wrote each of those files twice and
counted them twice: `patches of 313 map(s) … (819517 B)`. Since A8 the
answer is a map by file name, so the same build says `308 map(s) …
(812326 B)`; the 308 files are the same bytes.

Nothing breaks today: the entries are equal, and if two of the same id ever
differed the last one would win, as before. But the request should not
repeat a map, and whatever builds it may repeat it elsewhere too.

**What is asked**: find where the converter builds the patches request
—`rm2k-snes/convert/` in the-advocate— and why the suite's extra maps enter
it twice; fix it at the source, with a test that fails with the repetition.
The ROMs and `build/` must stay byte for byte equal.

## Log

### 2026-11-24, Hornero: written from Tijereta's A8 report

Promoted by Hornero to `todo`: verified by capturing the request, the fix
is not in doubt —a request without repetitions—, and nothing seen or heard
changes.

### 2026-11-24, Hornero: the events request repeats them too

Calandria met the same five maps twice in ABL release's events request,
typing it (the stages task, `e1d44127` in the-advocate): the old `Map`
collapsed them, and her `ByMap::insert` does the same, with a test. So
the repetition is upstream of both stages —the list of maps the
converter builds for `release`—, which is where this task's fix goes.

### 2026-11-29, Tijereta: the repetition is `Cartridges::all_maps`

Where the list comes from: `release` carries `maps = "game"`, which is
`Cartridges::all_maps` in `rm2k-snes/cartridge/src/cartridges.rs`, the
game's maps followed by `[maps] test`. ABL's five test maps are below its
`below = 352` and not excluded, so the rule already brings them, and
`all_maps` appended them again. Every request the converter builds from
the cartridge's map list inherited it: the patches stage's, the events
stage's.

The fix, on the-advocate `tijereta-r1129`: `all_maps` appends only the
test maps the game does not already carry, as `rule_maps` already does
with an added map. Its test, `a_test_map_that_is_a_game_map_goes_once` in
`rm2k-snes/cartridge/tests/cartridges.rs`, was red with the map repeated.
They stay listed as test maps because that is what keeps their patches
out of the versioned ones (`test_maps` in `rm2k-snes/advocate/src/patches.rs`).

### 2026-11-29, Tijereta: the ROM did carry the five maps twice

The task expected the ROMs to stay equal, and ABL's `release` does not:
the duplicates were not only in the requests, the cartridge itself carried
each of the five maps twice, at the end of its map table, after map 1000.
Measured with the-advocate `e9c2f5fe` installed locally against the same
plus this branch, the ports `e1fba762`, every cartridge of the nine games:

* only `abl/build/release/abl.sfc` changes
  (`e975ee9e…` to `ef3acbd7…`); ABL's test cartridges and the other eight
  games' ROMs are byte for byte equal;
* `converter.log`: `313 map(s)` becomes `308 map(s)`, the five maps' lines
  appear once, the shared blocks go from 617.6 KB to 547.4 KB, random
  encounters from 56 maps to 53, and the `.msu` from 602 sound effects to
  588 (7958977 B to 7824877 B);
* the patches stay as they were: `patches of 308 map(s) … (797929 B)` in
  both;
* `just cartridges`: `release` keeps 0 free data banks, with 17 halves
  instead of 18, and its tightest bank is still bank 1 with 1045 B left.

The duplicates' indices came after every other map's, so no map moves in
the table; nothing jumped to the second copies, which are found after the
first. One thing differed between the two copies of map 121: the first
one's audio package carried `Earth8`, the second one's not, and now there
is only the second. Map 121 plays no `Earth8` —not in its pages, not in a
common event, not in a case—, so nothing it plays is lost.

### 2026-11-29, Tijereta: to testing

Branches: the-advocate `tijereta-r1129` and the ports `tijereta-r1129`,
both with `main` merged. One commit per task. When merging: `just install advocate`.

What was run, with the branch's `advocate` installed locally (before
merging `main`): `cargo test` of `rm2k-rules`, `rm2k-snes-screens`,
`rm2k-snes-convert`, `rm2k-snes-cartridge` and `wally`, all green; every
cartridge of the nine games built with the base and with the branch,
compared by the sha256 of each `.sfc`: only ABL's `release` changes, for
the five maps it carried twice; ABL's `just tests`: 1625 passed, 2
skipped, and the one red was the new `test_justfile.py` missing from the
tests' index, added; no golden moved. The root's `just boot` was not run:
the other games' ROMs are byte for byte the base's.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
