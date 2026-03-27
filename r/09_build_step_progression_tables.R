source(file.path(getwd(), "r", "01_project_registry.R"))

step2 <- read_step_freeze("step2", "step2_promotion_decisions.csv")
catalog <- read_step_freeze("step7", "step7_candidate_catalog.csv")
phase4 <- read_phase4_hierarchy()

retained_count <- sum(catalog$public_use %in% c("headline_burden", "supplementary_burden"))
comparative_count <- sum(coerce_logical_flag(step2$approved_for_next_steps_flag), na.rm = TRUE)

stage_counts <- data.frame(
  Stage = c(
    "Feasibility screening",
    "Comparative screening",
    "Archived reportable retained set",
    "Principal after round2 re-synthesis",
    "Supportive after round2 re-synthesis",
    "Provisional after round2 re-synthesis",
    "Screened-but-not-retained outcomes"
  ),
  outcome_count = c(
    nrow(step2),
    comparative_count,
    retained_count,
    sum(phase4$final_editorial_status == "principal"),
    sum(phase4$final_editorial_status == "supportive"),
    sum(phase4$final_editorial_status == "provisional"),
    comparative_count - retained_count
  ),
  main_decision = c(
    "identify outcomes that can support baseline modelling",
    "compare exposure families, timing windows, and contextual coherence",
    "outcomes with reportable archived contrast translation",
    "preterm birth; low birth weight below 2500 g",
    "under-five mortality; deaths at ages 1-4 years; child diarrhoea or GI admission",
    "child dehydration admission; infant mortality; neonatal mortality; very preterm birth",
    "remain outside the final reportable hierarchy"
  ),
  stringsAsFactors = FALSE
)

write_csv(stage_counts, file.path(manifests_dir, "stage_progression_counts.csv"))

roster <- merge(
  catalog[, c(
    "analysis_unit_id",
    "group_label",
    "public_label",
    "selected_exposure_family_name",
    "preferred_lag_or_window",
    "public_use",
    "has_any_significant_reversal_flag"
  )],
  phase4[, c(
    "analysis_unit_id",
    "priority_tier_next_round",
    "phase1_classification",
    "phase2_classification",
    "phase3_classification",
    "final_editorial_status",
    "manuscript_label",
    "display_order"
  )],
  by = "analysis_unit_id",
  all.x = TRUE,
  sort = FALSE
)

roster$final_editorial_status[is.na(roster$final_editorial_status)] <- "screened_not_retained"
roster$manuscript_label[is.na(roster$manuscript_label)] <- roster$public_label[is.na(roster$manuscript_label)]
roster$display_order[is.na(roster$display_order)] <- 999L
roster <- roster[order(roster$display_order, roster$group_label, roster$manuscript_label), ]

write_csv(roster, file.path(manifests_dir, "final_hierarchy_roster.csv"))
