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
        # Each build must supply both programs. Keep the legacy location
        # as the diagnostic path if no usable pair exists.
        for tools in "$runtime/.execute/djinn-void/cmake/bin" \
                "$runtime/build/cmake/bin" "$runtime/build/bin"; do
            if [ -f "$tools/nilcompiler" ] && [ -x "$tools/nilcompiler" ] &&
                    [ -f "$tools/nilinterpreter" ] && [ -x "$tools/nilinterpreter" ]; then
                break
            fi
        done
        NIL_STDLIB_PATH=$runtime/nilstd/src
    fi
    export NIL_STDLIB_PATH
}
