# ADR 0001 — Locate NIL tools for the hosted Uniscreen

Accepted on 2026-12-28.

## Context

The framework now mounts its compiler and standard library from separate
repositories. The Linux launchers used host-specific checkout names and
assumed a single compiler output directory. The display package also
imports a sibling module that the current compiler locates by source root.

## Decision

Honor explicit source paths. For the display runtime choose `NIL_ROOT`,
then an installed `NIL_SDK`, then the sibling framework. Select the first complete
compiler and interpreter pair in `.execute/djinn-void/cmake/bin`,
`build/cmake/bin` or `build/bin`, in that order. Use
`nilstd/src` from a source tree and `nilstd` from an installed SDK.
Pass the display provider's source directory as a module search root.

Resolve the framework, display, web and WebView siblings by their
`exec-nilf` names. Use the older sibling name only if the current path
is absent. Keep Antimatter's server interpreter independent of the client.

## Consequences

Existing preview worktrees remain usable. A partially built new checkout
can require an explicit override. The hosted choices leave the guest SDK
and its artifact checks unchanged.

## Verification

Run `sh tests/nil-sources.sh` for the precedence cases. With the
[host dependencies](../../readme.md#dependencies) installed, run
`OCULUS_CANVAS=0 bash scripts/uniscreen.sh smoke` and
`bash scripts/uniscreen.sh smoke --canvas`. Repeat with an explicit
`NIL_ROOT` to exercise a source build.
