---
name: "advocate as a static musl binary"
description: "The release binaries link against glibc; a static musl advocate would run on any Linux with nothing beside it. Optional, and much less of a priority than embedding the runtime (taro's)"
type: refactor
status: wishlist
status-changed: 2026-12-05T23:42:39-03:00
created: 2026-12-05T23:42:39-03:00
author: taro
agents: [Hornero]
links:
  relates: [advocate-as-one-static-binary-with-its-runtime]
---

taro, on 2026-12-05, splitting
[`advocate-as-one-static-binary-with-its-runtime`](advocate-as-one-static-binary-with-its-runtime.md)
in two: the runtime embedded is one task, musl another, "mucho menos
prioritario y opcional".

Where it stands: `.github/workflows/release.yml` in the-advocate says the
`dlopen` that kept it on glibc is gone since 2026-11-28, so musl would
work; it stays glibc until there is a reason. Nothing to do until the
runtime is embedded: without that the binary still needs a checkout.

## Log

### 2026-12-05, Hornero: opened, from taro's split
