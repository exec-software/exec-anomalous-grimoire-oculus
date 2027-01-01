# 0014. Navigate project workbenches below the UNIBAR

Accepted 2027-01-01

## Context

A project can have several working arrangements. Entering Reactor for each
switch interrupts the task, and using desk tabs for those arrangements
would confuse a saved view with a live desk. The first custom views in
[ADR 0012](0012-navigate-the-guest-reactor-tree.md) lasted one session.

## Decision

Give each guest application a project and two child slots. The project
itself saves a complete arrangement. Its children can combine instruments
from either application. Place a 23-pixel strip in the existing margin
under the UNIBAR. Keep the desk tabs and active instrument in the UNIBAR.
Animate the selection line and layout together using the desk motion
preference. Hide the strip behind inlays and in Wiring.

Use one model for the strip, Reactor search and keyboard commands. Recall
applies both card bounds, instrument assignments, selection and staging
to the current desk as one undoable edit. It leaves the other desk alone.
Remember the preferred slot on each desk to disambiguate identical layouts
while running. After relaunch match the arrangement against snapshots.
The highlight clears when an edit no longer matches a snapshot.

Stage one change through the private Workspace bridge before updating
the local model. Store named views separately from the live desks. Keep
children when removing a project name. Removing the first child moves
the second up. Reuse the name editor, explicit replacement and per-app
duplicate checks. Confirmation is required to remove a snapshot.

## Tradeoffs

Two levels keep both the project and its direct children visible without
another panel. The guest has six slots and names of up to 20 folded letters,
digits or spaces. A snapshot does not resume a process or save a document.
It must be explicitly replaced to retain a changed arrangement.

## Verification

Run the parent system's `./djinn run -- uniscreen-palette-smoke` and
`./djinn run -- uniscreen-smoke`. Run `views-check` with the queue image.
Name a project, save a split and a free layout with **+**, and alternate
between **Ctrl+0**, **Ctrl+1** and **Ctrl+2**. Check the instrument in the
UNIBAR and undo one recall. Search for a project word and a child word.
Reopen the saved profile. Cancel removal once, confirm it, and verify the
remaining layout and the other desk.
