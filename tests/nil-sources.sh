#!/bin/sh
# Check both supported layouts in the same relative locations as Uniscreen.
set -eu
. "$(dirname "$0")/../scripts/nil-sources.sh"
scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT
mkdir -p "$scratch/exec-anomalous/oculus"
cd "$scratch/exec-anomalous/oculus"
unset NIL_ROOT NIL_SDK
for suffix in -display -web -webview; do
    current=../../exec-nilf$suffix
    old=../../exec-nil-framework$suffix
    test "$(exec_anomalous_oculus_nil_sibling "$suffix")" = "$current"
    mkdir "$old"
    test "$(exec_anomalous_oculus_nil_sibling "$suffix")" = "$old"
    mkdir "$current"
    test "$(exec_anomalous_oculus_nil_sibling "$suffix")" = "$current"
done
mkdir -p ../../exec-nil-framework-display-runtime/build/bin
exec_anomalous_oculus_nil_tools
test "$tools" = ../../exec-nil-framework-display-runtime/build/bin
mkdir -p ../../exec-nilf/build/bin ../../exec-nilf/build/cmake/bin
root=../../exec-nilf/build
touch "$root/bin/nilcompiler" "$root/cmake/bin/nilcompiler" "$root/cmake/bin/nilinterpreter"
chmod +x "$root/bin/nilcompiler" "$root/cmake/bin/nilcompiler"
exec_anomalous_oculus_nil_tools
test "$tools" = "$root/bin"
chmod +x "$root/cmake/bin/nilinterpreter"
exec_anomalous_oculus_nil_tools
test "$tools" = ../../exec-nilf/build/cmake/bin
test "$NIL_STDLIB_PATH" = ../../exec-nilf/nilstd/src
djinn=../../exec-nilf/.execute/djinn-void/cmake/bin
mkdir -p "$djinn"
touch "$djinn/nilcompiler" "$djinn/nilinterpreter"
chmod +x "$djinn/nilcompiler"
exec_anomalous_oculus_nil_tools
test "$tools" = "$root/cmake/bin"
chmod +x "$djinn/nilinterpreter"
exec_anomalous_oculus_nil_tools
test "$tools" = "$djinn"
NIL_SDK="$scratch/installed host"
exec_anomalous_oculus_nil_tools
test "$tools" = "$NIL_SDK"
test "$NIL_STDLIB_PATH" = "$NIL_SDK/nilstd"
NIL_ROOT="$scratch/explicit source"
exec_anomalous_oculus_nil_tools
test "$tools" = "$NIL_ROOT/build/bin"
test "$NIL_STDLIB_PATH" = "$NIL_ROOT/nilstd/src"
