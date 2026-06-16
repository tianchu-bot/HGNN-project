#!/usr/bin/env bash
set -euo pipefail

# Clean final full-evidence experiment launcher.
# Run from the package root after uploading this folder to the SSH server.

CUDA_DEVICE="${CUDA_DEVICE:-2}"
SCRIPT_DIR="./scripts"
DATA_ZIP="./data/hgnn_irl_functional_dataset_multiregion_clean_noloop_20260607.zip"
OD_ZIP="./data/hgnn_irl_multiregion_fixed_od_datasets_20260609.zip"
BASE_ZIP="./dependencies/functional_hgnn_irl_hygmap_inspired_scripts_202606071035.zip"

DATA_DIR="./hgnn_irl_functional_dataset_multiregion_clean_noloop_20260607/combined"
OD_ROOT="./hgnn_irl_multiregion_fixed_od_datasets_20260609"
BASE_DIR="./functional_hgnn_irl_hygmap_inspired_scripts_202606071035"

if [ ! -d "${BASE_DIR}" ]; then
  echo "[setup] unzip base runner"
  unzip -q -o "${BASE_ZIP}"
fi

if [ ! -d "./hgnn_irl_functional_dataset_multiregion_clean_noloop_20260607" ]; then
  echo "[setup] unzip multiregion clean dataset"
  unzip -q -o "${DATA_ZIP}"
fi

if [ ! -d "${OD_ROOT}" ]; then
  echo "[setup] unzip fixed-OD dataset"
  unzip -q -o "${OD_ZIP}"
fi

if [ ! -f "${DATA_DIR}/road_nodes.csv" ]; then
  echo "[error] missing combined dataset at ${DATA_DIR}" >&2
  exit 2
fi

echo "[run] final full evidence experiment, CUDA_DEVICE=${CUDA_DEVICE}"
SCRIPT_DIR="${SCRIPT_DIR}" \
DATA_DIR="${DATA_DIR}" \
OD_ROOT="${OD_ROOT}" \
CUDA_DEVICE="${CUDA_DEVICE}" \
bash "${SCRIPT_DIR}/run_full_evidence_experiment_20260610.sh"

