# 0010. Remember both guest desks

Accepted 2026-12-31

## Context

A guest service relaunch discarded resized cards and the split or stage
held behind Home. Saving the rendered layer could retain a cancelled drag
or a [partial transition](0003-settle-guest-card-layouts.md). The two desks
exchange their live and inactive slots on Tab, so their order in memory
depends on the last input.

## Decision

Use the existing two-word desk snapshot for each arrangement. In
[the Ny presenter](../../src/oculus/guest/main.ny), compare the committed
snapshot before and after each input on the same desk. Include changes of
position, size, instrument, arrangement, divider and Home, including undo
and redo. A change in focus alone counts only when it changes which
instrument occupies the visible full-screen stage. A desk switch, drag
preview, cancellation or animation tick does not request a save.

Stage both pairs in Workspace, Input order through the private
`exec_anomalous_vessel_workspace_desks_profile` import. The vessel and
supervisor associate the update with the next verified presentation.
On startup, read the same pairs from private display words 14 through 17.
Validate the four words before changing either desk. A missing or invalid
profile leaves both desks at their defaults.

Both words store a free rectangle. From the low bit up, x, y, width and
height each take ten bits. The first word also stores the two instrument
kinds in bits 40–41 and 42–43, layout in 44–45, Home in 46, selection in
47 and the split edge in 48–57. Remaining bits in both words are zero.
The [card rules](../../src/oculus/guest/card.ny) require distinct instruments,
a minimum size of 235 × 230 and bounds within (8, 56) to (1016, 712).
The across and down splits accept edges 267–757 and 314–462 respectively.
A free desk and a single stage both use edge zero. Home can hold only a
split or a stage.

## Consequences

A new service opens on Workspace. Tab reveals the recovered Input desk.
Each arrangement includes its selection at the time of an edit. Undo
history, open panels, Wiring and pointer capture start fresh. The two
fixed desk pairs are specific to this development desktop. Adding more
desks or changing the display bounds requires revisiting this format.

The [Canvas choice](0009-remember-applied-canvas-choices.md) remains
independent. The guest receives no file capability. The matching vessel,
supervisor and hosted adapter must provide the private profile interface.

## Verification

Run `./djinn run -- uniscreen-card-smoke` in the paired Anomalous checkout.
It checks every ten-bit divider value on both axes, rectangle limits,
reserved bits, instrument collisions and focus changes.

In QEMU resize one Workspace card, split it, move the divider and use Home.
On Input, move the other card and try undo and redo. Cancel another drag
with Escape. Quit with Q and run `desktop` from the shell. Check that both
desks return with their own sizes, the cancelled move is absent, Home
restores the divider and undo has no previous-session edit to apply.
