source(file.path(getwd(), "r", "01_project_registry.R"))

provenance_map <- data.frame(
  local_relative_path = c(
    "derived-data/step7_freeze/step2/step2_promotion_decisions.csv",
    "derived-data/step7_freeze/step3/step3_signal_matrix.csv",
    "derived-data/step7_freeze/step3/step3_family_threshold_comparison.csv",
    "derived-data/step7_freeze/step4/step4_promotion_decisions.csv",
    "derived-data/step7_freeze/step4/step4_lag_comparison.csv",
    "derived-data/step7_freeze/step5/step5_scorecard.csv",
    "derived-data/step7_freeze/step5/step5_directional_reversal_summary.csv",
    "derived-data/step7_freeze/step6/step6_group_headlines.csv",
    "derived-data/step7_freeze/step6/headline_burden_estimates.csv",
    "derived-data/step7_freeze/step6/supplementary_burden_estimates.csv",
    "derived-data/step7_freeze/step6/step6_exclusions.csv",
    "derived-data/step7_freeze/step6/state_burden_publication_gate.csv",
    "derived-data/step7_freeze/step7/step7_candidate_catalog.csv",
    "derived-data/step7_freeze/step7/step7_headline_group_surface.csv",
    "derived-data/step7_freeze/step7/step7_all_candidate_surface.csv",
    "derived-data/step7_freeze/step7/step7_event_level_results.csv",
    "derived-data/step7_freeze/step7/step7_temporal_controls_appendix.csv",
    "derived-data/round2_validation/phase2_dlnm/dlnm_lag_response_summary_table.csv",
    "derived-data/round2_validation/phase3_case_crossover/fe_proxy_vs_case_crossover_comparison_table.csv",
    "derived-data/round2_validation/phase4_resynthesis/updated_endpoint_hierarchy_table.csv",
    "derived-data/round2_validation/phase4_resynthesis/updated_principal_supportive_provisional_matrix.csv"
  ),
  original_workspace_path = c(
    "artifacts/analysis/step2/step2_promotion_decisions.csv",
    "artifacts/analysis/step3/step3_signal_matrix.csv",
    "artifacts/analysis/step3/step3_family_threshold_comparison.csv",
    "artifacts/analysis/step4/step4_promotion_decisions.csv",
    "artifacts/analysis/step4/step4_lag_comparison.csv",
    "artifacts/analysis/step5/step5_scorecard.csv",
    "artifacts/analysis/step5/step5_directional_reversal_summary.csv",
    "artifacts/analysis/step6/step6_group_headlines.csv",
    "artifacts/analysis/step6/headline_burden_estimates.csv",
    "artifacts/analysis/step6/supplementary_burden_estimates.csv",
    "artifacts/analysis/step6/step6_exclusions.csv",
    "artifacts/analysis/step6/state_burden_publication_gate.csv",
    "artifacts/analysis/step7/step7_candidate_catalog.csv",
    "artifacts/analysis/step7/step7_headline_group_surface.csv",
    "artifacts/analysis/step7/step7_all_candidate_surface.csv",
    "artifacts/analysis/step7/step7_event_level_results.csv",
    "artifacts/analysis/step7/step7_temporal_controls_appendix.csv",
    "artifacts/analysis/lrh_americas_round2_validation/phase2_dlnm/dlnm_lag_response_summary_table.csv",
    "artifacts/analysis/lrh_americas_round2_validation/phase3_case_crossover/fe_proxy_vs_case_crossover_comparison_table.csv",
    "artifacts/analysis/lrh_americas_round2_validation/phase4_resynthesis/updated_endpoint_hierarchy_table.csv",
    "artifacts/analysis/lrh_americas_round2_validation/phase4_resynthesis/updated_principal_supportive_provisional_matrix.csv"
  ),
  public_release_role = c(
    "stage progression",
    "stage progression",
    "stage progression",
    "stage progression",
    "stage progression",
    "stage progression",
    "stage progression",
    "headline selection",
    "main and supplement tables",
    "main and supplement tables",
    "supplement transparency",
    "regional publication gate",
    "retained outcome roster",
    "reportable headline surface",
    "reportable all-candidate surface",
    "event-level escalation transparency",
    "temporal-control transparency",
    "round2 acute-design summary",
    "round2 acute-design summary",
    "final hierarchy",
    "final hierarchy matrix"
  ),
  stringsAsFactors = FALSE
)

write_csv(provenance_map, file.path(manifests_dir, "provenance_map.csv"))

table_registry <- data.frame(
  table_id = c("Table1", "Table2", "Table3", "Box1", "S01", "S02", "S03", "S04", "S05", "S06", "S07", "S08"),
  title = c(
    "Principal outcomes after temporal validation and acute-design robustness screening",
    "Supportive and provisional retained outcomes after re-synthesis",
    "Macroregional estimates for the principal outcomes",
    "Minimum surveillance and preparedness uses derived from the final hierarchy",
    "Stage progression summary",
    "2024 data-source validation summary",
    "Final reporting hierarchy after temporal validation and acute-design robustness checks",
    "Maternal and stillbirth findings kept visible but not central",
    "Additional screened-but-not-retained outcomes outside the final reportable surface",
    "Retained national outcomes with final roles",
    "Macroregional estimates for the principal outcomes",
    "Round2 validation and robustness summary for retained outcomes"
  ),
  output_csv = c(
    "tables/main_table_1_principal_outcomes.csv",
    "tables/main_table_2_supportive_and_provisional_outcomes.csv",
    "tables/main_table_3_macroregional_principal_outcomes.csv",
    "tables/main_box_1_minimum_surveillance_uses.csv",
    "tables/S01_stage_progression_summary.csv",
    "tables/S02_2024_data_source_validation.csv",
    "tables/S03_final_reporting_hierarchy.csv",
    "tables/S04_maternal_and_stillbirth_transparency.csv",
    "tables/S05_additional_screened_not_retained.csv",
    "tables/S06_retained_national_outcomes.csv",
    "tables/S07_macroregional_principal_outcomes.csv",
    "tables/S08_round2_validation_summary.csv"
  ),
  preview_md = c(
    "tables/main_table_1_principal_outcomes.md",
    "tables/main_table_2_supportive_and_provisional_outcomes.md",
    "tables/main_table_3_macroregional_principal_outcomes.md",
    "tables/main_box_1_minimum_surveillance_uses.md",
    "tables/S01_stage_progression_summary.md",
    "tables/S02_2024_data_source_validation.md",
    "tables/S03_final_reporting_hierarchy.md",
    "tables/S04_maternal_and_stillbirth_transparency.md",
    "tables/S05_additional_screened_not_retained.md",
    "tables/S06_retained_national_outcomes.md",
    "tables/S07_macroregional_principal_outcomes.md",
    "tables/S08_round2_validation_summary.md"
  ),
  section = c(
    "Main article", "Main article", "Main article", "Main article",
    "Supplement", "Supplement", "Supplement", "Supplement", "Supplement", "Supplement", "Supplement", "Supplement"
  ),
  builder_script = c(
    "r/10_build_main_paper_tables.R",
    "r/10_build_main_paper_tables.R",
    "r/10_build_main_paper_tables.R",
    "r/10_build_main_paper_tables.R",
    "r/11_build_supplement_tables.R",
    "r/11_build_supplement_tables.R",
    "r/11_build_supplement_tables.R",
    "r/11_build_supplement_tables.R",
    "r/11_build_supplement_tables.R",
    "r/11_build_supplement_tables.R",
    "r/11_build_supplement_tables.R",
    "r/11_build_supplement_tables.R"
  ),
  source_inputs = c(
    "headline_burden_estimates.csv; supplementary_burden_estimates.csv; updated_endpoint_hierarchy_table.csv; outcome_publication_map.csv",
    "headline_burden_estimates.csv; supplementary_burden_estimates.csv; updated_endpoint_hierarchy_table.csv; outcome_publication_map.csv; dlnm_lag_response_summary_table.csv; fe_proxy_vs_case_crossover_comparison_table.csv",
    "headline_burden_estimates.csv; supplementary_burden_estimates.csv; updated_endpoint_hierarchy_table.csv",
    "box_illustrative_uses.csv",
    "step2_promotion_decisions.csv; step7_candidate_catalog.csv; updated_endpoint_hierarchy_table.csv",
    "validation_2024_summary.csv",
    "step7_candidate_catalog.csv; updated_endpoint_hierarchy_table.csv; round2_classification_map.csv",
    "step7_all_candidate_surface.csv; step7_candidate_catalog.csv; outcome_publication_map.csv",
    "step7_all_candidate_surface.csv; outcome_publication_map.csv",
    "headline_burden_estimates.csv; supplementary_burden_estimates.csv; updated_endpoint_hierarchy_table.csv",
    "headline_burden_estimates.csv; supplementary_burden_estimates.csv; updated_endpoint_hierarchy_table.csv",
    "updated_endpoint_hierarchy_table.csv; dlnm_lag_response_summary_table.csv; fe_proxy_vs_case_crossover_comparison_table.csv"
  ),
  note = c(
    "",
    "",
    "",
    "This Box is a prudential operational starting point derived from the final hierarchy. It is not a definitive protocol and should not be interpreted as direct proof of causal burden.",
    "",
    "Climate provenance note: row-level source composition in 2024 was approximately 90.98% ERA5-only, 8.04% INMET-only, 0.42% mixed INMET-ERA5, and 0.57% imputed complete rows.",
    "",
    "",
    "",
    "",
    "",
    ""
  ),
  stringsAsFactors = FALSE
)

write_csv(table_registry, file.path(manifests_dir, "table_registry.csv"))

for (idx in seq_len(nrow(table_registry))) {
  row <- table_registry[idx, ]
  render_markdown_preview(
    table_id = row$table_id,
    title = row$title,
    csv_path = file.path(root_dir, row$output_csv),
    md_path = file.path(root_dir, row$preview_md),
    note = row$note
  )
}

table_index <- c(
  "# Generated Tables",
  "",
  "| Table | Title | CSV | Preview | Section |",
  "| --- | --- | --- | --- | --- |"
)
for (idx in seq_len(nrow(table_registry))) {
  row <- table_registry[idx, ]
  table_index <- c(
    table_index,
    paste0(
      "| `", row$table_id,
      "` | ", row$title,
      " | `", row$output_csv,
      "` | `", row$preview_md,
      "` | ", row$section, " |"
    )
  )
}
write_text(table_index, file.path(tables_dir, "README.md"))

manifest_index <- c(
  "# Manifests",
  "",
  "- `manifests/freeze_inventory.csv`",
  "- `manifests/source_to_gold_registry.csv`",
  "- `manifests/raw_to_bronze_track.csv`",
  "- `manifests/bronze_to_silver_track.csv`",
  "- `manifests/silver_to_gold_track.csv`",
  "- `manifests/shared_marts_track.csv`",
  "- `manifests/official_step_registry.csv`",
  "- `manifests/stage_progression_counts.csv`",
  "- `manifests/final_hierarchy_roster.csv`",
  "- `manifests/provenance_map.csv`",
  "- `manifests/table_registry.csv`",
  "- `manifests/table_to_script_crosswalk.csv`",
  "- `manifests/release_manifest.json`"
)
write_text(manifest_index, file.path(manifests_dir, "README.md"))

release_tag <- git_release_tag()
if (!nzchar(release_tag)) {
  release_tag <- "unreleased-local-build"
}
commit_hash <- git_commit_hash()
if (!nzchar(commit_hash)) {
  commit_hash <- "uncommitted-local-build"
}

write_release_manifest_json(
  path = file.path(manifests_dir, "release_manifest.json"),
  repo_name = repo_name,
  release_tag = release_tag,
  commit_hash = commit_hash,
  freeze_date = format(Sys.Date(), "%Y-%m-%d"),
  environment_files = c("env/session_info.txt", "env/package_manifest.csv"),
  table_inventory = table_registry$output_csv
)
