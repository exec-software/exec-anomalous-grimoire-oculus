# ADR 0005 — Identify queued rendering independently of the display

Accepted on 2026-12-28. Extends [ADR 0004](0004-report-the-hosted-renderer.md).

## Context

A booted guest can ask a host renderer to compose its scene and still
present the result through Threshold. Reporting the host as the adapter
would hide the actual guest device and monitor timing.

## Decision

Read the active provider through the existing private display word 12.
Values 3 and 4 change only the renderer line to Radeon via QEMU or the
Mesa reference via QEMU. Keep 1 and 2 for standalone hosted sessions.
Zero and unknown values use the guest CPU description.

## Consequences

No new imports or device access are needed. The label describes the
provider selected while composing the scene. A failure during that frame
becomes visible on the next Display redraw.

## Verification

In the assembled OS run the Djinn targets `uniscreen-queue-smoke` and
`uniscreen-queue-reference`. Check Settings → Display against the
same image booted without the renderer. Pixels outside the renderer
line must match, including adapter, timing and scanout. After renderer
loss, reopen Display and check that the CPU label returns.
