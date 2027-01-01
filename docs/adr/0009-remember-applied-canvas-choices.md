# 0009. Remember applied Canvas choices

Accepted 2026-12-31

## Context

A fresh Uniscreen service always selected Particle field. Rendered frames
cannot distinguish an applied choice from a preview, a drag or an animation
tick. Saving every frame would preserve discarded edits.

## Decision

Oculus reads private display word 11 once before drawing either desk. The
high half of the 32-bit profile is `0x4341`. The low half carries light
theme (bit 15), motion (14), source (13–12, Plain, Particle field and
Ember tide in order), palette (11–10, Copper, Lagoon and Iris), phase
(9–1) and a zero reserved bit. An invalid selector, tag or reserved bit
leaves the entire factory setup in place. Action numbers are independent
of the two selectors.

Stage that word through `exec_anomalous_vessel_workspace_canvas_profile`
when a command changes the theme, source or motion, or the user applies
Tune. The private vessel bridge pairs it with the next presentation.
Both desks read one applied state. A draft is private until Apply.
The supervisor retains the last verified word across a service relaunch.
An optional QEMU profile can seed another boot.

## Consequences

Playback resumes from the explicitly chosen phase. Normal ticks do not
write anything. This is a single development desktop preference with no
path or storage access in Ny. Other desk state and settings still start
fresh. The guest needs the matching vessel import and hosted test adapter.

## Verification

Run the strict VM palette smoke with the model and literal adapter. It
checks all three source mappings, the largest legal profile, and invalid
fields. In a paired image apply Iris at End, quit, run `desktop` and
compare the backdrop. Preview another palette and cancel. Close normally
and reopen with the same launcher profile. The first frame should still
show Iris at the selected phase.
