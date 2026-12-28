# ADR 0002 — Adjust a split without moving the free cards

Accepted on 2026-12-28.

## Context

The Uniscreen can hold two instruments on a temporary stage. Equal halves
waste space when one instrument needs a wide view and the other only
shows a reading. Moving a free card to compensate changes the saved desk
and has no effect on that stage.

## Decision

Give the pair one divider. Keep its position with the active desk and
its held stage. A new split centres it. Collapse or the loss of one
member removes the handle. Home can bring the same split back after
the free cards move.

A press records the offset from the divider. Each preview and the final
release use that same offset. Clamp the requested position against both
minimum sizes. Parallel movement has no effect. Use the same calculation
for keyboard steps. Escape, a desk switch or loss of the captured
presentation discards the preview.

The [guest](../../src/oculus/guest/main.ny) keeps the edge in bits 48–57
of its first desk word. The guest already replays stage changes. A release
that moves the edge consumes one edit, including when the pointer finishes
outside the grip. A stationary click leaves redo available. Home and a
desk switch retain the edge. The 1024 × 768 guest uses ten-pixel steps.
The minimum card size is 235 × 230 pixels after subtracting the margins.
That gives an x range of 267–757 and a y range of 314–462.

The [hosted stage](../../src/oculus/lambda/stage.ny) uses a temporary
Lambda page. Apply `ResizeSplit` to that page and keep the underlying
desk's edit history and saved profile intact. An edge is a surface
coordinate in thousandths. For a stack, subtract the 80-unit header and
round the share of the remaining span up so that Lambda's integer layout
lands on the requested row. The minimum width is 235 units and the minimum
height is 230. Each key step is ten units.

## Consequences

A split can be adjusted independently on every desk. Restarting a session
clears the temporary stages. The guest and host keep their existing
history rules, so only the guest can undo a stage change. Neither requires
another window, a new package grant or a profile format change.

## Verification

From the assembled Anomalous root, run the following commands with the
[guest and hosted SDKs](../../readme.md#dependencies) available.

```sh
./djinn run -- uniscreen-card-smoke
./djinn run -- uniscreen-smoke
./djinn run -- oculus-lambda-stage-smoke
./djinn run -- oculus-desks-smoke
./djinn run -- oculus-wiring-smoke
```

Check both axes, drag from an offset, reverse at a limit and release on
a new point. Verify Home restores the divider and changing desk during
capture leaves both desks untouched. Check the geometry after a single
card survives and compare hosted VM and native results.
