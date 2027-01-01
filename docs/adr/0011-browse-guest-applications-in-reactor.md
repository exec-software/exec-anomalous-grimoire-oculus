# 0011. Browse guest applications in Reactor

Accepted 2027-01-01. [ADR 0012](0012-navigate-the-guest-reactor-tree.md)
updates disclosure, search and saved views.

## Context

The guest listed four instruments without showing which ones ship
together. A user could build a pair by hand but could not inspect the
shipped arrangements, try a replacement or recall a personal layout.
The two desk tabs are independent of which instruments they contain.

## Decision

Group Geometry and Session under Workspace, and Pointer and Keyboard
under Input. Open the active desk's group first. The header places the
free default. Its chevron opens or folds the group without placing it.
The expanded group exposes Default, a split, a session slot and each
tool. Typing uses the palette's bounded text buffer, matching each word
against a single app, title and section. Shortcut syntax stays in the
command palette.

The drawer yields the full free desk after ten pixels of drag. Preview
and release use the same target calculation. Clamp the two-card footprint
as a unit. For a single tool, check the front card first and swap a
duplicate. Reject a return to the origin, a drop outside the card area,
a tool over empty space, Wiring and split or staged drops. Cancel capture
on keyboard input. An explicit click can still choose a layout in a split.

Record the complete edit once through [desk history](0010-remember-both-guest-desks.md).
Use the profile change test for history too. Dropping a tool on itself
or returning to an identical pair can change focus alone. Preserve redo
unless a different card becomes visible on a single-card stage.

Keep a separate two-word snapshot per application in the presenter for Save, Replace and Recall.

## Consequences

A shipped layout replaces the current desk's two slots. It never changes
tabs or edits the other desk. No new host import, file access, application
discovery or profile format is needed. The active composition survives a
service restart. Session bookmarks and search text do not. The fixed
guest catalogue cannot stand in for the hosted Dimension package registry.

## Verification

Run `uniscreen-card-smoke` and `uniscreen-palette-smoke` with
`./djinn run --` in the paired Anomalous tree for clamp and query cases.
Run `uniscreen-smoke` for the keyboard, pointer, undo and saved slot paths
and `uniscreen-queue-reference` for CPU and queued frame comparisons.
