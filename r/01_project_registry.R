source(file.path(getwd(), "r", "00_paths_and_utils.R"))

for (path in c(
  tables_dir, manifests_dir, env_dir, paper_dir, supplement_dir
)) {
  ensure_dir(path)
}

repo_name <- "MNCH_Surveillance_Study"

source_to_gold <- read_config_csv("source_to_gold_map.csv")
shared_marts <- read_config_csv("shared_marts_map.csv")
step_registry <- read_config_csv("step_registry.csv")
outcome_map <- read_config_csv("outcome_publication_map.csv")
outcome_map$display_order <- as.integer(outcome_map$display_order)
classification_map <- read_config_csv("round2_classification_map.csv")
validation_summary <- read_config_csv("validation_2024_summary.csv")
box_uses <- read_config_csv("box_illustrative_uses.csv")
box_uses$display_order <- as.integer(box_uses$display_order)

display_text_for_classification <- function(classification_family, classification_code) {
  code <- classification_code %||% ""
  code <- as.character(code)
  code[is.na(code) | code == ""] <- "na"
  out <- rep("", length(code))
  for (idx in seq_along(code)) {
    match_idx <- which(
      classification_map$classification_family == classification_family &
        classification_map$classification_code == code[idx]
    )
    out[idx] <- if (length(match_idx)) classification_map$display_text[match_idx[1]] else code[idx]
  }
  out
}

public_use_display <- function(public_use) {
  x <- as.character(public_use)
  x[is.na(x)] <- ""
  mapping <- c(
    relative_only = "Relative-only",
    relative_plus_observed_hot_volume = "Relative plus observed hot volume",
    continuous_internal_translation_only = "Continuous internal translation only",
    headline_burden = "Headline burden",
    supplementary_burden = "Supplementary burden"
  )
  out <- mapping[x]
  out[is.na(out)] <- x[is.na(out)]
  out
}

read_step_freeze <- function(stage, filename) {
  read_csv(file.path(step_freeze_dir, stage, filename))
}

read_round2_file <- function(phase, filename) {
  read_csv(file.path(round2_dir, phase, filename))
}

read_combined_burden <- function() {
  headline <- read_step_freeze("step6", "headline_burden_estimates.csv")
  headline$source_table <- "headline_burden_estimates.csv"
  supp <- read_step_freeze("step6", "supplementary_burden_estimates.csv")
  supp$source_table <- "supplementary_burden_estimates.csv"
  rbind(headline, supp)
}

read_national_burden <- function() {
  burden <- read_combined_burden()
  burden <- burden[burden$geography_level == "national", , drop = FALSE]
  merge(burden, outcome_map, by = "analysis_unit_id", all.x = TRUE, sort = FALSE)
}

read_macroregional_burden <- function() {
  burden <- read_combined_burden()
  burden <- burden[burden$geography_level == "macroregion", , drop = FALSE]
  merge(burden, outcome_map, by = "analysis_unit_id", all.x = TRUE, sort = FALSE)
}

read_phase4_hierarchy <- function() {
  merge(
    read_round2_file("phase4_resynthesis", "updated_endpoint_hierarchy_table.csv"),
    outcome_map,
    by = "analysis_unit_id",
    all.x = TRUE,
    sort = FALSE
  )
}

table1_role_text <- c(
  preterm_birth_count = "Principal perinatal sentinel",
  low_birth_weight_lt2500_count = "Principal birth-outcome stress signal"
)

table2_role_text <- c(
  under_five_death_count = "Supportive severity signal",
  child_death_age_one_to_four_count = "Supportive child-mortality escalation signal",
  child_diarrhea_gi_admission_count = "Supportive paediatric morbidity signal",
  child_dehydration_admission_count = "Provisional paediatric readiness signal",
  infant_death_count = "Provisional under-five component",
  neonatal_death_count = "Provisional under-five component",
  very_preterm_birth_count = "Provisional perinatal severity signal"
)

editorial_implication_text <- c(
  principal = "remains principal",
  supportive = "retained as supportive",
  provisional = "downgraded to provisional"
)
