# MNCH Surveillance Study

This repository is the public R-first reproducibility package for the Brazil 2020-2024 maternal, newborn, and child heat-health surveillance study prepared for *The Lancet Regional Health - Americas*.

It exposes the study architecture, the documented `raw -> bronze -> silver -> gold` lineage, the official `step0-step7` analytical flow, and the selected frozen CSV outputs required to rebuild the paper's main and supplementary tables.

## What this repository is

- a public-facing explanation of the study architecture and official execution boundary;
- a lightweight reproducibility package for publication tables;
- a documentation layer for how source domains feed `bronze`, `silver`, `gold`, shared marts, and `step0-step7`;
- a curated freeze of final-stage CSVs sufficient to regenerate the publication tables and release manifests.

## What this repository is not

- not a raw-data repository;
- not a mirror of the private analytical workspace;
- not a shipment of `bronze`, `silver`, or `gold` datasets;
- not a release of the full internal `artifacts/` tree;
- not a vehicle for Track A or Track B legacy code;
- not a public payload for `step8` or `step9` editorial surfaces;
- not a repository for manuscript or supplement `.docx` files.

## Study architecture

The public execution boundary is:

1. source systems and climate inputs;
2. documented promotion from `raw` to `bronze`, `silver`, and `gold`;
3. shared marts used by the official analytical flow;
4. the official analytical sequence `step0` through `step7`;
5. the selected frozen outputs and round2 validation summaries needed to rebuild publication tables.

The public release does not attempt to rerun private extraction pipelines from source systems. Instead, it documents the expected execution tracks and rebuilds publication tables from a curated freeze.

## Data lineage from raw to gold

The repository documents six source domains:

- climate;
- SINASC live births;
- SIM mortality;
- SIH-SUS admissions;
- stillbirth;
- population denominators.

For each domain, the repository records:

- the raw source family;
- the public bronze promotion track;
- the public silver harmonisation track;
- the gold targets fed by that domain;
- the critical validation rule that governs promotion quality.

See:

- `config/source_to_gold_map.csv`
- `docs/raw_to_bronze.md`
- `docs/bronze_to_silver.md`
- `docs/silver_to_gold.md`
- `docs/shared_marts.md`

## Official analytical steps

The official analytical flow is `steps-only`.

- `step0`: freeze and archive preparation
- `step1`: descriptive atlas
- `step2`: baseline comparative modelling
- `step3`: exposure-family and threshold discovery
- `step4`: lag and delivery-window refinement
- `step5`: heterogeneity and directional-reversal synthesis
- `step6`: burden translation and publication gate
- `step7`: escalation and reportable surface

Track A and Track B are explicitly excluded from this public release.

See:

- `config/step_registry.csv`
- `docs/official_steps.md`

## Selected frozen outputs included here

The public freeze is limited to the files needed to rebuild the paper tables:

- `derived-data/step7_freeze/step2/step2_promotion_decisions.csv`
- `derived-data/step7_freeze/step3/step3_signal_matrix.csv`
- `derived-data/step7_freeze/step3/step3_family_threshold_comparison.csv`
- `derived-data/step7_freeze/step4/step4_promotion_decisions.csv`
- `derived-data/step7_freeze/step4/step4_lag_comparison.csv`
- `derived-data/step7_freeze/step5/step5_scorecard.csv`
- `derived-data/step7_freeze/step5/step5_directional_reversal_summary.csv`
- `derived-data/step7_freeze/step6/step6_group_headlines.csv`
- `derived-data/step7_freeze/step6/headline_burden_estimates.csv`
- `derived-data/step7_freeze/step6/supplementary_burden_estimates.csv`
- `derived-data/step7_freeze/step6/step6_exclusions.csv`
- `derived-data/step7_freeze/step6/state_burden_publication_gate.csv`
- `derived-data/step7_freeze/step7/step7_candidate_catalog.csv`
- `derived-data/step7_freeze/step7/step7_headline_group_surface.csv`
- `derived-data/step7_freeze/step7/step7_all_candidate_surface.csv`
- `derived-data/step7_freeze/step7/step7_event_level_results.csv`
- `derived-data/step7_freeze/step7/step7_temporal_controls_appendix.csv`
- `derived-data/round2_validation/phase2_dlnm/dlnm_lag_response_summary_table.csv`
- `derived-data/round2_validation/phase3_case_crossover/fe_proxy_vs_case_crossover_comparison_table.csv`
- `derived-data/round2_validation/phase4_resynthesis/updated_endpoint_hierarchy_table.csv`
- `derived-data/round2_validation/phase4_resynthesis/updated_principal_supportive_provisional_matrix.csv`

## R reproducibility workflow

Run from the repository root:

```bash
Rscript r/run_all_public_release.R
```

This public build will:

1. inventory the selected freeze;
2. write public lineage and step manifests;
3. rebuild the paper's main tables and supplementary tables;
4. generate markdown previews for all tables;
5. write provenance, crosswalk, and release metadata;
6. write lightweight environment records.

## Generated tables

The build writes:

- `tables/main_table_1_principal_outcomes.csv`
- `tables/main_table_2_supportive_and_provisional_outcomes.csv`
- `tables/main_table_3_macroregional_principal_outcomes.csv`
- `tables/main_box_1_minimum_surveillance_uses.csv`
- `tables/S01_stage_progression_summary.csv`
- `tables/S02_2024_data_source_validation.csv`
- `tables/S03_final_reporting_hierarchy.csv`
- `tables/S04_maternal_and_stillbirth_transparency.csv`
- `tables/S05_additional_screened_not_retained.csv`
- `tables/S06_retained_national_outcomes.csv`
- `tables/S07_macroregional_principal_outcomes.csv`
- `tables/S08_round2_validation_summary.csv`

Matching markdown previews are generated alongside each CSV.

## Repository structure

- `config/`: public registry and mapping files used by the R scripts
- `derived-data/`: selected frozen CSV inputs only
- `docs/`: plain-English lineage and step descriptions
- `env/`: session information and package manifest
- `manifests/`: freeze inventory, provenance, crosswalk, and release metadata
- `paper/`: lightweight publication metadata only
- `r/`: public R scripts
- `supplement/`: lightweight supplement-facing notes only
- `tables/`: generated main and supplementary tables

## Citation and reuse

Please cite this repository using `CITATION.cff` and the GitHub release tag associated with the paper submission package.

## Limitations of the public release

- Raw source data are not distributed here.
- Promoted `bronze`, `silver`, and `gold` datasets are not distributed here.
- The public release rebuilds tables from a curated freeze; it does not rerun the complete private production pipeline.
- The publication boundary is transparency plus table reproducibility, not full raw-data re-execution.
