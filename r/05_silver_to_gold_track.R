source(file.path(getwd(), "r", "01_project_registry.R"))

track <- explode_delimited(source_to_gold, "gold_targets", "gold_target")
track <- track[, c("domain", "gold_target", "critical_validation")]
track <- track[order(track$gold_target, track$domain), ]

write_csv(track, file.path(manifests_dir, "silver_to_gold_track.csv"))
