source(file.path(getwd(), "r", "01_project_registry.R"))

track <- explode_delimited(source_to_gold, "bronze_scripts", "bronze_script")
track <- track[, c("domain", "raw_source", "bronze_script", "critical_validation")]
track <- track[order(track$domain, track$bronze_script), ]

write_csv(track, file.path(manifests_dir, "raw_to_bronze_track.csv"))
