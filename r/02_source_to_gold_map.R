source(file.path(getwd(), "r", "01_project_registry.R"))

registry <- source_to_gold[order(source_to_gold$domain), ]
registry$bronze_script_count <- lengths(strsplit(registry$bronze_scripts, ";", fixed = TRUE))
registry$silver_script_count <- lengths(strsplit(registry$silver_scripts, ";", fixed = TRUE))
registry$gold_target_count <- lengths(strsplit(registry$gold_targets, ";", fixed = TRUE))

write_csv(registry, file.path(manifests_dir, "source_to_gold_registry.csv"))
