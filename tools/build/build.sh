#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
if [[ -x .byond-516.1686/bin/DreamMaker ]]; then
  export PATH="$PWD/.byond-516.1686/bin:$PATH"
fi
export DM_EXE="${DM_EXE:-$(command -v DreamMaker || true)}"
[[ -x "$DM_EXE" ]] || { echo "Set DM_EXE to the absolute path of DreamMaker" >&2; exit 1; }
export LD_LIBRARY_PATH="$(dirname "$(realpath "$DM_EXE")")${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
ulimit -s 65536
exec tools/bootstrap/javascript.sh tools/build/build.ts "$@"
