# 0016. Focus hosted system inlays and request a second view with Alt

Accepted 2027-01-01

## Context

A UNIBAR click used to dismiss the current system app. Opening it through
a command could also erase a Terminal draft, the inspected atom or a
shortcut search. All entry points need the same focus rule on the single
hosted Uniscreen.

## Decision

Activity owns Shapes. Settings owns its categories and scoped search.
Terminal owns its input and last reply. Each application has one primary
inlay per live desk session. Opening an app again focuses its active view.
An explicit subpage link navigates within that view.

Hold Alt through a click on an app, press Alt with its current unmodified
launch key, or use Alt+Enter on a launch result in the palette or a
keyboard tooltip. A parked app advertises the override in its tooltip.
The first launch creates the primary. A later request with Alt opens
one fresh alternate, marked `/  2`. Escape or Close restores the primary.
The alternate is temporary and leaves when the user switches apps.
Additional requests cannot stack alternates. An exact shortcut assignment
takes priority, including a command that is currently unavailable.

Keep only local draft text, the inspected atom ID, the selected category
and search state. Rebuild the command list from the current catalogue.
Desk changes, package replacement and host cancellation retire parked
drafts. No inlay can restore a grant, a cleanup intent, a pressed control
or an armed shortcut capture. Access and Storage remain single. A request
for an alternate cannot grant access, confirm a reset, run a palette
action or accept a saved connection. An explicit visit to Access or
Storage from the alternate returns to the primary first.

## Tradeoffs

Three draft slots and one visible alternate bound the state and preserve
the existing scene, input routing and authority checks. The alternate
has no independent process, settings store or lifetime across launches.
A host compositor can reserve Alt-click. The launch key and palette offer
keyboard paths to the same behavior.

## Verification

From the parent Anomalous tree with this Oculus revision mounted, run
`./djinn run -- oculus-commands-smoke` and `./djinn run -- oculus-desks-smoke`.
Compare the native and strict-bounds VM results. Check the inlay titles, both pointer edges,
ordinary refocus, exact shortcut conflicts, consent, cleanup, and
restoration of each primary. Run `./djinn run -- oculus-inspection-smoke`
for the shared Activity and Terminal inspection path.

In `./djinn run -- oculus-uniscreen`, type `cards` in Terminal, click the
Terminal icon again and verify the draft survives. Alt-click the icon,
type a different command and press Escape. Check that only the original
draft returns and that Enter reports the current card count.
