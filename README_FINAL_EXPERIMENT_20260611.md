# HGNN-IRL Final Experiment Package 20260611

This is the cleaned final package for the multiregion pedestrian HGNN-IRL experiments.

## Final Method Setting

- Main method: `Progress-HGNN-IRL`
- Base proposed model: `HGNN-IRL`
- Final `choice-ranking-weight`: `0.35`
- Mobility window: `4-6`
- Mobility dropout: `0.20`
- Main seeds: `2026,2027,2028,2029,2030`
- Full training default: `epochs=120`, `pretrain_epochs=30`, `patience=12`

## Package Contents

```text
data/
  hgnn_irl_functional_dataset_multiregion_clean_noloop_20260607.zip
  hgnn_irl_multiregion_fixed_od_datasets_20260609.zip

dependencies/
  functional_hgnn_irl_hygmap_inspired_scripts_202606071035.zip

scripts/
  run_multiregion_sota_experiment_20260608.py
  run_fixed_od_rerank_experiment_20260609.py
  run_full_evidence_experiment_20260610.sh
  run_choice_weight_sensitivity_20260610.sh
  run_method_module_ablation_20260608.sh
  analyze_significance_and_stability_20260610.py
  aggregate_choice_weight_sensitivity_20260610.py
  render_multiregion_reward_visualizations_20260610.py
  other robustness helper scripts

run_final_full_evidence_20260611.sh
run_final_choice_weight_sensitivity_20260611.sh
run_final_reward_visualizations_20260611.sh
```

## Server Setup

Upload this whole folder to the SSH server, for example:

```bash
cd ~/project
unzip hgnn_irl_final_experiment_20260611.zip
cd hgnn_irl_final_experiment_20260611
```

Activate the environment:

```bash
source ~/miniconda3/bin/activate
conda activate hgnn
```

## Run Full Formal Experiment

Use GPU physical card 2:

```bash
CUDA_DEVICE=2 nohup bash run_final_full_evidence_20260611.sh \
  > run_final_full_evidence_20260611.launch.log 2>&1 &
```

Check progress:

```bash
tail -f run_final_full_evidence_20260611.launch.log
tail -f run_full_evidence_main_20260610.log
```

Done marker:

```text
[done] full evidence experiment finished.
```

Main outputs:

```text
outputs_multiregion_sota_full_evidence_20260610/
outputs_fixed_od_rerank_full_evidence_20260610/
outputs_hgnn_irl_significance_20260610/
outputs_multiregion_sota_module_ablation_*/
```

Key CSV files:

```text
outputs_multiregion_sota_full_evidence_20260610/all_seed_model_metrics_mean_std.csv
outputs_multiregion_sota_full_evidence_20260610/all_seed_path_metrics_mean_std.csv
outputs_multiregion_sota_full_evidence_20260610/all_seed_transition_score_contrast_mean_std.csv
outputs_multiregion_sota_full_evidence_20260610/all_seed_reward_lift_mean_std.csv
outputs_fixed_od_rerank_full_evidence_20260610/fixed_od_rerank_mean_std_by_model_split.csv
outputs_hgnn_irl_significance_20260610/paired_significance_tests.csv
```

## Run Choice-Weight Sensitivity

This checks `choice-ranking-weight = 0.00, 0.15, 0.35, 0.60, 0.90`.

```bash
CUDA_DEVICE=2 nohup bash run_final_choice_weight_sensitivity_20260611.sh \
  > run_final_choice_weight_sensitivity_20260611.launch.log 2>&1 &
```

Done marker:

```text
[done] choice-ranking-weight sensitivity finished.
```

Key output:

```text
outputs_choice_weight_sensitivity_summary_20260610/choice_weight_sensitivity_summary.csv
```

Final interpretation from the previous run: keep `choice-ranking-weight=0.35`.

## Render Reward Visualizations

Run this after the full experiment finishes:

```bash
bash run_final_reward_visualizations_20260611.sh
```

Outputs:

```text
reward_visualizations_20260611/progress_hgnn_reward_heatmap_all_regions.png
reward_visualizations_20260611/progress_hgnn_reward_heatmap_region_r001.png
reward_visualizations_20260611/progress_hgnn_reward_heatmap_region_r033.png
reward_visualizations_20260611/progress_hgnn_reward_heatmap_region_r044.png
reward_visualizations_20260611/progress_hgnn_high_reward_with_expert_trajectories.png
reward_visualizations_20260611/model_reward_heatmap_comparison.png
reward_visualizations_20260611/progress_hgnn_reward_lift_by_factor.png
reward_visualizations_20260611/progress_hgnn_top_reward_spatial_profile.png
```

## Recommended Paper Interpretation

Do not claim that `Progress-HGNN-IRL` is best on every metric.

Recommended conclusion:

```text
BC-GraphTransformer is strongest for local behavior cloning and short-horizon imitation.
GAIL-HGNN is strong for fixed-OD path imitation.
Progress-HGNN-IRL is the main proposed interpretable reward-learning model.
HGNN-series reward is useful for spatial preference explanation and fixed-OD reward reranking.
```

Core evidence chain:

```text
local choice prediction
+ transition-level reward contrast
+ reward-lift spatial preference explanation
+ fixed-OD reward reranking
+ module ablation
+ seed stability and significance testing
+ reward visualization
```

