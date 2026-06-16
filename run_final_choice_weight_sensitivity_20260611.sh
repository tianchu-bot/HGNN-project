#!/usr/bin/env bash
set -euo pipefail

# Clean final launcher for the choice-ranking-weight sensitivity experiment.

CUDA_DEVICE="${CUDA_DEVICE:-2}"
SCRIPT_DIR="./scripts"
DATA_ZIP="./data/hgnn_irl_functional_dataset_multiregion_clean_noloop_20260607.zip"
BASE_ZIP="./dependencies/functional_hgnn_irl_hygmap_inspired_scripts_202606071035.zip"

DATA_DIR="./hgnn_irl_functional_dataset_multiregion_clean_noloop_20260607/combined"
BASE_DIR="./functional_hgnn_irl_hygmap_inspired_scripts_202606071035"

if [ ! -d "${BASE_DIR}" ]; then
  echo "[setup] unzip base runner"
  unzip -q -o "${BASE_ZIP}"
fi

if [ ! -d "./hgnn_irl_functional_dataset_multiregion_clean_noloop_20260607" ]; then
  echo "[setup] unzip multiregion clean dataset"
  unzip -q -o "${DATA_ZIP}"
fi

if [ ! -f "${DATA_DIR}/road_nodes.csv" ]; then
  echo "[error] missing combined dataset at ${DATA_DIR}" >&2
  exit 2
fi

echo "[run] choice-ranking-weight sensitivity, CUDA_DEVICE=${CUDA_DEVICE}"
SCRIPT_DIR="${SCRIPT_DIR}" \
DATA_DIR="${DATA_DIR}" \
CUDA_DEVICE="${CUDA_DEVICE}" \
bash "${SCRIPT_DIR}/run_choice_weight_sensitivity_20260610.sh"

