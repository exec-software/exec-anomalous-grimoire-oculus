# ADR 0004 — Report the renderer separately from scanout

Accepted on 2026-12-28.

## Context

The Vesper host can render the guest's display list on a Radeon GPU or
run the same shader on a CPU for comparison. The original Display page
always reported CPU vectors and a Threshold framebuffer. Finding a PCI
adapter alone cannot establish which device rendered the scene.

## Decision

The [Display inlay](../../src/oculus/guest/main.ny) reads word 12 through
the existing private workspace display query. A host returns 1 for a
verified AMD Radeon context or 2 for an explicit Mesa software reference.
Both report host OpenGL discovery and host-managed scanout. The host
supplies no monitor timing, so the preferred timing stays unavailable.
The 1024 × 768 dimensions describe the surface.

Zero and every other value retain the guest path, including the adapter
description, EDID timing, CPU rasterizer and Threshold scanout.

## Consequences

Oculus depends on the host to classify the active context. This keeps
OpenGL and monitor access out of the presenter and adds no imports.
The classification identifies the renderer family. Model names and
physical output associations require separate evidence.

## Verification

Open **Settings → Display** using S, Down, Down and Enter. Compare the
Radeon and software runs with the host's renderer log. Check that both
leave scanout with the host and that only the Radeon run says GPU compute.
Run `./djinn run -- uniscreen-smoke` in the assembled Anomalous repository
to check the existing QEMU adapter names and preferred timings. A host
returning an unknown word must display the same details as word zero.
