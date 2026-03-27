source(file.path(getwd(), "r", "01_project_registry.R"))

national <- read_national_burden()
phase4 <- read_phase4_hierarchy()
macro <- read_macroregional_burden()

retained <- merge(
  national,
  phase4[, c(
    "analysis_unit_id",
    "phase1_classification",
    "phase2_classification",
    "phase3_classification",
    "final_editorial_status",
    "display_order"
  )],
  by = c("analysis_unit_id", "display_order"),
  all.x = TRUE,
  sort = FALSE
)
retained <- retained[order(retained$display_order), ]

principal <- retained[retained$final_editorial_status == "principal", , drop = FALSE]
main_table_1 <- data.frame(
  Outcome = principal$manuscript_label,
  `Retained exposure-window contrast` = principal$retained_exposure_phrase,
  `Archived rate ratio (95% CI)` = format_rr_ci(principal$estimate, principal$lower_ci, principal$upper_ci),
  `Contrast-derived excess, 2020-2024 (95% uncertainty interval)` = format_excess_ui(
    principal$signed_excess,
    principal$signed_excess_lower,
    principal$signed_excess_upper
  ),
  `Stability basis` = "temporal validation preserved direction and compatibility",
  `Final surveillance role` = unname(table1_role_text[principal$analysis_unit_id]),
  stringsAsFactors = FALSE,
  check.names = FALSE
)

write_csv(main_table_1, file.path(tables_dir, "main_table_1_principal_outcomes.csv"))

non_principal <- retained[retained$final_editorial_status %in% c("supportive", "provisional"), , drop = FALSE]
round2_summary <- apply(non_principal, 1, function(row) {
  parts <- c(
    paste0("temporal ", row[["phase1_classification"]])
  )
  if (!is.na(row[["phase2_classification"]]) && nzchar(row[["phase2_classification"]])) {
    parts <- c(parts, paste0("DLNM ", row[["phase2_classification"]]))
  }
  if (!is.na(row[["phase3_classification"]]) && nzchar(row[["phase3_classification"]])) {
    parts <- c(parts, paste0("case-crossover ", row[["phase3_classification"]]))
  }
  paste(parts, collapse = "; ")
})

main_table_2 <- data.frame(
  Outcome = non_principal$manuscript_label,
  `Archived rate ratio (95% CI)` = format_rr_ci(non_principal$estimate, non_principal$lower_ci, non_principal$upper_ci),
  `Contrast-derived excess, 2020-2024 (95% uncertainty interval)` = format_excess_ui(
    non_principal$signed_excess,
    non_principal$signed_excess_lower,
    non_principal$signed_excess_upper
  ),
  `Round2 summary` = round2_summary,
  `Final role` = unname(table2_role_text[non_principal$analysis_unit_id]),
  stringsAsFactors = FALSE,
  check.names = FALSE
)

write_csv(main_table_2, file.path(tables_dir, "main_table_2_supportive_and_provisional_outcomes.csv"))

macro <- merge(
  macro,
  phase4[, c("analysis_unit_id", "final_editorial_status", "display_order")],
  by = c("analysis_unit_id", "display_order"),
  all.x = TRUE,
  sort = FALSE
)
macro <- macro[macro$final_editorial_status == "principal", , drop = FALSE]
macro_order <- c("Central-West", "North", "Northeast", "South", "Southeast")
macro$geography_id <- factor(macro$geography_id, levels = macro_order)
macro <- macro[order(macro$display_order, macro$geography_id), ]

main_table_3 <- data.frame(
  Outcome = macro$manuscript_label,
  Macroregion = as.character(macro$geography_id),
  `Archived rate ratio (95% CI)` = format_rr_ci(macro$estimate, macro$lower_ci, macro$upper_ci),
  `Contrast-derived excess, 2020-2024` = format_int(macro$signed_excess),
  `Passed regional reporting surface` = yes_no(macro$publishable_flag),
  stringsAsFactors = FALSE,
  check.names = FALSE
)

write_csv(main_table_3, file.path(tables_dir, "main_table_3_macroregional_principal_outcomes.csv"))

main_box_1 <- box_uses[order(box_uses$display_order), c(
  "signal_tier",
  "outcome",
  "why_it_matters_operationally",
  "minimum_use"
)]
names(main_box_1) <- c(
  "Signal tier",
  "Outcome",
  "Why it matters operationally",
  "Minimum use"
)

write_csv(main_box_1, file.path(tables_dir, "main_box_1_minimum_surveillance_uses.csv"))
