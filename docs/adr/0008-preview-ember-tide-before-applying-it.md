# ADR 0008 — Preview Ember tide before applying it

Accepted 2026-12-30 for the booted Uniscreen.

## Context

The [first shader](0007-select-a-built-in-canvas-shader.md) draws behind
the desk and a dimmed Canvas inlay. Picking a colour or stopping on a
particular frame needs a clear view of the actual effect. A preview
must leave a user's current source, motion preference and layout intact
if they decide to cancel.

## Decision

Expose **Tune Ember tide** from Canvas, Appearance and the command
palette. Keep its command at 63, after the shortcut slots. Score it in
its own rank and append it to that rank to avoid using the sign bit of
a result mask. The existing shader command still selects Ember tide
immediately.

Copy palette, phase and motion into a draft. Paint the full shader and
preview controls on the same root surface. The preview UNIBAR owns
Apply and Cancel. No desk controls or underlying cards receive hits.
A captured scrubber follows the pointer through release, even outside
the track. Each horizontal pixel selects one of 512 frames. Keyboard
steps wrap, dragging clamps and either operation pauses the draft.

Apply selects Ember tide, the displayed palette and phase, and the
draft's motion state. Cancel restores the originating settings page
and its selection when applicable. No preview frame advances the saved
phase. All preferences remain local to this desktop session.

Copper uses the original private call. Lagoon and Iris supply a bounded
palette index to the matching workspace and Vesper implementations.
The Ny controller retains ownership of time and gesture state.

## Consequences

Preview uses the real renderer with a single opaque base command.
Both themes and CPU replay need the same palette definitions. Playback
costs a full presentation per tick. Paused previews block on input.

## Verification

Run the strict palette smoke for search ranking, palette names, phase
wrapping and all 512 scrubber positions. In the assembled OS run
`uniscreen-smoke`, `uniscreen-queue-reference` and `uniscreen-queue-smoke`.
Exercise both entry paths, apply and cancel, the drag endpoints,
the two themes and CPU recovery after withdrawing the renderer.
