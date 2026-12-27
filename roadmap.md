# Oculus roadmap

The standalone suites cover composition, hit testing, input, appearance,
sessions and lattice operations. See the [host guide](readme.md#choose-a-host-target)
for the host-specific acceptance checks and [Matrix notes](docs/matrix-compatibility.md)
for earlier language constraints.

The next qualification steps are to record the compatible controller and
provider revisions, exercise desktop launch and teardown on a fresh profile,
and verify input and layout round trips through both interpreted and native
routes. Guest presentation requires an application profile, a display provider
and its own boot evidence. The Rust guest desktop remains separate.
