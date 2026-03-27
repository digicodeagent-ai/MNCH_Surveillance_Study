source(file.path(getwd(), "r", "01_project_registry.R"))

track <- explode_delimited(source_to_gold, "silver_scripts", "silver_script")
track <- track[, c("domain", "silver_script", "gold_targets", "critical_validation")]
track <- track[order(track$domain, track$silver_script), ]

write_csv(track, file.path(manifests_dir, "bronze_to_silver_track.csv"))
