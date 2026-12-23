---
name: "A sample version whose .msu seek does not answer plays what the ARAM had"
description: "With samples_per_package_in_msu, if msu_data_seek gives up on a version's seek, msv_upload uploads nothing but the directory entry still points at where the version should be, with its length, loop and pitch factor: the entry plays whatever was in the ARAM there. The effects' path leaves such an effect silent instead; read, not seen"
type: bug
status: draft
status-changed: 2026-12-06T06:25:45-03:00
created: 2026-12-06T06:25:45-03:00
author: chaja
agents: [Chajá]
links:
  found-in: [every-audio-package-at-its-own-quality-in-the-msu]
  relates: [msu-data-seek-does-not-forget-where-the-effects-left-the-port]
---

Read by Chajá on 2026-12-06, doing
[`every-audio-package-at-its-own-quality-in-the-msu`](every-audio-package-at-its-own-quality-in-the-msu.md),
at the-advocate `5e6839bf` (branch `chaja-msu-samples`): `msv_upload` in
`runtime/msu_versions.s`, after `jsl f:msu_data_seek_l`, returns with
nothing uploaded when the seek reports it did not arrive. `FAR_VID` already
says the version, `place_sample` placed it with the version's length and
`write_directory` writes its start and loop, so the voice reads whatever
those ARAM bytes held —another sample, or a piece of one— at the version's
pitch.

Not seen: snes9x and bsnes answer every seek at once, and no test of the
test game makes one time out. On the FX Pak a seek with no track playing
is some 48 ms, inside `msu_data_seek`'s wait, so it should not happen;
what could make it happen is a card slower than that.

**The right thing** would be what the bank does when there is no `.msu`:
on a failed seek, `FAR_VID` back to 0 and the bank's version uploaded from
the ROM. But the bank's version may not fit where the package placed the
version —it is placed by the version's length—, so it is not a one-line
fix: it may need the whole package placed again with the bank, or the
entry silenced (its directory entry at the silence, as the effects do).

## Log

- 2026-12-06, Hornero: left as a draft by Hornero when merging: the fix is not one line and has two shapes (place the package again with the bank, or silence the entry), and whether a seek can time out at all is what taro hears on the FX Pak; if it never does there, this is cancelled.
