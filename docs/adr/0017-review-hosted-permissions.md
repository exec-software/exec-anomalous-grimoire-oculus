# 0017. Open hosted Permissions from the UNIBAR

Accepted 2027-01-01

## Context

The hosted desk had a Monitor consent sheet and an Access category with two
links. A person needed a common starting point for agent decisions, workflow
connections, data shapes and settings. Opening that overview must never
authorize an operation or grant an agent permission.

## Decision

Place a shield in the UNIBAR next to Activity. The shield, Settings rail
and Permissions palette result open the same Settings inlay. Retain the
`category.access` command ID for custom shortcuts and stored profiles.
The shield uses that command's current shortcut. The separate `access`
command keeps its default **P** binding for Monitor review. Alt cannot
duplicate either review surface.

Read the active desk's retained decision ledgers for the Agents count.
Count agent requests regardless of outcome. Activity shows the same count
beside the desk summary. Workflows reports current connections and parked
plans and opens Wiring. Data reports the card count and opens Shapes.
Settings opens the shortcut browser without starting capture. Each row
uses the same rectangle for its glyph, label, value and pointer target.

Monitor shows Unavailable when the package is absent, Off when installed
without a grant, and This session while the checked metrics capability is
granted. Open the existing consent sheet above the hub. A decision or
cancellation returns to the same inlay. Only the existing person-initiated
consent path can change the grant. Revocation goes through the existing
feed clearing and connection parking path.

## Tradeoffs

The first four rows provide inspection and navigation. The hosted model
currently exposes a grant editor only for Monitor. The desk and wiring
ledgers are bounded. Their agent counts describe recent decisions and
cannot establish current authority or a complete audit history. No
permission records or extra shortcut bindings are created by this view.

## Verification

From Anomalous with this Oculus revision mounted, run
`./djinn run -- oculus-commands-smoke`, `./djinn run -- oculus-desks-smoke`
and `./djinn run -- oculus-wiring-smoke`. Compare native and strict-bounds
VM results. Exercise the shield and palette, all four destinations,
the absent package, default refusal, grant, revoke and remapped prompt.
Check the shield and folded drawer at the narrowest rail width and confirm
the five hub rows stay inside the display.
