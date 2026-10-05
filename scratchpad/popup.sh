#!/bin/sh
set -eu
SCRIPT_DIR="$(realpath "$(dirname -- "$0")")"; readonly SCRIPT_DIR;
print() { printf "%b%b" "${1-""}" "${2-"\\n"}"; }
stderr() { print "$@" >&2; }
reportError() { stderr "$2"; return "$1"; }
verbosePrint() { { test -n "${VERBOSE_MODE+x}" && stderr "$@"; } || true; }

commandv() { command -v "$1" || reportError "$?" "Executable '$1' not found"; }

# _TMUX_SOC="$(printenv TMUX | cut -d ',' -f 1)"

"$TMUX_BIN" display-popup -E -e IN_CUSTOM_SHELL=scratch-pad -b rounded -w "90%" -h "90%" -d "#{pane_current_path}" -T "Scratchpad" "$@" || true
