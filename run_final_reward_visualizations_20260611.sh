#!/usr/bin/env bash
set -euo pipefail

# Render reward visualization figures from a completed full-evidence run.

SCRIPT_DIR="./scripts"
DATA_ZIP="./data/hgnn_irl_functional_dataset_multiregion_clean_noloop_20260607.zip"
DATA_DIR="./hgnn_irl_functional_dataset_multiregion_clean_noloop_20260607/combined"
EXPERIMENT_DIR="${EXPERIMENT_DIR:-./outputs_multiregion_sota_full_evidence_20260610}"
OUTPUT_DIR="${OUTPUT_DIR:-./reward_visualizations_20260611}"

if [ ! -d "./hgnn_irl_functional_dataset_multiregion_clean_noloop_20260607" ]; then
  echo "[setup] unzip multiregion clean dataset"
  unzip -q -o "${DATA_ZIP}"
fi

if [ ! -d "${EXPERIMENT_DIR}" ]; then
  echo "[error] missing experiment dir: ${EXPERIMENT_DIR}" >&2
  echo "        Run run_final_full_evidence_20260611.sh first, or set EXPERIMENT_DIR=..." >&2
  exit 2
fi

python "${SCRIPT_DIR}/render_multiregion_reward_visualizations_20260610.py" \
  --data-dir "${DATA_DIR}" \
  --experiment-dir "${EXPERIMENT_DIR}" \
  --output-dir "${OUTPUT_DIR}" \
  --progress-column reward_progress_0.50 \
  --seeds 2026,2027,2028,2029,2030

