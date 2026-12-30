# ADR 0006 — Show the active display path

Accepted on 2026-12-30. Updates the presentation and recovery behavior of
[ADR 0005](0005-identify-queued-rendering.md).

## Context

One Radeon renderer can read back through OpenGL or either SDMA profile.
An immutable scene that loses its queue can still say Radeon after the
workspace has replayed it on the CPU. An idle inlay can keep that stale
description indefinitely.

## Decision

Draw the current desk at 3/16 scale from card bounds and selection. Use
two links for Wiring. The preview draws shapes only and contributes no
layers, hit regions or captured desktop content.

Separate renderer, transfer and scanout. Keep provider word 12 and ask
the existing private display hook for word 13. The workspace owns both
answers. Only matching queue and transfer values can claim SDMA.

| Provider | Transfer word | Display |
| --- | --- | --- |
| 0 | 0 | Oculus CPU rows |
| 0 | 7 | CPU fallback after retirement |
| 1 or 2 | Unused | Host OpenGL surface with host scanout |
| 3 or 4 | Same as provider | Radeon or Mesa with OpenGL readback |
| 3 | 5 or 6 | SDM1 host addresses or SDM2 guest addresses |

Unknown queue pairings show an unreported transfer. The diagram describes
the selected path for presentation. It cannot attest that a physical
copy has completed. The guest keeps its PCI adapter, timing and Threshold
scanout regardless of where composition runs.

When Display is open and the active path retires during presentation,
paint once more. The second paint calls the presenter directly and cannot
schedule another redraw.

## Consequences

A withdrawal can cost one extra CPU frame. Normal frames require no
polling loop or timer. There is no change to the guest imports, public
SDK, device access or packet format. Older queue hosts that supply only
the provider leave the transfer unreported.

## Verification

In an assembled Anomalous checkout, run the Djinn targets
`uniscreen-smoke`, `uniscreen-queue-smoke` and `uniscreen-queue-reference`.
Check the desk outlines, device and EDID. Stop the renderer as Display
opens and verify the fallback before sending another key. On eligible
hardware also check `uniscreen-sdma-smoke` and `uniscreen-sdma-va-smoke`.
