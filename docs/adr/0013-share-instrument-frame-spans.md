# 0013. Share instrument frame spans between paint and input

Accepted 2027-01-01

## Context

An instrument can leave part of its bounding box open. Filling the box
and painting a backdrop over the corners would hide a card underneath.
Testing the full box for input would also block that card. The freestanding
presenter has a bounded display list and stores two rectangular card
placements in each [desk snapshot](0010-remember-both-guest-desks.md).

## Decision

Developers opt an instrument into opposing 45° cuts in
[`exec_anomalous_oculus_card_frame_cut`](../../src/oculus/guest/card.ny).
Use zero for the rectangular default. Pointer uses 40 pixels at the upper
right and lower left. Keep cuts within 40 pixels and leave the instrument
content inside the remaining area. The header and bottom-right grip stay
on the square corners.

For row `r` in a card of width `w` and height `h`, the covered columns run
from `inset(h - 1 - r)` inclusive to `w - inset(r)` exclusive. The inset
falls by one pixel per row, down to zero. The [painter](../../src/oculus/guest/paint.ny)
uses the same inset for the active frame and the Reactor preview. It fills
the full-width rows in one operation and draws both antialiased diagonals
one pixel inside the contour. Use the existing instrument's shape for hit
testing and the proposed instrument's shape for the preview.

## Consequences

Each Pointer frame costs 81 fill rectangles and six edge marks regardless
of its size. The other instruments keep their original drawing commands.
Movement, snapping, resizing and persistence still use the bounding box.
No new host call, saved field or external mask is needed. This profile
supports paired chamfers. Arbitrary paths, disconnected spans and
automatic clipping of client content would need further renderer work.

## Verification

Run `./djinn run -- uniscreen-card-smoke` from the paired Anomalous
checkout. It checks both boundaries of every row at minimum and maximum
size, including a layer with opacity, and verifies the rectangular fallback.
On a free desk overlap Pointer with a second card. Drag through a cutout
to move the lower card, then drag just inside the diagonal to move Pointer.
Check a Reactor tool drop at both positions and resize from the square grip.
