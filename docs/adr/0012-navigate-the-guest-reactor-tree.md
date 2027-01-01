# 0012. Navigate the guest Reactor tree

Accepted 2027-01-01

## Context

[The first toolbox](0011-browse-guest-applications-in-reactor.md) gave
the header and its small chevron different click actions. A user trying
to inspect the app could replace both instruments. An application, a
desk and a saved view can share a name, yet each does something different.

## Decision

Give the guest tree separate branches for applications and desks, with
links to the Wiring, Activity and Canvas surfaces. Start with Desks open.
Keep both app headers visible and expand one branch at a time. Each app
exposes its default once, then shipped alternatives, named custom views
and atoms. Clicking the header toggles disclosure. Dragging it on a free
desk previews the default pair. Keep the existing cancellation, target
and history rules. The explicit default row also supports keyboard use.

Draw, focus and hit-test each row in the same traversal. Count filtered
rows before drawing to fit even broad matches in the inlay. Match every
word in one result, including the owner and section. Distinguish the
destination with a label and a glyph. Choosing a desk navigates to its
live state. Choosing an atom affects one target on the current desk.

Store two named snapshots per application for the presenter session.
Use two ten-character words per name, with six bits for a folded letter,
space or digit. Trim and collapse spaces. Refuse blank names and names
already used by the other slot in this app. Replacement requires the
pencil or Ctrl+Enter followed by confirmation. Use the existing two-card
snapshot for the composition. Leave the 24-character command query and
its literal shortcut grammar available in the command palette.

## Consequences

Each app can keep two cross-application arrangements without allocating a
new desk. The active layout uses the existing profile. Ending the service
clears the name index. A persistent library needs ownership, versioning
and validation of referenced components. The two built-in apps fit this
fixed guest surface. Hosted Dimension exposes typed nodes from its own
catalogue. The guest does not yet import arbitrary packaged views.

## Verification

From the paired Anomalous checkout run `./djinn run -- uniscreen-palette-smoke`
for name boundaries, matching, duplicate protection and shortcut parsing.
Run `./djinn run -- uniscreen-smoke` to exercise disclosure, placement,
cancellation, desk switching, two custom views and undo. Compare the queued
path with `./djinn run -- uniscreen-queue-reference`. Fold Desks and select
Wiring. Return to the desktop and check that the cards are unchanged.
