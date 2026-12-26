#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname -- "$0")"
export PYTHONNOUSERSITE=1 PYTHONUTF8=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1
export PIP_DISABLE_PIP_VERSION_CHECK=1
py="${PYTHON:-python3}"
device="${STNP_DEVICE:-auto}"
if [[ "$device" == auto ]]; then
  if command -v nvidia-smi >/dev/null && nvidia-smi -L 2>/dev/null | grep -q 'GPU '; then device=cuda; else device=cpu; fi
fi
case "$device" in cpu|cuda) ;; *) echo 'STNP_DEVICE=cpu або cuda'; exit 2;; esac
if [[ -n "${STNP_PREVIOUS:-}" ]]; then
  old=$(realpath "$STNP_PREVIOUS")
  py="$old/.venv/bin/python"
  export STNP_MODEL="$old/model"
  if [[ ! -x "$py" || ! -s "$STNP_MODEL/model.bin" ]] || ! cmp -s requirements.txt "$old/.venv/installed.txt"; then
    echo "Перевірте шлях до попередньої версії або запустіть без STNP_PREVIOUS."
    exit 2
  fi
else
if [[ ! -x .venv/bin/python ]]; then
  "$py" -c 'import sys;sys.exit(0 if (3,10)<=sys.version_info[:2]<=(3,14) else "Потрібен Python 3.10–3.14")'
  "$py" -m venv .venv
fi
py=.venv/bin/python
if ! cmp -s requirements.txt .venv/installed.txt; then
  "$py" -m pip install --only-binary=:all: --no-cache-dir -r requirements.txt
  cp requirements.txt .venv/installed.txt
fi
fi
if [[ "$device" == cuda ]]; then
  if [[ -z "${STNP_PREVIOUS:-}" && ! -e .venv/cuda12-ready ]]; then
    "$py" -m pip install --only-binary=:all: --no-cache-dir nvidia-cublas-cu12==12.4.5.8 nvidia-cuda-runtime-cu12==12.4.127
    touch .venv/cuda12-ready
  fi
  nv=$("$py" -c 'import sysconfig; print(sysconfig.get_path("purelib")+"/nvidia")')
  export LD_LIBRARY_PATH="$nv/cublas/lib:$nv/cuda_runtime/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
fi
exec "$py" app.py --device "$device" "$@"
