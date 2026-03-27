source(file.path(getwd(), "r", "01_project_registry.R"))

crosswalk <- data.frame(
  table_id = c(
    "Table 1", "Table 2", "Table 3", "Box 1",
    "S01", "S02", "S03", "S04", "S05", "S06", "S07", "S08"
  ),
  table_title = c(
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
  key_inputs = c(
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
    "updated_endpoint_hierarchy_table.csv; dlnm_lag_response_summary_table.csv; fe_proxy_vs_case_crossover_comparison_table.csv; round2_classification_map.csv"
  ),
  manuscript_location = c(
    "Main article", "Main article", "Main article", "Main article",
    "Supplement", "Supplement", "Supplement", "Supplement", "Supplement", "Supplement", "Supplement", "Supplement"
  ),
  stringsAsFactors = FALSE
)

write_csv(crosswalk, file.path(manifests_dir, "table_to_script_crosswalk.csv"))

paper_lines <- c(
  "# Main Article Table Crosswalk",
  "",
  "This repository does not distribute manuscript `.docx` files. It distributes the code and frozen inputs needed to rebuild the publication tables.",
  "",
  "| Table | Output CSV | Builder script | Key inputs |",
  "| --- | --- | --- | --- |"
)
for (idx in seq_len(nrow(crosswalk))) {
  row <- crosswalk[idx, ]
  if (row$manuscript_location != "Main article") {
    next
  }
  paper_lines <- c(
    paper_lines,
    paste0(
      "| ", row$table_id,
      " | `", row$output_csv,
      "` | `", row$builder_script,
      "` | `", row$key_inputs, "` |"
    )
  )
}
write_text(paper_lines, file.path(paper_dir, "table_map.md"))

supp_lines <- c(
  "# Table-to-Code and Data Note",
  "",
  "The public release is bounded by the selected frozen step outputs and the compact round2 validation summaries included in `derived-data/`.",
  "",
  "| Table | Output CSV | Builder script | Key inputs |",
  "| --- | --- | --- | --- |"
)
for (idx in seq_len(nrow(crosswalk))) {
  row <- crosswalk[idx, ]
  if (row$manuscript_location != "Supplement") {
    next
  }
  supp_lines <- c(
    supp_lines,
    paste0(
      "| ", row$table_id,
      " | `", row$output_csv,
      "` | `", row$builder_script,
      "` | `", row$key_inputs, "` |"
    )
  )
}
write_text(supp_lines, file.path(supplement_dir, "table_code_data_note.md"))
