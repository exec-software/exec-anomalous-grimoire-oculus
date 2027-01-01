# ADR 0015 — Present atom controls and guide their use

Accepted 2027-01-01 for the Ny Uniscreen guest.

## Context

Cards share layout machinery. The same rectangle makes a poor hit target
for a circular instrument, a panel with cut corners or a search field.
A tutorial also needs to follow whatever the user actually sees. A fixed
coordinate or a scripted click could operate on a different card.

## Decision

Keep the layout slot, coverage, header and active controls separate.
Geometry has a rectangular frame. Pointer clips both paint and input.
Session uses the inscribed circle and a grip within the rim. Keyboard's
header filters the live command bindings. Resolve visible controls ahead
of move and resize. Finish a transition before taking pointer capture.

Every built-in occurs at most once per desk. Use desk and kind for its
session settings, so swapping regions or changing a split does not swap
options. Geometry and Pointer replace their card face. Keyboard and
Session use the Uniscreen. The latter can select input events, command
occupancy or layer occupancy. Workspace v13 and linked Radeon v18 report
completed scene counts. Bounds-check the pair and leave missing readings
unavailable. Only ask for those counts when the local data switch permits
it. No meter starts a timer or reads host machine counters.

Keep one active system inlay. Repeating its launch preserves the page and
row. An unclaimed Alt variant of an unmodified system shortcut may park a
primary and open one alternate. Return by closing it. Never restore an
armed edit, confirmation, pointer capture or grant. The guest has one
active context, so switching to another app ends the alternate.

Tutor owns four known tasks. Search its titles, descriptions and aliases.
Resolve a tip against this frame's rendered controls, desk and selected
instrument or workbench. Stop on detour or a lost target. Change steps
only in response to relevant UI state or a successful action. A conflicting
shortcut, blocked write or unavailable target cannot complete a task.
Navigation to a guide cannot grant permission. A guide may show a form.
The user supplies its contents and commits it.

## Tradeoffs

The flat, bounded Ny model fits the freestanding guest without a dynamic
loader or a new input channel. The four local guides are compiled into
this build. The model assumes unique built-in kinds per desk. A future
general host must bind settings to a live instance and revision, validate
guide IDs against its installed library and expire stale targets. A guide
database, authenticated agent transport and general file creation are
outside this implementation.

## Verification

Run the card and palette strict VM smokes. Check circle edges, cuts,
minimum grip geometry, invalid count pairs, independent meter choices,
shortcut edits and guide search including an unavailable file task.
Run the matching Anomalous Uniscreen smoke and exercise F1 through F5,
Alt+S, Ctrl+comma and the shield. Revoke readings and block named edits.
Confirm the meter stops displaying counts and a refused edit never reaches
Workspace. Repeat on the queued and direct presenters.
