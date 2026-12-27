# Oculus source package

The independently versioned source package starts at `v1-rc.1`. Keep
[version](../version) and the [project manifest](../djinn.anomalous-grimoire-oculus.nildata)
in sync. The exact Anomalous gitlink determines which commit a system
build uses. See the [Anomalous repository](https://github.com/exec-software/exec-anomalous)
for the integration history. To adopt or roll back this component, review
the source commit and the corresponding parent pin together.

This unit owns the Matrix composition model, standalone programs and Ny
host adapters. The kernel, guest desktop and operating-system proofs remain
in Anomalous. The desktop controller and display providers have separate
release cycles. Qualification needs all 16 standalone programs plus the
host checks for each supported controller and display combination. The
Linux preview does not establish a bootable Lambda guest.

## Package this checkout

Use the [Execute Starter Kit](https://github.com/exec-software/exec) with the `project-unit` driver.
Set `KIT` to that separate starter checkout. On x86-64 Linux, run the
following from this component’s root.

```sh
"$KIT/.execute/djinn.an" check --project "$PWD"
"$KIT/.execute/djinn.an" package --project "$PWD"
```

The package contains source, documentation and the license. Put matching
NIL tools on `PATH` before building the standalone example.

```sh
"$KIT/.execute/djinn.an" build --project "$PWD"
"$KIT/.execute/djinn.an" test --project "$PWD"
```

The build emits `oculus-hello.nil`. The test runs that file with the interpreter. Use the parent for the full composition suite.

## Source history

The [source notice](../notice.md) identifies the original public revision.
The [Anomalous source model](https://github.com/exec-software/exec-anomalous/blob/main/docs/adr/0172-adopt-the-gigarepo-layout-and-the-grimoire-term.md)
separates component qualification from
the operating system’s release. A release candidate remains a preview until
the unit’s checks and independent review are complete.
