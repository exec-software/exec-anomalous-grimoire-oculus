# ADR 0003 — Settle guest cards when the arrangement changes

Accepted on 2026-12-28.

## Context

Switching from two instruments to a single stage used to replace the
whole composition in one frame. That made it hard to see which instrument
moved, particularly when the change came from a keyboard command.
Antimatter's Lambda view keeps that relationship visible. The guest has
one CPU compositor, a blocking input bridge and no presentation clock.

## Decision

Commit the requested layout immediately. Present the same instruments
through six sampled positions. Use the settling curve from
`lambda/ui/theme.css` in Antimatter, a cubic Bézier with control points
(0.22, 0.61) and (0.36, 1). Inverting its time axis at sixths gives
weights of 441, 735, 894, 976, 1014 and 1024 in units of 1/1024.
[Card geometry](../../src/oculus/guest/card.ny) rounds each interpolated
edge to the nearest pixel. The last frame uses the exact target bounds.

The [presenter](../../src/oculus/guest/main.ny) redraws the instrument
inside that rectangle on each frame. One layer applies opacity to the
whole card. A departing card fades in place. A returning card starts
at approximately 98.5% size about its centre and fades in. The transient
layer stores opacity above the four ten-bit coordinates. It never enters
the desk snapshot that stores layout and history in those bits.

The command draws the first frame. Each subsequent idle step requests
one wake. A new command can redirect the move from the visible bounds
and opacity. Ordinary input can advance it too. Capturing a card or
nudging its size completes the move before direct manipulation. Only
settled cards show resize handles. A desk switch, Wiring, input loss or
an inlay clears the transition.

## Consequences

Card motion starts enabled and can be turned off from Canvas or by
searching for **Card motion**. The preference applies to both guest
desks for this session, independently of particles and drawer movement.
The gesture adds no edits, fake input, frame buffer or permanent timer.
The number of presentations is bounded. Their duration depends on
rendering cost and wake delivery, so the guest cannot promise the
browser's 180 ms timing.

## Verification

Run `./djinn run -- uniscreen-card-smoke` for exact intermediate positions,
reversal and layer opacity. Run `./djinn run -- uniscreen-palette-smoke`
for preference lookup and independence. Use `./djinn run -- uniscreen-smoke`
to exercise both desks in QEMU. Reverse Home before the first idle step,
compare the restored stage, and check that a quiet desk stops presenting.
Disable Card motion and verify a layout change takes one frame. Enable it
again through command search and verify the six presentations return.
