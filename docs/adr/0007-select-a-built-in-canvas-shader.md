# ADR 0007 — Select a built-in canvas shader

Accepted on 2026-12-30 for the Ny Uniscreen guest.

## Context

The guest represented its two backdrops with a particle switch. The next
source, Ember tide, needs a full-screen shader with consistent motion on
the CPU, the hosted renderer and the QEMU queue. A background must also
survive [queue retirement](0006-show-the-active-display-path.md).

## Decision

Keep the selected source as a command ID. Reserve guest command 49 for
Ember tide, before the shortcut slots. Reuse the existing Plain and
Particle field IDs. Canvas, Appearance, the command palette and UNIBAR
details all read the same selection. The three swatches are ordinary
vector marks and the active one includes a text label.

The new private workspace import takes the 512-step canvas phase and
the light-theme flag. Emit it once as the first command on the implicit
opaque base, before any layer or clear. The shader replaces the fill and
the particle mesh. An optional click ripple occupies its own clipped
layer. Cards, inlays and the UNIBAR retain their existing composition.

Both animated sources share the motion switch, its editable shortcut
and the existing idle cadence. Plain requires no animation wakes. Keep
the phase still during a drag, in Wiring and behind an inlay. Neither a
theme change nor a source switch resets it.

## Consequences

The guest and presenter need a matched workspace and renderer with the
new private import. The guest can select the built-in shader with two
scalar parameters. It cannot upload a program or manage a GPU device.
The workspace can replay the same command on the CPU after withdrawal.
The choice lasts for the current session and covers both desks.

## Verification

Run the assembled OS targets `uniscreen-palette-smoke` and
`uniscreen-smoke`. Search for `shader`, then compare with **C**, three
presses of **Down**, **Enter** and **Escape**. Check both themes with
**T**. Toggle **M**, open Settings and confirm the background holds.
Return to the desktop and verify that animation resumes. Switch back to
Plain and Particle field, then check card motion independently.

Compare the rendering paths with `uniscreen-radeon-reference`,
`uniscreen-radeon-smoke` and `uniscreen-queue-smoke` on a suitable host.
