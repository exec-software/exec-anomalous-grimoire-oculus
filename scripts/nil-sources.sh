#!/bin/sh
# The host scripts run in the Oculus directory inside Anomalous.
# Keep an explicitly selected checkout, even if it needs to be built.
exec_anomalous_oculus_nil_sibling() {
    if [ ! -e "../../exec-nilf$1" ] && [ ! -L "../../exec-nilf$1" ] &&
            [ -d "../../exec-nil-framework${2:-$1}" ]; then
        printf '%s\n' "../../exec-nil-framework${2:-$1}"
    else
        printf '%s\n' "../../exec-nilf$1"
    fi
}

exec_anomalous_oculus_nil_tools() {
    if [ -z "${NIL_ROOT:-}" ] && [ -n "${NIL_SDK:-}" ]; then
        tools=$NIL_SDK
        NIL_STDLIB_PATH=$NIL_SDK/nilstd
    else
        runtime=${NIL_ROOT:-$(exec_anomalous_oculus_nil_sibling '' -display-runtime)}
        tools=$runtime/build/bin
        if [ -x "$runtime/build/cmake/bin/nilcompiler" ] &&
                [ -x "$runtime/build/cmake/bin/nilinterpreter" ]; then
            tools=$runtime/build/cmake/bin
        fi
        NIL_STDLIB_PATH=$runtime/nilstd/src
    fi
    export NIL_STDLIB_PATH
}
