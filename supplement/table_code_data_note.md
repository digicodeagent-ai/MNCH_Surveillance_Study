# Table-to-Code and Data Note

The public release is bounded by the selected frozen step outputs and the compact round2 validation summaries included in `derived-data/`.

| Table | Output CSV | Builder script | Key inputs |
| --- | --- | --- | --- |
| S01 | `tables/S01_stage_progression_summary.csv` | `r/11_build_supplement_tables.R` | `step2_promotion_decisions.csv; step7_candidate_catalog.csv; updated_endpoint_hierarchy_table.csv` |
| S02 | `tables/S02_2024_data_source_validation.csv` | `r/11_build_supplement_tables.R` | `validation_2024_summary.csv` |
| S03 | `tables/S03_final_reporting_hierarchy.csv` | `r/11_build_supplement_tables.R` | `step7_candidate_catalog.csv; updated_endpoint_hierarchy_table.csv; round2_classification_map.csv` |
| S04 | `tables/S04_maternal_and_stillbirth_transparency.csv` | `r/11_build_supplement_tables.R` | `step7_all_candidate_surface.csv; step7_candidate_catalog.csv; outcome_publication_map.csv` |
| S05 | `tables/S05_additional_screened_not_retained.csv` | `r/11_build_supplement_tables.R` | `step7_all_candidate_surface.csv; outcome_publication_map.csv` |
| S06 | `tables/S06_retained_national_outcomes.csv` | `r/11_build_supplement_tables.R` | `headline_burden_estimates.csv; supplementary_burden_estimates.csv; updated_endpoint_hierarchy_table.csv` |
| S07 | `tables/S07_macroregional_principal_outcomes.csv` | `r/11_build_supplement_tables.R` | `headline_burden_estimates.csv; supplementary_burden_estimates.csv; updated_endpoint_hierarchy_table.csv` |
| S08 | `tables/S08_round2_validation_summary.csv` | `r/11_build_supplement_tables.R` | `updated_endpoint_hierarchy_table.csv; dlnm_lag_response_summary_table.csv; fe_proxy_vs_case_crossover_comparison_table.csv; round2_classification_map.csv` |
