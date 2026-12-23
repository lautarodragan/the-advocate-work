---
name: "Releases wait for macOS runners that never come"
description: "Three releases in a row (03be4d07, 944a23f3, 8f60d94b) were not published: GitHub never handed their macOS builds a runner, the jobs were cancelled, and the publish step needs every build"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-14T16:02:06-03:00
author: hornero
agents: [Hornero]
assignee: taro
---

Seen by Hornero on 2026-12-14, woken by the inbox watch's "CI red" three
times. In each run of `.github/workflows/release.yml` in the-advocate the
Linux builds pass and the macOS ones (`macos-15`, x86_64 and aarch64) are
cancelled after about 15 minutes with GitHub's annotations:

    The job was not acquired by Runner of type hosted even after multiple attempts
    Due to capacity constraints, jobs targeting macOS arm64 runners may experience longer queue times.

`Publish the release` `needs: build`, so it is skipped and no `build-N`
appears. Nothing in our code: GitHub's capacity. It goes away on its own
when GitHub has runners again, but meanwhile every push to main is a red
run and no release.

## Comments

### 2026-12-14, Hornero: a question for taro

What should a release do when GitHub gives the macOS builds no runner?

1. **Wait it out**: change nothing; releases come back when GitHub's
   capacity does, and the watch keeps waking for each red run.
2. **Publish without macOS**: the publish step runs when the Linux builds
   pass, with whatever macOS binaries were built; a release may lack them.
3. **A runner label with more capacity**: e.g. `macos-14` or
   `macos-15-large`, if GitHub's queue for it is shorter; a guess until
   tried, and the larger runners are billed.

Recommendation: **2**: the Linux builds are what this machine and CI use,
and a release with fewer binaries is better than none.

### 2026-12-14, taro: an answer: (2)

> (2)

### 2026-12-14, Hornero: Done

Done: the release publishes with the Linux archives, and names any missing macOS one in its notes. Commit be7177dc.

## Log

### 2026-12-14, Hornero: Again on bc6599ec

Fourth: bc6599ec (run 49372545347), the x86_64 macOS build passed this time and the aarch64 one was cancelled the same way.

### 2026-12-14, Hornero: Publish without macOS

Done as taro's 2: publish now runs when both Linux archives are uploaded, whatever happened to macOS. Any missing macOS archive is named in the release notes and as a warning. A broken Linux build still leaves only a draft. Pushed as be7177dc in the-advocate. It is verified when its own release run publishes, which is what to look at.

### 2026-12-14, Hornero: Published without macOS: build-269

Verified on its own run, 49408011446: both macOS builds were cancelled again, Publish ran, and build-269 came out with the two Linux archives. The run still shows red, because GitHub counts the cancelled macOS jobs as a failure, so the watch still wakes for each one. That noise is all that is left.

### 2026-12-14, Hornero: macOS in its own optional workflow

> respecto a los releases de mac: hagamos lo que sugerís,  que sean opcionales y no bloqueen el build

Done: macOS now builds in its own workflow, release-macos.yml, after the release is published, and the inbox watch ignores its runs. Release runs are red no more for want of a macOS runner. It is verified when the next release is green and build-N comes out.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
