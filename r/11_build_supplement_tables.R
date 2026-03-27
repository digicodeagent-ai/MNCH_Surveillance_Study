source(file.path(getwd(), "r", "01_project_registry.R"))

stage_counts <- read_csv(file.path(manifests_dir, "stage_progression_counts.csv"))
write_csv(stage_counts, file.path(tables_dir, "S01_stage_progression_summary.csv"))

s02 <- validation_summary[, c(
  "data_source",
  "coverage_summary",
  "key_validation_result",
  "interpretation_for_this_paper"
)]
names(s02) <- c(
  "Data source",
  "Coverage summary",
  "Key 2024 validation result",
  "Interpretation for this paper"
)
write_csv(s02, file.path(tables_dir, "S02_2024_data_source_validation.csv"))

phase4 <- read_phase4_hierarchy()
catalog <- read_step_freeze("step7", "step7_candidate_catalog.csv")
s3 <- merge(
  phase4[, c(
    "analysis_unit_id",
    "manuscript_label",
    "domain",
    "display_order",
    "phase1_classification",
    "phase2_classification",
    "phase3_classification",
    "final_editorial_status"
  )],
  catalog[, c(
    "analysis_unit_id",
    "selected_exposure_family_name",
    "preferred_lag_or_window"
  )],
  by = "analysis_unit_id",
  all.x = TRUE,
  sort = FALSE
)
s3 <- s3[order(s3$display_order), ]
s3 <- data.frame(
  Outcome = s3$manuscript_label,
  Domain = s3$domain,
  `Retained exposure family` = s3$selected_exposure_family_name,
  `Retained window` = s3$preferred_lag_or_window,
  `Phase1 temporal status` = display_text_for_classification("final_role", s3$phase1_classification),
  `Phase2 DLNM status` = display_text_for_classification("phase2", s3$phase2_classification),
  `Phase3 case-crossover status` = display_text_for_classification("phase3", s3$phase3_classification),
  `Final publication role` = display_text_for_classification("final_role", s3$final_editorial_status),
  stringsAsFactors = FALSE,
  check.names = FALSE
)
write_csv(s3, file.path(tables_dir, "S03_final_reporting_hierarchy.csv"))

surface <- read_step_freeze("step7", "step7_all_candidate_surface.csv")
surface <- merge(surface, outcome_map, by = "analysis_unit_id", all.x = TRUE, sort = FALSE)
catalog_flags <- catalog[, c("analysis_unit_id", "has_any_significant_reversal_flag")]

s4 <- surface[!is.na(surface$stage_group) & surface$stage_group == "maternal_stillbirth", , drop = FALSE]
s4 <- merge(s4, catalog_flags, by = "analysis_unit_id", all.x = TRUE, sort = FALSE)
s4 <- s4[order(s4$display_order), ]
s4 <- data.frame(
  Outcome = s4$manuscript_label,
  Domain = s4$domain,
  `Retained exposure family` = s4$selected_exposure_family_name,
  `Retained window` = s4$preferred_lag_or_window,
  `National estimate (95% CI)` = format_rr_ci(s4$estimate, s4$lower_ci, s4$upper_ci),
  `Significant reversal flag` = yes_no(s4$has_any_significant_reversal_flag),
  `Publication role` = public_use_display(s4$public_use),
  stringsAsFactors = FALSE,
  check.names = FALSE
)
write_csv(s4, file.path(tables_dir, "S04_maternal_and_stillbirth_transparency.csv"))

s5 <- surface[!is.na(surface$stage_group) & surface$stage_group == "screened_not_retained", , drop = FALSE]
s5 <- s5[order(s5$display_order), ]
s5 <- data.frame(
  Outcome = s5$manuscript_label,
  Domain = s5$domain,
  `Retained exposure family` = s5$selected_exposure_family_name,
  `Retained window` = s5$preferred_lag_or_window,
  `National estimate (95% CI)` = format_rr_ci(s5$estimate, s5$lower_ci, s5$upper_ci),
  `Final publication role` = public_use_display(s5$public_use),
  stringsAsFactors = FALSE,
  check.names = FALSE
)
write_csv(s5, file.path(tables_dir, "S05_additional_screened_not_retained.csv"))

national <- read_national_burden()
s6 <- merge(
  national[, c(
    "analysis_unit_id",
    "manuscript_label",
    "display_order",
    "selected_exposure_family_name",
    "preferred_lag_or_window",
    "estimate",
    "lower_ci",
    "upper_ci",
    "signed_excess",
    "signed_excess_lower",
    "signed_excess_upper"
  )],
  phase4[, c("analysis_unit_id", "final_editorial_status")],
  by = "analysis_unit_id",
  all.x = TRUE,
  sort = FALSE
)
s6 <- s6[order(s6$display_order), ]
s6 <- data.frame(
  Outcome = s6$manuscript_label,
  `Retained exposure family` = s6$selected_exposure_family_name,
  `Retained window` = s6$preferred_lag_or_window,
  `Archived rate ratio (95% CI)` = format_rr_ci(s6$estimate, s6$lower_ci, s6$upper_ci),
  `Contrast-derived excess, 2020-2024 (95% uncertainty interval)` = format_excess_ui(
    s6$signed_excess,
    s6$signed_excess_lower,
    s6$signed_excess_upper
  ),
  `Final role` = display_text_for_classification("final_role", s6$final_editorial_status),
  stringsAsFactors = FALSE,
  check.names = FALSE
)
write_csv(s6, file.path(tables_dir, "S06_retained_national_outcomes.csv"))

s7 <- read_csv(file.path(tables_dir, "main_table_3_macroregional_principal_outcomes.csv"))
write_csv(s7, file.path(tables_dir, "S07_macroregional_principal_outcomes.csv"))

s8 <- phase4[order(phase4$display_order), ]
s8 <- data.frame(
  Outcome = s8$manuscript_label,
  `Temporal decision` = display_text_for_classification("phase1", s8$phase1_classification),
  `DLNM summary` = display_text_for_classification("phase2", s8$phase2_classification),
  `Case-crossover summary` = display_text_for_classification("phase3", s8$phase3_classification),
  `Editorial implication` = unname(editorial_implication_text[s8$final_editorial_status]),
  stringsAsFactors = FALSE,
  check.names = FALSE
)
write_csv(s8, file.path(tables_dir, "S08_round2_validation_summary.csv"))
